import { proposition } from "../../schema/builders";

/**
 * The Wedderburn-Artin channel decomposition of nuclear Markov traces,
 * combined with jet-descended confinement, factors the nuclear mass
 * computation into:
 *   (i)   ordering-independent symmetric + alternating scalar products
 *   (ii)  precomputed nucleon 2×2 transfer matrices (jet-descended)
 *   (iii) inter-nucleon 2×2 crossing matrices (transient, ordering-dependent)
 *
 * This reduces the ground-state ordering search from full NF recomputation
 * to a permutation of 2×2 matrix products in the standard channel only.
 */
export default proposition({
  label: "prop:nucleon-ordering-factorization",
  title:
    "Nucleon-level ordering factorization via jet-descended confinement",
  tags: [
    "wedderburn-artin",
    "transfer-matrix",
    "ordering",
    "jet-bundle",
    "confinement",
    "groebner-shirshov",
    "optimization",
  ],
  lean: { ref: "qou:QOU.Interactions.nucleon_ordering_factorization_of_wedderburn",
    validation: "not_checked",
  },
  uses: [
    "prop:confinement-topological",
    "prop:ordering-jet-compatibility",
    "def:jet-stratified-reduction",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Made conditional (owner card 2026-12-11, \"Apply all\"): the channel decomposition of the Markov trace, which the Lean nucleon_ordering_factorization_of_wedderburn takes as hdecomp, is now a hypothesis of the statement; it holds at generic q by Wedderburn-Artin, which is not formalised.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration nucleon_ordering_factorization defines the three-channel decomposition as a proposition, and the file derives ordering independence of the trace from it; the decomposition itself and the $2 \\times 2$ transfer-matrix structure of items (ii) to (iv) are not formalised.",
    },
  ],
});
