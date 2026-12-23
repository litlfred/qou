import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:jet-filtered-knot-factor",
  title:
    "Jet-filtered knot factor: per-level character convergence and nuclear quotient braid",
  lean: { ref: "qou:BraidKnotOctonion.jet_filtered_knot_factor",
    validation: "not_checked",
  },
  uses: [
    "prop:confined-knot-binding",
  ],
  tags: [
    "tier:S",
    "knot-factor",
    "jet-filtration",
    "character-convergence",
    "nuclear-quotient-braid",
    "open-problem",
  ],
  computation: {
    engine: "python",
    script: "computations/nf_transition_lifting.py",
    witness: "computations/nf-transition-lifting.witness.json",
    status: "experimental",
  },
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict INTENT-MISMATCH. Its own md shows a(Z,N) is not a function for A >= 3 (4 and 30 distinct Jones values), so the statement is ill-posed; the Lean is vacuous. Kept for the record; not to be reworked on its old basis.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "**`[CommRing]` formalisation & ordering-obstruction theorems (`cj151`, `0dc4`, §7c `0 Real.*`).** `lean/BraidKnotOctonion/jet_filtered_knot_factor.lean` now separates a generic `[CommRing R]` section (`CommRingJetAlgebra`, zero `Field`/`LinearOrder`/`Real.*`) proving: (1) $R$-linearity and cleared-denominator proportionality of the per-level $q$-Plancherel character moment `jetCharacterNumerator`; (2) the $H_2(R, q)$ $(2,k)$-torus-link Markov trace recursion (`torusLink2Markov_one`, `torusLink2Markov_two`, `torusLink2Markov_three`, `torusLink2Markov_skein_rec`) and cleared-denominator Convention-D Hopf identity `torusLink2Markov_two_convD_cleared` ($(q^2+1)\\,\\mathrm{tr}_M(\\sigma_1^2) = q^4 + 1$ for $q \\in R^\\times$, $(q^2+1)z = q^3$); (3) pair-count uniqueness at $A = 2$ (`interNucleonPairs_eq_one_iff`) vs. $\\ge 3$ crossings for $A \\ge 3$ (`three_le_interNucleonPairs`) and the ordering-split obstruction (`no_ordering_independent_value`, `not_ordering_uniform_instance`) alongside the Round-66 `jetWeight_*` and `jet_filtered_knot_factor.*` conditional/falsifiability theorems. The §3b-cond carrier stays instance-free per rule 13a.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): a rule fixing the word, not just its crossing content.\n`the_nuclear_jet_level_is_the_retired_all_pairs_object_probe.py`." },
  ],
});
