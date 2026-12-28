import QOU.MassTheory.BraidThreeSL2ZKernel

/-!

* `W`: the group with two generators and one relator that SnapPy gives for the Whitehead link complement (L5a1);
  that this is the fundamental group of the complement is computed there, not proved here.
* `mer`, `lon`: the meridian and longitude of one component, in SnapPy's framing. They commute (`mer_lon`).
* `filledEquiv`: killing `mer⁻¹ lon` gives the braid group on three strands, the group of the trefoil.
* `filledEquiv_mer`: the meridian, which is the class of the filled curve because `mer = lon` there, goes to
  `σ₀ σ₁⁻¹`, with no factor from the centre.
* `edge_patterns`, `no_alternating_edge`: at an edge of a tiling by regular ideal tetrahedra (60 degrees) and octahedra
  (90 degrees) there are 6 and 0, 3 and 2, or 0 and 4 of them. Never equally many, as FCC has.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.WhiteheadFillingPhoton

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing

section words
variable {G : Type*} [Group G] (a b : G)

/-- SnapPy's relator `abbbaabABBBAAB` of the Whitehead link group. -/
def relator : G := a * b * b * b * a * a * b * a⁻¹ * b⁻¹ * b⁻¹ * b⁻¹ * a⁻¹ * a⁻¹ * b⁻¹
/-- The meridian `bab` of one component. -/
def mer : G := b * a * b
/-- The longitude `baBAABab` of the same component. -/
def lon : G := b * a * b⁻¹ * a⁻¹ * a⁻¹ * b⁻¹ * a * b

theorem map_relator {H : Type*} [Group H] (f : G →* H) : f (relator a b) = relator (f a) (f b) := by simp [relator]
theorem map_mer {H : Type*} [Group H] (f : G →* H) : f (mer a b) = mer (f a) (f b) := by simp [mer]
theorem map_lon {H : Type*} [Group H] (f : G →* H) : f (lon a b) = lon (f a) (f b) := by simp [lon]

/-- The filling relation says `a = b a² b`. -/
theorem mer_eq_lon_iff : mer a b = lon a b ↔ a = b * a * a * b := by
  constructor
  · intro h
    have h1 : b⁻¹ * (mer a b) * b⁻¹ * a⁻¹ * b * a * a * b = b⁻¹ * (lon a b) * b⁻¹ * a⁻¹ * b * a * a * b := by rw [h]
    have h2 : b⁻¹ * (mer a b) * b⁻¹ * a⁻¹ * b * a * a * b = b * a * a * b := by simp only [mer]; group
    have h3 : b⁻¹ * (lon a b) * b⁻¹ * a⁻¹ * b * a * a * b = a := by simp only [lon]; group
    rw [h2, h3] at h1
    exact h1.symm
  · intro h
    have h1 : b⁻¹ * a⁻¹ * a⁻¹ * b⁻¹ = a⁻¹ := by
      have := congrArg (·⁻¹) h
      simpa [mul_assoc] using this.symm
    calc mer a b = b * a * (a⁻¹) * a * b := by simp only [mer]; group
      _ = b * a * (b⁻¹ * a⁻¹ * a⁻¹ * b⁻¹) * a * b := by rw [h1]
      _ = lon a b := by simp only [lon]; group
end words

/-- The group of the Whitehead link complement, in SnapPy's presentation. -/
abbrev W : Type := PresentedGroup ({relator (FreeGroup.of 0) (FreeGroup.of 1)} : Set (FreeGroup (Fin 2)))

/-- In `W` the chosen meridian and longitude commute. -/
theorem mer_lon : Commute (mer (PresentedGroup.of 0 : W) (PresentedGroup.of 1)) (lon (PresentedGroup.of 0) (PresentedGroup.of 1)) := by
  set a : W := PresentedGroup.of 0
  set b : W := PresentedGroup.of 1
  have h : relator a b = 1 := by
    have := PresentedGroup.one_of_mem (rels := ({relator (FreeGroup.of 0) (FreeGroup.of 1)} : Set (FreeGroup (Fin 2)))) rfl
    rwa [map_relator] at this
  have key : mer a b * lon a b * (mer a b)⁻¹ * (lon a b)⁻¹ = 1 := by
    have e : mer a b * lon a b * (mer a b)⁻¹ * (lon a b)⁻¹ =
        (b * a * b⁻¹ * a⁻¹ * a⁻¹ * b⁻¹) * (relator a b)⁻¹ * (b * a * b⁻¹ * a⁻¹ * a⁻¹ * b⁻¹)⁻¹ := by
      simp [mer, lon, relator, mul_assoc]
    rw [e, h]; group
  exact mul_inv_eq_iff_eq_mul.1 (mul_inv_eq_one.1 key)

/-- The filled group: the relator, and `mer = lon`. -/
def filledRels : Set (FreeGroup (Fin 2)) :=
  {relator (FreeGroup.of 0) (FreeGroup.of 1), (mer (FreeGroup.of 0) (FreeGroup.of 1))⁻¹ * lon (FreeGroup.of 0) (FreeGroup.of 1)}
abbrev Filled : Type := PresentedGroup filledRels

theorem braid : (σ 0 : BraidGroup 2) * σ 1 * σ 0 = σ 1 * σ 0 * σ 1 := braid_rel

/-- The images of the two generators. -/
def img : Fin 2 → BraidGroup 2 := ![σ 1 * σ 0, (σ 1)⁻¹]

theorem img_mer : mer (img 0) (img 1) = σ 0 * (σ 1)⁻¹ := by simp [mer, img]

