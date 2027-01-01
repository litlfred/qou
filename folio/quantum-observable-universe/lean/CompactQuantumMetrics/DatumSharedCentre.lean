import CompactQuantumMetrics.DatumCharges
import CompactQuantumMetrics.DatumStrand
import CompactQuantumMetrics.OqSLCentre
import MathlibExt.DualQuasiBialgebra.DegreePart
import MathlibExt.ChargedDeterminant

/-!
# Strands and charges that share a centre

Let `D` be the datum of a quantum universe, with strands `Y j` of degrees `k j` and lines with charges in a group `G`. Give
each strand a charge `h j`. The matter is `Y j ⊗ L (h j)` and its duals.

* `HasDegree`: an object has a degree in `∏ ℤ/k j × G`, the number of strands of each kind modulo `k j` and the charge.
* `matter_generates_iff`: **the matter generates exactly the objects of its own degrees**, for generic parameters.
* `line_of_matter_iff`: **a line occurs exactly if its charge is a product of the `h j ^ k j`**, the charges of the determinants.

The quotient of all degrees by the degrees of the matter is `G` modulo the charges of the determinants
(`MathlibExt.SharedCentre.quotientEquiv`). Its characters are the central symmetry that acts trivially on all matter.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra DualQuasiBialgebra.Comod HopfTransmutation
open MathlibExt.ForceOfAStrand MathlibExt.StrandsSplit MathlibExt.CriticalPoint MathlibExt.SharedCentre QOU.AlgebraicSubstrate.OqMat

universe u

namespace QOU.QuantumUniverse.UniverseDatum

variable {R : Type u} [CommRing R] (D : UniverseDatum R)

/-- The group of degrees: strands of each kind modulo the degree, and the charge. -/
abbrev Degrees : Type u := (∀ j, ZMod (D.strand j).k) × Additive D.G

/-- The number of strands of kind `j`, modulo the degree. -/
noncomputable def countHom (j : Fin D.n) : D.ribbon.H →ₐc[R] MonoidAlgebra R (Multiplicative (ZMod (D.strand j).k)) :=
  (centreHom R (D.strand j).q (D.strand j).k).comp (RibbonHopf.proj D.factor j.succ)

/-- The charge. -/
noncomputable def chargeHom : D.ribbon.H →ₐc[R] MonoidAlgebra R D.G := RibbonHopf.proj D.factor 0

/-- **The degree of an object.** -/
structure HasDegree (t : D.Degrees) (X : D.Cat) : Prop where
  count : ∀ j, DegreeAlong (D.countHom j) (δ R (Multiplicative.ofAdd (t.1 j))) X
  charge : DegreeAlong D.chargeHom (δ R t.2.toMul) X

/-- The coefficient of a group element tells it from the others. -/
theorem exists_coeff (R : Type u) [CommRing R] {G : Type*} {g h : G} (e : g ≠ h) :
    ∃ φ : MonoidAlgebra R G →ₗ[R] R, φ (δ R g) = 1 ∧ φ (δ R h) = 0 := by
  refine ⟨Finsupp.lapply g ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap, ?_, ?_⟩
  · exact Finsupp.single_eq_same
  · exact Finsupp.single_eq_of_ne e

theorem δ_mul_δ {G : Type*} [Monoid G] (g h : G) : δ R g * δ R h = δ R (g * h) := by
  simp [δ, MonoidAlgebra.single_mul_single]

namespace HasDegree

variable {D} {s t : D.Degrees} {X Z : D.Cat}

theorem unit : D.HasDegree 0 (𝟙_ D.Cat) where
  count _ := DegreeAlong.unit _
  charge := DegreeAlong.unit _

theorem tensor (hX : D.HasDegree s X) (hZ : D.HasDegree t Z) : D.HasDegree (s + t) (X ⊗ Z) where
  count j := (δ_mul_δ (R := R) (Multiplicative.ofAdd (s.1 j)) (Multiplicative.ofAdd (t.1 j))) ▸ (hX.count j).tensor (hZ.count j)
  charge := (δ_mul_δ (R := R) s.2.toMul t.2.toMul) ▸ hX.charge.tensor hZ.charge

