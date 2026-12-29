import { proof } from "../../schema/builders";

export default proof({
  label: "prf:oq-su2-universal-frame",
  title: "Proof that the comodules determine $\\mathcal{O}_q(\\mathrm{SU}(2))$",
  uses: ["prop:oq-su2-universal-frame", "prop:strands-determine-aether", "prf:comodule-universe", "prf:haar-pairing-time"],
  cites: ["majid1995"],
});
