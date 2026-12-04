import { chapter, section } from "../../schema/builders";

/**
 * §1 Introduction of Leitner & Pawloski, arXiv:math/0409565v2 (pp. 1–2), in the
 * paper's order: the opening paragraph, Example 1 (1.1, 1.2), the discussion
 * leading to Theorem 2, Theorem 2, and the closing remark. Theorem 2 is proved
 * in §2, after Lemma 6, as in the paper. Restored 2026-11-28 (owner ruling
 * "Restore to paper, move extras").
 */
export default chapter({
  title: "Introduction",
  label: "chap:ugb-introduction",
  sections: [
    section({
      title: "Introduction",
      label: "sec:ugb-introduction",
      lead: true,
      blocks: [
        "ugb-intro",
        "ugb-example-polynomial",
        "ugb-example-pbw",
        "ugb-intro-discussion",
        "ugb-main-theorem-statement",
        "erratum-ugb-theorem2-lean",
        "ugb-remark-left-ideals",
      ],
    }),
  ],
});
