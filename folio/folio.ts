import { compositePublicationRef, folio, paperRef } from "./schema/builders";

/**
 * Repository folio — the collection of all papers.
 *
 * The assistant landing page reads this to discover papers.
 * Each paper is referenced by its directory under content/.
 */
export default folio({
  title: "litlfred's Papers",
  papers: [
    // MEQOU is five papers (owner rulings 2026-12-29, epic bean qou-mvsp).
    // Each title MUST equal the paper manifest's title: paperIdentity.title in
    // meqou-foundations/identity.ts, plus ", <volume>" for all but Volume 0's
    // own manifest. Literals, not imports: the README generator reads this file
    // as text (S3, bean qou-4rhu).
    paperRef({
      dir: "meqou-foundations",
      title: "Models and Empirics of Quantum Observable Universes, Volume 0: Foundations",
      description:
        "The axioms: quantum universes, the vacuum, observable universes, models, lifting and descent, braids and knots, and quantum networks.",
      tags: ["quantum", "category-theory", "formalization", "meqou"],
      url: "/viewer/#/view/meqou-foundations",
    }),
    paperRef({
      dir: "meqou-geometry-and-mass",
      title: "Models and Empirics of Quantum Observable Universes, Volume 1: Geometry and Mass",
      description:
        "Quantum geometry, Bring's surface, the mass endomorphism, the aether and its fluid dynamics; no particle is named.",
      tags: ["quantum", "category-theory", "formalization", "meqou"],
      url: "/viewer/#/view/meqou-geometry-and-mass",
    }),
    paperRef({
      dir: "meqou-standard-model",
      title: "Models and Empirics of Quantum Observable Universes, Volume 2: The Standard Model and Matter",
      description:
        "Particle definitions, the Standard Model and the eightfold way, mass, nuclei, molecules, and the emergence chapters.",
      tags: ["quantum", "category-theory", "formalization", "meqou"],
      url: "/viewer/#/view/meqou-standard-model",
    }),
    paperRef({
      dir: "meqou-empirics",
      title: "Models and Empirics of Quantum Observable Universes, Volume 3: Empirics",
      description:
        "The model's results set beside experimental data, over the real numbers.",
      tags: ["quantum", "category-theory", "formalization", "meqou"],
      url: "/viewer/#/view/meqou-empirics",
    }),
    paperRef({
      dir: "meqou-annexes",
      title: "Models and Empirics of Quantum Observable Universes, Annexes",
      description:
        "Reference atlas, algorithms, Standard Model ledger, surreal lift, formalisation notes, notation and classical results.",
      tags: ["quantum", "category-theory", "formalization", "meqou"],
      url: "/viewer/#/view/meqou-annexes",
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
  compilations: [
    compositePublicationRef({
      id: "meqou-complete",
      manifest: "compilations/meqou-complete.ts",
      kind: "multi-volume-book",
      title:
        "Models and Empirics of Quantum Observable Universes (Complete Edition: Volumes 0–3 and Annexes)",
      description:
        "Unified multi-volume book edition combining Volume 0 (Foundations), Volume 1 (Geometry and Mass), " +
        "Volume 2 (The Standard Model and Matter), Volume 3 (Empirics), and Annexes A–K into a single cross-referenced PDF.",
      tags: ["quantum", "category-theory", "formalization", "meqou", "multi-volume-book"],
      pdfUrl: "papers/meqou-complete/meqou-complete.pdf",
    }),
  ],
});
