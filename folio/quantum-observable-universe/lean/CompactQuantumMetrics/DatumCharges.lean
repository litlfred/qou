import CompactQuantumMetrics.DatumExteriorDuality
import MathlibExt.ChargeOfADual
import MathlibExt.ChargedExteriorPower
import MathlibExt.DualQuasiBialgebra.CrossingUnit

/-!
# The charges of a datum

* `RibbonHopf.incl_crossing_ne`: two different factors of a product do not cross.
* `UniverseDatum.line_transparent`: a line and a strand of a datum do not see each other.
* `UniverseDatum.lineProd`, `copiesLine`: the line of `g` times the line of `h` is the line of `g h`.
* `UniverseDatum.line_braiding`: the line of `g` crosses itself by the scalar `χ g g`.
* `UniverseDatum.exterior_transparent`: a line does not see the exterior powers of a strand.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra MathlibExt.ForceOfAStrand MathlibExt.MugerCentre
open QOU.AlgebraicSubstrate.OqMat HopfTransmutation

universe u w

namespace DualQuasiBialgebra

namespace Comod

variable {R : Type u} {H K : Type w} [CommRing R] [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]
  {T : Quasitriangular (ofBialgebra R H)} {p : K →ₐc[R] H} {g : H} (hg : IsGroupLikeElem R g)

/-- A strand crosses a line as the flip, if the crossing does not see the two together. -/
theorem braid_line (h : ∀ a, T.r.1 (p a ⊗ₜ[R] g) = Coalgebra.counit (R := R) a) (Y : Comod (ofBialgebra R K))
    (v : Y.carrier) (c : R) :
    braidEquiv (along p Y).coaction (lineOf hg).coaction T (v ⊗ₜ[R] c) = c ⊗ₜ[R] v := by
  have key : ∀ t : Y.carrier ⊗[R] K, TensorProduct.rid R (Y.carrier ⊗[R] R) (TensorProduct.map .id T.r.1.lin
      (TensorProduct.tensorTensorTensorComm R _ H R H (TensorProduct.map .id (p : K →ₗ[R] H) t ⊗ₜ[R] (c ⊗ₜ[R] g)))) =
      TensorProduct.rid R Y.carrier (TensorProduct.map .id Coalgebra.counit t) ⊗ₜ[R] c := fun t => by
    induction t with
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul v a =>
      refine (congrArg (· • (v ⊗ₜ[R] c)) (h a)).trans ?_
      exact TensorProduct.smul_tmul' _ _ _
  rw [braidEquiv_apply, Coaction.act_apply]
  exact congrArg (TensorProduct.comm R Y.carrier R) ((key (Y.coaction.ρ v)).trans
    (congrArg (· ⊗ₜ[R] c) (Y.coaction.rid_counit v)))

/-- A line crosses a strand as the flip, if the crossing does not see the two together. -/
theorem line_braid (h : ∀ a, T.r.1 (g ⊗ₜ[R] p a) = Coalgebra.counit (R := R) a) (Y : Comod (ofBialgebra R K))
    (v : Y.carrier) (c : R) :
    braidEquiv (lineOf hg).coaction (along p Y).coaction T (c ⊗ₜ[R] v) = v ⊗ₜ[R] c := by
  have key : ∀ t : Y.carrier ⊗[R] K, TensorProduct.rid R (R ⊗[R] Y.carrier) (TensorProduct.map .id T.r.1.lin
      (TensorProduct.tensorTensorTensorComm R R H _ H ((c ⊗ₜ[R] g) ⊗ₜ[R] TensorProduct.map .id (p : K →ₗ[R] H) t))) =
      c ⊗ₜ[R] TensorProduct.rid R Y.carrier (TensorProduct.map .id Coalgebra.counit t) := fun t => by
    induction t with
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul v a =>
      refine (congrArg (· • (c ⊗ₜ[R] v)) (h a)).trans ?_
      exact (TensorProduct.tmul_smul _ _ _).symm
  rw [braidEquiv_apply, Coaction.act_apply]
  exact congrArg (TensorProduct.comm R R Y.carrier) ((key (Y.coaction.ρ v)).trans
    (congrArg (c ⊗ₜ[R] ·) (Y.coaction.rid_counit v)))

