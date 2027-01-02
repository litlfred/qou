import CompactQuantumMetrics.DatumCharges
import CompactQuantumMetrics.DatumUniverse
import CompactQuantumMetrics.OqSLTower

/-!
# The strands and the lines of a datum generate its quantum universe

`D` is a datum over a field (`IsField R`), and no `q`-integer `1 + q² + ⋯ + q^(2(m-1))`, `m ≥ 1`, of a strand is zero.

* `spanned_total`: `Spanned` passes to the product of a finite family.
* `UniverseDatum.generated`, `UniverseDatum.generated_of_dual`: every object with finite-dimensional module, so every
  object with a dual, is built from the strands `D.Y j` and the lines `D.line g` by tensor products, finite sums and summands.
* `UniverseDatum.generated_of_dual_line`: if every charge is a power of one charge, one line and its dual are enough.
* `UniverseDatum.exists_eq_smul_id`: every endomorphism of a simple object is a scalar.
* `StrandDatum.Generic.qIntNeZero`: over a field, `Generic` implies the condition on the `q`-integers.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra HopfTransmutation
open MathlibExt.ForceOfAStrand MathlibExt.HopfIntegral QOU.AlgebraicSubstrate.OqMat

universe u

namespace HopfTransmutation.RibbonHopf

variable {R : Type u} [CommRing R]

/-- **The product of a finite family** has the property if every factor has it, with the generators of all factors. -/
theorem spanned_total (hR : IsField R) : ∀ {n : ℕ} (B : Fin n → RibbonHopf R) (P : ∀ j, Generators R (B j).H),
    (∀ j, Spanned (P j)) → Spanned (K := R) (H := (total B).H) fun H'' _ _ f S => ∀ j, P j H'' (f.comp (incl B j)) S
  | 0, _, _, _ => (spanned_base R).mono fun _ _ _ _ _ _ => trivial
  | _ + 1, B, P, h =>
    ((h 0).tensor hR (spanned_total hR (fun j => B j.succ) (fun j => P j.succ) fun j => h j.succ)).mono
      fun _ _ _ _ _ hS => ⟨hS 0, fun j => hS j.succ⟩

end HopfTransmutation.RibbonHopf

namespace QOU.QuantumUniverse

/-- Over a field, a generic strand has no vanishing `q`-integer. -/
theorem StrandDatum.Generic.qIntNeZero {R : Type u} [CommRing R] {s : StrandDatum R} (h : s.Generic) : QIntNeZero s.q :=
  fun m hm h0 => h.not_root (2 * m) (by omega) (by
    have h1 := geom_sum_mul ((s.q : R) ^ 2) m
    rw [h0, zero_mul, ← pow_mul] at h1
    exact sub_eq_zero.1 h1.symm)

/-- The image of the strand along a homomorphism, as the object of a corepresentation. -/
noncomputable def alongStrandIso {R : Type u} [CommRing R] (q : Rˣ) (n : ℕ) {H : Type u} [Ring H] [Bialgebra R H]
    (f : OqSL R q n →ₐc[R] H) : Comod.along f (QOU.AlgebraicSubstrate.OqMat.strand R q n) ≅ ((strandCorep q n).map f).obj :=
  Corep.isoOfBasis ((strandCorep q n).map f) ((QOU.AlgebraicSubstrate.OqMat.strand R q n).coaction.push (f : OqSL R q n →ₗc[R] H)) fun j => by
    have h1 := strandρ_basis R q n j
    simp only [Pi.basisFun_apply] at h1
    refine (congrArg (TensorProduct.map .id (f : OqSL R q n →ₗc[R] H).toLinearMap) h1).trans ?_
    rw [map_sum]; rfl

/-- The line of a group-like element, as the object of a corepresentation. -/
noncomputable def lineOfIso {R : Type u} [CommRing R] {H : Type u} [Ring H] [Bialgebra R H] {g : H} (hg : IsGroupLikeElem R g)
    (T : Corep R H Unit) (h : T.t () () = g) : Comod.lineOf hg ≅ T.obj :=
  isoMk' (X := Comod.lineOf hg) (Y := T.obj) (LinearEquiv.funUnique Unit R R).symm <| by
    have h1 : (LinearEquiv.funUnique Unit R R).symm.toLinearMap 1 = Pi.single () 1 := by funext i; simp
    refine LinearMap.congr_fun (f := LinearMap.rTensor H _ ∘ₗ (TensorProduct.mk R R H).flip g) (g := T.ρ ∘ₗ _)
      (LinearMap.ext_ring ?_)
    rw [LinearMap.comp_apply, LinearMap.comp_apply, h1, Corep.ρ_single, Fintype.sum_unique, LinearMap.flip_apply,
      TensorProduct.mk_apply, LinearMap.rTensor_tmul, h1]
    exact congrArg (_ ⊗ₜ[R] ·) h.symm

