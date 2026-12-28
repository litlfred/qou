import HeckeTemperleyLieb.QIntPolyBasic
import QOU.MassTheory.CyclotomicCumulant
import QOU.MassTheory.QHookDvd

/-!
# Cumulants to order four, and the cumulants of the `q`-hook quotient

Continues `CyclotomicCumulant` for `conj:cyclotomic-boundary-at-keystone`. With `θ = X d/dX`,
`m_j = (θ^j P)(1)` and `a_j = m_j / m₀`, the cumulants of `P` at `X = 1` are

* `κ₁ = a₁`, `κ₂ = a₂ − a₁²`,
* `κ₃ = a₃ − 3a₁a₂ + 2a₁³`,
* `κ₄ = a₄ − 4a₁a₃ − 3a₂² + 12a₁²a₂ − 6a₁⁴`,

i.e. the Taylor coefficients of `log P(e^t)`, defined here without `exp`.

* `jet_mul`, `jet_prod`: the jet `J P = (κ₁, κ₂, κ₃, κ₄)` is additive on products.
* `jet_qint`: `J [k] = ((k−1)/2, (k²−1)/12, 0, −(k²−1)(k²+1)/120)`.
* `jet_qHookQuot`: for a Young diagram `s` with `n` cells and hooks `h_c`,
  `J(dim_q s) = ∑_{k=1}^n J [k] − ∑_{c ∈ s} J [h_c]`, where `dim_q s = [n]!/∏ [h_c]` is
  `qHookQuot s`. So every cumulant to order four is a hook power sum.

Pure algebra over `ℚ[X]`; no measured values, no `exp`.
-/

namespace QOU.Mass.CyclotomicJets

open QOU.Mass.QHookDimensionBalanced (qIntPoly)
open Polynomial Finset QOU.Mass.CyclotomicCumulant QOU.Mass.StaircaseMinimisers

noncomputable def m3 (P : ℚ[X]) : ℚ := (θ (θ (θ P))).eval 1
noncomputable def m4 (P : ℚ[X]) : ℚ := (θ (θ (θ (θ P)))).eval 1

noncomputable def κ1 (P : ℚ[X]) : ℚ := m1 P / m0 P
noncomputable def κ3 (P : ℚ[X]) : ℚ :=
  m3 P / m0 P - 3 * (m1 P / m0 P) * (m2 P / m0 P) + 2 * (m1 P / m0 P) ^ 3
noncomputable def κ4 (P : ℚ[X]) : ℚ :=
  m4 P / m0 P - 4 * (m1 P / m0 P) * (m3 P / m0 P) - 3 * (m2 P / m0 P) ^ 2
    + 12 * (m1 P / m0 P) ^ 2 * (m2 P / m0 P) - 6 * (m1 P / m0 P) ^ 4

/-- The cumulant jet `(κ₁, κ₂, κ₃, κ₄)`. -/
noncomputable def J (P : ℚ[X]) : ℚ × ℚ × ℚ × ℚ := (κ1 P, κ2 P, κ3 P, κ4 P)

lemma m3_mul (P Q : ℚ[X]) :
    m3 (P * Q) = m3 P * m0 Q + 3 * (m2 P * m1 Q) + 3 * (m1 P * m2 Q) + m0 P * m3 Q := by
  simp only [m3, m2, m1, m0, θ_mul, θ_add, eval_add, eval_mul]; ring

lemma m4_mul (P Q : ℚ[X]) :
    m4 (P * Q) = m4 P * m0 Q + 4 * (m3 P * m1 Q) + 6 * (m2 P * m2 Q) + 4 * (m1 P * m3 Q)
      + m0 P * m4 Q := by
  simp only [m4, m3, m2, m1, m0, θ_mul, θ_add, eval_add, eval_mul]; ring

