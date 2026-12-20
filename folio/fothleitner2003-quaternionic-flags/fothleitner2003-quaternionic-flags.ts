import { paper, chapterRef } from "../schema/builders";

/**
 * Geometry of Four-Vector Fields on Quaternionic Flag Manifolds
 *
 * P. Foth and F. Leitner, Comm. Math. Phys. 238 (2003) 119–140, arXiv math/0104104v3
 * [fothleitner2003]. This folio mirrors the paper section by section, with the
 * paper's numbering in each block title. Errors in the source are kept as printed
 * and corrected in explicit errata, collected in the Errata chapter (issue #11246).
 * The full text is mirrored from the arXiv TeX source (library/arxiv-math-0104104v3),
 * one block per numbered item, with the author's permission to publish it.
 */
export default paper({
  title: "Geometry of Four-Vector Fields on Quaternionic Flag Manifolds",
  authors: ["Philip Foth", "Frederick Leitner"],
  affiliations: [],
  date: "2003",
  abstract:
    "The purpose of this paper is to describe certain natural $4$-vector fields " +
    "on quaternionic flag manifolds, which geometrically determine the Bruhat cell " +
    "decomposition. These structures naturally descend from the symplectic group " +
    "$\\mathrm{Sp}(n)$, and are related to the dressing action given by the Iwasawa " +
    "decomposition of the general linear group over the quaternions, " +
    "$\\mathrm{GL}_n(\\mathbb{H})$.",
  macros: {},
  chapters: [
    chapterRef({ dir: "introduction" }),
    chapterRef({ dir: "quaternionic-matrices" }),
    chapterRef({ dir: "quatrisson-structures" }),
    chapterRef({ dir: "hp1" }),
    chapterRef({ dir: "flag-manifolds" }),
    chapterRef({ dir: "quatrisson-action" }),
    chapterRef({ dir: "dressing-action" }),
    chapterRef({ dir: "further-remarks" }),
    chapterRef({ dir: "errata" }),
  ],
});
