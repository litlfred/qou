import { definition } from "../../schema/builders";

export default definition({
  label: "def:higher-forms",
  defines: ["higher-forms"],
  title: "Higher differential forms",
  tags: ["differential-forms", "category-theory"],
  lean: { ref: "qou:QOU.HigherForms",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe"],
  examples: ["ex:higher-forms-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Ring-first Lean for the Kähler case (commutative S, Ω = Ω[S/R]), MathlibExt/KaehlerMaximalProlongation.lean, prose updated 2026-12-26 (owner card) with a maximal-prolongation paragraph. The maximal prolongation Ω²_max = Ω ⊗_S Ω / ⟨Σ daᵢ ⊗ dbᵢ : Σ aᵢ dbᵢ = 0⟩ equals Ω ⊗_S Ω / ⟨da ⊗ db + db ⊗ da⟩ (prolRel_eq_symmRel). It always surjects onto ∧²_S Ω with 2-torsion kernel, and equals ∧²_S Ω when 2 is a unit (prolRel_eq_altRel_of_isUnit_two). The unit hypothesis is needed: over 𝔽₂[X], dX ⊗ dX survives in Ω²_max but dX ∧ dX = 0 (charTwo_counterexample). So the prose's Ω² = ∧²_A Ω¹ is the maximal prolongation when 2 is invertible, but not in general (𝔽₂[X]); in general ∧² is a quotient of Ω²_max (prolRel_le_altRel), so d into it is still well defined by composing. Also: d : Ω → Ω²_max with d(cω) = dc ∧ ω + c dω, and for any connection ∇ : E → Ω ⊗_S E the curvature ∇₁∘∇ into Ω²_max ⊗_S E is S-linear with no condition on 2 (curvature_smul). Axioms propext, Classical.choice, Quot.sound. Noncommutative and categorical versions not covered." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/higher-forms-0.svg", blockIndex: 0, hash: "eee96a54ef11" },
  ],

});
