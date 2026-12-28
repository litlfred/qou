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
    { kind: "status", date: "2026-12-28", body: "Second remark and the comparison in the proof reworded after the change of the rigidity condition (owner card 2026-12-28 01:07Z, \"Limit rigidity to finite objects\"; bean qou-z3rb). The remark called the triple Rep(U_q(sl_2)), O_q(SU(2)) a model on finite truncations and named rigidity as the obstruction. The Hopf–Haar object must be the braided form, because the ordinary product is not colinear for the adjoint coaction." },
    { kind: "caveat", body: "The proved statement is existence of a model satisfying rigidity, Haar integration, observability and the volume constraint over any commutative ring with a generic unit $q$ and $q - q^{-1}$, $6$ invertible (`QuantumObservableUniverse.exists_instance`, sorry-free). Measurability ($c_1 = c_2 = 0$) is not a field of the Lean structure and is stated in a Remark; the $\\mathrm{Rep}(U_q(\\mathfrak{sl}_2))$, $\\mathcal{O}_q(\\mathrm{SU}(2))$ triple is likewise a Remark." },
  ],
});
