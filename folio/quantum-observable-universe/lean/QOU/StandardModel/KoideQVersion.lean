import QOU.StandardModel.OpenStrandTraceUniqueness
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# The q-version of Koide's 2/3, and one functional for the three sector weights (F3e, τ lepton)

Front F3e (epic `qou-mfx2`). Owner, 2026-12-01: *"q-version of 2/3 we can prove?"*, *"impact on mass formula …
or is mass sum of two traces?"*, *"this is like eigenvalues for a multidim mass functopr that collapses in
archimedian?"*. Formalise first; nothing here adopts a premise.

**One functional.** On `End(V₁^⊗3)` a weight is `W ↦ tr(X W)` with `X` diagonal on the Schur–Weyl sectors. The
Koide balance of `UntwistedYukawaProjectorBridge` uses its values `w_s = tr(X Π_sym)`, `w_m = tr(X Π_mixed)`:
`‖3P_std u‖² w_s = ‖3P_1 u‖² w_m`.

* `koide_from_weights`: for ANY weights the balance gives `9‖u‖² w_s = 3 S² (w_s + w_m)`, `S = Σ u`, i.e.
  `Q = ‖u‖²/S² = (w_s + w_m)/(3 w_s)`.
* `X = 1` (untwisted, open strands): `w_s = w_m`, so `Q = 2/3` (`koide_untwisted`).
* `X = K₈(q)` (pivotal, closed-link Markov): `Q(q) = (q² + 1)²/(3(q⁴ + 1)) = [2]_q² / (3 [2]_{q²})`
  (`koide_pivotal`). **This is the q-version of 2/3.**
* The split (`koide_pivotal_split`): `Q(q) − 2/3 = −(q² − 1)²/(3(q⁴ + 1))`. At q₀ = 1.10998 this is the
  `−1.07 %` of `KoideFiniteQSectorDriftExclusion`.
* Collapse (`pivotalK_8_at_one`): `K₈(1) = 1`, so the two functionals coincide at q = 1 (the archimedean / classical
  point), and the pivotal Q(1) = 2/3.
* Molien / τ₀ (F12i, #10592): the owner-ruled colour measure gives the Koide sectors the weights `(1, 2Q(1 + Q))`,
  `Q = q²`, so `Q_Koide = (1 + 2Q + 2Q²)/3` (`koide_molien`), which is `5/3` at q = 1 (`koide_molien_at_one`). It
  does NOT collapse onto the other two and does not give 2/3: the Molien route does not discharge the bridge.
* U_q covariance (`uq_covariant_weight_is_pivotal`, on `V₁`): a weight `tr(X ·)` whose `K⁻¹X` commutes with `E` and
  `F` is `c K`, and `c K = c' 1` with `c ≠ 0` forces `q² = 1` (`pivotal_eq_scalar_forces`). So quantum-group
  covariance selects the TWISTED trace; the untwisted one is covariant only at q² = 1.

No `sorry`, no axiom.
-/

namespace QOU.StandardModel.KoideQVersion

open Matrix QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge

/-- **Koide from any sector weights.** The balance `‖3P_std u‖² w_s = ‖3P_1 u‖² w_m` gives
`9‖u‖² w_s = 3 S² (w_s + w_m)` (over any commutative ring). -/
theorem koide_from_weights {R : Type*} [CommRing R] (u : Fin 3 → R) (ws wm : R)
    (h : normSq3 (threeDoubletVec u) * ws = normSq3 (threeSingletVec u) * wm) :
    9 * normSq3 u * ws = 3 * (u 0 + u 1 + u 2) ^ 2 * (ws + wm) := by
  unfold normSq3 threeDoubletVec threeSingletVec at *
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.vecHead,
    Matrix.vecTail, Function.comp_apply, Fin.succ_zero_eq_one] at h ⊢
  linear_combination h

variable {K : Type*} [Field K]

/-- Koide quotient `Q = (w_s + w_m)/(3 w_s)` (field form). -/
theorem koide_Q {u : Fin 3 → K} {ws wm : K} (hws : ws ≠ 0) (hS : u 0 + u 1 + u 2 ≠ 0)
    (h3 : (3 : K) ≠ 0)
    (h : normSq3 (threeDoubletVec u) * ws = normSq3 (threeSingletVec u) * wm) :
    normSq3 u / (u 0 + u 1 + u 2) ^ 2 = (ws + wm) / (3 * ws) := by
  have k := koide_from_weights u ws wm h
  rw [div_eq_div_iff (pow_ne_zero 2 hS) (mul_ne_zero h3 hws)]
  have h9 : (9 : K) = 3 * 3 := by norm_num
  have : (3 : K) * (normSq3 u * (3 * ws)) = 3 * ((ws + wm) * (u 0 + u 1 + u 2) ^ 2) := by
    linear_combination k
  exact mul_left_cancel₀ h3 this

