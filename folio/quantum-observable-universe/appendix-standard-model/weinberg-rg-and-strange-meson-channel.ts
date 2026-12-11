import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:weinberg-rg-and-strange-meson-channel",
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel.weinberg_rg_and_strange_meson_channel_package",
  },
  title:
    "Cleared one-loop electroweak beta coefficients, Georgi--Quinn--Weinberg running identities, and unique minimal strange-meson split-bundle channel",
  uses: [
    "prop:neutral-lepton-fixes-charges",
    "def:aether-parameter",
    "conj:weinberg-angle-categorical",
  ],
  cites: [
    "georgi-quinn-weinberg1974",
    "baez-huerta2010",
    "wenzl1988",
    "kassel1995",
  ],
  proofs: ["prf:weinberg-rg-and-strange-meson-channel"],
  tags: [
    "appendix",
    "standard-model",
    "weinberg-angle",
    "renormalization-group",
    "electroweak",
    "kaon-pion-ratio",
    "quantum-sl3",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Machine-checked pre-fibre over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, `0` `Matrix`/`ModuleCat` imports in `QOU/StandardModel/WeinbergAngleRgAndStrangeMesonChannel.lean`, Stage `T2`, `outside boundary: 0`; single-theorem Archimedean `ℝ` companion `weinbergAngleRg_and_strangeMeson_real_package` in `QOU/Transcendental/StandardModel/WeinbergAngleRgRunningReal.lean`, `debt: 0`; conditional strange-meson mass-bridge hypothesis isolated in `StrangePseudoscalarFusionChannelClass` with `0` global instances and constructive `ℚ` non-vacuity witness `strangePseudoscalarFusionChannelClass_nonvacuous_rat`). Companion 85-dps witness: `computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json` (bean `qou-ac0w`).",
    },
  ],
});
