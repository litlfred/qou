import QOU.Transcendental.MathlibExt.SingularLoops.ArcSurjective

/-!
# SingularLoops: `arc_trans`

* `midPoint`: the parameter for the triangle of a product of two loops.
* `arc_trans`

Archimedean step: T3 `arc_trans`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

/-- The parameter for the triangle of a product of two loops. -/
noncomputable def midPoint : C(simplex.{u} 2, I) := ⟨fun t => ⟨t.down.1 0 + t.down.1 1 / 2, by positivity, by
    have h : ∑ i : Fin 3, t.down.1 i = 1 := t.down.2
    rw [Fin.sum_univ_three] at h
    have h : (t.down.1 0 : ℝ) + t.down.1 1 + t.down.1 2 = 1 := by exact_mod_cast h
    linarith [NNReal.coe_nonneg (t.down.1 1), NNReal.coe_nonneg (t.down.1 2)]⟩,
  Continuous.subtype_mk ((NNReal.continuous_coe.comp (continuous_coord _)).add
    ((NNReal.continuous_coe.comp (continuous_coord _)).div_const 2)) _⟩

theorem arc_trans (p q : Path z z) : Sphere.IsProd (arc p) (arc q) (arc (q.trans p)) := by
  refine ⟨mkSing ((q.trans p).toContinuousMap.comp midPoint), fun j => sing_ext fun t => ?_⟩
  have e := coord_one_dim t
  have c (i : Fin 3) (l : Fin 2) (k : Fin 3) (h : i.succAbove l = k) :
      (push (SimplexCategory.δ i) t).down.1 k = t.down.1 l := h ▸ push_δ_succAbove i t l
  have c₀ := NNReal.coe_nonneg (t.down.1 0)
  have c₁ := NNReal.coe_nonneg (t.down.1 1)
  change (q.trans p) (midPoint (push (SimplexCategory.δ j) t)) = _
  fin_cases j
  · have h : (midPoint (push (SimplexCategory.δ (0 : Fin 3)) t) : ℝ) = t.down.1 0 / 2 := by
      change ((push (SimplexCategory.δ (0 : Fin 3)) t).down.1 0 : ℝ) +
        (push (SimplexCategory.δ (0 : Fin 3)) t).down.1 1 / 2 = _
      rw [push_δ_self, c 0 0 1 rfl, NNReal.coe_zero, zero_add]
    refine (Path.trans_apply q p _).trans ((dif_pos (by change (midPoint (push (SimplexCategory.δ (0 : Fin 3)) t) : ℝ) ≤ _; rw [h]; linarith)).trans
      (congrArg q (Subtype.ext ?_)))
    change 2 * (midPoint (push (SimplexCategory.δ (0 : Fin 3)) t) : ℝ) = t.down.1 0
    rw [h]; ring
  · refine congrArg (q.trans p) (Subtype.ext ?_)
    change ((push (SimplexCategory.δ (1 : Fin 3)) t).down.1 0 : ℝ) +
      (push (SimplexCategory.δ (1 : Fin 3)) t).down.1 1 / 2 = t.down.1 0
    rw [push_δ_self, c 1 0 0 rfl, NNReal.coe_zero, zero_div, add_zero]
  · have h : (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ) =
        t.down.1 0 + t.down.1 1 / 2 := by
      change ((push (SimplexCategory.δ (2 : Fin 3)) t).down.1 0 : ℝ) +
        (push (SimplexCategory.δ (2 : Fin 3)) t).down.1 1 / 2 = _
      rw [c 2 0 0 rfl, c 2 1 1 rfl]
    by_cases h' : (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ) ≤ 1 / 2
    · have e₀ : (t.down.1 0 : ℝ) = 0 := by rw [h] at h'; linarith
      refine (Path.trans_apply q p _).trans ((dif_pos h').trans ?_)
      have a₁ : (⟨2 * (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ),
          (unitInterval.mul_pos_mem_iff zero_lt_two).2 ⟨(midPoint (push (SimplexCategory.δ (2 : Fin 3)) t)).2.1, h'⟩⟩ : I) = 1 :=
        Subtype.ext (by change 2 * (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ) = 1; rw [h]; linarith)
      refine (congrArg q a₁).trans (q.target.trans ?_)
      exact (path_boundary p t 0 (Subtype.ext e₀)).symm
    · refine (Path.trans_apply q p _).trans ((dif_neg h').trans (congrArg p (Subtype.ext ?_)))
      change 2 * (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ) - 1 = t.down.1 0
      rw [h]; linarith

end TopCat
