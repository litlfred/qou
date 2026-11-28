import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-qcg-fusion-identity",
  title: "Proof of q-Clebsch–Gordan fusion identity $[3]_q\\cdot[4]_q = [2]_q + [4]_q + [6]_q$",
  uses: ["prop:meson-qcg-fusion-identity"],
});
