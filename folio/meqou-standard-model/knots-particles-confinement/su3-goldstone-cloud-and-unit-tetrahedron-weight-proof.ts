import { proof } from "../../schema/builders";

export default proof({
  label: "prf:su3-goldstone-cloud-and-unit-tetrahedron-weight",
  of: "thm:su3-goldstone-cloud-and-unit-tetrahedron-weight",
  title:
    "Pion-weight linear elimination, cleared rational-propagator square factorization, recoil threshold cancellation, and cyclic-generator homomorphism uniqueness",
  uses: [
    "thm:su3-goldstone-cloud-and-unit-tetrahedron-weight",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.SU3GoldstoneCloudAndF31UnitWeightBridge.su3_goldstone_cloud_and_f31_unit_weight_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked item-by-item over commutative rings and strict linearly ordered commutative rings in `QOU/StandardModel/SU3GoldstoneCloudAndF31UnitWeightBridge.lean` (`su3_goldstone_cloud_and_f31_unit_weight_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`).",
    },
  ],
});
