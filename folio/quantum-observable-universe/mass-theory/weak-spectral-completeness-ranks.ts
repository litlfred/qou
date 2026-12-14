import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weak-spectral-completeness-ranks",
  title: "Ranks of the joint electroweak projectors and the pure cell-content trace",
  interprets: "prop:weak-spectral-completeness",
  uses: ["prop:weak-spectral-completeness", "thm:hoefsmit-ew-cell-content"],
  tags: ["electroweak", "seminormal-form", "ranks", "cell-content", "frobenius-schur"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Item 4 (the ranks $11, 9^{\\times 6}, 11$) and the pure-vector trace moved here from `prop:weak-spectral-completeness` under the result-completeness standing rule (3): the argument is a finite count in the seminormal basis (checked exactly by `computations/substrate/weak_spectral_joint_ranks_h6.py`) and has no Lean proof yet." },
  ],
});
