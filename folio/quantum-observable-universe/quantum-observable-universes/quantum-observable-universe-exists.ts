import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-observable-universe-exists",
  title: "Existence of quantum observable universes with a chosen frame",
  lean: { ref: "qou:QOU.GroupAlgebraObservableUniverse.exists_qouModel",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-observable-universe",
    "def:quantum-universe",
    "lem:qou-exists-axiom-3",
    "prop:component-vacuum-sheaf",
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
    { kind: "status", date: "2026-12-29", body: "The frame x ↦ 1 ⊗ x of the finite model is not universal, so under the definition of def:quantum-universe adopted on 2026-12-29 (card cmsg_01CLiYvjTLE97k3bqmy2GDQMRh9EuXcigY4j4TRsEvuGeR) it is a model with a chosen frame. The Lean structure QOUModel does not ask for universality. A quantum observable universe in the full sense is thm:comodule-universe with prop:oq-su2-universal-frame. Expected but not proved: if 2p is a unit of R, the same weights and the functions on the dihedral group give a universal frame." },
    { kind: "status", date: "2026-12-28", body: "The remark on SU_q(2) now points to thm:comodule-universe, which proves in Lean that the comodules of O_q(SU(2)) with the braided form as Hopf–Haar object satisfy the conditions (bean qou-z3rb). The condition-by-condition comparison in the proof block was removed, since that theorem replaces it." },
    { kind: "status", date: "2026-12-28", body: "The remark on SU_q(2) and the comparison in the proof reworded after the change of the rigidity condition (owner card 2026-12-28 01:07Z, \"Limit rigidity to finite objects\"; bean qou-z3rb). The remark called the triple Rep(U_q(sl_2)), O_q(SU(2)) a model on finite truncations and named rigidity as the obstruction. The Hopf–Haar object must be the braided form, because the ordinary product is not colinear for the adjoint coaction." },
    { kind: "status", date: "2026-12-28", body: "The finite model is now the group algebra of a dihedral group with conjugation, and the Lean theorem is about QOU.Core.FunctorialModels.QOUModel, the structure of def:quantum-observable-universe with an invariant Haar integral (owner card 2026-12-28 17:26Z, \"Replace it, merge when green\"; bean qou-d8mv). The earlier model M_2(R) has a Frobenius form and no invariant integral, so it satisfies only the finite-rank structure QOU.QuantumObservableUniverse; it stays in Lean as `QFaithfulWitness.unitQOU` and `QuantumObservableUniverse.exists_instance`." },
    { kind: "caveat", date: "2026-12-28", body: "The Lean category is graded by (Z x Z) x (Z x Z); the page describes its part of colour weight zero, where V and A live. The causal axioms are proved in Lean for the constant vacuum presheaf R on every causal prefix lattice; the remark names the component presheaf of prop:component-vacuum-sheaf, as in thm:comodule-universe." },
    { kind: "caveat", body: "The proved statement is existence of a model satisfying rigidity, Haar integration, observability and the volume constraint together with two-strand chirality, over any commutative Noetherian ring with a unit $q$ such that $q^2 \\neq 1$ (`GroupAlgebraObservableUniverse.exists_qouModel`, sorry-free). Until 2026-12-28 it also assumed $q^k \\neq 1$ for $k \\geq 3$ and $q - q^{-1}$, $6$ invertible, which the proof did not use (owner card 2026-12-28 17:09Z, \"Strengthen it, merge when green\"; bean qou-d8mv). Measurability ($c_1 = c_2 = 0$) is not a field of the Lean structure and is stated in a Remark." },
  ],
});
