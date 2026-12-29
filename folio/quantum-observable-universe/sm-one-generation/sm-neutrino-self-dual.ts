import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-neutrino-self-dual",
  title: "The right-handed neutrino is its own antiparticle",
  tags: ["neutrino", "majorana", "antiparticle", "one-generation", "axioms"],
  proofs: ["prf:sm-neutrino-self-dual"],
  cites: ["weinberg1979"],
  lean: { ref: "qou:QOU.NeutrinoFromStrands.neutrino", validation: "leanok" },
  uses: ["def:sm-neutrino", "def:standard-model", "prop:sm-charge", "def:independent-strands", "def:elementary-strand"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: taps \"Yes, start now\" (16:54 UTC) and \"Yes, prepare the page and a PR\" (17:17 UTC, card cmsg_01CLiYvjTLE97k3bqmy2GDQMSxo3gFK1tsHqQ7gKW9e978). The Lean theorem takes the consequences of S0 and S1 as hypotheses; no Lean model has V, W and L together yet (qou-sm3a). Epic qou-8are." },
  ],
});
