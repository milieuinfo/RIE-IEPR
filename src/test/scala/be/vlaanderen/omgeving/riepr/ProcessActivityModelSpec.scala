package be.vlaanderen.omgeving.riepr

import be.vlaanderen.omgeving.rdfvalidator.OwlToShaclGenerator
import org.apache.jena.query.QueryExecutionFactory
import org.apache.jena.rdf.model.{Model, ModelFactory}
import org.apache.jena.riot.{Lang, RDFDataMgr}
import org.apache.jena.shacl.{ShaclValidator, Shapes}
import org.apache.jena.sparql.path.P_Link
import org.apache.jena.vocabulary.RDF
import org.scalatest.funsuite.AnyFunSuite
import org.scalatest.matchers.should.Matchers

import java.io.ByteArrayInputStream
import java.nio.charset.StandardCharsets.UTF_8
import java.nio.file.{Files, Paths}
import scala.jdk.CollectionConverters._

class ProcessActivityModelSpec extends AnyFunSuite with Matchers {
  private val prefixes = """
    PREFIX riepr: <https://data.riepr.omgeving.vlaanderen.be/ns/riepr#>
    PREFIX ssn: <http://www.w3.org/ns/ssn/>
    PREFIX dct: <http://purl.org/dc/terms/>
    PREFIX owl: <http://www.w3.org/2002/07/owl#>
    PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
    PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
    PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
    PREFIX procedure: <https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/>
    PREFIX installatie: <https://data.omgeving.vlaanderen.be/id/concept/riepr/installatietype/>
  """
  private val ontology = RDFDataMgr.loadModel(
    "src/main/resources/be/vlaanderen/omgeving/riepr/data/ns/riepr/riepr.ttl"
  )
  private val examplesDir = "documentatie/datamodel/datavoorbeelden/"
  private val examples = Seq(
    "agc-glass_MJV_01-07-2026.ttl",
    "agc-glass_MJV_18-09-2026.ttl",
    "agc-glass_synthetisch.ttl"
  )

  private def ask(model: Model, query: String): Boolean = {
    val execution = QueryExecutionFactory.create(prefixes + query, model)
    try execution.execAsk()
    finally execution.close()
  }

  private def turtle(text: String): Model = {
    val model = ModelFactory.createDefaultModel()
    val input = new ByteArrayInputStream((prefixes + text).getBytes(UTF_8))
    try RDFDataMgr.read(model, input, Lang.TURTLE)
    finally input.close()
    model
  }

  test("published shapes match the current complete ontology") {
    val published = RDFDataMgr.loadModel("src/main/resources/generated-shapes.ttl")
    published.isIsomorphicWith(GenerateShaclShapes.generate()) shouldBe true
  }

  test("published shapes accept processes implemented by systems and filters under measurement points") {
    val systemTypes = Seq("Meetpunt", "Emissiepunt", "Installatie")
    val ssnSystem = "http://www.w3.org/ns/ssn/System"
    val implementedBy = "http://www.w3.org/ns/ssn/implementedBy"
    val hasSubSystem = "http://www.w3.org/ns/ssn/hasSubSystem"

    def violations(shapes: Shapes, model: Model, path: String): Int =
      ShaclValidator.get().validate(shapes, model.getGraph).getEntries.asScala.count { entry =>
        entry.resultPath() match {
          case link: P_Link => link.getNode.isURI && link.getNode.getURI == path
          case _ => false
        }
      }

    Seq("src/main/resources/generated-shapes.ttl", "documentatie/datamodel/generated/shacl/schema.ttl")
      .foreach { path =>
        withClue(path) {
          val shapes = Shapes.parse(RDFDataMgr.loadModel(path).getGraph)
          systemTypes.foreach { typ =>
            val data = turtle(s"""
              <urn:test:proces> a riepr:Proces ; ssn:implementedBy <urn:test:systeem> .
              <urn:test:systeem> a riepr:$typ, <$ssnSystem> .
            """)
            withClue(typ) { violations(shapes, data, implementedBy) shouldBe 0 }
          }
          val exploitatie = turtle("""
            <urn:test:proces> a riepr:Proces ; ssn:implementedBy <urn:test:exploitatie> .
            <urn:test:exploitatie> a riepr:Exploitatie, ssn:Deployment .
          """)
          violations(shapes, exploitatie, implementedBy) shouldBe 0
          exploitatie.removeAll(exploitatie.createResource("urn:test:exploitatie"), RDF.`type`, null)
          violations(shapes, exploitatie, implementedBy) should be > 0

          val peilput = turtle("""
            <urn:test:put> a riepr:Meetpunt ; ssn:hasSubSystem <urn:test:filter> .
            <urn:test:filter> a riepr:Filter .
          """)
          violations(shapes, peilput, hasSubSystem) shouldBe 0
          peilput.removeAll(peilput.createResource("urn:test:filter"), RDF.`type`, null)
          violations(shapes, peilput, hasSubSystem) should be > 0

          val datum = "https://data.riepr.omgeving.vlaanderen.be/ns/riepr#inGebruikVanaf"
          val proces = turtle("""<urn:test:proces> a riepr:Proces ;
            riepr:inGebruikVanaf "2000-01-01"^^xsd:date .""")
          violations(shapes, proces, datum) shouldBe 0
          val installatie = turtle("<urn:test:systeem> a riepr:Installatie .")
          violations(shapes, installatie, datum) shouldBe 0
        }
      }
  }

