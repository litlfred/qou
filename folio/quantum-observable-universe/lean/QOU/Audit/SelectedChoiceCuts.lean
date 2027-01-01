import Mathlib

/-!
# Three selected choices, cut down

Companion to `docs/audits/2027-01-01-three-selected-choices-cut.md`. Every statement is over a
commutative ring (a domain where a cancellation is needed); no measured value appears.

1. **Free-neutron sinh normaliser.** On the geometric grid `p = s⁻²` the Jackson cell
   `[p^(k+1), p^k]` has width `s^(-(2k+1)) · (s - s⁻¹)`: its weight relative to the geometric
   midpoint is `s - s⁻¹` in every cell. Sampling at `p^(k + m/2)` gives the weight
   `s^(m-1) · (s - s⁻¹)`; bar-oddness (`s ↦ s⁻¹` flips the sign) holds exactly at `m = 1`
   when `s` has infinite order.
2. **Pathway A1.** With the Sachs dipole radius `Λ_D² r² = 12` and `Λ_D = c · m_p`, the
   Foldy–Darwin denominator `D = 8 m_p² r²` satisfies `D · c² = 96`. The Reeb anchor `c q = 1`
   gives `D = 96 q²` (A1); `4 c² = 3` gives `D = 128` (A2). So choosing A1 over A2 is the
   choice of `c`, and the radius equation is met for every unit `Λ_D`.
-/

namespace QOU.Audit.SelectedChoiceCuts

section JacksonCell

variable {R : Type*} [CommRing R]

/-- Cell width on the grid `p = t²` with `t = s⁻¹` (`s t = 1`):
`t^(2k) - t^(2k+2) = t^(2k+1) · (s - t)`. -/
theorem cell_width {s t : R} (hst : s * t = 1) (k : ℕ) :
    (t ^ 2) ^ k - (t ^ 2) ^ (k + 1) = t ^ (2 * k + 1) * (s - t) := by
  rw [← pow_mul, ← pow_mul, mul_add, mul_one, pow_add, pow_add, pow_one]
  linear_combination (-(t ^ (2 * k))) * hst

/-- Jackson cell weight sampled at `p^(k + m/2)`. -/
def cellWeight (s : Rˣ) (m : ℤ) : R := ((s ^ (m - 1) : Rˣ) : R) * ((s : R) - ((s⁻¹ : Rˣ) : R))

/-- The midpoint weight is `s - s⁻¹`. -/
theorem cellWeight_one (s : Rˣ) : cellWeight s 1 = (s : R) - ((s⁻¹ : Rˣ) : R) := by
  simp [cellWeight]

