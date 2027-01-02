import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-neutrino-self-dual",
  label: "prf:sm-neutrino-self-dual",
  title: "Proof that the right-handed neutrino is its own antiparticle",
  lean: { ref: "qou:QOU.StandardModel.Axioms.neutrino", validation: "leanok" },
  uses: ["prop:sm-neutrino-self-dual", "prop:sm-charge", "meqou-foundations:def:independent-strands", "meqou-foundations:def:elementary-strand", "meqou-foundations:prop:strands-split"],
});
