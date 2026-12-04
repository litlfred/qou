import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic

/-!
# The E₀ tower factor `1/(1 − ℏ_q²)`: exact structure, mode family, and parity

Beans `qou-y3bm` (tower sum never derived), `qou-mc6a` (filament length `L_q`), `qou-b7w0`.
Thread "Derive the E₀ tower sum and filament length" (Dec 4 2026, sibling M4).
Audit: `docs/audits/2026-12-04-e0-tower-sum-filament-length.md`.

Everything here is algebraic, over an arbitrary field `K` (items 1–5) or `ℚ` (item 6). No
measured value, no `q₀`, no limit, no `sorry`.

1. `q_mul_one_sub_hbar`: `q · (1 − ℏ_q) = 1`. So `q` is the generator `1/(1 − ℏ_q)`; its
   `ℏ_q`-adic coefficients are all `1` (`q_partial`: `(1 − ℏ)·Σ_{n<N} ℏⁿ = 1 − ℏᴺ`).
2. `tower_partial`: every finite truncation of the tower is exact,
   `(1 − ℏ²)·Σ_{n<N} ℏ^{2n} = 1 − ℏ^{2N}`. No infinite series is needed to state it.
3. `tower_factor_eq`: `(1 − ℏ_q²)⁻¹ = q²/(2q − 1)`, a rational function. The canonical scale
   (U-1 class unit times the tower factor) is `m_e·(q⁴ + 1)/((q² − 1)(2q − 1))`
   (`canonical_scale_closed`).
4. `tower_is_diagonal`: the tower `Σ_{n<N} ℏ^{2n}` is the diagonal `i = j` of the product of
   the `ℏ`-expansion of `q` with itself, i.e. the sum of the squares of `q`'s jet coefficients
   weighted by `ℏ^{2n}`. It is a statement about orthogonal jet levels, not about a length.
5. `mode_tower_eq_ruled_iff`: on the algebraic `q`-Laplacian mode `k` (eigenvalue `[k]_q²`,
   no length appears) the all-plus tower is `1/(1 − ℏ²[k]²)`; it equals the ruled factor iff
   `[k]² = 1`. Mode `k = 1` has `[1] = 1` (`qint_one`).
6. Parity (`θ : q ↦ −q`, the Hecke sign automorphism of `QOU.Observations.E0ParityNoGo`):
   the U-1 class-unit factor `(q⁴ + 1)/(q²(q² − 1))` is θ-even (`classUnit_theta_even`), while
   the tower factor `q²/(2q − 1)` is not θ-homogeneous (`towerFactor_not_theta_homogeneous`).
   So after the U-1 ruling the tower factor is the **only** θ-breaking factor in the canonical
   scale; the defect comes from `ℏ_q` itself (`hbar_theta`: `ℏ_{−q} = 1 + q⁻¹`).

Human-readable equivalents of each item are in the audit doc §2.
-/

set_option autoImplicit false

namespace QOU.Nuclear.TowerFactorStructure

open Finset

variable {K : Type*} [Field K]

/-- `ℏ_q = 1 − q⁻¹`. -/
def hbar (q : K) : K := 1 - q⁻¹

/-- `q` is the generator `1/(1 − ℏ_q)`. -/
theorem q_mul_one_sub_hbar {q : K} (hq : q ≠ 0) : q * (1 - hbar q) = 1 := by
  unfold hbar; field_simp; ring

/-- The `ℏ_q`-adic coefficients of `q` are all `1`: exact finite form. -/
theorem q_partial (q : K) (N : ℕ) :
    (1 - hbar q) * ∑ n ∈ range N, hbar q ^ n = 1 - hbar q ^ N :=
  mul_neg_geom_sum (hbar q) N

/-- Every finite truncation of the tower is exact. -/
theorem tower_partial (q : K) (N : ℕ) :
    (1 - hbar q ^ 2) * ∑ n ∈ range N, (hbar q ^ 2) ^ n = 1 - (hbar q ^ 2) ^ N :=
  mul_neg_geom_sum (hbar q ^ 2) N

/-- `q² (1 − ℏ_q²) = 2q − 1`. -/
theorem tower_closed {q : K} (hq : q ≠ 0) : q ^ 2 * (1 - hbar q ^ 2) = 2 * q - 1 := by
  unfold hbar; field_simp; ring

