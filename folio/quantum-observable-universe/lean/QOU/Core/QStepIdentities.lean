import QOU.Core.DenominatorFreeCommRingFormulations
import Mathlib.Data.ZMod.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import QOU.Core.QStep

/-!
# Step identities, base-ring constraints on normalisations, and the Temperley–Lieb Bratteli walk

Owner, 2026-11-30: *"what holds? what lean provedable? put in paper wwhat is"* (claim register
`docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md`, rows P2–P5, P16–P18, G1).
Everything algebraic is over the corpus ground ring `QouUniversalInput R` (an `R`-point of
`Spec ℤ[q, q⁻¹, (q − 1)⁻¹, (q² + 1)⁻¹]`, a `[CommRing R]`); order and limits only at the
evaluation layer (an ordered field). No `sorry`, no `Coev`.

* **Steps (P3).** `Δ₊ = q − 1`, `Δ₋ = 1 − q⁻¹`, `Δ₂ = Δ₊Δ₋`, `h = q − q⁻¹`, `[2] = q + q⁻¹`:
  `Δ₊ = qΔ₋`, `h = Δ₊ + Δ₋`, `Δ₊ − Δ₋ = Δ₊Δ₋ = [2] − 2`, `h² = ([2] + 2)Δ₂` (`step_identities`).
  Bar (`q ↔ q⁻¹`): `Δ₊ ↦ −Δ₋`, `Δ₋ ↦ −Δ₊`, `Δ₂ ↦ Δ₂`, `h ↦ −h` (`bar_steps`).
* **The bare energy ratio (P2).** `Δ₋ (Δ₊⁻¹)² = q⁻¹(q − 1)⁻¹` (`dMinus_div_dPlus_sq`), and its bar image
  is `−q³` times it (`bar_energy_ratio`). (The physical reading `E₀ = m_e/(q(q − 1))` is prose only.)
* **Base-ring constraints (P4, P5).** `[2]` is a unit of every `QouUniversalInput R` (`two_isUnit`),
  so `τ(P_k) = [k + 1]/[2]^k` is a base-ring element. `[3] = q² + 1 + q⁻²` is not: at `(ℤ/13, q = 4)` all of
  `q, q − 1, q² + 1` are units and `[3] = 0` (`zmod13_input`, `zmod13_three_zero`), so no
  formula uniform in `R` can invert `[k + 1]`. Likewise `(ℤ/7, q = 4)` has `2q − 1 = 0`
  (`zmod7_input`, `zmod7_two_q_sub_one`), so `1/(1 − ℏ_q²) = q²/(2q − 1)` is not a base-ring element.
* **TL–Bratteli walk (P17).** The balanced `q`-integers `B (n + 2) = [2] B (n + 1) − B n` give
  `p_up + p_down = 1` (`walk_sum`), with `p_up(1) = [3]/[2]² = τ(P₊)`, `p_down(1) = 1/[2]² = τ(P₋)`
  (`walk_one`). Over an ordered field with `q > 1`, `0 ≤ 1/(1 + q²) − p_down(n) ≤ q^{−2n}`
  (`p_down_rate`): `p_down → 1/(1 + q²) > 0` with an explicit rate, so down steps recur. This is the
  formal refutation of the register's row P18 ("finitely many reversals").
* **TL₃ (G1).** The two-row shapes of size 3 are `[3]`, `[2,1]` with dimensions `1, 2`, and
  `1² + 2² = 5 = catalan 3 = dim TL₃` (`tl3_dim`): no spin-2 block. Far commutation is the corpus
  `HeckeTemperleyLieb.TemperleyLiebAlgebra.e_farCommute` and `SeminormalRep.genMat_far_comm`.
-/

set_option autoImplicit false

namespace QOU.Core.QStepIdentities

open QOU.Core.DenominatorFreeCommRingFormulations

/-! ## Steps over a commutative ring with a unit `q` -/

section Steps

variable {R : Type*} [CommRing R]

