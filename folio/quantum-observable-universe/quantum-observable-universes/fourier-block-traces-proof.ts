import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fourier-block-traces",
  of: "prop:fourier-block-traces",
  title: "Proof of the block formula",
  uses: ["prop:fourier-block-traces"],
});
