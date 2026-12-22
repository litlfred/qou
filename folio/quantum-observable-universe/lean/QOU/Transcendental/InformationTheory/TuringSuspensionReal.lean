import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Metrizable.Urysohn
import QOU.InformationTheory.TuringSuspension
import QOU.Transcendental.InformationTheory.SuspensionTopology

/-!
# A Turing-complete real flow on a compact metrizable space

The real-time case of `QOU.InformationTheory.TuringSuspension`, and the Lean statement behind
`prop:reeb-turing-completeness-classical`: a flow without rest points on a compact metrizable
space, with a closed cross-section whose first-return map (return time `1`) simulates a universal
Turing machine, and whose reachability problem is undecidable.

The realisation of this return map by a Reeb flow on a closed contact 3-manifold is cited
[cardona2021], not proved here. Ref: https://doi.org/10.1073/pnas.2026818118

A machine step reads one cell of the tape, so the machine map is continuous, and so are the history
map and its inverse. That is the instance `IsHomeoPerm (machinePerm M)`.

Archimedean step: T3 `turing_complete_flow`
-/

open Turing Topology

namespace QOU.InformationTheory

/-- The machine permutation is a homeomorphism: each step reads one cell. -/
instance {a b : ℕ} (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) :
    IsHomeoPerm (machinePerm M) := by
  have actTape_cont : ∀ s : TM0.Stmt (Fin (b + 1)), Continuous (actTape s) := by
    intro s
    refine continuous_pi fun i => ?_
    rcases s with (_ | _) | c
    · exact continuous_apply _
    · exact continuous_apply _
    · change Continuous fun T : ℤ → Fin (b + 1) => if i = 0 then c else T i
      split_ifs
      · exact continuous_const
      · exact continuous_apply _
  have hf : Continuous (machineMap M) := by
    have h : Continuous fun p : (Fin (a + 2) × Fin (b + 1)) × (ℤ → Fin (b + 1)) =>
        machineMapAux M p.1 p.2 := by
      refine continuous_prod_of_discrete_left.2 fun ⟨q, c⟩ => ?_
      change Continuous fun T => machineMapAux M (q, c) T
      unfold machineMapAux
      refine Fin.cases ?_ (fun q => ?_) q
      · exact continuous_const.prodMk continuous_id
      · simp only [Fin.cases_succ]
        rcases M q c with _ | ⟨q', s⟩
        · exact continuous_const.prodMk continuous_id
        · exact continuous_const.prodMk (actTape_cont s)
    have h₀ : Continuous fun x : MachineSpace a b => x.2 0 := (continuous_apply 0).comp continuous_snd
    exact h.comp ((continuous_fst.prodMk h₀).prodMk continuous_snd)
  refine ⟨continuous_pi fun i => ?_, continuous_pi fun i => ?_⟩
  · change Continuous fun s : HistorySpace a b => historyMap (machineMap M) s i
    unfold historyMap
    split_ifs
    · exact (continuous_apply 1).add (hf.comp (continuous_apply 0))
    · exact continuous_apply _
  · change Continuous fun s : HistorySpace a b => historyInv (machineMap M) s i
    unfold historyInv
    split_ifs
    · exact (continuous_apply 0).sub (hf.comp (continuous_apply (-1)))
    · exact continuous_apply _

/-- **Turing-complete flow with undecidable reachability.** -/
theorem turing_complete_flow :
    ∃ (a b : ℕ) (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) (w : ℕ → List (Fin (b + 1))),
      let F := machinePerm M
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
  have hK : CompactSpace (Suspension ℝ (machinePerm M)) := inferInstance
  have hT : T2Space (Suspension ℝ (machinePerm M)) := inferInstance
  have hS : SecondCountableTopology (Suspension ℝ (machinePerm M)) := inferInstance
  have hN : NormalSpace (Suspension ℝ (machinePerm M)) := NormalSpace.of_compactSpace_r1Space
  have h4 : T4Space (Suspension ℝ (machinePerm M)) := ⟨⟩
  have hc : IsClopen (haltedSet a b) := (isClopen_discrete ({0} : Set (Fin (a + 2)))).preimage
    (continuous_fst.comp (continuous_apply 0))
  have hq := Suspension.isOpenQuotientMap_mk (R := ℝ) (F := machinePerm M)
  exact ⟨a, b, M, w, hK, TopologicalSpace.metrizableSpace_of_t3_secondCountable _,
    fun t h₀ h₁ x => Suspension.translate_ne_self h₀ h₁ x,
    (hq.continuous.comp (continuous_id.prodMk continuous_const)).isClosedEmbedding
      Suspension.section_injective,
    Suspension.translate_one_section, Suspension.translate_section_mem_iff,
    hq.isOpenMap _ (hc.isOpen.prod isOpen_Ioo), reaches_haltRegion_iff ℝ M, hw, h⟩

end QOU.InformationTheory
