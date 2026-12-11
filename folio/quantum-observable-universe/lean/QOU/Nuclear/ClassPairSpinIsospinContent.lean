import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# What a pair of sublattice classes carries: spin and isospin content (exact)

Owner card 2026-12-05 option A, route 2 bridge step 2; beans `qou-h1e0`, `qou-brng`.

The four classes of a Wigner quartet are the four spin-isospin states `(s, t) ∈ Bool × Bool` of a
nucleon (the fundamental `4` of `SU(4)`). A pair of distinct classes `((s,t),(s',t'))` is the product
vector `e_s ⊗ e_{s'}` in the spin factor and `e_t ⊗ e_{t'}` in the isospin factor. For a two-state
tensor `c` the weight of the antisymmetric (spin- or isospin-zero) part is
`(c₀₁ - c₁₀)² / 2` (norm of the projector `(1 - swap)/2`).

Result (exact, over `ℚ`, no measured value):

* the spin-zero weight of a class pair is `1/2` if the spins differ and `0` if they agree;
* the isospin-zero weight is `1/2` if the isospins differ and `0` if they agree;
* hence a pair differing in spin only has definite isospin (`T = 1`) and a spin that is `0` and `1`
  with weight `1/2` each; a pair differing in isospin only has definite spin (`S = 1`) and mixed
  isospin; a pair differing in both has both mixed.

So no single `SU_q(2)` label, spin or isospin, labels all three kinds of class pair: each is definite
in at most one factor. `no_single_factor_label` states this.
-/

namespace QOU.Nuclear.ClassPairSpinIsospinContent

/-- Antisymmetric-part weight of the product vector `e_a ⊗ e_b` in a two-state factor. -/
def antiWeight (a b : Bool) : ℚ :=
  ((if a then 1 else 0) * (if b then 0 else 1) - (if a then 0 else 1) * (if b then 1 else 0)) ^ 2 / 2

theorem antiWeight_eq_half_of_ne {a b : Bool} (h : a ≠ b) : antiWeight a b = 1 / 2 := by
  cases a <;> cases b <;> simp_all [antiWeight]

theorem antiWeight_eq_zero_of_eq (a : Bool) : antiWeight a a = 0 := by
  cases a <;> simp [antiWeight]

/-- Spin-zero weight of the class pair `((s,t),(s',t'))`. -/
def spinZero (x y : Bool × Bool) : ℚ := antiWeight x.1 y.1

/-- Isospin-zero weight of the class pair. -/
def isoZero (x y : Bool × Bool) : ℚ := antiWeight x.2 y.2

/-- A class pair is *definite* in a factor when its antisymmetric weight is `0`
(a spin- or isospin-one pair state). -/
theorem no_single_factor_label :
    ∀ x y : Bool × Bool, x ≠ y →
      (spinZero x y = 0 ∧ isoZero x y = 1 / 2) ∨
      (spinZero x y = 1 / 2 ∧ isoZero x y = 0) ∨
      (spinZero x y = 1 / 2 ∧ isoZero x y = 1 / 2) := by
  intro x y hxy
  obtain ⟨s, t⟩ := x
  obtain ⟨s', t'⟩ := y
  cases s <;> cases s' <;> cases t <;> cases t' <;> simp_all [spinZero, isoZero, antiWeight]

end QOU.Nuclear.ClassPairSpinIsospinContent
