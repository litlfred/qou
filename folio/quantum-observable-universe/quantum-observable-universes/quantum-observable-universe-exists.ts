import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-observable-universe-exists",
  title: "Existence of quantum observable universes",
  lean: { ref: "qou:QOU.Core.QuantumObservableUniverse.exists_instance",
    validation: "not_checked",
  },
  uses: [
    "ex:qou-su2",
    "ex:c-quantum-observable-universe",
    "thm:comodule-universe",
    "thm:aether-filtration",
    "prop:objects-with-duals",
  ],
  proofs: ["prf:quantum-observable-universe-exists"],
  tags: [
    "existence",
    "quantum-observable-universe",
    "chern-class",
    "reshetikhin-turaev",
    "woronowicz",
  ],
  cites: [
    "woronowicz1987",
    "woronowicz1988",
    "reshetikhin1991",
    "kassel1995",
    "chari1994guide",
    "majid1995",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "The second remark now points to thm:comodule-universe, which proves in Lean that the comodules of O_q(SU(2)) with the braided form as Hopf–Haar object satisfy the conditions (bean qou-z3rb). The condition-by-condition comparison in the proof block was removed, since that theorem replaces it." },
    { kind: "status", date: "2026-12-28", body: "Second remark and the comparison in the proof reworded after the change of the rigidity condition (owner card 2026-12-28 01:07Z, \"Limit rigidity to finite objects\"; bean qou-z3rb). The remark called the triple Rep(U_q(sl_2)), O_q(SU(2)) a model on finite truncations and named rigidity as the obstruction. The Hopf–Haar object must be the braided form, because the ordinary product is not colinear for the adjoint coaction." },
    { kind: "caveat", date: "2026-12-28", body: "The Lean theorem is about QOU.QuantumObservableUniverse, the structure for universes of finite rank, whose aether carries a Frobenius form and not an invariant Haar integral. def:quantum-universe asks for an invariant integral with invertible value at the unit, and the trace of M_2(R) is not one: it is the counit of the matrix coproduct. So the finite triple satisfies the conditions the statement names, but is not a QOU.Core.FunctorialModels.QOUModel. A model in that sense over every nonzero Noetherian R with q^2 \\neq 1 is a follow-up (bean qou-d8mv). The Lean category is graded by (Z x Z) x (Z x Z); the page describes its part of colour weight zero, where V, U and A live." },
    { kind: "caveat", body: "The proved statement is existence of a model satisfying rigidity, Haar integration, observability and the volume constraint together with two-strand chirality, over any commutative Noetherian ring with a unit $q$ such that $q^2 \\neq 1$ (`QuantumObservableUniverse.exists_instance`, sorry-free). Until 2026-12-28 it also assumed $q^k \\neq 1$ for $k \\geq 3$ and $q - q^{-1}$, $6$ invertible, which the proof did not use (owner card 2026-12-28 17:09Z, \"Strengthen it, merge when green\"; bean qou-d8mv). Measurability ($c_1 = c_2 = 0$) is not a field of the Lean structure and is stated in a Remark." },
  ],
});
