import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brings-contact-manifold-not-s3",
  of: "prop:brings-contact-manifold-not-s3",
  title: "Proof that the contact manifold is not the three-sphere",
  uses: ["prop:brings-contact-manifold-not-s3"],
  lean: { ref: "qou:QOU.Eightfold.CircleBundleBettiObstruction.descartes_forces_b1_pos" },
});