  test("process usage dates are independently optional, single-valued dates") {
    val execution = QueryExecutionFactory.create(prefixes + """
      CONSTRUCT {
        riepr:Proces a owl:Class ; rdfs:subClassOf ?restriction .
        ?restriction ?predicate ?value .
      } WHERE {
        riepr:Proces rdfs:subClassOf ?restriction .
        ?restriction owl:onProperty ?property ; ?predicate ?value .
        VALUES ?property { riepr:inGebruikVanaf riepr:inGebruikTot }
      }
    """, ontology)
    val dateOntology = try execution.execConstruct() finally execution.close()
    val shapes = Shapes.parse(OwlToShaclGenerator.generate(dateOntology).getGraph)

    Seq(
      "" -> true,
      """; riepr:inGebruikVanaf "2000-01-01"^^xsd:date""" -> true,
      """; riepr:inGebruikTot "2025-12-31"^^xsd:date""" -> true,
      """; riepr:inGebruikVanaf "2000-01-01"^^xsd:date ;
        riepr:inGebruikTot "2025-12-31"^^xsd:date""" -> true,
      """; riepr:inGebruikVanaf "2000-01-01"^^xsd:date, "2001-01-01"^^xsd:date""" -> false,
      """; riepr:inGebruikTot "onbekend" """ -> false
    ).foreach { case (properties, expected) =>
      withClue(properties) {
        val data = turtle(s"<urn:test:proces> a riepr:Proces $properties .")
        ShaclValidator.get().validate(shapes, data.getGraph).conforms() shouldBe expected
      }
    }
  }

  test("only main-activity processes count towards the per-system OWL limit") {
    ask(ontology, """
      ASK {
        ssn:System rdfs:subClassOf [
          a owl:Restriction ;
          owl:onProperty [ owl:inverseOf ssn:implementedBy ] ;
          owl:maxQualifiedCardinality "1"^^xsd:nonNegativeInteger ;
          owl:onClass [
            owl:intersectionOf (
              riepr:Proces
              [ a owl:Restriction ; owl:onProperty dct:type ;
                owl:hasValue procedure:hoofdactiviteit ]
            )
          ]
        ] .
      }
    """) shouldBe true
  }

  test("all AGC usage dates belong to implemented processes, never systems") {
    examples.foreach { name =>
      withClue(name) {
        val data = RDFDataMgr.loadModel(examplesDir + name)
        ask(data, """
          ASK {
            ?proces ?property ?date .
            VALUES ?property { riepr:inGebruikVanaf riepr:inGebruikTot }
            FILTER (
              NOT EXISTS { ?proces a riepr:Proces ; ssn:implementedBy ?system }
              || datatype(?date) != xsd:date
            )
          }
        """) shouldBe false
      }
    }
  }

  test("GPBV activities share a system but have individual rubrieken and usage periods") {
    examples.take(2).foreach { name =>
      withClue(name) {
        val data = RDFDataMgr.loadModel(examplesDir + name)
        ask(data, """
          ASK {
            ?system a riepr:Installatie ; dct:type installatie:gpbv .
            ?main a riepr:Proces ; dct:type procedure:hoofdactiviteit ;
              ssn:implementedBy ?system ; riepr:rubriek ?mainRubriek ;
              riepr:inGebruikVanaf ?mainStart .
            ?side a riepr:Proces ; dct:type procedure:nevenactiviteit ;
              ssn:implementedBy ?system ; riepr:rubriek ?sideRubriek ;
              riepr:inGebruikVanaf ?sideStart ; riepr:inGebruikTot ?sideEnd .
            FILTER (?main != ?side && ?mainRubriek != ?sideRubriek && ?mainStart != ?sideStart)
            FILTER NOT EXISTS { ?main riepr:inGebruikTot ?mainEnd }
            FILTER NOT EXISTS {
              ?other dct:type procedure:hoofdactiviteit ; ssn:implementedBy ?system .
              FILTER (?other != ?main)
            }
            FILTER NOT EXISTS {
              ?activity ssn:implementedBy ?system ; riepr:rubriek ?a, ?b .
              FILTER (?a != ?b)
            }
          }
        """) shouldBe true
      }
    }
  }

  test("the published AGC Turtle has the same graph as its source") {
    val markdown = Files.readString(Paths.get(
      "documentatie/datamodel/afname/datavoorbeelden/agc-glass.md"
    ), UTF_8)
    val code = markdown.split("```turtle\n", 2)(1).split("```", 2)(0)
    val source = RDFDataMgr.loadModel(examplesDir + examples.head)
    turtle(code).isIsomorphicWith(source) shouldBe true
  }
}