/-- The tower factor is the rational function `q²/(2q − 1)`. -/
theorem tower_factor_eq {q : K} (hq : q ≠ 0) (h2 : 2 * q - 1 ≠ 0) :
    (1 - hbar q ^ 2)⁻¹ = q ^ 2 / (2 * q - 1) := by
  have h := tower_closed hq
  have hne : 1 - hbar q ^ 2 ≠ 0 := by
    intro h0; rw [h0, mul_zero] at h; exact h2 h.symm
  rw [eq_div_iff h2, ← h]; field_simp

/-- The canonical scale in units of `m_e`: U-1 class unit `(q⁴+1)/(q²(q²−1))` times the tower
factor equals `(q⁴ + 1)/((q² − 1)(2q − 1))`. -/
theorem canonical_scale_closed {q : K} (hq : q ≠ 0) (hq2 : q ^ 2 - 1 ≠ 0)
    (h2 : 2 * q - 1 ≠ 0) :
    (q ^ 4 + 1) / (q ^ 2 * (q ^ 2 - 1)) * (1 - hbar q ^ 2)⁻¹
      = (q ^ 4 + 1) / ((q ^ 2 - 1) * (2 * q - 1)) := by
  rw [tower_factor_eq hq h2]; field_simp

/-- The tower is the diagonal of the product of `q`'s `ℏ`-expansion with itself. -/
theorem tower_is_diagonal (q : K) (N : ℕ) :
    ∑ i ∈ range N, ∑ j ∈ range N, (if i = j then hbar q ^ i * hbar q ^ j else 0)
      = ∑ n ∈ range N, (hbar q ^ 2) ^ n := by
  refine sum_congr rfl fun i hi => ?_
  rw [sum_ite_eq (range N) i (fun j => hbar q ^ i * hbar q ^ j), if_pos hi, ← pow_add,
    ← pow_mul, two_mul]

/-- Balanced `q`-integer `[k] = (q^k − q^{−k})/(q − q⁻¹)`. -/
def qint (q : K) (k : ℕ) : K := (q ^ k - (q ^ k)⁻¹) / (q - q⁻¹)

theorem qint_one {q : K} (h : q - q⁻¹ ≠ 0) : qint q 1 = 1 := by
  unfold qint; rw [pow_one]; exact div_self h

/-- On the algebraic `q`-Laplacian mode `k` the all-plus tower is `1/(1 − ℏ²[k]²)`; it is the
ruled factor iff `[k]² = 1`. -/
theorem mode_tower_eq_ruled_iff (q : K) (k : ℕ) (hne : hbar q ^ 2 ≠ 0) :
    (1 - hbar q ^ 2 * qint q k ^ 2)⁻¹ = (1 - hbar q ^ 2)⁻¹ ↔ qint q k ^ 2 = 1 := by
  constructor
  · intro h
    have h' := inv_inj.mp h
    have : hbar q ^ 2 * qint q k ^ 2 = hbar q ^ 2 * 1 := by rw [mul_one]; linear_combination -h'
    exact mul_left_cancel₀ hne this
  · intro h; rw [h, mul_one]

/-- `ℏ_{−q} = 1 + q⁻¹`: `ℏ_q` is not θ-covariant. -/
theorem hbar_theta (q : K) : hbar (-q) = 1 + q⁻¹ := by
  unfold hbar; rw [inv_neg]; ring

/-- The U-1 class-unit factor is θ-even. -/
theorem classUnit_theta_even (q : K) :
    ((-q) ^ 4 + 1) / ((-q) ^ 2 * ((-q) ^ 2 - 1)) = (q ^ 4 + 1) / (q ^ 2 * (q ^ 2 - 1)) := by
  ring

/-- The tower factor `q²/(2q − 1)` as a function on `ℚ`. -/
def towerFactorQ (x : ℚ) : ℚ := x ^ 2 / (2 * x - 1)

/-- The tower factor is not θ-homogeneous: no sign `s = ±1` has `T(−x) = s·T(x)` for all
`x`. Witness `x = 2`: `T(2) = 4/3`, `T(−2) = −4/5`. -/
theorem towerFactor_not_theta_homogeneous :
    ¬ ∃ s : ℚ, (s = 1 ∨ s = -1) ∧ ∀ x : ℚ, towerFactorQ (-x) = s * towerFactorQ x := by
  rintro ⟨s, hs, h⟩
  have h2 := h 2
  unfold towerFactorQ at h2
  rcases hs with rfl | rfl <;> norm_num at h2