theorem jet_mul {P Q : ℚ[X]} (hP : m0 P ≠ 0) (hQ : m0 Q ≠ 0) : J (P * Q) = J P + J Q := by
  have h2 := κ2_mul hP hQ
  have hPQ : m0 (P * Q) = m0 P * m0 Q := m0_mul P Q
  have a1 : m1 (P * Q) / m0 (P * Q) = m1 P / m0 P + m1 Q / m0 Q := by
    rw [hPQ, m1_mul]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-(m0 Q)*(m1 P)*(m0 P)⁻¹*(m0 Q)⁻¹ + (m1 P)*(m0 P)⁻¹
        + (m1 Q)*(m0 Q)⁻¹) * (mul_inv_cancel₀ hP)
        + ((m0 P)*(m1 P)*(m0 P)⁻¹^2) * (mul_inv_cancel₀ hQ)
  have a2 : m2 (P * Q) / m0 (P * Q)
      = m2 P / m0 P + 2 * (m1 P / m0 P) * (m1 Q / m0 Q) + m2 Q / m0 Q := by
    rw [hPQ, m2_mul]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((m2 Q)*(m0 Q)⁻¹ - (m0 Q)*(m2 P)*(m0 P)⁻¹*(m0 Q)⁻¹
        + (m2 P)*(m0 P)⁻¹) * (mul_inv_cancel₀ hP)
        + ((m0 P)*(m2 P)*(m0 P)⁻¹^2) * (mul_inv_cancel₀ hQ)
  have a3 : m3 (P * Q) / m0 (P * Q) = m3 P / m0 P + 3 * (m2 P / m0 P) * (m1 Q / m0 Q)
      + 3 * (m1 P / m0 P) * (m2 Q / m0 Q) + m3 Q / m0 Q := by
    rw [hPQ, m3_mul]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((m3 Q)*(m0 Q)⁻¹ - (m0 Q)*(m3 P)*(m0 P)⁻¹*(m0 Q)⁻¹
        + (m3 P)*(m0 P)⁻¹) * (mul_inv_cancel₀ hP)
        + ((m0 P)*(m3 P)*(m0 P)⁻¹^2) * (mul_inv_cancel₀ hQ)
  have a4 : m4 (P * Q) / m0 (P * Q) = m4 P / m0 P + 4 * (m3 P / m0 P) * (m1 Q / m0 Q)
      + 6 * (m2 P / m0 P) * (m2 Q / m0 Q) + 4 * (m1 P / m0 P) * (m3 Q / m0 Q) + m4 Q / m0 Q := by
    rw [hPQ, m4_mul]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((m4 Q)*(m0 Q)⁻¹ - (m0 Q)*(m4 P)*(m0 P)⁻¹*(m0 Q)⁻¹
        + (m4 P)*(m0 P)⁻¹) * (mul_inv_cancel₀ hP)
        + ((m0 P)*(m4 P)*(m0 P)⁻¹^2) * (mul_inv_cancel₀ hQ)
  simp only [J, Prod.mk_add_mk, Prod.mk.injEq]
  refine ⟨?_, h2, ?_, ?_⟩
  · unfold κ1; rw [a1]
  · unfold κ3; rw [a1, a2, a3]; ring
  · unfold κ4; rw [a1, a2, a3, a4]; ring

lemma J_one : J 1 = 0 := by
  simp [J, κ1, κ2, κ3, κ4, m1, m2, m3, m4, θ_one, θ_zero]

theorem jet_prod {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → ℚ[X])
    (h : ∀ i ∈ s, m0 (f i) ≠ 0) :
    m0 (∏ i ∈ s, f i) ≠ 0 ∧ J (∏ i ∈ s, f i) = ∑ i ∈ s, J (f i) := by
  induction s using Finset.induction_on with
  | empty => simp [m0, J_one]
  | insert a s ha ih =>
    have ih' := ih (fun i hi => h i (mem_insert_of_mem hi))
    have hA := h a (mem_insert_self a s)
    rw [prod_insert ha, sum_insert ha, m0_mul, jet_mul hA ih'.1, ih'.2]
    exact ⟨mul_ne_zero hA ih'.1, rfl⟩

lemma sum_range_cast_cube (k : ℕ) : ∑ i ∈ range k, (i : ℚ) ^ 3 = (k : ℚ) ^ 2 * (k - 1) ^ 2 / 4 := by
  induction k with
  | zero => simp
  | succ k ih => rw [sum_range_succ, ih]; push_cast; ring

lemma sum_range_cast_four (k : ℕ) : ∑ i ∈ range k, (i : ℚ) ^ 4
    = k * (k - 1) * (2 * k - 1) * (3 * k ^ 2 - 3 * k - 1) / 30 := by
  induction k with
  | zero => simp
  | succ k ih => rw [sum_range_succ, ih]; push_cast; ring

