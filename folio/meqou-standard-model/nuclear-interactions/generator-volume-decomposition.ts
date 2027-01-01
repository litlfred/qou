import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved sorry-free in `generator-volume-decomposition.lean` (`generator_volume_decomposition_complete`): bundles the `[CommRing R]` ordered-word Markov-trace factorisation (`generator_volume_decomposition_ordered`), logarithmic sum over `ℝ` (`generator_volume_decomposition_log`), `2 × 2` Hecke transfer step (`hecke_transfer_step`), non-ordered three-strand counterexample $\\mathrm{tr}_M(\\sigma_0\\sigma_1\\sigma_0) = h z^2 + z \\neq z^3$, and exact pair-count step total $\\sum_{i < A} (A - 1 - i) = \\binom{A}{2}$.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  proofs: ["prf:generator-volume-decomposition"],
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
  lean: {
    ref: "qou:QOU.Archimedean.generator_volume_decomposition_complete",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:prop:ordered-hecke-word-transfer-factorisation","thm:groebner-shirshov-energy"],
});
