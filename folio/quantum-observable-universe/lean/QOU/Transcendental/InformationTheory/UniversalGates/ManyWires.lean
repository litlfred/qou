import QOU.Transcendental.InformationTheory.UniversalGates.PlacedTangent
import QOU.Transcendental.InformationTheory.UniversalGates.BracketKernels

/-!
# From few wires to many

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `full_of_few`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- **From few wires to many.** If every skew direction on `l ≥ 2` wires is tangent, the same holds
on every larger number of wires. -/
theorem full_of_few {G : Set (RealGate ℝ)} (hG : ∀ g ∈ G, IsOrthogonal g.kernel) {l : ℕ}
    (hl : 2 ≤ l) (hln : l ≤ n)
    (h : ∀ κ : BitVec l → BitVec l → ℝ, (∀ x y, κ x y = -κ y x) →
      κ ∈ tangentKernels (circuitGroup hG l))
    {κ : BitVec n → BitVec n → ℝ} (hκ : ∀ x y, κ x y = -κ y x) :
    κ ∈ tangentKernels (circuitGroup hG n) := by
  refine mem_of_two_wires (t := 1 / 2) (by norm_num) (hl.trans hln)
    (tangentKernels (circuitGroup hG n)).toAddSubgroup (fun c _ h => Submodule.smul_mem _ c h)
    bracket_mem_tangentKernels (fun i j a b hij hab hd => ?_) hκ
  obtain ⟨σ, hσ, ⟨p, hp⟩, ⟨q, hq⟩⟩ := exists_wires hl hln hij
  have hoff : ∀ j, (∀ i, σ i ≠ j) → a j = false ∧ b j = false := fun j' hj' =>
    hab j' (fun h => hj' p (hp.trans h.symm)) fun h => hj' q (hq.trans h.symm)
  rw [pauli_place hσ hoff]
  have key := placeOp_mem_tangent hG hσ (h (pauli (a ∘ σ) (b ∘ σ)) fun x y => ?_)
  · change op (placeKernel σ (op.symm (op _))) ∈ _ at key
    rw [op.symm_apply_apply] at key
    exact key
  have hd' : dot (a ∘ σ) (b ∘ σ) = 1 := by
    rw [← hd]
    refine Fintype.sum_of_injective σ hσ _ _ (fun j hj => ?_) fun i => rfl
    simp [(hoff j fun i hi => hj ⟨i, hi⟩).1]
  rw [pauli_swap (x := y) (y := x), sdot_eq, if_pos hd']; ring

end QOU.InformationTheory.ToffoliHadamard.Universal
