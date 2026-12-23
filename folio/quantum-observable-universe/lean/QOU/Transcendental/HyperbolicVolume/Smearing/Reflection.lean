/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.HyperbolicVolume.Moebius
import QOU.Core.HyperbolicVolume.Reflection

/-!
# Three points of `H³` and their mirror images are congruent

Let `p ↦ p̄` be the reflection `(z, t) ↦ (z̄, t)` of `H³`. For any three points `p₀, p₁, p₂` there is
an element of `SL₂(ℂ)` that moves `p̄ⱼ` to `pⱼ` for all `j` (`exists_smulH_conjH`). So a simplex and
its mirror image have congruent faces, under orientation-preserving isometries.

**Why.** In the Hermitian model the points are matrices `X` with `det X > 0`. Three of them are
orthogonal, for the form `det`, to a Hermitian matrix `N ≠ 0`, and `det N < 0`, as a vector
orthogonal to a timelike one is spacelike. The reflection in `N` fixes them, and it is the
composition of `X ↦ X̄ = Xᵗ` with an element of `SL₂(ℂ)`: if `X ⟂ N` then
`X · (-det N) = N adj(X) N = (N J) Xᵗ (N J)*` with `J = (0 1; -1 0)`, by Cayley and Hamilton. The
matrix `i N J / √(-det N)` has determinant `1`
(`QOU.Core.HyperbolicVolume.Reflection`).

Archimedean step: T3 exists_smulH_conjH
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex QOU.FluidDynamics

/-- The reflection `(z, t) ↦ (z̄, t)`. -/
def conjH (p : H3) : H3 := ⟨starRingEnd ℂ p.z, p.t, p.pos⟩

/-- **Three points and their mirror images are congruent under `SL₂(ℂ)`.** -/
theorem exists_smulH_conjH (q : Fin 3 → H3) :
    ∃ g : SL2, ∀ j, smulH g (conjH (q j)) = q j := by
  -- a Hermitian matrix orthogonal to the three points
  obtain ⟨n, hn, hk⟩ := exists_lin_kill (Y := Fin.cons 0 (liftH ∘ q))
    (det4.map_coord_zero (0 : Fin 4) rfl)
  have hq : ∀ j, n 0 * (‖(q j).z‖ ^ 2 + (q j).t ^ 2) + n 1 * (q j).z.re + n 2 * (q j).z.im + n 3 = 0 :=
    fun j => by simpa [lin, liftH] using hk j.succ
  set a := 2 * n 3 with ha
  set c := 2 * n 0 with hc
  have horth : ∀ j, c * (‖(q j).z‖ ^ 2 + (q j).t ^ 2) + a =
      2 * (-n 1 * (q j).z.re + -n 2 * (q j).z.im) := fun j => by
    rw [ha, hc]; linear_combination 2 * hq j
  have hneg : 0 < (-n 1) ^ 2 + (-n 2) ^ 2 - a * c := by
    refine sub_pos.2 (spacelike_of_orthogonal (A := ‖(q 0).z‖ ^ 2 + (q 0).t ^ 2) ?_ (horth 0) ?_)
    · rw [Complex.sq_norm, Complex.normSq_apply]; nlinarith [(q 0).pos]
    · rintro ⟨h1, h2, h3, h4⟩
      refine hn (funext fun i => ?_)
      fin_cases i <;> simp <;> linarith
  set s := (Real.sqrt ((-n 1) ^ 2 + (-n 2) ^ 2 - a * c))⁻¹ with hs
  have hs1 : s ^ 2 * ((-n 1) ^ 2 + (-n 2) ^ 2 - a * c) = 1 := by
    rw [hs, inv_pow, Real.sq_sqrt hneg.le, inv_mul_cancel₀ hneg.ne']
  let g : SL2 := mkSL _ _ _ _ (by simpa only [detE, reflE, e00_ofE, e01_ofE, e10_ofE, e11_ofE] using det_reflE hs1)
  refine ⟨g, fun j => ?_⟩
  obtain ⟨r, -, hr⟩ := liftH_smulH g (conjH (q j))
  have e1 : liftH (conjH (q j)) =
      (‖(q j).z‖ ^ 2 + (q j).t ^ 2, ((q j).z.re : ℂ) - (q j).z.im * I, 1) := by
    refine Prod.ext ?_ (Prod.ext ?_ rfl)
    · simp [liftH, conjH]
    · apply Complex.ext <;> simp [liftH, conjH]
  have e2 : liftH (q j) = (‖(q j).z‖ ^ 2 + (q j).t ^ 2, ((q j).z.re : ℂ) + (q j).z.im * I, 1) := by
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    exact (Complex.re_add_im _).symm
  rw [e1, show ent g = reflE a c (-n 1) (-n 2) s from ent_mkSL _ _ _ _ _, hermAct_reflE hs1 (horth j), ← e2] at hr
  exact eq_of_liftH_ray hr (one_smul ℝ _).symm

end QOU.HyperbolicVolume
