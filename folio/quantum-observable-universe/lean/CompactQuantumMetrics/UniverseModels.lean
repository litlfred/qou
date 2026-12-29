import QOU.Core.UniverseFromStrands
import QOU.Core.QUModelCausalChirality
import MathlibExt.VacuumAlgebra

/-!
# Models of a quantum universe, and quantum observable universes

A quantum universe `U : StrandUniverse` has time and a universal frame. A model over a commutative ring `R` writes it down
in `R`-modules, and an observable universe adds the axioms of Noether and Wigner. The invariant integral enters with
the axiom W1 (Detectability): it is an integral that detects every element of the aether.

* `UniverseModel R`: a quantum universe with a strong monoidal functor to an `R`-linear balanced category `D` and a
  faithful fibre functor `D ⥤ ModuleCat R`.
* `CausalDescent`: the vacuum rings on causal prefixes, with gluing of chirality roots.
* `ObservableUniverse R`: the axioms N0, N1 and W0 to W3.
* `DualsKeepTime.moves`: if an antiparticle keeps the time of its particle, a turn moves across every pairing with an
  object that has a dual.
* `ObservableUniverse.integral_time`, `ObservableUniverse.traces_eq`: on strands with an antiparticle, the pairing `∫ab`
  keeps time, and a loop has one value.

`QUModel` and `QOUModel` (`FunctorialQOUModelsAndNaturality.lean`) are the versions with a chosen frame and a normalised
integral.

LaTeX: `def:quantum-universe-model`, `def:quantum-observable-universe`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MonObj ComonObj MathlibExt.TimeSymmetric

namespace QOU.Core.FunctorialModels

open QOU.PreTranscription.T2CausalChiralitySheaf QOU.PreTranscription.T0ChiralityPullback

universe u v u' v' w ua va

section Image

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {D : Type u'} [Category.{v'} D] [MonoidalCategory D]
  (F : C ⥤ D) [F.Monoidal] (A : C)

/-- The product of the image of the aether. -/
def aetherMul [MonObj A] : F.obj A ⊗ F.obj A ⟶ F.obj A := Functor.LaxMonoidal.μ F A A ≫ F.map μ

/-- The counit of the image of the aether. -/
def aetherCounit [ComonObj A] : F.obj A ⟶ 𝟙_ D := F.map ε ≫ Functor.OplaxMonoidal.η F

/-- The image of a map from the aether to the unit object. -/
def aetherFun {A : C} (f : A ⟶ 𝟙_ C) : F.obj A ⟶ 𝟙_ D := F.map f ≫ Functor.OplaxMonoidal.η F

end Image

/-- **Causal chirality descent**: presheaves of closed diagrams and of vacuum rings on causal prefixes, a map between
them, and gluing of chirality roots. -/
structure CausalDescent (α : Type ua) [DistribLattice α] [OrderBot α] where
  /-- The closed diagrams on causal prefixes. -/
  diagrams : MonoidPresheaf.{ua, va} α
  /-- The transcribed vacuum rings, keeping the loop value. -/
  vac : VacuumPresheaf.{ua, va} α
  /-- Transcription of closed diagrams. -/
  transcribe : ∀ a, diagrams.mon a →* vac.ring a
  transcribe_res : ∀ {a b : α} (h : a ≤ b) (x : diagrams.mon b),
    transcribe a (diagrams.res h x) = vac.res h (transcribe b x)
  /-- Chirality roots glue. -/
  descent : vac.ChiralityDescent

/-- A vacuum presheaf whose rings glue has causal chirality descent. -/
def CausalDescent.ofRingGluing {α : Type ua} [DistribLattice α] [OrderBot α] (V : VacuumPresheaf.{ua, va} α)
    (hG : V.toPresheaf.BinaryGluing) : CausalDescent.{ua, va} α where
  diagrams := V.toMonoidPresheaf
  vac := V
  transcribe _ := MonoidHom.id _
  transcribe_res _ _ := rfl
  descent := V.chiralityDescent_of_ring_gluing hG

section Duals

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [MathlibExt.BalancedCategory C]

local notation "T" => MathlibExt.BalancedCategory.twist

variable (C) in
/-- **An antiparticle keeps the time of its particle.** For an object `X` with dual `Y`, one turn can be moved across the
evaluation `Y ⊗ X ⟶ 𝟙`. This says that `T_Y` is the dual of `T_X`. -/
def DualsKeepTime : Prop :=
  ∀ (X Y : C) [ExactPairing X Y], T Y ▷ X ≫ ε_ X Y = Y ◁ T X ≫ ε_ X Y

