import MathlibExt.LinePlanes

/-!
# The five-term relation for the planes through five lines

Let `R` be a commutative ring with general position in the plane, `k` a `ℚ`-algebra, and `E` a free `R`-module of rank
`3`. For five lines `x_0, …, x_4` in general position in `E`, the four planes `x_i + x_j`, `j ≠ i`, through `x_i` have a
cross-ratio.

* `PlaneFiveTerm.lineClass_eq`, `PlaneFiveTerm.lineClass_eq_neg`: the class of the cross-ratio of four lines in a plane
  from the determinants of vectors on them.
* `PlaneFiveTerm.sum_planeClass`: the alternating sum over `i` of the classes of the cross-ratios is zero.
-/

open TensorProduct AlternatingChains Config Submodule Module LineConfiguration CrossRatioAlternating PlaneCrossRatio
  LinePlanes MathlibExt.PlaneConfiguration MathlibExt.BlochSuslinAndGoncharovB3
open scoped Pointwise

universe u

namespace PlaneFiveTerm

noncomputable section

section Lines

variable {R : Type u} [CommRing R]

/-- Vectors on lines in general position in a plane form bases. -/
theorem isBasis_of_mem {n : ℕ} {v : Fin n → Fin 2 → R} (h : (fun i => R ∙ v i) ∈ (lines R (Fin 2 → R) 2).S n)
    {i j : Fin n} (hij : i ≠ j) : IsBasis (v i) (v j) := by
  obtain ⟨w, hw, hb⟩ := exists_vectors h
  refine isBasis_of_sup ?_
  have hi : (R ∙ v i) = R ∙ w i := hw i
  have hj : (R ∙ v j) = R ∙ w j := hw j
  rw [hi, hj]
  exact PlaneCrossRatio.sup_eq_top (hb i j hij)

variable (k : Type u) [CommRing k]

/-- The class of the cross-ratio of four lines, from determinants. -/
theorem lineClass_eq {v : Fin 4 → Fin 2 → R} (hv : ∀ i j, i ≠ j → IsBasis (v i) (v j)) (a : AdmissibleUnit R)
    (ha : area (v 0) (v 3) * area (v 1) (v 2) = a.u * (area (v 0) (v 2) * area (v 1) (v 3))) :
    lineClass k (fun i => R ∙ v i) = 1 ⊗ₜ preBlochClass a := by
  have h := gen₄_of hv
  refine (lineClass_apply k hv).trans (congrArg (1 ⊗ₜ ·) ?_)
  rw [crossClass_apply h.ab h.ac h.ad h.bc h.bd h.cd]
  refine congrArg preBlochClass (AdmissibleUnit.ext_u ?_)
  change _ / _ = _
  exact div_eq_iff_eq_mul.2 (Units.ext ha)

variable [Algebra ℚ k] [HasGeneralPosition R]

/-- The class of the cross-ratio of four lines, from determinants, after a transposition. -/
theorem lineClass_eq_neg {v : Fin 4 → Fin 2 → R} (hv : ∀ i j, i ≠ j → IsBasis (v i) (v j)) (a : AdmissibleUnit R)
    (ha : area (v 2) (v 3) * area (v 1) (v 0) = a.u * (area (v 2) (v 0) * area (v 1) (v 3))) :
    lineClass k (fun i => R ∙ v i) = -((1 : k) ⊗ₜ preBlochClass a) := by
  let σ : Equiv.Perm (Fin 4) := Equiv.swap 0 2
  have h := lineClass_eq k (v := v ∘ σ) (fun i j hij => hv _ _ fun h => hij (σ.injective h)) a ha
  have e := (isCocycle_lineClass k).perm σ (fun i => R ∙ v i) (lines_mem (by norm_num) hv)
  rw [Equiv.Perm.sign_swap (by decide), Units.neg_smul, one_smul] at e
  rw [← h, ← neg_eq_iff_eq_neg]
  exact e.symm

end Lines

variable {R E : Type u} [CommRing R] [AddCommGroup E] [Module R E] (k : Type u) [CommRing k] [Algebra ℚ k]

