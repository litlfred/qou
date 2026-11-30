import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:mtower-verma-origin",
  title: "Premise $P_f$: the slot functional is bar covariant and the radial factor has Verma log-determinant form",
  uses: ["prop:mtower-radial-trace-log","def:mass-identity"],
  tags: ["mass-tower","verma-module","open-problem"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "OPEN. Narrowed after F10c to premise P plus the log-det form (F3f R2); sharpened after O1 to P_f (slot functional only), owner 2026-11-30 \"Apply sharpening (Recommended)\". Owner 2026-11-30: \"Conditional on P (Recommended)\". It is kept as a named conjecture rather than a silent premise, so the open input stays visible. Evidence for the exponent match: R1, `computations/probes/mtower/f3f_radial_tensor_probe.out.txt`. Refutation of the strand-tower route: `QOU/MassTheory/MTower/SlotTransport.lean` (`functional_affine`; front F3d). Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound." },
    { kind: "note", date: "2026-11-30", body: "Open flags as work items (owner directive 2026-11-30: \"acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items.\"): the remaining inputs after the gap-1 analysis (PR #10543) are (a) radial levels = one-strand framings and (S2) the exclusion statistic, bean qou-uptl. The statement is unchanged (owner: \"Merge as is\")." },
  ],
});
