import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-hyperbolic-klein-reflection-reactor-zero",
  title: "The q-hyperbolic normalisation of a Hecke generator is a bar-invariant involution, and a vector fixed by such a reflection and by the rest of a lift is orthogonal to the reflection's odd vector",
  lean: { ref: "qou:QOU.StandardModel.QHyperbolicKlein.reactor_entry_vanishes" },
  uses: ["def:bar-involution"],
  tags: ["hecke-algebra", "involution", "pmns", "reactor-angle"],
  proofs: ["prf:q-hyperbolic-klein-reflection-reactor-zero"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers QHyperbolicKleinReactorZero (namespace QHyperbolicKlein). Commutative ring, any algebra over it; integral domain with 2 nonzero for the orthogonality. . Sorry-free, no measured value." },
  ],
});
