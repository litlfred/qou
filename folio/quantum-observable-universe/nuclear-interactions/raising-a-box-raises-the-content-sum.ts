import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:raising-a-box-raises-the-content-sum",
  title: "Moving a box to a higher row increases the sum over the boxes of any increasing function of the content",
  lean: { ref: "qou:QOU.Nuclear.WignerContentOrdering.energy_lt_boxMove" },
  proofs: ["prf:raising-a-box-raises-the-content-sum"],
  uses: ["prop:two-row-content-spin-casimir", "prop:wigner-coefficient-from-channel-split"],
  cites: ["wigner1937"],
  tags: ["young-diagram", "content-sum", "wigner-su4", "ordering"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, spin-isospin cluster). Lean, sorry-free: `WignerContentOrdering.energy_lt_boxMove`, `contentSum_lt_boxMove`, `heckeJM_lt_boxMove`. The Lean statement does not ask that f or f' be a partition." },
  ],
});
