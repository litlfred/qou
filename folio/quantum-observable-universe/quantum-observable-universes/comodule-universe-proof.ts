import { proof } from "../../schema/builders";

export default proof({
  label: "prf:comodule-universe",
  title: "Proof that the comodules of $\\mathcal{O}_q(\\mathrm{SU}(2))$ form a quantum observable universe",
  uses: ["thm:comodule-universe", "prop:objects-with-duals", "lem:qou-exists-axiom-1", "def:fundamental-object"],
  cites: ["majid1995", "kassel1995", "klimyk-schmudgen1997", "woronowicz1988"],
});
