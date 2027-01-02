import { proof } from "../../schema/builders";

export default proof({
  label: "prf:type-d-algebra-local-modules",
  title: "Proof of the list of modules over the algebras of type $D$ and of the duality of the split pair",
  uses: ["prop:type-d-algebra-local-modules", "prop:exceptional-algebras-local-modules"],
});