/-- The cumulant jet of `[k]`, `k ≥ 1`. -/
theorem jet_qint (k : ℕ) (hk : 0 < k) :
    m0 (qIntPoly (X : ℚ[X]) k) = k ∧
      J (qIntPoly (X : ℚ[X]) k) = (((k : ℚ) - 1) / 2, ((k : ℚ) ^ 2 - 1) / 12, 0,
        -(((k : ℚ) ^ 2 - 1) * ((k : ℚ) ^ 2 + 1)) / 120) := by
  have hθ : ∀ i : ℕ, θ ((X : ℚ[X]) ^ i) = C (i : ℚ) * X ^ i := θ_X_pow
  have e0 : m0 (qIntPoly (X : ℚ[X]) k) = k := by simp [m0, qIntPoly]
  have e1 : m1 (qIntPoly (X : ℚ[X]) k) = ∑ i ∈ range k, (i : ℚ) := by
    simp only [m1, qIntPoly, θ_sum, hθ, eval_finset_sum, eval_mul, eval_C, eval_pow, eval_X, one_pow,
      mul_one]
  have e2 : m2 (qIntPoly (X : ℚ[X]) k) = ∑ i ∈ range k, (i : ℚ) ^ 2 := by
    simp only [m2, qIntPoly, θ_sum, θ_C_mul, hθ, eval_finset_sum, eval_mul, eval_C, eval_pow, eval_X,
      one_pow, mul_one]
    exact sum_congr rfl (fun i _ => by ring)
  have e3 : m3 (qIntPoly (X : ℚ[X]) k) = ∑ i ∈ range k, (i : ℚ) ^ 3 := by
    simp only [m3, qIntPoly, θ_sum, θ_C_mul, hθ, eval_finset_sum, eval_mul, eval_C, eval_pow, eval_X,
      one_pow, mul_one]
    exact sum_congr rfl (fun i _ => by ring)
  have e4 : m4 (qIntPoly (X : ℚ[X]) k) = ∑ i ∈ range k, (i : ℚ) ^ 4 := by
    simp only [m4, qIntPoly, θ_sum, θ_C_mul, hθ, eval_finset_sum, eval_mul, eval_C, eval_pow, eval_X,
      one_pow, mul_one]
    exact sum_congr rfl (fun i _ => by ring)
  have hk' : (k : ℚ) ≠ 0 := by exact_mod_cast hk.ne'
  refine ⟨e0, ?_⟩
  simp only [J, Prod.mk.injEq, κ1, κ2, κ3, κ4, e0, e1, e2, e3, e4, sum_range_cast,
    sum_range_cast_sq, sum_range_cast_cube, sum_range_cast_four]
  have ek : (k : ℚ) * (k : ℚ)⁻¹ = 1 := mul_inv_cancel₀ hk'
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [div_eq_mul_inv]
  · linear_combination (((k : ℚ) - 1) / 2) * ek
  · linear_combination (-((k : ℚ) - 1) * (3 * (k : ℚ) ^ 2 * (k : ℚ)⁻¹ - 3 * (k : ℚ) * (k : ℚ)⁻¹ - (k : ℚ) - 1) / 12) * ek
  · linear_combination ((k : ℚ) ^ 2 * (k : ℚ)⁻¹ * ((k : ℚ) - 1) ^ 2 * ((k : ℚ) * (k : ℚ)⁻¹ - (k : ℚ)⁻¹ - 1) / 4) * ek
  · linear_combination (-((k : ℚ) - 1) * (45 * (k : ℚ) ^ 6 * (k : ℚ)⁻¹ ^ 3 - 135 * (k : ℚ) ^ 5 * (k : ℚ)⁻¹ ^ 3 - 75 * (k : ℚ) ^ 5 * (k : ℚ)⁻¹ ^ 2 + 135 * (k : ℚ) ^ 4 * (k : ℚ)⁻¹ ^ 3 + 165 * (k : ℚ) ^ 4 * (k : ℚ)⁻¹ ^ 2 + 25 * (k : ℚ) ^ 4 * (k : ℚ)⁻¹ - 45 * (k : ℚ) ^ 3 * (k : ℚ)⁻¹ ^ 3 - 105 * (k : ℚ) ^ 3 * (k : ℚ)⁻¹ ^ 2 - 35 * (k : ℚ) ^ 3 * (k : ℚ)⁻¹ + (k : ℚ) ^ 3 + 15 * (k : ℚ) ^ 2 * (k : ℚ)⁻¹ ^ 2 + 5 * (k : ℚ) ^ 2 * (k : ℚ)⁻¹ + (k : ℚ) ^ 2 + 5 * (k : ℚ) * (k : ℚ)⁻¹ + (k : ℚ) + 1) / 120) * ek