/-- If duals keep time, one turn can be moved across every pairing with an object that has a dual. -/
theorem DualsKeepTime.moves (h : DualsKeepTime C) {Z X Y : C} [ExactPairing X Y] (e : Z ⊗ X ⟶ 𝟙_ C) :
    T Z ▷ X ≫ e = Z ◁ T X ≫ e := by
  obtain ⟨g, rfl⟩ : ∃ g : Z ⟶ Y, g ▷ X ≫ ε_ X Y = e := by
    refine ⟨tensorRightHomEquiv Z X Y (𝟙_ C) e ≫ (λ_ Y).hom, ?_⟩
    conv_rhs => rw [← (tensorRightHomEquiv Z X Y (𝟙_ C)).symm_apply_apply e]
    change _ = _ ▷ X ≫ (α_ _ _ _).hom ≫ 𝟙_ C ◁ ε_ X Y ≫ (ρ_ _).hom
    rw [comp_whiskerRight, Category.assoc, unitors_equal.symm, leftUnitor_naturality, leftUnitor_tensor_hom,
      Category.assoc, Iso.hom_inv_id_assoc]
  rw [← comp_whiskerRight_assoc, MathlibExt.BalancedCategory.twist_naturality, comp_whiskerRight_assoc, h X Y,
    whisker_exchange_assoc]

end Duals

