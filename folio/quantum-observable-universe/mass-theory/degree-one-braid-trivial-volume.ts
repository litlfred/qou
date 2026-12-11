import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:degree-one-braid-trivial-volume",
  uses: ["def:archimedean-realization-functor"],
  title:
    "Braid words of a degree-one element have non-hyperbolic closures",
  lean: {
    ref: "qou:QOU.Photon.linearVol_eq_zero_of_mem_span",
    validation: "not_checked",
  },
  cites: ["kashaev1997"],
  tags: [
    "photon",
    "masslessness",
    "degree-one",
    "archimedean",
    "unknot",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration linearVol_eq_zero_of_mem_span proves that a linear functional vanishing on a set vanishes on its span, which gives the clause that no linear map on H_n(q) extends the volume; the vanishing of the hyperbolic volume of the closures of 1 and σ_i^{±1} is not formalised." },
    {
      kind: "caveat",
      date: "2026-11-16",
      body:
        "**Restated 2026-11-16 (QA finding: da-non-sequitur, critical).** The block " +
        "claimed $\\tau_{\\mathrm{arch}}(\\mathrm{tr}_M(\\gamma)) = 0$ by linearity of a volume " +
        "map on the Hecke algebra. No such map exists: positive permutation braids span " +
        "$H_3(q)$ and close to non-hyperbolic links, so a linear volume would vanish on " +
        "$4_1$, whose volume is $2.0299$. The claim is now word-level. The Lean sibling, " +
        "which assumed an additive volume vanishing on each summand, now proves the " +
        "span obstruction instead. No compute impact.",
    },
  ],
});
