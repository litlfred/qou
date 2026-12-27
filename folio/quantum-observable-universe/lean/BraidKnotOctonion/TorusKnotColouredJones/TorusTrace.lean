import BraidKnotOctonion.TorusKnotColouredJones.Weights

/-!
# The trace of a torus braid on each isotypic part

Let `G` be the operator of the braid `(σ_0 ⋯ σ_{n-1})^t` on `V_d^{⊗ p}`, `p = n + 1`, with `t` coprime to `p`, and `C(c) = c (c + 2)`.
Let `τ_c = ∑_w G_{ww}` over the words of weight `c`, minus the same sum for the weight `c + 2`; this is the trace of `G` on the part of
highest weight `c`.

* **`tau_eq`**: `τ_c = ∑_y ([p y = -c] T^{t (y (p y - 2) - C(d))} - [p y = -c - 2] T^{t (y (p y + 2) - C(d))})`, over the weights `y` of
  `V_d`.

*Proof.* On the part of highest weight `c` the power `G^p`, which is `t` full twists, is the scalar `T^{t (C(c) - p C(d))}`. So `τ_c` is
`0` or an integer times a power of `T`, whose exponent is `t (C(c) - p C(d)) / p` (`MathlibExt.FiniteOrderTrace`). The integer is the
value at `T = 1`, where the braid permutes the words cyclically and fixes the constant ones only. ∎

-- Ref: [rosso-jones1993]; H. R. Morton, *The coloured Jones function and Alexander polynomial for torus knots* (1995).
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular Finset LaurentPolynomial QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance MathlibExt.KashaevJones
  MathlibExt.FiniteOrderTrace
open Finsupp (single)
open QOU.Mass.QuantumSl2.StateSumHolonomic
open scoped TensorProduct

theorem spec_injective : Function.Injective (spec sU) := fun x y h => by
  rw [spec_sU, spec_sU] at h; exact IsFractionRing.injective _ _ h

theorem spec_zp (k : ℤ) : spec sU (T k) = zpowOf sq sq⁻¹ sq_mul_inv k := by rw [spec_T]; rfl

/-- The trace of the torus braid on the part of highest weight `c`. -/
noncomputable def tau (d n t : ℕ) (c : ℤ) : ℤ[T;T⁻¹] := wtr d n (torusBraid n t) c - wtr d n (torusBraid n t) (c + 2)