theorem of_iso (hX : D.HasDegree t X) (i : X ≅ Z) : D.HasDegree t Z where
  count j := (hX.count j).of_iso i
  charge := hX.charge.of_iso i

/-- No map but zero joins objects of different degrees. -/
theorem hom_eq_zero (hX : D.HasDegree s X) (hZ : D.HasDegree t Z) (e : s ≠ t) (f : X ⟶ Z) : f = 0 := by
  by_cases h : s.1 = t.1
  · obtain ⟨φ, h1, h2⟩ := exists_coeff R (g := s.2.toMul) (h := t.2.toMul) fun h' => e (Prod.ext h h')
    exact hX.charge.hom_eq_zero hZ.charge φ h1 h2 f
  · obtain ⟨j, hj⟩ := Function.ne_iff.1 h
    obtain ⟨φ, h1, h2⟩ := exists_coeff R (g := Multiplicative.ofAdd (s.1 j)) (h := Multiplicative.ofAdd (t.1 j))
      fun h' => hj (congrArg Multiplicative.toAdd h')
    exact (hX.count j).hom_eq_zero (hZ.count j) φ h1 h2 f

end HasDegree

section Generators

variable (j : Fin D.n)

theorem counit_degree {H A : Type*} [Ring H] [Bialgebra R H] [Ring A] [Bialgebra R A] (X : Comod (ofBialgebra R H)) :
    DegreeAlong ((Bialgebra.unitBialgHom R A).comp (Bialgebra.counitBialgHom R H)) 1 X := fun v => by
  have h : ∀ t : X.carrier ⊗[R] H, TensorProduct.map .id
      (((Bialgebra.unitBialgHom R A).comp (Bialgebra.counitBialgHom R H) : H →ₐc[R] A) : H →ₗ[R] A) t =
      TensorProduct.rid R _ (TensorProduct.map .id Coalgebra.counit t) ⊗ₜ[R] (1 : A) := fun t => by
    induction t with
    | tmul x a =>
      change x ⊗ₜ[R] algebraMap R A (Coalgebra.counit (R := R) a) = (Coalgebra.counit (R := R) a • x) ⊗ₜ[R] (1 : A)
      rw [Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul]
    | add a b ha hb => simp only [map_add, ha, hb, TensorProduct.add_tmul]
  exact (h _).trans (congrArg (· ⊗ₜ[R] (1 : A)) (X.coaction.rid_counit v))

/-- What a factor contributes to the count of strands of kind `j`. -/
theorem countHom_strand_self (a : OqSL R (D.strand j).q (D.strand j).k) :
    D.countHom j (D.strandIncl j a) = centreHom R (D.strand j).q (D.strand j).k a :=
  congrArg (centreHom R (D.strand j).q (D.strand j).k) (RibbonHopf.proj_incl D.factor j.succ a)

theorem countHom_strand_ne {i : Fin D.n} (h : i ≠ j) (a : OqSL R (D.strand j).q (D.strand j).k) :
    D.countHom i (D.strandIncl j a) = algebraMap R _ (Coalgebra.counit (R := R) a) :=
  (congrArg (centreHom R (D.strand i).q (D.strand i).k) (RibbonHopf.proj_incl_ne D.factor i.succ j.succ
    (fun e => h (Fin.succ_injective _ e)) a)).trans (AlgHomClass.commutes _ _)

theorem chargeHom_strand (a : OqSL R (D.strand j).q (D.strand j).k) :
    D.chargeHom (D.strandIncl j a) = algebraMap R _ (Coalgebra.counit (R := R) a) :=
  RibbonHopf.proj_incl_ne D.factor 0 j.succ (Fin.succ_ne_zero j).symm a

