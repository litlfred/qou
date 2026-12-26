import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:generation-label-a4-line",
  title: "If the Prym class of Bring's curve is S4-invariant up to sign, it lies on the A4 line",
  lean: { ref: "qou:QOU.StandardModel.GenerationLabelConditional.s4SignInvariant_iff" },
  uses: ["prop:ckm-fibre-is-h1-multiplicity-plane", "def:brings-surface"],
  tags: ["generations", "brings-surface", "a4", "conditional"],
  proofs: ["prf:generation-label-a4-line"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers GenerationLabelConditional (audit docs/audits/2026-12-05-generation-label-on-su2-bring-pair.md). The S4 sign-invariance of the Prym class is a hypothesis predicate with no instance; nothing here derives the class. Sorry-free, no measured value." },
  ],
});
