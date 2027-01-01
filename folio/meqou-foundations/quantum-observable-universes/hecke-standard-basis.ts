import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-standard-basis",
  title: "The standard basis $T_w$ of the Hecke algebra",
  proofs: ["prf:hecke-standard-basis"],
  lean: { ref: "qou:QOU.BraidsAndKnots.HeckeStandardBasis.hecke_standard_basis" },
  uses: ["rem:hecke-algebra-from-braiding"],
  cites: ["humphreys1990", "geckpfeiffer2000"],
  tags: ["hecke-algebra", "standard-basis", "reduced-word", "symmetric-group", "regular-representation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved in Lean for every n, every commutative ring other than the zero ring and every quadratic relation σ² = aσ + b: `hecke_standard_basis` in the sibling file, from `HeckeTemperleyLieb/PresTwBasis.lean` and `HeckeTemperleyLieb/HeckeRegularRep.lean`. The Lean reaches general a, b through a splitting ring of t² − at − b; the text runs the same two commuting actions over R directly. Lean numbers the algebra by its generators: `Pres N a b` has N generators and is the case n = N + 1. Axioms propext, Classical.choice, Quot.sound only.",
    },
  ],
});
