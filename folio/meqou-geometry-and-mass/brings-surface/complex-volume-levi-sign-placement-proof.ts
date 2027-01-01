import { proof } from "../../schema/builders";

export default proof({
  label: "prf:complex-volume-levi-sign-placement",
  of: "prop:complex-volume-levi-sign-placement",
  title: "Proof: Chiral knot complements versus the unit tangent bundle for the Levi grading sign",
  uses: ["prop:complex-volume-levi-sign-placement"],
  lean: {
    ref: "qou:QOU.StandardModel.ComplexVolumeSign.complex_volume_sign_placement",
  },
});
