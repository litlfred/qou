import { table } from "../../schema/builders";
export default table({
  label: "tbl:unified-iterative-correction-table-data",
  title: "Archived comparison of dedicated knot-factor and iterative Wedderburn accumulator binding routes",
  uses: ["rem:unified-iterative-correction"],
  tags: ["extracted-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-19", body: "**Producer identified (bean qou-ypq6).** The three model columns are `folio-assistant/computations/mass_qvalue_by_level.py` output, written to `folio-assistant/computations/mass-qvalue-by-level.witness.json` at commit `f3b72c3a4c` (2026-04-17, \"Generalize unified correction: LP-dual shadow prices, all partitions, A=1\"), under `data.mass_by_level[]`: `B_dedi` is `B_k5_MeV`, `B_unif` is `B_k5_unified_MeV`, and `Sum_lambda B_lambda` is `delta_22_unified_MeV`. All 21 model cells match that witness to display rounding (D: 2.2236 / -16.446 / -16.446; Pb-208: 1630.8461 / 2592.237 / 798.1552). The run used the muon pin `q = 1.1099785955541805` (CODATA 2018), `K_PARTITION_MAX = 6` and the accumulator before the Pass-2 sign gate (qou-21oc). The producer and its witness are no longer in the tree, so the block has no live derivation. `B_unif` is a separate route (knot factor off, Wigner term off, accumulator on), not `B_dedi + Sum_lambda B_lambda`; that is why the identity the note below tests fails at four rows. The `B_AME` column is not from the witness: C-14 is listed 105.7 against AME2020 105.2845 (the witness itself carried 104.6584, the N-14 value)." },
    { kind: "status", date: "2026-09-19", body: "Superseded on 2026-12-19 by the provenance note above: a six-path corpus-grep on 2026-09-19 found no producer, because it was deleted from the tree; the history search found it. That note's remaining measurements (three `B_AME` cells against AME2020; none of the three live `unified`-named objects is this `B_unif`; both model columns are excluded as consolidated binding routes, `docs/audits/2026-09-05-binding-route-consolidation-no-knot-selection.md`) still hold." },
  ],
});