/-! ## The pairing datum: which form pairs a jet-up step with its dual

`prop:jet-tower-convergence` says the weight `ℏ_q²` per level comes from each jet-up step
"pairing a Kähler form with its Frobenius dual". The weight of the pairing depends on the form:

* **self-pairing** (sesquilinear at real `q`, no twist): `ℏ_q · ℏ_q = ℏ_q²`, the ruled weight;
* **bar pairing** (the convention-D Frobenius dual of `σ` is `σ⁻¹ = σ − h`, the bar image, so a
  step of weight `w(q)` meets `w(q⁻¹)`): `ℏ_q · ℏ_{q⁻¹} = −Δ₂` with `Δ₂ = q ℏ_q² = (q−1)²/q`
  (`hbar_mul_bar`), bar-invariant (`delta2_bar`);
* the all-plus tower in `Δ₂` (a modular half-twist `q` on the self-pairing gives `+Δ₂`).

Closed forms: self `q²/(2q − 1)`; `+Δ₂`: `q/(−q² + 3q − 1)`; `−Δ₂`: `q/(q² − q + 1)`, the
sixth cyclotomic polynomial (`tower_delta2_plus`, `tower_delta2_minus`). The ruled factor is the
self-pairing one; it is the only one of the three that is not bar-invariant
(`towerFactor_not_bar_invariant`). Which pairing the jet-up step uses is the missing datum.
-/

/-- `Δ₂ = q ℏ_q² = (q − 1)²/q`. -/
def delta2 (q : K) : K := q * hbar q ^ 2

theorem delta2_eq {q : K} (hq : q ≠ 0) : delta2 q = (q - 1) ^ 2 / q := by
  unfold delta2 hbar; field_simp

/-- Bar image of `ℏ_q`: `ℏ_{q⁻¹} = 1 − q`. -/
theorem hbar_bar (q : K) : hbar q⁻¹ = 1 - q := by unfold hbar; rw [inv_inv]

/-- A step paired with its bar (Frobenius) dual has weight `−Δ₂`. -/
theorem hbar_mul_bar {q : K} (hq : q ≠ 0) : hbar q * hbar q⁻¹ = -delta2 q := by
  rw [hbar_bar]; unfold delta2 hbar; field_simp; ring

/-- `Δ₂` is bar-invariant. -/
theorem delta2_bar {q : K} (hq : q ≠ 0) : delta2 q⁻¹ = delta2 q := by
  rw [delta2_eq hq, delta2_eq (inv_ne_zero hq)]; field_simp; ring

/-- All-plus tower in `Δ₂`: `1/(1 − Δ₂) = q/(−q² + 3q − 1)`. -/
theorem tower_delta2_plus {q : K} (hq : q ≠ 0) :
    (1 - delta2 q)⁻¹ = q / (-q ^ 2 + 3 * q - 1) := by
  rw [delta2_eq hq]
  have : 1 - (q - 1) ^ 2 / q = (-q ^ 2 + 3 * q - 1) / q := by field_simp; ring
  rw [this, inv_div]

/-- Alternating tower in `Δ₂`: `1/(1 + Δ₂) = q/(q² − q + 1)`. -/
theorem tower_delta2_minus {q : K} (hq : q ≠ 0) :
    (1 + delta2 q)⁻¹ = q / (q ^ 2 - q + 1) := by
  rw [delta2_eq hq]
  have : 1 + (q - 1) ^ 2 / q = (q ^ 2 - q + 1) / q := by field_simp; ring
  rw [this, inv_div]

/-- The ruled factor `q²/(2q − 1)` is not bar-invariant: at `q = 2` it is `4/3`, at `q = 1/2`
its denominator vanishes; at `q = 3` it is `9/5`, at `q = 1/3` it is `−1/3`. -/
theorem towerFactor_not_bar_invariant : towerFactorQ 3 ≠ towerFactorQ 3⁻¹ := by
  unfold towerFactorQ; norm_num

end QOU.Nuclear.TowerFactorStructure
