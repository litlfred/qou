import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exceptional-algebras-local-modules",
  title: "Proof of the list of modules over the algebras of type $E_6$ and $E_8$",
  uses: ["prop:exceptional-algebras-local-modules", "prop:exceptional-algebras-level-k"],
});
