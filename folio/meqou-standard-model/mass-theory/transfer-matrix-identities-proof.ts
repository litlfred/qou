import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transfer-matrix-identities",
  title: "Proof of Transfer matrix identities: $T_{pp}T_{nn} = I$ and $T_{pn}^2 = [2]_q^2/4 \\cdot I$",
  uses: ["prop:transfer-matrix-identities"],
});
