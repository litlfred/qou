import QOU.Transcendental.MathlibExt.EquivariantDecomposition.CasimirFormApply

/-!
# The decomposition of forms with values in an orthogonal representation, step 2 of 3: `smoothForm_apply`

The overview is in `QOU.Transcendental.MathlibExt.EquivariantDecomposition`.

Archimedean step: T3 `EquivariantDecomposition.smoothForm_apply`
-/

namespace MathlibExt.EquivariantDecomposition

open Set Function MeasureTheory Filter UnitsMeasurable RingInverseSupport SmoothVectors EquivariantForms
open scoped ContDiff Topology InnerProductSpace TensorProduct

variable {A H E β : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [AddCommGroup E]
  [Module ℝ E] [Fintype β] {b : Module.Basis β ℝ E} {n : ℕ} {U : Subgroup Aˣ}
  {a : U → E →ₗ[ℝ] E}

variable [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}

/-- A weight that is smooth with compact support in the units and invariant under conjugation. -/
structure Weight (U : Subgroup Aˣ) where
  /-- The function. -/
  f : A → ℝ
  /-- The support. -/
  K : Set A
  contDiff : ContDiff ℝ ∞ f
  isCompact : IsCompact K
  subset : K ⊆ {x | IsUnit x}
  eq_zero : ∀ x, x ∉ K → f x = 0
  conj_apply : ∀ k ∈ U, ∀ x : A, f (k * x * ↑k⁻¹) = f x

/-- The weight of the adjoint. -/
noncomputable def Weight.adj (w : Weight U) : Weight U where
  f x := w.f (Ring.inverse x)
  K := Ring.inverse '' w.K
  contDiff := contDiff_comp_inverse w.contDiff w.isCompact w.subset w.eq_zero
  isCompact := isCompact_inverse w.isCompact w.subset
  subset := inverse_subset w.subset
  eq_zero _ hx := comp_inverse_eq_zero w.eq_zero w.subset hx
  conj_apply k hk x := by
    by_cases hx : IsUnit x
    · obtain ⟨g, rfl⟩ := hx
      rw [← Units.val_mul, ← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev,
        mul_inv_rev, inv_inv, ← mul_assoc, Units.val_mul, Units.val_mul]
      exact w.conj_apply k hk _
    · have h : ¬ IsUnit ((k : A) * x * ↑k⁻¹) := by
        rwa [Units.isUnit_mul_units, Units.isUnit_units_mul]
      rw [Ring.inverse_non_unit x hx, Ring.inverse_non_unit _ h]

variable [FiniteDimensional ℝ A] [CompleteSpace H] [IsFiniteMeasureOnCompacts l]
  [l.IsMulLeftInvariant]

/-- The mean with a weight, as a linear map. -/
noncomputable def smoothingMap (l : Measure Aˣ) [IsFiniteMeasureOnCompacts l]
    (hπc : ∀ v, Continuous fun g => π g v) (w : Weight U) : H →ₗ[ℝ] H where
  toFun := smoothing π l w.f
  map_add' v v' := by
    have h (v : H) := integrable_smul_apply (l := l) hπc v w.contDiff.continuous w.isCompact
      w.subset w.eq_zero
    refine Eq.trans ?_ (integral_add (h v) (h v'))
    exact integral_congr_ae (Eventually.of_forall fun g => by
      change w.f g • π g (v + v') = _
      rw [map_add, smul_add])
  map_smul' c v := by
    refine Eq.trans ?_ (integral_smul c _)
    exact integral_congr_ae (Eventually.of_forall fun g => by
      change w.f g • π g (c • v) = _
      rw [map_smul, smul_comm])

/-- The smoothing of a form. -/
noncomputable def smoothForm [l.IsMulRightInvariant] (hπc : ∀ v, Continuous fun g => π g v)
    (w : Weight U) (F : Forms π b n a) : smooth π b n a :=
  ⟨⟨WithLp.toLp 2 fun x => smoothing π l w.f (F.1 x),
    comp_mem_forms (b := b) (a := a) (u := fun k : U => π k) (W := ⊤) (F := F)
      (smoothingMap l hπc w ∘ₗ (⊤ : Submodule ℝ H).subtype)
      (fun _ _ _ => Submodule.mem_top) (fun k v => (smoothing_apply_comm hπc w.contDiff.continuous
        w.isCompact w.subset w.eq_zero (w.conj_apply k k.2) v.1).symm)
      fun _ => Submodule.mem_top⟩,
    fun _ => smoothing_mem hπc _ w.contDiff w.isCompact w.subset w.eq_zero⟩

theorem smoothForm_apply [l.IsMulRightInvariant] (hπc : ∀ v, Continuous fun g => π g v)
    (w : Weight U) (F : Forms π b n a) (x : Fin n → β) :
    (smoothForm (l := l) hπc w F).1.1 x = smoothing π l w.f (F.1 x) := rfl

end MathlibExt.EquivariantDecomposition
