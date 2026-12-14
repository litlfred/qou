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
  ],
  authorNotes: [
    { kind: "caveat", body: "The proved statement is existence of a model satisfying rigidity, Haar integration, observability and the volume constraint over any commutative ring with a generic unit $q$ and $q - q^{-1}$, $6$ invertible (`QuantumObservableUniverse.exists_instance`, sorry-free). Measurability ($c_1 = c_2 = 0$) is not a field of the Lean structure and is stated in a Remark; the $\\mathbf{Rep}(U_q(\\mathfrak{sl}_2))$, $\\mathcal{O}_q(\\mathrm{SU}(2))$ triple is likewise a Remark." },
  ],
});