/-- **The strand of kind `j`** has one strand of kind `j` and no charge. -/
theorem degree_Y : D.HasDegree (Pi.single j 1, 0) (D.Y j) where
  count i := by
    by_cases h : i = j
    · subst h
      change DegreeAlong _ (δ R (Multiplicative.ofAdd ((Pi.single i 1 : ∀ j, ZMod (D.strand j).k) i))) _
      rw [Pi.single_eq_same]
      exact degree_along _ _ (D.countHom_strand_self i) (degree_strand R _ _)
    · change DegreeAlong _ (δ R (Multiplicative.ofAdd ((Pi.single j 1 : ∀ j, ZMod (D.strand j).k) i))) _
      rw [Pi.single_eq_of_ne h]
      exact degree_along _ _ (D.countHom_strand_ne j h) (counit_degree _)
  charge := degree_along _ _ (D.chargeHom_strand j) (counit_degree _)

theorem degree_line (g : D.G) : D.HasDegree (0, .ofMul g) (D.line g) where
  count i := Comod.degree_line _ ((congrArg (centreHom R (D.strand i).q (D.strand i).k)
    (RibbonHopf.proj_incl_ne D.factor i.succ 0 (Fin.succ_ne_zero i) (δ R g))).trans
      ((AlgHomClass.commutes _ _).trans ((congrArg (algebraMap R _) (groupLike_δ g).2).trans (map_one _))))
  charge := Comod.degree_line _ (RibbonHopf.proj_incl D.factor 0 (δ R g))

/-- The antiparticle of the strand has the opposite degree. -/
theorem degree_Y' : D.HasDegree (-Pi.single j 1, 0) (D.Y' j) where
  count i := by
    by_cases h : i = j
    · subst h
      refine degree_along _ _ (D.countHom_strand_self i) (DegreeAlong.dual (degree_strand R _ _) _ _ _ _ ?_)
      change δ R (Multiplicative.ofAdd (-(Pi.single i 1 : ∀ j, ZMod (D.strand j).k) i)) * _ = 1
      rw [Pi.single_eq_same, centreGen, δ_mul_δ, ← ofAdd_add, neg_add_cancel]
      rfl
    · change DegreeAlong _ (δ R (Multiplicative.ofAdd (-(Pi.single j 1 : ∀ j, ZMod (D.strand j).k) i))) _
      rw [Pi.single_eq_of_ne h, neg_zero]
      exact degree_along _ _ (D.countHom_strand_ne j h) (counit_degree _)
  charge := degree_along _ _ (D.chargeHom_strand j) (counit_degree _)

end Generators

section Matter

variable {D} (hg : ∀ j, (D.strand j).Generic) (h : Fin D.n → D.G)

/-- Tensor powers of a line. -/
noncomputable def powLine (g : D.G) : ∀ n, pow (D.line g) n ≅ D.line (g ^ (n + 1))
  | 0 => eqToIso (congrArg D.line (pow_one g).symm)
  | n + 1 => whiskerRightIso (powLine g n) _ ≪≫ D.lineProd _ _ ≪≫ eqToIso (congrArg D.line (pow_succ g (n + 1)).symm)

