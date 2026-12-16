package be.vlaanderen.omgeving.riepr

import be.vlaanderen.omgeving.rdfvalidator.OwlToShaclGenerator
import org.apache.jena.rdf.model.Model
import org.apache.jena.riot.{Lang, RDFDataMgr}

import java.nio.file.{Files, Paths}

object GenerateShaclShapes {
  private val output = Paths.get("src/main/resources/generated-shapes.ttl")

  def generate(): Model = OwlToShaclGenerator.generate(OntologySorter.completeOntology)

  def write(shapes: Model): Unit = {
    val stream = Files.newOutputStream(output)
    try RDFDataMgr.write(stream, shapes, Lang.TURTLE)
    finally stream.close()
  }

  def main(args: Array[String]): Unit = write(generate())
}