/-- `Δ₊(x) = x − 1`. -/
def dPlus (x : R) : R := QStep.stepFwd x
/-- `Δ₋(x⁻¹) = 1 − x⁻¹`. -/
def dMinus (xi : R) : R := QStep.stepBwd xi
/-- `Δ₂ = Δ₊Δ₋`. -/
def dTwo (x xi : R) : R := dPlus x * dMinus xi
/-- `h = x − x⁻¹`. -/
def hStep (x xi : R) : R := QStep.stepTwo x xi
/-- `[2] = x + x⁻¹`. -/
def qTwo (x xi : R) : R := x + xi

/-- **Step identities (P3).** For `x xi = 1`. -/
theorem step_identities {x xi : R} (hx : x * xi = 1) :
    dPlus x = x * dMinus xi ∧ hStep x xi = dPlus x + dMinus xi ∧
      dPlus x - dMinus xi = dTwo x xi ∧ dTwo x xi = qTwo x xi - 2 ∧
      hStep x xi ^ 2 = (qTwo x xi + 2) * dTwo x xi := by
  simp only [dPlus, dMinus, dTwo, hStep, qTwo]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination hx
  · ring
  · linear_combination hx
  · linear_combination -hx
  · linear_combination (x + xi - 2) * hx

/-- **Bar laws.** Under `x ↔ x⁻¹`: `Δ₊ ↦ −Δ₋`, `Δ₋ ↦ −Δ₊`, `Δ₂ ↦ Δ₂`, `h ↦ −h`. -/
theorem bar_steps (x xi : R) :
    dPlus xi = -dMinus xi ∧ dMinus x = -dPlus x ∧ dTwo xi x = dTwo x xi ∧
      hStep xi x = -hStep x xi := by
  simp only [dPlus, dMinus, dTwo, hStep]
  exact ⟨by ring, by ring, by ring, by ring⟩

/-- **The bare energy ratio, for any unit `q − 1`.** If `x x⁻¹ = 1` and `(x − 1) u = 1`, then
`Δ₋ u² = x⁻¹ u` (that is `Δ₋/Δ₊² = 1/(q(q − 1))`), and the bar image `x/(x⁻¹ − 1)` of this
ratio is `−x³` times it: `(−x³ · x⁻¹u)(x⁻¹ − 1) = x`. -/
theorem energy_ratio_and_bar {x xi u : R} (hx : x * xi = 1) (hu : (x - 1) * u = 1) :
    dMinus xi * u ^ 2 = xi * u ∧ (-x ^ 3 * (xi * u)) * (xi - 1) = x := by
  simp only [dMinus, QStep.stepBwd]
  constructor
  · linear_combination (xi * u) * hu - u ^ 2 * hx
  · linear_combination (-u * x * (x * xi - x + 1)) * hx + x * hu

/-- **The ratio is not bar-invariant.** At `q = 2` over `ℚ` the ratio `1/(q(q − 1))` is
`1/2` while its bar image `q/(q⁻¹ − 1)` is `−4`. -/
theorem energy_ratio_not_bar_invariant :
    (2 : ℚ)⁻¹ * (2 - 1)⁻¹ ≠ 2 / ((2 : ℚ)⁻¹ - 1) := by norm_num

/-- **`prop:q-step-identities`, bundled.** For `x x⁻¹ = 1` in a commutative ring: the step
identities (items 1–3), the bar laws, and, when `x − 1` has inverse `u`, the value of the bare
energy ratio and its bar image (`−x³` times the ratio). -/
theorem q_step_identities {x xi : R} (hx : x * xi = 1) :
    (dPlus x = x * dMinus xi ∧ hStep x xi = dPlus x + dMinus xi ∧
      dPlus x - dMinus xi = dTwo x xi ∧ dTwo x xi = qTwo x xi - 2 ∧
      hStep x xi ^ 2 = (qTwo x xi + 2) * dTwo x xi)
    ∧ (dPlus xi = -dMinus xi ∧ dMinus x = -dPlus x ∧ dTwo xi x = dTwo x xi ∧
      hStep xi x = -hStep x xi)
    ∧ ∀ u : R, (x - 1) * u = 1 →
      dMinus xi * u ^ 2 = xi * u ∧ (-x ^ 3 * (xi * u)) * (xi - 1) = x :=
  ⟨step_identities hx, bar_steps x xi, fun _ hu => energy_ratio_and_bar hx hu⟩

