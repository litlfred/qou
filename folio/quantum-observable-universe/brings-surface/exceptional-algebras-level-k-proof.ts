import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exceptional-algebras-level-k",
  title: "Proof that the algebras of type $E_6$ and $E_8$ exist",
  uses: [
    "prop:exceptional-algebras-level-k",
    "prop:separable-algebras-level-k",
    "prop:type-d-algebra-level-k",
  ],
});