theorem img_fill : img 0 = img 1 * img 0 * img 0 * img 1 := by
  have h := braid
  simp only [img, Matrix.cons_val_zero, Matrix.cons_val_one]
  calc σ 1 * σ 0 = σ 1 * σ 0 * σ 1 * (σ 1)⁻¹ := by group
    _ = σ 0 * σ 1 * σ 0 * (σ 1)⁻¹ := by rw [h]
    _ = (σ 1)⁻¹ * (σ 1 * σ 0) * (σ 1 * σ 0) * (σ 1)⁻¹ := by group

theorem relator_eq_one {G : Type*} [Group G] {a b : G} (h : a = b * a * a * b) : relator a b = 1 := by
  have f : a⁻¹ * b * a * a * b = 1 := by
    calc a⁻¹ * b * a * a * b = a⁻¹ * (b * a * a * b) := by group
      _ = 1 := by rw [← h, inv_mul_cancel]
  calc relator a b = (a * b * b * a) * (a⁻¹ * b * a * a * b) * (a * b * b * a)⁻¹ *
        (a * (a⁻¹ * b * a * a * b)⁻¹ * a⁻¹) := by simp only [relator]; group
    _ = 1 := by rw [f]; group

theorem img_rels : ∀ r ∈ filledRels, FreeGroup.lift img r = 1 := by
  rintro r (rfl | rfl)
  · rw [map_relator]; simpa using relator_eq_one img_fill
  · rw [map_mul, map_inv, map_mer, map_lon, inv_mul_eq_one]
    simpa using (mer_eq_lon_iff _ _).2 img_fill

/-- The map from the filled group to the braid group. -/
def toBraid : Filled →* BraidGroup 2 := PresentedGroup.toGroup img_rels

theorem toBraid_of (i : Fin 2) : toBraid (PresentedGroup.of i) = img i := PresentedGroup.toGroup.of img_rels

/-- In the filled group `a = b a² b`. -/
theorem filled_fill : (PresentedGroup.of 0 : Filled) =
    PresentedGroup.of 1 * PresentedGroup.of 0 * PresentedGroup.of 0 * PresentedGroup.of 1 := by
  rw [← mer_eq_lon_iff, ← inv_mul_eq_one]
  have := PresentedGroup.one_of_mem (rels := filledRels) (Or.inr rfl)
  rwa [map_mul, map_inv, map_mer, map_lon] at this

/-- The images of `σ₀` and `σ₁` in the filled group. -/
def back : Fin 2 → Filled := ![PresentedGroup.of 1 * PresentedGroup.of 0, (PresentedGroup.of 1)⁻¹]

theorem back_rels : ∀ r ∈ braidRelators 2, FreeGroup.lift back r = 1 := by
  rintro r (⟨i, j, hij, -⟩ | ⟨i, hi, rfl⟩)
  · omega
  · obtain rfl : i = 0 := by ext; simp; omega
    have h := filled_fill
    have e : (⟨((0 : Fin 2) : ℕ) + 1, hi⟩ : Fin 2) = 1 := rfl
    simp only [e, map_mul, map_inv, FreeGroup.lift_apply_of, back, Matrix.cons_val_zero, Matrix.cons_val_one]
    rw [mul_inv_eq_one]
    generalize (PresentedGroup.of 0 : Filled) = a at h ⊢
    generalize (PresentedGroup.of 1 : Filled) = b at h ⊢
    calc b * a * b⁻¹ * (b * a) = b * a * a * b * b⁻¹ := by group
      _ = a * b⁻¹ := by rw [← h]
      _ = b⁻¹ * (b * a) * b⁻¹ := by group

/-- The map from the braid group to the filled group. -/
def ofBraid : BraidGroup 2 →* Filled := PresentedGroup.toGroup back_rels

theorem ofBraid_σ (i : Fin 2) : ofBraid (σ i) = back i := PresentedGroup.toGroup.of back_rels

/-- Filling one side of the Whitehead link along `mer⁻¹ lon` gives the braid group on three strands. -/
def filledEquiv : Filled ≃* BraidGroup 2 :=
  MonoidHom.toMulEquiv toBraid ofBraid
    (by
      refine PresentedGroup.ext fun i => ?_
      fin_cases i
      · simp [toBraid_of, img, ofBraid_σ, back]
      · simp [toBraid_of, img, ofBraid_σ, back])
    (by
      refine PresentedGroup.ext (rels := braidRelators 2) fun i => ?_
      change toBraid (ofBraid (σ i)) = σ i
      rw [ofBraid_σ]
      fin_cases i
      · simp [back, toBraid_of, img]
      · simp [back, toBraid_of, img])

/-- The filled curve is the photon letter `σ₀ σ₁⁻¹`, exactly. -/
theorem filledEquiv_mer :
    filledEquiv (mer (PresentedGroup.of 0) (PresentedGroup.of 1)) = σ 0 * (σ 1)⁻¹ := by
  simp only [filledEquiv, MonoidHom.toMulEquiv_apply]
  rw [map_mer, toBraid_of, toBraid_of, img_mer]

/-- Regular ideal tetrahedra (60 degrees) and octahedra (90 degrees) round one edge. -/
theorem edge_patterns {t o : ℕ} : 60 * t + 90 * o = 360 ↔ (t = 6 ∧ o = 0) ∨ (t = 3 ∧ o = 2) ∨ (t = 0 ∧ o = 4) := by
  omega

/-- They never alternate round an edge, as the cells of FCC do. -/
theorem no_alternating_edge (n : ℕ) : 60 * n + 90 * n ≠ 360 := by omega

end QOU.MassTheory.WhiteheadFillingPhoton
