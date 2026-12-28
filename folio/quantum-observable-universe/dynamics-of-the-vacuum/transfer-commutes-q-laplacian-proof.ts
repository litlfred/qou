import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transfer-commutes-q-laplacian",
  title: "Proof that transfer matrices commute with the $q$-Laplacian",
  lean: { ref: "qou:QOU.QuantumGroup.CovariantQLaplacian.transfer_commutes_every_item" },
  uses: ["prop:transfer-commutes-q-laplacian"],
});
