import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ZerosFiniteEval2
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SurfaceRealisationDefs

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `exists_rep_surface`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 exists_rep_surface
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- **every element of the function field is a holomorphic unit off finitely many points**: for a
component `P` realised by `l, m` on a compact connected surface, every unit `x = p/q` of the function
field is represented, on the complement of `S ∪ T` for every `T` containing the zeros of `p(l, m)` and
`q(l, m)`, by the nowhere zero holomorphic function `p(l, m)/q(l, m)` -/
theorem exists_rep_surface {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] [T2Space M]
    [ConnectedSpace M] [CompactSpace M] [DecidableEq M] {S : Finset M} {lT mT : M → ℂ}
    {P : Ideal (MvPolynomial (Fin 2) ℂ)} [P.IsPrime]
    (hlm : ∀ y, MeromorphicAt (inChart y lT) (chartPoint y))
    (hmm : ∀ y, MeromorphicAt (inChart y mT) (chartPoint y))
    (hld : ∀ y ∉ S, DifferentiableAt ℂ (inChart y lT) (chartPoint y))
    (hmd : ∀ y ∉ S, DifferentiableAt ℂ (inChart y mT) (chartPoint y))
    (hgen : ∀ p ∉ P, ∃ y ∉ S, MvPolynomial.eval ![lT y, mT y] p ≠ 0)
    (x : (FractionRing (MvPolynomial (Fin 2) ℂ ⧸ P))ˣ) :
    ∃ T0 : Finset M, ∀ T, T0 ≤ T → ∃ u ∈ HoloUnits (complOf (S ∪ T)),
      QOU.Core.MilnorK.RepF P (evOn lT mT (complOf (S ∪ T))) x u := by
  obtain ⟨a, b, hb, hx⟩ := IsFractionRing.div_surjective (A := MvPolynomial (Fin 2) ℂ ⧸ P)
    (x : FractionRing (MvPolynomial (Fin 2) ℂ ⧸ P))
  obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective a
  obtain ⟨q, rfl⟩ := Ideal.Quotient.mk_surjective b
  have hq : q ∉ P := fun h => nonZeroDivisors.ne_zero hb (Ideal.Quotient.eq_zero_iff_mem.2 h)
  have hp : p ∉ P := fun h => x.ne_zero (by
    rw [← hx, Ideal.Quotient.eq_zero_iff_mem.2 h, map_zero, zero_div])
  have fin : ∀ r, r ∉ P → {y | MvPolynomial.eval ![lT y, mT y] r = 0}.Finite := fun r hr => by
    obtain ⟨y0, hy0, hne⟩ := hgen r hr
    exact zeros_finite_eval2 hlm hmm hld hmd r y0 hy0 hne
  refine ⟨(fin p hp).toFinset ∪ (fin q hq).toFinset, fun T hT => ?_⟩
  have notS : ∀ y : complOf (S ∪ T), (y : M) ∉ S := fun y h => y.2 (Finset.mem_union_left _ h)
  have nz : ∀ r (hr : r ∉ P), (fin r hr).toFinset ≤ T → ∀ y : complOf (S ∪ T),
      MvPolynomial.eval ![lT y, mT y] r ≠ 0 :=
    fun r hr hsub y h0 => y.2 (Finset.mem_union_right _ (hsub ((Set.Finite.mem_toFinset _).2 h0)))
  have hp0 := nz p hp (Finset.union_subset_left hT)
  have hq0 := nz q hq (Finset.union_subset_right hT)
  have hdiff : ∀ r (y : complOf (S ∪ T)),
      DifferentiableAt ℂ (inChart (y : M) fun z => MvPolynomial.eval ![lT z, mT z] r) (chartPoint (y : M)) :=
    fun r y => differentiableAt_eval2 r (hld y (notS y)) (hmd y (notS y))
  let u := holoUnit (U := complOf (S ∪ T)) (fun z => MvPolynomial.eval ![lT z, mT z] p / MvPolynomial.eval ![lT z, mT z] q)
    (fun y => div_ne_zero (hp0 y) (hq0 y)) fun y => by
      refine (hdiff p y).div (hdiff q y) ?_
      change MvPolynomial.eval ![lT ((chartAt ℂ (y : M)).symm (chartAt ℂ (y : M) y)),
        mT ((chartAt ℂ (y : M)).symm (chartAt ℂ (y : M) y))] q ≠ 0
      rw [(chartAt ℂ (y : M)).left_inv (mem_chart_source ℂ _)]; exact hq0 y
  exact ⟨u.1, u.2, p, q, hq, hx.symm, fun y => ⟨hq0 y, div_mul_cancel₀ _ (hq0 y)⟩⟩

end QOU.MassTheory.LiWangRegulatorPeriods
