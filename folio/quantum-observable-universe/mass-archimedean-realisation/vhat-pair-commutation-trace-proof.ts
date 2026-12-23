import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vhat-pair-commutation-trace",
  title: "Proof of Pair commutation at the traced-volume level: $\\hat V_i \\hat V_j = \\hat V_j \\hat V_i$ in $\\mathbb{Z}[q^{\\pm 1/2}, z]$",
  uses: ["lem:vhat-pair-commutation-trace"],
});
