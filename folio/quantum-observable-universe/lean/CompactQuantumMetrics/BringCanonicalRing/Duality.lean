import CompactQuantumMetrics.BringCanonicalRing.Tower

/-!
# Gorenstein duality for the canonical ring of Bring's curve

`equivTower` identifies `BringRing k` with the splitting algebra over `k[u, v]`, and `topForm` is
the coefficient of `x₀² x₁`. `perfectForm_topForm`: every `k[u, v]`-linear form on the ring is
`s ↦ topForm (r s)` for exactly one `r`. Over any commutative ring `k`.
-/

namespace QOU.BringCanonicalRing

open MvPolynomial

variable (k : Type*) [CommRing k]

/-- The structure map `k[u, v] → BringRing k`, `u ↦ x₃`, `v ↦ x₄`. -/
noncomputable def param : Param k →ₐ[k] BringRing k := aeval ![coord k 3, coord k 4]

@[simp] theorem param_zero : param k (X 0) = coord k 3 := by simp [param]

@[simp] theorem param_one : param k (X 1) = coord k 4 := by simp [param]

/-- The images of `x₀`, `x₁`, `u`, `v` in the splitting algebra. -/
noncomputable def towerCoord : Fin 5 → Tower k :=
  ![ι₂ _ _ (r₀ _ _), r₁ _ _, -(ι₂ _ _ (r₀ _ _) + r₁ _ _ + towerMap k (X 0) + towerMap k (X 1)),
    towerMap k (X 0), towerMap k (X 1)]

theorem tower_quadric : r₁ (A := Param k) (X 0) (X 1) ^ 2 +
    (ι₂ _ _ (r₀ _ _) + (towerMap k (X 0) + towerMap k (X 1))) * r₁ (A := Param k) (X 0) (X 1) +
    (ι₂ _ _ (r₀ _ _) ^ 2 + (towerMap k (X 0) + towerMap k (X 1)) * ι₂ _ _ (r₀ _ _) +
      (towerMap k (X 0) ^ 2 + towerMap k (X 0) * towerMap k (X 1) + towerMap k (X 1) ^ 2)) = 0 := by
  have h := r₁_rel (A := Param k) (X 0) (X 1)
  simp only [map_add, map_mul, map_pow] at h
  exact h

theorem tower_cubic : ι₂ (A := Param k) (X 0) (X 1) (r₀ _ _) ^ 3 +
    (towerMap k (X 0) + towerMap k (X 1)) * ι₂ _ _ (r₀ _ _) ^ 2 +
    (towerMap k (X 0) ^ 2 + towerMap k (X 0) * towerMap k (X 1) + towerMap k (X 1) ^ 2) *
      ι₂ _ _ (r₀ _ _) +
    (towerMap k (X 0) ^ 3 + towerMap k (X 0) ^ 2 * towerMap k (X 1) +
      towerMap k (X 0) * towerMap k (X 1) ^ 2 + towerMap k (X 1) ^ 3) = 0 := by
  have h := congrArg (ι₂ _ _) (r₀_rel (A := Param k) (X 0) (X 1))
  simp only [map_add, map_mul, map_pow, map_zero] at h
  exact h

