import CompactQuantumMetrics.OqSU2Coassoc
import MathlibExt.HaarForcesQuantumTwo

/-!
# A normalised invariant integral on `O_q(SU(2))` forces `1 + q²` to be a unit

`R` is any commutative ring and `q` any unit, roots of unity included.

* `betaGammaCoord`: the coefficient of the monomial `β γ` in the Poincaré–Birkhoff–Witt basis.
* `one_add_sq_mul_integral`: if `h 1 = 1` and `(h ⊗ id) Δ x = h x • 1` for all `x`, then
  `(1 + q²) h(α δ) = 1`.
* `isUnit_one_add_sq`: so `1 + q² = q [2]_q` is a unit of `R`.

The general statement `HaarForcesQuantumTwo.one_add_sq_mul_integral` asks for a functional that
separates `β γ` from `1`, `α β` and `γ δ`. The basis supplies it.
-/

set_option autoImplicit false

open scoped TensorProduct

namespace QOU.AlgebraicSubstrate.OqSU2.HaarUnit

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The coefficient of `β γ`. -/
noncomputable def betaGammaCoord : OqSU2 R q →ₗ[R] R := (pbwBasis q).coord (0, 1, 1)

theorem betaGammaCoord_pbwMono (i : MonoIdx) :
    betaGammaCoord q (pbwMono (R := R) q i) = if i = (0, 1, 1) then 1 else 0 := by
  rw [betaGammaCoord, ← pbwBasis_apply, Module.Basis.coord_apply, Module.Basis.repr_self,
    Finsupp.single_apply]

theorem one_add_sq_mul_integral {h : OqSU2 R q →ₗ[R] R} (h1 : h 1 = 1)
    (hinv : ∀ x, leftConv q h x = h x • 1) : (1 + (q : R) ^ 2) * h (α q * δ q) = 1 := by
  refine HaarForcesQuantumTwo.one_add_sq_mul_integral (Δ := coprod q) (β := β q) (γ := γ q)
    ⟨h1, fun x => ?_⟩ ?_ (rel_bg q).symm (coprod_alpha q) (coprod_delta q) (betaGammaCoord q)
    ?_ ?_ ?_ ?_
  · rw [Algebra.algebraMap_eq_smul_one]; exact hinv x
  · exact rel_det_left q
  · rw [← pbwMono_zero, betaGammaCoord_pbwMono]; simp
  · have : β q * γ q = pbwMono (R := R) q (0, 1, 1) := by simp [pbwMono, monoA, monoY]
    rw [this, betaGammaCoord_pbwMono]; simp
  · have : α q * β q = pbwMono (R := R) q (1, 1, 0) := by simp [pbwMono, monoA, monoY]
    rw [this, betaGammaCoord_pbwMono]; simp
  · have : δ q * γ q = pbwMono (R := R) q (-1, 0, 1) := by simp [pbwMono, monoD, monoY]
    rw [rel_gd, map_smul, this, betaGammaCoord_pbwMono]; simp

theorem isUnit_one_add_sq {h : OqSU2 R q →ₗ[R] R} (h1 : h 1 = 1)
    (hinv : ∀ x, leftConv q h x = h x • 1) : IsUnit (1 + (q : R) ^ 2) :=
  IsUnit.of_mul_eq_one _ (one_add_sq_mul_integral q h1 hinv)

end QOU.AlgebraicSubstrate.OqSU2.HaarUnit