/-- The part of highest weight `c`, for one operator `G` and one decomposition of `V_d^{⊗ p}`. -/
theorem exists_parts (d n t : ℕ) : ∃ (G : Module.End Qs (pwQ d n).M) (K : Type) (_ : Fintype K) (a : K → ℕ) (A : ℕ → Module.End Qs (K →
    Qs)),
    op d n G = (rp d n (torusBraid n t)).1 ∧
    (∀ c : ℕ, LinearMap.trace Qs (K → Qs) (A c) = spec sU (tau d n t c)) ∧
    (∀ c : ℕ, A c ^ (n + 1 + 1) = spec sU (T (t * (cas c - (n + 1) * cas d))) • A c) ∧
    ∀ N, (∀ k, a k < N) → LinearMap.trace Qs (pwQ d n).M (G * (pwQ d n).rep.Kp) =
      ∑ c ∈ range N, LinearMap.trace Qs (K → Qs) (A c) * ∑ j : Fin (c + 1), zpowOf sq sq⁻¹ sq_mul_inv (2 * wt c j) := by
  obtain ⟨G, hG, h1, h2⟩ := exists_hom d n t
  obtain ⟨K, _, a, i, p, hi, hp, h⟩ := dec_pw (R := Qs) (hsi := sq_mul_inv) gen_sq d n
  refine ⟨G, K, inferInstance, a, fun c => amp i p c G, h1, fun c => ?_, fun c => ?_, fun N hN => trace_Kp gen_sq hi hp h hG hN⟩
  · rw [trace_amp_eq gen_sq hi hp h hG, trace_word, trace_word, h1, tau, map_sub, ← sum_diag, ← sum_diag]
  · refine amp_pow gen_sq hi hp h hG fun k hk => ?_
    rw [h2]
    have h3 := full_hom gen_sq d n (a k) (i k) (hi k)
    have h4 : ∀ m : ℕ, (full sq_mul_inv d n ^ m) ∘ₗ i k = zpowOf sq sq⁻¹ sq_mul_inv (m * (cas (a k) - (n + 1) * cas d)) • i k := by
      intro m
      induction m with
      | zero => rw [pow_zero, Nat.cast_zero, zero_mul, zpowOf_zero, one_smul]; rfl
      | succ m ih =>
        rw [pow_succ', Module.End.mul_eq_comp, LinearMap.comp_assoc, ih, LinearMap.comp_smul, h3, smul_smul, zpowOf_mul]
        congr 2; push_cast; ring
    have h5 : cas c = cas (a k) := by rw [hk]
    rw [h4, spec_zp, h5]

theorem one_tau {d n t : ℕ} (hc : t.Coprime (n + 1)) (c : ℤ) : one' (tau d n t c) =
    ∑ x : Fin (d + 1), ((if (n + 1 : ℤ) * lw d x = -c then 1 else 0) - if (n + 1 : ℤ) * lw d x = -(c + 2) then 1 else 0) := by
  rw [tau, map_sub, one_wtr d hc, one_wtr d hc, sum_sub_distrib]

/-- The exponent at the weight `y`. -/
def ex (d n t : ℕ) (y : ℤ) : ℤ := t * (y * ((n + 1) * y - 2) - cas d)

/-- **The trace on each part.** -/
theorem tau_eq {d n t : ℕ} (hc : t.Coprime (n + 1)) (c : ℕ) : tau d n t c =
    ∑ x : Fin (d + 1), ((if (n + 1 : ℤ) * lw d x = -c then T (ex d n t (lw d x)) else 0) -
      if (n + 1 : ℤ) * lw d x = -(c + 2) then T (ex d n t (-lw d x)) else 0) := by
  obtain ⟨G, K, _, a, A, -, h1, h2, -⟩ := exists_parts d n t
  have h0 := one_tau (d := d) hc c
  have hp : ((n : ℤ) + 1) ≠ 0 := by positivity
  by_cases h : ∃ x : Fin (d + 1), (n + 1 : ℤ) * lw d x = -c ∨ (n + 1 : ℤ) * lw d x = -(c + 2)
  · obtain ⟨e, he⟩ : ∃ e, (t : ℤ) * (cas c - (n + 1) * cas d) = ((n + 1 : ℕ) : ℤ) * e := by
      obtain ⟨x, hx | hx⟩ := h
      · exact ⟨ex d n t (lw d x), by rw [show (c : ℤ) = -((n + 1) * lw d x) by omega, cas, ex]; push_cast; ring⟩
      · exact ⟨ex d n t (-lw d x), by rw [show (c : ℤ) = -((n + 1) * lw d x) - 2 by omega, cas, ex]; push_cast; ring⟩
    have h3 : tau d n t c = LaurentPolynomial.C (one' (tau d n t c)) * T e :=
      eq_monomial spec_injective n.succ_pos (by rw [h2, he]) (h1 c)
    have h4 : ∀ x : Fin (d + 1), (n + 1 : ℤ) * lw d x = -c → ex d n t (lw d x) = e := fun x hx => by
      refine mul_left_cancel₀ hp ?_
      push_cast at he
      rw [← he, show (c : ℤ) = -((n + 1) * lw d x) by omega, cas, ex]; ring
    have h5 : ∀ x : Fin (d + 1), (n + 1 : ℤ) * lw d x = -(c + 2) → ex d n t (-lw d x) = e := fun x hx => by
      refine mul_left_cancel₀ hp ?_
      push_cast at he
      rw [← he, show (c : ℤ) = -((n + 1) * lw d x) - 2 by omega, cas, ex]; ring
    rw [h3, h0, map_sum, sum_mul]
    refine sum_congr rfl fun x _ => ?_
    rw [map_sub, sub_mul]
    congr 1
    · split_ifs with hx
      · rw [h4 x hx, map_one, one_mul]
      · rw [map_zero, zero_mul]
    · split_ifs with hx
      · rw [h5 x hx, map_one, one_mul]
      · rw [map_zero, zero_mul]
  · push_neg at h
    rw [sum_eq_zero fun x _ => by rw [if_neg (h x).1, if_neg (h x).2, sub_zero]] at h0 ⊢
    exact eq_zero_of_eval_one spec_injective n.succ_pos (h2 c) (h1 c) h0

end QOU.Mass.QuantumSl2.Alg
