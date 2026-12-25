import Mathlib.Tactic

/-!
# QOU.Common.FormalResidue — residue of an exact form, library version

Library home for the formal-residue calculus first proved inline in the
content-block sibling `brings-surface/sw-classical-jet-exactness.lean`
(`prop:sw-classical-jet-exactness`). A local Laurent expansion is modelled by
its coefficient function `f : ℤ → R`; the residue is the coefficient of
`t⁻¹`; the termwise derivative shifts every exponent down by one. The
load-bearing invariant is `fresidue_fderiv`: **the residue of an exact form
vanishes** — `d(anything)` has no residue, anywhere, ever.

Beyond the block-level statement, this module adds the library API:

* linearity of `fderiv` and `fresidue` (`fderiv_add`, `fresidue_add`, …);
* vanishing residues for all positive-order jets (`fresidue_jet_succ`);
* the **converse** over a characteristic-zero field
  (`exists_antideriv_iff_fresidue_eq_zero`): a formal Laurent expansion has a
  termwise antiderivative *iff* its residue vanishes — the residue is the
  complete obstruction to exactness in the formal model.

The core stays over a generic `CommRing R` (§7c wall-safe); the converse
needs division by exponents, hence `Field K` + `CharZero K` — an algebraic
hypothesis, not an archimedean one.
-/

namespace FormalResidue

section CommRing

variable {R : Type*} [CommRing R]

/-- Formal residue of a local Laurent expansion, presented as its coefficient
function `f : ℤ → R`: the coefficient of `t⁻¹`. -/
def fresidue (f : ℤ → R) : R := f (-1)

/-- Termwise derivative of a formal Laurent expansion:
`(Σ c_e tᵉ)' = Σ (e+1)·c_{e+1} tᵉ`. -/
def fderiv (f : ℤ → R) : ℤ → R := fun e => (e + 1) • f (e + 1)

@[simp] theorem fresidue_zero : fresidue (0 : ℤ → R) = 0 := rfl

theorem fresidue_add (f g : ℤ → R) :
    fresidue (f + g) = fresidue f + fresidue g := rfl

theorem fresidue_smul (r : R) (f : ℤ → R) :
    fresidue (r • f) = r * fresidue f := rfl

theorem fderiv_add (f g : ℤ → R) : fderiv (f + g) = fderiv f + fderiv g := by
  funext e
  simp [fderiv, smul_add]

theorem fderiv_smul (r : R) (f : ℤ → R) : fderiv (r • f) = r • fderiv f := by
  funext e
  simp [fderiv]
  ring

/-- **The residue of an exact form vanishes**: the `t⁻¹` coefficient of a
termwise derivative is `((−1)+1)·f(0) = 0`. -/
@[simp] theorem fresidue_fderiv (f : ℤ → R) : fresidue (fderiv f) = 0 := by
  show ((-1 : ℤ) + 1) • f (-1 + 1) = 0
  norm_num

/-- The `n`-th classical jet of a local expansion: `n`-fold termwise
derivative (the coefficient-level face of `X^{(n)} = dⁿX/dzⁿ` on the curve). -/
def jet (X : ℤ → R) : ℕ → ℤ → R
  | 0 => X
  | n + 1 => fderiv (jet X n)

@[simp] theorem jet_zero (X : ℤ → R) : jet X 0 = X := rfl

theorem jet_succ (X : ℤ → R) (n : ℕ) : jet X (n + 1) = fderiv (jet X n) := rfl

/-- Every positive-order classical jet is exact, so its residue vanishes at
every point. -/
@[simp] theorem fresidue_jet_succ (X : ℤ → R) (n : ℕ) :
    fresidue (jet X (n + 1)) = 0 :=
  fresidue_fderiv _

end CommRing

section RatAlgebra

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- **Exactness over any commutative ring:** `f` is a termwise derivative iff every coefficient
`f e` is divisible by the integer `e + 1`. -/
theorem exists_antideriv_iff_dvd {R : Type*} [CommRing R] (f : ℤ → R) :
    (∃ g : ℤ → R, fderiv g = f) ↔ ∀ e : ℤ, ((e + 1 : ℤ) : R) ∣ f e := by
  constructor
  · rintro ⟨g, rfl⟩ e
    exact ⟨g (e + 1), zsmul_eq_mul _ _⟩
  · intro h
    choose c hc using h
    refine ⟨fun e => c (e - 1), funext fun e => ?_⟩
    show (e + 1) • c (e + 1 - 1) = f e
    rw [zsmul_eq_mul, add_sub_cancel_right, ← hc]

/-- **The residue is the complete obstruction to exactness** over a commutative `ℚ`-algebra:
a formal Laurent expansion is a termwise derivative iff its residue vanishes. The nonzero
integers are units there, so `exists_antideriv_iff_dvd` leaves only the condition at `e = -1`. -/
theorem exists_antideriv_iff_fresidue_eq_zero (f : ℤ → K) :
    (∃ g : ℤ → K, fderiv g = f) ↔ fresidue f = 0 := by
  rw [exists_antideriv_iff_dvd]
  constructor
  · intro h
    simpa [fresidue] using h (-1)
  · intro h e
    by_cases he : e = -1
    · subst he
      exact (show f (-1) = 0 from h) ▸ dvd_zero _
    · have hu : IsUnit ((e + 1 : ℤ) : ℚ) := isUnit_iff_ne_zero.mpr (Int.cast_ne_zero.mpr (by omega))
      have := hu.map (algebraMap ℚ K)
      rw [map_intCast] at this
      exact this.dvd

end RatAlgebra

end FormalResidue
