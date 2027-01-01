import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sirlin-outer-dressing-endpoint",
  title: "Sirlin's first-order outer factor turns negative at the electron endpoint",
  lean: { ref: "qou:QOU.StandardModel.NeutronOuterDressingEndpoint.dressed_rate_negative" },
  proofs: ["prf:sirlin-outer-dressing-endpoint"],
  cites: ["sirlin1967"],
  tags: ["beta-decay", "radiative-corrections"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of conj:neutron-outer-radiative-dressing by the one-rule ruling of 2027-01-01 (owner card tap 16:52:05Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM74SCekX9hU3DFztbkaTRYE, \"Yes, all five, one PR each\"). Items 1 and 2 are dressed_rate_negative and no_nonneg_dressing, item 3 is emission_integral, all in QOU/Transcendental/StandardModel/NeutronOuterDressingEndpoint/ and already on main. Bean qou-lpih. No number changes." },
  ],
});