/-- Bar-oddness singles out the geometric midpoint. -/
theorem cellWeight_barOdd_iff [IsDomain R] (s : Rˣ)
    (hnr : ∀ n : ℤ, s ^ n = 1 → n = 0) (m : ℤ) :
    cellWeight s⁻¹ m = - cellWeight s m ↔ m = 1 := by
  have hd : (s : R) - ((s⁻¹ : Rˣ) : R) ≠ 0 := by
    intro h
    have h2 : s = s⁻¹ := Units.ext (sub_eq_zero.mp h)
    have : s ^ (2 : ℤ) = 1 := by
      rw [zpow_two]; nth_rewrite 2 [h2]; exact mul_inv_cancel s
    exact absurd (hnr 2 this) (by norm_num)
  unfold cellWeight
  constructor
  · intro h
    have e : ((s⁻¹ ^ (m - 1) : Rˣ) : R) * (((s⁻¹ : Rˣ) : R) - ((s⁻¹⁻¹ : Rˣ) : R))
        = -(((s ^ (1 - m) : Rˣ) : R) * ((s : R) - ((s⁻¹ : Rˣ) : R))) := by
      rw [inv_inv, inv_zpow', neg_sub]; ring
    rw [e, neg_inj] at h
    have h' : s ^ (1 - m) = s ^ (m - 1) := Units.ext (mul_right_cancel₀ hd h)
    have h1 : s ^ ((m - 1) - (1 - m)) = 1 := by
      rw [zpow_sub, h', mul_inv_cancel]
    have := hnr _ h1
    omega
  · rintro rfl
    simp

end JacksonCell

section PathwayA

variable {R : Type*} [CommRing R]

/-- Foldy–Darwin denominator from the ratio `Λ_D = c · m_p`: `D · c² = 96`. -/
theorem denom_mul_ratio_sq {c m_p Λ_D r_sq : R}
    (hDip : Λ_D ^ 2 * r_sq = 12) (hΛ : Λ_D = c * m_p) :
    (8 * m_p ^ 2 * r_sq) * c ^ 2 = 96 := by
  subst hΛ; linear_combination 8 * hDip

/-- Pathway A1: the Reeb anchor `c q = 1` gives `D = 96 q²`. -/
theorem denom_A1 {q c m_p Λ_D r_sq : R}
    (hDip : Λ_D ^ 2 * r_sq = 12) (hΛ : Λ_D = c * m_p) (hReeb : c * q = 1) :
    8 * m_p ^ 2 * r_sq = 96 * q ^ 2 := by
  have h := denom_mul_ratio_sq hDip hΛ
  linear_combination (-(8 * m_p ^ 2 * r_sq) * (c * q + 1)) * hReeb + q ^ 2 * h

/-- Pathway A2: `4 c² = 3` gives `3 D = 384`, i.e. `D = 128`. -/
theorem denom_A2 {c m_p Λ_D r_sq : R}
    (hDip : Λ_D ^ 2 * r_sq = 12) (hΛ : Λ_D = c * m_p) (hc : 4 * c ^ 2 = 3) :
    3 * (8 * m_p ^ 2 * r_sq) = 3 * 128 := by
  have h := denom_mul_ratio_sq hDip hΛ
  linear_combination (-(8 * m_p ^ 2 * r_sq)) * hc + 4 * h

/-- Independence: the radius equation holds for every unit `Λ_D` with `r² = 12 Λ_D⁻²`. -/
theorem dipole_satisfiable (Λ_D : Rˣ) :
    (Λ_D : R) ^ 2 * (12 * ((Λ_D⁻¹ : Rˣ) : R) ^ 2) = 12 := by
  have h : (Λ_D : R) * ((Λ_D⁻¹ : Rˣ) : R) = 1 := Units.mul_inv Λ_D
  linear_combination (12 * ((Λ_D : R) * ((Λ_D⁻¹ : Rˣ) : R) + 1)) * h

end PathwayA

/-! ## The grid letter and its weight

The sinh normaliser is the balanced one-letter Koszul factor `t⁻¹ - t` of a letter of weight `t²`.
W0 (dual letter) flips its sign for every weight, so the axioms leave the weight free
(`two_weights_differ`). For a letter of `V`, the crossing `r · c_q` and the snake identities give the
pivotal map `-diag(q⁻¹, q)`, and W2 (`(-c) s = 1`) moves the sign to the cap (`w2_pivotal`). The
remaining named premise: the Jackson grid weight is the pivotal weight of a letter of `V`. -/

section GridLetter


variable {R : Type*} [CommRing R]

/-- Balanced one-letter Koszul factor. -/
def balanced (t : Rˣ) : R := ((t⁻¹ : Rˣ) : R) - (t : R)

/-- W0 oddness holds for every letter weight. -/
theorem balanced_dual (t : Rˣ) : balanced t⁻¹ = - balanced t := by
  simp [balanced]

/-- Two models: weight `s⁻²` (= 1/q) and weight `s⁻⁴` (= 1/q²) give different normalisers
whenever `s` has infinite order, in a domain. Both satisfy W0 oddness. -/
theorem two_weights_differ [IsDomain R] (s : Rˣ) (hnr : ∀ n : ℤ, s ^ n = 1 → n = 0) :
    balanced s⁻¹ ≠ balanced (s⁻¹ ^ 2) := by
  intro h
  simp only [balanced, inv_inv, inv_pow] at h
  -- s - s⁻¹ = s² - s⁻²  ⇒ (s - s⁻¹)(s + s⁻¹ - 1) = 0
  have hd : (s : R) - ((s⁻¹ : Rˣ) : R) ≠ 0 := by
    intro h0
    have h2 : s = s⁻¹ := Units.ext (sub_eq_zero.mp h0)
    have : s ^ (2 : ℤ) = 1 := by rw [zpow_two]; nth_rewrite 2 [h2]; exact mul_inv_cancel s
    exact absurd (hnr 2 this) (by norm_num)
  have hu : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s
  have key : ((s : R) - ((s⁻¹ : Rˣ) : R)) * ((s : R) + ((s⁻¹ : Rˣ) : R) - 1) = 0 := by
    push_cast at h
    linear_combination (-1 : R) * h
  rcases mul_eq_zero.mp key with h1 | h1
  · exact hd h1
  · -- s + s⁻¹ = 1 ⇒ s² - s + 1 = 0 ⇒ s³ = -1 ⇒ s⁶ = 1
    have h3 : s ^ (6 : ℤ) = 1 := by
      apply Units.ext
      have e : (s : R) ^ 2 - s + 1 = 0 := by linear_combination (s : R) * h1 - hu
      push_cast
      have : (s : R) ^ 6 = 1 := by linear_combination ((s : R) ^ 4 + (s : R) ^ 3 - (s : R) - 1) * e
      simpa [zpow_natCast] using this
    exact absurd (hnr 6 h3) (by norm_num)


end GridLetter

section LetterWeight


variable {R : Type*} [CommRing R]

/-- The cap compatible with the Hecke crossing `c_q` (see `prop` vacuum-ring-sqrt-q), as a
form `F i j = ε(e_i ⊗ e_j)`, and the inverse transpose from the cup (snake identity). -/
def capForm (q : R) : Matrix (Fin 2) (Fin 2) R := !![0, -q; 1, 0]
def cupInvT (qinv : R) : Matrix (Fin 2) (Fin 2) R := !![0, -qinv; 1, 0]

/-- Snake identity: `cupInvT` is the inverse transpose of `capForm` when `q qinv = 1`. -/
theorem snake (q qinv : R) (h : q * qinv = 1) :
    (capForm q).transpose * cupInvT qinv = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [capForm, cupInvT, Matrix.mul_apply, Fin.sum_univ_two] <;> linear_combination h

/-- Pivotal comparison of the two dualities: `κ = F^{-T} F = -diag(q⁻¹, q)`. The letters
`e₀, e₁` are its eigenvectors, with eigenvalues `-q⁻¹` and `-q`. -/
theorem pivotal (q qinv : R) :
    cupInvT qinv * capForm q = !![-qinv, 0; 0, -q] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [capForm, cupInvT, Matrix.mul_apply, Fin.sum_univ_two]

/-- Its trace is the loop value `-(q + q⁻¹)`. -/
theorem pivotal_trace (q qinv : R) :
    Matrix.trace (cupInvT qinv * capForm q) = -(q + qinv) := by
  rw [pivotal]; simp [Matrix.trace, Fin.sum_univ_two]

/-- Two dual letters whose weights add to `q + q⁻¹` weigh `q` and `q⁻¹`. So the weight `1/q²`
of the second model is not a pivotal weight. -/
theorem dual_weights [IsDomain R] {q qinv w winv : R} (hq : q * qinv = 1) (hw : w * winv = 1)
    (hsum : w + winv = q + qinv) : w = q ∨ w = qinv := by
  have : (w - q) * (w - qinv) = 0 := by
    linear_combination w * hsum + hq - hw
  rcases mul_eq_zero.mp this with h | h
  · exact Or.inl (sub_eq_zero.mp h)
  · exact Or.inr (sub_eq_zero.mp h)

/-- W2 in degree two: the cap scalar `c` and the time `s` of `V` satisfy `(-c) s = 1`, so
`c s = -1`. The ribbon (time-weighted) dimension `c s · loop` is then `q + q⁻¹`, and the
time-weighted pivotal map `(c s) κ` is `diag(q⁻¹, q)`: the sign sits on the cap, by W2. -/
theorem w2_dimension {c s q qinv : R} (hW2 : (-c) * s = 1) :
    (c * s) * (-(q + qinv)) = q + qinv := by
  linear_combination (q + qinv) * hW2

theorem w2_pivotal {c s q qinv : R} (hW2 : (-c) * s = 1) :
    (c * s) • (cupInvT qinv * capForm q) = !![qinv, 0; 0, q] := by
  have hcs : c * s = -1 := by linear_combination -hW2
  rw [pivotal, hcs]
  ext i j; fin_cases i <;> fin_cases j <;> simp


end LetterWeight

end QOU.Audit.SelectedChoiceCuts
