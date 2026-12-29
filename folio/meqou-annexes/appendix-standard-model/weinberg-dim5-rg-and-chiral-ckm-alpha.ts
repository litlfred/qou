import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.weinberg_dim5_rg_and_chiral_quark_ratio_statement",
    validation: "trivial",
  },
  title:
    "Dimension-five Weinberg-operator one-loop $\\mathrm{SU}(2)_L$ and Higgs-leg cancellations, Weinberg--Dashen--Kaplan--Manohar chiral quark-mass ellipse identities, and skew-Cayley $V_{ub}$ holonomy interference",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "thm:weinberg-rg-and-strange-meson-channel",
    "thm:nearest-neighbor-complex-cayley-su3",
    "thm:higgs-plancherel-and-spectral-quartic",
  ],
  cites: [
    "babu-leung-pantaleone1993",
    "antusch-drees-kersten-lindner-ratz2001",
    "dashen1969",
    "weinberg1977-quark-masses",
    "gasser-leutwyler1982",
    "kaplan-manohar1986",
    "edge1978",
  ],
  proofs: ["prf:weinberg-dim5-rg-and-chiral-ckm-alpha"],
  tags: [
    "appendix",
    "standard-model",
    "weinberg-operator",
    "renormalization-group",
    "chiral-perturbation-theory",
    "quark-masses",
    "ckm",
    "unitarity-triangle",
    "strong-cp",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `weinberg_dim5_rg_and_chiral_quark_ratio_statement` bundles commutative-ring identities (the cleared one-loop coefficient combinations, the Dashen-type mass extractions, the Kaplan–Manohar ellipse factorisations, the skew-Cayley unitarity and determinant identities) with elementary order facts; the renormalisation-group and chiral readings attached to the symbols are not derived. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Machine-checked pre-fibre at Stage `T2` over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`/`ModuleCat` imports, `0` `classical`, `outside boundary: 0`) in `QOU/StandardModel/WeinbergOperatorRgAndChiralQuarkRatio.lean`: `weinbergDim5Alpha`, `weinbergDim5Gamma3`, `weinberg_dim5_quartic_convention_and_gamma3`, `weinberg_dim5_alpha_and_gamma3_pos`, `weinberg_dim5_top_yukawa_su2_cancellation`, `weinberg_dim5_two_way_higgs_leg_cancellation`, `weinberg_dashen_chiral_quark_extraction`, `kaplan_manohar_ellipse_quadratic_and_linear_factorizations`, `kaplan_manohar_ellipse_excludes_mu_zero_and_forces_strict_chain`, `skewCayley_cleared_unitarity_and_cubic_det`, `skewCayley_ckm_unitarity_and_unit_det`, `skewCayley_vub_cleared_interference_and_bring_z5`, `weinberg_dim5_rg_and_chiral_quark_ratio_package`, and `weinberg_dim5_rg_and_chiral_quark_ratio_statement` (the full statement, matching `lean.ref`). Companion 85-dps witness: `computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json` (bean `qou-w7a3`).",
    },
  ],
});
