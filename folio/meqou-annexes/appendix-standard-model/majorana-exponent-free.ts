import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:majorana-exponent-free",
  title: "The ring relations do not fix the exponent of the Majorana scale",
  lean: {
    ref: "qou:QOU.StandardModel.MajoranaExponentOrder.majorana_exponent_free",
    validation: "leanok",
  },
  uses: ["def:majorana-condensate-scale"],
  proofs: ["prf:majorana-exponent-free"],
  tags: ["appendix", "standard-model", "neutrino", "seesaw"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 19:55:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7i4tTQWFrcaxQJYDjdHaW8, option \"Yes, all twelve\"). Split off from the former conjecture on the Majorana scale. Item 1 is `seesaw_scale_exponent_free`, item 2 is `exponent_eq_zero_of_specialisation`." },
  ],
});
