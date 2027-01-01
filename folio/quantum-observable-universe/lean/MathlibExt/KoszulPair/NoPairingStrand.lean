import MathlibExt.KoszulPair.QuantumCrossing
import MathlibExt.KoszulPair.QuantumStrand

/-!
# A quantum strand of degree three or more has no pairing with itself

Let `Y` be an object of a braided category, with a monoidal functor `F` to modules over `R` under which the braiding
of `Y` is the crossing of quantum `SU(k)`, with unit parameter `q` and any unit scale `r`, in a basis of `k ≥ 3`
letters. The functor need not be braided.

* `carry`: a strand is carried across every state of `Y ⊗ Y`, by naturality of the braiding.
* `sq_eq_one_of_snakes`: a pairing of `Y` with itself needs `q² = 1`.
* `chirality_of_crossing`: if `q² ≠ 1`, one strand carried once around another is not the identity (W3).
* `noetherAxioms_of_crossing`: if moreover `q² ≠ 1` and the volume form is the quantum form, then N0 and N2 hold.
-/

set_option autoImplicit false

universe w v u

namespace MathlibExt.Noether

open CategoryTheory MonoidalCategory TensorProduct CriticalPoint Module RegularRank KoszulPair VacuumAlgebra

section Linear

variable {R : Type w} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M] {k : ℕ} (x : Basis (Fin k) R M)

/-- If a crossing of modules carries every vector across the state `w`, so do its coefficients. -/
theorem passesUnder_of_carry {q r : Rˣ} (B : M ⊗[R] M →ₗ[R] M ⊗[R] M)
    (hB : ∀ i j, B (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b)) (w : M ⊗[R] M)
    (h : ∀ m : M, B.lTensor M (TensorProduct.assoc R M M M (B.rTensor M ((TensorProduct.assoc R M M M).symm (m ⊗ₜ w))))
      = TensorProduct.assoc R M M M (w ⊗ₜ m)) : PassesUnder q r (coformCoeffs x w) := by
  have hw : w = ∑ s, ∑ t, coformCoeffs x w s t • (x s ⊗ₜ[R] x t) := by
    conv_lhs => rw [← (x.tensorProduct x).sum_repr w, Fintype.sum_prod_type]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by rw [Basis.tensorProduct_apply]; rfl
  generalize hc : coformCoeffs x w = c at hw ⊢
  intro i a b e
  have h1 := congrArg (fun z => (x.tensorProduct (x.tensorProduct x)).repr z (a, (b, e))) (h (x i))
  rw [hw] at h1
  simp only [tmul_sum, sum_tmul, tmul_smul, ← smul_tmul', map_sum, map_smul, TensorProduct.assoc_symm_tmul,
    LinearMap.rTensor_tmul, hB, TensorProduct.assoc_tmul, LinearMap.lTensor_tmul, Finsupp.coe_finsetSum,
    Finset.sum_apply, Finsupp.smul_apply, Basis.tensorProduct_repr_tmul_apply, Basis.repr_self, Finsupp.single_apply,
    smul_eq_mul] at h1
  simpa [Finset.mul_sum, mul_ite, ite_and, eq_comm, mul_assoc] using h1

end Linear

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- A strand is carried across a state. -/
theorem carry {Y : C} (c : 𝟙_ C ⟶ Y ⊗ Y) :
    Y ◁ c ≫ (α_ Y Y Y).inv ≫ (β_ Y Y).hom ▷ Y ≫ (α_ Y Y Y).hom ≫ Y ◁ (β_ Y Y).hom =
      (ρ_ Y).hom ≫ (λ_ Y).inv ≫ c ▷ Y ≫ (α_ Y Y Y).hom := by
  have h := BraidedCategory.braiding_naturality_right Y c
  rw [BraidedCategory.braiding_tensor_right_hom, braiding_tensorUnit_right] at h
  rw [← cancel_mono (α_ Y Y Y).inv]
  simpa using h

variable (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] {Y : C}

/-- The braiding of `Y` on the fibres. -/
noncomputable def fibreCrossing (Y : C) : F.obj Y ⊗ F.obj Y ⟶ F.obj Y ⊗ F.obj Y :=
  Functor.LaxMonoidal.μ F Y Y ≫ F.map (β_ Y Y).hom ≫ Functor.OplaxMonoidal.δ F Y Y

