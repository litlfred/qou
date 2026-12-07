import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-gap-collapse",
  title: "Proof of the quantum gap collapse",
  uses: ["thm:quantum-gap-collapse", "def:classical-limit-functor"],
});
