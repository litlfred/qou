import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:full-twist-block-support",
  title: "Elements fixed by the full twist live on the blocks of content sum zero",
  proofs: ["prf:full-twist-block-support"],
  lean: { ref: "qou:QOU.BraidKnot.FullTwistBlockSupport.fullTwist_block_support_complete" },
  uses: ["conj:categorical-neutrality-saturated-shells"],
  cites: ["mathas1999", "murphy1992"],
  tags: ["full-twist", "seminormal", "content", "block-support", "magic-numbers"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved (braid pullback series, brief B: the T1 reduction of conj:categorical-neutrality-saturated-shells). Lean: QOU/BraidsAndKnots/FullTwistBlockSupport.lean, sorry-free; fullTwist_fixed_iff uses propext/Classical.choice/Quot.sound, twoStrand_fixed_eq_zero uses propext only. It builds on SeminormalFullTwist.fullTwist_hoefsmitData (Δ_n² acts on S^μ by q^{2κ_μ})." },
  ],
});
