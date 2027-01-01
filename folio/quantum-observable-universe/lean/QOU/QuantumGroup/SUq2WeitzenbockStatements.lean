import QOU.QuantumGroup.SUq2Weitzenbock

/-!
# The Weitzenböck identity on quantum `SU(2)`, in one statement

`suq2_weitzenbock` states every item of the page `suq2-weitzenbock`, over a commutative ring with a
unit `q`.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.QuantumGroup.SUq2Weitzenbock

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorModule
open QOU.QuantumGroup.PodlesSpinorDirac QOU.QuantumGroup.PodlesFields

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- **The Weitzenböck identity on `𝒪_q(SU(2))`.** The fields `X_±` change the weight by `±2` and
satisfy the `q`-commutation relation with the numbers `c_n`. The square of the Dirac operator has a
cross term, which vanishes on a charge sector exactly if `u (φ + ψ) = 0`; the Casimir commutes with
both fields; and for `ψ = -φ` the square is a multiple of the Casimir plus a scalar. -/
theorem suq2_weitzenbock :
    ((∀ (n : ℤ) (x : OqSU2 R q), x ∈ F q n → raise q x ∈ F q (n + 2) ∧ lower q x ∈ F q (n - 2) ∧
        ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) • raise q (lower q x) - lower q (raise q x)
          = cw (q⁻¹ ^ (2 : ℤ)) n • x) ∧
      cw (q⁻¹ ^ (2 : ℤ)) 0 = (0 : R) ∧
      ∀ n : ℤ, cw (q⁻¹ ^ (2 : ℤ)) (n + 1)
        = cw (q⁻¹ ^ (2 : ℤ)) n + (((q⁻¹ ^ (2 : ℤ)) ^ (n + 1) : Rˣ) : R)) ∧
    ((∀ (u φ ψ : R) (x y : OqSU2 R q), diracR q u φ ψ (x, y)
        = (φ • x + u • raise q y, u • lower q x + ψ • y)) ∧
      (∀ (u φ ψ : R) (x y : OqSU2 R q), diracR q u φ ψ (diracR q u φ ψ (x, y)) =
        (φ ^ 2 • x + u ^ 2 • raise q (lower q x), ψ ^ 2 • y + u ^ 2 • lower q (raise q y))
          + (u * (φ + ψ)) • ((raise q y, lower q x) : Spinor q)) ∧
      ∀ (u φ ψ : R) (m : ℤ),
        (∀ y ∈ F q (m - 1), (u * (φ + ψ)) • raise q y = 0) ↔ u * (φ + ψ) = 0) ∧
    ((∃ b : ℤ → R, IsCasimirCoeff q b) ∧
      ∀ (b : ℤ → R), IsCasimirCoeff q b → ∀ (n : ℤ) (x : OqSU2 R q), x ∈ F q n →
        casimir q b n x = ((q ^ n : Rˣ) : R) • lower q (raise q x) + b n • x ∧
        casimir q b (n + 2) (raise q x) = raise q (casimir q b n x) ∧
        casimir q b (n - 2) (lower q x) = lower q (casimir q b n x)) ∧
    ∀ (b : ℤ → R), IsCasimirCoeff q b → ∀ (u φ : R) (m : ℤ) (x y : OqSU2 R q),
      x ∈ F q (m + 1) → y ∈ F q (m - 1) →
      diracR q u φ (-φ) (diracR q u φ (-φ) (x, y)) =
        (u ^ 2 * ((q ^ (1 - m) : Rˣ) : R)) • (casimir q b (m + 1) x, casimir q b (m - 1) y)
          + (φ ^ 2 - u ^ 2 * ((q ^ (1 - m) : Rˣ) : R) * b (m - 1)) • ((x, y) : Spinor q) := by
  refine ⟨⟨fun n x hx => ⟨raise_shift q n hx, lower_shift q n hx, commutation q hx⟩, cw_zero _, cw_succ _⟩,
    ⟨fun _ _ _ _ _ => rfl, fun u φ ψ x y => ?_, fun u φ ψ m => mixing_zero_iff q m _⟩,
    ⟨exists_casimirCoeff q, fun b hb n x hx => ⟨rfl, casimir_raise q hb hx, casimir_lower q hb hx⟩⟩,
    fun b hb u φ m x y hx _ => weitzenbock q hb u φ m hx⟩
  rw [diracR_sq]
  simp only [Prod.smul_mk, Prod.mk_add_mk]
  ext <;> abel_nf

end QOU.QuantumGroup.SUq2Weitzenbock
