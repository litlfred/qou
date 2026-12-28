import { proof } from "../../schema/builders";

export default proof({
  label: "prf:covariant-q-laplacian-central",
  title: "Proof that the covariant $q$-Laplacian is central",
  lean: { ref: "qou:QOU.QuantumGroup.CovariantQLaplacian.laplacian_central_every_item" },
  uses: ["prop:covariant-q-laplacian-central"],
});
