import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:garside-amphichirality-and-strong-cp-vanishing",
  lean: {
    ref: "qou:QOU.EightfoldWay.GarsideAmphichiralityAndTreeLevelStrongCpVanishing.garside_amphichirality_and_bar_odd_trace",
    validation: "leanok",
  },
  title:
    "Three-strand Garside-conjugation amphichirality of $(\\sigma_0\\sigma_1^{-1})^k$, universal level-$N$ Ocneanu Markov bar-equivariance, $(q, q^{-1})$-symmetric Chebyshev trace closed forms, and chiral $T(2, 9)$ versus balanced-singlet dichotomy",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "prop:color-su3-from-g2",
    "prop:sl-n-color-framing",
  ],
  cites: [
    "garside1969",
    "kazhdan-lusztig1979",
    "jones1987",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/sm_wall5_garside_amphichirality_strong_cp_probe.py",
    witness:
      "computations/eightfold_way/sm-wall5-garside-amphichirality-strong-cp.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:garside-amphichirality-and-strong-cp-vanishing"],
  tags: [
    "eightfold-way",
    "color-algebra",
    "strong-cp",
    "garside",
    "amphichirality",
    "markov-trace",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.GarsideAmphichiralityAndTreeLevelStrongCpVanishing.garside_amphichirality_and_bar_odd_trace. Axioms propext, Classical.choice, Quot.sound at most. Issue #21162." },
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/EightfoldWay/GarsideAmphichiralityAndTreeLevelStrongCpVanishing.lean`: `ArtinBraid3Presentation.amphichiralConjW_mirrorHom_and_anti_zpow`, `braid3Eq_amphichiral_gluonWordZPow`, `bar_equivariant_trace_gluonZPow_cp_even`, `ocneanuTraceLevelNCleared_gluonZPow_bar_even`, `level2_and_level3_gluonZPow_bar_odd_zero`, `gluonUnit_and_inv_cubic_annihilator`, `level2_and_level3_gluonZPow_chebyshev_closed_form`, `single_chiral_t29_bar_odd_positive_vs_balanced_singlet_zero` (positivity), `single_chiral_t29_bar_odd_closed_forms` (the two explicit bar-odd formulas of item 4) and `balanced_mirror_pair_bar_odd_zero` (item 4, balanced pairs `x + Φ_h(y)` for arbitrary `x`, `y`, every level `N`), with zero-instance premise carriers `AmphichiralGluonSingletVacuumPremise` and `ElectroweakLoopThetaBarResidualPremise`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/eightfold_way/sm-wall5-garside-amphichirality-strong-cp.witness.json` (audit: `docs/audits/2026-12-17-sm-wall5-garside-amphichirality-strong-cp.md`).",
    },
  ],
});
