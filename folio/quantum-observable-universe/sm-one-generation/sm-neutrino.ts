import { definition } from "../../schema/builders";

export default definition({
  label: "def:sm-neutrino",
  defines: ["right-handed-neutrino", "lepton-doublet", "higgs-value", "left-handed-neutrino"],
  title: "The neutrino from three strands",
  tags: ["neutrino", "lepton", "higgs", "one-generation", "axioms"],
  lean: { ref: "qou:QOU.NeutrinoFromStrands.Ladders.nuR", validation: "leanok" },
  uses: ["def:standard-model", "prop:sm-charge", "def:exterior-states"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 16:54 UTC: \"and link neturtrino back to category defn?\"; tap \"Yes, prepare the page and a PR\" (17:17 UTC, card cmsg_01CLiYvjTLE97k3bqmy2GDQMSxo3gFK1tsHqQ7gKW9e978). The Lean target covers item 1; the doublet is doubletIso and the pairing is doubletHiggs in the same file. The Higgs value lives in a larger category and has no Lean model. Epic qou-8are." },
  ],
});