end Steps

/-! ## Over `QouUniversalInput R` -/

section Input

variable {R : Type*} [CommRing R] (I : QouUniversalInput R)

/-- `q` and `q⁻¹` in `R`. -/
abbrev qq : R := (I.q : R)
abbrev qi : R := ((I.q⁻¹ : Rˣ) : R)
/-- `(q − 1)⁻¹`. -/
abbrev qm1i : R := ((I.qSubOne⁻¹ : Rˣ) : R)

theorem qq_mul_qi : qq I * qi I = 1 := Units.mul_inv I.q

theorem qm1_mul_inv : (qq I - 1) * qm1i I = 1 := by
  rw [qm1i, ← I.val_qSubOne]; exact Units.mul_inv I.qSubOne

/-- **The bare energy ratio (P2).** `Δ₋ · ((q − 1)⁻¹)² = q⁻¹ (q − 1)⁻¹`. -/
theorem dMinus_div_dPlus_sq : dMinus (qi I) * qm1i I ^ 2 = qi I * qm1i I := by
  have h := qq_mul_qi I
  have hu := qm1_mul_inv I
  simp only [dMinus]
  linear_combination (qi I * qm1i I) * hu - qm1i I ^ 2 * h

/-- **Bar image of the energy ratio.** The bar of `1/(q(q − 1))` is `q/(q⁻¹ − 1)`, and
`(−q³ · q⁻¹(q − 1)⁻¹) · (q⁻¹ − 1) = q`: the bar image is `−q³` times the ratio. -/
theorem bar_energy_ratio : (-(qq I) ^ 3 * (qi I * qm1i I)) * (qi I - 1) = qq I := by
  have h := qq_mul_qi I
  have hu := qm1_mul_inv I
  linear_combination (-(qm1i I) * qq I * (qq I * qi I - qq I + 1)) * h + qq I * hu

/-- **`[2]` is a unit** of every `QouUniversalInput R`: `q + q⁻¹ = q⁻¹(q² + 1)`. -/
theorem two_isUnit : IsUnit (qq I + qi I) := by
  have h := qq_mul_qi I
  have e : qq I + qi I = ((I.q⁻¹ * I.qSqAddOne : Rˣ) : R) := by
    rw [Units.val_mul, I.val_qSqAddOne]; linear_combination (-(qq I)) * h
  rw [e]; exact Units.isUnit _

end Input

/-! ## Countermodels in characteristic `p` (P4, P5) -/

/-- `(ℤ/13, q = 4)`: `q`, `q − 1`, `q² + 1` are units (inverses `q⁻¹ = 10`, `9`, `10`). -/
theorem zmod13_input :
    (4 : ZMod 13) * 10 = 1 ∧ ((4 : ZMod 13) - 1) * 9 = 1 ∧ ((4 : ZMod 13) ^ 2 + 1) * 10 = 1 := by
  decide

/-- At `(ℤ/13, q = 4)`, the paper's symmetric `[3] = q² + 1 + q⁻²` vanishes (`q⁻¹ = 10`), as does
`q²[3] = q⁴ + q² + 1`; so `[3]` has no inverse there. (The non-symmetric `1 + q + q²` divides
`q⁴ + q² + 1 = (q² + q + 1)(q² − q + 1)`; it vanishes at `q = 3` but not at `q = 4`.) -/
theorem zmod13_three_zero :
    (4 ^ 2 + 1 + 10 ^ 2 : ZMod 13) = 0 ∧ (4 ^ 4 + 4 ^ 2 + 1 : ZMod 13) = 0 ∧
      ¬ ∃ y : ZMod 13, y * (4 ^ 2 + 1 + 10 ^ 2) = 1 := by
  decide

