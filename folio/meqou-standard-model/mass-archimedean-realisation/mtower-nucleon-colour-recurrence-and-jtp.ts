import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-nucleon-colour-recurrence-and-jtp",
  title:
    "Colour-tower recurrences and the $q$-Askey degree-span obstruction for the nucleon coloured Jones polynomials",
  lean: {
    ref: "qou:QOU.MassTheory.MTower.NucleonColourTowerRecurrence.nucleon_colour_tower_statement",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/probes/nucleon_colour_tower_symbolic_recurrence_probe.py",
    witness: "computations/probes/nucleon-colour-tower-symbolic-recurrence.witness.json",
    status: "verified",
  },
  uses: [
    "meqou-foundations:rem:colour-tower-ladder",
    "thm:mtower-jacobi-triple-product-rothe",
    "prop:mtower-framed-colour-tower",
    "rem:mtower-ladder-log-det",
  ],
  cites: [
    "garoufalidis-le-2005",
    "koekoek-lesky-swarttouw2010",
    "gasper-rahman-2004",
    "kalfagianni-tran2015",
    "wenzl1988",
    "kassel1995",
  ],
  tags: ["mass-tower", "coloured-jones", "q-holonomic", "q-bessel", "little-q-jacobi"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-faxu, item 2 (partial): the colour-k coloured Jones polynomials of the five lift-word closures are now defined in Lean (QOU/MassTheory/MTower/NucleonColouredJones.lean, colouredJones3) as the quantum trace of the framing-corrected U_q(sl2) R-matrix braid representation on V_k^(x3), with integer Laurent coefficients (divided powers absorbed into prod (q^m - q^-m)), no matrices, no division. The extreme-degree laws of item (2) are proved for k = 1, 2 by kernel evaluation (decide +kernel, no native_decide): nucleon_extreme_degrees_k1, nucleon_extreme_degrees_k2, nucleon_colour_k_extreme_degrees (IsLowestTerm / IsHighestTerm: lowest 2(-1)^k resp. (-1)^k in degree -7k^2-11k, leading 1 in degree 4k^2+4k resp. 6k^2+6k). At k = 1 the definition agrees with the Ocneanu trace of item (3) (colouredJones_one_cleared, colouredJones_one_eq_ocneanu_trace). Both are added to the bundle nucleon_colour_tower_statement. Axioms: propext, Classical.choice, Quot.sound. Still open: k >= 3 (the same definition reproduces the probe polynomials for k <= 3 under #eval, but a kernel check of k = 3 needs > 10 GB) and the all-k law; the adequacy route (alternating closures b, c, d; f one-side adequate; a not adequate in its given diagram) needs the Jones-Wenzl cabling and adequate-state degree bound, absent from Mathlib.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Bean qou-faxu, item 1: new item (3). The five colour-one polynomials, formerly hard-coded definitions, are now proved to be the rank-2 Ocneanu-Turaev trace of the eleven-letter lift words: q^(15-2e(w)) ocneanuRankTrace R hqi 2 2 (w) = clearedJ1Word_w q over every commutative ring with q qi = 1 (clearedJ1WordA_eq_ocneanuRankTrace ... clearedJ1WordF_eq_ocneanuRankTrace), with the proton and neutron sums and the loop-normalised form (nucleon_colour_one_from_ocneanu_trace). The trace is computed from the Hecke relations, normalisation, tower, Markov and cyclicity theorems of HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower through the normal-form lemmas of the new file HeckeTemperleyLieb/OcneanuTraceThreeStrand.lean. lean.ref moves to the bundle nucleon_colour_tower_statement (items 1-2 and item 3). Axioms: propext, Classical.choice, Quot.sound. Still open (bean qou-faxu item 2): the colour-k coloured Jones of the closures for k >= 2 and the extreme-degree laws, which item (2) keeps as hypotheses.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4): narrowed to the proved items. Former item 2 (the colour-one polynomials of the five closures, which Lean only writes down as definitions) and the closing paragraph (NTT reconstruction, Garoufalidis-Le, order bounds, the $q_0$ ratio statements) moved to `rem:mtower-nucleon-colour-symbolic-data`; former item 3 is now item 2, with the comparison stated as 'unequal to every integer at most 6'. `lean.ref` moved from `nucleon_not_qAskey_or_torus_span` (item 3 only) to the bundle `nucleon_colour_recurrence_items` in the sibling `.lean`, which states items 1 and 2.",
    },
    {
      kind: "status",
      date: "2026-12-02",
      body: "Bean qou-mtrc (paired with qou-tpjl). Proved over arbitrary `[CommRing R]` (`0 sorry`, `0 [Field]`, `0` custom axioms, `outside boundary: 0`) in `folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/NucleonColourTowerRecurrence.lean`: `cleared_three_term_ratio_identity`, `unknotColouredJones_mul_h`, `unknotColouredJones_three_term`, `companionStep_state`, `hopfColouredJones_colour_one`, `hopfColouredJones_mul_h`, `hopfColouredJones_order_two_qholonomic`, `hahnExtonSeries_three_term_recurrence`, `hahnExton_zero_base_witness`, `symbolic_j1_nucleon_identities_and_link_separation`, `framing_twist_span_invariant`, `nucleon_extreme_degree_dominance`, `nucleon_slopes_and_framing_invariant_spans`, `nucleon_not_qAskey_or_torus_span`, and `garoufalidis_le_and_annihilator_bounds`. Exact dual-prime NTT symbolic recovery (`P_1 = 998244353`, `P_2 = 1004535809`, cross-checked against exact rational `Fraction` 6j-recoupling) and 85-dps proton-pinned `q_0` evaluation are certified in `computations/probes/nucleon_colour_tower_symbolic_recurrence_probe.py` (`computations/probes/nucleon-colour-tower-symbolic-recurrence.witness.json`), complementing `docs/audits/2026-12-01-mtower-f10n-nucleon-recursions.md`, `docs/audits/2026-12-01-mtower-f16n-recursion-bounds.md`, and `docs/audits/2026-12-01-mtower-f16p-pure-word-split.md`.",
    },
  ],
});
