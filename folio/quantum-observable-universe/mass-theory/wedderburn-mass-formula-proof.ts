import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-mass-formula",
  title: "Proof of Three-invariant atomic mass formula",
  uses: ["thm:wedderburn-mass-formula"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Relocated from the proof prose (bean qou-20b9; owner rule: no measured value in a formal proof; ruling 2026-11-29, empirical comparisons leave proofs): Step 4 said the weights are \"evaluated at $q_0$, and the scale is fixed by $m_e$: no fitted parameter enters\"; the closing paragraph said \"The numerical agreement of this formula with measured atomic masses across the nuclide table is an empirical cross-check, not part of the proof.\" A comparison remark can carry the cross-check once its witness (atom-mass-complete-wedderburn.witness.json, absent) is regenerated." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): is the degree-two baryon weight\n([degree-2 weight](#prop:degree-two-baryon-weight))" },
    {
      kind: "caveat",
      body: "The certifying witness previously cited for the nuclide-table cross-check (atom-mass-complete-wedderburn.witness.json) is absent from computations/; its regeneration is an open follow-up.",
    },
  ],
});
