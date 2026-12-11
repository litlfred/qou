import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jet-prolongation-categorical-jet",
  title: "Proof that the base algebra is a direct summand of $J^1(S)$",
  uses: ["lem:jet-prolongation-categorical-jet"],
});
