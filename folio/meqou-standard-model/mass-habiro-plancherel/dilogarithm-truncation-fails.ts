import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dilogarithm-truncation-fails",
  title: "No truncated $q$-product gives the trace of the quantum dilogarithm",
  tags: ["quantum-dilogarithm", "truncation", "markov-trace"],
  uses: ["meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation", "prop:cell-depth-truncation", "meqou-geometry-and-mass:prop:braid-trace-never-zero"],
  lean: { ref: "qou:QOU.Transcendental.MassTheory.DilogarithmTruncation.limit_exists_and_no_truncation" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Replaces the former conj:quantum-dilogarithm-stratified (tr_M(Phi_q(z) T_w) equals the trace with the product cut at the NF support depth). Lean QOU/Transcendental/MassTheory/DilogarithmTruncation.lean: limit_exists_and_no_truncation (both parts); the monotone partial products are in QOU/MassTheory/PartialProductMonotone.lean. Literature: elementary, monotone convergence.",
    },
  ],
});
