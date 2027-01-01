import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace

/-!
# The field of meromorphic functions is finite over `ℂ(x)`: `no_succ`

One step towards `exists_functionField`; see `FunctionField.lean`.

Archimedean step: T3 no_succ
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- Of `d + 1` functions, some combination with coefficients in `ℂ[f]` vanishes, when `f` has only
one pole, of order at most `d`. -/
theorem no_succ {P : X} {d : ℕ} (hd : 1 ≤ d) {f : Mero X} (hf : f ∈ poleSpace P d)
    (ht : Transcendental ℂ f)
    (w : Fin (d + 1) → Mero X) :
    ¬∀ p : Fin (d + 1) → ℂ[X], ∑ l, aeval f (p l) * w l = 0 → ∀ l, p l = 0 := by
  intro hind
  choose q hq0 hq using fun l => exists_clear hf ht (w l)
  -- one bound for the poles at `P`
  obtain ⟨m, hm⟩ : ∃ m : ℕ, ∀ l, aeval f (q l) * w l ∈ poleSpace P m := by
    refine ⟨∑ l, (-ord P (aeval f (q l) * w l)).toNat, fun l => ⟨hq l, .inr ?_⟩⟩
    have := Finset.single_le_sum (f := fun l => (-ord P (aeval f (q l) * w l)).toNat)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ l)
    omega
  let v : Fin (m + 1) × Fin (d + 1) → Mero X :=
    fun il => f ^ (il.1 : ℕ) * (aeval f (q il.2) * w il.2)
  have hvL : ∀ il, v il ∈ poleSpace P (m * d + m) := fun il => by
    have h1 := mul_mem_poleSpace (pow_mem_poleSpace hf il.1) (hm il.2)
    refine ⟨h1.1, h1.2.mono ?_⟩
    have : (il.1 : ℕ) * d ≤ m * d := Nat.mul_le_mul_right d (Nat.lt_succ_iff.1 il.1.2)
    omega
  have hvind : LinearIndependent ℂ v := by
    refine Fintype.linearIndependent_iff.2 ?_
    intro g hg il
    let p : Fin (d + 1) → ℂ[X] := fun l => ∑ i : Fin (m + 1), monomial (i : ℕ) (g (i, l))
    have hp : ∑ l, aeval f (p l * q l) * w l = 0 := by
      rw [← hg, Fintype.sum_prod_type, Finset.sum_comm]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp only [p, map_mul, map_sum, aeval_monomial, Finset.sum_mul, v, Algebra.smul_def]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring
    have h0 := congrArg (coeff · (il.1 : ℕ))
      ((mul_eq_zero.1 (hind (fun l => p l * q l) hp il.2)).resolve_right (hq0 _))
    simp only [p, finset_sum_coeff, coeff_monomial, coeff_zero] at h0
    rw [Finset.sum_eq_single il.1 (fun b _ hb => if_neg (fun e => hb (Fin.ext e)))
      (fun h' => absurd (Finset.mem_univ _) h'), if_pos rfl] at h0
    exact h0
  obtain ⟨hfin, hdim⟩ := finrank_poleSpace P (m * d + m)
  have hcard := finrank_span_eq_card hvind
  have hle := Submodule.finrank_mono (Submodule.span_le.2 (Set.range_subset_iff.2 hvL))
  rw [hcard, Fintype.card_prod, Fintype.card_fin, Fintype.card_fin] at hle
  have : (m + 1) * (d + 1) = m * d + m + d + 1 := by ring
  omega

end CompactSurface
