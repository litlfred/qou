import { proof } from "../../schema/builders";

export default proof({
  label: "prf:feynman-eigenbasis-decomposition",
  title: "Proof of eigenbasis decomposition for the Feynman amplitude",
  cites: ["jimbo1986"],
  uses: ["lem:feynman-eigenbasis-decomposition"],
});
