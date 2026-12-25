import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Basic

/-!
# What the single-step `ℤ/5` rule leaves free in F10's charged-lepton generator

Conditional setting: the single-step `ℤ/5` rule leaves a tridiagonal skew-Hermitian generator
with free entries `z₁₂, z₂₃` in `R[i] = R × R`. The relative-phase invariant is `w = z₂₃ · conj z₁₂`.

* Every common rephasing `(z₁₂, z₂₃) ↦ (u z₁₂, u z₂₃)` with `|u|² = 1` (this includes the `ℤ/5`
  charge rephasing, which multiplies both entries by the same root of unity) fixes `w`.
* Generation reversal `1 ↔ 3`, which preserves the single-step support and sends the charges
  `n u` to `-(n u)` up to a shift (charge conjugation), fixes `w` too.
* Complex conjugation (the CP / deck involution) sends `w` to `conj w`.

So the only values of `w` that a symmetry built from these can single out are the real ones
(relative phase `0` or `π`). Main's F10 point `z₁₂ = (a₁, a₂)` with `a₂ ≠ 0`, `z₂₃ = (c₁, 0)` with
`c₁ ≠ 0` has `Im w = -c₁ a₂ ≠ 0`, so no such symmetry selects it.

Second part: the rule is a support condition, so every diagonal rephasing preserves it, but a
diagonal rephasing moves the PMNS matrix `U_e^† U_TBM` unless it is scalar: if `D U = U D'` with
`D, D'` diagonal and `U` has the tri-bimaximal zero pattern (only the `(e, 3)` entry vanishes),
then `D` is scalar (`diag_intertwiner_scalar`). So all four real parameters of `(z₁₂, z₂₃)` are
physical. The rule fixes only the shape.

Conditional on the per-generation `ℤ/5` premise (awaiting the owner); the support statement itself
is `StrongCPFluxPremise.linking_number_charges_are_three_plus_one` (branch
claude/strong-cp-flux-premise-2026-12-25) and is not repeated here.

Ring-first: no `ℝ`, no `ℂ`, no measured input.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F10ChargeRuleFreedom

variable {R : Type*} [CommRing R]

/-- Gaussian element `re + i·im` as a pair. -/
abbrev G (R : Type*) := R × R

def gmul (x y : G R) : G R := (x.1 * y.1 - x.2 * y.2, x.1 * y.2 + x.2 * y.1)
def gconj (x : G R) : G R := (x.1, -x.2)
def gneg (x : G R) : G R := (-x.1, -x.2)
def gnormSq (x : G R) : R := x.1 ^ 2 + x.2 ^ 2

/-- Relative-phase invariant `w = z₂₃ · conj z₁₂`. -/
def relInv (z12 z23 : G R) : G R := gmul z23 (gconj z12)

/-- Common rephasing by `u`. -/
theorem relInv_common_rephase (u z12 z23 : G R) :
    relInv (gmul u z12) (gmul u z23) =
      (gnormSq u * (relInv z12 z23).1, gnormSq u * (relInv z12 z23).2) := by
  simp only [relInv, gmul, gconj, gnormSq, Prod.mk.injEq]
  constructor <;> ring

/-- A unit-modulus common rephasing fixes the relative-phase invariant. -/
theorem relInv_unit_rephase (u z12 z23 : G R) (hu : gnormSq u = 1) :
    relInv (gmul u z12) (gmul u z23) = relInv z12 z23 := by
  rw [relInv_common_rephase, hu, one_mul, one_mul]

/-- Generation reversal `1 ↔ 3` on a tridiagonal skew-Hermitian generator:
`(PKP)₁₂ = K₃₂ = -conj z₂₃`, `(PKP)₂₃ = K₂₁ = -conj z₁₂`. -/
def reverse (z12 z23 : G R) : G R × G R := (gneg (gconj z23), gneg (gconj z12))

theorem relInv_reverse (z12 z23 : G R) :
    relInv (reverse z12 z23).1 (reverse z12 z23).2 = relInv z12 z23 := by
  simp only [reverse, relInv, gmul, gconj, gneg, Prod.mk.injEq]
  constructor <;> ring

/-- Complex conjugation sends the invariant to its conjugate. -/
theorem relInv_conj (z12 z23 : G R) :
    relInv (gconj z12) (gconj z23) = gconj (relInv z12 z23) := by
  simp only [relInv, gmul, gconj, Prod.mk.injEq]
  constructor <;> ring

/-- Fixed by conjugation iff real. -/
theorem gconj_fixed_iff [NoZeroDivisors R] (h2R : (2 : R) ≠ 0) (w : G R) :
    gconj w = w ↔ w.2 = 0 := by
  constructor
  · intro h
    have h2 : -w.2 = w.2 := congrArg Prod.snd h
    have : (2 : R) * w.2 = 0 := by linear_combination -h2
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h h2R
    · exact h
  · intro h
    ext
    · rfl
    · simp [gconj, h]

/-- **No-go.** Main's F10 point (`z₁₂ = (a₁, a₂)`, `a₂ ≠ 0`; `z₂₃ = (c₁, 0)`, `c₁ ≠ 0`) has a
non-real relative-phase invariant, so it is not in the fixed locus of complex conjugation, the
only one of the three symmetries that moves the invariant at all. -/
theorem main_point_relInv_not_real [NoZeroDivisors R] (a1 a2 c1 : R) (ha2 : a2 ≠ 0)
    (hc1 : c1 ≠ 0) : (relInv ((a1, a2) : G R) (c1, 0)).2 ≠ 0 := by
  simp only [relInv, gmul, gconj]
  intro h
  have : c1 * a2 = 0 := by linear_combination -h
  rcases mul_eq_zero.mp this with h' | h'
  · exact hc1 h'
  · exact ha2 h'



/-- **Only scalar rephasings pass the tri-bimaximal pattern.** If `dᵢ uᵢⱼ = uᵢⱼ d'ⱼ` for every
entry of a `3 × 3` array whose entries are all non-zero except `u₀₂` (the tri-bimaximal pattern),
then `d₀ = d₁ = d₂`. -/
theorem diag_intertwiner_scalar [NoZeroDivisors R] (u : Fin 3 → Fin 3 → R) (d d' : Fin 3 → R)
    (hu : ∀ i j, ¬ (i = 0 ∧ j = 2) → u i j ≠ 0)
    (h : ∀ i j, d i * u i j = u i j * d' j) : d 0 = d 1 ∧ d 1 = d 2 := by
  have key : ∀ i j, ¬ (i = 0 ∧ j = 2) → d i = d' j := by
    intro i j hij
    have e : (d i - d' j) * u i j = 0 := by linear_combination h i j
    rcases mul_eq_zero.mp e with e | e
    · exact sub_eq_zero.mp e
    · exact absurd e (hu i j hij)
  have a := key 0 0 (by decide)
  have b := key 1 0 (by decide)
  have c := key 1 2 (by decide)
  have e := key 2 2 (by decide)
  exact ⟨a.trans b.symm, c.trans e.symm⟩

end QOU.StandardModel.F10ChargeRuleFreedom
