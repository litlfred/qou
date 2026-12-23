import QOU.Transcendental.MathlibExt.StraightDegree.Scratch3

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory MathlibExt.OrderedConeCocycle MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine

/-- The Cramer coordinate `i` is the determinant with the `i`-th vector replaced. -/
theorem coord_eq_det {n : ℕ} (X : Fin (n + 1) → Fin (n + 1) → ℝ) (y : Fin (n + 1) → ℝ)
    (i : Fin (n + 1)) : coord X y i = (Matrix.of (Function.update X i y)).det := by
  have h : Matrix.of (Function.update X i y) = (Matrix.of X).updateRow i y := by
    ext a b
    by_cases h : a = i
    · subst h; simp [Matrix.updateRow_self]
    · simp [h]
  rw [h, coord, ← Matrix.cramer_transpose_apply, Matrix.cramer_eq_adjugate_mulVec,
    ← Matrix.adjugate_transpose, Matrix.mulVec_transpose]

theorem vertex_mem_cone {ι V : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup V] [Module ℝ V]
    (X : ι → V) (i : ι) : X i ∈ cone (K := ℝ) X :=
  ⟨1, one_pos, Pi.single i 1, fun j => by by_cases h : j = i <;> simp [Pi.single_apply, h], by
    rw [one_smul, Finset.sum_eq_single i] <;> simp +contextual⟩

/-- On the cone over a face, the coordinate of the opposite vertex vanishes. -/
theorem coord_face {n : ℕ} {X : Fin (n + 2) → Fin (n + 2) → ℝ} {y : Fin (n + 2) → ℝ}
    {j : Fin (n + 2)} (h : y ∈ cone (K := ℝ) (X ∘ j.succAbove)) : coord X y j = 0 := by
  rw [coord_eq_det]
  refine det_eq_zero_of_mem_cone (W := X ∘ j.succAbove) fun i => ?_
  rcases Fin.eq_self_or_eq_succAbove j i with rfl | ⟨a, rfl⟩
  · rw [Function.update_self]; exact h
  · rw [Function.update_of_ne (Fin.succAbove_ne j a)]
    exact vertex_mem_cone (X ∘ j.succAbove) a

variable {m : ℕ} {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) Y}

