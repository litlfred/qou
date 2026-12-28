import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:harmonic-forms-weight-zero",
  title: "The eigenvalue of a fermion is positive",
  lean: {
    ref: "qou:HarmonicOfContactPair.fermion_eigenvalue",
    validation: "leanok",
  },
  uses: ["def:fermion-boson-decomposition", "def:q-harmonic-form", "def:categorical-reeb", "def:categorical-q-ext-deriv"],
  proofs: ["prf:harmonic-forms-weight-zero"],
  tags: ["fermion", "boson", "q-laplacian", "torus-weight"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-9y6i. Lean: `lean/MathlibExt/HarmonicOfContactPair.lean`. The Lean statement does not use d^2 = 0. `lie_eq_zero_of_harmonic'` there covers the form d_q = q^{-1} d + (1 - q^{-1}) theta L_xi of the differential.",
    },
  ],
});
