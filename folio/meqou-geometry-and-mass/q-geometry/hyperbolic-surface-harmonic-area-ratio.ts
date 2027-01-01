import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hyperbolic-surface-harmonic-area-ratio",
  renamedFrom: ["prop:bring-harmonic-area-ratio"],
  title: "Ratio of first Betti number to hyperbolic area for closed orientable genus-$g$ surfaces",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.bring_harmonic_area_ratio_from_triangulation",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:brings-surface"],
  proofs: ["prf:hyperbolic-surface-harmonic-area-ratio"],
  cites: ["martelli2016", "farkas-kra1992"],
  tags: ["hyperbolic-surface", "gauss-bonnet", "brings-surface", "harmonic-forms"],
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/photon_ir_zero_mode_bring.py",
    witness: ["computations/photon-ir-zero-mode-bring.witness.json"],
  },
});
