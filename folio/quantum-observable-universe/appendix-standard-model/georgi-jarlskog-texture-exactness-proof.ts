import { proof } from "../../schema/builders";

export default proof({
  label: "prf:georgi-jarlskog-texture-exactness",
  of: "prop:georgi-jarlskog-texture-exactness",
  title: "Proof of in the Georgi-Jarlskog texture the product relation is exact while an exact factor of three between the heavier eigenvalues forces a massless lightest one",
  lean: { ref: "qou:QOU.StandardModel.GeorgiJarlskogTextureExact.gj_vieta" },
  uses: ["prop:georgi-jarlskog-texture-exactness"],
});
