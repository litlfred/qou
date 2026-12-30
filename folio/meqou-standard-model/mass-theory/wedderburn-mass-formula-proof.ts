import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-mass-formula",
  title: "Proof of Three-invariant Wedderburn functional of a transfer chain",
  uses: ["thm:wedderburn-mass-formula", "meqou-foundations:prop:hoefsmit-seminormal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"Formal check: `extra_partitions_of_four_le` (the partition facts; the block–partition correspondence is cited).\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"Formal check: `qInt3_mul_h`, `hecke_sq`, `weights_relation`, `wedderburnFunctional_eq`.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"Formal check: `phi1_eq`, `phi2_eq`, `phi2_add_phi3`.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"Formal check: `det_transfer`, `trace_transfer`.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"Formal check: `transfer_mul`, `transfer_chain`, `epsSym_chain`, `epsAlt_chain`.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"Formal check: `epsSym_mul`, `epsAlt_mul`.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The headline formal statement `three_invariant_readouts` bundles items 1–3 at every position $i$.\"" },
    { kind: "note", date: "2026-12-07", body: "Relocated from the proof prose (bean qou-20b9; owner rule: no measured value in a formal proof; ruling 2026-11-29, empirical comparisons leave proofs): Step 4 said the weights are \"evaluated at $q_0$, and the scale is fixed by $m_e$: no fitted parameter enters\"; the closing paragraph said \"The numerical agreement of this formula with measured atomic masses across the nuclide table is an empirical cross-check, not part of the proof.\" A comparison remark can carry the cross-check once its witness (atom-mass-complete-wedderburn.witness.json, absent) is regenerated." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): is the degree-two baryon weight\n([degree-2 weight](#prop:degree-two-baryon-weight))" },
    {
      kind: "caveat",
      body: "The nuclide-table cross-check has no certifying witness: atom-mass-complete-wedderburn.witness.json is not in computations/ and needs to be regenerated.",
    },
  ],
  lean: { ref: "qou:QOU.WedderburnFunctional.wedderburn_functional_every_item" },
});
