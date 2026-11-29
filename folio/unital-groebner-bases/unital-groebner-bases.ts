import { paper, chapterRef } from "../schema/builders";

/**
 * Unital Gröbner Bases over Arbitrary Commutative Ground Rings
 *
 * Paper by Frederick Leitner and Robert Pawloski (arXiv:math/0409565v2).
 * Proves that quotients A/I are free R-modules when I has a unital
 * Gröbner basis, and obtains PBW over commutative rings as a corollary.
 *
 * Restored to the paper on 2026-11-28 (owner ruling "Restore to paper, move
 * extras"): two chapters for the paper's §1 and §2, one block per item in the
 * paper's order and numbering, the original title (the source's own title line
 * misspells "Aribtrary"), and the paper's six references.
 */
export default paper({
  title: "Unital Gröbner Bases over Arbitrary Commutative Ground Rings",
  authors: ["Frederick Leitner", "Robert Pawloski"],
  affiliations: ["University of Arizona"],
  date: "2004-10-14",
  abstract:
    "Let $R$ be a commutative ring with unity and let $A$ be a not necessarily " +
    "commutative $R$-algebra which is free as an $R$-module.  If $I$ is an ideal " +
    "in $A$, one can ask when $A/I$ is also free as an $R$-module.  We show that " +
    "if $A$ has an admissible system and $I$ has a unital Gröbner basis then $A/I$ " +
    "is free as an $R$-module.  We prove a version of Buchberger's theorem over $R$ " +
    "and, as a corollary, we obtain a Gröbner basis proof of the " +
    "Poincaré--Birkhoff--Witt Theorem over a commutative ground ring.",
  // The three leading-term operators, bold as in the source
  // (`\mathbf{LM}`, `\mathbf{LC}`, `\mathbf{LT}`). Blocks write `\LM(f)`.
  macros: {
    LM: { tex: "\\mathbf{LM}", unicode: "LM" },
    LC: { tex: "\\mathbf{LC}", unicode: "LC" },
    LT: { tex: "\\mathbf{LT}", unicode: "LT" },
  },
  chapters: [
    chapterRef({ dir: "introduction" }),
    chapterRef({ dir: "unital-groebner-bases-chapter" }),
  ],
});
