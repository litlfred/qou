import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:gb-depth-period-correspondence",
  tracking: ["qou-c6tz"],
  title:
    "GS-depth $\\leftrightarrow$ Goncharov period-depth correspondence",
  uses: [
    "prop:q-dilogarithm-exists",
    "conj:categorical-laplace-unique",
    "conj:categorical-laplace-monoidal",
    "def:q-resolvent",
    "lem:surreal-squeeze",
    "rem:figure-8-archimedean-illustration",
    "rem:algebraic-core-survives",
  ],
  cites: [
    "kontsevich1995",
    "deligne-goncharov2005",
    "zagier1986",
    "bloch2000",
    "suslin1991",
    "neumann-zagier1985",
    "gangl2016-weight4",
    "lewin1981",
    "goncharov1995",
  ],
  tags: [
    "tier:keystone",
    "graded-mikusinski",
    "goncharov-periods",
    "archimedean-wall",
    "iterated-integral-depth",
    "surreal-envelope",
    "wall-crossing-criterion",
    "open-problem",
    "keystone",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding was a class over opaque types, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-c6tz." },
    { kind: "note", date: "2026-11-20", body: "Relocated by the reading-order drain (qou-d4kh, owner ruling: every chapter strict), from text main added concurrently: $Z(H_n(q))$ (max hook of partition) is a **separate** filtration from the" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): — attributed here to\n  [Curvature-rank stratification of the GB spectral sequence](#prop:curvature-rank-gb-stratification),\n  though **that proposition stratifies by the curvature rank of *words* and\n  mentions no partition**; the max-hook statistic is\n  a definition, and the step joining them is\n  unestablished\n  —" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): See the\nexplicit canonical witness in\n[Bring figure-8 volume as depth-2 grouplike value (50-digit numerical witness)](#conj:bring-figure-eight-depth-2-witness)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): This makes the *algebraic core survives*\nmechanism ([algebraic core survives](#rem:algebraic-core-survives))\ninto a quantitative statement: it survives **at the depth at which it\nlives**." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): the max-hook statistic is `QOU.BraidKnot.gbDepth`, a definition" },
    {
      kind: "caveat",
      date: "2026-10-13",
      body:
        "**The object called $\\mathcal{H}_q$ here is not the Frobenius–Hopf " +
        "substrate.** Grouplikes ($\\Delta g = g \\otimes g$, " +
        "$\\varepsilon(g) = 1$) need a bialgebra. The substrate's $\\Delta$ is the " +
        "Frobenius comultiplication, and the corpus excludes both unit-side " +
        "bimonoid axioms for a non-trivial substrate " +
        "(`FrobeniusBialgebraCollapse.not_one_comul_of_nontrivial`) and a " +
        "multiplicative counit outright " +
        "(`MultiplicativeCounitCollapse.eq_counit_smul_one`, bean `qou-aj49`). " +
        "The conjecture needs a Hopf algebra with a **different** comultiplication; " +
        "which one is not fixed here. The link to `def:frobenius-hopf-aether` " +
        "is kept as provenance only.",
    },
  ],
});
