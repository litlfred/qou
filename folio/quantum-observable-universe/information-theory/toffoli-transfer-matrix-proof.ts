import { proof } from "../../schema/builders";

export default proof({
  label: "prf:toffoli-transfer-matrix",
  title: "Proof of the massive Toffoli transfer matrix $M(q)$ and the q-AND polynomial $P_{7,6}(q)$",
  uses: ["prop:toffoli-transfer-matrix"],
});
