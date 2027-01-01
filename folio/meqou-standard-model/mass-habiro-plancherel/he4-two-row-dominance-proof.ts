import { proof } from "../../schema/builders";

export default proof({
  label: "prf:he4-two-row-dominance",
  title: "Proof that the two-row stratum carries the whole $^4\\mathrm{He}$ Markov trace",
  uses: [
    "prop:he4-two-row-dominance",
    "def:two-row-stratum",
    "meqou-foundations:thm:jones-markov-trace",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "The weights are cited from the Jones-Markov theorem at n = 12 (owner card 2027-01-01, option \"A Start now (Recommended)\"; proposal docs/audits/2027-01-01-schur-weyl-consolidation-proposal.md; bean qou-ptel). Statement and Lean reference unchanged." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"which is cited; its Lean statement is pending.\"" },
  ],
});