section Projection

variable {x : Fin 5 → Submodule R E} (hx : x ∈ (lines R E 3).S 5) {v : Fin 5 → E} (hv : ∀ i, x i = R ∙ v i)

include hx hv in
theorem projection_mem (i : Fin 5) {p : E →ₗ[R] (Fin 2 → R)} (hp : Function.Surjective p)
    (hl : LinearMap.ker p = x i) : (fun j => R ∙ p (v (i.succAbove j))) ∈ (lines R (Fin 2 → R) 2).S 4 := by
  refine (congrArg (· ∈ (lines R (Fin 2 → R) 2).S 4) (funext fun j => ?_)).mp (map_mem hx i hp hl)
  rw [hv, map_span, Set.image_singleton]

include hx hv in
theorem planeClass_eq [HasGeneralPosition R] (i : Fin 5) {p : E →ₗ[R] (Fin 2 → R)} (hp : Function.Surjective p)
    (hl : LinearMap.ker p = x i) :
    planeClass k (x i) ((contraction R E).op (x i) ∘ x ∘ i.succAbove) =
      lineClass k (fun j => R ∙ p (v (i.succAbove j))) := by
  rw [← planeClass_apply k hp (projection_mem hx hv i hp hl), hl]
  refine congrArg (planeClass k (x i)) (funext fun j => (sup_eq_comap hl _).trans ?_)
  change comap p (map p (x (i.succAbove j))) = _
  rw [hv (i.succAbove j), map_span, Set.image_singleton]

end Projection

section Coordinates

variable (b : Basis (Fin 3) R E)

/-- The projection given by two linear forms. -/
def proj (f g : E →ₗ[R] R) : E →ₗ[R] (Fin 2 → R) := LinearMap.pi ![f, g]

theorem proj_apply (f g : E →ₗ[R] R) (v : E) : proj f g v = ![f v, g v] := funext fun i => by fin_cases i <;> rfl

theorem eq_sum (v : E) : v = b.coord 0 v • b 0 + b.coord 1 v • b 1 + b.coord 2 v • b 2 := by
  conv_lhs => rw [← b.sum_repr v, Fin.sum_univ_three]
  rfl

/-- A projection is surjective with a given kernel if there are such vectors. -/
theorem proj_spec {f g : E →ₗ[R] R} {u₀ u₁ v : E} (h₀ : f u₀ = 1) (h₀' : g u₀ = 0) (h₁ : f u₁ = 0) (h₁' : g u₁ = 1)
    (hf : f v = 0) (hg : g v = 0) (h : ∀ w, f w = 0 → g w = 0 → w ∈ R ∙ v) :
    Function.Surjective (proj f g) ∧ LinearMap.ker (proj f g) = R ∙ v := by
  refine ⟨fun y => ⟨y 0 • u₀ + y 1 • u₁, ?_⟩, le_antisymm (fun w hw => ?_) ?_⟩
  · rw [proj_apply]
    refine funext fun i => ?_
    fin_cases i
    · change f (y 0 • u₀ + y 1 • u₁) = y 0
      rw [map_add, map_smul, map_smul, h₀, h₁, smul_eq_mul, smul_eq_mul, mul_one, mul_zero, add_zero]
    · change g (y 0 • u₀ + y 1 • u₁) = y 1
      rw [map_add, map_smul, map_smul, h₀', h₁', smul_eq_mul, smul_eq_mul, mul_one, mul_zero, zero_add]
  · have hw' : proj f g w = 0 := hw
    rw [proj_apply] at hw'
    exact h w (congrFun hw' 0) (congrFun hw' 1)
  · rw [span_singleton_le_iff_mem]
    refine LinearMap.mem_ker.2 ?_
    rw [proj_apply, hf, hg]
    exact funext fun i => by fin_cases i <;> rfl

theorem coord_self (i j : Fin 3) : b.coord i (b j) = if j = i then 1 else 0 := by
  rw [Basis.coord_apply, Basis.repr_self, Finsupp.single_apply]

