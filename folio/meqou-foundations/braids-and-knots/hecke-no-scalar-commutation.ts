import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-no-scalar-commutation",
  title: "Adjacent Hecke generators satisfy no scalar commutation relation",
  lean: {
    ref: "qou:HeckeTemperleyLieb.HeckeNoScalarCommutation.no_scalar_commutation_every_item",
    validation: "not_checked",
  },
  uses: ["prop:hecke-satisfies-blitvic-hypothesis", "thm:markov-trace-ring-level"],
  cites: ["blitvic2012-clt"],
  proofs: ["prf:hecke-no-scalar-commutation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: HeckeTemperleyLieb.HeckeNoScalarCommutation.no_scalar_commutation_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21254." },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Promoted from the first paragraph of rem:hecke-satisfies-blitvic-commutation-and-odd-moments (bean qou-dhn4). Lean HeckeTemperleyLieb/HeckeNoScalarCommutation.lean: no_scalar_commutation (over a commutative ring with q·qi = 1, (1+q²)·wi = 1 and q⁴+q²+1 ≠ 0; the witness is the ring-level convention-D Markov trace normalizedOcneanuTrace, values in trace_values) and far_commute (distant generators, μ = 1). Axioms: propext, Classical.choice, Quot.sound. The consequence for Blitvić's moment condition (11), q_B t⁻¹ = 1, is about the parameters of that paper and stays in the remark, argued.",
    },
  ],
  tags: ["q-clt", "blitvic", "hecke-quadratic-relation", "negative-result"],
});
