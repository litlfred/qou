import Mathlib.Tactic

/-!
# Muon g−2: on the cup line, every vertex on any number of strands gives a non-positive one-cup term

Owner convention `δ = q + q⁻¹`: a braid letter on strands `(i, i+1)` (any `i : ℕ`, so any number of
strands, a photon on extra strands included) is `σᵢ^{±1} = q^{±1} − ε eᵢ`. To first order in `ε`, a word
`X` has zeroth-order scalar `Z X` (a product of `q`, `q⁻¹`) and first-order part `F X`
(`F (l :: w) = z_l·F w + (−eᵢ)·Z w`).

* `Z_nonneg` : `Z X ≥ 0`.
* `firstOrder_state_nonpos` : for every additive functional `ω`, `R`-linear on both sides, that is
  non-negative on every cup (every positive state: vector states, traces, framed readouts, because
  at `δ ≥ 2` each `eᵢ = δ·pᵢ` with `pᵢ` a projection), `ω (F X) ≤ 0`, for every word `X` on any
  number of strands. Each letter contributes `−(positive scalar)·ω(eᵢ)`.

So moving the photon to extra strands cannot give a positive one-cup anomaly on the cup line.
Preregistration: `computations/probes/muon_g2_2026_12_18/V8-extra-strand/PREREGISTRATION.md`.
-/

namespace QOU.StandardModel.CupLineAnyStrandSignNoGo

variable {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A]

/-- A letter: strand index and sign (`true` = positive). -/
abbrev Letter := ℕ × Bool

/-- Zeroth-order scalar of a letter. -/
def z (q qi : R) : Letter → R
  | (_, true) => q
  | (_, false) => qi

/-- Zeroth-order scalar of a word. -/
def Z (q qi : R) : List Letter → R
  | [] => 1
  | l :: w => z q qi l * Z q qi w

/-- First-order part of a word on the cup line `σ^{±1} = q^{±1} − ε e`. -/
def F (ι : R →+* A) (e : ℕ → A) (q qi : R) : List Letter → A
  | [] => 0
  | l :: w => ι (z q qi l) * F ι e q qi w + (-(e l.1)) * ι (Z q qi w)

theorem Z_nonneg (q qi : R) (hq : 0 ≤ q) (hqi : 0 ≤ qi) (w : List Letter) : 0 ≤ Z q qi w := by
  induction w with
  | nil => simp [Z]
  | cons l w ih =>
    obtain ⟨i, s⟩ := l
    cases s <;> simp only [Z, z] <;> exact mul_nonneg (by assumption) ih

/-- **Every word, any number of strands: the one-cup term is non-positive in every positive state.** -/
theorem firstOrder_state_nonpos (ι : R →+* A) (e : ℕ → A) (ω : A →+ R)
    (hl : ∀ r x, ω (ι r * x) = r * ω x) (hr : ∀ r x, ω (x * ι r) = r * ω x)
    (hpos : ∀ i, 0 ≤ ω (e i)) (q qi : R) (hq : 0 ≤ q) (hqi : 0 ≤ qi) (X : List Letter) :
    ω (F ι e q qi X) ≤ 0 := by
  induction X with
  | nil => simp [F]
  | cons l w ih =>
    have hz : 0 ≤ z q qi l := by
      obtain ⟨i, s⟩ := l; cases s <;> simpa [z]
    simp only [F, map_add, hl, hr, map_neg]
    have h1 : z q qi l * ω (F ι e q qi w) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hz ih
    have h2 : 0 ≤ Z q qi w * ω (e l.1) := mul_nonneg (Z_nonneg q qi hq hqi w) (hpos _)
    rw [mul_neg]
    linarith

end QOU.StandardModel.CupLineAnyStrandSignNoGo
