import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bar-involution-c5-algebraic-identities",
  lean: { ref: "qou:QOU.HalfStepIdentities.half_step_identities_every_item" },
  interprets: "def:bar-involution",
  title:
    "Bar-symmetric algebraic identities: half-step factorization of $h$, Hoefsmit-Quantum-2 ($b^2 = 1 - 1/[2]_q^2$), and the $c_5$ closed form",
  uses: [
    "def:bar-involution",
    "prop:c5-involution-leibniz-decomposition",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elyd. Lean: HeckeTemperleyLieb/HalfStepIdentities.lean, over every commutative ring. Two sentences were not true or had no content and were replaced: that -3/2 is half the dimension of the non-sign Wedderburn blocks of S_3 (their dimensions are 1 and 4), and that c_5 is an outlier of a sequence c_k at the silver ratio (no such sequence is defined)." },
    {
      kind: "refined-framing",
      date: "2026-08-09",
      body:
        "**Corrected: the second factor is not $1/z$.** This remark " +
        "previously identified $q^{1/2}+q^{-1/2}$ as $1/z$. Written that " +
        "way, the identity escaped every search for the convention-C " +
        "formula for $z$, which is why the excision needed a second pass to " +
        "reach it \u2014 the number was right there under a name that did " +
        "not match what was being looked for. The prose above states the " +
        "distinction; that an earlier version asserted the identification " +
        "is recorded here per \u00a74d.",
    },
  ],
  tags: [
    "bar-invariance",
    "c5",
    "hoefsmit-quantum-2",
    "skein",
    "wedderburn",
  ],
});
