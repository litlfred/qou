import { proof } from "../../schema/builders";

export default proof({
  label: "prf:infinitesimal-axiom-collapse",
  renamedFrom: ["prf:infinitesimal-relaxations-collapse"],
  title: "Proof that infinitesimal relaxations collapse to the strict axioms",
  of: "prop:infinitesimal-axiom-collapse",
  uses: ["prop:infinitesimal-axiom-collapse"],
});
