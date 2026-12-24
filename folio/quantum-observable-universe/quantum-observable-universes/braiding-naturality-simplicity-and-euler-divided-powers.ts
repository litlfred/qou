import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:braiding-naturality-simplicity-and-euler-divided-powers",
  lean: {
    ref: "qou:QOU.StandardModel.n68_schur_simplicity_from_chiral_braiding_naturality",
    validation: "leanok",
  },
  title:
    "Drinfeld--Jimbo rank-two braiding-naturality Schur simplicity, classical $q = 1$ five-axiom independence, and divided-power Euler slot positivity",
  uses: [
    "def:aether-parameter",
    "thm:su2-emergence",
    "def:q-dilogarithm",
  ],
  cites: [
    "drinfeld1985",
    "jimbo1986",
    "reshetikhin-turaev1990",
    "gasper-rahman-2004",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/ntable_tier2_n68_braiding_n20_euler_probe.py",
    witness:
      "computations/standard_model/ntable-tier2-n68-braiding-n20-euler.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:braiding-naturality-simplicity-and-euler-divided-powers"],
  tags: [
    "braiding",
    "schur-simplicity",
    "quantum-group",
    "q-exponential",
    "divided-powers",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/StandardModel/BraidingNaturalitySimplicityN68AndEulerPositivityN20.lean`: `dj_braiding_naturality_iff_entry_equations`, `n68_schur_simplicity_from_chiral_braiding_naturality`, `n68_schur_simplicity_ordered_patch`, `classical_flip_commutes_with_all_end2`, `n68_classical_five_axiom_independence_witness`, `n20_euler_divided_power_qderiv_and_positivity`, and `n20_slot_euler_divided_power_positivity`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/standard_model/ntable-tier2-n68-braiding-n20-euler.witness.json`.",
    },
  ],
});
