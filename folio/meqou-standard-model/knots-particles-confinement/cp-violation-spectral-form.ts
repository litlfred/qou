import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cp-character-ratio-writhe",
  renamedFrom: ["conj:cp-violation-spectral-form"],
  title: "The alternating-to-symmetric character ratio of a braid depends only on its length and writhe",
  uses: ["prop:pauli-factor-wedderburn", "prop:antiparticle-crossing-reversal"],
  tags: ["cp-violation", "delta-cp", "alternating-block", "writhe", "one-dimensional-character"],
  proofs: ["prf:cp-character-ratio-writhe"],
  lean: { ref: "qou:QOU.Observations.CPWritheRatio.writhe_ratio_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Observations.CPWritheRatio.writhe_ratio_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
    { kind: "status", date: "2026-12-15", body: "Restated as a proposition and proved (issue #14945, class-B braid pullback). Owner card tap 17:32:25Z 2026-12-15, verbatim option \"That, plus bin refuted blocks\" on \"Open a draft math PR proving the four new braid lemmas from the table?\" (thread \"Pull back the other mixed-language conjectures\"). The 2026-11-28 audit (chunk C, `unknot_braid_deltaCP`) found the old conjecture false: the ratio depends on the braid word, not on its closure, so amphicheiral closures need not give zero. This proposition is the braid side that survives. The old wording and its vacuous Lean sibling are in the Recycle Bin (fsh-guts `retired-blocks/observations/`). Lean: `QOU.Observations.CPWritheRatio.alt_mul_pow_pos`, `append_pos`, `nPos_add_nNeg`." },
  ],
});
