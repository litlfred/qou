import QOU.Observations.ElectronRingMassReading

/-!
# M_tower front F6 — the Markov-move ratios `R_±` and the `[4]` dual

Probe-side Lean for `computations/probes/mtower/f6_markov_invariant_rk_probe.py`
(epic `qou-mtwr`). Not a content block.

Under a Markov move `x ↦ x·l` (`x ∈ H_n`, `l = σₙ^{±1}`) the telescoping ratios
`R_1 … R_n` are unchanged, and one ratio is appended. Its value is
`τ(y·l·l⁺)/(τ(l)²·τ(y)) = (1 + h·τ(l^{±1}))/τ(l)²` (cyclicity plus the Markov property; the probe
checks this to 1e-70). This file proves the closed forms of the two appended ratios over a field,
with convention-D parameters `z_D = q³/(q²+1)` and `z̄_D = 1/(q(q²+1))`:

* `ratio_pos`: `R₊ = (1 + h z_D)/z_D² = [4]/q³`, which is the electron ring mass `massE` (`ratio_pos_eq_massE`);
* `ratio_neg`: `R₋ = (1 − h z̄_D)/z̄_D² = [4]·q³`;
* `ratio_dual`: `R₊/[4] = (R₋/[4])⁻¹`. So any `g` with `g t = g t⁻¹` takes the same value on
  both appended ratios after dividing by `[4]` (`symm_invariant`). This is the algebraic core of
  candidate (c): `Σ_k [g(R_k/[4]) − g(q³)]` is invariant under both stabilisations.
-/

namespace QOU.SchurWeyl.MTowerF6

open QOU.Observations.ElectronRingMassReading

variable {R : Type*} [Field R]

/-- Appended ratio under the positive stabilisation, `(1 + h z_D)/z_D²`. -/
def ratioPos (q : R) : R :=
  (1 + (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1))) / (q ^ 3 / (q ^ 2 + 1)) ^ 2

/-- Appended ratio under the negative stabilisation, `(1 − h z̄_D)/z̄_D²`. -/
def ratioNeg (q : R) : R :=
  (1 - (q - q⁻¹) * (1 / (q * (q ^ 2 + 1)))) / (1 / (q * (q ^ 2 + 1))) ^ 2

theorem ratio_pos (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    ratioPos q = qInt4 q / q ^ 3 := by
  unfold ratioPos qInt4
  simp only [Ring.inverse_eq_inv]
  field_simp
  ring

theorem ratio_neg (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    ratioNeg q = qInt4 q * q ^ 3 := by
  unfold ratioNeg qInt4
  simp only [Ring.inverse_eq_inv]
  field_simp
  ring

/-- The positive-move ratio is the electron's ring mass `[4]/q³`. -/
theorem ratio_pos_eq_massE (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    ratioPos q = massE q := by
  rw [ratio_pos q hq h2, massE_eq_div q hq]

theorem ratio_mul (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    ratioPos q * ratioNeg q = qInt4 q ^ 2 := by
  rw [ratio_pos q hq h2, ratio_neg q hq h2]
  field_simp

/-- **The `[4]` dual:** `R₊/[4]` and `R₋/[4]` are mutually inverse (`= q^{∓3}`). -/
theorem ratio_dual (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : qInt4 q ≠ 0) :
    ratioPos q / qInt4 q = (ratioNeg q / qInt4 q)⁻¹ := by
  rw [ratio_pos q hq h2, ratio_neg q hq h2]
  field_simp

/-- Any inversion-symmetric `g` gives the same appended term for both moves. -/
theorem symm_invariant (g : R → R) (hg : ∀ t, g t = g t⁻¹)
    (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : qInt4 q ≠ 0) :
    g (ratioPos q / qInt4 q) = g (ratioNeg q / qInt4 q) := by
  rw [ratio_dual q hq h2 h4, ← hg]

end QOU.SchurWeyl.MTowerF6