/-- **Untwisted (X = 1): Q = 2/3.** -/
theorem koide_untwisted {u : Fin 3 → K} {w : K} (hw : w ≠ 0) (hS : u 0 + u 1 + u 2 ≠ 0)
    (h3 : (3 : K) ≠ 0)
    (h : normSq3 (threeDoubletVec u) * w = normSq3 (threeSingletVec u) * w) :
    normSq3 u / (u 0 + u 1 + u 2) ^ 2 = 2 / 3 := by
  rw [koide_Q hw hS h3 h]
  field_simp
  ring

/-- **Pivotal (X = K₈(q)): the q-version of 2/3.** With the corpus weights
`w_s = (q⁶ + q⁴ + q² + 1) D`, `w_m = 2q²(q² + 1) D`: `Q = (q² + 1)²/(3(q⁴ + 1))`. -/
theorem koide_pivotal {u : Fin 3 → K} (q D : K) (hD : D ≠ 0) (hq : q ^ 2 + 1 ≠ 0)
    (hq4 : q ^ 4 + 1 ≠ 0) (hS : u 0 + u 1 + u 2 ≠ 0) (h3 : (3 : K) ≠ 0)
    (h : normSq3 (threeDoubletVec u) * ((q ^ 6 + q ^ 4 + q ^ 2 + 1) * D) =
      normSq3 (threeSingletVec u) * (2 * q ^ 2 * (q ^ 2 + 1) * D)) :
    normSq3 u / (u 0 + u 1 + u 2) ^ 2 = (q ^ 2 + 1) ^ 2 / (3 * (q ^ 4 + 1)) := by
  have hws : (q ^ 6 + q ^ 4 + q ^ 2 + 1) * D ≠ 0 := by
    have : q ^ 6 + q ^ 4 + q ^ 2 + 1 = (q ^ 2 + 1) * (q ^ 4 + 1) := by ring
    rw [this]; exact mul_ne_zero (mul_ne_zero hq hq4) hD
  rw [koide_Q hws hS h3 h, div_eq_div_iff (mul_ne_zero h3 hws) (mul_ne_zero h3 hq4)]
  ring

/-- The pivotal Q in balanced q-integers: `(q² + 1)²/(q⁴ + 1) = [2]_q² / [2]_{q²}`. -/
theorem koide_pivotal_qint (q : K) (hq : q ≠ 0) (hq4 : q ^ 4 + 1 ≠ 0) :
    (q ^ 2 + 1) ^ 2 / (q ^ 4 + 1) = (q + q⁻¹) ^ 2 / (q ^ 2 + (q ^ 2)⁻¹) := by
  have h2 : q ^ 2 + (q ^ 2)⁻¹ ≠ 0 := by
    intro h0; apply hq4
    have : q ^ 4 + 1 = q ^ 2 * (q ^ 2 + (q ^ 2)⁻¹) := by field_simp
    rw [this, h0, mul_zero]
  rw [div_eq_div_iff hq4 h2]
  field_simp

/-- **The split from 2/3:** `Q(q) − 2/3 = −(q² − 1)²/(3(q⁴ + 1))`. -/
theorem koide_pivotal_split (q : K) (hq4 : q ^ 4 + 1 ≠ 0) (h3 : (3 : K) ≠ 0) :
    (q ^ 2 + 1) ^ 2 / (3 * (q ^ 4 + 1)) - 2 / 3 = -(q ^ 2 - 1) ^ 2 / (3 * (q ^ 4 + 1)) := by
  field_simp
  ring

/-- **Collapse at q = 1:** the pivotal element is the identity, so the twisted and untwisted functionals
coincide. -/
theorem pivotalK_8_at_one {R : Type*} [CommRing R] : pivotalK_8 (1 : R) = 1 := by
  rw [OpenStrandTraceUniqueness.pivotalK_8_eq_diagonal]
  ext i j
  rcases i with (⟨⟩ | i) | (i | ⟨⟩) <;> rcases j with (⟨⟩ | j) | (j | ⟨⟩) <;>
    simp [Matrix.diagonal, Matrix.one_apply]

