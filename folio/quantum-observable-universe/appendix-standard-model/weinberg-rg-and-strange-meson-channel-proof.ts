import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weinberg-rg-and-strange-meson-channel",
  of: "thm:weinberg-rg-and-strange-meson-channel",
  title:
    "Cleared one-loop beta arithmetic, Georgi--Quinn--Weinberg linear elimination, split-bundle degree minimization, and Laurent quantum-dimension identities",
  uses: ["thm:weinberg-rg-and-strange-meson-channel"],
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel.weinberg_rg_and_strange_meson_channel_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Machine-checked clause-by-clause in `QOU/StandardModel/WeinbergAngleRgAndStrangeMesonChannel.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, standard axioms only): Item 1 via `sm_cleared_oneLoop_betas_three_gen` (grounded by `yukawa_gauge_invariance_fixes_higgs_hypercharge` and `anomalyFree_neutral_forces_uv_three_eighths_and_ninetyBeta1`); Item 2 via `georgi_quinn_weinberg_cleared_running`; Item 3 via `minimal_nonsinglet_rankTwo_splitBundle_channel_unique`; Item 4 via `qDimSl3U_splitBundle_decompositions` and `formalGlide_tangent_uv_cutoff_and_gap`.",
    },
  ],
});
