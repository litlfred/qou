import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:bond-uses-one-fundamental-port",
  title: "Backup (retired 2026-12-04): W6, a nuclear bond uses one fundamental port",
  lean: { ref: "qou:QOU.Nuclear.BondFundamentalPortConjecture.BondUsesOneFundamentalPort" },
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(2026-12-05)\" after \"Valence-rule obstruction\"." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Backup, retired 2026-12-04 (owner card \"Retire W6 to a backup\").\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): strand_pair_stops_at_four, one_port_admits_seven in QOU/Nuclear/NuclearBindingConjectures.lean" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `BondUsesOneFundamentalPort` and theorems `share_of_W6`, `share_eq_two_mul_cap3Strand_of_W6` in [`BondFundamentalPortConjecture.lean`](../lean/QOU/Nuclear/BondFundamentalPortConjecture.lean). | Lean: [`BondPortNeutrality.lean`](../lean/QOU/Nuclear/BondPortNeutrality.lean); audit `docs/audits/2026-12-05-bond-port-count-valence-rule.md`." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-rdid: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