/-- **A line and a strand do not see each other**, if the crossing does not see them together. -/
theorem line_transparent (h : ∀ a, T.r.1 (g ⊗ₜ[R] p a) = Coalgebra.counit (R := R) a)
    (h' : ∀ a, T.r.1 (p a ⊗ₜ[R] g) = Coalgebra.counit (R := R) a) (Y : Comod (ofBialgebra R K)) :
    letI := braided T; Transparent (lineOf hg) (along p Y) := by
  let := braided T
  refine Hom.ext (TensorProduct.ext' fun (c : R) (v : Y.carrier) => ?_)
  change braidEquiv (along p Y).coaction (lineOf hg).coaction T
    (braidEquiv (lineOf hg).coaction (along p Y).coaction T (c ⊗ₜ[R] v)) = c ⊗ₜ[R] v
  exact (congrArg _ (line_braid hg h Y v c)).trans (braid_line hg h' Y v c)

/-- A line crosses itself by a scalar. -/
theorem line_self_braid : letI := braided T; (β_ (lineOf hg) (lineOf hg)).hom = T.r.1 (g ⊗ₜ[R] g) • 𝟙 _ := by
  let := braided T
  refine Hom.ext (TensorProduct.ext' fun (v : R) (c : R) => ?_)
  refine (lineOf_braid hg hg T v c).trans ?_
  change T.r.1 (g ⊗ₜ[R] g) • (c ⊗ₜ[R] v) = T.r.1 (g ⊗ₜ[R] g) • (v ⊗ₜ[R] c)
  have e : ∀ a b : R, a ⊗ₜ[R] b = (a * b) ⊗ₜ[R] (1 : R) := fun a b =>
    (congrArg (a ⊗ₜ[R] ·) (_root_.mul_one b).symm).trans
      ((TensorProduct.smul_tmul b a (1 : R)).symm.trans (congrArg (· ⊗ₜ[R] (1 : R)) (mul_comm b a)))
  rw [e c v, e v c, mul_comm]

/-- **The product of two lines is the line of the product.** -/
noncomputable def lineMul {g g' k : H} (hg : IsGroupLikeElem R g) (hg' : IsGroupLikeElem R g') (hk : IsGroupLikeElem R k)
    (h : g * g' = k) : lineOf hg ⊗ lineOf hg' ≅ lineOf hk :=
  isoMk (TensorProduct.lid R R) <| LinearMap.congr_fun
    (f := (lineOf hk).coaction.ρ ∘ₗ (TensorProduct.lid R R).toLinearMap)
    (g := TensorProduct.map (TensorProduct.lid R R).toLinearMap .id ∘ₗ (lineOf hg ⊗ lineOf hg').coaction.ρ)
    (TensorProduct.ext' fun (v w : R) => congrArg ((v • w) ⊗ₜ[R] ·) h.symm)

/-- The line of `1` is the unit object. -/
noncomputable def lineUnit {g : H} (hg : IsGroupLikeElem R g) (h : g = 1) : lineOf hg ≅ 𝟙_ (Comod (ofBialgebra R H)) :=
  isoMk (LinearEquiv.refl R R) <| LinearMap.congr_fun
    (f := (𝟙_ (Comod (ofBialgebra R H))).coaction.ρ ∘ₗ (LinearEquiv.refl R R).toLinearMap)
    (g := TensorProduct.map (LinearEquiv.refl R R).toLinearMap .id ∘ₗ (lineOf hg).coaction.ρ)
    (LinearMap.ext fun v : R => congrArg (v ⊗ₜ[R] ·) h.symm)

end Comod

end DualQuasiBialgebra

namespace HopfTransmutation.RibbonHopf

variable {R : Type u} [CommRing R]

/-- **Different factors do not cross.** -/
theorem incl_crossing_ne : ∀ {n : ℕ} (B : Fin n → RibbonHopf R) (j l : Fin n), j ≠ l → ∀ (a : (B j).H) (b : (B l).H),
    (quasitriangular (total B).crossing).r.1 (incl B j a ⊗ₜ[R] incl B l b) =
      Coalgebra.counit (R := R) a * Coalgebra.counit (R := R) b
  | 0, _, j, _, _, _, _ => j.elim0
  | n + 1, B, j, l, h, a, b => by
    induction j using Fin.cases with
    | zero =>
      induction l using Fin.cases with
      | zero => exact absurd rfl h
      | succ l =>
        refine (prodForm_tmul (quasitriangular (B 0).crossing).r (quasitriangular (total fun j => B j.succ).crossing).r a 1 1
          (incl (fun j => B j.succ) l b)).trans ?_
        exact congrArg₂ (· * ·) (DualQuasiBialgebra.crossing_one_right (quasitriangular (B 0).crossing) a)
          ((DualQuasiBialgebra.crossing_one_left (quasitriangular (total fun j => B j.succ).crossing) _).trans (CoalgHomClass.counit_comp_apply (incl (fun j => B j.succ) l) b))
    | succ j =>
      induction l using Fin.cases with
      | zero =>
        refine (prodForm_tmul (quasitriangular (B 0).crossing).r (quasitriangular (total fun j => B j.succ).crossing).r 1 b
          (incl (fun j => B j.succ) j a) 1).trans ?_
        exact (congrArg₂ (· * ·) (DualQuasiBialgebra.crossing_one_left (quasitriangular (B 0).crossing) b)
          ((DualQuasiBialgebra.crossing_one_right (quasitriangular (total fun j => B j.succ).crossing) _).trans (CoalgHomClass.counit_comp_apply (incl (fun j => B j.succ) j) a))).trans (mul_comm _ _)
      | succ l =>
        refine (prodForm_tmul (quasitriangular (B 0).crossing).r (quasitriangular (total fun j => B j.succ).crossing).r 1 1
          (incl (fun j => B j.succ) j a) (incl (fun j => B j.succ) l b)).trans ?_
        rw [Quasitriangular.one_one, _root_.one_mul]
        exact incl_crossing_ne (fun j => B j.succ) j l (fun e => h (congrArg Fin.succ e)) a b

end HopfTransmutation.RibbonHopf

namespace QOU.QuantumUniverse.UniverseDatum

variable {R : Type u} [CommRing R] (D : UniverseDatum R)

/-- **A line and a strand do not see each other.** -/
theorem line_transparent (g : D.G) (j : Fin D.n) : Transparent (D.line g) (D.Y j) :=
  Comod.line_transparent (D.line_groupLike g)
    (fun a => (RibbonHopf.incl_crossing_ne D.factor 0 j.succ (Fin.succ_ne_zero j).symm (δ R g) a).trans
      ((congrArg (· * _) (groupLike_δ g).2).trans (_root_.one_mul _)))
    (fun a => (RibbonHopf.incl_crossing_ne D.factor j.succ 0 (Fin.succ_ne_zero j) a (δ R g)).trans
      ((congrArg (_ * ·) (groupLike_δ g).2).trans (_root_.mul_one _))) _

/-- The line of `g` crosses itself by `χ g g`. -/
theorem line_braiding (g : D.G) : (β_ (D.line g) (D.line g)).hom = (D.χ g g : R) • 𝟙 _ :=
  (Comod.line_self_braid (T := quasitriangular D.ribbon.crossing) (D.line_groupLike g)).trans
    (congrArg (· • 𝟙 _) (D.line_crossing g g))

/-- The line of `g` times the line of `h` is the line of `g h`. -/
noncomputable def lineProd (g h : D.G) : D.line g ⊗ D.line h ≅ D.line (g * h) :=
  Comod.lineMul _ _ _ (D.lineIncl_mul g h)

/-- The line of the unit charge is the unit object. -/
noncomputable def lineOne : D.line 1 ≅ 𝟙_ D.Cat :=
  Comod.lineUnit _ D.lineIncl_one

/-- Copies of a line are the line of the power. -/
noncomputable def copiesLine (g : D.G) : ∀ n : ℕ, copies (D.line g) n ≅ D.line (g ^ n)
  | 0 => D.lineOne.symm ≪≫ eqToIso (by rw [pow_zero])
  | n + 1 => whiskerLeftIso _ (copiesLine g n) ≪≫ D.lineProd g (g ^ n) ≪≫ eqToIso (by rw [pow_succ'])

/-- **A line does not see the exterior powers of a strand.** -/
theorem exterior_transparent (g : D.G) (j : Fin D.n) (hq : IsUnit (1 + ((D.strand j).q : R) ^ 2)) (i : ℕ) :
    Transparent (D.line g) (D.strandExterior j hq i).obj := by
  have h : ∀ i, Transparent (D.line g) (copies (D.Y j) i) := fun i => by
    induction i with
    | zero => exact transparent_symm (transparent_unit_left _)
    | succ i ih => exact transparent_tensor_right (D.line_transparent g j) ih
  let _ : ExactPairing (D.line g⁻¹) (D.line g) := BraidedCategory.exactPairing_swap (D.line g) (D.line g⁻¹)
  refine cancel_quotient_right (D := D.line g⁻¹) (D.strandExterior j hq i) ?_
  have n := doubleBraiding_natural (𝟙 (D.line g)) (D.strandExterior j hq i).π
  rw [id_tensorHom] at n
  rw [n, show doubleBraiding _ _ = 𝟙 _ from h i, Category.id_comp, Category.comp_id]

/-- The unit object is not zero. -/
theorem unit_ne_zero [Nontrivial R] : 𝟙 (𝟙_ D.Cat) ≠ 0 := fun h =>
  one_ne_zero (LinearMap.congr_fun (congrArg Comod.Hom.lin h) (1 : R))

/-- A product of exterior levels of two strands and a line is not zero. -/
theorem exterior_ne_zero [Nontrivial R] (i j : Fin D.n) (hi : IsUnit (1 + ((D.strand i).q : R) ^ 2))
    (hj : IsUnit (1 + ((D.strand j).q : R) ^ 2)) {a b : ℕ} (ha : a ≤ (D.strand i).k) (hb : b ≤ (D.strand j).k) (g : D.G) :
    𝟙 (((D.strandExterior i hi a).obj ⊗ (D.strandExterior j hj b).obj) ⊗ D.line g) ≠ 0 := fun h => by
  obtain ⟨⟨e⟩, he⟩ := Comod.wedge_basis (D.strand_letters i) hi a
  obtain ⟨⟨f⟩, hf⟩ := Comod.wedge_basis (D.strand_letters j) hj b
  obtain ⟨m⟩ := Fintype.card_pos_iff.1 (he ▸ Nat.choose_pos ha)
  obtain ⟨n⟩ := Fintype.card_pos_iff.1 (hf ▸ Nat.choose_pos hb)
  have z := LinearMap.congr_fun (congrArg Comod.Hom.lin h)
    (((e.tensorProduct f).tensorProduct (Module.Basis.singleton Unit R)) ((m, n), ()))
  exact ((e.tensorProduct f).tensorProduct (Module.Basis.singleton Unit R)).ne_zero ((m, n), ()) z

end QOU.QuantumUniverse.UniverseDatum
