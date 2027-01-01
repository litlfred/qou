import { remark } from "../../schema/builders";

export default remark({
  label: "rem:commutative-chirality-two-term-formula",
  title: "The commutative two-term mass formula and the unit-circle reading",
  interprets: "cor:commutative-chirality-vanishes",
  uses: [
    "cor:commutative-chirality-vanishes",
    "thm:wedderburn-mass-formula",
    "meqou-geometry-and-mass:rem:commutative-crossing-energy",
  ],
  tags: ["commutative-limit", "mass-formula", "chirality"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from cor:commutative-chirality-vanishes by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 3: unproved trailing claim to a remark). The two-term formula, the value of alpha, the limit of [3]_q, the unit-circle companion reading and the diagnostic paragraph were in the corollary statement and its proof; the Lean commutative_chirality_vanishes proves only the limit of h_A^2 Phi_3 under hypothesis (H).",
    },
  ],
});
