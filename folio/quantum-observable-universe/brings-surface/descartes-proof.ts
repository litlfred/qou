import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes",
  title: "Proof of Descartes theorem",
  uses: ["thm:descartes", "prop:brings-is-qou"],
});
