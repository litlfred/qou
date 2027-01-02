import QOU.Transcendental.InformationTheory.UniversalGates.InfiniteOrderElement
import QOU.Transcendental.InformationTheory.UniversalGates.InfiniteOrder
import QOU.Transcendental.InformationTheory.UniversalGates.ConjugateKernels

/-!
# The group of a controlled NOT and a rotation on two wires

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `full_two_wires`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {n : ℕ} {G : Set (RealGate ℝ)}

/-- The two-wire group of the controlled NOT and a rotation has every skew tangent direction. -/
theorem full_two_wires (hG : ∀ g ∈ G, IsOrthogonal g.kernel) (hcn : cnotGate ∈ G) {c s : ℝ}
    (hS : oneGate (rotGate c s) ∈ G) (hcs : c ^ 2 + s ^ 2 = 1) (hc : c ≠ 0) (hs : s ≠ 0)
    (hne : c ^ 2 ≠ s ^ 2) {κ : BitVec 2 → BitVec 2 → ℝ} (hκ : ∀ x y, κ x y = -κ y x) :
    κ ∈ tangentKernels (circuitGroup hG 2) := by
  obtain ⟨g, hg, hinf⟩ := exists_infinite_order hG hcn hS hcs hc hs hne
  obtain ⟨X, hX, hX0⟩ := exists_tangent_of_infinite_order
    (Subgroup.isClosed_topologicalClosure _) hg hinf
  set K := circuitGroup hG 2 with hK
  have hT : op.symm X ∈ tangentKernels K := by
    change op (op.symm X) ∈ tangentSpace K
    rw [op.apply_symm_apply]; exact hX
  obtain ⟨u, hu, hu'⟩ := exists_wire_mem hG hS (0 : Fin 2)
  rw [wireKernel_rot] at hu'
  have htr : ∀ c s : ℝ, (fun x y => rotKernel c s (0 : Fin 2) y x) = rotKernel c (-s) 0 := by
    intro c s
    funext x y
    rw [eq_vec x, eq_vec y, rotKernel_zero, rotKernel_zero]
    generalize x 0 = x0; generalize x 1 = x1; generalize y 0 = y0; generalize y 1 = y1
    cases x0 <;> cases x1 <;> cases y0 <;> cases y1 <;> simp
  have hinv : ((u⁻¹ : unitary (WireOp 2)) : WireOp 2) = op (rotKernel c (-s) 0) := by
    change star (u : WireOp 2) = _
    rw [hu', star_op, htr]
  have hperm : ∀ i j : Fin 2, i ≠ j → ∀ κ ∈ tangentKernels K,
      (fun x y => κ (cnotPerm i j x) (cnotPerm i j y)) ∈ tangentKernels K := by
    intro i j hij κ hκ
    obtain ⟨w, hw, hw'⟩ := exists_cnot_mem hG hcn hij
    have := conj_mem_tangentKernels hw hw' hκ
    convert this using 1
    funext x y
    simp [kmul, permKernel]
  obtain ⟨N, hN, h⟩ := two_wire_irreducible (t := 1 / 2) (c' := c⁻¹) (s' := s⁻¹) (by norm_num)
    (mul_inv_cancel₀ hc) (mul_inv_cancel₀ hs) hcs (tangentKernels K).toAddSubgroup
    (fun c _ h => Submodule.smul_mem _ c h)
    (fun κ hκ => by have := conj_mem_tangentKernels hu hu' hκ; rwa [htr] at this)
    (fun κ hκ => by
      have := conj_mem_tangentKernels (inv_mem hu) hinv hκ
      rwa [htr, neg_neg] at this)
    (hperm 0 1 (by decide)) (hperm 1 0 (by decide)) hT (skew_of_mem hT)
    (fun h0 => hX0 (op.symm.map_eq_zero_iff.1 h0))
  refine mem_of_pauli_mem (t := 1 / 2) (by norm_num) (tangentKernels K).toAddSubgroup
    (fun c _ h => Submodule.smul_mem _ c h) (fun a b hab => ?_) hκ
  have := Submodule.smul_mem (tangentKernels K) N⁻¹ (h a b hab)
  rwa [smul_smul, inv_mul_cancel₀ hN.ne', one_smul] at this

end QOU.InformationTheory.ToffoliHadamard.Universal
