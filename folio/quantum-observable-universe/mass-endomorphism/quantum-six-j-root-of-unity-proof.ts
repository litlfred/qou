import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-six-j-root-of-unity",
  title: "Proof of the pentagon and orthogonality at a root of unity",
  uses: ["prop:quantum-six-j-root-of-unity", "prop:quantum-six-j-identities"],
});
