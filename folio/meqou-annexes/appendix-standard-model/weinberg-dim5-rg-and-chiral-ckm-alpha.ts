import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.weinberg_dim5_coefficient_identities_statement",
    validation: "trivial",
  },
  title:
    "Dimension-five Weinberg-operator coefficient identities: $\\mathrm{SU}(2)_L$ elimination, positivity and Higgs-leg cancellation",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "thm:weinberg-rg-and-strange-meson-channel",
    "meqou-foundations:thm:plancherel-quantum-dimension-and-spectral-quartic",
  ],
  cites: [
    "babu-leung-pantaleone1993",
    "antusch-drees-kersten-lindner-ratz2001",
  ],
  proofs: ["prf:weinberg-dim5-rg-and-chiral-ckm-alpha"],
  tags: [
    "appendix",
    "standard-model",
    "weinberg-operator",
    "renormalization-group",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Split under the owner card of 2026-12-29 (\"All 8, one PR, record reviews\"; RT-3 rank 3, bean qou-da6d): items 3, 4 and 5 of the earlier statement are now `lem:dashen-chiral-mass-extraction`, `prop:kaplan-manohar-ellipse-chain` and `prop:skew-cayley-ckm-cleared-unitarity`. This label keeps items 1 and 2; `lean.ref` moved to `weinberg_dim5_coefficient_identities_statement`, which states exactly these two items. The label keeps its old name, which still mentions CKM $\\alpha$." },
    { kind: "caveat", date: "2026-12-29", body: "The Lean `weinberg_dim5_coefficient_identities_statement` bundles commutative-ring identities (the cleared one-loop coefficient combinations, the Dashen-type mass extractions, the Kaplan–Manohar ellipse factorisations, the skew-Cayley unitarity and determinant identities) with elementary order facts; the renormalisation-group and chiral readings attached to the symbols are not derived. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Machine-checked pre-fibre at Stage `T2` over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`/`ModuleCat` imports, `0` `classical`, `outside boundary: 0`) in `QOU/StandardModel/WeinbergOperatorRgAndChiralQuarkRatio.lean`: `weinbergDim5Alpha`, `weinbergDim5Gamma3`, `weinberg_dim5_quartic_convention_and_gamma3`, `weinberg_dim5_alpha_and_gamma3_pos`, `weinberg_dim5_top_yukawa_su2_cancellation`, `weinberg_dim5_two_way_higgs_leg_cancellation`, `weinberg_dashen_chiral_quark_extraction`, `kaplan_manohar_ellipse_quadratic_and_linear_factorizations`, `kaplan_manohar_ellipse_excludes_mu_zero_and_forces_strict_chain`, `skewCayley_cleared_unitarity_and_cubic_det`, `skewCayley_ckm_unitarity_and_unit_det`, `skewCayley_vub_cleared_interference_and_bring_z5`, `weinberg_dim5_rg_and_chiral_quark_ratio_package`, and `weinberg_dim5_coefficient_identities_statement` (the full statement, matching `lean.ref`). Companion 85-dps witness: `computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json` (bean `qou-w7a3`).",
    },
  ],
});
