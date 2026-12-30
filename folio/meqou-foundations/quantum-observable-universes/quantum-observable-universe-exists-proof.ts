import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-observable-universe-exists",
  title: "Proof of existence of quantum observable universes",
  uses: [
    "prop:quantum-observable-universe-exists",
    "def:quantum-observable-universe",
    "thm:comodule-universe",
    "prop:oq-su2-universal-frame",
  ],
});