/-- The points where a simplex has degree `1`, off the hulls of its faces, form an open set. -/
theorem Geom.isOpen_inside (v : Fin (m + 2) → Y) :
    IsOpen {x | (∀ j : Fin (m + 2), x ∉ g.hull (v ∘ j.succAbove)) ∧ g.dg v x = 1} := by
  have : {x | (∀ j : Fin (m + 2), x ∉ g.hull (v ∘ j.succAbove)) ∧ g.dg v x = 1} =
      {x | 0 < (Matrix.of (g.L ∘ v)).det ∧
        ∀ i, 0 < (Matrix.of (g.L ∘ v)).det * coord (g.L ∘ v) (g.L x) i} := by
    ext x
    constructor
    · rintro ⟨hx, h1⟩
      have hin : g.L x ∈ cone (K := ℝ) (g.L ∘ v) := by
        by_contra hn
        rw [Geom.dg, deg_of_notMem hn] at h1
        exact zero_ne_one h1
      rw [Geom.dg, deg_of_mem hin] at h1
      have hD : 0 < (Matrix.of (g.L ∘ v)).det := by
        rcases lt_trichotomy 0 (Matrix.of (g.L ∘ v)).det with h | h | h
        · exact h
        · rw [← h] at h1; simp at h1
        · rw [sign_neg h] at h1; exact absurd h1 (by decide)
      exact ⟨hD, fun i => lt_of_le_of_ne ((mem_cone_iff hD.ne').1 hin i) fun h =>
        hx i (mem_cone_face hD.ne' hin ((mul_eq_zero.1 h.symm).resolve_left hD.ne'))⟩
    · rintro ⟨hD, h⟩
      refine ⟨fun j hj => (h j).ne' ?_, ?_⟩
      · rw [coord_face (X := g.L ∘ v) hj, mul_zero]
      · rw [Geom.dg, deg_of_mem ((mem_cone_iff hD.ne').2 fun i => (h i).le), sign_pos hD]; rfl
  rw [this]
  rw [setOf_and, setOf_forall]
  exact isOpen_const.inter <| isOpen_iInter_of_finite fun i => isOpen_lt continuous_const
    (continuous_const.mul ((continuous_coord _ i).comp g.ind.continuous))

theorem deg_ne_zero {n : ℕ} {X : Fin (n + 1) → Fin (n + 1) → ℝ} (hD : (Matrix.of X).det ≠ 0)
    {y : Fin (n + 1) → ℝ} (h : y ∈ cone (K := ℝ) X) : deg X y ≠ 0 := by
  rw [deg_of_mem h]
  rcases lt_or_gt_of_ne hD with h1 | h1
  · rw [sign_neg h1]; decide
  · rw [sign_pos h1]; decide

theorem Geom.Marks.det_ne_zero {M : Type} [TopologicalSpace M] {p : C(Y, M)} {y : M}
    {τ : C(Δ (m + 1), Y)} {x : Y} (H : g.Marks p y τ x) : (Matrix.of (g.L ∘ vts τ)).det ≠ 0 :=
  fun h => by
    have := H.pos
    rw [Geom.dg, deg_of_det_eq_zero h] at this
    exact zero_ne_one this

/-- A tuple is degenerate exactly when its degree vanishes everywhere. -/
theorem Geom.det_eq_zero_iff (v : Fin (m + 2) → Y) :
    (Matrix.of (g.L ∘ v)).det = 0 ↔ ∀ y, g.dg v y = 0 := by
  refine ⟨fun h y => by rw [Geom.dg, deg_of_det_eq_zero h]; rfl, fun h => ?_⟩
  by_contra hD
  have h0 := (deg_of_mem (vertex_mem_cone (g.L ∘ v) 0)).symm.trans (h (v 0))
  rcases lt_or_gt_of_ne hD with h1 | h1
  · rw [sign_neg h1] at h0; exact absurd h0 (by decide)
  · rw [sign_pos h1] at h0; exact absurd h0 (by decide)

variable [MeasurableSpace Y] {ν : Measure Y}

theorem Geom.Sym.det_eq_zero_iff {f : Y ≃ₜ Y} (hf : g.Sym ν f) (w : Fin (m + 2) → Y) :
    (Matrix.of (g.L ∘ (f ∘ w))).det = 0 ↔ (Matrix.of (g.L ∘ w)).det = 0 := by
  rw [Geom.det_eq_zero_iff, Geom.det_eq_zero_iff, f.surjective.forall]
  exact forall_congr' fun y => by rw [hf.2]

/-- **A symmetry maps the faces of a nondegenerate simplex to the faces of its image.** -/
theorem Geom.Sym.hull_face {f : Y ≃ₜ Y} (hf : g.Sym ν f) {v : Fin (m + 2) → Y}
    (hD : (Matrix.of (g.L ∘ v)).det ≠ 0) {j : Fin (m + 2)} {y : Y} (hy : y ∈ g.hull (v ∘ j.succAbove)) :
    f y ∈ g.hull ((f ∘ v) ∘ j.succAbove) := by
  have hD' : (Matrix.of (g.L ∘ (f ∘ v))).det ≠ 0 := (hf.det_eq_zero_iff v).not.2 hD
  have hin : f y ∈ g.hull (f ∘ v) := by
    by_contra hn
    have h1 : g.dg (f ∘ v) (f y) = 0 := deg_of_notMem hn
    rw [hf.2, Geom.dg, deg_of_mem (Geom.hull_face v j hy)] at h1
    rcases lt_or_gt_of_ne hD with h2 | h2
    · rw [sign_neg h2] at h1; exact absurd h1 (by decide)
    · rw [sign_pos h2] at h1; exact absurd h1 (by decide)
  have hu : ∀ (w : Fin (m + 2) → Y) (z : Y),
      Function.update (g.L ∘ w) j (g.L z) = g.L ∘ Function.update w j z := fun w z =>
    (Function.comp_update g.L w j z).symm
  have h2 : coord (g.L ∘ v) (g.L y) j = 0 := coord_face (X := g.L ∘ v) hy
  refine mem_cone_face hD' hin ?_
  rw [coord_eq_det, hu] at h2 ⊢
  rw [← Function.comp_update, hf.det_eq_zero_iff]
  exact h2

end MathlibExt.StraightDegree
