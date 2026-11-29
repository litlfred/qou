import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:volume-from-rigidity",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration volume_from_rigidity derives rank V = 2 from C(rank V, 2) = 1, a field of SymplecticSelfDualContext; the factorisation of the volume form through Λ²V ≅ 𝟙 in a rigid monoidal category is not formalised." },
  ],
  lean: { ref: "qou:QOU.Core.volume_from_rigidity",
    validation: "not_checked",
  },
  title: "Volume form from rigidity and symplectic self-duality",
  uses: ["def:quantum-observable-universe"],
  proofs: ["prf:volume-from-rigidity"],
  examples: ["ex:frobenius-su2", "ex:dagger-su2", "ex:su2-volume-from-rigidity", "rem:spin-half-representation"],
  tags: ["category-theory", "volume"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/volume-from-rigidity-0.svg", blockIndex: 0, hash: "e112e206bddc" },
  ],

});