lemma map_qint (k : ℕ) : (qint k).map (Int.castRingHom ℚ) = qIntPoly (X : ℚ[X]) k := by
  simp [qint, qIntPoly, Polynomial.map_sum]

/-- **Cumulants of the `q`-hook quotient.** For a Young diagram `s` with `n` cells,
`J(dim_q s) = ∑_{k=1}^{n} J[k] − ∑_{c ∈ s} J[h(c)]`, and `dim_q s (1) ≠ 0`. -/
theorem jet_qHookQuot {s : Finset (ℕ × ℕ)} (hs : IsLowerSet (s : Set (ℕ × ℕ))) :
    m0 ((qHookQuot s).map (Int.castRingHom ℚ)) ≠ 0 ∧
      J ((qHookQuot s).map (Int.castRingHom ℚ))
        = ∑ k ∈ range s.card, J (qIntPoly (X : ℚ[X]) (k + 1)) - ∑ c ∈ s, J (qIntPoly (X : ℚ[X]) (hook s c)) := by
  have hq := congrArg (Polynomial.map (Int.castRingHom ℚ)) (qfact_eq_qHookQuot_mul hs)
  simp only [qfact, hookProd, Polynomial.map_mul, Polynomial.map_prod, map_qint] at hq
  have hF := jet_prod (range s.card) (fun k => qIntPoly (X : ℚ[X]) (k + 1))
    (fun k _ => by rw [(jet_qint (k + 1) (Nat.succ_pos k)).1]; exact_mod_cast Nat.succ_ne_zero k)
  have hH := jet_prod s (fun c => qIntPoly (X : ℚ[X]) (hook s c))
    (fun c _ => by
      rw [(jet_qint (hook s c) (by unfold hook; omega)).1]
      exact_mod_cast (show hook s c ≠ 0 by unfold hook; omega))
  set Qt := (qHookQuot s).map (Int.castRingHom ℚ)
  have hQ : m0 Qt ≠ 0 := by
    intro e; apply hF.1; rw [hq, m0_mul, e, zero_mul]
  refine ⟨hQ, ?_⟩
  have := hF.2
  rw [hq, jet_mul hQ hH.1, hH.2] at this
  rw [← this]; abel

/-- The fourth cumulant of `dim_q s` in hook power sums:
`κ₄ = −(1/120) (∑_{k ≤ n} (k⁴ − 1) − ∑_c (h_c⁴ − 1))`; `κ₃ = 0`. -/
theorem κ34_qHookQuot {s : Finset (ℕ × ℕ)} (hs : IsLowerSet (s : Set (ℕ × ℕ))) :
    κ3 ((qHookQuot s).map (Int.castRingHom ℚ)) = 0 ∧
    κ2 ((qHookQuot s).map (Int.castRingHom ℚ))
      = (∑ k ∈ range s.card, (((k : ℚ) + 1) ^ 2 - 1) - ∑ c ∈ s, (((hook s c : ℕ) : ℚ) ^ 2 - 1)) / 12 ∧
    κ4 ((qHookQuot s).map (Int.castRingHom ℚ))
      = -(∑ k ∈ range s.card, (((k : ℚ) + 1) ^ 4 - 1)
          - ∑ c ∈ s, (((hook s c : ℕ) : ℚ) ^ 4 - 1)) / 120 := by
  obtain ⟨-, h⟩ := jet_qHookQuot hs
  have hF : ∀ k ∈ range s.card, J (qIntPoly (X : ℚ[X]) (k + 1)) = _ :=
    fun k _ => (jet_qint (k + 1) (Nat.succ_pos k)).2
  have hH : ∀ c ∈ s, J (qIntPoly (X : ℚ[X]) (hook s c)) = _ :=
    fun c _ => (jet_qint (hook s c) (by unfold hook; omega)).2
  rw [sum_congr rfl hF, sum_congr rfl hH] at h
  have h2 := congrArg (fun x => x.2.1) h
  have h3 := congrArg (fun x => x.2.2.1) h
  have h4 := congrArg (fun x => x.2.2.2) h
  simp only [J, Prod.snd_sub, Prod.fst_sub, Prod.snd_sum, Prod.fst_sum] at h2 h3 h4
  refine ⟨by rw [h3]; simp, ?_, ?_⟩
  · rw [h2, sub_div, sum_div, sum_div]; push_cast
    congr 1
  · have e : ∀ x : ℚ, -((x ^ 2 - 1) * (x ^ 2 + 1)) / 120 = -(x ^ 4 - 1) / 120 :=
      fun x => by ring
    rw [h4]; simp only [e]; simp only [neg_div, sum_neg_distrib, ← sum_div]; push_cast; ring

