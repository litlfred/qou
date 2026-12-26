import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:b3-sigma0-sigma1-inverse-reversible",
  title: "σ₀σ₁⁻¹ is conjugate to its inverse in B₃, and conjugation-invariant homogeneous functions vanish on it",
  lean: { ref: "qou:QOU.Observations.ConnectorObstructions.homogeneous_vanish_V_pow_and_g",
    validation: "not_checked",
  },
  uses: ["def:photon", "def:muon", "def:electron-knot", "prop:lepton-connector-monodromy"],
  proofs: ["prf:b3-sigma0-sigma1-inverse-reversible"],
  tags: ["braid-group", "three-braid", "reversible-element", "quasimorphism", "exponent-sum", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/ConnectorObstructions.lean, no sorry and no axiom. Part 1 is V_conj_V_inv, V_pow_isConj_inv and g_isConj_g_inv (with ConnectorVol41Chain.g_conj_V); part 2 is homogeneous_vanish_V_pow_and_g (named by lean.ref), via homogeneous_vanish_of_isConj_inv; part 3 is hom_eq_expSum, expSum_g and hom_g_eq_one. The Lean target hypothesis is [AddCommGroup A] [NoZeroSMulDivisors ℕ A] (torsion-free); the proof uses only that 2a = 0 forces a = 0. The SL₂(ℤ)-level precedent QOU.Knot.RademacherReversible.rademacher_eq_zero_of_homogeneous (lean/BraidKnotOctonion/RademacherReversible.lean) has no block of its own." },
  ],
});
