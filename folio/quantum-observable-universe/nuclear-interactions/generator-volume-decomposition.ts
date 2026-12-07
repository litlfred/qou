import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration generator_volume_decomposition defines the energy as the sum of generator volumes read from chainReduce, so the decomposition holds by definition; the Hecke reduction of ∏_j C_ij(σ_i) to a_iσ_i + b_i in H_A(q) and the jet expansion in the nucleon count are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:generator-volume-decomposition",
  title:
    "Nuclear energy as a sum of generator volumes via Chebyshev recurrence",
  tags: [
    "generator-volume",
    "chebyshev",
    "hecke-algebra",
    "energy",
    "factorization",
    "braid-word",
    "nuclear",
    "binding-energy",
  ],
  lean: { ref: "qou:QOU.Archimedean.generator_volume_decomposition_ordered",
    validation: "not_checked",
  },
  uses: ["thm:groebner-shirshov-energy"],
});
