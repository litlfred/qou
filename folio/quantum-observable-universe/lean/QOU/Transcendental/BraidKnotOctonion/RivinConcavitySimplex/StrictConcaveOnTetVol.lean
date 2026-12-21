import QOU.Transcendental.BraidKnotOctonion.RivinConcavitySimplex
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.MathlibExt.StrictConcaveOnSegments
import ToricConicOpt.ConcaveOnSum

/-!
# `RivinConcavitySimplex`, step 2 of 3: `strictConcaveOn_tetVol`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavitySimplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strictConcaveOn_tetVol
-/


namespace QOU.Knot.Rivin

open Real Set QOU.MathlibExt
open _root_.MathlibExt


/-- **RIVIN CONCAVITY FOR ONE IDEAL TETRAHEDRON, on the simplex.**

`Λ(α) + Λ(β) + Λ(γ)` is strictly concave on `{α, β, γ > 0, α + β + γ = π}`.

This is the statement `strictConcaveOn_tetVolLine`'s docstring claims to be equivalent
to; here it is derived from it, by `strictConcaveOn_of_segments`. -/
theorem strictConcaveOn_tetVol : StrictConcaveOn ℝ tetAngleSimplex tetVol := by
  refine strictConcaveOn_of_segments convex_tetAngleSimplex ?_
  rintro x ⟨hx1, hx2, hx3, hxs⟩ y ⟨hy1, hy2, hy3, hys⟩ hxy
  set u := y.1 - x.1 with hu
  set v := y.2.1 - x.2.1 with hv
  set w := y.2.2 - x.2.2 with hw
  -- The direction is tangent to the constraint for free: both endpoints sum to `π`.
  have htan : u + v + w = 0 := by rw [hu, hv, hw]; linarith
  -- Non-degeneracy: `u = v = 0` forces `w = 0` by `htan`, hence `y = x`.
  have hne : ¬(u = 0 ∧ v = 0) := by
    rintro ⟨hu0, hv0⟩
    have hw0 : w = 0 := by linarith
    refine hxy (Prod.ext ?_ (Prod.ext ?_ ?_)) <;> simp only [hu, hv, hw] at hu0 hv0 hw0 <;>
      linarith
  -- The restriction to the segment IS `tetVolLine`.
  have hfun : (fun t : ℝ => tetVol (x + t • (y - x)))
      = tetVolLine x.1 x.2.1 x.2.2 u v w := by
    funext t
    simp only [tetVol, tetVolLine, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      Prod.fst_sub, Prod.snd_sub, smul_eq_mul, hu, hv, hw]
  rw [hfun]
  -- `[0,1]` sits inside the line's admissible domain: each angle stays a convex
  -- combination of two positive angles.
  refine (strictConcaveOn_tetVolLine hxs htan hne).subset ?_ (convex_Icc 0 1)
  rintro t ⟨ht0, ht1⟩
  have pos : ∀ p q : ℝ, 0 < p → 0 < q → 0 < p + t * (q - p) := by
    intro p q hp hq
    have : p + t * (q - p) = (1 - t) * p + t * q := by ring
    rw [this]
    rcases eq_or_lt_of_le ht1 with h | h
    · rw [h]; simpa using hq
    · exact add_pos_of_pos_of_nonneg (mul_pos (by linarith) hp) (mul_nonneg ht0 hq.le)
  exact ⟨pos _ _ hx1 hy1, pos _ _ hx2 hy2, pos _ _ hx3 hy3⟩

/-! ## From one tetrahedron to a triangulation -/

/-- The total volume of an ideal triangulation with `n` tetrahedra, as a function of the
tuple of angle triples. -/
noncomputable def totalVol {n : ℕ} (θ : Fin n → ℝ × ℝ × ℝ) : ℝ :=
  ∑ i, tetVol (θ i)


end QOU.Knot.Rivin