namespace UniverseDatum

variable {R : Type u} [CommRing R] (D : UniverseDatum R)

/-- **The strands and the lines of the datum.** -/
inductive IsStrandOrLine : D.Cat → Prop
  | strand (j : Fin D.n) : IsStrandOrLine (D.Y j)
  | line (g : D.G) : IsStrandOrLine (D.line g)

/-- The generators of the factors: the charges, then the strands. -/
noncomputable def factorGenerators : ∀ j, Generators R (D.factor j).H :=
  Fin.cases (motive := fun j => Generators R (D.factor j).H)
    (fun _ _ _ f S => ∀ g : D.G, Generated S ((Corep.groupLike R g).map (H := MonoidAlgebra R D.G) f).obj)
    fun j _ _ _ f S => Generated S ((strandCorep (D.strand j).q (D.strand j).k).map f).obj

theorem spanned_ribbon (hR : IsField R) (h : ∀ j, QIntNeZero (D.strand j).q) :
    Spanned (K := R) (H := D.ribbon.H) fun H'' _ _ f S => ∀ j, D.factorGenerators j H'' (f.comp (RibbonHopf.incl D.factor j)) S :=
  RibbonHopf.spanned_total hR D.factor D.factorGenerators fun j => by
    induction j using Fin.cases with
    | zero => exact spanned_line R D.G
    | succ j => exact spanned_strand hR (h j) (one_le_two.trans (D.strand j).two_le)

/-- **The strands and the lines generate every finite-dimensional object.** -/
theorem generated (hR : IsField R) (h : ∀ j, QIntNeZero (D.strand j).q) (X : D.Cat) [Module.Finite R X.carrier] :
    Generated D.IsStrandOrLine X :=
  (D.spanned_ribbon hR h).generated hR (S := D.IsStrandOrLine) (fun j => by
    induction j using Fin.cases with
    | zero => exact fun g => generated_of_iso (.gen (.line g)) (lineOfIso (D.line_groupLike g) _ rfl).symm
    | succ j => exact generated_of_iso (.gen (.strand j)) (alongStrandIso _ _ (D.strandIncl j)).symm) X

/-- **The strands and the lines generate every object with a dual.** -/
theorem generated_of_dual (hR : IsField R) (h : ∀ j, QIntNeZero (D.strand j).q) (X Y : D.Cat) [ExactPairing X Y] :
    Generated D.IsStrandOrLine X := by
  have : Module.Finite R X.carrier := MathlibExt.DualizableFibre.finite_of_exactPairing (Comod.forget _) X Y
  exact D.generated hR h X

/-- **One line.** If every charge is a power of `c`, the strands with the line of `c` and its dual generate every object with a
dual. -/
theorem generated_of_dual_line (hR : IsField R) (h : ∀ j, QIntNeZero (D.strand j).q) {c : D.G} (hc : ∀ g, ∃ m : ℤ, c ^ m = g)
    (X Y : D.Cat) [ExactPairing X Y] :
    Generated (fun A => (∃ j, A = D.Y j) ∨ A = D.line c ∨ A = D.line c⁻¹) X := by
  have pow : ∀ g, (D.line g = D.line c ∨ D.line g = D.line c⁻¹) → ∀ n : ℕ,
      Generated (fun A => (∃ j, A = D.Y j) ∨ A = D.line c ∨ A = D.line c⁻¹) (D.line (g ^ n)) := fun g hg n => by
    induction n with
    | zero => exact generated_of_iso .vacuum (eqToIso (congrArg D.line (pow_zero g)) ≪≫ D.lineOne)
    | succ n ih =>
      exact generated_of_iso (.tensor ih (.gen (.inr hg))) (eqToIso (congrArg D.line (pow_succ g n)) ≪≫ (D.lineProd _ _).symm)
  refine generated_trans (fun A hA => ?_) (D.generated_of_dual hR h X Y)
  cases hA with
  | strand j => exact .gen (.inl ⟨j, rfl⟩)
  | line g =>
    obtain ⟨m, rfl⟩ := hc g
    obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
    · rw [zpow_natCast]; exact pow c (.inl rfl) n
    · rw [zpow_neg, zpow_natCast, ← inv_pow]; exact pow c⁻¹ (.inr rfl) n

/-- **Every endomorphism of a simple object is a scalar.** -/
theorem exists_eq_smul_id (hR : IsField R) (h : ∀ j, QIntNeZero (D.strand j).q) {X : D.Cat} (hX : Simple X) (f : X ⟶ X) :
    ∃ c : R, f = c • 𝟙 X :=
  (D.spanned_ribbon hR h).exists_eq_smul_id hR hX f

end UniverseDatum

end QOU.QuantumUniverse
