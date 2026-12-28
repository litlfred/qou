import QOU.Transcendental.InformationTheory.UniversalGates.ComplexGates
import QOU.Transcendental.InformationTheory.UniversalGates.DenseCircuits

/-!
# Enough tangent directions give universality

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `isUniversal_of_full`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- **Enough tangent directions give universality.** -/
theorem isUniversal_of_full {G : Set (RealGate ℝ)} (hG : ∀ g ∈ G, IsOrthogonal g.kernel) {l : ℕ}
    (hl : 2 ≤ l) (h : ∀ κ : BitVec l → BitVec l → ℝ, (∀ x y, κ x y = -κ y x) →
      κ ∈ tangentKernels (circuitGroup hG l)) : IsUniversal G := by
  intro r U hU ε hε
  refine ⟨l + 1, fun _ => false, [], ?_⟩
  rw [Circuit.eval_nil]
  let V : ComplexGate ℝ (r + l) := fun x y => (placeKernel (Fin.castAdd l) U x y, 0)
  have hV : V.IsUnitary := by
    intro ψ
    have h1 := normSq_placeKernel (Fin.castAdd_injective r l) hU
    have h2 : ∀ x, applyComplexGate V ψ x =
        (applyRealOp (placeKernel (Fin.castAdd l) U) (fun y => (ψ y).1) x,
          applyRealOp (placeKernel (Fin.castAdd l) U) (fun y => (ψ y).2) x) := by
      intro x
      unfold applyComplexGate applyRealOp
      ext1
      · rw [Prod.fst_sum]; exact Finset.sum_congr rfl fun y _ => by simp [complexMul, V]
      · rw [Prod.snd_sum]; exact Finset.sum_congr rfl fun y _ => by simp [complexMul, V]
    simp only [complexBorn, h2, Finset.sum_add_distrib]
    exact congrArg₂ (· + ·) (h1 _) (h1 _)
  obtain ⟨u, hu, huV⟩ := exists_mem_eq_encode hG hl (show l ≤ r + l + 1 by omega) h hV
  obtain ⟨C, hC⟩ := exists_circuit_near (n := r + (l + 1)) hG hu hε
  refine ⟨C, fun ξ => ?_⟩
  have h2 := hC (tensor (a := l + 1) ξ (basisState fun _ => false))
  rw [normSq_tensor_basis, huV] at h2
  refine le_trans (le_of_eq (congrArg normSq (funext fun x => ?_))) h2
  have h4 := applyRealOp_tensor (a := l + 1) U ξ (basisState fun _ => false)
  rw [← h4, ← encodeRealGate_real]; rfl

end QOU.InformationTheory.ToffoliHadamard.Universal
