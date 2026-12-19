import { folio, paperRef } from "./schema/builders";

/**
 * Repository folio — the collection of all papers.
 *
 * The assistant landing page reads this to discover papers.
 * Each paper is referenced by its directory under content/.
 */
export default folio({
  title: "litlfred's Papers",
  papers: [
    paperRef({
      dir: "quantum-observable-universe",
      // MUST equal paperIdentity.title in quantum-observable-universe/identity.ts,
      // the one holder of the paper's identity (bean qou-yqko). It is a literal,
      // not an import, because the platform's README generator reads this file
      // as text and cannot follow an import; an import made the README fall back
      // to the directory name (S3, bean qou-4rhu). It read "Quantum Observable
      // Universe" until 2026-10-05, the same drift identity.ts was made to end.
      title: "The Mechanics, Elements, and Empirics of Quantum Observable Universes",
      description:
        "A framework for quantum physics via rigid monoidal categories, " +
        "higher-form symmetries, and observable algebras.",
      tags: ["quantum", "category-theory", "formalization"],
      url: "/viewer/#/view/quantum-observable-universe",
    }),
    paperRef({
      dir: "speculative-open-problems",
      title:
        "Speculative Formulations of Classical Open Problems in the Quantum Observable Universe",
      description:
        "Speculative categorical, skein-theoretic, and surreal-number " +
        "formulations of the Yang--Mills, Riemann, Birch--Swinnerton-Dyer, " +
        "P versus NP, and Collatz problems, separated from the proved algebra " +
        "of the Quantum Observable Universe.",
      tags: ["conjectures", "open-problems", "speculative", "category-theory"],
      url: "/viewer/#/view/speculative-open-problems",
    }),
    paperRef({
      dir: "unital-groebner-bases",
      title: "Unital Gröbner--Shirshov Bases over Arbitrary Commutative Ground Rings",
      description:
        "Proves that quotients A/I are free R-modules when I has a unital " +
        "Gröbner basis; obtains PBW over commutative rings as a corollary.",
      tags: ["algebra", "groebner-basis", "pbw", "formalization"],
      url: "/viewer/#/view/unital-groebner-bases",
    }),
    paperRef({
      dir: "leitner2005-formal-groups",
      title: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic",
      description:
        "F. C. Leitner's 2005 thesis, chapter by chapter with errata: " +
        "a 1-geometric formal group in characteristic p is the weak " +
        "deformation of a commutative one by a skewed-Poisson structure.",
      tags: ["formal-groups", "skew-poisson", "formalization"],
      url: "/viewer/#/view/leitner2005-formal-groups",
    }),
    paperRef({
      dir: "fothleitner2003-quaternionic-flags",
      title: "Geometry of Four-Vector Fields on Quaternionic Flag Manifolds",
      description:
        "Foth and Leitner, CMP 238 (2003), with errata: quatrisson " +
        "structures, the Bruhat normal form over the quaternions, and " +
        "the invariant 4-vector fields on HP^1.",
      tags: ["quaternionic-flags", "quatrisson", "formalization"],
      url: "/viewer/#/view/fothleitner2003-quaternionic-flags",
    }),
    paperRef({
      dir: "visualizer",
      title: "QOU Visualizer",
      description:
        "Interactive views of QOU content — Bring's surface, " +
        "knot complements (SnapPea), and dependency graphs.",
      tags: ["visualizer", "snappea", "interactive"],
    }),
  ],
});
