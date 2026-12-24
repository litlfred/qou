import QOU.Transcendental.MathlibExt.SingularKan

/-!
# PathFibration: `exists_path_lift`

* `pathSpace`: the space of the paths that start at `y`.
* `endpoint`: the end point of a path.
* `constPath`: the constant path.
* `exists_path_lift`: **Lifting of a simplex in `Y` with given lifts of all faces but one.**

Archimedean step: T3 `exists_path_lift`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

/-- The space of the paths that start at `y`. -/
abbrev pathSpace : TopCat.{u} := of {γ : C(I, Y) // γ 0 = y}

/-- The end point of a path. -/
def endpoint : pathSpace Y y ⟶ Y :=
  ofHom ⟨fun γ => γ.1 1, (continuous_eval_const (1 : I)).comp continuous_subtype_val⟩

/-- The constant path. -/
def constPath : pathSpace Y y := ⟨.const _ y, rfl⟩

variable {Y y}

/-- **Lifting of a simplex in `Y` with given lifts of all faces but one.** -/
theorem exists_path_lift (k : Fin (n + 2)) (w : C(simplex.{u} (n + 1), Y))
    (g : C(simplex.{u} (n + 1), pathSpace Y y))
    (hg : ∀ i, i ≠ k → ∀ t, (g (push (SimplexCategory.δ i) t)).1 1 = w (push (SimplexCategory.δ i) t)) :
    ∃ L : C(simplex.{u} (n + 1), pathSpace Y y), (∀ z, (L z).1 1 = w z) ∧
      ∀ i, i ≠ k → ∀ t, L (push (SimplexCategory.δ i) t) = g (push (SimplexCategory.δ i) t) := by
  let d (z : simplex.{u} (n + 1)) : ℝ≥0 := hornDist k z
  have hd : Continuous d := continuous_hornDist k
  let time (w : simplex.{u} (n + 1) × I) : ℝ≥0 := (1 + d w.1) * ⟨w.2, w.2.2.1⟩
  have ht : Continuous time := (continuous_const.add (hd.comp continuous_fst)).mul
    (Continuous.subtype_mk (continuous_subtype_val.comp continuous_snd) _)
  have hs : Continuous fun w : simplex.{u} (n + 1) × I => slide k w.1 (d w.1) :=
    (continuous_slide k).comp (continuous_fst.prodMk (hd.comp continuous_fst))
  let G : simplex.{u} (n + 1) × I → Y := fun v => if time v ≤ 1 then
    (g (slide k v.1 (d v.1))).1 (Set.projIcc 0 1 zero_le_one (time v : ℝ))
    else w (slide k v.1 (d v.1 - (time v - 1)))
  have end_eq (z : simplex.{u} (n + 1)) : (g (slide k z (d z))).1 1 = w (slide k z (d z)) := by
    obtain ⟨i, hi, h⟩ := slide_mem k z (le_refl (hornDist k z))
    have := hg i hi (dropCoord i ⟨_, h⟩)
    rwa [push_dropCoord] at this
  have hG : Continuous G := by
    refine Continuous.if_le ?_ ?_ ht continuous_const fun v hv => ?_
    · exact ContinuousEval.continuous_eval.comp ((continuous_subtype_val.comp (g.continuous.comp hs)).prodMk
        ((continuous_projIcc (h := zero_le_one' ℝ)).comp (NNReal.continuous_coe.comp ht)))
    · exact w.continuous.comp ((continuous_slide k).comp (continuous_fst.prodMk
        ((hd.comp continuous_fst).sub (ht.sub continuous_const))))
    · rw [hv, tsub_self, tsub_zero, ← end_eq]
      exact congrArg _ (Set.projIcc_right (h := zero_le_one))
  let L := (⟨G, hG⟩ : C(simplex.{u} (n + 1) × I, Y)).curry
  have hL (z) (t : I) : L z t = G (z, t) := rfl
  have t₀ (z) : time (z, 0) = 0 := mul_zero _
  have t₁ (z) : time (z, 1) = 1 + d z := mul_one _
  have L₀ (z) : L z 0 = y := by
    rw [hL]
    simp only [G]
    rw [t₀, if_pos zero_le_one]
    refine Eq.trans (congrArg _ ?_) (g (slide k z (d z))).2
    exact Set.projIcc_left (h := zero_le_one)
  refine ⟨⟨fun z => ⟨L z, L₀ z⟩, Continuous.subtype_mk L.continuous _⟩, fun z => ?_, fun i hi t => ?_⟩
  · change G (z, 1) = _
    simp only [G]
    rw [t₁]
    split_ifs with h
    · have h0 : d z = 0 := by simpa using h
      rw [h0, add_zero]
      refine Eq.trans (congrArg _ (Set.projIcc_right (h := zero_le_one))) ?_
      have := end_eq z
      rw [h0, slide_zero] at this
      rw [slide_zero]; exact this
    · rw [add_tsub_cancel_left, tsub_self, slide_zero]
  · have h0 : d (push (SimplexCategory.δ i) t) = 0 := hornDist_eq_zero k hi (push_δ_self i t)
    refine Subtype.ext (ContinuousMap.ext fun s => ?_)
    change G (push (SimplexCategory.δ i) t, s) = (g (push (SimplexCategory.δ i) t)).1 s
    have hs : time (push (SimplexCategory.δ i) t, s) = ⟨s, s.2.1⟩ := by
      simp only [time]; rw [h0, add_zero, one_mul]
    simp only [G]
    rw [hs, if_pos (show (⟨s, s.2.1⟩ : ℝ≥0) ≤ 1 from s.2.2), h0, slide_zero]
    exact congrArg _ (Set.projIcc_of_mem zero_le_one s.2)

end TopCat
