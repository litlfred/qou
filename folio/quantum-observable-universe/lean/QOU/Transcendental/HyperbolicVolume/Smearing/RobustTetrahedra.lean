import QOU.Transcendental.HyperbolicVolume.Smearing.Reflection
import QOU.Transcendental.HyperbolicVolume.Smearing.Action
import QOU.Transcendental.HyperbolicVolume.Smearing.RegularVolume
import QOU.Transcendental.HyperbolicVolume.Smearing.RegularPoints
import QOU.Transcendental.MathlibExt.Smearing.InsideIdeal
import QOU.Transcendental.MathlibExt.Smearing.RobustVolume
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.FinHull

/-!
# The volume of hyperbolic tetrahedra has robust values up to `v₃`

The regular ideal tetrahedron with vertices `0, 1, -w, w - 1` in `ℂ`, where `w² = w - 1`, has
volume `v₃ = Cl₂(π/3)`. The points `(b, s)` of `H³` over its vertices `b` tend to them as `s → 0`, and
so do all points within a fixed distance `C` of them, at the same rate: these are within `2 s cosh C`
of `b` in the coordinates of the upper half space (`near`).

Complex conjugation exchanges the vertices `-w` and `w - 1` and fixes `0` and `1`. So the tetrahedron
on the points `(b, s)` and the one with its last two vertices exchanged are mirror images, and have
congruent faces under `SL₂(ℂ)` (`exists_smulH_conjH`). By `Geom.robust` the signed volume has robust
values up to `v₃` (`robust_svol`).

Archimedean step: T3 robust_svol
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex Set Filter Topology MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree
  MathlibExt.OrderedConeCocycle MathlibExt.Smearing

/-- **The volume of tetrahedra has robust values up to `v₃`.** -/
theorem robust_svol : Robust SL2 (Hyperbolic.geom.svol H3.vol univ)
    (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  let w : ℂ := ωReg
  have hw : w ^ 2 = w - 1 := by
    have hs : ((Real.sqrt 3 : ℝ) : ℂ) ^ 2 = 3 := by
      rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
    show ωReg ^ 2 = ωReg - 1
    rw [ω_eq]; push_cast
    linear_combination (1 / 4 : ℂ) * hs * I ^ 2 + (3 / 4 : ℂ) * I_sq
  have he : 0 < det4 (regE w) := by
    rw [det4_regE hw]; exact mul_pos three_pos ω_im
  have hV : ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) ≤
      H3.vol (Hyperbolic.geom.inside (regE w)) := by
    rw [← vol_regV hw]
    refine (measure_mono ?_).trans
      (Hyperbolic.geom.measure_cone_le_inside Hyperbolic.nullPlanes he.ne')
    rintro p ⟨μ, hμ, h⟩
    refine ⟨1, one_pos, μ, hμ, (one_smul ℝ _).trans (h.trans ?_)⟩
    simp only [regE, Complex.normSq_eq_norm_sq]; rfl
  have hc : ∀ (s : ℝ) (hs : 0 < s) (i : Fin 4),
      conjH (regP w s hs i) = regP w s hs (Equiv.swap 2 3 i) :=
    fun s hs i => H3.ext (conj_regV hw i) rfl
  refine Hyperbolic.geom.robust (n := 2) Hyperbolic.finHull he hV
    (by rw [← blochD_ω_eq_Cl_2]; exact blochD_ω_pos)
    (σ := Equiv.swap 2 3) (Equiv.Perm.sign_swap (by decide)) fun C U hU => ?_
  obtain ⟨s, hs, h⟩ := exists_regP w C hU
  refine ⟨regP w s hs, fun i => ?_, h⟩
  obtain ⟨g, hg⟩ := exists_smulH_conjH fun j => conjH (regP w s hs (i.succAbove j))
  refine ⟨g, fun j => ?_⟩
  have h1 := hg j
  have h2 : conjH (conjH (regP w s hs (i.succAbove j))) = regP w s hs (i.succAbove j) :=
    H3.ext (Complex.conj_conj _) rfl
  rw [h2, hc] at h1
  exact h1

end QOU.HyperbolicVolume
