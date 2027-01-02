import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-neutrino-self-dual",
  title: "The right-handed neutrino is its own antiparticle",
  tags: ["neutrino", "majorana", "antiparticle", "one-generation", "axioms"],
  proofs: ["prf:sm-neutrino-self-dual"],
  cites: ["weinberg1979"],
  lean: { ref: "qou:QOU.StandardModel.Axioms.neutrino", validation: "leanok" },
  uses: ["def:sm-neutrino", "def:standard-model"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner Carl 2026-12-29: taps \"Yes, start now\" (16:54 UTC) and \"Yes, prepare the page and a PR\" (17:17 UTC, card cmsg_01CLiYvjTLE97k3bqmy2GDQMSxo3gFK1tsHqQ7gKW9e978). The Lean theorem takes QOU.StandardModel.Axioms as its hypothesis, with a balanced structure for the time operator of the preamble. Epic qou-8are." },
  ],
});
