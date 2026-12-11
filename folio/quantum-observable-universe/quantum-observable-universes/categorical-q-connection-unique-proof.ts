import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-q-connection-unique",
  title: "Proof of uniqueness of the categorical $q$-connection",
  uses: ["prop:categorical-q-connection-unique", "def:categorical-q-connection"],
});
