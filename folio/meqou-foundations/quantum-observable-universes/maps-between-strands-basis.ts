import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:maps-between-strands-basis",
  title: "The noncrossing diagrams are a basis of the maps between strands",
  proofs: ["prf:maps-between-strands-basis"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.maps_between_strands_items",
    validation: "not_checked",
  },
  uses: [
    "def:snake-identity",
    "def:quantum-observable-universe",
    "thm:crossing-from-loop-value",
    "thm:strands-are-planar",
    "prop:planar-bounds-sharp",
    "prop:temperley-lieb-comodule-maps",
  ],
  cites: ["bichon2003"],
  tags: ["fundamental-object", "braiding", "temperley-lieb", "loop-value", "fusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QuantumObservableUniverses.maps_between_strands_items. Axioms propext, Classical.choice, Quot.sound at most. Issue #21150." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Proved over any commutative ring. Lean: item 1 is noncrossing_diagrams_independent, items 2 and 3 are maps_between_strands_basis, item 4 is maps_between_fundamental_strands, the count is card_noncrossing_diagrams, and the example is maps_between_strands_basis_example. The general lemmas are MathlibExt/QuantumSL2/ArcDiagrams.lean, PlanarOverRing.lean and StrandBasis.lean, and the functor of the example is HeckeTemperleyLieb/TLRectFibreStrands.lean. The example shows that items 1 to 3 are not vacuous. Item 4: the Lean witness QOU/Core/QFaithfulObservableUniverseWitness.lean has loop value -2, so delta^2 - 4 = 0 there; models that satisfy the hypotheses are given by thm:universe-with-given-loop-value.",
    },
  ],
});
