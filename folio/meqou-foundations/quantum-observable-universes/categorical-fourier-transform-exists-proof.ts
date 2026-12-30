import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-fourier-exists",
  of: "prop:categorical-fourier-exists",
  title: "Proof that the Fourier transform exists",
  lean: { ref: "qou:QOU.Core.LaplaceProductObstruction.fourier_every_item" },
  uses: ["prop:categorical-fourier-exists", "prop:categorical-laplace-dual"],
});
