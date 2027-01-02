import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-no-hidden-label",
  title: "No hidden label on the neutrino",
  tags: ["neutrino", "majorana", "lepton-number", "aether", "axioms"],
  proofs: ["prf:sm-no-hidden-label"],
  lean: { ref: "qou:QOU.NeutrinoFromStrands.no_hidden_label", validation: "leanok" },
  uses: ["def:standard-model", "meqou-foundations:def:universal-frame", "def:sm-neutrino"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner Carl 2026-12-29 17:14 UTC: \"S0 and S1 leave room for a hidden label.--> hidden = unknown? have you looked at aether ring?\"; tap \"Yes, prepare the page and a PR\" (17:17 UTC). The labelled category is QOU.NeutralCharge.Graded. The Volume I axioms alone do not exclude the label (by hand, docs/audits/2026-12-29-neutrino-from-strands.md, section 2). Epic qou-8are." },
  ],
});
