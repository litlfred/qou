import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-prefactor-resummation",
  title: "The Markov trace of a product of distinct generators, and the resummation of its values",
  proofs: ["prf:markov-prefactor-resummation"],
  lean: { ref: "qou:HeckeTemperleyLieb.MarkovPrefactorResummation.markov_prefactor_resummation",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:thm:markov-trace-ring-level",
    "prop:jones-markov-weights-unique",
    "meqou-geometry-and-mass:prop:hecke-h3-explicit-stratum-prefactors",
  ],
  cites: ["jones1987", "geckpfeiffer2000"],
  tags: ["alpha-k", "markov-trace", "resummation", "geometric-series", "q-dilogarithm"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Proved in Lean over commutative rings (HeckeTemperleyLieb/MarkovPrefactorResummation.lean): item 1 is tr_prod_distinct, item 2 prefactorSeries_mul, item 3 prefactorSeries_eq_geometric_iff with param_eq_one_iff, item 4 prefactorSeries_ne_dilog, all in markov_prefactor_resummation. The value on the cycle-type words is also QOU.SchurWeyl markov_cycleWord. Bean qou-e6r0. Literature: the value z^k on a product of distinct generators is standard (Jones 1987; Geck and Pfeiffer 2000, section 8.2, for the minimal-length elements that span the cocentre); the comparison with the two candidate series is not in the literature we know.",
    },
  ],
});
