import { proof } from "../../schema/builders";

export default proof({
  label: "prf:su2-bundle-sphere-trivial",
  title: "Proof that every principal SU(2)-bundle over the sphere is trivial",
  uses: ["prop:su2-bundle-sphere-trivial"],
});
