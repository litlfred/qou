import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wz-eps-laplacian-vanishes",
  title: "Proof that the second-order Wess–Zumino Laplacian vanishes",
  lean: { ref: "qou:QOU.QuantumGroup.QuantumPlaneWZ.wz_eps_every_item" },
  uses: ["prop:wz-eps-laplacian-vanishes"],
});