/-- The map from the canonical ring to the splitting algebra. -/
noncomputable def toTower : BringRing k →ₐ[k] Tower k :=
  lift (towerCoord k)
    (by simp only [towerCoord, Matrix.cons_val]; ring)
    (by
      have h := tower_quadric k
      simp only [towerCoord, Matrix.cons_val]
      linear_combination -h)
    (by
      have h := tower_quadric k
      have h' := tower_cubic k
      simp only [towerCoord, Matrix.cons_val]
      linear_combination h' - (ι₂ _ _ (r₀ _ _) + towerMap k (X 0) + towerMap k (X 1)) * h)

variable {k} in
/-- The image of the cubic relation in the canonical ring. -/
theorem coord_cubic : coord k 0 ^ 3 + (coord k 3 + coord k 4) * coord k 0 ^ 2 +
    (coord k 3 ^ 2 + coord k 3 * coord k 4 + coord k 4 ^ 2) * coord k 0 +
    (coord k 3 ^ 3 + coord k 3 ^ 2 * coord k 4 + coord k 3 * coord k 4 ^ 2 + coord k 4 ^ 3) =
      0 := by
  have h1 := rel_one (k := k)
  have h2 := rel_two (k := k)
  have h3 := rel_three (k := k)
  generalize coord k 0 = a at *
  generalize coord k 1 = b at *
  generalize coord k 2 = c at *
  generalize coord k 3 = u at *
  generalize coord k 4 = v at *
  linear_combination (a ^ 2 + b ^ 2 + u ^ 2 + v ^ 2 + a * b + a * u + a * v + b * u + b * v + u * v
    - b * (a + b + u + v)) * h1 - (a + u + v) * h2 + h3

variable {k} in
/-- The image of the quadratic relation in the canonical ring. -/
theorem coord_quadric : coord k 1 ^ 2 + (coord k 0 + (coord k 3 + coord k 4)) * coord k 1 +
    (coord k 0 ^ 2 + (coord k 3 + coord k 4) * coord k 0 +
      (coord k 3 ^ 2 + coord k 3 * coord k 4 + coord k 4 ^ 2)) = 0 := by
  have h1 := rel_one (k := k)
  have h2 := rel_two (k := k)
  linear_combination (coord k 0 + coord k 1 + coord k 3 + coord k 4) * h1 - h2

/-- The map of the first step to the canonical ring. -/
noncomputable def ofStep₁ : Step₁ (A := Param k) (X 0) (X 1) →+* BringRing k :=
  AdjoinRoot.lift (param k).toRingHom (coord k 0) (by
    have h := coord_cubic (k := k)
    rw [cubic]
    simp only [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_X_pow,
      Polynomial.eval₂_X, Polynomial.eval₂_C]
    simpa using h)

theorem ofStep₁_ι (a : Param k) : ofStep₁ k (ι₁ _ _ a) = param k a := AdjoinRoot.lift_of _

theorem ofStep₁_r₀ : ofStep₁ k (r₀ _ _) = coord k 0 := AdjoinRoot.lift_root _

/-- The map of the splitting algebra to the canonical ring. -/
noncomputable def ofTower : Tower k →+* BringRing k :=
  AdjoinRoot.lift (ofStep₁ k) (coord k 1) (by
    have h := coord_quadric (k := k)
    rw [quadratic]
    simp only [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_X_pow,
      Polynomial.eval₂_X, Polynomial.eval₂_C]
    simpa [ofStep₁_ι, ofStep₁_r₀] using h)

theorem ofTower_ι₂ (a) : ofTower k (ι₂ _ _ a) = ofStep₁ k a := AdjoinRoot.lift_of _

theorem ofTower_r₁ : ofTower k (r₁ _ _) = coord k 1 := AdjoinRoot.lift_root _

theorem ofTower_towerMap (a : Param k) : ofTower k (towerMap k a) = param k a := by
  rw [towerMap, RingHom.comp_apply, ofTower_ι₂, ofStep₁_ι]

theorem toTower_param (a : Param k) : toTower k (param k a) = towerMap k a := by
  have : (toTower k).comp (param k) =
      { towerMap k with commutes' := fun _ => rfl } :=
    MvPolynomial.algHom_ext fun i => by
      fin_cases i
      · change toTower k (param k (X 0)) = towerMap k (X 0)
        rw [param_zero]; exact lift_coord _ _ _ _ 3
      · change toTower k (param k (X 1)) = towerMap k (X 1)
        rw [param_one]; exact lift_coord _ _ _ _ 4
  exact DFunLike.congr_fun this a

theorem toTower_zero : toTower k (coord k 0) = ι₂ _ _ (r₀ _ _) := lift_coord _ _ _ _ 0

theorem toTower_one : toTower k (coord k 1) = r₁ _ _ := lift_coord _ _ _ _ 1

theorem ofTower_toTower (x : BringRing k) : ofTower k (toTower k x) = x := by
  let f : BringRing k →ₐ[k] BringRing k :=
    { (ofTower k).comp (toTower k).toRingHom with
      commutes' := fun c => by
        change ofTower k (toTower k (algebraMap k _ c)) = _
        rw [AlgHom.commutes]
        exact (ofTower_towerMap k (C c)).trans ((param k).commutes c) }
  have h2 : coord k 2 = -(coord k 0 + coord k 1 + coord k 3 + coord k 4) := by
    linear_combination rel_one (k := k)
  have h : f = AlgHom.id k _ := hom_ext fun i => by
    change ofTower k (toTower k (coord k i)) = coord k i
    rw [toTower, lift_coord]
    fin_cases i
    · exact (ofTower_ι₂ k _).trans (ofStep₁_r₀ k)
    · exact ofTower_r₁ k
    · change ofTower k (-(ι₂ _ _ (r₀ _ _) + r₁ _ _ + towerMap k (X 0) + towerMap k (X 1))) =
        coord k 2
      rw [map_neg, map_add, map_add, map_add, ofTower_ι₂, ofStep₁_r₀, ofTower_r₁,
        ofTower_towerMap, ofTower_towerMap, param_zero, param_one, h2]
    · exact (ofTower_towerMap k _).trans (param_zero k)
    · exact (ofTower_towerMap k _).trans (param_one k)
  exact DFunLike.congr_fun h x

theorem toTower_ofStep₁ (a : Step₁ (A := Param k) (X 0) (X 1)) :
    toTower k (ofStep₁ k a) = ι₂ _ _ a := by
  have : (toTower k).toRingHom.comp (ofStep₁ k) = ι₂ _ _ := by
    refine Ideal.Quotient.ringHom_ext (Polynomial.ringHom_ext (fun a => ?_) ?_)
    · change toTower k (ofStep₁ k (ι₁ _ _ a)) = towerMap k a
      rw [ofStep₁_ι, toTower_param]
    · change toTower k (ofStep₁ k (r₀ _ _)) = ι₂ _ _ (r₀ _ _)
      rw [ofStep₁_r₀, toTower_zero]
  exact DFunLike.congr_fun this a

theorem toTower_ofTower (x : Tower k) : toTower k (ofTower k x) = x := by
  have : (toTower k).toRingHom.comp (ofTower k) = RingHom.id _ := by
    refine Ideal.Quotient.ringHom_ext (Polynomial.ringHom_ext (fun a => ?_) ?_)
    · change toTower k (ofTower k (ι₂ _ _ a)) = ι₂ _ _ a
      rw [ofTower_ι₂, toTower_ofStep₁]
    · change toTower k (ofTower k (r₁ _ _)) = r₁ _ _
      rw [ofTower_r₁, toTower_one]
  exact DFunLike.congr_fun this x

/-- The canonical ring of Bring's curve is the splitting algebra over `k[u, v]`. -/
noncomputable def equivTower : BringRing k ≃+* Tower k where
  toFun := toTower k
  invFun := ofTower k
  left_inv := ofTower_toTower k
  right_inv := toTower_ofTower k
  map_mul' := map_mul _
  map_add' := map_add _

/-- The coefficient of `x₀² x₁` in the basis `x₀ⁱ x₁ʲ` over `k[u, v]`. -/
noncomputable def topForm : BringRing k →+ Param k :=
  ((top₁ _ _).comp (top₂ _ _)).comp (toTower k).toRingHom.toAddMonoidHom

/-- **Every `k[u, v]`-linear form on the canonical ring is `s ↦ topForm (r s)` for exactly one
`r`.** -/
theorem perfectForm_topForm : PerfectForm (param k).toRingHom (topForm k) := by
  have h := (perfectForm_top (A := Param k) (X 0) (X 1)).ofEquiv (equivTower k).symm
  have e : (((equivTower k).symm : Tower k →+* BringRing k).comp
      ((ι₂ _ _).comp (ι₁ _ _))) = (param k).toRingHom := RingHom.ext fun a =>
    ofTower_towerMap k a
  rw [e] at h
  exact h

end QOU.BringCanonicalRing
