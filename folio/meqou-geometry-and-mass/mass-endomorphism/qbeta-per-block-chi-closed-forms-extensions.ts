import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qbeta-per-block-chi-closed-forms-extensions",
  interprets: "conj:qbeta-per-block-chi-closed-forms",
  title: "Extensions of the per-block character closed forms",
  lean: { ref: "qou:QCalculus.PerBlockTraceExtensions.per_block_extensions_every_item" },
  uses: ["conj:qbeta-per-block-chi-closed-forms"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxa. Lean: QCalculus/PerBlockTraceExtensions.lean, over every commutative ring where the statement allows it. Two corrections. The surrogate closed form and its Taylor coefficients were those of the grouped word, while the conjecture uses the word (s0 s1^-1)^3 since 2026-09-07. The recursion of Extension 5 was attributed to z(q) without saying which: it is not the one of the canonical z, whose linear coefficient is 1. The sentence that the c_k recursion page has the same recursion is removed, since that page has a different one." },
  ],
});
