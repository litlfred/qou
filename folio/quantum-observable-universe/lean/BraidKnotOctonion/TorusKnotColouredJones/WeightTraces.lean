import BraidKnotOctonion.TorusKnotColouredJones.Isotypic

/-!
# The part of highest weight `c` from the weight traces

Let `X` be an endomorphism of the module `M` and `P_c` the projection to the weight `c`.

* **`trace_amp_eq`**: the trace of `X` on the part of highest weight `c` is `tr (X P_c) - tr (X P_{c+2})`.
* `trace_Kp`: `tr (X K)` is the sum of these traces times `∑_j s^{2 (c - 2 j)}`.

*Why.* The weight `c` occurs in `V_a` once if `c ∈ {-a, -a + 2, …, a}`, and not otherwise. For `c ≥ 0` it occurs in `V_a` and `c + 2`
does not exactly when `a = c`. ∎
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular Finset
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1}

/-- The trace of a diagonal operator on `V_a`. -/
theorem trace_diag (a : ℕ) (T : Module.End R (V R a)) (t : Fin (a + 1) → R) (hT : ∀ j, T (vb a j) = t j • vb a j) :
    LinearMap.trace R (V R a) T = ∑ j, t j := by
  have h1 : T = ∑ j, (LinearMap.proj j : V R a →ₗ[R] R).smulRight (t j • vb a j) := by
    refine ext_vb fun k => ?_
    rw [LinearMap.sum_apply, sum_eq_single k]
    · rw [hT]
      change t k • (vb a k : V R a) = (vb a k : V R a) k • (t k • (vb a k : V R a))
      rw [show (vb a k : V R a) k = 1 from Pi.single_eq_same (M := fun _ => R) k 1, one_smul]
    · intro j _ hj
      change (vb a k : V R a) j • (t j • (vb a j : V R a)) = 0
      rw [show (vb a k : V R a) j = 0 from Pi.single_eq_of_ne (M := fun _ => R) hj 1, zero_smul]
    · exact fun h => absurd (mem_univ k) h
  conv_lhs => rw [h1]
  rw [map_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [trace_rankOne]
  change t j * (vb a j : V R a) j = _
  rw [show (vb a j : V R a) j = 1 from Pi.single_eq_same (M := fun _ => R) j 1, mul_one]

theorem trace_P (a : ℕ) (c : ℤ) : LinearMap.trace R (V R a) ((irrepWt hsi a).P c) = ∑ j : Fin (a + 1), if wt a j = c then 1 else 0 :=
  trace_diag a _ _ fun j => (opOn_vb a _ j).trans (by split_ifs <;> simp)

theorem trace_K (a : ℕ) : LinearMap.trace R (V R a) (irrepWt hsi a).Kp = ∑ j : Fin (a + 1), zpowOf s si hsi (2 * wt a j) :=
  trace_diag a _ _ fun j => (irrepKp_vb a j).trans (by rw [irrepKpOf_diag_eq s si hsi (Nat.le_of_lt_succ j.isLt)])

/-- The weight `c ≥ 0` occurs in `V_a` and `c + 2` does not exactly when `a = c`. -/
theorem trace_P_sub (a c : ℕ) : LinearMap.trace R (V R a) ((irrepWt hsi a).P c) - LinearMap.trace R (V R a) ((irrepWt hsi a).P (c + 2)) =
    if a = c then 1 else 0 := by
  have h : ∀ e : ℤ, (∑ j : Fin (a + 1), if wt a j = e then (1 : R) else 0) = if ∃ j : ℕ, j ≤ a ∧ (a : ℤ) - 2 * j = e then 1 else 0 := by
    intro e
    split_ifs with he
    · obtain ⟨j, hj, hje⟩ := he
      rw [sum_eq_single (⟨j, by omega⟩ : Fin (a + 1))]
      · rw [if_pos (by simp only [wt]; omega)]
      · intro k _ hk
        exact if_neg fun h => hk (Fin.ext (by simp only [wt] at h ⊢; omega))
      · exact fun h => absurd (mem_univ _) h
    · exact sum_eq_zero fun j _ => if_neg fun h => he ⟨j, by omega, by simp only [wt] at h; omega⟩
  rw [trace_P, trace_P, h, h]
  by_cases hac : a = c
  · subst hac
    rw [if_pos ⟨0, by omega, by simp⟩, if_neg (by rintro ⟨j, h1, h2⟩; omega), if_pos rfl, sub_zero]
  · rw [if_neg hac]
    by_cases hc : ∃ j : ℕ, j ≤ a ∧ (a : ℤ) - 2 * j = c
    · obtain ⟨j, h1, h2⟩ := hc
      rw [if_pos ⟨j, h1, h2⟩, if_pos ⟨j - 1, by omega, by omega⟩, sub_self]
    · rw [if_neg hc, if_neg (fun ⟨j, h1, h2⟩ => hc ⟨j + 1, by omega, by push_cast; omega⟩), sub_self]

variable {M : Type u} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
  {ρ : WtRep hsi (Module.End R M)} {K : Type} [Fintype K] {a : K → ℕ} {i : ∀ k, V R (a k) →ₗ[R] M} {p : ∀ k, M →ₗ[R] V R (a k)}
  (hs : UnitGeneric s) (hi : ∀ k, IsWtHom (irrepWt hsi (a k)) ρ (i k)) (hp : ∀ k, IsWtHom ρ (irrepWt hsi (a k)) (p k))
  (h : ∑ k, i k ∘ₗ p k = LinearMap.id)

include hs hi hp h in
/-- **The trace on the part of highest weight `c`** is a difference of weight traces. -/
theorem trace_amp_eq {X : Module.End R M} (hX : IsWtHom ρ ρ X) (c : ℕ) :
    LinearMap.trace R (K → R) (amp i p c X) = LinearMap.trace R M (X * ρ.P c) - LinearMap.trace R M (X * ρ.P (c + 2)) := by
  rw [trace_hom hs hi hp h hX (T' := fun e => (irrepWt hsi e).P c) (fun k => ((hi k).P c).symm),
    trace_hom hs hi hp h hX (T' := fun e => (irrepWt hsi e).P (c + 2)) (fun k => ((hi k).P (c + 2)).symm), trace_amp, ← sum_sub_distrib]
  refine sum_congr rfl fun k _ => ?_
  rw [← mul_sub, trace_P_sub]
  split_ifs <;> simp

include hs hi hp h in
/-- **The trace with the turn weights.** -/
theorem trace_Kp {X : Module.End R M} (hX : IsWtHom ρ ρ X) {N : ℕ} (hN : ∀ k, a k < N) :
    LinearMap.trace R M (X * ρ.Kp) =
      ∑ c ∈ range N, LinearMap.trace R (K → R) (amp i p c X) * ∑ j : Fin (c + 1), zpowOf s si hsi (2 * wt c j) := by
  rw [trace_hom hs hi hp h hX (T' := fun e => (irrepWt hsi e).Kp) (fun k => LinearMap.ext fun x => ((hi k).Kp x).symm)]
  simp only [trace_amp, trace_K, sum_mul]
  rw [sum_comm]
  refine sum_congr rfl fun k _ => ?_
  rw [sum_eq_single_of_mem (a k) (mem_range.2 (hN k)), if_pos rfl]
  intro c _ hc
  rw [if_neg (Ne.symm hc), zero_mul]

end QOU.Mass.QuantumSl2.Alg
