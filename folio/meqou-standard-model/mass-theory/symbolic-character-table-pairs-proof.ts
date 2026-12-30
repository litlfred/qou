import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symbolic-character-table-pairs",
  sketch: false,
  of: "prop:symbolic-character-table-pairs",
  renamedFrom: ["prf:symbolic-character-table-pairs-sketch"],
  title: "Proof of the $[3,1,1]$ pair and triple characters",
  uses: ["prop:symbolic-character-table-pairs", "prop:symbolic-character-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: (The Lean structure `SeminormalData` also carries the off-diagonal weights $c_\\rho$ and the Jucys–Murphy eigenvalues $e_x$ with their axioms; the argument below does not use them.) | **Lean.** `QOU.SchurWeyl.ProductTrace` is Step 1: `comp_swap_ne` (one swap), `sw_sw_ne` with `comp_sw_sw_ne` (two distinct swaps) and `comp_sw_sw_sw_ne` (three swaps, via the sign of a permutation) are the three cases. `trace_eq_sum`, `G_single_self` and `G_single_zero` read off diagonal entries, and `trace_pair` and `trace_triple` are the trace formula. In `QOU.SchurWeyl.ThreeOneOneTraces`, `mu311` is the shape and `card_syt` counts its six tableaux. `ax01`, `ax02`, `ax03`, `ax12`, `ax13`, `ax23`, `ax012` and `ax123` are the projections of the list of Step 2 onto the needed indices, each checked as a multiset by kernel evaluation, and `sum_of_map` turns a sum over tableaux into a sum over such a multiset. `a_neg`, `a_neg_one`, `a_two`, `a_three` and `a_four` are Step 3, and `trace_far`, `trace_adjacent` and `trace_triple_adjacent` are Step 4, collected as `pair_triple_characters`. The Lean states each far pair with $i<j$; the reverse order $\\sigma_j\\sigma_i$ has the same trace because the two generators commute. The Lean indexes generators from $0$, so `s D 0` is $\\sigma_1$. Everything is over a generic commutative ring, without division. $\\square$" },
    { kind: "status", date: "2026-12-19", body: "Full proof, Steps 1 to 4, matching the Lean ProductTrace and ThreeOneOneTraces (bean qou-skf0). The parabolic-restriction argument is kept as a second argument." },
    { kind: "status", date: "2026-12-18", body: "Missing step: Lean only. The narrative (parabolic restriction by Tits deformation, the H_3 branching, the hook Coxeter character) is complete and an exact symbolic computation of the 6x6 seminormal matrices agrees (bean qou-skf0)." },
  ],
  cites: ["geckpfeiffer2000", "hoefsmit1974"],
  citedSteps: [{ cite: "geckpfeiffer2000", locator: "Ch. 9; Ch. 8" }],
});