/-- **Molien / τ₀ weights (F12i):** `w_s = 1`, `w_m = 2Q(1 + Q)` with `Q = q²` give
`Q_Koide = (1 + 2Q + 2Q²)/3`. -/
theorem koide_molien {u : Fin 3 → K} (Q : K) (hS : u 0 + u 1 + u 2 ≠ 0) (h3 : (3 : K) ≠ 0)
    (h : normSq3 (threeDoubletVec u) * 1 = normSq3 (threeSingletVec u) * (2 * Q * (1 + Q))) :
    normSq3 u / (u 0 + u 1 + u 2) ^ 2 = (1 + 2 * Q + 2 * Q ^ 2) / 3 := by
  rw [koide_Q one_ne_zero hS h3 h]
  field_simp
  ring

/-- At the classical point the Molien weights give `Q = 5/3`, not `2/3`: no collapse onto the trace weights. -/
theorem koide_molien_at_one : ((1 : ℚ) + 2 * 1 + 2 * 1 ^ 2) / 3 = 5 / 3 := by norm_num

/-! ### U_q(sl₂) covariance selects the pivotal (twisted) weight, on V₁ -/

/-- `E`, `F` and `K` on `V₁ = K²`. -/
def Eq2 : Matrix (Fin 2) (Fin 2) K := !![0, 1; 0, 0]
def Fq2 : Matrix (Fin 2) (Fin 2) K := !![0, 0; 1, 0]
def Kq2 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 0, q⁻¹]

/-- A matrix commuting with `E` and `F` on `V₁` is scalar. -/
theorem commutes_EF_scalar (Y : Matrix (Fin 2) (Fin 2) K) (hE : Y * Eq2 = Eq2 * Y)
    (hF : Y * Fq2 = Fq2 * Y) : Y = Y 0 0 • (1 : Matrix (Fin 2) (Fin 2) K) := by
  have e01 := congrFun (congrFun hE 0) 1
  have e00 := congrFun (congrFun hE 0) 0
  have f10 := congrFun (congrFun hF 1) 0
  have f00 := congrFun (congrFun hF 0) 0
  simp [Eq2, Fq2, Matrix.mul_apply, Fin.sum_univ_two] at e01 e00 f10 f00
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;>
    first | exact f00 | exact e00.symm | exact f10

/-- **U_q-covariant weights are pivotal.** If `K⁻¹X` commutes with `E` and `F`, then `X = c K`. -/
theorem uq_covariant_weight_is_pivotal (q : K) (hq : q ≠ 0) (X : Matrix (Fin 2) (Fin 2) K)
    (hE : (Kq2 q⁻¹ * X) * Eq2 = Eq2 * (Kq2 q⁻¹ * X))
    (hF : (Kq2 q⁻¹ * X) * Fq2 = Fq2 * (Kq2 q⁻¹ * X)) :
    ∃ c : K, X = c • Kq2 q := by
  refine ⟨(Kq2 q⁻¹ * X) 0 0, ?_⟩
  have hY := commutes_EF_scalar _ hE hF
  have hinv : Kq2 q * Kq2 q⁻¹ = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Kq2, Matrix.mul_apply, Fin.sum_univ_two, hq]
  calc X = Kq2 q * (Kq2 q⁻¹ * X) := by rw [← Matrix.mul_assoc, hinv, Matrix.one_mul]
    _ = Kq2 q * ((Kq2 q⁻¹ * X) 0 0 • 1) := by rw [← hY]
    _ = (Kq2 q⁻¹ * X) 0 0 • Kq2 q := by rw [Matrix.mul_smul, Matrix.mul_one]

/-- **The untwisted weight is U_q-covariant only at q² = 1:** `c K = c' 1` with `c ≠ 0` forces `q² = 1`. -/
theorem pivotal_eq_scalar_forces (q c c' : K) (hq : q ≠ 0) (hc : c ≠ 0)
    (h : c • Kq2 q = c' • (1 : Matrix (Fin 2) (Fin 2) K)) : q ^ 2 = 1 := by
  have h00 := congrFun (congrFun h 0) 0
  have h11 := congrFun (congrFun h 1) 1
  simp [Kq2] at h00 h11
  have : c * q = c * q⁻¹ := by rw [h00, h11]
  have hq' : q = q⁻¹ := mul_left_cancel₀ hc this
  field_simp at hq'
  linear_combination hq'

end QOU.StandardModel.KoideQVersion
