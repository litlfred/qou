import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mobius-energy-additive-constant",
  title: "The additive constant in the classical limit of the Möbius energy",
  interprets: "prop:mobius-energy",
  tags: ["mobius-energy", "classical-limit", "normalisation"],
  uses: ["prop:mobius-energy"],
  authorNotes: [
    { kind: "note", date: "2026-12-26", body: "Moved out of prop:mobius-energy (owner standing rule 2026-12-11, case 3: an unproved trailing claim goes to a remark), after the agreement review restale-review-r4 (2026-12-26) found that the paragraph asserted the Möbius invariance of E_cat, which is never established (the proof says invariance at q ≠ 1 is not used), and that the 'every real value' claim is not stated by the proposition's lean.ref. The Möbius-invariance clause is dropped. The 'every real value is realised / no universal value' sentence is formalised in `QOU/MassTheory/MobiusEnergy.lean`: `CategoricalMobiusEnergy.classicalLimitConst_surjective` and `no_universal_classicalLimitConst` (sorry-free, axioms propext, Classical.choice, Quot.sound per the 2026-09-15 note on prop:mobius-energy). Original paragraph: 'The additive constant is not determined by the construction. Shifting E_cat by any real a shifts const by a while preserving both the Möbius invariance of E_cat and the relation itself, so every real value of const is realised and no single value holds across instances. Reading const as a topological normalisation, a quantity determined by the knot type of ϱ alone, requires further structure fixing the additive zero of E_cat, which the definition above does not supply. What is established here is the *shape* of the classical limit: the categorical energy is an affine function of the classical Möbius energy with slope 1/4.'" },
  ],
});
