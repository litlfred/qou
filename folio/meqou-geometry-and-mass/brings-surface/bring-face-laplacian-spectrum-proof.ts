import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-face-laplacian-spectrum",
  title: "Proof of the minimal polynomial and spectrum of the Bring face Laplacian",
  uses: ["lem:bring-face-laplacian-spectrum"],
  lean: { ref: "qou:QOU.Brings.DualLaplacianSpectrum.bring_face_laplacian_spectrum_every_item" },
});