/-- Moments of `G = (X − 1)²` at `X = 1`: `(0, 0, 2, 6, 14)`. -/
lemma moments_sq_sub_one :
    m0 ((X - 1) ^ 2) = 0 ∧ m1 ((X - 1) ^ 2) = 0 ∧ m2 ((X - 1) ^ 2) = 2 ∧
      m3 ((X - 1) ^ 2) = 6 ∧ m4 ((X - 1) ^ 2) = 14 := by
  have e : ((X : ℚ[X]) - 1) ^ 2 = X ^ 2 - (X ^ 1 + X ^ 1) + X ^ 0 := by ring
  have hs : ∀ P Q : ℚ[X], θ (P - Q) = θ P - θ Q := fun P Q => by
    unfold θ; rw [derivative_sub]; ring
  have h2 := θ_X_pow 2; have h1 := θ_X_pow 1; have h0 := θ_X_pow 0
  rw [e]
  simp only [m0, m1, m2, m3, m4, θ_add, hs, θ_C_mul, h2, h1, h0, eval_add, eval_sub, eval_mul,
    eval_C, eval_pow, eval_X, one_pow, mul_one]
  norm_num

/-- **The cleared tail.** If `E = (X − 1)² P` with `E(1) = E'(1) = 0` automatic, and the third
central moment of `E` about `c` vanishes, then
`12 κ₂(P) = 2 μ₄(E)/μ₂(E) − 2`, where `μ₂ = m₂`, `μ₄ = m₄ − 4c m₃ + 6c² m₂` are the central
moments of `E` about `c`. With `q = e^t`, `E = q^m D(n)` and `D = d₂t² + d₄t⁴ + ⋯` (balanced, so
`c = m` and `μ₂ = 2d₂`, `μ₄ = 24 d₄`), this is `12 κ₂(P) = 24 d₄/d₂ − 2`. -/
theorem κ2_cleared_tail {E P : ℚ[X]} (hE : E = (X - 1) ^ 2 * P) (c : ℚ)
    (h3 : m3 E = 3 * c * m2 E) (h2 : m2 E ≠ 0) :
    12 * κ2 P = 2 * (m4 E - 4 * c * m3 E + 6 * c ^ 2 * m2 E) / m2 E - 2 := by
  obtain ⟨g0, g1, g2, g3, g4⟩ := moments_sq_sub_one
  have e2 : m2 E = 2 * m0 P := by rw [hE, m2_mul, g0, g1, g2]; ring
  have e3 : m3 E = 6 * m0 P + 6 * m1 P := by rw [hE, m3_mul, g0, g1, g2, g3]; ring
  have e4 : m4 E = 14 * m0 P + 24 * m1 P + 12 * m2 P := by
    rw [hE, m4_mul, g0, g1, g2, g3, g4]; ring
  have hP : m0 P ≠ 0 := by intro h; apply h2; rw [e2, h]; ring
  have hc : m1 P = (c - 1) * m0 P := by rw [e3, e2] at h3; linarith
  unfold κ2
  rw [e4, e3, e2, hc]
  have ev : m0 P * (m0 P)⁻¹ = 1 := mul_inv_cancel₀ hP
  simp only [div_eq_mul_inv, mul_inv]
  linear_combination (-2 * (6 * m0 P * (m0 P)⁻¹ * c ^ 2 - 12 * m0 P * (m0 P)⁻¹ * c + 6 * m0 P * (m0 P)⁻¹ + 1)) * ev

end QOU.Mass.CyclotomicJets
