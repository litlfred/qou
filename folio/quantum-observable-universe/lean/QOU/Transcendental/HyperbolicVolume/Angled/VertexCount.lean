import QOU.Transcendental.HyperbolicVolume.Angled.FlatLink

/-!
# The number of vertices of a flat surface

The angles of a flat surface add up to `2π` at every vertex and to `π` in every triangle, so the
functions with one value at each vertex have dimension a sixth of the number of corners.

Archimedean step: T3 finrank_vertexFns
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled.FlatLink

open Module

theorem finrank_vertexFns {D : Type*} (F : FlatLink D) [Fintype D] [DecidableEq D] :
    6 * finrank ℂ F.vertexFns = Fintype.card D := by
  have h := F.vertex_count (p := fun d => (F.p d : ℂ)) (w := ((2 * Real.pi : ℝ) : ℂ)) fun e => by
    rw [← Complex.ofReal_sum, F.angle]
  have hs : 3 * ∑ e, F.p e = Fintype.card D * Real.pi := by
    have e1 := F.rot_bijective.sum_comp F.p
    have e2 := F.rot_bijective.sum_comp fun d => F.p (F.rot d)
    have : ∑ e, (F.p e + F.p (F.rot e) + F.p (F.rot (F.rot e))) = Fintype.card D * Real.pi := by
      simp [F.p_sum]
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, e2, e1] at this
    linarith
  have hr : 2 * Real.pi * (finrank ℂ F.vertexFns : ℝ) = ∑ e, F.p e := by
    beta_reduce at h
    exact_mod_cast h
  have : (6 * finrank ℂ F.vertexFns : ℝ) = Fintype.card D :=
    mul_right_cancel₀ Real.pi_ne_zero (by linarith)
  exact_mod_cast this

end QOU.HyperbolicVolume.Angled.FlatLink
