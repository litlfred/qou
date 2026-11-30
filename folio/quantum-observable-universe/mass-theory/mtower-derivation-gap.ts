import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-derivation-gap",
  title: "What the mass tower does not yet derive",
  interprets: "prop:mass-endomorphism-tower",
  uses: ["prop:mass-endomorphism-tower", "def:mass-identity", "conj:mtower-radial-trace-log"],
  tags: ["mass-tower", "open-problem"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Owner ruling 2026-11-30 (F3c): \"Record the gap as open and keep production on S (Recommended)\". Production code and the dashboard are unchanged. The $B/A$ values are dimensionless diagnostics from `docs/audits/2026-11-30-f6-markov-invariant-mass.md` (K = 6); owner 2026-11-30 \"Remarks only (Recommended)\". Recurrence question: bean `qou-mtrc`." },
  ],
});