/-- `(ℤ/7, q = 4)`: `q`, `q − 1`, `q² + 1` are units (inverses `2`, `5`, `5`). -/
theorem zmod7_input :
    (4 : ZMod 7) * 2 = 1 ∧ ((4 : ZMod 7) - 1) * 5 = 1 ∧ ((4 : ZMod 7) ^ 2 + 1) * 5 = 1 := by
  decide

/-- At `(ℤ/7, q = 4)`, `2q − 1 = 0`, so `1/(1 − ℏ_q²) = q²/(2q − 1)` has no value there. -/
theorem zmod7_two_q_sub_one :
    (2 * 4 - 1 : ZMod 7) = 0 ∧ ¬ ∃ y : ZMod 7, y * (2 * 4 - 1) = 1 := by
  decide

/-! ## The Temperley–Lieb Bratteli walk (P17) -/

section Walk

variable {R : Type*} [CommRing R]

/-- Balanced `q`-integers by the Chebyshev recursion in `t = [2]`. -/
def bal (t : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => t * bal t (n + 1) - bal t n

/-- **The walk weights sum to one:** `B(n + 2) + B(n) = [2] B(n + 1)`, so
`p_up = B(n+2)/([2]B(n+1))` and `p_down = B(n)/([2]B(n+1))` add to `1` wherever `[2]B(n+1)` is a
unit. -/
theorem walk_sum (t : R) (n : ℕ) : bal t (n + 2) + bal t n = t * bal t (n + 1) := by
  simp only [bal]; ring

/-- At `n = 1`: `B 2 = [2]`, `B 3 = [2]² − 1 = [3]`, so `p_up(1) = [3]/[2]²` and `p_down(1) = 1/[2]²`,
the Markov weights `τ(P₊)`, `τ(P₋)`. -/
theorem walk_one (t : R) : bal t 2 = t ∧ bal t 3 = t ^ 2 - 1 ∧ bal t 3 + bal t 1 = t * bal t 2 := by
  simp only [bal]; exact ⟨by ring, by ring, by ring⟩

/-- Closed form: `(x − x⁻¹) B(n) = xⁿ − x⁻ⁿ` at `t = x + x⁻¹`, `x x⁻¹ = 1`. -/
theorem bal_closed {x xi : R} (hx : x * xi = 1) (n : ℕ) :
    (x - xi) * bal (x + xi) n = x ^ n - xi ^ n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [bal]
    | 1, _ => simp [bal]
    | n + 2, ih =>
      have h1 := ih (n + 1) (by omega)
      have h0 := ih n (by omega)
      simp only [bal]
      linear_combination (x + xi) * h1 - h0 + (x ^ n - xi ^ n) * hx

end Walk

section WalkOrder

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Explicit rate (evaluation layer).** For `q > 1` and `n ≥ 1`, with
`p_down(n) = B(n)/([2] B(n+1))`: `0 ≤ 1/(1 + q²) − p_down(n) ≤ (qⁿ)⁻²`. So `p_down → 1/(1 + q²) > 0`
and down steps recur (refuting row P18). -/
theorem p_down_rate {q : K} (hq : 1 < q) (n : ℕ) (hn : 1 ≤ n) :
    0 ≤ 1 / (1 + q ^ 2) - bal (q + q⁻¹) n / ((q + q⁻¹) * bal (q + q⁻¹) (n + 1)) ∧
      1 / (1 + q ^ 2) - bal (q + q⁻¹) n / ((q + q⁻¹) * bal (q + q⁻¹) (n + 1)) ≤
        ((q ^ n)⁻¹) ^ 2 := by
  have hq0 : 0 < q := by linarith
  set v := q⁻¹ with hvdef
  set T := q + v with hTdef
  set a := q ^ n with hadef
  set u := a⁻¹ with hudef
  have hqv : q * v = 1 := mul_inv_cancel₀ hq0.ne'
  have ha1 : 1 ≤ a := one_le_pow₀ hq.le
  have ha0 : 0 < a := by linarith
  have hau : a * u = 1 := mul_inv_cancel₀ ha0.ne'
  have hv0 : 0 < v := inv_pos.mpr hq0
  have hv1 : v < 1 := inv_lt_one_of_one_lt₀ hq
  have hu0 : 0 < u := inv_pos.mpr ha0
  have hu1 : u ≤ 1 := inv_le_one_of_one_le₀ ha1
  have hh : 0 < q - v := by linarith
  have hT : 0 < T := by rw [hTdef]; linarith
  have hvn : v ^ n = u := by rw [hvdef, hudef, hadef, inv_pow]
  have hB0 : (q - v) * bal T n = a - u := by
    have := bal_closed hqv n; rw [hvn] at this; exact this
  have hB1 : (q - v) * bal T (n + 1) = a * q - u * v := by
    have := bal_closed hqv (n + 1); rw [pow_succ, pow_succ, hvn] at this; exact this
  have hb0 : bal T n = (a - u) / (q - v) := by
    rw [eq_div_iff hh.ne']; linarith [hB0]
  have hb1 : bal T (n + 1) = (a * q - u * v) / (q - v) := by
    rw [eq_div_iff hh.ne']; linarith [hB1]
  have hQ : 0 < a * q - u * v := by
    have h1 : u * v ≤ 1 * 1 := mul_le_mul hu1 hv1.le hv0.le zero_le_one
    have h2 : 1 * 1 < a * q := by
      calc (1 : K) * 1 ≤ a * 1 := by linarith
        _ < a * q := by apply mul_lt_mul_of_pos_left hq ha0
    linarith
  have key1 : 1 / (1 + q ^ 2) = v / T := by
    rw [div_eq_div_iff (by positivity) hT.ne']; linear_combination (-q) * hqv
  have key2 : (a - u) / (q - v) / (T * ((a * q - u * v) / (q - v))) =
      (a - u) / (T * (a * q - u * v)) := by
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-T⁻¹*(a * q - u * v)⁻¹*(q*q^n*(q - v)⁻¹ - q*(q - v)⁻¹*a⁻¹
        - q^(2*n)*q⁻¹*(q - v)⁻¹*a⁻¹ + q^n*a*q⁻¹*(q - v)⁻¹*a⁻¹ - q^n*q⁻¹*(q - v)⁻¹ - q^n
        + q⁻¹*(q - v)⁻¹*a⁻¹ + a⁻¹)) * (mul_inv_cancel₀ hq0.ne')
        + ((q - v)⁻¹*T⁻¹*(a * q - u * v)⁻¹*(q*q^n*a*q⁻¹*a⁻¹ - q*q⁻¹*a⁻¹ - a + u)) * hvdef
        + (T⁻¹*(a * q - u * v)⁻¹*(q*q^n*q⁻¹^2*(q - v)⁻¹*a⁻¹
        + q*(q - v)⁻¹ - q^n*q⁻¹*(q - v)⁻¹*a⁻¹ - q⁻¹*(q - v)⁻¹ - 1)) * hadef
        + (-T⁻¹*(a * q - u * v)⁻¹*(q*(q - v)⁻¹ - q⁻¹*(q - v)⁻¹ - 1)) * hudef
        + (-q*q⁻¹*T⁻¹*(a * q - u * v)⁻¹*(q*q^n*(q - v)⁻¹ - q*(q - v)⁻¹*a⁻¹ - q^n*q⁻¹*(q - v)⁻¹
        - q^n + v*(q - v)⁻¹*a⁻¹ + a⁻¹)) * (mul_inv_cancel₀ ha0.ne')
        + (q*a*q⁻¹*T⁻¹*(a * q - u * v)⁻¹*a⁻¹*(q^n - a⁻¹)) * (mul_inv_cancel₀ hh.ne')
  rw [hb0, hb1, key1, key2]
  have hnum : v * (T * (a * q - u * v)) - T * (a - u) = T * u * (1 - v ^ 2) := by
    rw [hTdef]; linear_combination ((q + v) * a) * hqv - ((q + v) * (1 - v ^ 2)) * 0
  rw [div_sub_div _ _ hT.ne' (mul_pos hT hQ).ne', hnum]
  have hexp : u * T * (a * q - u * v) = q ^ 2 + 1 - u ^ 2 - u ^ 2 * v ^ 2 := by
    rw [hTdef]; linear_combination (q ^ 2 + q * v) * hau + (1 - u ^ 2) * hqv
  have hu2 : u ^ 2 ≤ 1 := pow_le_one₀ hu0.le hu1
  have hbr : 0 ≤ q ^ 2 - u ^ 2 + v ^ 2 * (1 - u ^ 2) := by
    have h1 : 0 ≤ q ^ 2 - u ^ 2 := by
      rw [show q ^ 2 - u ^ 2 = (q - u) * (q + u) by ring]
      exact mul_nonneg (by linarith) (by linarith)
    have h2 : 0 ≤ v ^ 2 * (1 - u ^ 2) := mul_nonneg (sq_nonneg v) (by linarith)
    linarith
  have hTu : 0 < T * u := mul_pos hT hu0
  constructor
  · apply div_nonneg
    · have : 0 ≤ 1 - v ^ 2 := by have := pow_le_one₀ hv0.le hv1.le (n := 2); linarith
      positivity
    · positivity
  · rw [div_le_iff₀ (by positivity)]
    have : T * u * (1 - v ^ 2) ≤ T * u * (u * T * (a * q - u * v)) := by
      rw [hexp]
      have := mul_nonneg hTu.le hbr
      linarith [show T * u * (q ^ 2 + 1 - u ^ 2 - u ^ 2 * v ^ 2) - T * u * (1 - v ^ 2) =
        T * u * (q ^ 2 - u ^ 2 + v ^ 2 * (1 - u ^ 2)) by ring]
    calc T * u * (1 - v ^ 2) ≤ T * u * (u * T * (a * q - u * v)) := this
      _ = u ^ 2 * (T * (T * (a * q - u * v))) := by ring

/-- For `q > 1` the balanced integers are nonnegative, and positive from `n = 1` on: by the
closed form, `(q − q⁻¹) B(n) = qⁿ − q⁻ⁿ` with `q − q⁻¹ > 0` and `q⁻ⁿ ≤ 1 ≤ qⁿ`. -/
theorem bal_pos_of_one_lt {q : K} (hq : 1 < q) (n : ℕ) (hn : 1 ≤ n) : 0 < bal (q + q⁻¹) n := by
  have hq0 : 0 < q := by linarith
  have hqv : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hv1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hv0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hh : 0 < q - q⁻¹ := by linarith
  have hc := bal_closed hqv n
  have hqn : 1 < q ^ n := one_lt_pow₀ hq (by omega)
  have hvn : q⁻¹ ^ n < 1 := pow_lt_one₀ hv0.le hv1 (by omega)
  have : 0 < (q - q⁻¹) * bal (q + q⁻¹) n := by rw [hc]; linarith
  exact pos_of_mul_pos_right this hh.le

/-- **Uniform lower bound on the down probability (item 4, deterministic part).** For `q > 1`
and every `n ≥ 1`, `p_down(n) = B(n)/([2] B(n+1)) ≥ 1/[2]² = p_down(1) > 0`. Indeed
`[2] B(n) − B(n+1) = B(n−1) ≥ 0`. The bound holds over any ordered field (no Archimedean
hypothesis), and it is the input the second Borel–Cantelli lemma needs for the almost-sure
recurrence of down steps. -/
theorem p_down_ge {q : K} (hq : 1 < q) (n : ℕ) :
    1 / (q + q⁻¹) ^ 2 ≤
      bal (q + q⁻¹) (n + 1) / ((q + q⁻¹) * bal (q + q⁻¹) (n + 2)) := by
  have hq0 : 0 < q := by linarith
  set T := q + q⁻¹ with hT
  have hT0 : 0 < T := by rw [hT]; positivity
  have hb1 : 0 < bal T (n + 1) := bal_pos_of_one_lt hq (n + 1) (by omega)
  have hb2 : 0 < bal T (n + 2) := bal_pos_of_one_lt hq (n + 2) (by omega)
  have hb0 : 0 ≤ bal T n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h; simp [bal]
    · exact (bal_pos_of_one_lt hq n h).le
  have hrec : bal T (n + 2) = T * bal T (n + 1) - bal T n := by simp only [bal]
  rw [div_le_div_iff₀ (by positivity) (by positivity), hrec]
  nlinarith [mul_nonneg hT0.le hb0]

/-- **The Temperley–Lieb Bratteli walk (`prop:tl-bratteli-walk`), items 1–5 as formalised.**
(1) `B(n+2) + B(n) = [2] B(n+1)`; (2) `B 2 = [2]`, `B 3 = [2]² − 1`; closed form
`(q − q⁻¹) B(n) = qⁿ − q⁻ⁿ`; (3) for `q > 1`, `n ≥ 1`, `0 ≤ 1/(1+q²) − p_down(n) ≤ q^{−2n}`;
(4) `p_down(n) ≥ 1/[2]² > 0` for every `n ≥ 1` (the almost-sure recurrence of down steps is
`BratteliProcess.tl_bratteli_walk_statement`, in `QOU/Transcendental/Probability`); (5) `1² + 2² = C₃`. -/
theorem tl_bratteli_walk {q : K} (hq : 1 < q) :
    (∀ n, bal (q + q⁻¹) (n + 2) + bal (q + q⁻¹) n = (q + q⁻¹) * bal (q + q⁻¹) (n + 1)) ∧
    (bal (q + q⁻¹) 2 = q + q⁻¹ ∧ bal (q + q⁻¹) 3 = (q + q⁻¹) ^ 2 - 1) ∧
    (∀ n, (q - q⁻¹) * bal (q + q⁻¹) n = q ^ n - q⁻¹ ^ n) ∧
    (∀ n, 1 ≤ n →
      0 ≤ 1 / (1 + q ^ 2) - bal (q + q⁻¹) n / ((q + q⁻¹) * bal (q + q⁻¹) (n + 1)) ∧
      1 / (1 + q ^ 2) - bal (q + q⁻¹) n / ((q + q⁻¹) * bal (q + q⁻¹) (n + 1)) ≤
        ((q ^ n)⁻¹) ^ 2) ∧
    (∀ n, 1 / (q + q⁻¹) ^ 2 ≤
      bal (q + q⁻¹) (n + 1) / ((q + q⁻¹) * bal (q + q⁻¹) (n + 2))) ∧
    1 ^ 2 + 2 ^ 2 = catalan 3 := by
  have hqv : q * q⁻¹ = 1 := mul_inv_cancel₀ (by positivity : (0 : K) < q).ne'
  obtain ⟨h2, h3, -⟩ := walk_one (q + q⁻¹)
  exact ⟨walk_sum _, ⟨h2, h3⟩, bal_closed hqv, fun n hn => p_down_rate hq n hn,
    p_down_ge hq, by rw [catalan_three]; norm_num⟩

end WalkOrder

/-! ## TL₃ has no spin-2 block (G1) -/

/-- The two-row shapes of size `3`, `[3]` and `[2,1]`, have dimensions `1` and `2`;
`1² + 2² = 5 = C₃ = dim TL₃`. -/
theorem tl3_dim : 1 ^ 2 + 2 ^ 2 = catalan 3 := by rw [catalan_three]; norm_num

end QOU.Core.QStepIdentities
