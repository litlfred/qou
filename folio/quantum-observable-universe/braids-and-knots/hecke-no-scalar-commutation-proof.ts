import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-no-scalar-commutation",
  title: "Proof that adjacent Hecke generators satisfy no scalar commutation relation",
  lean: { ref: "qou:HeckeTemperleyLieb.HeckeNoScalarCommutation.no_scalar_commutation_every_item" },
  uses: ["prop:hecke-no-scalar-commutation", "thm:markov-trace-ring-level"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: HeckeTemperleyLieb/HeckeNoScalarCommutation.lean. Former wording: In Lean: the trace values are `trace_values`, using the ring-level convention-D trace `normalizedOcneanuTrace`; the theorem is `no_scalar_commutation`, and the distant case is `far_commute`." },
  ],
});
