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
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QuantumObservableUniverse.exists_instance proves that a quantum observable universe exists over any commutative ring with an invertible generic $q$ and $6$ invertible; the realisation by $\\mathbf{Rep}(U_q(\\mathfrak{sl}_2))$, $\\mathcal{O}_q(\\mathrm{SU}(2))$ and the forgetful functor over an $\\mathrm{SU}(2)$-bundle with $c_1 = c_2 = 0$ is not formalised." },
  ],
});