end Coordinates

variable [HasGeneralPosition R]

omit [HasGeneralPosition R] in
theorem five_term (p : RogersUnitPair R) : preBlochClass p.entry₁ - preBlochClass p.entry₂ + preBlochClass p.entry₃ -
    preBlochClass p.entry₄ + preBlochClass p.entry₅ = 0 :=
  (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure ⟨p, rfl⟩)

/-- The relation for a normalised configuration. -/
theorem sum_of_basis {x : Fin 5 → Submodule R E} (hx : x ∈ (lines R E 3).S 5) (b : Basis (Fin 3) R E) (w : E)
    (hw : b.coord 0 w = 1) (hv : ∀ i, x i = R ∙ (![b 0, b 1, b 2, b 0 + b 1 + b 2, w] : Fin 5 → E) i) :
    ∑ i : Fin 5, (-1 : k) ^ (i : ℕ) • planeClass k (x i) ((contraction R E).op (x i) ∘ x ∘ i.succAbove) = 0 := by
  let v : Fin 5 → E := ![b 0, b 1, b 2, b 0 + b 1 + b 2, w]
  let c (i : Fin 3) := b.coord i
  have c₀ : c 0 (b 0) = 1 ∧ c 0 (b 1) = 0 ∧ c 0 (b 2) = 0 := by simp [c]
  have c₁ : c 1 (b 0) = 0 ∧ c 1 (b 1) = 1 ∧ c 1 (b 2) = 0 := by simp [c]
  have c₂ : c 2 (b 0) = 0 ∧ c 2 (b 1) = 0 ∧ c 2 (b 2) = 1 := by simp [c]
  have hsum (u : E) : u = c 0 u • b 0 + c 1 u • b 1 + c 2 u • b 2 := eq_sum b u
  have hw₀ : c 0 w = 1 := hw
  -- the first three projections
  obtain ⟨s₀, k₀⟩ := proj_spec (f := c 1) (g := c 2) (v := b 0) c₁.2.1 c₂.2.1 c₁.2.2 c₂.2.2 c₁.1 c₂.1
    fun u h h' => by
      rw [hsum u, h, h', zero_smul, zero_smul, add_zero, add_zero]
      exact smul_mem _ _ (mem_span_singleton_self _)
  obtain ⟨s₁, k₁⟩ := proj_spec (f := c 0) (g := c 2) (v := b 1) c₀.1 c₂.1 c₀.2.2 c₂.2.2 c₀.2.1 c₂.2.1
    fun u h h' => by
      rw [hsum u, h, h', zero_smul, zero_smul, add_zero, zero_add]
      exact smul_mem _ _ (mem_span_singleton_self _)
  obtain ⟨s₂, k₂⟩ := proj_spec (f := c 0) (g := c 1) (v := b 2) c₀.1 c₁.1 c₀.2.1 c₁.2.1 c₀.2.2 c₁.2.2
    fun u h h' => by
      rw [hsum u, h, h', zero_smul, zero_smul, add_zero, zero_add]
      exact smul_mem _ _ (mem_span_singleton_self _)
  have B (i : Fin 5) {p : E →ₗ[R] (Fin 2 → R)} (hp : Function.Surjective p) (hl : LinearMap.ker p = x i) (j l : Fin 4)
      (hjl : j ≠ l) : IsBasis (p (v (i.succAbove j))) (p (v (i.succAbove l))) :=
    isBasis_of_mem (v := fun j => p (v (i.succAbove j))) (projection_mem hx hv i hp hl) hjl
  have b₀ := B 0 s₀ (k₀.trans (hv 0).symm)
  have b₁ := B 1 s₁ (k₁.trans (hv 1).symm)
  have b₂ := B 2 s₂ (k₂.trans (hv 2).symm)
  have hy : IsUnit (c 2 w) := by
    have h := b₀ 0 3 (by decide)
    change IsUnit (area (proj (c 1) (c 2) (b 1)) (proj (c 1) (c 2) w)) at h
    rw [proj_apply, proj_apply, c₁.2.1, c₂.2.1] at h
    simpa [area] using h
  have hx' : IsUnit (c 1 w) := by
    have h := b₀ 1 3 (by decide)
    change IsUnit (area (proj (c 1) (c 2) (b 2)) (proj (c 1) (c 2) w)) at h
    rw [proj_apply, proj_apply, c₁.2.2, c₂.2.2] at h
    simpa [area] using h
  have hσ₀ : c 0 (b 0 + b 1 + b 2) = 1 := by rw [map_add, map_add, c₀.1, c₀.2.1, c₀.2.2, add_zero, add_zero]
  have hσ₁ : c 1 (b 0 + b 1 + b 2) = 1 := by rw [map_add, map_add, c₁.1, c₁.2.1, c₁.2.2, add_zero, zero_add]
  have hσ₂ : c 2 (b 0 + b 1 + b 2) = 1 := by rw [map_add, map_add, c₂.1, c₂.2.1, c₂.2.2, add_zero, zero_add]
  have hxy : IsUnit (c 1 w - c 2 w) := by
    have h := (b₀ 2 3 (by decide)).neg
    change IsUnit (-area (proj (c 1) (c 2) (b 0 + b 1 + b 2)) (proj (c 1) (c 2) w)) at h
    rw [proj_apply, proj_apply, hσ₁, hσ₂] at h
    simpa [area] using h
  have h1y : IsUnit (1 - c 2 w) := by
    have h := (b₁ 2 3 (by decide)).neg
    change IsUnit (-area (proj (c 0) (c 2) (b 0 + b 1 + b 2)) (proj (c 0) (c 2) w)) at h
    rw [proj_apply, proj_apply, hσ₀, hσ₂, hw₀] at h
    simpa [area] using h
  have h1x : IsUnit (1 - c 1 w) := by
    have h := (b₂ 2 3 (by decide)).neg
    change IsUnit (-area (proj (c 0) (c 1) (b 0 + b 1 + b 2)) (proj (c 0) (c 1) w)) at h
    rw [proj_apply, proj_apply, hσ₀, hσ₁, hw₀] at h
    simpa [area] using h
  let q : RogersUnitPair R :=
    { x := hx'.unit, y := hy.unit, oneSubX := h1x.unit, oneSubY := h1y.unit, xSubY := hxy.unit
      val_oneSubX := rfl, val_oneSubY := rfl, val_xSubY := rfl }
  have hqx : (q.x : R) = c 1 w := rfl
  have hqy : (q.y : R) = c 2 w := rfl
  -- the last two projections
  obtain ⟨s₃, k₃⟩ := proj_spec (f := c 0 - c 2) (g := c 1 - c 2) (v := b 0 + b 1 + b 2) (u₀ := b 0) (u₁ := b 1)
    (by simp [c₀, c₂]) (by simp [c₁, c₂]) (by simp [c₀, c₂]) (by simp [c₁, c₂])
    (by rw [LinearMap.sub_apply, hσ₀, hσ₂, sub_self]) (by rw [LinearMap.sub_apply, hσ₁, hσ₂, sub_self]) fun u h h' => by
      rw [hsum u, sub_eq_zero.1 h, sub_eq_zero.1 h', ← smul_add, ← smul_add]
      exact smul_mem _ _ (mem_span_singleton_self _)
  have hyi : (q.y : R) * (q.y⁻¹ : Rˣ) = 1 := q.y.mul_inv
  obtain ⟨s₄, k₄⟩ := proj_spec (f := (q.y : R) • c 0 - c 2) (g := (q.y : R) • c 1 - (q.x : R) • c 2) (v := w)
    (u₀ := (q.y⁻¹ : Rˣ).val • b 0) (u₁ := (q.y⁻¹ : Rˣ).val • b 1)
    (by simp [c₀, c₂]) (by simp [c₁, c₂]) (by simp [c₀, c₂]) (by simp [c₁, c₂])
    (by rw [LinearMap.sub_apply, LinearMap.smul_apply, hw₀, hqy, smul_eq_mul, mul_one, sub_self])
    (by rw [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smul_apply, hqy, hqx, smul_eq_mul, smul_eq_mul,
          mul_comm, sub_self]) fun u h h' => by
      have h : (q.y : R) * c 0 u = c 2 u := sub_eq_zero.1 h
      have h' : (q.y : R) * c 1 u = q.x * c 2 u := sub_eq_zero.1 h'
      have e₀ : c 1 u = q.x * c 0 u := by
        have : (q.y⁻¹ : Rˣ).val * ((q.y : R) * c 1 u) = (q.y⁻¹ : Rˣ).val * (q.x * ((q.y : R) * c 0 u)) := by rw [h', h]
        rw [mul_left_comm (q.x : R), Units.inv_mul_cancel_left, Units.inv_mul_cancel_left] at this
        exact this
      have e : u = c 0 u • w := by
        conv_rhs => rw [hsum w, hw₀, ← hqx, ← hqy]
        conv_lhs => rw [hsum u, e₀, ← h]
        rw [smul_add, smul_add, smul_smul, smul_smul, smul_smul, mul_one, mul_comm (c 0 u), mul_comm (c 0 u)]
      rw [e]
      exact smul_mem _ _ (mem_span_singleton_self _)
  have b₃ := B 3 s₃ (k₃.trans (hv 3).symm)
  have b₄ := B 4 s₄ (k₄.trans (hv 4).symm)
  have hyx : ((q.y * q.x⁻¹ : Rˣ) : R) * q.x = q.y := by rw [Units.val_mul, Units.inv_mul_cancel_right]
  have E₀ : lineClass k (fun j => R ∙ proj (c 1) (c 2) (v ((0 : Fin 5).succAbove j))) = 1 ⊗ₜ preBlochClass q.entry₃ := by
    refine lineClass_eq k b₀ q.entry₃ ?_
    change area (proj (c 1) (c 2) (b 1)) (proj (c 1) (c 2) w) * area (proj (c 1) (c 2) (b 2)) (proj (c 1) (c 2) (b 0 + b 1 + b 2)) =
      ((q.y * q.x⁻¹ : Rˣ) : R) * (area (proj (c 1) (c 2) (b 1)) (proj (c 1) (c 2) (b 0 + b 1 + b 2)) *
        area (proj (c 1) (c 2) (b 2)) (proj (c 1) (c 2) w))
    simp only [proj_apply, c₁, c₂, hσ₁, hσ₂, ← hqx, ← hqy, area, Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination (norm := ring_nf) hyx
  have E₁ : lineClass k (fun j => R ∙ proj (c 0) (c 2) (v ((1 : Fin 5).succAbove j))) = 1 ⊗ₜ preBlochClass q.entry₂ := by
    refine lineClass_eq k b₁ q.entry₂ ?_
    change area (proj (c 0) (c 2) (b 0)) (proj (c 0) (c 2) w) * area (proj (c 0) (c 2) (b 2)) (proj (c 0) (c 2) (b 0 + b 1 + b 2)) =
      (q.y : R) * (area (proj (c 0) (c 2) (b 0)) (proj (c 0) (c 2) (b 0 + b 1 + b 2)) *
        area (proj (c 0) (c 2) (b 2)) (proj (c 0) (c 2) w))
    simp only [proj_apply, c₀, c₂, hσ₀, hσ₂, hw₀, ← hqy, area, Matrix.cons_val_zero, Matrix.cons_val_one]
    ring
  have E₂ : lineClass k (fun j => R ∙ proj (c 0) (c 1) (v ((2 : Fin 5).succAbove j))) = 1 ⊗ₜ preBlochClass q.entry₁ := by
    refine lineClass_eq k b₂ q.entry₁ ?_
    change area (proj (c 0) (c 1) (b 0)) (proj (c 0) (c 1) w) * area (proj (c 0) (c 1) (b 1)) (proj (c 0) (c 1) (b 0 + b 1 + b 2)) =
      (q.x : R) * (area (proj (c 0) (c 1) (b 0)) (proj (c 0) (c 1) (b 0 + b 1 + b 2)) *
        area (proj (c 0) (c 1) (b 1)) (proj (c 0) (c 1) w))
    simp only [proj_apply, c₀, c₁, hσ₀, hσ₁, hw₀, ← hqx, area, Matrix.cons_val_zero, Matrix.cons_val_one]
    ring
  have h₅ : ((q.oneSubX * q.oneSubY⁻¹ : Rˣ) : R) * (1 - q.y) = 1 - q.x := by
    rw [← q.val_oneSubY, ← q.val_oneSubX, Units.val_mul, Units.inv_mul_cancel_right]
  have h₄ : ((q.y * q.oneSubX * (q.x * q.oneSubY)⁻¹ : Rˣ) : R) * (q.x * (1 - q.y)) = q.y * (1 - q.x) := by
    rw [← q.val_oneSubY, ← q.val_oneSubX, ← Units.val_mul, ← Units.val_mul, ← Units.val_mul, inv_mul_cancel_right]
  have E₃ : lineClass k (fun j => R ∙ proj (c 0 - c 2) (c 1 - c 2) (v ((3 : Fin 5).succAbove j))) =
      -((1 : k) ⊗ₜ preBlochClass q.entry₅) := by
    refine lineClass_eq_neg k b₃ q.entry₅ ?_
    change area (proj (c 0 - c 2) (c 1 - c 2) (b 2)) (proj (c 0 - c 2) (c 1 - c 2) w) *
        area (proj (c 0 - c 2) (c 1 - c 2) (b 1)) (proj (c 0 - c 2) (c 1 - c 2) (b 0)) =
      ((q.oneSubX * q.oneSubY⁻¹ : Rˣ) : R) * (area (proj (c 0 - c 2) (c 1 - c 2) (b 2)) (proj (c 0 - c 2) (c 1 - c 2) (b 0)) *
        area (proj (c 0 - c 2) (c 1 - c 2) (b 1)) (proj (c 0 - c 2) (c 1 - c 2) w))
    generalize ((q.oneSubX * q.oneSubY⁻¹ : Rˣ) : R) = u at h₅ ⊢
    simp only [proj_apply, LinearMap.sub_apply, c₀, c₁, c₂, hw₀, ← hqx, ← hqy, area, Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination h₅
  have E₄ : lineClass k (fun j => R ∙ proj ((q.y : R) • c 0 - c 2) ((q.y : R) • c 1 - (q.x : R) • c 2)
      (v ((4 : Fin 5).succAbove j))) = -((1 : k) ⊗ₜ preBlochClass q.entry₄) := by
    refine lineClass_eq_neg k b₄ q.entry₄ ?_
    let p := proj ((q.y : R) • c 0 - c 2) ((q.y : R) • c 1 - (q.x : R) • c 2)
    change area (p (b 2)) (p (b 0 + b 1 + b 2)) * area (p (b 1)) (p (b 0)) =
      ((q.y * q.oneSubX * (q.x * q.oneSubY)⁻¹ : Rˣ) : R) * (area (p (b 2)) (p (b 0)) * area (p (b 1)) (p (b 0 + b 1 + b 2)))
    generalize ((q.y * q.oneSubX * (q.x * q.oneSubY)⁻¹ : Rˣ) : R) = u at h₄ ⊢
    simp only [p, proj_apply, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul, c₀, c₁, c₂, hσ₀, hσ₁, hσ₂, area,
      Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination -(q.y : R) ^ 2 * h₄
  rw [Fin.sum_univ_five, planeClass_eq k hx hv 0 s₀ (k₀.trans (hv 0).symm), planeClass_eq k hx hv 1 s₁ (k₁.trans (hv 1).symm),
    planeClass_eq k hx hv 2 s₂ (k₂.trans (hv 2).symm), planeClass_eq k hx hv 3 s₃ (k₃.trans (hv 3).symm),
    planeClass_eq k hx hv 4 s₄ (k₄.trans (hv 4).symm)]
  refine (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg (_ • ·) E₀)
    (congrArg (_ • ·) E₁)) (congrArg (_ • ·) E₂)) (congrArg (_ • ·) E₃)) (congrArg (_ • ·) E₄)).trans ?_
  have h := congrArg ((TensorProduct.mk ℤ k (PreBlochGroup₂ R) 1).toAddMonoidHom) (five_term q)
  rw [map_zero, map_add, map_sub, map_add, map_sub] at h
  refine Eq.trans ?_ h
  change (-1 : k) ^ 0 • _ + (-1 : k) ^ 1 • _ + (-1 : k) ^ 2 • _ + (-1 : k) ^ 3 • _ + (-1 : k) ^ 4 • _ =
    (1 : k) ⊗ₜ preBlochClass q.entry₁ - 1 ⊗ₜ preBlochClass q.entry₂ + 1 ⊗ₜ preBlochClass q.entry₃ -
      1 ⊗ₜ preBlochClass q.entry₄ + 1 ⊗ₜ preBlochClass q.entry₅
  simp only [pow_zero, pow_one, one_smul, neg_smul, show (-1 : k) ^ 2 = 1 by ring, show (-1 : k) ^ 3 = -1 by ring,
    show (-1 : k) ^ 4 = 1 by ring]
  abel

/-- **The five-term relation for the planes through five lines** in general position in a module of rank three. -/
theorem sum_planeClass {x : Fin 5 → Submodule R E} (hx : x ∈ (lines R E 3).S 5) :
    ∑ i : Fin 5, (-1 : k) ^ (i : ℕ) • planeClass k (x i) ((contraction R E).op (x i) ∘ x ∘ i.succAbove) = 0 := by
  have hx' := (lines R E 3).face_mem (Fin.last 4) hx
  obtain ⟨b, hb, hl⟩ := exists_basis_succ hx'
  obtain ⟨c, e, -, h⟩ := hx {4} (by rw [Finset.card_singleton]; norm_num)
  have h4 := h 4 (Finset.mem_singleton_self _)
  let w := c (e 4)
  obtain ⟨s₁, k₁⟩ := proj_spec (f := b.coord 0) (g := b.coord 2) (v := b 1) (u₀ := b 0) (u₁ := b 2)
    (by simp) (by simp) (by simp) (by simp) (by simp) (by simp) fun u h h' => by
      rw [eq_sum b u, h, h', zero_smul, zero_smul, add_zero, zero_add]
      exact smul_mem _ _ (mem_span_singleton_self _)
  let v : Fin 5 → E := ![b 0, b 1, b 2, b 0 + b 1 + b 2, w]
  have hv (i : Fin 5) : x i = R ∙ v i := by
    fin_cases i
    · exact hb 0
    · exact hb 1
    · exact hb 2
    · exact hl.trans (congrArg (R ∙ ·) (Fin.sum_univ_three _))
    · exact h4
  have hu : IsUnit (b.coord 0 w) := by
    have h := (isBasis_of_mem (v := fun j => proj (b.coord 0) (b.coord 2) (v ((1 : Fin 5).succAbove j)))
      (projection_mem hx hv 1 s₁ (k₁.trans (hv 1).symm)) (show (1 : Fin 4) ≠ 3 by decide)).neg
    change IsUnit (-area (proj (b.coord 0) (b.coord 2) (b 2)) (proj (b.coord 0) (b.coord 2) w)) at h
    rw [proj_apply, proj_apply] at h
    simpa [area] using h
  refine sum_of_basis k hx b ((hu.unit⁻¹ : Rˣ) • w) ?_ fun i => ?_
  · rw [Units.smul_def, map_smul, smul_eq_mul]
    exact hu.unit.inv_mul
  · fin_cases i
    · exact hv 0
    · exact hv 1
    · exact hv 2
    · exact hv 3
    · exact (hv 4).trans (span_singleton_group_smul_eq R _ _).symm

end

end PlaneFiveTerm
