import { paper, chapterRef } from "../schema/builders";

/**
 * Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic
 *
 * F. C. Leitner, PhD dissertation, University of Arizona, 2005
 * (hdl:10150/193802) [leitner2005]. This folio mirrors the dissertation
 * chapter by chapter, one block per numbered item, with the original
 * numbering in each block title. Errors in the source are kept as printed
 * and corrected in explicit errata, collected in the Errata chapter.
 * The arXiv preprint math/0602138 [leitner2006] is a separate work.
 */
export default paper({
  title: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic",
  authors: ["Frederick Carl Leitner"],
  affiliations: ["University of Arizona"],
  date: "2005",
  abstract:
    "We discuss the deformation theory of smooth non-commutative formal " +
    "groups $G$ in positive characteristic. Under a geometric assumption on " +
    "$G$, we produce a commutative formal group $H$ whose distribution " +
    "bialgebra (hyper-algebra) has a certain skewed-Poisson structure " +
    "$\\pi_<$. This structure gives first order deformation data which " +
    "integrates to the distribution bialgebra of $G$.",
  macros: {},
  chapters: [
    chapterRef({ dir: "introduction" }),
    chapterRef({ dir: "deformation-theory" }),
    chapterRef({ dir: "groebner-shirshov-bases" }),
    chapterRef({ dir: "formal-groups" }),
    chapterRef({ dir: "deformations-and-ga" }),
    chapterRef({ dir: "commutative-approximation" }),
    chapterRef({ dir: "concluding-remarks" }),
    chapterRef({ dir: "errata" }),
  ],
});
