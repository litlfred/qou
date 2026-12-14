import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:t-beta-markov-frobenius-collapse",
  label: "rem:t-beta-markov-frobenius-collapse-context",
  title: "Where the twisted-form hypotheses come from, why the twist is needed, and the $\\mathfrak{Q}_\\beta$ reading",
  uses: [
    "prop:t-beta-markov-frobenius-collapse",
    "prop:markov-gram-star-positive",
    "prop:frobenius-gram-matrix",
  ],
  cites: ["wenzl1988"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement of prop:t-beta-markov-frobenius-collapse (owner standing rule 2026-12-11, rules 2–4): the source of hypotheses (I) and (P), the null cone at z = q³/(q²+1) as the blocks with three or more rows (general n not formalised, bean qou-ifuw), the untwisted counterexample, the c_k invariance and the categorical reading. The untwisted value is Lean-proved as QOU.MassTheory.Backing.FrobeniusGramMatrix.untwisted_neg (tr_M((L₊ − L₋)²) = −2(q⁴+q²+1)u² with (q²+1)u = 1); the n = 3 case of (P) and its null cone is prop:markov-gram-star-positive.",
    },
  ],
  tags: ["markov-trace", "frobenius", "q-beta", "min-norm"],
});
