import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:strange-fusion-pair-selection-and-dashen-shift",
  title:
    "Strange $(3, 4)$ two-row fusion characterization, ladder coincidence locus, and cleared Dashen electromagnetic shift",
  lean: {
    ref: "qou:QOU.EightfoldWay.StrangeFusionPairSelectionAndDashenShift.strange_fusion_pair_selection_and_dashen_shift_package",
    validation: "leanok",
  },
  uses: ["def:categorical-meson", "prop:meson-octet-decomposition"],
  cites: ["dashen1969", "gellmann1962", "okubo1962", "jimbo1986"],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/kaon_pion_selection_and_completeness_probe.py",
    witness:
      "computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "eightfold-way",
    "meson-octet",
    "kaon-pion-ratio",
    "temperley-lieb",
    "dashen-theorem",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `classical`, `0` `ℝ`/`ℂ`, `0` division `/`) in `QOU/EightfoldWay/StrangeFusionPairSelectionAndDashenShift.lean` (`qn_three_mul_four`, `qn_three_four_minus_two_three`, `strange_kaon_pair_unique_characterization`, `pionKaonHalfSumPair_iff`, `pion_anchored_eq_predecessor_ladder_iff`, `clearedSquaredRatioShift_dashen_decomposition`, `dashen_equal_shift_strictly_negative`, `clearedSquaredRatioShift_pos_iff`, `cleared_order2_em_resummation_jets`, and bundled package `strange_fusion_pair_selection_and_dashen_shift_package`), building on `QOU.EightfoldWay.MesonFusionReadingNotSelected` and certified at 85 decimal places (`selected = 'none'`, `fitted_parameters = 0`) in `computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json` (`w8a3`).",
    },
  ],
});
