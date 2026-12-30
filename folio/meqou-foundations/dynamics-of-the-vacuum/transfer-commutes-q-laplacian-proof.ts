import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transfer-commutes-q-laplacian",
  title: "Proof that transfer matrices commute with the $q$-Laplacian",
  uses: ["prop:transfer-commutes-q-laplacian"],
});
