import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:lp-duality-ordered-ring",
  renamedFrom: ["meqou-annexes:thm:lp-duality-ordered-ring"],
  title: "Linear programming duality with strict complementarity over an ordered commutative ring",
  lean: { ref: "qou:ToricConicOpt.OrderedRing.lp_duality_ordered_ring" },
  uses: ["prop:ordered-ring-farkas", "prop:lp-strong-duality"],
  cites: ["goldman-tucker1956"],
  proofs: ["prf:lp-duality-ordered-ring"],
  tags: ["linear-programming", "strong-duality", "farkas-lemma", "lp-dual", "strict-complementarity"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: ToricConicOpt.OrderedRing.lp_duality_ordered_ring. Axioms propext, Classical.choice, Quot.sound at most. Issue #21157." },
    { kind: "status", date: "2026-12-27", body: "Issue #20747, bean qou-gtor. Module lean/ToricConicOpt/OrderedRingDuality.lean. Item 1: tucker (one coordinate: tucker_one). Item 2: strong_duality, from goldman_tucker, which holds for every program, feasible or not, with s >= 0. Item 3: strong_duality_of_inv and dual_feasible_of_bounded. Weak duality with denominators: weak_duality, from the identity gap_eq. Sorry-free." },
  ],
});
