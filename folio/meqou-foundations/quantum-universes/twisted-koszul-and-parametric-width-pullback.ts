import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:twisted-koszul-and-parametric-width-pullback",
  renamedFrom: ["thm:photon-twisted-koszul-and-generic-bsm-pullback"],
  title:
    "Unit-twisted Koszul commutator dichotomy, two-component exact-sequence hierarchy, and parametric quadratic square completion",
  lean: {
    ref: "qou:QOU.Core.GenericBSMDeformationAndPhotonKoszulBridge.photon_twisted_koszul_and_generic_bsm_package", validation: "leanok",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/generic_bsm_empirical_sandbox_probe.py",
    witness: [
      "computations/standard_model/generic-bsm-empirical-sandbox.witness.json",
    ],
  },
  uses: [
    "def:gauge-action-groupoid",
    "def:writhe-character",
  ],
  cites: ["yang-mills1954"],
  proofs: ["prf:twisted-koszul-and-parametric-width-pullback"],
  tags: [
    "koszul-duality",
    "writhe-character",
    "ordered-rings",
    "square-completion",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A5-prep) from Annex C thm:photon-twisted-koszul-and-generic-bsm-pullback. Proved sorry-free in QOU/Core/GenericBSMDeformationAndPhotonKoszulBridge.lean:612 (photon_twisted_koszul_and_generic_bsm_package).",
    },
  ],
});
