import { chapter, section } from "../../schema/builders";

/**
 * §2 Unital Gröbner Bases of Leitner & Pawloski, arXiv:math/0409565v2
 * (pp. 2–9), one block per item in the paper's order and with its numbering:
 * the standing hypothesis, Definition 3 (3.1–3.6), the remark on the division
 * algorithm, Definition 4, the division algorithm, Definition 5 (5.1–5.3) and
 * the remark after it, Lemma 6 and its proof, the proof of Theorem 2,
 * Proposition 7, Theorem 8 and Corollary 9 with their proofs.
 *
 * Restored 2026-11-28 (owner ruling "Restore to paper, move extras"). The two
 * parallel generations of blocks and the third chapter were retired; the
 * jet-stratified block moved to quantum-observable-universe.
 */
export default chapter({
  title: "Unital Gröbner Bases",
  label: "chap:ugb",
  sections: [
    section({
      title: "Unital Gröbner Bases",
      label: "sec:ugb-unital-groebner-bases",
      lead: true,
      blocks: [
        "ugb-standing-hypothesis",
        // Definition 3
        "monomial",
        "monomial-basis",
        "leading-term-data",
        "monomial-ordering",
        "admissible-system",
        "divisibility",
        "division-algorithm-remark",
        // Definition 4 and the division algorithm
        "remainder-module",
        "division-algorithm",
        // Definition 5
        "groebner-basis",
        "unital",
        "s-polynomial",
        "unital-remark",
        // Lemma 6, then the proof of Theorem 2
        "generator-choice-lemma",
        "generator-choice-lemma-proof",
        "erratum-ugb-lemma6-lean",
        "ugb-main-theorem-proof",
        // Proposition 7, Theorem 8, Corollary 9
        "s-polynomial-decomposition",
        "s-polynomial-decomposition-proof",
        "erratum-ugb-prop7-lean",
        "buchberger",
        "buchberger-proof",
        "buchberger-converse-source-argument",
        "buchberger-commutative-ground-remark",
        "pbw-corollary",
        "pbw-corollary-proof",
      ],
    }),
    section({
      title: "Unital Gröbner Bases in h-adically Complete Algebras",
      label: "sec:ugb-hadic",
      blocks: [
        "hadic-intro",
        "hadic-setting",
        "hadic-topological-basis",
        "hadic-topological-basis-proof",
        "hadic-groebner",
        "hadic-groebner-proof",
      ],
    }),
  ],
});
