import MathlibExt.InvariantVectors
import QOU.QuantumGroup.SUqThreeStarAlgebra

set_option autoImplicit false

/-!
# The conjugate of the fundamental matrix of `SU_q(3)`

`u` is unitary by definition. The matrix `v i j = (u i j)*` is not unitary for `q ≠ 1`, but it is
unitary up to positive weights `w`:

`∑ₐ w a · v i a · u l a = w i · δ i l`,  `∑ₖ (w k)⁻¹ · u k i · v k j = (w j)⁻¹ · δ i j`.

* `Weights E d w N`: what is used about the tensor `E`. A cyclic rotation of the indices of `E`
  multiplies it by `w`, and the slices of `E` are orthogonal.
* `weights_epsq`: the twisted antisymmetric tensor satisfies this for `q ≠ 0`, with
  `w = (q², 1, q⁻²)`.
* `sum_v_u`, `sum_u_v`: the two relations.

The first relation comes from writing `v` as a quadratic expression in `u`, as a cofactor. The
second also needs that the transposed determinant relation holds (`det_transpose`), which follows
from unitarity.
-/

namespace QOU.QuantumGroup.SUqThree

open Finset InvariantVectors

variable {E : Fin 3 → Fin 3 → Fin 3 → ℝ} {d w N : Fin 3 → ℝ}

/-- Positive weights `w = d⁻²` that describe the cyclic rotation of `E`. -/
structure Weights (E : Fin 3 → Fin 3 → Fin 3 → ℝ) (d w N : Fin 3 → ℝ) : Prop where
  d_pos : ∀ a, 0 < d a
  w_pos : ∀ a, 0 < w a
  N_pos : ∀ a, 0 < N a
  d_w : ∀ a, d a * d a * w a = 1
  cyc : ∀ a b c, w a * E a b c = E b c a
  orth : ∀ i l, ∑ j, ∑ k, E i j k * E l j k = if i = l then N i else 0

/-- The weights of the twisted antisymmetric tensor. -/
theorem weights_epsq {q : ℝ} (hq : q ≠ 0) :
    Weights (epsq q) ![|q|⁻¹, 1, |q|] ![q ^ 2, 1, (q ^ 2)⁻¹]
      ![1 + q ^ 2, q ^ 2 + q ^ 4, q ^ 4 + q ^ 6] where
  d_pos a := by fin_cases a <;> simp [hq]
  w_pos a := by fin_cases a <;> simp [sq_pos_of_ne_zero hq]
  N_pos a := by
    have h2 : 0 < q ^ 2 := by positivity
    have h4 : 0 < q ^ 4 := by positivity
    have h6 : 0 < q ^ 6 := by positivity
    fin_cases a
    · change 0 < 1 + q ^ 2; linarith
    · change 0 < q ^ 2 + q ^ 4; linarith
    · change 0 < q ^ 4 + q ^ 6; linarith
  d_w a := by
    have h1 : |q| * |q| = q ^ 2 := by rw [abs_mul_abs_self, sq]
    have h2 : (q ^ 2)⁻¹ * q ^ 2 = 1 := inv_mul_cancel₀ (pow_ne_zero 2 hq)
    fin_cases a
    · change |q|⁻¹ * |q|⁻¹ * q ^ 2 = 1
      rw [← mul_inv, h1, h2]
    · change (1 : ℝ) * 1 * 1 = 1
      norm_num
    · change |q| * |q| * (q ^ 2)⁻¹ = 1
      rw [h1, mul_comm, h2]
  cyc a b c := by
    have h2 : (q ^ 2)⁻¹ * q ^ 2 = 1 := inv_mul_cancel₀ (pow_ne_zero 2 hq)
    fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [epsq] <;> first
      | ring1
      | exact h2
      | linear_combination q * h2
  orth i l := by
    fin_cases i <;> fin_cases l <;> simp [Fin.sum_univ_three, epsq] <;> ring

namespace Alg

theorem isUnitary_u : IsUnitary (u E) where
  uv i j := by simpa only [star_u] using (rels E).uv i j
  vu i j := by simpa only [star_u] using (rels E).vu i j

/-- The determinant relation with the roles of rows and columns exchanged. -/
theorem det_transpose (a b c : Fin 3) :
    ∑ i, ∑ j, ∑ k, (E i j k : ℂ) • (u E i a * u E j b * u E k c) = (E a b c : ℂ) • 1 := by
  have h1 : IsUnitary (fun _ _ : Unit => (1 : Alg E)) := ⟨by simp, by simp⟩
  have h3 := isUnitary_u (E := E).tens ((isUnitary_u (E := E)).tens (isUnitary_u (E := E)))
  have h := star_intertwine h1 h3 (T := fun x _ => (E x.1 x.2.1 x.2.2 : ℂ)) (fun x _ => by
    simp only [Fintype.sum_prod_type, tens, univ_unique, sum_singleton, ← mul_assoc]
    exact (rels E).det x.1 x.2.1 x.2.2) () (a, b, c)
  simp only [Fintype.sum_prod_type, tens, univ_unique, sum_singleton, ← mul_assoc,
    Complex.star_def, Complex.conj_ofReal] at h
  exact h.symm

