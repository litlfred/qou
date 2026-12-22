import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Metrizable.Urysohn
import QOU.Transcendental.InformationTheory.TuringSuspension

/-!
# A Turing-complete real flow on a compact metrizable space

The real-time case of `QOU.InformationTheory.TuringSuspension`, and the Lean statement behind
`prop:reeb-turing-completeness-classical`: a flow without rest points on a compact metrizable
space, with a closed cross-section whose first-return map (return time `1`) simulates a universal
Turing machine, and whose reachability problem is undecidable.

The realisation of this return map by a Reeb flow on a closed contact 3-manifold is cited
[cardona2021], not proved here. Ref: https://doi.org/10.1073/pnas.2026818118
-/

open Turing Topology

namespace QOU.InformationTheory

/-- **Turing-complete flow with undecidable reachability.** Archimedean step: T1 the time line `ℝ`. -/
theorem turing_complete_flow :
    ∃ (a b : ℕ) (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) (w : ℕ → List (Fin (b + 1))),
      let F := machineHomeo M
      let φ := Suspension.flow (R := ℝ) F
      let σ := fun k => Suspension.mk F k (0 : ℝ)
      CompactSpace (Suspension ℝ F) ∧ TopologicalSpace.MetrizableSpace (Suspension ℝ F) ∧
      (∀ t, 0 < t → t < 1 → ∀ x, φ t x ≠ x) ∧
      IsClosedEmbedding σ ∧ (∀ k, φ 1 (σ k) = σ (F k)) ∧
      (∀ t k, φ t (σ k) ∈ Set.range σ ↔ ∃ n : ℤ, t = n) ∧
      IsOpen (haltRegion ℝ M) ∧
      (∀ l, (∃ t, 0 ≤ t ∧ φ t (startPoint ℝ M l) ∈ haltRegion ℝ M) ↔ (TM0.eval M l).Dom) ∧
      Computable w ∧
      ¬ ComputablePred fun n : ℕ => ∃ t, 0 ≤ t ∧ φ t (startPoint ℝ M (w n)) ∈ haltRegion ℝ M := by
  obtain ⟨a, b, M, w, hw, h⟩ := exists_flow_reachability_not_computable ℝ
  have hK : CompactSpace (Suspension ℝ (machineHomeo M)) := inferInstance
  have hT : T2Space (Suspension ℝ (machineHomeo M)) := inferInstance
  have hS : SecondCountableTopology (Suspension ℝ (machineHomeo M)) := inferInstance
  have hN : NormalSpace (Suspension ℝ (machineHomeo M)) := NormalSpace.of_compactSpace_r1Space
  have h4 : T4Space (Suspension ℝ (machineHomeo M)) := ⟨⟩
  exact ⟨a, b, M, w, hK, TopologicalSpace.metrizableSpace_of_t3_secondCountable _,
    fun t h₀ h₁ x => Suspension.flow_ne_self h₀ h₁ x, Suspension.isClosedEmbedding_section,
    Suspension.flow_one_section, Suspension.flow_section_mem_iff, isOpen_haltRegion ℝ M,
    reaches_haltRegion_iff ℝ M, hw, h⟩

end QOU.InformationTheory
