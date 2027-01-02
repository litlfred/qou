import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:gb-depth-period-correspondence",
  title:
    "GS-depth $\\leftrightarrow$ Goncharov period-depth correspondence",
  lean: {
    ref: "qou:PolylogWeight.GrowsAtEveryStep",
    validation: "not_checked",
  },
  uses: [
    "prop:polylog-weight-filtration",
    "prop:polylog-weight-second-step",
    "rem:figure-8-archimedean-illustration",
  ],
  cites: [
    "kontsevich-zagier2001",
    "deligne-goncharov2005",
    "gangl2016-weight4",
    "lewin1981",
    "goncharov1995",
  ],
  tags: [
    "tier:keystone",
    "graded-mikusinski",
    "goncharov-periods",
    "iterated-integral-depth",
    "open-problem",
    "keystone",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Restated: the conjecture keeps only n at least 3. The map tau_arch is not defined on grouplike elements, and the former statement was false in the two readings that were tried (an integer-valued map reaches no new step; with values at algebraic numbers the exponential leaves step 0). The inclusion is now prop:polylog-weight-filtration, and growth at n = 2 is prop:polylog-weight-second-step. The surreal envelope, the discharge targets and the two side questions rested on the old filtration and are in the Recycle Bin with the old Lean class. (owner card tap 2027-01-02 15:48:21Z, \"Yes, all four and the pull request\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM5aHWVJ8GyTSqefnXKmRzDP; verdicts in docs/audits/2027-01-02-six-open-archimedean-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/open-mass-conjectures-2027-01-02/." },
    { kind: "status", date: "2027-01-02", body: "Stays a conjecture, reworded. The case n = 1 is marked as known (Lindemann, Baker). The sentence that called the five-term relation an accident of the archimedean place is gone, because the quantum pentagon holds for generic q (prop:dim-master-pentagon) (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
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
