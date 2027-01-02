import QOU.Transcendental.MassTheory.KohnoAssembly.TwoKappa
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboHecke
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.AlgebraicCard

/-!
# A generic value of `q`

The algebraic numbers are countable, so some `q = e^t` with `t ≥ 0` is transcendental. For such a `q`
the ring map `ℤ[T, T⁻¹] → ℂ`, `T ↦ q`, is injective.

Archimedean step: T1 exists_generic
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.KohnoAssembly LaurentPolynomial

/-- **There is a generic `q = e^t`, `t ≥ 0`.** -/
lemma exists_generic : ∃ t : ℝ, 0 ≤ t ∧ ∃ q : ℂˣ, (q : ℂ) = qOf t ∧
    Function.Injective (eval₂ (Int.castRingHom ℂ) q) := by
  obtain ⟨x, hx, hx'⟩ : ∃ x ∈ Set.Ioi (1 : ℝ), ¬ IsAlgebraic ℤ x := by
    by_contra h
    push Not at h
    have := (Algebraic.countable ℤ ℝ).mono (fun x hx => h x hx : Set.Ioi (1 : ℝ) ⊆ _)
    exact absurd (Cardinal.mk_Ioi_real 1 ▸ this.le_aleph0) (not_le.mpr Cardinal.aleph0_lt_continuum)
  have hx0 : 0 < x := one_pos.trans hx
  have hq : qOf (Real.log x) = (x : ℂ) := by
    rw [qOf, two_kappa, ← Complex.ofReal_exp, Real.exp_log hx0]
  refine ⟨Real.log x, Real.log_nonneg (le_of_lt hx),
    Units.mk0 (x : ℂ) (by exact_mod_cast hx0.ne'), hq.symm, ?_⟩
  set q : ℂˣ := Units.mk0 (x : ℂ) (by exact_mod_cast hx0.ne')
  rw [injective_iff_map_eq_zero]
  intro P hP
  obtain ⟨n, p, hp⟩ := P.exists_T_pow
  have h1 : Polynomial.eval₂ (Int.castRingHom ℂ) (x : ℂ) p = 0 := by
    have := congrArg (eval₂ (Int.castRingHom ℂ) q) hp
    rw [eval₂_toLaurent, map_mul, hP, zero_mul] at this
    exact this
  have h2 : p = 0 := by
    by_contra h0
    refine hx' ((isAlgebraic_algebraMap_iff (A := ℂ) Complex.ofReal_injective).mp ⟨p, h0, ?_⟩)
    exact h1
  rw [h2, map_zero] at hp
  have h3 : P = P * T n * T (-n) := by rw [mul_assoc, ← T_add, add_neg_cancel, T_zero, mul_one]
  rw [h3, ← hp, zero_mul]

end QOU.Mass.RootHalfTurn
