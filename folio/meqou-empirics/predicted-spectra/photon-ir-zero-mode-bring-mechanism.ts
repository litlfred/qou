import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-ir-zero-mode-bring-mechanism",
  title: "Hodge mechanism, dimensional reduction, and Habiro placement of the photon IR zero-mode",
  interprets: "conj:photon-ir-zero-mode-bring",
  uses: [
    "conj:photon-ir-zero-mode-bring",
    "meqou-standard-model:prop:force-carrier-bring-uniqueness",
    "meqou-geometry-and-mass:prop:jet-sw-tau-decomposition",
    "meqou-foundations:prop:alpha-em-habiro-bar-involution",
  ],
  tags: ["alpha-em", "bring-surface", "hodge", "habiro", "photon-zero-mode"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-9 integration of PR #21985 (QOU.StandardModel.CMBSpectralDistortionsAndTSZNullCrossingBridge; " +
        "witness cmb-spectral-distortions-and-tsz-null.witness.json): exact 3 < x_0 < 4 tSZ null " +
        "crossing at 217.506 GHz, closed-form c_mu = 1.400657, acoustic Silk damping mu_Silk = " +
        "(2.02-2.13)e-8 (10.1 sigma Super-PIXIE), and SU(7)_dark decay-stability lock.",
    },
  ],
});