/-- `v` against `E` is quadratic in `u`. -/
theorem sum_E_v (a j k : Fin 3) :
    ∑ i, (E i j k : ℂ) • v E i a = ∑ b, ∑ c, (E a b c : ℂ) • (u E j b * u E k c) := by
  calc _ = ∑ i, v E i a * ∑ a', ∑ b, ∑ c, (E a' b c : ℂ) • (u E i a' * u E j b * u E k c) := by
        refine sum_congr rfl fun i _ => ?_
        rw [(rels E).det, mul_smul_comm, mul_one]
    _ = ∑ a', ∑ b, ∑ c, (E a' b c : ℂ) • ((∑ i, v E i a * u E i a') * (u E j b * u E k c)) := by
        simp only [mul_sum, sum_mul, smul_sum, mul_smul_comm, mul_assoc]
        rw [sum_comm]
        refine sum_congr rfl fun a' _ => ?_
        rw [sum_comm]
        refine sum_congr rfl fun b _ => ?_
        rw [sum_comm]
    _ = _ := by simp [(rels E).vu]

variable (hw : Weights E d w N)
include hw

theorem orth' (i l : Fin 3) :
    ∑ j, ∑ k, (E i j k : ℂ) * (E l j k : ℂ) = if i = l then (N i : ℂ) else 0 := by
  have := congrArg (fun x : ℝ => (x : ℂ)) (hw.orth i l)
  push_cast at this
  simpa only [apply_ite (fun x : ℝ => (x : ℂ)), Complex.ofReal_zero] using this

theorem N_smul_v (i a : Fin 3) : (N i : ℂ) • v E i a =
    ∑ j, ∑ k, (E i j k : ℂ) • ∑ b, ∑ c, (E a b c : ℂ) • (u E j b * u E k c) := by
  calc _ = ∑ l, (∑ j, ∑ k, (E i j k : ℂ) * (E l j k : ℂ)) • v E l a := by simp [orth' hw]
    _ = ∑ j, ∑ k, (E i j k : ℂ) • ∑ l, (E l j k : ℂ) • v E l a := by
        simp only [sum_smul, smul_sum, smul_smul]
        rw [sum_comm]
        refine sum_congr rfl fun j _ => ?_
        rw [sum_comm]
    _ = _ := by simp only [sum_E_v]

/-- **First weighted relation.** -/
theorem sum_v_u (i l : Fin 3) :
    ∑ a, (w a : ℂ) • (v E i a * u E l a) = if i = l then (w i : ℂ) • 1 else 0 := by
  have hN : (N i : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (hw.N_pos i).ne'
  have hc : ∀ a b c, (w a : ℂ) * (E a b c : ℂ) = (E b c a : ℂ) := fun a b c => by
    rw [← Complex.ofReal_mul, hw.cyc]
  refine smul_right_injective _ hN ?_
  change (N i : ℂ) • _ = (N i : ℂ) • _
  calc _ = ∑ a, (w a : ℂ) • ((N i : ℂ) • v E i a * u E l a) := by
        rw [smul_sum]
        exact sum_congr rfl fun a _ => by rw [smul_mul_assoc, smul_comm]
    _ = ∑ j, ∑ k, (E i j k : ℂ) • ∑ b, ∑ c, ∑ a,
          (E b c a : ℂ) • (u E j b * u E k c * u E l a) := by
        simp only [N_smul_v hw, sum_mul, smul_sum, smul_mul_assoc, smul_smul]
        rw [sum_comm]
        refine sum_congr rfl fun j _ => ?_
        rw [sum_comm]
        refine sum_congr rfl fun k _ => ?_
        rw [sum_comm]
        refine sum_congr rfl fun b _ => ?_
        rw [sum_comm]
        refine sum_congr rfl fun c _ => sum_congr rfl fun a _ => ?_
        rw [← hc a b c]; congr 1; ring
    _ = (∑ j, ∑ k, (E i j k : ℂ) * (E l j k : ℂ)) • (w l : ℂ) • (1 : Alg E) := by
        simp only [(rels E).det, sum_smul]
        refine sum_congr rfl fun j _ => sum_congr rfl fun k _ => ?_
        rw [← hc l j k, smul_smul, smul_smul]; congr 1; ring
    _ = _ := by
        rw [orth' hw]
        split_ifs with h
        · rw [h]
        · simp

theorem w_smul_uu (i b c : Fin 3) :
    (w i : ℂ) • ∑ j, ∑ k, (E i j k : ℂ) • (u E j b * u E k c) =
      ∑ a, ((w a : ℂ) * (E a b c : ℂ)) • v E i a := by
  symm
  calc _ = ∑ a, (w a : ℂ) • (v E i a *
          ∑ l, ∑ j, ∑ k, (E l j k : ℂ) • (u E l a * u E j b * u E k c)) := by
        refine sum_congr rfl fun a _ => ?_
        rw [det_transpose, mul_smul_comm, mul_one, smul_smul]
    _ = ∑ l, ∑ j, ∑ k, (E l j k : ℂ) •
          ((∑ a, (w a : ℂ) • (v E i a * u E l a)) * (u E j b * u E k c)) := by
        simp only [mul_sum, sum_mul, smul_sum, mul_smul_comm, smul_mul_assoc, mul_assoc]
        rw [sum_comm]
        refine sum_congr rfl fun l _ => ?_
        rw [sum_comm]
        refine sum_congr rfl fun j _ => ?_
        rw [sum_comm]
        refine sum_congr rfl fun k _ => sum_congr rfl fun a _ => smul_comm _ _ _
    _ = _ := by
        simp only [sum_v_u hw, smul_sum]
        rw [sum_eq_single i (fun l _ hl => by simp [Ne.symm hl]) (by simp)]
        refine sum_congr rfl fun j _ => sum_congr rfl fun k _ => ?_
        rw [if_pos rfl, smul_mul_assoc, one_mul, smul_comm]

/-- **Second weighted relation.** -/
theorem sum_u_v (i j : Fin 3) : ∑ k, ((d k : ℂ) * (d k : ℂ)) • (u E k i * v E k j) =
    if i = j then ((d j : ℂ) * (d j : ℂ)) • 1 else 0 := by
  have hdw : ∀ a, (d a : ℂ) * (d a : ℂ) * (w a : ℂ) = 1 := fun a => by exact_mod_cast hw.d_w a
  have hN : ((w j : ℂ) * (N j : ℂ)) ≠ 0 := mul_ne_zero
    (Complex.ofReal_ne_zero.2 (hw.w_pos j).ne') (Complex.ofReal_ne_zero.2 (hw.N_pos j).ne')
  have hv : ∀ k, ((d k : ℂ) * (d k : ℂ)) • ((w j : ℂ) * (N j : ℂ)) • v E k j =
      ∑ b, ∑ c, (E j b c : ℂ) • ∑ m, ∑ n, (E k m n : ℂ) • (u E m b * u E n c) := by
    intro k
    have e : ((w j : ℂ) * (N j : ℂ)) • v E k j = (w k : ℂ) •
        ∑ b, ∑ c, (E j b c : ℂ) • ∑ m, ∑ n, (E k m n : ℂ) • (u E m b * u E n c) := by
      symm
      calc _ = ∑ b, ∑ c, (E j b c : ℂ) • ∑ a, ((w a : ℂ) * (E a b c : ℂ)) • v E k a := by
            simp only [← w_smul_uu hw]
            rw [smul_sum]
            refine sum_congr rfl fun b _ => ?_
            rw [smul_sum]
            exact sum_congr rfl fun c _ => smul_comm _ _ _
        _ = ∑ a, ((w a : ℂ) * ∑ b, ∑ c, (E j b c : ℂ) * (E a b c : ℂ)) • v E k a := by
            simp only [smul_sum, mul_sum, sum_smul, smul_smul]
            symm
            rw [sum_comm]
            refine sum_congr rfl fun b _ => ?_
            rw [sum_comm]
            refine sum_congr rfl fun c _ => sum_congr rfl fun a _ => ?_
            congr 1; ring
        _ = _ := by simp [orth' hw]
    rw [e, smul_smul, hdw, one_smul]
  refine smul_right_injective _ hN ?_
  change ((w j : ℂ) * (N j : ℂ)) • _ = ((w j : ℂ) * (N j : ℂ)) • _
  calc _ = ∑ k, u E k i * ((d k : ℂ) * (d k : ℂ)) • ((w j : ℂ) * (N j : ℂ)) • v E k j := by
        rw [smul_sum]
        refine sum_congr rfl fun k _ => ?_
        rw [mul_smul_comm, mul_smul_comm, smul_comm]
    _ = ∑ b, ∑ c, (E j b c : ℂ) • ∑ k, ∑ m, ∑ n,
          (E k m n : ℂ) • (u E k i * u E m b * u E n c) := by
        simp only [hv, mul_sum, smul_sum, mul_smul_comm, mul_assoc]
        rw [sum_comm]
        refine sum_congr rfl fun b _ => ?_
        rw [sum_comm]
    _ = (∑ b, ∑ c, (E j b c : ℂ) * (E i b c : ℂ)) • 1 := by
        simp only [det_transpose, sum_smul, smul_smul]
    _ = _ := by
        rw [orth' hw]
        by_cases h : i = j
        · rw [if_pos h.symm, if_pos h, smul_smul]
          congr 1
          linear_combination (-(N j : ℂ)) * hdw j
        · rw [if_neg (Ne.symm h), if_neg h, zero_smul, smul_zero]

end Alg

end QOU.QuantumGroup.SUqThree
