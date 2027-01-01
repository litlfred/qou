import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean states the relation as the proposition does, in a monoidal category: `QOU.frobenius_relation_monoidal` (`TwistedFrobeniusHopf/frobenius_relation.lean`) proves `(A ◁ Δ_μ) ≫ α⁻¹ ≫ (μ ▷ A) = μ ≫ Δ_μ` in any Mathlib `MonoidalCategory` for an object with an associative multiplication and any copairing `γ : 𝟙 ⟶ A ⊗ A`, with `Δ_μ = ρ⁻¹ ≫ (A ◁ γ) ≫ α⁻¹ ≫ (μ ▷ A)`; no braiding and no ground ring. `QOU.frobenius_relation` is the R-algebra instance. `#print axioms`: propext, Classical.choice, Quot.sound; no sorry." },
    { kind: "note", date: "2026-12-11", body: "Statement names Δ_μ in its copairing form (owner standing rule 2026-12-11, rule 2), the form the Lean QOU.frobenius_relation takes; that it is the transpose of μ is cited (kock2004 §2.3)." },
    { kind: "caveat", date: "2026-11-21", body: "Lean now proves the relation sorry-free over an $R$-algebra with a Frobenius form and copairing (snake identity), as maps $A \\otimes A \\to A \\otimes A$, with $\\Delta_\\mu = (\\mu \\otimes \\mathrm{id}) \\circ (\\mathrm{id} \\otimes \\gamma)$; the identification of this $\\Delta_\\mu$ with the transpose of $\\mu$ is cited (Kock 2004, §2.3), not formalised. The earlier context field `claim_frobenius_relation`, which was the conclusion, is deleted (round-trip audit pass 2, C09). The previous proof paired a map $A \\otimes A \\to A \\otimes A$ with a single test element of $A$; it is rewritten." },
  ],
  label: "prop:frobenius-relation",
  lean: { ref: "qou:QOU.frobenius_relation_monoidal",
    validation: "leanok",
  },
  title: "Frobenius relation",
  uses: ["def:frobenius-pairing"],
  cites: ["kock2004"],
  proofs: ["prf:frobenius-relation"],
  examples: ["ex:frobenius-su2", "ex:frobenius-relation-su2"],
  tags: ["category-theory", "frobenius"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/frobenius-relation-0.svg", blockIndex: 0, hash: "d842661147f3" },
  ],

});
