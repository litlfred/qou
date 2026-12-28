import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:degree-one-braid-trivial-volume",
  uses: ["def:archimedean-realization-functor"],
  title:
    "Braid words of a degree-one element have non-hyperbolic closures",
  lean: {
    ref: "qou:QOU.Photon.degree_one_braid_every_item",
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
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Photon.degree_one_braid_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21301." },
    { kind: "status", date: "2026-12-23", body: "Proved in full (bean qou-unlk, issue #18253): the citation of martelli2016 is replaced by a Lean proof with standard axioms, stated for all braid words that use each generator at most once. The clause that the volume is not linear is now lem:hyperbolic-volume-not-linear." },
    { kind: "note", date: "2026-12-11", body: "Lean fill (bean qou-xes2, worker D2): PARTIAL, block stays case (c). `QOU.MathlibExt.PL.GeomBraid.closureLink_of_length_le_one` (lean/QOU/Transcendental/BraidKnotOctonion/DegreeOneClosureComponents.lean, standard axioms) proves, for the polygonal closure in $\\mathbb{R}^3$ of a braid word of length at most one, that it has $n$ minus the length components and that every component away from the crossing is PL equivalent to the unknot (all of them for the empty word). Still cited to martelli2016: that the component through the crossing of $\\sigma_i^{\\pm 1}$ is unknotted and the components are split (so the closure is an unlink), and that an unlink is not hyperbolic (no hyperbolic 3-manifold theory in Mathlib)." },
    { kind: "note", date: "2026-12-11", body: "Fix round 2 (review rr-left): the non-linearity clause is now stated for n >= 3 only (for n = 2 every closure is a (2,k)-torus link and the zero map agrees with the volume). The proof adds the step from n = 3 to n >= 4: right multiplication by sigma_3...sigma_{n-1} is n - 3 Markov stabilisations, so the S_3 permutation braids and the 4_1 word keep their closures in H_n(q)." },
    { kind: "note", date: "2026-12-11", body: "Case (c), owner card 2026-12-11 (cite textbooks + Lean beans, recommended option). The topological input, that the unlinks and the unknot are not hyperbolic, is provedIn martelli2016 (locators checked against the LaTeX source of arXiv:1610.02592v3 held in library/). That a braid word of at most one crossing closes to an unlink is a one-move diagram argument, in the proof. Lean formalisation of the cited facts: bean qou-xes2. The non-linearity clause stays proved in Lean (linearVol_eq_zero_of_mem_span)." },
    { kind: "caveat", date: "2026-11-29", body: "(Superseded 2026-12-28.) The Lean declaration linearVol_eq_zero_of_mem_span proves that a linear functional vanishing on a set vanishes on its span, which gives the clause that no linear map on H_n(q) extends the volume; the vanishing of the hyperbolic volume of the closures of 1 and σ_i^{±1} is not formalised." },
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
