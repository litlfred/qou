import { proof } from "../../schema/builders";

export default proof({
  label: "prf:modal-plain-norm-bounds-fail",
  title: "Proof that the plain-norm bounds fail",
  uses: ["prop:modal-plain-norm-bounds-fail", "def:q-fourier-model"],
});
