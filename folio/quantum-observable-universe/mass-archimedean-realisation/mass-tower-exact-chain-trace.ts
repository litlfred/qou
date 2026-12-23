import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-tower-exact-chain-trace",
  title: "Exact traces of the atom word and what the tower adds",
  interprets: "ident:mass-endomorphism-tower",
  lean: { ref: "qou:QOU.Brings.AtomWordCut.chain_paired_tr", validation: "not_checked" },
  tags: ["mass-tower", "markov-trace", "hecke", "factorization"],
  uses: ["ident:mass-endomorphism-tower"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body:
        "Bean `qou-n93b`; owner card 2026-11-29 (add the drafted remark). " +
        "Lean: `QOU/BringsSurface/AtomWordCutTrace.lean` (`chain_tr`, `chain_paired_tr`, `slot_window_ratio`), " +
        "`LocalSlotProjectors.lean` (`trace_slot_decomp`), `ChainTraceProduct.lean`, `RewritingDictionary.lean`. " +
        "Probes `computations/probes/local_hamiltonian/exact_atom_trace.py` (exact O(A) evaluator, checked against direct H_6) " +
        "and `closed_alpha_probe.py`.",
    },
  ],
});
