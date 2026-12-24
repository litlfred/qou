/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.SimplexShift.ShiftInjOn
import QOU.Transcendental.SimplexShift.ShiftSurjOn
import QOU.Transcendental.SimplexGluing.Space
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Shifts of a simplex: the homeomorphism

The overview is in `QOU.Transcendental.SimplexShift`.

Archimedean step: T3 `exists_shiftHomeo`
-/

set_option autoImplicit false

namespace QOU.Archimedean.SimplexShift

open Finset QOU.Core.SimplexGluing

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The shift by an antisymmetric matrix is a homeomorphism** of the points of the simplex with at least `c`
nonzero coordinates. -/
theorem exists_shiftHomeo (S : ι → ι → ℝ) (hS : ∀ u v, S v u = -S u v) (c : ℕ) :
    ∃ e : Point ι ℝ c ≃ₜ Point ι ℝ c, ∀ p v, (e p).coord v = shift S p.coord v := by
  have hcont : Continuous fun p : stdSimplex ℝ ι => (⟨shift S p.1, (shift_mem S p.2).2.1⟩ : stdSimplex ℝ ι) := by
    have hf : ∀ v, Continuous fun p : stdSimplex ℝ ι => p.1 v * factor S p.1 v := fun v => by
      have hv : ∀ v, Continuous fun p : stdSimplex ℝ ι => p.1 v := fun v =>
        (continuous_apply v).comp continuous_subtype_val
      exact (hv v).mul (Real.continuous_exp.comp (continuous_finset_sum _ fun u _ => continuous_const.mul (hv u)))
    refine Continuous.subtype_mk (continuous_pi fun v => ?_) _
    exact (hf v).div (continuous_finset_sum _ fun u _ => hf u) fun p => (shift_mem S p.2).1.ne'
  let F : stdSimplex ℝ ι ≃ₜ stdSimplex ℝ ι := Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _
    ⟨fun p p' h => Subtype.ext (shift_injOn S hS p.2 p'.2 (congrArg Subtype.val h)), fun q => by
      obtain ⟨p, hp, h⟩ := shift_surjOn S hS q.2
      exact ⟨⟨p, hp⟩, Subtype.ext h⟩⟩) hcont
  have hF : ∀ p v, (F p).1 v = shift S p.1 v := fun _ _ => rfl
  have hF0 : ∀ p v, (F p).1 v = 0 ↔ p.1 v = 0 := fun p v => (shift_mem S p.2).2.2 v
  let t : Point ι ℝ c → stdSimplex ℝ ι := fun p => ⟨p.coord, p.nonneg, p.sum_eq⟩
  have ht : Continuous t := Continuous.subtype_mk continuous_induced_dom _
  have hcard : ∀ x y : stdSimplex ℝ ι, (∀ v, x.1 v = 0 ↔ y.1 v = 0) →
      c ≤ (univ.filter fun v => y.1 v ≠ 0).card → c ≤ (univ.filter fun v => x.1 v ≠ 0).card := by
    intro x y h hy
    rwa [filter_congr fun v _ => not_congr (h v)]
  let mk : (x : stdSimplex ℝ ι) → c ≤ (univ.filter fun v => x.1 v ≠ 0).card → Point ι ℝ c := fun x h =>
    ⟨x.1, x.2.1, x.2.2, h⟩
  have h1 : ∀ p, c ≤ (univ.filter fun v => (F (t p)).1 v ≠ 0).card := fun p => hcard _ (t p) (hF0 _) p.card
  have h2 : ∀ p, c ≤ (univ.filter fun v => (F.symm (t p)).1 v ≠ 0).card := fun p =>
    hcard _ (t p) (fun v => by rw [← hF0, F.apply_symm_apply]) p.card
  refine ⟨
    { toFun := fun p => mk (F (t p)) (h1 p)
      invFun := fun p => mk (F.symm (t p)) (h2 p)
      left_inv := fun p => ?_
      right_inv := fun p => ?_
      continuous_toFun := continuous_induced_rng.2 (continuous_subtype_val.comp (F.continuous.comp ht))
      continuous_invFun := continuous_induced_rng.2 (continuous_subtype_val.comp (F.symm.continuous.comp ht)) },
    fun p v => hF (t p) v⟩
  · exact Point.ext (congrArg Subtype.val (F.symm_apply_apply (t p)))
  · exact Point.ext (congrArg Subtype.val (F.apply_symm_apply (t p)))

end QOU.Archimedean.SimplexShift
