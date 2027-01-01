import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-laplacian-diagonal-by-degree",
  title: "Proof that the $q$-Laplacian is diagonal by degree",
  uses: ["prop:q-laplacian-diagonal-by-degree"],
});
