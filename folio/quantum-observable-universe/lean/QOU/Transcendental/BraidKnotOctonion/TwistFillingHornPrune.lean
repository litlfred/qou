import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.TwistFillingQuadratic

/-!
# One horn for the twist family: Neumann–Zagier deficits order and prune twist knots

Human statement. Write `V(n)` for the hyperbolic volume of the twist knot `K_n`
(the `(1, n)` filling of the Whitehead link `W`) and `V∞ = Vol(W) = 4G`. Neumann–Zagier
(1985) give `V∞ − V(n) = π²/Q(1, n) + O(1/Q²)`. We state the *effective* form of that
expansion as a named hypothesis `NZDeficit V V∞ C Q₀`:
for every `n ≠ 0` with `Q(1, n) ≥ Q₀`, `|V∞ − V(n) − π²/Q| ≤ C/Q²`.
It is **not** an axiom: it is the hypothesis this file is conditional on, and is the
target of the proof programme in the audit
`docs/audits/2026-12-04-twist-filling-horn-prune.md`.

Under it:

* `vol_lt_of_nzDeficit` : if `Q₀ ≤ Q(n) < Q(m)` and the leading deficit gap beats the
  error, `π²(1/Q(n) − 1/Q(m)) > C(1/Q(n)² + 1/Q(m)²)`, then `V(n) < V(m)`.
* `nzQ_le_of_vol_le` (**census pruning**) : if `V(n) ≤ V*` with `V* < V∞`, then
  `Q(1, n) ≤ (π² + C/Q₀)/(V∞ − V*)`. Combined with `Q = ((2c−3)²+1)/4`
  (`TwistFillingQuadratic.nzQ_twist`), a census search for knots of volume `≤ V*` meets
  only finitely many twist knots, with an explicit crossing-number cut-off.
* `deficit_pos_of_nzDeficit` : `V(n) < V∞` once `Q ≥ max Q₀ (C/π²)` (strict inequality
  when `Q > C/π²`).

Horn reading: the deficits `π²/Q ≍ π²/c²` are the summable "volume" of the horn whose
mouth is the Whitehead cusp; the crossing number is the divergent "length".

-- Ref: [neumann-zagier1985] Neumann, Zagier, Topology 24 (1985) 307–332.
-- Ref: [purcell2008] Purcell, Cusp shapes under cone deformation.
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingHornPrune

open Real QOU.Core.TwistFillingQuadratic

/-- `Q(1, n)` as a real number. -/
noncomputable def Qr (n : ℤ) : ℝ := (nzQ 1 n : ℝ)

theorem Qr_pos (n : ℤ) (hn : n ≠ 0) : 0 < Qr n := by
  unfold Qr
  rw [nzQ_twist n hn]
  unfold qOfCrossing
  push_cast
  positivity

/-- **Named hypothesis** (effective Neumann–Zagier for the twist family). Not an axiom. -/
def NZDeficit (V : ℤ → ℝ) (Vinf C Q₀ : ℝ) : Prop :=
  ∀ n : ℤ, n ≠ 0 → Q₀ ≤ Qr n → |Vinf - V n - π ^ 2 / Qr n| ≤ C / Qr n ^ 2

/-- Strict volume order from the deficit order. -/
theorem vol_lt_of_nzDeficit {V : ℤ → ℝ} {Vinf C Q₀ : ℝ} (h : NZDeficit V Vinf C Q₀)
    {n m : ℤ} (hn : n ≠ 0) (hm : m ≠ 0) (hQn : Q₀ ≤ Qr n) (hQm : Q₀ ≤ Qr m)
    (hgap : C * (1 / Qr n ^ 2 + 1 / Qr m ^ 2) < π ^ 2 * (1 / Qr n - 1 / Qr m)) :
    V n < V m := by
  have h1 := abs_le.mp (h n hn hQn)
  have h2 := abs_le.mp (h m hm hQm)
  have e1 : π ^ 2 / Qr n = π ^ 2 * (1 / Qr n) := by ring
  have e2 : π ^ 2 / Qr m = π ^ 2 * (1 / Qr m) := by ring
  have e3 : C / Qr n ^ 2 = C * (1 / Qr n ^ 2) := by ring
  have e4 : C / Qr m ^ 2 = C * (1 / Qr m ^ 2) := by ring
  rw [e1, e3] at h1
  rw [e2, e4] at h2
  nlinarith [h1.1, h1.2, h2.1, h2.2]

/-- The deficit is positive once `Q > C/π²`. -/
theorem deficit_pos_of_nzDeficit {V : ℤ → ℝ} {Vinf C Q₀ : ℝ} (h : NZDeficit V Vinf C Q₀)
    {n : ℤ} (hn : n ≠ 0) (hQ : Q₀ ≤ Qr n) (hC : C < π ^ 2 * Qr n) : V n < Vinf := by
  have hq := Qr_pos n hn
  have h1 := (abs_le.mp (h n hn hQ)).1
  have key : C / Qr n ^ 2 < π ^ 2 / Qr n := by
    rw [div_lt_div_iff₀ (by positivity) hq]
    nlinarith
  linarith

/-- **Census pruning.** A twist knot of volume at most `V* < V∞` has
`Q(1, n) ≤ (π² + C/Q₀)/(V∞ − V*)`. -/
theorem nzQ_le_of_vol_le {V : ℤ → ℝ} {Vinf C Q₀ Vstar : ℝ} (h : NZDeficit V Vinf C Q₀)
    (hQ₀ : 0 < Q₀) (hC : 0 ≤ C) {n : ℤ} (hn : n ≠ 0) (hQ : Q₀ ≤ Qr n)
    (hV : V n ≤ Vstar) (hstar : Vstar < Vinf) :
    Qr n ≤ (π ^ 2 + C / Q₀) / (Vinf - Vstar) := by
  have hq := Qr_pos n hn
  have h2 := (abs_le.mp (h n hn hQ)).2
  have hCQ : C / Qr n ^ 2 ≤ (C / Q₀) / Qr n := by
    rw [div_div, pow_two]
    apply div_le_div_of_nonneg_left hC (by positivity)
    exact mul_le_mul_of_nonneg_right hQ hq.le
  have hdef : Vinf - Vstar ≤ (π ^ 2 + C / Q₀) / Qr n := by
    rw [add_div]; linarith
  have hpos : 0 < Vinf - Vstar := by linarith
  rw [le_div_iff₀ hpos]
  rw [le_div_iff₀ hq] at hdef
  linarith

/-- Pruning in the crossing number: with `Q = ((2c−3)²+1)/4`, a twist knot of volume `≤ V*`
has `(2c − 3)² + 1 ≤ 4(π² + C/Q₀)/(V∞ − V*)`. -/
theorem crossing_bound_of_vol_le {V : ℤ → ℝ} {Vinf C Q₀ Vstar : ℝ}
    (h : NZDeficit V Vinf C Q₀) (hQ₀ : 0 < Q₀) (hC : 0 ≤ C) {n : ℤ} (hn : n ≠ 0)
    (hQ : Q₀ ≤ Qr n) (hV : V n ≤ Vstar) (hstar : Vstar < Vinf) :
    ((2 * crossing n - 3 : ℤ) : ℝ) ^ 2 + 1 ≤ 4 * ((π ^ 2 + C / Q₀) / (Vinf - Vstar)) := by
  have := nzQ_le_of_vol_le h hQ₀ hC hn hQ hV hstar
  unfold Qr at this
  rw [nzQ_twist n hn] at this
  unfold qOfCrossing at this
  push_cast at this ⊢
  linarith

end QOU.Transcendental.TwistFillingHornPrune
