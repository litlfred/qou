import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:su3-goldstone-cloud-and-unit-tetrahedron-weight",
  title:
    "Full $\\mathrm{SU}(6) \\times \\mathrm{SU}(3)$ Goldstone octet cloud sum rules, static $(\\Delta - N)$--Gell-Mann--Okubo no-go, recoil-split $8 \\leftrightarrow 10$ breaking, and functorial unit-weight tetrahedron augmentation",
  lean: {
    ref: "qou:QOU.StandardModel.SU3GoldstoneCloudAndF31UnitWeightBridge.su3_goldstone_cloud_and_f31_unit_weight_package",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/su3_goldstone_cloud_and_f31_unit_weight_probe.py",
    witness: [
      "computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json",
    ],
  },
  uses: [
    "def:hadron",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "okubo1962",
    "de-rujula-georgi-glashow1975",
    "neumann-zagier1985",
  ],
  proofs: ["prf:su3-goldstone-cloud-and-unit-tetrahedron-weight"],
  tags: [
    "baryon",
    "meson",
    "gell-mann-okubo",
    "chiral-perturbation",
    "hyperbolic-volume",
    "proton",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over arbitrary commutative rings and strict linearly ordered commutative rings in `QOU/StandardModel/SU3GoldstoneCloudAndF31UnitWeightBridge.lean` (`su3_goldstone_cloud_and_f31_unit_weight_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`, `0` global premise instances). Certified to 85 decimal places (`q0Anchor = 'proton'`, `selected = 'none'`, `fake_retirements = 0`, `0` float64) in `computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json`.",
    },
  ],
});
