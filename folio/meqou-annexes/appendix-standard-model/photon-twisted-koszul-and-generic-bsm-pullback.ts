import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:photon-twisted-koszul-and-generic-bsm-pullback",
  title:
    "Photon-twisted Koszul gauge dichotomy, unified axial exact-sequence hierarchy, and parametric $Z$-width square completion",
  lean: {
    ref: "qou:QOU.Core.GenericBSMDeformationAndPhotonKoszulBridge.photon_twisted_koszul_and_generic_bsm_package",
    validation: "leanok",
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
    "meqou-foundations:thm:twisted-koszul-and-parametric-width-pullback",
    "meqou-foundations:def:writhe-character",
    "rem:sm-lagrangian-selection-rules",
    "meqou-foundations:def:gauge-action-groupoid",
    "meqou-standard-model:def:coulomb-charge",
  ],
  cites: [
    "yang-mills1954",
    "lep-ewg2006",
    "pdg2024",
  ],
  proofs: ["prf:photon-twisted-koszul-and-generic-bsm-pullback"],
  tags: [
    "koszul-duality",
    "photon",
    "electroweak",
    "z-width",
    "axial-charge",
    "bsm-exclusion",
    "dark-baryon",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over arbitrary associative algebras, commutative rings, and strict linearly ordered commutative rings in `QOU/Core/GenericBSMDeformationAndPhotonKoszulBridge.lean` (`photon_twisted_koszul_and_generic_bsm_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`, `0` global premise instances). Certified to 85 decimal places (`q0Anchor = 'proton'`, `selected = 'none'`, `0` float64) in `computations/standard_model/generic-bsm-empirical-sandbox.witness.json`.",
    },
  ],
});