/-- **Model of a quantum universe** over a commutative ring `R`: transcription, unit simplicity and the first-order
calculus. Causal chirality descent, the third condition on a model, is the separate structure `CausalDescent`. -/
structure UniverseModel (R : Type w) [CommRing R] where
  /-- The quantum universe. -/
  base : StrandUniverse.{u, v}
  /-- The transcribed category. -/
  D : Type u'
  [dCat : Category.{v'} D]
  [dMon : MonoidalCategory D]
  [dPre : Preadditive D]
  [dLin : CategoryTheory.Linear R D]
  [dBraided : BraidedCategory D]
  [dTime : MathlibExt.BalancedCategory D]
  /-- The transcription functor. -/
  transcribe : base.C ⥤ D
  [transcribeMonoidal : transcribe.Monoidal]
  /-- The fibre functor. -/
  fibre : D ⥤ ModuleCat.{w} R
  [fibreMonoidal : fibre.Monoidal]
  [fibreFaithful : fibre.Faithful]
  [fibreAdditive : fibre.Additive]
  [fibreLinear : fibre.Linear R]
  /-- Unit simplicity: every endomorphism of the unit object is a scalar, and in one way. -/
  unitEndEquiv : R ≃+* End (𝟙_ D)
  unitEndEquiv_apply : ∀ r, (unitEndEquiv r).asHom = r • 𝟙 (𝟙_ D)
  /-- The first-order differentials: the kernel of the product of the transcribed aether. -/
  differentialForms : Limits.KernelFork (aetherMul transcribe base.A)
  differentialForms_isLimit : Limits.IsLimit differentialForms

namespace UniverseModel

attribute [instance] dCat dMon dPre dLin dBraided dTime transcribeMonoidal fibreMonoidal fibreFaithful fibreAdditive
  fibreLinear

variable {R : Type w} [CommRing R] (M : UniverseModel.{u, v, u', v', w} R)

/-- The transcribed aether. -/
abbrev aether : M.D := M.transcribe.obj M.base.A

/-- The number `f(ab)` for elements `a`, `b` of the transcribed aether and a map `f` from the aether to the unit. -/
noncomputable def pair (f : M.base.A ⟶ 𝟙_ M.base.C) (a b : M.fibre.obj M.aether) : M.fibre.obj (𝟙_ M.D) :=
  (M.fibre.map (aetherMul M.transcribe M.base.A ≫ aetherFun M.transcribe f)).hom
    ((Functor.LaxMonoidal.μ M.fibre M.aether M.aether).hom (a ⊗ₜ[R] b))

end UniverseModel

/-- **Quantum observable universe**: a model of a quantum universe with the axioms N0 and N1 of Noether and W0 to W3 of
Wigner. -/
structure ObservableUniverse (R : Type w) [CommRing R] extends UniverseModel.{u, v, u', v', w} R where
  /-- **W0 (Antiparticles)**: every object with finitely generated projective fibre has duals. -/
  rigid : ∀ W : D, Module.Finite R (fibre.obj W) → Module.Projective R (fibre.obj W) →
    Nonempty (HasLeftDual W) ∧ Nonempty (HasRightDual W)
  /-- An antiparticle keeps the time of its particle, `T_{X^∨} = (T_X)^∨`. -/
  time_dual : DualsKeepTime base.C
  /-- **W1 (Detectability)**: the integral. -/
  integral : base.A ⟶ 𝟙_ base.C
  integral_left : LeftInvariant integral
  integral_right : RightInvariant integral
  /-- The integral detects every element: if `∫ab = 0` for every `b`, then `a = 0`. -/
  detects : ∀ a, (∀ b, toUniverseModel.pair integral a b = 0) → a = 0
  /-- **N1 (No hidden symmetry)**: the reduced adjoint object. -/
  adjointObj : D
  adjointIncl : adjointObj ⟶ transcribe.obj base.A
  adjoint_mono : Mono adjointIncl
  adjoint_augmented : adjointIncl ≫ aetherCounit transcribe base.A = 0
  adjoint_nontrivial : adjointIncl ≠ 0
  adjoint_vanishing : Subsingleton (𝟙_ D ⟶ adjointObj)
  /-- The fundamental object. -/
  fundamental : base.C
  exteriorSquare : D
  /-- The volume form. -/
  exteriorSquareProj : transcribe.obj fundamental ⊗ transcribe.obj fundamental ⟶ exteriorSquare
  exteriorSquare_epi : Epi exteriorSquareProj
  volumeIso : exteriorSquare ≅ 𝟙_ D
  /-- One turn of the fundamental object. -/
  turn : Rˣ
  turn_fundamental : MathlibExt.BalancedCategory.twist (transcribe.obj fundamental) =
    (turn : R) • 𝟙 (transcribe.obj fundamental)
  /-- **W2 (Antisymmetry)**. -/
  antisymmetry : (β_ (transcribe.obj fundamental) (transcribe.obj fundamental)).hom ≫ exteriorSquareProj =
    (-((turn⁻¹ : Rˣ) : R)) • exteriorSquareProj
  /-- The coform, adjoint to the volume form. -/
  coform : 𝟙_ D ⟶ transcribe.obj fundamental ⊗ transcribe.obj fundamental
  coform_snake_left : (λ_ (transcribe.obj fundamental)).inv ≫ coform ▷ transcribe.obj fundamental ≫ (α_ _ _ _).hom ≫
    transcribe.obj fundamental ◁ (exteriorSquareProj ≫ volumeIso.hom) ≫ (ρ_ (transcribe.obj fundamental)).hom =
      𝟙 (transcribe.obj fundamental)
  coform_snake_right : (ρ_ (transcribe.obj fundamental)).inv ≫ transcribe.obj fundamental ◁ coform ≫
    (α_ _ _ _).inv ≫ (exteriorSquareProj ≫ volumeIso.hom) ▷ transcribe.obj fundamental ≫
      (λ_ (transcribe.obj fundamental)).hom = 𝟙 (transcribe.obj fundamental)
  /-- **N0 (Noether's vacuum axiom)**. -/
  vacuumNoetherian : MathlibExt.VacuumAlgebra.IsNoetherianAlg
    (MathlibExt.VacuumAlgebra.Vac R (MathlibExt.VacuumAlgebra.transcribedCoform fibre coform))
  /-- **W3 (Chirality)**. -/
  chirality : (transcribe ⋙ fibre).map ((β_ fundamental fundamental).hom ≫ (β_ fundamental fundamental).hom) ≠
    𝟙 ((transcribe ⋙ fibre).obj (fundamental ⊗ fundamental))

namespace ObservableUniverse

variable {R : Type w} [CommRing R] (M : ObservableUniverse.{u, v, u', v', w} R)

/-- **The integral and time.** On a strand `j : B ⟶ A` that has an antiparticle, exchanging the two factors of `∫ab` costs
one turn of either of them, and a turn can be moved from one to the other. -/
theorem integral_time {B B' : M.base.C} [ExactPairing B B'] (j : B ⟶ M.base.A) :
    Exchange ((j ⊗ₘ j) ≫ μ[M.base.A] ≫ M.integral) ∧ SelfAdjoint ((j ⊗ₘ j) ≫ μ[M.base.A] ≫ M.integral) := by
  have hs : SelfAdjoint ((j ⊗ₘ j) ≫ μ[M.base.A] ≫ M.integral) := M.time_dual.moves (Y := B') _
  exact ⟨M.base.exchange_restrict_left j hs, hs⟩

/-- **A loop has one value.** On a strand of the aether where the pairing `∫ab` is perfect, the left and right closures of
every process agree. -/
theorem traces_eq {B : M.base.C} (j : B ⟶ M.base.A) {c : 𝟙_ M.base.C ⟶ B ⊗ B}
    (hl : B ◁ c ≫ (α_ B B B).inv ≫ ((j ⊗ₘ j) ≫ μ[M.base.A] ≫ M.integral) ▷ B = (ρ_ B).hom ≫ (λ_ B).inv)
    (hr : c ▷ B ≫ (α_ B B B).hom ≫ B ◁ ((j ⊗ₘ j) ≫ μ[M.base.A] ≫ M.integral) = (λ_ B).hom ≫ (ρ_ B).inv) (g : B ⟶ B) :
    c ≫ g ▷ B ≫ (j ⊗ₘ j) ≫ μ[M.base.A] ≫ M.integral = c ≫ B ◁ g ≫ (j ⊗ₘ j) ≫ μ[M.base.A] ≫ M.integral :=
  M.base.traces_eq j hl hr (letI : ExactPairing B B := ⟨c, _, hl, hr⟩; M.time_dual B B) g

end ObservableUniverse

end QOU.Core.FunctorialModels
