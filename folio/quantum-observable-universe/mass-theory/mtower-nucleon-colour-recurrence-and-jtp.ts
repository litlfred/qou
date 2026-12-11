import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-nucleon-colour-recurrence-and-jtp",
  title:
    "Colour-tower recurrences and the $q$-Askey degree-span obstruction for the nucleon coloured Jones polynomials",
  lean: {
    ref: "qou:QOU.MassTheory.MTower.NucleonColourTowerRecurrence.nucleon_colour_recurrence_with_braid_closures",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/probes/nucleon_colour_tower_symbolic_recurrence_probe.py",
    witness: "computations/probes/nucleon-colour-tower-symbolic-recurrence.witness.json",
    status: "verified",
  },
  uses: [
    "rem:colour-tower-ladder",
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
    "jones1987",
  ],
  tags: ["mass-tower", "coloured-jones", "q-holonomic", "q-bessel", "little-q-jacobi"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Colour-one polynomials restored to the statement as new item (3) (owner card tap 2026-12-11, verbatim option \"All 9 (Recommended)\"; docs/coordination/owner-rulings.md). Item (3) defines the $B_3$ action $\\rho$ on the $V_{1/2}$ multiplicity space of $V^{\\otimes 3}$ and the framing-corrected trace $J_1(\\beta) = q^{-2\\mathrm{wr}}([4]q^{\\mathrm{wr}} + [2]\\,\\mathrm{tr}\\,\\rho(\\beta))$, and states the two cleared colour-one sums of the five eleven-letter words and the value $4$ at $q = 1$, computed from the braid words. Items (1) and (2) are unchanged and keep their numbers. lean.ref moves to the new sibling bundle `nucleon_colour_recurrence_with_braid_closures`: `nucleon_colour_recurrence_items` (items 1, 2) conjoined with the inverse, braid and Hecke relations of `heckeGenMat`, conjugation invariance `closureJones3_conj`, and the closure polynomials from `mtower_nucleon_colour_recurrence_and_jtp`. Cited, not proved: that $J_1(\\beta)$ is the Jones polynomial of the closure, i.e. agreement of this trace with the Markov trace across strand numbers (jones1987). Not formalised: $J_k$ for $k \\ge 2$ and the extreme-degree laws (item 2 hypotheses), bean qou-faxu. rem:mtower-nucleon-colour-symbolic-data no longer says the polynomials are not derived from the braid closures." },
    { kind: "note", date: "2026-12-11", body: "Supporting theorem (owner ruling 2026-12-11, \"Formalise now\"; not the lean.ref): `QOU.MassTheory.MTower.NucleonColourTowerRecurrence.mtower_nucleon_colour_recurrence_and_jtp` in `QOU/MassTheory/MTower/NucleonColourTowerRecurrence.lean`, sorry-free. The lean.ref bundle `nucleon_colour_recurrence_items` proves the two items of the statement as it stands. This theorem proves additionally the colour-one polynomials that the statement leaves to `rem:mtower-nucleon-colour-symbolic-data`, computed from the braid words rather than written down: `closureJones3` is the framing-corrected quantum trace $q^{-2\\,\\mathrm{wr}}([4]q^{\\mathrm{wr}} + [2]\\,\\mathrm{tr}\\,\\rho(\\beta))$ over the two $U_q(\\mathfrak{sl}_2)$ channels of $V^{\\otimes 3}$, with the braid, inverse and Hecke relations of $\\rho$ and conjugation invariance proved, and `clearedJ1Word{A,B,C,D,F}_eq_closure` compute $q^{18}J_1(w)$ for the five eleven-letter words (each $4$ at $q = 1$). So the remark's sentence that these polynomials are not derived from the braid closures is out of date, and they could return to the statement with the remaining input cited (2026-12-11 merge review: offered to the owner). Not formalised: (i) the agreement of this trace with the Markov trace across strand numbers, which makes it a link invariant (cited to Jones 1987); (ii) $J_k$ of the closures for $k \\ge 2$ and the extreme-degree laws, which item 2 takes as hypotheses. Both are tracked in bean qou-faxu. `nucleon_not_qAskey_or_torus_span` and the other earlier declarations are kept." },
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
