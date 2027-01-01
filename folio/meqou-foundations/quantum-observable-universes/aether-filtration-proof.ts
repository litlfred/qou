import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aether-filtration",
  title: "Proof that the aether is a union of levels with compatible duals",
  uses: ["thm:aether-filtration", "thm:comodule-universe", "lem:qou-exists-axiom-1"],
});