include hg in
/-- The determinant of each strand splits off. -/
theorem exists_strand_retract (j : Fin D.n) : ∃ (a : 𝟙_ D.Cat ⟶ pow (D.Y j) ((D.strand j).k - 1))
    (b : pow (D.Y j) ((D.strand j).k - 1) ⟶ 𝟙_ D.Cat), a ≫ b = 𝟙 _ := by
  have h2 := (D.strand j).two_le
  obtain ⟨a, b, e⟩ := exists_det_retract h2
    (qUnits_of_qnum fun i hi hi' => (hg j).quantum_integers i hi (by omega))
  exact ⟨_, _, retract_map (alongFunctor (D.strandIncl j)) _ e⟩

/-- The antiparticle of a charged strand. -/
@[reducible] noncomputable def chargedPairing (j : Fin D.n) (g : D.G) :
    ExactPairing (D.Y j ⊗ D.line g) (D.Y' j ⊗ D.line g⁻¹) :=
  letI := MathlibExt.InternalEndFrobenius.tensorDual' (W := D.Y j) (W' := D.Y' j) (U := D.line g) (U' := D.line g⁻¹)
  exactPairingCongr (Iso.refl _) (β_ _ _)

include hg in
/-- **The charge of the determinant** is generated by the charged strand, and so is its inverse. -/
theorem generated_det (j : Fin D.n) : Generated (IsMatter D.Y D.Y' D.line h) (D.line (h j ^ (D.strand j).k)) ∧
    Generated (IsMatter D.Y D.Y' D.line h) (D.line (h j ^ (D.strand j).k)⁻¹) := by
  have h2 := (D.strand j).two_le
  obtain ⟨a, b, e⟩ := exists_strand_retract hg j
  obtain ⟨c, d, e'⟩ := top_retract (T := D.line (h j)) a b e
  let i : D.line (h j ^ (D.strand j).k) ≅ pow (D.line (h j)) ((D.strand j).k - 1) :=
    (powLine (h j) _ ≪≫ eqToIso (by rw [Nat.sub_add_cancel (by omega)])).symm
  have e2 : (i.hom ≫ c) ≫ d ≫ i.inv = 𝟙 _ := by
    rw [Category.assoc, ← Category.assoc c, e', Category.id_comp, i.hom_inv_id]
  have _ := chargedPairing j (h j)
  obtain ⟨B, hB, ⟨p⟩⟩ := exists_dual_pow (X := D.Y j ⊗ D.line (h j)) (X' := D.Y' j ⊗ D.line (h j)⁻¹)
    (S := IsMatter D.Y D.Y' D.line h) ⟨j, .inr rfl⟩ ((D.strand j).k - 1)
  have _ := p
  exact ⟨generated_of_retract (generated_iff.2 (.of (words_pow ⟨j, .inl rfl⟩ _))) _ _ e2,
    generated_dual (generated_iff.2 (.of hB)) _ _ e2⟩

include hg in
/-- **The matter generates exactly the objects of its own degrees**: an object that strands and lines generate is generated by
the charged strands if and only if it has no map but zero to an object whose degree is not a degree of matter. -/
theorem matter_generates_iff {X : D.Cat} (hX : Generated (IsStrandOrLine D.Y D.Y' D.line) X) :
    Generated (IsMatter D.Y D.Y' D.line h) X ↔ ∀ (Z : D.Cat) (t : D.Degrees), D.HasDegree t Z →
      t ∉ matter (fun j => (D.strand j).k) (fun j => Additive.ofMul (h j)) → ∀ f : X ⟶ Z, f = 0 :=
  generated_iff_degrees h (fun j => (D.strand j).k) D.lineProd D.lineOne .unit .tensor .of_iso HasDegree.hom_eq_zero D.degree_Y D.degree_Y'
    D.degree_line (generated_det hg h) hX

include hg in
/-- **The lines that occur** are those whose charge is a product of the charges of the determinants. -/
theorem line_of_matter_iff [Nontrivial R] (g : D.G) : Generated (IsMatter D.Y D.Y' D.line h) (D.line g) ↔
    Additive.ofMul g ∈ dets (fun j => (D.strand j).k) fun j => Additive.ofMul (h j) :=
  line_generated_iff h (fun j => (D.strand j).k) D.lineProd D.lineOne .unit .tensor HasDegree.hom_eq_zero D.degree_Y D.degree_Y'
    D.degree_line (generated_det hg h) fun e => one_ne_zero (α := R) (LinearMap.congr_fun (congrArg Hom.lin e) (1 : R))

include hg in
/-- **One unit of charge.** If the strand `j` has the charge `g ^ y j` and no power of `g` but the trivial one is `1`, then the
line of charge `g ^ m` occurs exactly if `m` is a multiple of the greatest common divisor of the numbers `k j * y j`. -/
theorem linePow_of_matter_iff [Nontrivial R] {g : D.G} (hg1 : ∀ m : ℤ, g ^ m = 1 → m = 0) (y : Fin D.n → ℤ) (m : ℤ) :
    Generated (IsMatter D.Y D.Y' D.line fun j => g ^ y j) (D.line (g ^ m)) ↔
      (order (fun j => (D.strand j).k) y : ℤ) ∣ m := by
  rw [line_of_matter_iff hg]
  have e : dets (fun j => (D.strand j).k) (fun j => Additive.ofMul (g ^ y j)) =
      (dets (fun j => (D.strand j).k) y).map (zmultiplesHom (Additive D.G) (Additive.ofMul g)) := by
    rw [dets, dets, AddMonoidHom.map_closure, ← Set.range_comp]
    congr 2
    funext j
    change (D.strand j).k • y j • Additive.ofMul g = ((D.strand j).k • y j) • Additive.ofMul g
    rw [smul_assoc]
  rw [e, dets_eq_zmultiples, AddSubgroup.mem_map]
  constructor
  · rintro ⟨m', h1, h2⟩
    have h3 : g ^ m' = g ^ m := h2
    have h4 := hg1 (m' - m) (by rw [zpow_sub, h3, mul_inv_cancel])
    exact (sub_eq_zero.1 h4) ▸ Int.mem_zmultiples_iff.1 h1
  · exact fun h1 => ⟨m, Int.mem_zmultiples_iff.2 h1, rfl⟩

/-- **Duals (W0).** A dual of an object that the matter generates is generated by the matter. -/
theorem dual_of_matter {X X' : D.Cat} [ExactPairing X X'] (hX : Generated (IsMatter D.Y D.Y' D.line h) X) :
    Generated (IsMatter D.Y D.Y' D.line h) X' := by
  refine generated_of_dualClosed (fun A hA => ?_) hX
  obtain ⟨j, rfl | rfl⟩ := hA
  · exact ⟨_, ⟨j, .inr rfl⟩, ⟨chargedPairing j (h j)⟩⟩
  · have _ := chargedPairing j (h j)
    exact ⟨_, ⟨j, .inl rfl⟩, ⟨BraidedCategory.exactPairing_swap _ _⟩⟩

end Matter

section Integral

/-! ### The integral of the smaller universe -/

/-- The degrees of all strands and the charge together. -/
noncomputable def totalDegree {Γ : Type u} [CommGroup Γ] : ∀ {n : ℕ} (B : Fin n → RibbonHopf R)
    (_ : ∀ j, (B j).H →ₐc[R] MonoidAlgebra R Γ), (RibbonHopf.total B).H →ₐc[R] MonoidAlgebra R Γ
  | 0, _, _ => Bialgebra.unitBialgHom R _
  | _ + 1, B, c => (Bialgebra.mulBialgHom R (MonoidAlgebra R Γ)).comp
      (Bialgebra.TensorProduct.map (c 0) (totalDegree (fun j => B j.succ) fun j => c j.succ))

theorem totalDegree_incl {Γ : Type u} [CommGroup Γ] : ∀ {n : ℕ} (B : Fin n → RibbonHopf R)
    (c : ∀ j, (B j).H →ₐc[R] MonoidAlgebra R Γ) (j : Fin n) (a : (B j).H), totalDegree B c (RibbonHopf.incl B j a) = c j a
  | 0, _, _, j, _ => j.elim0
  | n + 1, B, c, j, a => by
    induction j using Fin.cases with
    | zero =>
      change c 0 a * totalDegree (fun j => B j.succ) (fun j => c j.succ) 1 = _
      rw [map_one, _root_.mul_one]
    | succ j =>
      change c 0 1 * totalDegree (fun j => B j.succ) (fun j => c j.succ) (RibbonHopf.incl (fun j => B j.succ) j a) = _
      rw [map_one, _root_.one_mul, totalDegree_incl]

/-- The degree of each factor. -/
noncomputable def factorDegree : ∀ j, (D.factor j).H →ₐc[R] MonoidAlgebra R (Multiplicative D.Degrees) :=
  Fin.cases (MonoidAlgebra.mapDomainBialgHom R (AddMonoidHom.toMultiplicative (AddMonoidHom.inr (∀ j, ZMod (D.strand j).k) (Additive D.G))))
    fun j => (MonoidAlgebra.mapDomainBialgHom R (AddMonoidHom.toMultiplicative
      ((AddMonoidHom.inl (∀ j, ZMod (D.strand j).k) (Additive D.G)).comp (AddMonoidHom.single (fun j => ZMod (D.strand j).k) j)))).comp
        (centreHom R (D.strand j).q (D.strand j).k)

/-- **The degrees of the Hopf algebra of a datum.** -/
noncomputable def degreeHom : D.ribbon.H →ₐc[R] MonoidAlgebra R (Multiplicative D.Degrees) := totalDegree D.factor D.factorDegree

/-- The subgroup of the degrees of the matter. -/
def matterDegrees (h : Fin D.n → D.G) : Subgroup (Multiplicative D.Degrees) :=
  AddSubgroup.toSubgroup (matter (fun j => (D.strand j).k) fun j => Additive.ofMul (h j))

theorem map_δ {G G' : Type*} [Monoid G] [Monoid G'] (f : G →* G') (g : G) :
    MonoidAlgebra.mapDomainBialgHom R f (δ R g) = δ R (f g) := by
  simp [δ]

/-- **The charged strand has the degree of matter** in the Hopf algebra of the datum. -/
theorem degree_matter (h : Fin D.n → D.G) (j : Fin D.n) : DegreeAlong D.degreeHom
    (δ R (Multiplicative.ofAdd ((Pi.single j 1, .ofMul (h j)) : D.Degrees))) (D.Y j ⊗ D.line (h j)) := by
  have h1 : DegreeAlong D.degreeHom (δ R (Multiplicative.ofAdd ((Pi.single j 1, 0) : D.Degrees))) (D.Y j) := by
    refine degree_along (D.strandIncl j) (D.factorDegree j.succ) (totalDegree_incl D.factor D.factorDegree j.succ) ?_
    have e := (degree_strand R (D.strand j).q (D.strand j).k).comp (MonoidAlgebra.mapDomainBialgHom R (AddMonoidHom.toMultiplicative
      ((AddMonoidHom.inl (∀ j, ZMod (D.strand j).k) (Additive D.G)).comp (AddMonoidHom.single (fun j => ZMod (D.strand j).k) j))))
    rw [centreGen, map_δ] at e
    exact e
  have h2 : DegreeAlong D.degreeHom (δ R (Multiplicative.ofAdd ((0, .ofMul (h j)) : D.Degrees))) (D.line (h j)) :=
    Comod.degree_line _ ((totalDegree_incl D.factor D.factorDegree 0 (δ R (h j))).trans (map_δ _ _))
  have h3 := h1.tensor h2
  rw [δ_mul_δ, ← ofAdd_add, Prod.mk_add_mk, add_zero, zero_add] at h3
  exact h3

/-- **The integral (W1).** Let the algebra of each strand have an invariant integral that detects every element. Then the
integral of the datum detects every element with the degrees of matter, by testing with such elements alone. -/
theorem integral_detects_matter (h : Fin D.n → D.G) (hf : ∀ j, Module.Free R (OqSL R (D.strand j).q (D.strand j).k))
    (i : ∀ j, OqSL R (D.strand j).q (D.strand j).k →ₗ[R] R) (hi : ∀ j, Integral (i j)) (hd : ∀ j, Detects (i j)) :
    ∃ I : D.ribbon.H →ₗ[R] R, Integral I ∧ Detects I ∧ ∀ a, DegreePart.part D.degreeHom (D.matterDegrees h) a = a →
      (∀ b, DegreePart.part D.degreeHom (D.matterDegrees h) b = b → I (a * b) = 0) → a = 0 := by
  let I := RibbonHopf.totalIntegral D.factor (Fin.cases (lineIntegral R D.G) i)
  have h1 : Integral I := RibbonHopf.integral_total D.factor _ fun j => by
    induction j using Fin.cases with
    | zero => exact integral_line
    | succ j => exact hi j
  have h2 : Detects I := RibbonHopf.detects_total D.factor _
    (fun j => by
      induction j using Fin.cases with
      | zero => exact inferInstanceAs (Module.Free R (MonoidAlgebra R D.G))
      | succ j => exact hf j)
    fun j => by
      induction j using Fin.cases with
      | zero => exact detects_line
      | succ j => exact hd j
  exact ⟨I, h1, h2, fun a ha H => DegreePart.detects_part _ _ h1 h2 ha H⟩

end Integral

end QOU.QuantumUniverse.UniverseDatum
