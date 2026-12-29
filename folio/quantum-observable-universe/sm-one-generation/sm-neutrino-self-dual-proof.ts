import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-neutrino-self-dual",
  label: "prf:sm-neutrino-self-dual",
  title: "Proof that the right-handed neutrino is its own antiparticle",
  lean: { ref: "qou:QOU.NeutrinoFromStrands.neutrino", validation: "leanok" },
  uses: ["prop:sm-neutrino-self-dual", "prop:sm-charge", "def:independent-strands", "def:elementary-strand"],
});
