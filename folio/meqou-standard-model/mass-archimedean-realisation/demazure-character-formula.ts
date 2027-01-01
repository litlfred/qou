import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:demazure-character-formula",
  title: "Demazure's character formula over a commutative ring",
  uses: ["prop:demazure-standard-columns", "meqou-foundations:prop:demazure-fiber-principal-specialisation"],
  cites: ["kashiwara1990-duke", "lakshmibai-seshadri1991"],
  lean: { ref: "qou:QOU.MassArchimedean.DemazureCharacterFormula.demazure_character" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "New proposition. It proves what prop:demazure-fiber-markov-trace and rem:demazure-fiber-share cited (kashiwara1990-duke): D_w(lambda) is the character of the Demazure module, over every commutative ring. The proof is standard monomial theory for GL_n by linear algebra (`HeckeTemperleyLieb/StandardMonomial/`): independence on Bruhat cells, straightening over Z, restriction to Schubert varieties, and reduction modulo every prime. No cohomology is used." },
  ],
  tags: ["demazure", "bruhat-order", "standard-monomial"],
});
