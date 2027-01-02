import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to remark: the class mu(beta) and the value V_0(beta) were not defined for a general braid, and since -Li_2(-x) takes every non-negative value the displayed equality could always be met by a choice of V_0. The open question that has a precise form is the volume conjecture, conj:kashaev-volume-conjecture (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN; UNFORMALIZED.** Lean carrier has free τ∞, R_top, V_hyp and an `instance` on ℝ with id. μ(β) and R_top are not constructed. For non-hyperbolic closures it forces Li₂(−V₀(β)) = 0. The 4₁ step Vol = 2D(e^{iπ/3}) is a theorem (Milnor). Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "rem:archimedean-realisation-volume-compatibility",
  renamedFrom: ["conj:archimedean-realisation-volume-compatibility"],
  title: "The hyperbolic volume at the archimedean place: the figure-eight knot, and what is open",
  interprets: "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class",
  tags: [
    "archimedean-realisation",
    "habiro-ring",
    "hyperbolic-volume",
    "volume-conjecture",
    "tau-infty",
  ],
  uses: [
    "conj:kashaev-volume-conjecture",
    "meqou-foundations:rem:generating-functions-solve-reeb-flow",
    "meqou-foundations:def:q-dilogarithm",
    "meqou-geometry-and-mass:prop:thurston-volume-additivity",
    "def:archimedean-realization-functor",
    "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class",
  ],
  cites: ["kashaev1997", "murakami-murakami2001"],
});