/-- The same on the fibres. -/
theorem carry_fibre (c : 𝟙_ C ⟶ Y ⊗ Y) :
    F.obj Y ◁ (Functor.LaxMonoidal.ε F ≫ F.map c ≫ Functor.OplaxMonoidal.δ F Y Y) ≫ (α_ _ _ _).inv ≫
      fibreCrossing F Y ▷ F.obj Y ≫ (α_ _ _ _).hom ≫ F.obj Y ◁ fibreCrossing F Y =
    (ρ_ (F.obj Y)).hom ≫ (λ_ (F.obj Y)).inv ≫
      (Functor.LaxMonoidal.ε F ≫ F.map c ≫ Functor.OplaxMonoidal.δ F Y Y) ▷ F.obj Y ≫ (α_ _ _ _).hom := by
  have h := congrArg (fun f => F.obj Y ◁ Functor.LaxMonoidal.ε F ≫ Functor.LaxMonoidal.μ F Y (𝟙_ C) ≫ F.map f ≫
    Functor.OplaxMonoidal.δ F Y (Y ⊗ Y) ≫ F.obj Y ◁ Functor.OplaxMonoidal.δ F Y Y) (carry c)
  simp only [F.map_comp, Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerRight,
    Functor.Monoidal.map_associator, Functor.Monoidal.map_associator_inv, Functor.Monoidal.map_rightUnitor,
    Functor.Monoidal.map_leftUnitor_inv, Category.assoc, Functor.Monoidal.μ_δ_assoc,
    Functor.Monoidal.whiskerLeft_μ_δ, Functor.Monoidal.whiskerLeft_ε_η_assoc, Category.comp_id] at h
  simp only [fibreCrossing, MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc]
  exact h

variable {k : ℕ} (x : Basis (Fin k) R (F.obj Y)) {q r : Rˣ}

/-- **From three letters on**, a pairing of a quantum strand with itself needs `q² = 1`. -/
theorem sq_eq_one_of_snakes (hk : 3 ≤ k)
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    {e : Y ⊗ Y ⟶ 𝟙_ C} {c : 𝟙_ C ⟶ Y ⊗ Y} (hs : Snakes e c) : (q : R) ^ 2 = 1 := by
  obtain ⟨E, hE⟩ := nondegenerate_of_snake x _ _ (FibreLoopScalar.snake_transport F c e hs.1)
  have hp := passesUnder_of_carry x (fibreCrossing F Y).hom hB
    ((Functor.LaxMonoidal.ε F ≫ F.map c ≫ Functor.OplaxMonoidal.δ F Y Y).hom (1 : R)) fun m => by
      have h := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (carry_fibre F c)) (m ⊗ₜ[R] (1 : R))
      refine h.trans ?_
      change TensorProduct.assoc R _ _ _ (_ ⊗ₜ[R] TensorProduct.rid R _ (m ⊗ₜ[R] (1 : R))) = _
      rw [TensorProduct.rid_tmul, one_smul]
  exact hp.sq_eq_one_of_nondegenerate hk ((hE ⟨0, by omega⟩ ⟨0, by omega⟩).trans (ite_eq_left rfl))

/-- **Chirality (W3)**: for two letters or more and `q² ≠ 1`, carrying one strand once around another is not the
identity. -/
theorem chirality_of_crossing (hk : 2 ≤ k) (hq : (q : R) ^ 2 ≠ 1)
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b)) :
    F.map ((β_ Y Y).hom ≫ (β_ Y Y).hom) ≠ 𝟙 (F.obj (Y ⊗ Y)) := by
  intro h
  have h1 : fibreCrossing F Y ≫ fibreCrossing F Y = 𝟙 _ := by
    rw [F.map_comp] at h
    simp only [fibreCrossing, Category.assoc, Functor.Monoidal.δ_μ_assoc, reassoc_of% h, Functor.Monoidal.μ_δ]
  refine hq ((crossing_sq_iff q r hk).1 fun i j a b => ?_).1
  have h2 := congrArg (fun z => (x.tensorProduct x).repr z (a, b))
    (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h1) (x i ⊗ₜ[R] x j))
  have h3 : (fibreCrossing F Y ≫ fibreCrossing F Y).hom (x i ⊗ₜ[R] x j) =
      (fibreCrossing F Y).hom ((fibreCrossing F Y).hom (x i ⊗ₜ[R] x j)) := rfl
  have h4 : (𝟙 (F.obj Y ⊗ F.obj Y) : F.obj Y ⊗ F.obj Y ⟶ _).hom (x i ⊗ₜ[R] x j) = x i ⊗ₜ[R] x j := rfl
  simp only [h3, h4, hB, map_sum, map_smul, Finsupp.coe_finsetSum, Finset.sum_apply, Finsupp.smul_apply,
    Basis.tensorProduct_repr_tmul_apply, Basis.repr_self, Finsupp.single_apply, smul_eq_mul] at h2
  simpa [Finset.mul_sum, mul_ite, ite_and, eq_comm] using h2

/-- **N0 and N2 for a quantum strand of degree `k ≥ 3`** with `q² ≠ 1`, whose volume form is the quantum form. -/
theorem noetherAxioms_of_crossing (S : VolumeForm Y) (hk : S.degree = k) (h3 : 3 ≤ k) (hq : (q : R) ^ 2 ≠ 1)
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    {p : Fin k → Fin k → Rˣ}
    (h : ∀ w, coeffRev F Y x.coord _ w.reverse (transcribed F Y S.coform) = quantumForm p w) : NoetherAxioms F S :=
  noetherAxioms_of_quantumForm F x S hk h fun _ _ hs => hq (sq_eq_one_of_snakes F x h3 hB hs)

end MathlibExt.Noether
