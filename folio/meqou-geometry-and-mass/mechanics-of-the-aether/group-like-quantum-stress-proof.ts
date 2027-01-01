import { proof } from "../../schema/builders";

export default proof({
  label: "prf:group-like-quantum-stress",
  title: "Proof that group-likes carry no quantum stress",
  uses: ["lem:group-like-quantum-stress"],
});
