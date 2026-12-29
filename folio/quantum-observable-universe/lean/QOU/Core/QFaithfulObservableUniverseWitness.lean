/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.CategoricalFoundations
import QOU.Core.FibreRankChirality
import MathlibExt.VacuumAlgebra
import QOU.Core.FreeFinRigid
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A `q`-Faithful Non-Symmetric Quantum Observable Universe over `[CommRing R]` (`qou-6qbv`, `qou-b5w7`)

This module constructs a genuine, non-vacuous, **`q`-faithful** witness of
`QOU.QuantumObservableUniverse.{w + 1, w, w} R` over **any** nontrivial commutative
Noetherian ring `R` with a unit `q` (`unitQOU`).  For `q ^ 2 ≠ 1` its fundamental object is
two-strand chiral (`QOU.Core.QuantumObservableUniverse.exists_instance`).  The Hopf–Haar object `M₂(R)`
has a Frobenius form, and no invariant integral; `prop:quantum-observable-universe-exists`, which asks for
one, is `QOU.GroupAlgebraObservableUniverse.exists_qouModel`.

## Resolution of the Four `2026-11-27` Structural Obstructions

1. **Module-category obstruction (`QOU.WitnessObstruction.no_qou_on_moduleCat`):**
   `Hom_C(𝟙, -)` must not reflect zero objects. In our weight-graded ribbon category `CartanCat R u`,
   `Hom_C(𝟙, W) ≅ W_{(0,0)}`, which vanishes on any pure non-zero-weight object without forcing `W = 0`.
2. **Snake dualizability (`FrobeniusHopfData.pairing_snake_left/right`):**
   `A` must be a finite projective/free object (`O_q(SU(2))` has infinite rank). Here `A = End(U) ≅ M₂(R)`
   has finite free rank `4`.
3. **`q`-faithfulness & non-symmetry (ruling out `QOU.Z2Witness`):**
   `Rep_R(ℤ/2)` sits at `q = 1` (`β² = id`, `θ = 𝟙`). Here `CartanCat R u` (`u = q ∈ Rˣ`) equips
   the Lorentzian weight lattice `Wt = ℤ × ℤ` with `B((a₁, a₂), (b₁, b₂)) = a₁ b₁ - a₂ b₂`,
   Joyal–Street bicharacter braiding `β_{X, Y}(x_a ⊗ y_b) = q^{B(a, b)} (y_b ⊗ x_a)`, and quadratic
   balancing twist `θ_X(x_a) = q^{B(a, a)} x_a`:
   - On the spin-`1/2` weight doublet `Vf = R_{(1,0)} ⊕ R_{(-1,0)}`, **`θ_Vf = q • 𝟙_Vf`**
     (`twistScalar = q`, `twistScalarInv = qinv`), **`(β_ Vf Vf)² ≠ 𝟙`** (`braiding_not_symmetric_on_Vf`,
     using `q² ≠ 1`), and **`(β_ Vf Vf).hom ≫ detV = (-qinv) • detV`** (`Λ²Vf ≅ 𝟙_C`);
   - Between `Vf` and the reduced adjoint `Ad(A) = R_{(2,2)} ⊕ R_{(-2,-2)}`, the double braiding
     acts by `q^{±4} ≠ 1` (`fundamental_adjoint_monodromy_nontrivial`, using `q⁴ ≠ 1`).
4. **Involutive braided antipode obstruction (`QOU.EndVObstruction.endV_antipode_obstruction`):**
   Placing `A = End(U)` on the null-cone doublet `U = R_{(1,1)} ⊕ R_{(-1,-1)}` puts `E_{00}, E_{11}`
   in weight `(0, 0)` and root generators `E_{01}, E_{10}` in null weights `±(2, 2)` where
   `B(±(2, 2), ±(2, 2)) = 0`, while keeping `B((1, 0), (2, 2)) = 2 ≠ 0` against `Vf`. The
   **symplectic adjugate involution** `S([[a, b], [c, d]]) = [[d, -b], [-c, a]]` then satisfies
   **all 15 `FrobeniusHopfData` axioms** (including `S² = id` and `frobenius_symmetric`) over every
   commutative ring `R`, with rank-12 universal 1-forms `Ω¹(A) = ker μ` split explicitly via
   `secL(E_{il}) = E_{i0} ⊗ E_{0l}`.

-- Ref: [leitner2026] prop:quantum-observable-universe-exists, beans qou-6qbv & qou-b5w7
-- Ref: [joyal1993] Joyal & Street, Braided tensor categories, Adv. Math. 102 (1993), Theorem 3.3
-- Ref: [kassel1995] Kassel, Quantum Groups (Springer GTM 155), §IX
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct Module

universe w

-- Lean v4.35 port (as in #9400): the full-subcategory carriers `(X ⊗ Y).V` and `X.V ⊗ Y.V`
-- agree only past instance transparency.
set_option backward.isDefEq.respectTransparency false

namespace QOU.QFaithfulWitness
open _root_.MathlibExt

open QOU.FreeFin

/-- Weight lattice `(ℤ × ℤ) × (ℤ × ℤ)`: the signature `(1, 1)` Lorentzian Cartan plane, in which `V` and `A`
live, and an orthogonal colour plane carrying the `A₂` Cartan form, in which the colour fundamental `W`
lives (`QOU.FlavouredWitness`). -/
abbrev Wt : Type := (ℤ × ℤ) × (ℤ × ℤ)

/-- Bi-additive pairing: Lorentzian `a₁ b₁ - a₂ b₂` on the first plane plus the `A₂` Cartan form
`2a₃b₃ - a₃b₄ - a₄b₃ + 2a₄b₄` on the colour plane. -/
def lorentzForm (a b : Wt) : ℤ :=
  a.1.1 * b.1.1 - a.1.2 * b.1.2 +
    (2 * a.2.1 * b.2.1 - a.2.1 * b.2.2 - a.2.2 * b.2.1 + 2 * a.2.2 * b.2.2)

/-- Associated quadratic twist exponent `Q(a) = B(a, a) = a₁² - a₂²`. -/
def quadForm (a : Wt) : ℤ := lorentzForm a a

lemma lorentzForm_add_left (a b c : Wt) :
    lorentzForm (a + b) c = lorentzForm a c + lorentzForm b c := by
  dsimp [lorentzForm]; ring

lemma lorentzForm_add_right (a b c : Wt) :
    lorentzForm a (b + c) = lorentzForm a b + lorentzForm a c := by
  dsimp [lorentzForm]; ring

lemma quadForm_zero : quadForm (0 : Wt) = 0 := rfl

lemma quadForm_add (a b : Wt) :
    quadForm (a + b) = lorentzForm a b + lorentzForm b a + quadForm a + quadForm b := by
  dsimp [quadForm, lorentzForm]; ring

/-! ## §1 Preadditive, Linear, and Adjoint-Mate Helpers on `FreeFinModuleCat R` -/

section FreeFinHelpers

variable {R : Type w} [CommRing R]

/-- Package a free finite `R`-module into `FreeFinModuleCat R`. -/
abbrev ff (M : Type w) [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M] :
    FreeFinModuleCat R :=
  ⟨ModuleCat.of R M, ‹_›, ‹_›⟩

instance : MonoidalPreadditive (FreeFinModuleCat R) where
  whiskerLeft_zero {X Y Z} := by
    ext1
    exact MonoidalPreadditive.whiskerLeft_zero (C := ModuleCat R) (X := X.obj) (Y := Y.obj)
      (Z := Z.obj)
  zero_whiskerRight {X Y Z} := by
    ext1
    exact MonoidalPreadditive.zero_whiskerRight (C := ModuleCat R) (X := X.obj) (Y := Y.obj)
      (Z := Z.obj)
  whiskerLeft_add {X _ _} f g := by
    ext1
    exact MonoidalPreadditive.whiskerLeft_add (C := ModuleCat R) (X := X.obj) f.hom g.hom
  add_whiskerRight {_ _ Z} f g := by
    ext1
    exact MonoidalPreadditive.add_whiskerRight (C := ModuleCat R) f.hom g.hom (Z := Z.obj)

instance : MonoidalLinear R (FreeFinModuleCat R) where
  whiskerLeft_smul X {_ _} c f := by
    ext1
    exact MonoidalLinear.whiskerLeft_smul (C := ModuleCat R) X.obj c f.hom
  smul_whiskerRight c {_ _} f Z := by
    ext1
    exact MonoidalLinear.smul_whiskerRight (C := ModuleCat R) c f.hom Z.obj

@[simp] lemma ff_hom_id (X : FreeFinModuleCat R) :
    (𝟙 X : X ⟶ X).hom.hom = LinearMap.id := rfl
@[simp] lemma ff_hom_comp {X Y Z : FreeFinModuleCat R} (f : X ⟶ Y) (g : Y ⟶ Z) :
    (f ≫ g).hom.hom = g.hom.hom ∘ₗ f.hom.hom := rfl
@[simp] lemma ff_hom_smul {X Y : FreeFinModuleCat R} (r : R) (f : X ⟶ Y) :
    (r • f).hom.hom = r • f.hom.hom := rfl
@[simp] lemma ff_hom_zero (X Y : FreeFinModuleCat R) : (0 : X ⟶ Y).hom.hom = 0 := rfl
@[simp] lemma ff_hom_add {X Y : FreeFinModuleCat R} (f g : X ⟶ Y) :
    (f + g).hom.hom = f.hom.hom + g.hom.hom := rfl
@[simp] lemma fh_hom_eq {X Y : FreeFinModuleCat R} (L : X.obj →ₗ[R] Y.obj) :
    (fh L).hom.hom = L := rfl

@[simp] lemma ff_comp_apply {X Y Z : FreeFinModuleCat R} (f : X ⟶ Y) (g : Y ⟶ Z) (x : X.obj) :
    (f ≫ g).hom x = g.hom (f.hom x) := rfl
@[simp] lemma ff_smul_apply {X Y : FreeFinModuleCat R} (r : R) (f : X ⟶ Y) (x : X.obj) :
    (r • f).hom x = r • f.hom x := rfl
@[simp] lemma ff_add_apply {X Y : FreeFinModuleCat R} (f g : X ⟶ Y) (x : X.obj) :
    (f + g).hom x = f.hom x + g.hom x := rfl
@[simp] lemma ff_zero_apply {X Y : FreeFinModuleCat R} (x : X.obj) :
    (0 : X ⟶ Y).hom x = 0 := rfl
@[simp] lemma ff_id_apply (X : FreeFinModuleCat R) (x : X.obj) :
    (𝟙 X : X ⟶ X).hom x = x := rfl
@[simp] lemma fh_apply {X Y : FreeFinModuleCat R} (L : X.obj →ₗ[R] Y.obj) (x : X.obj) :
    (fh L).hom x = L x := rfl

lemma ff_hom_sum {ι : Type*} (s : Finset ι) {X Y : FreeFinModuleCat R} (f : ι → (X ⟶ Y)) :
    ((∑ i ∈ s, f i : X ⟶ Y).hom.hom : X.obj →ₗ[R] Y.obj) =
      ∑ i ∈ s, ((f i).hom.hom : X.obj →ₗ[R] Y.obj) := by
  induction s using Finset.cons_induction with
  | empty => rfl
  | cons a s ha ih => rw [Finset.sum_cons ha, ff_hom_add, ih, Finset.sum_cons ha]

lemma fh_zero {X Y : FreeFinModuleCat R} : (0 : X ⟶ Y) = fh 0 := rfl
lemma fh_add {X Y : FreeFinModuleCat R} (f g : X.obj →ₗ[R] Y.obj) : fh f + fh g = fh (f + g) := rfl
lemma fh_smul {X Y : FreeFinModuleCat R} (r : R) (f : X.obj →ₗ[R] Y.obj) : r • fh f = fh (r • f) := rfl
lemma fh_hom {X Y : FreeFinModuleCat R} (f : X ⟶ Y) : f = fh f.hom.hom := rfl

lemma tensorHom_zero_left {X₁ Y₁ X₂ Y₂ : FreeFinModuleCat R} (g : X₂ ⟶ Y₂) :
    ((0 : X₁ ⟶ Y₁) ⊗ₘ g) = 0 := by
  rw [tensorHom_def, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp]

lemma tensorHom_zero_right {X₁ Y₁ X₂ Y₂ : FreeFinModuleCat R} (f : X₁ ⟶ Y₁) :
    (f ⊗ₘ (0 : X₂ ⟶ Y₂)) = 0 := by
  rw [tensorHom_def, MonoidalPreadditive.whiskerLeft_zero, Limits.comp_zero]

lemma tensorHom_add_left {X₁ Y₁ X₂ Y₂ : FreeFinModuleCat R} (f₁ f₂ : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    ((f₁ + f₂) ⊗ₘ g) = (f₁ ⊗ₘ g) + (f₂ ⊗ₘ g) := by
  rw [tensorHom_def, tensorHom_def, tensorHom_def, MonoidalPreadditive.add_whiskerRight,
    Preadditive.add_comp]

lemma tensorHom_add_right {X₁ Y₁ X₂ Y₂ : FreeFinModuleCat R} (f : X₁ ⟶ Y₁) (g₁ g₂ : X₂ ⟶ Y₂) :
    (f ⊗ₘ (g₁ + g₂)) = (f ⊗ₘ g₁) + (f ⊗ₘ g₂) := by
  rw [tensorHom_def, tensorHom_def, tensorHom_def, MonoidalPreadditive.whiskerLeft_add,
    Preadditive.comp_add]

lemma tensorHom_smul_left {X₁ Y₁ X₂ Y₂ : FreeFinModuleCat R} (r : R) (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    ((r • f) ⊗ₘ g) = r • (f ⊗ₘ g) := by
  rw [tensorHom_def, tensorHom_def, MonoidalLinear.smul_whiskerRight, Linear.smul_comp]

lemma tensorHom_smul_right {X₁ Y₁ X₂ Y₂ : FreeFinModuleCat R} (r : R) (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    (f ⊗ₘ (r • g)) = r • (f ⊗ₘ g) := by
  rw [tensorHom_def, tensorHom_def, MonoidalLinear.whiskerLeft_smul, Linear.comp_smul]

lemma tensorHom_sum_left {ι : Type*} (s : Finset ι) {X₁ Y₁ X₂ Y₂ : FreeFinModuleCat R}
    (f : ι → (X₁ ⟶ Y₁)) (g : X₂ ⟶ Y₂) :
    ((∑ i ∈ s, f i) ⊗ₘ g) = ∑ i ∈ s, (f i ⊗ₘ g) := by
  induction s using Finset.cons_induction with
  | empty => rw [Finset.sum_empty, Finset.sum_empty, tensorHom_zero_left]
  | cons a s ha ih => rw [Finset.sum_cons ha, tensorHom_add_left, ih, Finset.sum_cons ha]

lemma tensorHom_sum_right {ι : Type*} (s : Finset ι) {X₁ Y₁ X₂ Y₂ : FreeFinModuleCat R}
    (f : X₁ ⟶ Y₁) (g : ι → (X₂ ⟶ Y₂)) :
    (f ⊗ₘ (∑ i ∈ s, g i)) = ∑ i ∈ s, (f ⊗ₘ g i) := by
  induction s using Finset.cons_induction with
  | empty => rw [Finset.sum_empty, Finset.sum_empty, tensorHom_zero_right]
  | cons a s ha ih => rw [Finset.sum_cons ha, tensorHom_add_right, ih, Finset.sum_cons ha]

lemma whiskerRight_eq_tensorHom_id {W₁ W₂ Z : FreeFinModuleCat R} (g : W₁ ⟶ W₂) :
    (g ▷ Z) = (g ⊗ₘ 𝟙 Z) := by
  simp [tensorHom_def]

lemma whiskerLeft_eq_id_tensorHom {Y W₁ W₂ : FreeFinModuleCat R} (g : W₁ ⟶ W₂) :
    (Y ◁ g) = (𝟙 Y ⊗ₘ g) := by
  simp [tensorHom_def]

lemma rightAdjointMate_zero_ff {X Y : FreeFinModuleCat R} :
    ((0 : X ⟶ Y)ᘁ) = (0 : Yᘁ ⟶ Xᘁ) := by
  unfold rightAdjointMate
  simp

lemma rightAdjointMate_add_ff {X Y : FreeFinModuleCat R} (f g : X ⟶ Y) :
    ((f + g)ᘁ) = (fᘁ) + (gᘁ) := by
  unfold rightAdjointMate
  simp [MonoidalPreadditive.add_whiskerRight, MonoidalPreadditive.whiskerLeft_add,
    Preadditive.add_comp, Preadditive.comp_add]

lemma rightAdjointMate_sum_ff {ι : Type*} (s : Finset ι) {X Y : FreeFinModuleCat R}
    (f : ι → (X ⟶ Y)) :
    ((∑ i ∈ s, f i)ᘁ) = ∑ i ∈ s, ((f i)ᘁ) := by
  induction s using Finset.cons_induction with
  | empty => rw [Finset.sum_empty, Finset.sum_empty, rightAdjointMate_zero_ff]
  | cons a s ha ih => rw [Finset.sum_cons ha, rightAdjointMate_add_ff, ih, Finset.sum_cons ha]

end FreeFinHelpers

/-! ## §2 The Lorentzian Cartan–Torus Ribbon Category `CartanCat R u` -/

/-- Objects of `CartanCat R u`: free finite `R`-modules equipped with a complete orthogonal family
of weight idempotents indexed by `Wt = ℤ × ℤ`. -/
structure CartanCat (R : Type w) [CommRing R] (u : Rˣ) where
  /-- Underlying free finite `R`-module. -/
  V : FreeFinModuleCat.{w} R
  /-- Finite support of weights. -/
  supp : Finset Wt
  /-- Weight-space projector `P_g : V ⟶ V`. -/
  wtProj : Wt → (V ⟶ V)
  /-- Projectors vanish outside `supp`. -/
  wtProj_outside : ∀ g : Wt, g ∉ supp → wtProj g = 0
  /-- Pairwise orthogonality and idempotence `P_g ≫ P_h = δ_{g,h} P_g`. -/
  wtProj_mul : ∀ g h : Wt, wtProj g ≫ wtProj h = if g = h then wtProj g else 0
  /-- Completeness `∑_{g ∈ supp} P_g = 𝟙_V`. -/
  wtProj_sum : ∑ g ∈ supp, wtProj g = 𝟙 V

namespace CartanCat

section Spine

variable {R : Type w} [CommRing R] {u : Rˣ}

/-- Weight-preserving `R`-linear morphisms in `CartanCat R u`. -/
structure Hom (X Y : CartanCat R u) where
  /-- Underlying morphism in `FreeFinModuleCat R`. -/
  hom : X.V ⟶ Y.V
  /-- Weight equivariance `P_g ≫ f = f ≫ Q_g`. -/
  comm : ∀ g : Wt, X.wtProj g ≫ hom = hom ≫ Y.wtProj g

lemma Hom.ext {X Y : CartanCat R u} {f g : Hom X Y} (h : f.hom = g.hom) : f = g := by
  cases f; cases g; cases h; rfl

instance : Category.{w} (CartanCat R u) where
  Hom := Hom
  id X := ⟨𝟙 X.V, fun _ => by simp⟩
  comp f g := ⟨f.hom ≫ g.hom, fun w => by
    rw [← Category.assoc, f.comm w, Category.assoc, g.comm w, Category.assoc]⟩
  id_comp _ := by apply Hom.ext; simp
  comp_id _ := by apply Hom.ext; simp
  assoc _ _ _ := by apply Hom.ext; simp

@[simp] lemma id_hom (X : CartanCat R u) : (𝟙 X : X ⟶ X).hom = 𝟙 X.V := rfl
@[simp] lemma comp_hom {X Y Z : CartanCat R u} (f : X ⟶ Y) (g : Y ⟶ Z) :
    (f ≫ g).hom = f.hom ≫ g.hom := rfl

lemma hom_ext {X Y : CartanCat R u} {f g : X ⟶ Y} (h : f.hom = g.hom) : f = g :=
  Hom.ext h

instance (X Y : CartanCat R u) : Zero (X ⟶ Y) := ⟨⟨0, fun _ => by simp⟩⟩
instance (X Y : CartanCat R u) : Add (X ⟶ Y) :=
  ⟨fun f g => ⟨f.hom + g.hom, fun w => by rw [Preadditive.comp_add, Preadditive.add_comp, f.comm, g.comm]⟩⟩
instance (X Y : CartanCat R u) : Neg (X ⟶ Y) :=
  ⟨fun f => ⟨-f.hom, fun w => by rw [Preadditive.comp_neg, Preadditive.neg_comp, f.comm]⟩⟩
instance (X Y : CartanCat R u) : Sub (X ⟶ Y) :=
  ⟨fun f g => ⟨f.hom - g.hom, fun w => by rw [Preadditive.comp_sub, Preadditive.sub_comp, f.comm, g.comm]⟩⟩
instance (X Y : CartanCat R u) : SMul ℕ (X ⟶ Y) :=
  ⟨fun n f => ⟨n • f.hom, fun w => by rw [Preadditive.comp_nsmul, Preadditive.nsmul_comp, f.comm]⟩⟩
instance (X Y : CartanCat R u) : SMul ℤ (X ⟶ Y) :=
  ⟨fun n f => ⟨n • f.hom, fun w => by rw [Preadditive.comp_zsmul, Preadditive.zsmul_comp, f.comm]⟩⟩

@[simp] lemma zero_hom (X Y : CartanCat R u) : (0 : X ⟶ Y).hom = 0 := rfl
@[simp] lemma add_hom {X Y : CartanCat R u} (f g : X ⟶ Y) : (f + g).hom = f.hom + g.hom := rfl
@[simp] lemma neg_hom {X Y : CartanCat R u} (f : X ⟶ Y) : (-f).hom = -f.hom := rfl
@[simp] lemma sub_hom {X Y : CartanCat R u} (f g : X ⟶ Y) : (f - g).hom = f.hom - g.hom := rfl

instance (X Y : CartanCat R u) : AddCommGroup (X ⟶ Y) :=
  Function.Injective.addCommGroup Hom.hom (fun _ _ h => Hom.ext h)
    rfl (fun _ _ => rfl) (fun _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl)

instance : Preadditive (CartanCat R u) where
  add_comp _ _ _ _ _ _ := by apply Hom.ext; simp [Preadditive.add_comp]
  comp_add _ _ _ _ _ _ := by apply Hom.ext; simp [Preadditive.comp_add]

instance (X Y : CartanCat R u) : Module R (X ⟶ Y) where
  smul r f := ⟨r • f.hom, fun w => by rw [Linear.comp_smul, Linear.smul_comp, f.comm]⟩
  one_smul f := by apply Hom.ext; exact one_smul R f.hom
  mul_smul r s f := by apply Hom.ext; exact mul_smul r s f.hom
  smul_zero r := by apply Hom.ext; exact smul_zero r
  smul_add r f g := by apply Hom.ext; exact smul_add r f.hom g.hom
  add_smul r s f := by apply Hom.ext; exact add_smul r s f.hom
  zero_smul f := by apply Hom.ext; exact zero_smul R f.hom

@[simp] lemma smul_hom {X Y : CartanCat R u} (r : R) (f : X ⟶ Y) : (r • f).hom = r • f.hom := rfl

instance : Linear R (CartanCat R u) where
  smul_comp _ _ _ _ _ _ := by apply Hom.ext; simp [Linear.smul_comp]
  comp_smul _ _ _ _ _ _ := by apply Hom.ext; simp [Linear.comp_smul]

/-- Extending any sum over `X.wtProj` to a superset `S ⊇ X.supp` leaves the sum unchanged. -/
lemma sum_superset (X : CartanCat R u) {M : Type*} [AddCommMonoid M]
    (S : Finset Wt) (hS : X.supp ⊆ S) (F : Wt → (X.V ⟶ X.V) → M) (h0 : ∀ g, F g 0 = 0) :
    ∑ g ∈ S, F g (X.wtProj g) = ∑ g ∈ X.supp, F g (X.wtProj g) :=
  (Finset.sum_subset hS fun g _ hg => by rw [X.wtProj_outside g hg, h0]).symm

/-- Completeness criterion on the left: if `X.wtProj g ≫ f = 0` for all `g ≠ g₀`, then
`X.wtProj g₀ ≫ f = f`. -/
lemma wtProj_comp_eq_self_of_other_zero {X : CartanCat R u} {W : FreeFinModuleCat R}
    (f : X.V ⟶ W) (g₀ : Wt) (hzero : ∀ g : Wt, g ≠ g₀ → X.wtProj g ≫ f = 0) :
    X.wtProj g₀ ≫ f = f := by
  have hsum : (∑ g ∈ insert g₀ X.supp, X.wtProj g) ≫ f = f := by
    rw [X.sum_superset (insert g₀ X.supp) (Finset.subset_insert _ _) (fun _ p => p) (fun _ => rfl),
      X.wtProj_sum, Category.id_comp]
  rw [Preadditive.sum_comp, Finset.sum_eq_single g₀ (fun g _ hne => hzero g hne)
    (fun hg => absurd (Finset.mem_insert_self g₀ X.supp) hg)] at hsum
  exact hsum

/-- Completeness criterion on the right: if `f ≫ Y.wtProj g = 0` for all `g ≠ g₀`, then
`f ≫ Y.wtProj g₀ = f`. -/
lemma comp_wtProj_eq_self_of_other_zero {W : FreeFinModuleCat R} {Y : CartanCat R u}
    (f : W ⟶ Y.V) (g₀ : Wt) (hzero : ∀ g : Wt, g ≠ g₀ → f ≫ Y.wtProj g = 0) :
    f ≫ Y.wtProj g₀ = f := by
  have hsum : f ≫ (∑ g ∈ insert g₀ Y.supp, Y.wtProj g) = f := by
    rw [Y.sum_superset (insert g₀ Y.supp) (Finset.subset_insert _ _) (fun _ p => p) (fun _ => rfl),
      Y.wtProj_sum, Category.comp_id]
  rw [Preadditive.comp_sum, Finset.sum_eq_single g₀ (fun g _ hne => hzero g hne)
    (fun hg => absurd (Finset.mem_insert_self g₀ Y.supp) hg)] at hsum
  exact hsum

lemma eq_of_single_proj {X : CartanCat R u} {W : FreeFinModuleCat R} {F G : X.V ⟶ W}
    (h : ∀ a ∈ X.supp, X.wtProj a ≫ F = X.wtProj a ≫ G) : F = G := by
  calc F = 𝟙 X.V ≫ F := (Category.id_comp F).symm
    _ = (∑ a ∈ X.supp, X.wtProj a) ≫ F := by rw [X.wtProj_sum]
    _ = ∑ a ∈ X.supp, (X.wtProj a ≫ F) := Preadditive.sum_comp _ _ _
    _ = ∑ a ∈ X.supp, (X.wtProj a ≫ G) := Finset.sum_congr rfl h
    _ = (∑ a ∈ X.supp, X.wtProj a) ≫ G := (Preadditive.sum_comp _ _ _).symm
    _ = 𝟙 X.V ≫ G := by rw [X.wtProj_sum]
    _ = G := Category.id_comp G

lemma pair_proj_sum (X Y : CartanCat R u) :
    ∑ a ∈ X.supp, ∑ b ∈ Y.supp, (X.wtProj a ⊗ₘ Y.wtProj b) = 𝟙 (X.V ⊗ Y.V) := by
  have hY : ∀ a ∈ X.supp, (∑ b ∈ Y.supp, (X.wtProj a ⊗ₘ Y.wtProj b)) = (X.wtProj a ⊗ₘ 𝟙 Y.V) :=
    fun a _ => by rw [← tensorHom_sum_right, Y.wtProj_sum]
  rw [Finset.sum_congr rfl hY, ← tensorHom_sum_left, X.wtProj_sum, id_tensorHom_id]

lemma eq_of_pair_proj {X Y : CartanCat R u} {W : FreeFinModuleCat R} {F G : (X.V ⊗ Y.V) ⟶ W}
    (h : ∀ a ∈ X.supp, ∀ b ∈ Y.supp,
      (X.wtProj a ⊗ₘ Y.wtProj b) ≫ F = (X.wtProj a ⊗ₘ Y.wtProj b) ≫ G) : F = G := by
  calc F = 𝟙 (X.V ⊗ Y.V) ≫ F := (Category.id_comp F).symm
    _ = (∑ a ∈ X.supp, ∑ b ∈ Y.supp, (X.wtProj a ⊗ₘ Y.wtProj b)) ≫ F := by rw [pair_proj_sum]
    _ = ∑ a ∈ X.supp, ∑ b ∈ Y.supp, ((X.wtProj a ⊗ₘ Y.wtProj b) ≫ F) := by
          simp_rw [Preadditive.sum_comp]
    _ = ∑ a ∈ X.supp, ∑ b ∈ Y.supp, ((X.wtProj a ⊗ₘ Y.wtProj b) ≫ G) :=
          Finset.sum_congr rfl fun a ha => Finset.sum_congr rfl (h a ha)
    _ = (∑ a ∈ X.supp, ∑ b ∈ Y.supp, (X.wtProj a ⊗ₘ Y.wtProj b)) ≫ G := by
          simp_rw [Preadditive.sum_comp]
    _ = 𝟙 (X.V ⊗ Y.V) ≫ G := by rw [pair_proj_sum]
    _ = G := Category.id_comp G

lemma triple_proj_sum (X Y Z : CartanCat R u) :
    ∑ a ∈ X.supp, ∑ b ∈ Y.supp, ∑ c ∈ Z.supp, ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) =
      𝟙 ((X.V ⊗ Y.V) ⊗ Z.V) := by
  have hZ : ∀ a ∈ X.supp, ∀ b ∈ Y.supp,
      (∑ c ∈ Z.supp, ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c)) =
      ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ 𝟙 Z.V) :=
    fun _ _ _ _ => by rw [← tensorHom_sum_right, Z.wtProj_sum]
  have hXY : ∀ a ∈ X.supp,
      (∑ b ∈ Y.supp, ∑ c ∈ Z.supp, ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c)) =
      ∑ b ∈ Y.supp, ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ 𝟙 Z.V) :=
    fun a ha => Finset.sum_congr rfl (hZ a ha)
  rw [Finset.sum_congr rfl hXY]
  simp_rw [← tensorHom_sum_left]
  rw [pair_proj_sum, id_tensorHom_id]

lemma eq_of_triple_proj {X Y Z : CartanCat R u} {W : FreeFinModuleCat R}
    {F G : ((X.V ⊗ Y.V) ⊗ Z.V) ⟶ W}
    (h : ∀ a ∈ X.supp, ∀ b ∈ Y.supp, ∀ c ∈ Z.supp,
      ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫ F =
        ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫ G) : F = G := by
  calc F = 𝟙 _ ≫ F := (Category.id_comp F).symm
    _ = (∑ a ∈ X.supp, ∑ b ∈ Y.supp, ∑ c ∈ Z.supp,
          ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c)) ≫ F := by rw [triple_proj_sum]
    _ = ∑ a ∈ X.supp, ∑ b ∈ Y.supp, ∑ c ∈ Z.supp,
          (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫ F) := by simp_rw [Preadditive.sum_comp]
    _ = ∑ a ∈ X.supp, ∑ b ∈ Y.supp, ∑ c ∈ Z.supp,
          (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫ G) :=
          Finset.sum_congr rfl fun a ha => Finset.sum_congr rfl fun b hb =>
            Finset.sum_congr rfl (h a ha b hb)
    _ = (∑ a ∈ X.supp, ∑ b ∈ Y.supp, ∑ c ∈ Z.supp,
          ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c)) ≫ G := by simp_rw [Preadditive.sum_comp]
    _ = 𝟙 _ ≫ G := by rw [triple_proj_sum]
    _ = G := Category.id_comp G

/-- Support of a tensor product of weight-graded objects. -/
def tensorSupp (S T : Finset Wt) : Finset Wt :=
  (S ×ˢ T).image (fun p => p.1 + p.2)

/-- Weight-`k` projector on `X.V ⊗ Y.V`. -/
def tensorProj (X Y : CartanCat R u) (k : Wt) : (X.V ⊗ Y.V) ⟶ (X.V ⊗ Y.V) :=
  ∑ a ∈ X.supp, ∑ b ∈ Y.supp, if a + b = k then (X.wtProj a ⊗ₘ Y.wtProj b) else 0

lemma tensorProj_superset (X Y : CartanCat R u) (S T : Finset Wt)
    (hS : X.supp ⊆ S) (hT : Y.supp ⊆ T) (k : Wt) :
    tensorProj X Y k =
      ∑ a ∈ S, ∑ b ∈ T, if a + b = k then (X.wtProj a ⊗ₘ Y.wtProj b) else 0 := by
  unfold tensorProj
  have h1 : ∀ a ∈ X.supp,
      (∑ b ∈ Y.supp, if a + b = k then (X.wtProj a ⊗ₘ Y.wtProj b) else 0) =
      (∑ b ∈ T, if a + b = k then (X.wtProj a ⊗ₘ Y.wtProj b) else 0) := by
    intro a _
    symm
    exact Y.sum_superset T hT (fun b q => if a + b = k then (X.wtProj a ⊗ₘ q) else 0)
      (fun _ => by dsimp; split_ifs <;> [exact tensorHom_zero_right _; rfl])
  rw [Finset.sum_congr rfl h1]
  apply Finset.sum_subset hS
  intro a _ ha
  apply Finset.sum_eq_zero
  intro b _
  rw [X.wtProj_outside a ha]
  split_ifs <;> [exact tensorHom_zero_left _; rfl]

/-- Tensor product of objects in `CartanCat R u`. -/
def tensorObjC (X Y : CartanCat R u) : CartanCat R u where
  V := X.V ⊗ Y.V
  supp := tensorSupp X.supp Y.supp
  wtProj := tensorProj X Y
  wtProj_outside k hk := by
    unfold tensorProj
    apply Finset.sum_eq_zero; intro a ha
    apply Finset.sum_eq_zero; intro b hb
    split_ifs with hab
    · exfalso
      exact hk (Finset.mem_image.mpr ⟨(a, b), Finset.mem_product.mpr ⟨ha, hb⟩, hab⟩)
    · rfl
  wtProj_mul k₁ k₂ := by
    unfold tensorProj
    rw [Preadditive.sum_comp]
    have houter : ∀ a₁ ∈ X.supp,
        (∑ b₁ ∈ Y.supp, if a₁ + b₁ = k₁ then X.wtProj a₁ ⊗ₘ Y.wtProj b₁ else 0) ≫
          (∑ a₂ ∈ X.supp, ∑ b₂ ∈ Y.supp, if a₂ + b₂ = k₂ then X.wtProj a₂ ⊗ₘ Y.wtProj b₂ else 0) =
        if k₁ = k₂ then
          (∑ b₁ ∈ Y.supp, if a₁ + b₁ = k₁ then X.wtProj a₁ ⊗ₘ Y.wtProj b₁ else 0)
        else 0 := by
      intro a₁ ha₁
      rw [Preadditive.sum_comp]
      have hinner : ∀ b₁ ∈ Y.supp,
          (if a₁ + b₁ = k₁ then X.wtProj a₁ ⊗ₘ Y.wtProj b₁ else 0) ≫
            (∑ a₂ ∈ X.supp, ∑ b₂ ∈ Y.supp, if a₂ + b₂ = k₂ then X.wtProj a₂ ⊗ₘ Y.wtProj b₂ else 0) =
          if k₁ = k₂ then (if a₁ + b₁ = k₁ then X.wtProj a₁ ⊗ₘ Y.wtProj b₁ else 0) else 0 := by
        intro b₁ hb₁
        rw [Preadditive.comp_sum, Finset.sum_eq_single a₁
          (fun a₂ _ hne => by
            rw [Preadditive.comp_sum]
            apply Finset.sum_eq_zero; intro b₂ _
            split_ifs
            · rw [tensorHom_comp_tensorHom, X.wtProj_mul, if_neg hne.symm, tensorHom_zero_left]
            · exact Limits.comp_zero
            · exact Limits.zero_comp
            · exact Limits.zero_comp)
          (fun hnot => absurd ha₁ hnot)]
        rw [Preadditive.comp_sum, Finset.sum_eq_single b₁
          (fun b₂ _ hne => by
            split_ifs
            · rw [tensorHom_comp_tensorHom, Y.wtProj_mul, if_neg hne.symm, tensorHom_zero_right]
            · exact Limits.comp_zero
            · exact Limits.zero_comp
            · exact Limits.zero_comp)
          (fun hnot => absurd hb₁ hnot)]
        by_cases hk : k₁ = k₂
        · subst hk
          rw [if_pos rfl]
          by_cases h1 : a₁ + b₁ = k₁
          · rw [if_pos h1, tensorHom_comp_tensorHom, X.wtProj_mul, Y.wtProj_mul,
              if_pos rfl, if_pos rfl]
          · rw [if_neg h1, Limits.zero_comp]
        · rw [if_neg hk]
          by_cases h1 : a₁ + b₁ = k₁
          · have h2 : a₁ + b₁ ≠ k₂ := fun heq => hk (h1.symm.trans heq)
            rw [if_pos h1, if_neg h2, Limits.comp_zero]
          · rw [if_neg h1, Limits.zero_comp]
      rw [Finset.sum_congr rfl hinner]
      by_cases hk : k₁ = k₂ <;> simp [hk]
    rw [Finset.sum_congr rfl houter]
    by_cases hk : k₁ = k₂ <;> simp [hk]
  wtProj_sum := by
    unfold tensorProj
    rw [Finset.sum_comm]
    have hswap : ∀ a ∈ X.supp,
        (∑ x ∈ tensorSupp X.supp Y.supp, ∑ b ∈ Y.supp,
          if a + b = x then X.wtProj a ⊗ₘ Y.wtProj b else 0) =
        ∑ b ∈ Y.supp, (X.wtProj a ⊗ₘ Y.wtProj b) := by
      intro a ha
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl; intro b hb
      rw [Finset.sum_ite_eq]
      have hmem : a + b ∈ tensorSupp X.supp Y.supp :=
        Finset.mem_image.mpr ⟨(a, b), Finset.mem_product.mpr ⟨ha, hb⟩, rfl⟩
      simp [hmem]
    rw [Finset.sum_congr rfl hswap, pair_proj_sum]

/-- Tensor product of morphisms in `CartanCat R u`. -/
def tensorHomC {X₁ Y₁ X₂ Y₂ : CartanCat R u} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    tensorObjC X₁ X₂ ⟶ tensorObjC Y₁ Y₂ where
  hom := f.hom ⊗ₘ g.hom
  comm k := by
    change tensorProj X₁ X₂ k ≫ (f.hom ⊗ₘ g.hom) = (f.hom ⊗ₘ g.hom) ≫ tensorProj Y₁ Y₂ k
    rw [tensorProj_superset X₁ X₂ (X₁.supp ∪ Y₁.supp) (X₂.supp ∪ Y₂.supp)
          Finset.subset_union_left Finset.subset_union_left,
        tensorProj_superset Y₁ Y₂ (X₁.supp ∪ Y₁.supp) (X₂.supp ∪ Y₂.supp)
          Finset.subset_union_right Finset.subset_union_right]
    simp_rw [Preadditive.sum_comp, Preadditive.comp_sum]
    apply Finset.sum_congr rfl; intro a _
    apply Finset.sum_congr rfl; intro b _
    split_ifs
    · rw [tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, f.comm a, g.comm b]
    · simp

/-- Monoidal unit of `CartanCat R u` (`R` concentrated in weight `(0, 0)`). -/
def tensorUnitC (R : Type w) [CommRing R] (u : Rˣ) : CartanCat R u where
  V := 𝟙_ (FreeFinModuleCat R)
  supp := {(0 : Wt)}
  wtProj g := if g = 0 then 𝟙 _ else 0
  wtProj_outside g hg := by
    rw [Finset.mem_singleton] at hg
    exact if_neg hg
  wtProj_mul g h := by
    rcases eq_or_ne g 0 with rfl | hg <;> rcases eq_or_ne h 0 with rfl | hh
    · simp
    · simp [hh, hh.symm]
    · simp [hg]
    · simp [hg, hh]
  wtProj_sum := by simp

lemma associator_comm (X Y Z : CartanCat R u) (k : Wt) :
    (tensorObjC (tensorObjC X Y) Z).wtProj k ≫ (α_ X.V Y.V Z.V).hom =
      (α_ X.V Y.V Z.V).hom ≫ (tensorObjC X (tensorObjC Y Z)).wtProj k := by
  have hlhs : (tensorObjC (tensorObjC X Y) Z).wtProj k =
      ∑ a ∈ X.supp, ∑ b ∈ Y.supp, ∑ c ∈ Z.supp,
        if (a + b) + c = k then ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) else 0 := by
    change ∑ m ∈ tensorSupp X.supp Y.supp, ∑ c ∈ Z.supp,
        (if m + c = k then (tensorProj X Y m ⊗ₘ Z.wtProj c) else 0) = _
    unfold tensorProj
    have hexp : ∀ m ∈ tensorSupp X.supp Y.supp,
        (∑ c ∈ Z.supp, if m + c = k then
          ((∑ a ∈ X.supp, ∑ b ∈ Y.supp, if a + b = m then X.wtProj a ⊗ₘ Y.wtProj b else 0) ⊗ₘ
            Z.wtProj c) else 0) =
        ∑ a ∈ X.supp, ∑ b ∈ Y.supp, ∑ c ∈ Z.supp,
          if a + b = m then (if m + c = k then (X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c else 0) else 0 := by
      intro m _
      trans (∑ c ∈ Z.supp, ∑ a ∈ X.supp, ∑ b ∈ Y.supp,
        if a + b = m then (if m + c = k then (X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c else 0) else 0)
      · apply Finset.sum_congr rfl; intro c _
        split_ifs
        · simp_rw [tensorHom_sum_left]
          apply Finset.sum_congr rfl; intro a _
          apply Finset.sum_congr rfl; intro b _
          split_ifs <;> [rfl; exact tensorHom_zero_left _]
        · symm
          apply Finset.sum_eq_zero; intro a _
          apply Finset.sum_eq_zero; intro b _
          simp
      · rw [Finset.sum_comm]
        apply Finset.sum_congr rfl; intro a _
        rw [Finset.sum_comm]
    rw [Finset.sum_congr rfl hexp, Finset.sum_comm]
    apply Finset.sum_congr rfl; intro a ha
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro b hb
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro c _
    rw [Finset.sum_ite_eq]
    have hmem : a + b ∈ tensorSupp X.supp Y.supp :=
      Finset.mem_image.mpr ⟨(a, b), Finset.mem_product.mpr ⟨ha, hb⟩, rfl⟩
    simp [hmem]
  have hrhs : (tensorObjC X (tensorObjC Y Z)).wtProj k =
      ∑ a ∈ X.supp, ∑ b ∈ Y.supp, ∑ c ∈ Z.supp,
        if a + (b + c) = k then (X.wtProj a ⊗ₘ (Y.wtProj b ⊗ₘ Z.wtProj c)) else 0 := by
    change ∑ a ∈ X.supp, ∑ n ∈ tensorSupp Y.supp Z.supp,
        (if a + n = k then (X.wtProj a ⊗ₘ tensorProj Y Z n) else 0) = _
    unfold tensorProj
    apply Finset.sum_congr rfl; intro a _
    have hexp : ∀ n ∈ tensorSupp Y.supp Z.supp,
        (if a + n = k then
          (X.wtProj a ⊗ₘ ∑ b ∈ Y.supp, ∑ c ∈ Z.supp,
            if b + c = n then Y.wtProj b ⊗ₘ Z.wtProj c else 0) else 0) =
        ∑ b ∈ Y.supp, ∑ c ∈ Z.supp,
          if b + c = n then (if a + n = k then X.wtProj a ⊗ₘ (Y.wtProj b ⊗ₘ Z.wtProj c) else 0) else 0 := by
      intro n _
      split_ifs
      · simp_rw [tensorHom_sum_right]
        apply Finset.sum_congr rfl; intro b _
        apply Finset.sum_congr rfl; intro c _
        split_ifs <;> [rfl; exact tensorHom_zero_right _]
      · symm
        apply Finset.sum_eq_zero; intro b _
        apply Finset.sum_eq_zero; intro c _
        simp
    rw [Finset.sum_congr rfl hexp, Finset.sum_comm]
    apply Finset.sum_congr rfl; intro b hb
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro c hc
    rw [Finset.sum_ite_eq]
    have hmem : b + c ∈ tensorSupp Y.supp Z.supp :=
      Finset.mem_image.mpr ⟨(b, c), Finset.mem_product.mpr ⟨hb, hc⟩, rfl⟩
    simp [hmem]
  rw [hlhs, hrhs]
  simp_rw [Preadditive.sum_comp, Preadditive.comp_sum]
  apply Finset.sum_congr rfl; intro a _
  apply Finset.sum_congr rfl; intro b _
  apply Finset.sum_congr rfl; intro c _
  rw [add_assoc]
  split_ifs
  · exact MonoidalCategory.associator_naturality (X.wtProj a) (Y.wtProj b) (Z.wtProj c)
  · simp

lemma iso_inv_comm (X Y : CartanCat R u) (e : X.V ≅ Y.V)
    (h : ∀ k : Wt, X.wtProj k ≫ e.hom = e.hom ≫ Y.wtProj k) (k : Wt) :
    Y.wtProj k ≫ e.inv = e.inv ≫ X.wtProj k := by
  calc Y.wtProj k ≫ e.inv
      = (e.inv ≫ e.hom) ≫ Y.wtProj k ≫ e.inv := by rw [e.inv_hom_id, Category.id_comp]
    _ = e.inv ≫ (e.hom ≫ Y.wtProj k) ≫ e.inv := by simp only [Category.assoc]
    _ = e.inv ≫ (X.wtProj k ≫ e.hom) ≫ e.inv := by rw [← h k]
    _ = e.inv ≫ X.wtProj k ≫ (e.hom ≫ e.inv) := by simp only [Category.assoc]
    _ = e.inv ≫ X.wtProj k := by rw [e.hom_inv_id, Category.comp_id]

lemma leftUnitor_comm (X : CartanCat R u) (k : Wt) :
    (tensorObjC (tensorUnitC R u) X).wtProj k ≫ (λ_ X.V).hom =
      (λ_ X.V).hom ≫ X.wtProj k := by
  change (∑ a ∈ ({(0 : Wt)} : Finset Wt), ∑ b ∈ X.supp,
      if a + b = k then ((if a = 0 then 𝟙 _ else 0) ⊗ₘ X.wtProj b) else 0) ≫ (λ_ X.V).hom = _
  rw [Finset.sum_singleton, if_pos rfl]
  simp_rw [zero_add, Finset.sum_ite_eq']
  by_cases hk : k ∈ X.supp
  · rw [if_pos hk, ← whiskerLeft_eq_id_tensorHom]
    exact MonoidalCategory.leftUnitor_naturality (X.wtProj k)
  · rw [if_neg hk, X.wtProj_outside k hk, Limits.zero_comp, Limits.comp_zero]

lemma rightUnitor_comm (X : CartanCat R u) (k : Wt) :
    (tensorObjC X (tensorUnitC R u)).wtProj k ≫ (ρ_ X.V).hom =
      (ρ_ X.V).hom ≫ X.wtProj k := by
  change (∑ a ∈ X.supp, ∑ b ∈ ({(0 : Wt)} : Finset Wt),
      if a + b = k then (X.wtProj a ⊗ₘ (if b = 0 then 𝟙 _ else 0)) else 0) ≫ (ρ_ X.V).hom = _
  rw [Finset.sum_comm, Finset.sum_singleton, if_pos rfl]
  simp_rw [add_zero, Finset.sum_ite_eq']
  by_cases hk : k ∈ X.supp
  · rw [if_pos hk, ← whiskerRight_eq_tensorHom_id]
    exact MonoidalCategory.rightUnitor_naturality (X.wtProj k)
  · rw [if_neg hk, X.wtProj_outside k hk, Limits.zero_comp, Limits.comp_zero]

instance : MonoidalCategoryStruct (CartanCat R u) where
  tensorObj := tensorObjC
  whiskerLeft X _ _ f := tensorHomC (𝟙 X) f
  whiskerRight f Y := tensorHomC f (𝟙 Y)
  tensorHom := tensorHomC
  tensorUnit := tensorUnitC R u
  associator X Y Z :=
    { hom := ⟨(α_ X.V Y.V Z.V).hom, associator_comm X Y Z⟩
      inv := ⟨(α_ X.V Y.V Z.V).inv,
        iso_inv_comm (tensorObjC (tensorObjC X Y) Z) (tensorObjC X (tensorObjC Y Z))
          (α_ X.V Y.V Z.V) (associator_comm X Y Z)⟩
      hom_inv_id := by apply Hom.ext; exact (α_ X.V Y.V Z.V).hom_inv_id
      inv_hom_id := by apply Hom.ext; exact (α_ X.V Y.V Z.V).inv_hom_id }
  leftUnitor X :=
    { hom := ⟨(λ_ X.V).hom, leftUnitor_comm X⟩
      inv := ⟨(λ_ X.V).inv,
        iso_inv_comm (tensorObjC (tensorUnitC R u) X) X (λ_ X.V) (leftUnitor_comm X)⟩
      hom_inv_id := by apply Hom.ext; exact (λ_ X.V).hom_inv_id
      inv_hom_id := by apply Hom.ext; exact (λ_ X.V).inv_hom_id }
  rightUnitor X :=
    { hom := ⟨(ρ_ X.V).hom, rightUnitor_comm X⟩
      inv := ⟨(ρ_ X.V).inv,
        iso_inv_comm (tensorObjC X (tensorUnitC R u)) X (ρ_ X.V) (rightUnitor_comm X)⟩
      hom_inv_id := by apply Hom.ext; exact (ρ_ X.V).hom_inv_id
      inv_hom_id := by apply Hom.ext; exact (ρ_ X.V).inv_hom_id }

@[simp] lemma tensorHom_hom {X₁ Y₁ X₂ Y₂ : CartanCat R u} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    (f ⊗ₘ g).hom = f.hom ⊗ₘ g.hom := rfl
@[simp] lemma whiskerLeft_hom (X : CartanCat R u) {Y₁ Y₂ : CartanCat R u} (f : Y₁ ⟶ Y₂) :
    (X ◁ f).hom = X.V ◁ f.hom := by
  change (𝟙 X.V ⊗ₘ f.hom) = X.V ◁ f.hom; simp
@[simp] lemma whiskerRight_hom {X₁ X₂ : CartanCat R u} (f : X₁ ⟶ X₂) (Y : CartanCat R u) :
    (f ▷ Y).hom = f.hom ▷ Y.V := by
  change (f.hom ⊗ₘ 𝟙 Y.V) = f.hom ▷ Y.V; simp
@[simp] lemma associator_hom_hom (X Y Z : CartanCat R u) :
    (α_ X Y Z).hom.hom = (α_ X.V Y.V Z.V).hom := rfl
@[simp] lemma associator_inv_hom (X Y Z : CartanCat R u) :
    (α_ X Y Z).inv.hom = (α_ X.V Y.V Z.V).inv := rfl
@[simp] lemma leftUnitor_hom_hom (X : CartanCat R u) :
    (λ_ X).hom.hom = (λ_ X.V).hom := rfl
@[simp] lemma leftUnitor_inv_hom (X : CartanCat R u) :
    (λ_ X).inv.hom = (λ_ X.V).inv := rfl
@[simp] lemma rightUnitor_hom_hom (X : CartanCat R u) :
    (ρ_ X).hom.hom = (ρ_ X.V).hom := rfl
@[simp] lemma rightUnitor_inv_hom (X : CartanCat R u) :
    (ρ_ X).inv.hom = (ρ_ X.V).inv := rfl

@[simp] lemma tensorUnit_wtProj (g : Wt) :
    (𝟙_ (CartanCat R u)).wtProj g = if g = 0 then 𝟙 _ else 0 := rfl

instance : MonoidalCategory (CartanCat R u) where
  tensorHom_def f g := by apply Hom.ext; simp [tensorHom_def]
  id_tensorHom_id X Y := by apply Hom.ext; exact MonoidalCategory.id_tensorHom_id X.V Y.V
  tensorHom_comp_tensorHom f₁ f₂ g₁ g₂ := by
    apply Hom.ext; exact MonoidalCategory.tensorHom_comp_tensorHom f₁.hom f₂.hom g₁.hom g₂.hom
  whiskerLeft_id X Y := by apply Hom.ext; simp; rfl
  id_whiskerRight X Y := by apply Hom.ext; simp; rfl
  associator_naturality f₁ f₂ f₃ := by apply Hom.ext; exact MonoidalCategory.associator_naturality _ _ _
  leftUnitor_naturality f := by apply Hom.ext; exact MonoidalCategory.leftUnitor_naturality _
  rightUnitor_naturality f := by apply Hom.ext; exact MonoidalCategory.rightUnitor_naturality _
  pentagon W X Y Z := by apply Hom.ext; exact MonoidalCategory.pentagon W.V X.V Y.V Z.V
  triangle X Y := by apply Hom.ext; exact MonoidalCategory.triangle X.V Y.V

instance : MonoidalPreadditive (CartanCat R u) where
  whiskerLeft_zero {_ _ _} := by apply Hom.ext; simp [MonoidalPreadditive.whiskerLeft_zero]
  zero_whiskerRight {_ _ _} := by apply Hom.ext; simp [MonoidalPreadditive.zero_whiskerRight]
  whiskerLeft_add f g := by apply Hom.ext; simp [MonoidalPreadditive.whiskerLeft_add]
  add_whiskerRight f g := by apply Hom.ext; simp [MonoidalPreadditive.add_whiskerRight]

instance : MonoidalLinear R (CartanCat R u) where
  whiskerLeft_smul X {_ _} c f := by apply Hom.ext; simp [MonoidalLinear.whiskerLeft_smul]
  smul_whiskerRight c {_ _} f Z := by apply Hom.ext; simp [MonoidalLinear.smul_whiskerRight]

/-! ## §3 Joyal–Street Bicharacter Braiding & Quadratic Balancing Twist -/

/-- Underlying `FreeFinModuleCat` morphism of the `q`-bicharacter braiding `β_{X, Y}`. -/
noncomputable def braidRaw (u : Rˣ) (X Y : CartanCat R u) : (X.V ⊗ Y.V) ⟶ (Y.V ⊗ X.V) :=
  ∑ a ∈ X.supp, ∑ b ∈ Y.supp,
    (((u ^ lorentzForm a b : Rˣ) : R)) • ((X.wtProj a ⊗ₘ Y.wtProj b) ≫ (β_ X.V Y.V).hom)

/-- Underlying `FreeFinModuleCat` morphism of the inverse braiding `β_{X, Y}⁻¹`. -/
noncomputable def braidInvRaw (u : Rˣ) (X Y : CartanCat R u) : (Y.V ⊗ X.V) ⟶ (X.V ⊗ Y.V) :=
  ∑ b ∈ Y.supp, ∑ a ∈ X.supp,
    (((u ^ (-lorentzForm a b) : Rˣ) : R)) • ((Y.wtProj b ⊗ₘ X.wtProj a) ≫ (β_ Y.V X.V).hom)

lemma symm_braid_natural {X₁ Y₁ X₂ Y₂ : FreeFinModuleCat R} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    (f ⊗ₘ g) ≫ (β_ Y₁ Y₂).hom = (β_ X₁ X₂).hom ≫ (g ⊗ₘ f) := by
  rw [tensorHom_def, Category.assoc, BraidedCategory.braiding_naturality_right,
    ← Category.assoc, BraidedCategory.braiding_naturality_left, Category.assoc,
    tensorHom_def, MonoidalCategory.whisker_exchange]

lemma braidRaw_on_proj (u : Rˣ) (X Y : CartanCat R u) (a b : Wt) :
    (X.wtProj a ⊗ₘ Y.wtProj b) ≫ braidRaw u X Y =
      (((u ^ lorentzForm a b : Rˣ) : R)) • ((X.wtProj a ⊗ₘ Y.wtProj b) ≫ (β_ X.V Y.V).hom) := by
  by_cases ha : a ∈ X.supp
  · by_cases hb : b ∈ Y.supp
    · unfold braidRaw
      rw [Preadditive.comp_sum, Finset.sum_eq_single a
        (fun a' _ hne => by
          rw [Preadditive.comp_sum]
          apply Finset.sum_eq_zero; intro b' _
          rw [Linear.comp_smul, ← Category.assoc, tensorHom_comp_tensorHom,
            X.wtProj_mul, if_neg hne.symm, tensorHom_zero_left, Limits.zero_comp, smul_zero])
        (fun hnot => absurd ha hnot)]
      rw [Preadditive.comp_sum, Finset.sum_eq_single b
        (fun b' _ hne => by
          rw [Linear.comp_smul, ← Category.assoc, tensorHom_comp_tensorHom,
            Y.wtProj_mul, if_neg hne.symm, tensorHom_zero_right, Limits.zero_comp, smul_zero])
        (fun hnot => absurd hb hnot)]
      rw [Linear.comp_smul, ← Category.assoc, tensorHom_comp_tensorHom,
        X.wtProj_mul, Y.wtProj_mul, if_pos rfl, if_pos rfl]
    · rw [Y.wtProj_outside b hb, tensorHom_zero_right, Limits.zero_comp, Limits.zero_comp, smul_zero]
  · rw [X.wtProj_outside a ha, tensorHom_zero_left, Limits.zero_comp, Limits.zero_comp, smul_zero]

lemma braidInvRaw_on_proj (u : Rˣ) (X Y : CartanCat R u) (b a : Wt) :
    (Y.wtProj b ⊗ₘ X.wtProj a) ≫ braidInvRaw u X Y =
      (((u ^ (-lorentzForm a b) : Rˣ) : R)) • ((Y.wtProj b ⊗ₘ X.wtProj a) ≫ (β_ Y.V X.V).hom) := by
  by_cases hb : b ∈ Y.supp
  · by_cases ha : a ∈ X.supp
    · unfold braidInvRaw
      rw [Preadditive.comp_sum, Finset.sum_eq_single b
        (fun b' _ hne => by
          rw [Preadditive.comp_sum]
          apply Finset.sum_eq_zero; intro a' _
          rw [Linear.comp_smul, ← Category.assoc, tensorHom_comp_tensorHom,
            Y.wtProj_mul, if_neg hne.symm, tensorHom_zero_left, Limits.zero_comp, smul_zero])
        (fun hnot => absurd hb hnot)]
      rw [Preadditive.comp_sum, Finset.sum_eq_single a
        (fun a' _ hne => by
          rw [Linear.comp_smul, ← Category.assoc, tensorHom_comp_tensorHom,
            X.wtProj_mul, if_neg hne.symm, tensorHom_zero_right, Limits.zero_comp, smul_zero])
        (fun hnot => absurd ha hnot)]
      rw [Linear.comp_smul, ← Category.assoc, tensorHom_comp_tensorHom,
        Y.wtProj_mul, X.wtProj_mul, if_pos rfl, if_pos rfl]
    · rw [X.wtProj_outside a ha, tensorHom_zero_right, Limits.zero_comp, Limits.zero_comp, smul_zero]
  · rw [Y.wtProj_outside b hb, tensorHom_zero_left, Limits.zero_comp, Limits.zero_comp, smul_zero]

lemma proj_pair_comp_tensorProj (X Y : CartanCat R u) (a b k : Wt) :
    (X.wtProj a ⊗ₘ Y.wtProj b) ≫ (X ⊗ Y).wtProj k =
      if a + b = k then (X.wtProj a ⊗ₘ Y.wtProj b) else 0 := by
  by_cases ha : a ∈ X.supp
  · by_cases hb : b ∈ Y.supp
    · change (X.wtProj a ⊗ₘ Y.wtProj b) ≫ tensorProj X Y k = _
      unfold tensorProj
      rw [Preadditive.comp_sum, Finset.sum_eq_single a
        (fun a' _ hne => by
          rw [Preadditive.comp_sum]
          apply Finset.sum_eq_zero; intro b' _
          split_ifs
          · rw [tensorHom_comp_tensorHom, X.wtProj_mul, if_neg hne.symm, tensorHom_zero_left]
          · exact Limits.comp_zero)
        (fun hnot => absurd ha hnot)]
      rw [Preadditive.comp_sum, Finset.sum_eq_single b
        (fun b' _ hne => by
          split_ifs
          · rw [tensorHom_comp_tensorHom, Y.wtProj_mul, if_neg hne.symm, tensorHom_zero_right]
          · exact Limits.comp_zero)
        (fun hnot => absurd hb hnot)]
      split_ifs
      · rw [tensorHom_comp_tensorHom, X.wtProj_mul, Y.wtProj_mul, if_pos rfl, if_pos rfl]
      · exact Limits.comp_zero
    · rw [Y.wtProj_outside b hb, tensorHom_zero_right, Limits.zero_comp]
      split_ifs <;> rfl
  · rw [X.wtProj_outside a ha, tensorHom_zero_left, Limits.zero_comp]
    split_ifs <;> rfl

lemma braidRaw_superset (u : Rˣ) (X Y : CartanCat R u) (S T : Finset Wt)
    (hS : X.supp ⊆ S) (hT : Y.supp ⊆ T) :
    braidRaw u X Y =
      ∑ a ∈ S, ∑ b ∈ T,
        (((u ^ lorentzForm a b : Rˣ) : R)) • ((X.wtProj a ⊗ₘ Y.wtProj b) ≫ (β_ X.V Y.V).hom) := by
  unfold braidRaw
  have h1 : ∀ a ∈ X.supp,
      (∑ b ∈ Y.supp, (((u ^ lorentzForm a b : Rˣ) : R)) • ((X.wtProj a ⊗ₘ Y.wtProj b) ≫ (β_ X.V Y.V).hom)) =
      (∑ b ∈ T, (((u ^ lorentzForm a b : Rˣ) : R)) • ((X.wtProj a ⊗ₘ Y.wtProj b) ≫ (β_ X.V Y.V).hom)) := by
    intro a _
    symm
    exact Y.sum_superset T hT
      (fun b q => (((u ^ lorentzForm a b : Rˣ) : R)) • ((X.wtProj a ⊗ₘ q) ≫ (β_ X.V Y.V).hom))
      (fun b => by
        change (((u ^ lorentzForm a b : Rˣ) : R)) •
          ((X.wtProj a ⊗ₘ (0 : Y.V ⟶ Y.V)) ≫ (β_ X.V Y.V).hom) = 0
        rw [tensorHom_zero_right, Limits.zero_comp, smul_zero])
  rw [Finset.sum_congr rfl h1]
  apply Finset.sum_subset hS
  intro a _ ha
  apply Finset.sum_eq_zero; intro b _
  rw [X.wtProj_outside a ha, tensorHom_zero_left, Limits.zero_comp, smul_zero]

lemma braidRaw_comm (u : Rˣ) (X Y : CartanCat R u) (k : Wt) :
    (X ⊗ Y).wtProj k ≫ braidRaw u X Y = braidRaw u X Y ≫ (Y ⊗ X).wtProj k := by
  apply eq_of_pair_proj; intro a _ b _
  rw [← Category.assoc, proj_pair_comp_tensorProj, ← Category.assoc, braidRaw_on_proj,
    Linear.smul_comp, symm_braid_natural, Category.assoc, proj_pair_comp_tensorProj, add_comm b a]
  split_ifs
  · rw [braidRaw_on_proj, symm_braid_natural]
  · simp

lemma braidRaw_mul_inv (u : Rˣ) (X Y : CartanCat R u) :
    braidRaw u X Y ≫ braidInvRaw u X Y = 𝟙 (X.V ⊗ Y.V) := by
  apply eq_of_pair_proj; intro a _ b _
  rw [← Category.assoc, braidRaw_on_proj, Linear.smul_comp, symm_braid_natural,
    Category.assoc, braidInvRaw_on_proj, Linear.comp_smul, smul_smul, ← Units.val_mul,
    ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one, one_smul,
    symm_braid_natural, ← Category.assoc, SymmetricCategory.symmetry, Category.id_comp,
    Category.comp_id]

lemma braidInvRaw_mul_hom (u : Rˣ) (X Y : CartanCat R u) :
    braidInvRaw u X Y ≫ braidRaw u X Y = 𝟙 (Y.V ⊗ X.V) := by
  apply eq_of_pair_proj; intro b _ a _
  rw [← Category.assoc, braidInvRaw_on_proj, Linear.smul_comp, symm_braid_natural,
    Category.assoc, braidRaw_on_proj, Linear.comp_smul, smul_smul, ← Units.val_mul,
    ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one, one_smul,
    symm_braid_natural, ← Category.assoc, SymmetricCategory.symmetry, Category.id_comp,
    Category.comp_id]

/-- Braiding isomorphism `β_{X, Y}` in `CartanCat R u`. -/
noncomputable def braidIsoC (u : Rˣ) (X Y : CartanCat R u) : (X ⊗ Y) ≅ (Y ⊗ X) :=
  let rawIso : (X.V ⊗ Y.V) ≅ (Y.V ⊗ X.V) :=
    { hom := braidRaw u X Y
      inv := braidInvRaw u X Y
      hom_inv_id := braidRaw_mul_inv u X Y
      inv_hom_id := braidInvRaw_mul_hom u X Y }
  { hom := ⟨rawIso.hom, braidRaw_comm u X Y⟩
    inv := ⟨rawIso.inv, iso_inv_comm (X ⊗ Y) (Y ⊗ X) rawIso (braidRaw_comm u X Y)⟩
    hom_inv_id := by apply Hom.ext; exact rawIso.hom_inv_id
    inv_hom_id := by apply Hom.ext; exact rawIso.inv_hom_id }

lemma braidRaw_natural_pair (u : Rˣ) {X₁ Y₁ X₂ Y₂ : CartanCat R u}
    (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    (f.hom ⊗ₘ g.hom) ≫ braidRaw u Y₁ Y₂ = braidRaw u X₁ X₂ ≫ (g.hom ⊗ₘ f.hom) := by
  rw [braidRaw_superset u Y₁ Y₂ (X₁.supp ∪ Y₁.supp) (X₂.supp ∪ Y₂.supp)
        Finset.subset_union_right Finset.subset_union_right,
      braidRaw_superset u X₁ X₂ (X₁.supp ∪ Y₁.supp) (X₂.supp ∪ Y₂.supp)
        Finset.subset_union_left Finset.subset_union_left]
  simp_rw [Preadditive.comp_sum, Preadditive.sum_comp]
  apply Finset.sum_congr rfl; intro a _
  apply Finset.sum_congr rfl; intro b _
  rw [Linear.comp_smul, Linear.smul_comp, ← Category.assoc, tensorHom_comp_tensorHom,
    ← f.comm a, ← g.comm b, ← tensorHom_comp_tensorHom, Category.assoc, symm_braid_natural,
    ← Category.assoc]

lemma assoc_inv_natural {U₁ V₁ W₁ U₂ V₂ W₂ : FreeFinModuleCat R}
    (f : U₁ ⟶ U₂) (g : V₁ ⟶ V₂) (h : W₁ ⟶ W₂) :
    (f ⊗ₘ (g ⊗ₘ h)) ≫ (α_ U₂ V₂ W₂).inv = (α_ U₁ V₁ W₁).inv ≫ ((f ⊗ₘ g) ⊗ₘ h) := by
  rw [← Iso.cancel_iso_hom_left (α_ U₁ V₁ W₁), ← Category.assoc,
    ← MonoidalCategory.associator_naturality, Category.assoc, Iso.hom_inv_id,
    Category.comp_id, Iso.hom_inv_id_assoc]

lemma proj_comp_braidRaw_whiskerRight (u : Rˣ) (X Y Z : CartanCat R u) (a b c : Wt) :
    ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫ (braidRaw u X Y ▷ Z.V) =
      (((u ^ lorentzForm a b : Rˣ) : R)) •
        (((β_ X.V Y.V).hom ▷ Z.V) ≫ ((Y.wtProj b ⊗ₘ X.wtProj a) ⊗ₘ Z.wtProj c)) := by
  rw [whiskerRight_eq_tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id,
    braidRaw_on_proj, tensorHom_smul_left, symm_braid_natural,
    ← Category.id_comp (Z.wtProj c), ← tensorHom_comp_tensorHom,
    ← whiskerRight_eq_tensorHom_id, Category.id_comp]

lemma proj_comp_symmBraid_whiskerRight (X Y Z : CartanCat R u) (a b c : Wt) :
    ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫ ((β_ X.V Y.V).hom ▷ Z.V) =
      ((β_ X.V Y.V).hom ▷ Z.V) ≫ ((Y.wtProj b ⊗ₘ X.wtProj a) ⊗ₘ Z.wtProj c) := by
  rw [whiskerRight_eq_tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id,
    symm_braid_natural, ← Category.id_comp (Z.wtProj c), ← tensorHom_comp_tensorHom,
    ← whiskerRight_eq_tensorHom_id, Category.id_comp]

lemma proj_comp_whiskerLeft_braidRaw (u : Rˣ) (Y X Z : CartanCat R u) (b a c : Wt) :
    (Y.wtProj b ⊗ₘ (X.wtProj a ⊗ₘ Z.wtProj c)) ≫ (Y.V ◁ braidRaw u X Z) =
      (((u ^ lorentzForm a c : Rˣ) : R)) •
        ((Y.V ◁ (β_ X.V Z.V).hom) ≫ (Y.wtProj b ⊗ₘ (Z.wtProj c ⊗ₘ X.wtProj a))) := by
  rw [whiskerLeft_eq_id_tensorHom, tensorHom_comp_tensorHom, Category.comp_id,
    braidRaw_on_proj, tensorHom_smul_right, symm_braid_natural,
    ← Category.id_comp (Y.wtProj b), ← tensorHom_comp_tensorHom,
    ← whiskerLeft_eq_id_tensorHom, Category.id_comp]

lemma proj_comp_whiskerLeft_symmBraid (Y X Z : CartanCat R u) (b a c : Wt) :
    (Y.wtProj b ⊗ₘ (X.wtProj a ⊗ₘ Z.wtProj c)) ≫ (Y.V ◁ (β_ X.V Z.V).hom) =
      (Y.V ◁ (β_ X.V Z.V).hom) ≫ (Y.wtProj b ⊗ₘ (Z.wtProj c ⊗ₘ X.wtProj a)) := by
  rw [whiskerLeft_eq_id_tensorHom, tensorHom_comp_tensorHom, Category.comp_id,
    symm_braid_natural, ← Category.id_comp (Y.wtProj b), ← tensorHom_comp_tensorHom,
    ← whiskerLeft_eq_id_tensorHom, Category.id_comp]

noncomputable instance : BraidedCategory (CartanCat R u) where
  braiding := braidIsoC u
  braiding_naturality_right X {Y Z} f := by
    apply Hom.ext; simpa [braidIsoC] using braidRaw_natural_pair u (𝟙 X) f
  braiding_naturality_left {X Y} f Z := by
    apply Hom.ext; simpa [braidIsoC] using braidRaw_natural_pair u f (𝟙 Z)
  hexagon_forward X Y Z := by
    apply Hom.ext
    simp only [comp_hom, associator_hom_hom, whiskerRight_hom, whiskerLeft_hom, braidIsoC]
    apply eq_of_triple_proj; intro a _ b _ c _
    have hsplit : X.wtProj a ⊗ₘ (Y.wtProj b ⊗ₘ Z.wtProj c) =
        (X.wtProj a ⊗ₘ (Y.wtProj b ⊗ₘ Z.wtProj c)) ≫
          (X.wtProj a ⊗ₘ (Y ⊗ Z).wtProj (b + c)) := by
      rw [tensorHom_comp_tensorHom, X.wtProj_mul, if_pos rfl,
        proj_pair_comp_tensorProj, if_pos rfl]
    have hlhs :
        ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
          (α_ X.V Y.V Z.V).hom ≫ braidRaw u X (Y ⊗ Z) ≫ (α_ Y.V Z.V X.V).hom =
        (((u ^ lorentzForm a (b + c) : Rˣ) : R)) •
          (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
            (α_ X.V Y.V Z.V).hom ≫ (β_ X.V (Y.V ⊗ Z.V)).hom ≫ (α_ Y.V Z.V X.V).hom) := by
      calc ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
            (α_ X.V Y.V Z.V).hom ≫ braidRaw u X (Y ⊗ Z) ≫ (α_ Y.V Z.V X.V).hom
          = (α_ X.V Y.V Z.V).hom ≫ (X.wtProj a ⊗ₘ (Y.wtProj b ⊗ₘ Z.wtProj c)) ≫
              braidRaw u X (Y ⊗ Z) ≫ (α_ Y.V Z.V X.V).hom := by
              rw [← Category.assoc _ (α_ X.V Y.V Z.V).hom,
                MonoidalCategory.associator_naturality, Category.assoc]
        _ = (α_ X.V Y.V Z.V).hom ≫ (X.wtProj a ⊗ₘ (Y.wtProj b ⊗ₘ Z.wtProj c)) ≫
              ((X.wtProj a ⊗ₘ (Y ⊗ Z).wtProj (b + c)) ≫ braidRaw u X (Y ⊗ Z)) ≫
              (α_ Y.V Z.V X.V).hom := by
              conv_lhs => rw [hsplit]
              simp only [Category.assoc]
        _ = (((u ^ lorentzForm a (b + c) : Rˣ) : R)) •
              ((α_ X.V Y.V Z.V).hom ≫
                (X.wtProj a ⊗ₘ (Y.wtProj b ⊗ₘ Z.wtProj c)) ≫
                (X.wtProj a ⊗ₘ (Y ⊗ Z).wtProj (b + c)) ≫
                (β_ X.V (Y.V ⊗ Z.V)).hom ≫ (α_ Y.V Z.V X.V).hom) := by
              rw [braidRaw_on_proj]
              simp only [Linear.smul_comp, Linear.comp_smul, Category.assoc]
              rfl
        _ = (((u ^ lorentzForm a (b + c) : Rˣ) : R)) •
              (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
                (α_ X.V Y.V Z.V).hom ≫ (β_ X.V (Y.V ⊗ Z.V)).hom ≫ (α_ Y.V Z.V X.V).hom) := by
              rw [← Category.assoc (X.wtProj a ⊗ₘ (Y.wtProj b ⊗ₘ Z.wtProj c)),
                ← hsplit, ← Category.assoc (α_ X.V Y.V Z.V).hom,
                ← MonoidalCategory.associator_naturality, Category.assoc]
    have hrhs :
        ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
          (braidRaw u X Y ▷ Z.V) ≫ (α_ Y.V X.V Z.V).hom ≫ (Y.V ◁ braidRaw u X Z) =
        (((u ^ (lorentzForm a b + lorentzForm a c) : Rˣ) : R)) •
          (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
            ((β_ X.V Y.V).hom ▷ Z.V) ≫ (α_ Y.V X.V Z.V).hom ≫ (Y.V ◁ (β_ X.V Z.V).hom)) := by
      calc ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
            (braidRaw u X Y ▷ Z.V) ≫ (α_ Y.V X.V Z.V).hom ≫ (Y.V ◁ braidRaw u X Z)
          = (((u ^ lorentzForm a b : Rˣ) : R)) •
              (((β_ X.V Y.V).hom ▷ Z.V) ≫
                (((Y.wtProj b ⊗ₘ X.wtProj a) ⊗ₘ Z.wtProj c) ≫ (α_ Y.V X.V Z.V).hom) ≫
                (Y.V ◁ braidRaw u X Z)) := by
              rw [← Category.assoc _ (braidRaw u X Y ▷ Z.V), proj_comp_braidRaw_whiskerRight]
              simp only [Linear.smul_comp, Category.assoc]
        _ = (((u ^ (lorentzForm a b + lorentzForm a c) : Rˣ) : R)) •
              (((β_ X.V Y.V).hom ▷ Z.V) ≫ (α_ Y.V X.V Z.V).hom ≫
                (Y.V ◁ (β_ X.V Z.V).hom) ≫ (Y.wtProj b ⊗ₘ (Z.wtProj c ⊗ₘ X.wtProj a))) := by
              rw [MonoidalCategory.associator_naturality, Category.assoc,
                proj_comp_whiskerLeft_braidRaw, Linear.comp_smul, Linear.comp_smul,
                smul_smul, ← Units.val_mul, ← zpow_add]
        _ = (((u ^ (lorentzForm a b + lorentzForm a c) : Rˣ) : R)) •
              (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
                ((β_ X.V Y.V).hom ▷ Z.V) ≫ (α_ Y.V X.V Z.V).hom ≫ (Y.V ◁ (β_ X.V Z.V).hom)) := by
              rw [← proj_comp_whiskerLeft_symmBraid,
                ← Category.assoc (α_ Y.V X.V Z.V).hom, ← MonoidalCategory.associator_naturality]
              simp only [Category.assoc]
              rw [← Category.assoc ((β_ X.V Y.V).hom ▷ Z.V), ← proj_comp_symmBraid_whiskerRight]
              simp only [Category.assoc]
    rw [hlhs, hrhs, lorentzForm_add_right, BraidedCategory.hexagon_forward]
  hexagon_reverse X Y Z := by
    apply Hom.ext
    simp only [comp_hom, associator_inv_hom, whiskerRight_hom, whiskerLeft_hom, braidIsoC]
    rw [← Iso.cancel_iso_hom_left (α_ X.V Y.V Z.V)]
    apply eq_of_triple_proj; intro a _ b _ c _
    have hsplit : (X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c =
        ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
          ((X ⊗ Y).wtProj (a + b) ⊗ₘ Z.wtProj c) := by
      rw [tensorHom_comp_tensorHom, proj_pair_comp_tensorProj, if_pos rfl,
        Z.wtProj_mul, if_pos rfl]
    have hlhs :
        ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
          (α_ X.V Y.V Z.V).hom ≫ (α_ X.V Y.V Z.V).inv ≫
            braidRaw u (X ⊗ Y) Z ≫ (α_ Z.V X.V Y.V).inv =
        (((u ^ lorentzForm (a + b) c : Rˣ) : R)) •
          (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
            (β_ (X.V ⊗ Y.V) Z.V).hom ≫ (α_ Z.V X.V Y.V).inv) := by
      rw [Iso.hom_inv_id_assoc]
      calc ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
            braidRaw u (X ⊗ Y) Z ≫ (α_ Z.V X.V Y.V).inv
          = ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
              (((X ⊗ Y).wtProj (a + b) ⊗ₘ Z.wtProj c) ≫ braidRaw u (X ⊗ Y) Z) ≫
              (α_ Z.V X.V Y.V).inv := by
              conv_lhs => rw [hsplit]
              simp only [Category.assoc]
        _ = (((u ^ lorentzForm (a + b) c : Rˣ) : R)) •
              (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
                ((X ⊗ Y).wtProj (a + b) ⊗ₘ Z.wtProj c) ≫
                (β_ (X.V ⊗ Y.V) Z.V).hom ≫ (α_ Z.V X.V Y.V).inv) := by
              rw [braidRaw_on_proj]
              simp only [Linear.smul_comp, Linear.comp_smul, Category.assoc]
              rfl
        _ = (((u ^ lorentzForm (a + b) c : Rˣ) : R)) •
              (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
                (β_ (X.V ⊗ Y.V) Z.V).hom ≫ (α_ Z.V X.V Y.V).inv) := by
              rw [← Category.assoc ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c), ← hsplit]
    have hrhs :
        ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
          (α_ X.V Y.V Z.V).hom ≫ (X.V ◁ braidRaw u Y Z) ≫
            (α_ X.V Z.V Y.V).inv ≫ (braidRaw u X Z ▷ Y.V) =
        (((u ^ (lorentzForm b c + lorentzForm a c) : Rˣ) : R)) •
          (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
            (α_ X.V Y.V Z.V).hom ≫ (X.V ◁ (β_ Y.V Z.V).hom) ≫
              (α_ X.V Z.V Y.V).inv ≫ ((β_ X.V Z.V).hom ▷ Y.V)) := by
      calc ((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
            (α_ X.V Y.V Z.V).hom ≫ (X.V ◁ braidRaw u Y Z) ≫
              (α_ X.V Z.V Y.V).inv ≫ (braidRaw u X Z ▷ Y.V)
          = (α_ X.V Y.V Z.V).hom ≫
              ((X.wtProj a ⊗ₘ (Y.wtProj b ⊗ₘ Z.wtProj c)) ≫ (X.V ◁ braidRaw u Y Z)) ≫
              (α_ X.V Z.V Y.V).inv ≫ (braidRaw u X Z ▷ Y.V) := by
              rw [← Category.assoc _ (α_ X.V Y.V Z.V).hom,
                MonoidalCategory.associator_naturality]
              simp only [Category.assoc]
        _ = (((u ^ lorentzForm b c : Rˣ) : R)) •
              ((α_ X.V Y.V Z.V).hom ≫ (X.V ◁ (β_ Y.V Z.V).hom) ≫
                ((X.wtProj a ⊗ₘ (Z.wtProj c ⊗ₘ Y.wtProj b)) ≫ (α_ X.V Z.V Y.V).inv) ≫
                (braidRaw u X Z ▷ Y.V)) := by
              rw [proj_comp_whiskerLeft_braidRaw]
              simp only [Linear.smul_comp, Linear.comp_smul, Category.assoc]
        _ = (((u ^ (lorentzForm b c + lorentzForm a c) : Rˣ) : R)) •
              ((α_ X.V Y.V Z.V).hom ≫ (X.V ◁ (β_ Y.V Z.V).hom) ≫
                (α_ X.V Z.V Y.V).inv ≫ ((β_ X.V Z.V).hom ▷ Y.V) ≫
                ((Z.wtProj c ⊗ₘ X.wtProj a) ⊗ₘ Y.wtProj b)) := by
              rw [assoc_inv_natural, Category.assoc, proj_comp_braidRaw_whiskerRight,
                Linear.comp_smul, Linear.comp_smul, Linear.comp_smul, smul_smul,
                ← Units.val_mul, ← zpow_add]
        _ = (((u ^ (lorentzForm b c + lorentzForm a c) : Rˣ) : R)) •
              (((X.wtProj a ⊗ₘ Y.wtProj b) ⊗ₘ Z.wtProj c) ≫
                (α_ X.V Y.V Z.V).hom ≫ (X.V ◁ (β_ Y.V Z.V).hom) ≫
                  (α_ X.V Z.V Y.V).inv ≫ ((β_ X.V Z.V).hom ▷ Y.V)) := by
              rw [← proj_comp_symmBraid_whiskerRight,
                ← Category.assoc (α_ X.V Z.V Y.V).inv, ← assoc_inv_natural]
              simp only [Category.assoc]
              rw [← Category.assoc (X.V ◁ (β_ Y.V Z.V).hom), ← proj_comp_whiskerLeft_symmBraid]
              simp only [Category.assoc]
              rw [← Category.assoc (α_ X.V Y.V Z.V).hom, ← MonoidalCategory.associator_naturality]
              simp only [Category.assoc]
    rw [hlhs, hrhs, lorentzForm_add_left, add_comm (lorentzForm b c) (lorentzForm a c),
      ← BraidedCategory.hexagon_reverse, Iso.hom_inv_id_assoc]

@[simp] lemma braiding_hom_hom (X Y : CartanCat R u) :
    (β_ X Y).hom.hom = braidRaw u X Y := rfl

/-- Underlying `FreeFinModuleCat` morphism of the quadratic balancing twist `θ_X`. -/
noncomputable def twistRaw (u : Rˣ) (X : CartanCat R u) : X.V ⟶ X.V :=
  ∑ a ∈ X.supp, (((u ^ quadForm a : Rˣ) : R)) • X.wtProj a

/-- Underlying `FreeFinModuleCat` morphism of the inverse twist `θ_X⁻¹`. -/
noncomputable def twistInvRaw (u : Rˣ) (X : CartanCat R u) : X.V ⟶ X.V :=
  ∑ a ∈ X.supp, (((u ^ (-quadForm a) : Rˣ) : R)) • X.wtProj a

lemma twistRaw_on_proj (u : Rˣ) (X : CartanCat R u) (a : Wt) :
    X.wtProj a ≫ twistRaw u X = (((u ^ quadForm a : Rˣ) : R)) • X.wtProj a := by
  by_cases ha : a ∈ X.supp
  · unfold twistRaw
    rw [Preadditive.comp_sum, Finset.sum_eq_single a
      (fun a' _ hne => by
        rw [Linear.comp_smul, X.wtProj_mul, if_neg hne.symm, smul_zero])
      (fun hnot => absurd ha hnot)]
    rw [Linear.comp_smul, X.wtProj_mul, if_pos rfl]
  · rw [X.wtProj_outside a ha, Limits.zero_comp, smul_zero]

lemma comp_twistRaw_on_proj (u : Rˣ) (X : CartanCat R u) (a : Wt) :
    twistRaw u X ≫ X.wtProj a = (((u ^ quadForm a : Rˣ) : R)) • X.wtProj a := by
  by_cases ha : a ∈ X.supp
  · unfold twistRaw
    rw [Preadditive.sum_comp, Finset.sum_eq_single a
      (fun a' _ hne => by
        rw [Linear.smul_comp, X.wtProj_mul, if_neg hne, smul_zero])
      (fun hnot => absurd ha hnot)]
    rw [Linear.smul_comp, X.wtProj_mul, if_pos rfl]
  · rw [X.wtProj_outside a ha, Limits.comp_zero, smul_zero]

lemma twistInvRaw_on_proj (u : Rˣ) (X : CartanCat R u) (a : Wt) :
    X.wtProj a ≫ twistInvRaw u X = (((u ^ (-quadForm a) : Rˣ) : R)) • X.wtProj a := by
  by_cases ha : a ∈ X.supp
  · unfold twistInvRaw
    rw [Preadditive.comp_sum, Finset.sum_eq_single a
      (fun a' _ hne => by
        rw [Linear.comp_smul, X.wtProj_mul, if_neg hne.symm, smul_zero])
      (fun hnot => absurd ha hnot)]
    rw [Linear.comp_smul, X.wtProj_mul, if_pos rfl]
  · rw [X.wtProj_outside a ha, Limits.zero_comp, smul_zero]

lemma twistRaw_comm (u : Rˣ) (X : CartanCat R u) (k : Wt) :
    X.wtProj k ≫ twistRaw u X = twistRaw u X ≫ X.wtProj k := by
  rw [twistRaw_on_proj, comp_twistRaw_on_proj]

lemma twistRaw_mul_inv (u : Rˣ) (X : CartanCat R u) :
    twistRaw u X ≫ twistInvRaw u X = 𝟙 X.V := by
  apply eq_of_single_proj; intro a _
  rw [← Category.assoc, twistRaw_on_proj, Linear.smul_comp, twistInvRaw_on_proj,
    smul_smul, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one,
    one_smul, Category.comp_id]

lemma twistInvRaw_mul_hom (u : Rˣ) (X : CartanCat R u) :
    twistInvRaw u X ≫ twistRaw u X = 𝟙 X.V := by
  apply eq_of_single_proj; intro a _
  rw [← Category.assoc, twistInvRaw_on_proj, Linear.smul_comp, twistRaw_on_proj,
    smul_smul, ← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one,
    one_smul, Category.comp_id]

noncomputable instance : MathlibExt.BalancedCategory (CartanCat R u) where
  twist X := ⟨twistRaw u X, twistRaw_comm u X⟩
  twist_isIso X :=
    let rawIso : X.V ≅ X.V :=
      { hom := twistRaw u X
        inv := twistInvRaw u X
        hom_inv_id := twistRaw_mul_inv u X
        inv_hom_id := twistInvRaw_mul_hom u X }
    ⟨⟨⟨rawIso.inv, iso_inv_comm X X rawIso (twistRaw_comm u X)⟩,
      by apply Hom.ext; exact rawIso.hom_inv_id, by apply Hom.ext; exact rawIso.inv_hom_id⟩⟩
  twist_unit := by
    apply Hom.ext
    change ∑ a ∈ ({(0 : Wt)} : Finset Wt),
      (((u ^ quadForm a : Rˣ) : R)) • (if a = 0 then 𝟙 _ else 0) = 𝟙 _
    rw [Finset.sum_singleton, if_pos rfl, quadForm_zero, zpow_zero, Units.val_one, one_smul]
  twist_naturality {X Y} f := by
    apply Hom.ext; simp only [comp_hom]
    apply eq_of_single_proj; intro a _
    rw [← Category.assoc, twistRaw_on_proj, Linear.smul_comp, f.comm a,
      ← Category.assoc, f.comm a, Category.assoc, twistRaw_on_proj, Linear.comp_smul]
  twist_tensor X Y := by
    apply Hom.ext; simp only [comp_hom, braiding_hom_hom, tensorHom_hom]
    apply eq_of_pair_proj; intro a _ b _
    have hab : X.wtProj a ⊗ₘ Y.wtProj b =
        (X.wtProj a ⊗ₘ Y.wtProj b) ≫ (X ⊗ Y).wtProj (a + b) := by
      rw [proj_pair_comp_tensorProj, if_pos rfl]
    have hlhs : (X.wtProj a ⊗ₘ Y.wtProj b) ≫ twistRaw u (X ⊗ Y) =
        (((u ^ quadForm (a + b) : Rˣ) : R)) • (X.wtProj a ⊗ₘ Y.wtProj b) := by
      rw [hab, Category.assoc, twistRaw_on_proj, Linear.comp_smul, ← hab]
    have hrhs : (X.wtProj a ⊗ₘ Y.wtProj b) ≫
        braidRaw u X Y ≫ braidRaw u Y X ≫ (twistRaw u X ⊗ₘ twistRaw u Y) =
        (((u ^ (lorentzForm a b + lorentzForm b a + quadForm a + quadForm b) : Rˣ) : R)) •
          (X.wtProj a ⊗ₘ Y.wtProj b) := by
      rw [← Category.assoc _ (braidRaw u X Y), braidRaw_on_proj, Linear.smul_comp,
        symm_braid_natural, Category.assoc, ← Category.assoc (Y.wtProj b ⊗ₘ X.wtProj a),
        braidRaw_on_proj, Linear.smul_comp, Linear.comp_smul, smul_smul,
        symm_braid_natural, Category.assoc,
        ← Category.assoc (β_ X.V Y.V).hom (β_ Y.V X.V).hom,
        SymmetricCategory.symmetry, Category.id_comp, tensorHom_comp_tensorHom,
        twistRaw_on_proj, twistRaw_on_proj, tensorHom_smul_left, tensorHom_smul_right,
        smul_smul, smul_smul]
      congr 1
      simp only [← Units.val_mul, ← zpow_add, add_assoc]
    rw [hlhs, hrhs, quadForm_add]

/-! ## §4 Right-Rigidity / Full Rigidity & Monoidal Forgetful Fibre Functor -/

/-- Dual object in `CartanCat R u`, negating weights via `rightAdjointMate`. -/
noncomputable def dualObjC (X : CartanCat R u) : CartanCat R u where
  V := X.Vᘁ
  supp := X.supp.image (- ·)
  wtProj g := (X.wtProj (-g))ᘁ
  wtProj_outside g hg := by
    have hng : -g ∉ X.supp := fun hm =>
      hg (Finset.mem_image.mpr ⟨-g, hm, neg_neg g⟩)
    rw [X.wtProj_outside (-g) hng, rightAdjointMate_zero_ff]
  wtProj_mul g h := by
    rw [← comp_rightAdjointMate, X.wtProj_mul (-h) (-g)]
    by_cases hgh : g = h
    · subst hgh; simp
    · have hne : -h ≠ -g := fun heq => hgh (neg_inj.mp heq.symm)
      rw [if_neg hne, if_neg hgh, rightAdjointMate_zero_ff]
  wtProj_sum := by
    rw [Finset.sum_image (fun a _ b _ h => neg_inj.mp h)]
    simp_rw [neg_neg]
    rw [← rightAdjointMate_sum_ff, X.wtProj_sum, rightAdjointMate_id]

lemma coeval_comm (X : CartanCat R u) (k : Wt) :
    (𝟙_ (CartanCat R u)).wtProj k ≫ η_ X.V X.Vᘁ =
      η_ X.V X.Vᘁ ≫ (X ⊗ dualObjC X).wtProj k := by
  have hzero : ∀ g : Wt, g ≠ 0 → η_ X.V X.Vᘁ ≫ (X ⊗ dualObjC X).wtProj g = 0 := by
    intro g hg
    change η_ X.V X.Vᘁ ≫ tensorProj X (dualObjC X) g = 0
    unfold tensorProj
    rw [Preadditive.comp_sum]
    apply Finset.sum_eq_zero; intro a _
    rw [Preadditive.comp_sum]
    apply Finset.sum_eq_zero; intro b _
    split_ifs with hab
    · have hne : -b ≠ a := by
        intro heq; subst heq; simp at hab; exact hg hab.symm
      change η_ X.V X.Vᘁ ≫ (X.wtProj a ⊗ₘ (X.wtProj (-b))ᘁ) = 0
      rw [tensorHom_def, ← Category.assoc, ← coevaluation_comp_rightAdjointMate (X.wtProj a),
        Category.assoc, ← MonoidalCategory.whiskerLeft_comp, ← comp_rightAdjointMate,
        X.wtProj_mul (-b) a, if_neg hne, rightAdjointMate_zero_ff,
        MonoidalPreadditive.whiskerLeft_zero, Limits.comp_zero]
    · simp
  by_cases hk : k = 0
  · subst hk
    change (if (0 : Wt) = 0 then 𝟙 _ else 0) ≫ η_ X.V X.Vᘁ = _
    rw [if_pos rfl, Category.id_comp]
    erw [comp_wtProj_eq_self_of_other_zero _ 0 hzero]
    rfl
  · change (if k = 0 then 𝟙 _ else 0) ≫ η_ X.V X.Vᘁ = _
    rw [if_neg hk, Limits.zero_comp, hzero k hk]

lemma eval_comm (X : CartanCat R u) (k : Wt) :
    (dualObjC X ⊗ X).wtProj k ≫ ε_ X.V X.Vᘁ =
      ε_ X.V X.Vᘁ ≫ (𝟙_ (CartanCat R u)).wtProj k := by
  have hzero : ∀ g : Wt, g ≠ 0 → (dualObjC X ⊗ X).wtProj g ≫ ε_ X.V X.Vᘁ = 0 := by
    intro g hg
    change tensorProj (dualObjC X) X g ≫ ε_ X.V X.Vᘁ = 0
    unfold tensorProj
    rw [Preadditive.sum_comp]
    apply Finset.sum_eq_zero; intro a _
    rw [Preadditive.sum_comp]
    apply Finset.sum_eq_zero; intro b _
    split_ifs with hab
    · have hne : b ≠ -a := by
        intro heq; subst heq; simp at hab; exact hg hab.symm
      change ((X.wtProj (-a))ᘁ ⊗ₘ X.wtProj b) ≫ ε_ X.V X.Vᘁ = 0
      rw [tensorHom_def, ← MonoidalCategory.whisker_exchange, Category.assoc,
        rightAdjointMate_comp_evaluation (X.wtProj (-a)), ← Category.assoc,
        ← MonoidalCategory.whiskerLeft_comp, X.wtProj_mul b (-a), if_neg hne,
        MonoidalPreadditive.whiskerLeft_zero, Limits.zero_comp]
    · simp
  by_cases hk : k = 0
  · subst hk
    change _ = ε_ X.V X.Vᘁ ≫ (if (0 : Wt) = 0 then 𝟙 _ else 0)
    rw [if_pos rfl, Category.comp_id, wtProj_comp_eq_self_of_other_zero _ 0 hzero]
  · change _ = ε_ X.V X.Vᘁ ≫ (if k = 0 then 𝟙 _ else 0)
    rw [if_neg hk, Limits.comp_zero, hzero k hk]

noncomputable instance exactPairingC (X : CartanCat R u) : ExactPairing X (dualObjC X) where
  coevaluation' := ⟨η_ X.V X.Vᘁ, coeval_comm X⟩
  evaluation' := ⟨ε_ X.V X.Vᘁ, eval_comm X⟩
  coevaluation_evaluation' := by apply Hom.ext; exact ExactPairing.coevaluation_evaluation' (X := X.V) (Y := X.Vᘁ)
  evaluation_coevaluation' := by apply Hom.ext; exact ExactPairing.evaluation_coevaluation' (X := X.V) (Y := X.Vᘁ)

noncomputable instance hasRightDualC (X : CartanCat R u) : HasRightDual X := ⟨dualObjC X⟩

noncomputable instance : RightRigidCategory (CartanCat R u) where

noncomputable instance : RigidCategory (CartanCat R u) :=
  BraidedCategory.rigidCategoryOfRightRigidCategory (C := CartanCat R u)

/-- Monoidal, faithful, `R`-linear forgetful fibre functor `CartanCat R u ⥤ ModuleCat.{w} R`. -/
def fibreFunctorC (R : Type w) [CommRing R] (u : Rˣ) :
    CartanCat R u ⥤ ModuleCat.{w} R where
  obj X := X.V.obj
  map f := f.hom.hom

instance (R : Type w) [CommRing R] (u : Rˣ) : (fibreFunctorC R u).Faithful where
  map_injective h := Hom.ext (InducedCategory.hom_ext h)

instance (R : Type w) [CommRing R] (u : Rˣ) : (fibreFunctorC R u).Additive where
  map_add := rfl

instance (R : Type w) [CommRing R] (u : Rˣ) : (fibreFunctorC R u).Linear R where
  map_smul _ _ := rfl

/-- Core monoidal structure on `fibreFunctorC`. -/
def fibreCoreMonoidal (R : Type w) [CommRing R] (u : Rˣ) :
    (fibreFunctorC R u).CoreMonoidal where
  εIso := Iso.refl _
  μIso _ _ := Iso.refl _
  μIso_hom_natural_left _ _ := rfl
  μIso_hom_natural_right _ _ := rfl
  associativity _ _ _ := by
    apply ModuleCat.hom_ext; apply TensorProduct.ext_threefold; intro x y z; rfl
  left_unitality _ := by
    apply ModuleCat.hom_ext; apply TensorProduct.ext'; intro r x; rfl
  right_unitality _ := by
    apply ModuleCat.hom_ext; apply TensorProduct.ext'; intro x r; rfl

noncomputable instance (R : Type w) [CommRing R] (u : Rˣ) :
    (fibreFunctorC R u).Monoidal :=
  (fibreCoreMonoidal R u).toMonoidal

/-- Ring isomorphism `R ≃+* End(𝟙)` in `CartanCat R u`. -/
noncomputable def unitEndEquivC (R : Type w) [CommRing R] (u : Rˣ) :
    R ≃+* End (𝟙_ (CartanCat R u)) where
  toFun r := End.of (r • 𝟙 (𝟙_ (CartanCat R u)))
  invFun f := f.asHom.hom.hom.hom (1 : R)
  left_inv r := by
    simp [CartanCat.smul_hom, CartanCat.id_hom, ff_hom_smul, ff_hom_id]
  right_inv f := by
    apply End.ext; apply Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
    apply LinearMap.ext; intro (x : R)
    simp only [CartanCat.smul_hom, CartanCat.id_hom, ff_hom_smul, ff_hom_id,
      LinearMap.smul_apply, LinearMap.id_apply, smul_eq_mul]
    conv_rhs => rw [show x = x • (1 : R) by rw [smul_eq_mul, mul_one]]
    rw [map_smul, smul_eq_mul, mul_comm]
  map_mul' a b := by
    apply End.ext
    rw [End.mul_asHom, mul_smul, Linear.smul_comp, Linear.comp_smul, Category.id_comp,
      smul_smul, smul_smul, mul_comm]
  map_add' a b := by
    apply End.ext
    show (a + b) • 𝟙 _ = a • 𝟙 _ + b • 𝟙 _
    rw [add_smul]

end Spine

end CartanCat

/-! ## §5 Basis-Graded Objects, `A = M₂(R)`, `Ω¹(A)`, `Ad(A)`, `Vf`, and `qFaithfulQOU` -/

section ConcreteWitness

open CartanCat

variable {R : Type w} [CommRing R]

/-- Standard basis vector `e_i` of `ι → R`. -/
def eb {ι : Type} [DecidableEq ι] (i : ι) : ι → R := Pi.single i 1

lemma pi_eq_sum_eb {ι : Type} [Fintype ι] [DecidableEq ι] (x : ι → R) :
    x = ∑ i : ι, x i • eb i := by
  ext j
  simp [eb, Finset.sum_apply, Pi.single_apply]

lemma forall_fin4 {P : Fin 4 → Prop} (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) :
    ∀ i : Fin 4, P i := by
  intro ⟨i, hi⟩
  match i with
  | 0 => exact h0
  | 1 => exact h1
  | 2 => exact h2
  | 3 => exact h3
  | n + 4 => omega

lemma forall_fin2 {P : Fin 2 → Prop} (h0 : P 0) (h1 : P 1) :
    ∀ i : Fin 2, P i := by
  intro ⟨i, hi⟩
  match i with
  | 0 => exact h0
  | 1 => exact h1
  | n + 2 => omega

lemma eq_of_eb_tmul {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (L₁ L₂ : ((ι → R) ⊗[R] (κ → R)) →ₗ[R] M)
    (h : ∀ (i : ι) (j : κ), L₁ (eb i ⊗ₜ[R] eb j) = L₂ (eb i ⊗ₜ[R] eb j)) :
    L₁ = L₂ := by
  apply TensorProduct.ext'; intro x y
  rw [pi_eq_sum_eb x]
  simp only [TensorProduct.sum_tmul, map_sum]
  apply Finset.sum_congr rfl; intro i _
  rw [pi_eq_sum_eb y]
  simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul, map_sum, map_smul]
  apply Finset.sum_congr rfl; intro j _
  rw [TensorProduct.smul_tmul, TensorProduct.tmul_smul, map_smul, map_smul, h i j]

/-- Weight-`g` coordinate projection on `ι → R`. -/
def basisProjL {ι : Type} [DecidableEq ι] (wt : ι → Wt) (g : Wt) : (ι → R) →ₗ[R] (ι → R) where
  toFun f i := if wt i = g then f i else 0
  map_add' x y := by ext i; by_cases h : wt i = g <;> simp [h]
  map_smul' r x := by ext i; by_cases h : wt i = g <;> simp [h]

@[simp] lemma basisProjL_apply {ι : Type} [DecidableEq ι] (wt : ι → Wt) (g : Wt)
    (f : ι → R) (i : ι) :
    basisProjL wt g f i = if wt i = g then f i else 0 := rfl

lemma basisProjL_eb {ι : Type} [DecidableEq ι] (wt : ι → Wt) (g : Wt) (i : ι) :
    basisProjL (R := R) wt g (eb i) = if wt i = g then eb i else 0 := by
  ext j
  by_cases hij : j = i
  · subst hij; by_cases h : wt j = g <;> simp [eb, h]
  · by_cases h : wt i = g <;> simp [eb, hij, h]

/-- Build an object of `CartanCat R u` from a finite basis type `ι` and weight map `wt : ι → Wt`. -/
abbrev mkBasisObj (u : Rˣ) {ι : Type} [Fintype ι] [DecidableEq ι] (wt : ι → Wt) :
    CartanCat R u where
  V := ff (ι → R)
  supp := Finset.univ.image wt
  wtProj g := fh (X := ff (ι → R)) (Y := ff (ι → R)) (basisProjL wt g)
  wtProj_outside g hg := by
    rw [fh_zero]; apply fh_inj; apply LinearMap.ext; intro (f : ι → R); ext i
    have hne : wt i ≠ g := fun heq => hg (Finset.mem_image.mpr ⟨i, Finset.mem_univ i, heq⟩)
    simp [hne]; rfl
  wtProj_mul g h := by
    rw [fh_comp]
    split_ifs with hgh
    · subst hgh
      apply fh_inj; apply LinearMap.ext; intro (f : ι → R); ext i
      by_cases hi : wt i = g <;> simp [hi]
    · rw [fh_zero]; apply fh_inj; apply LinearMap.ext; intro (f : ι → R); ext i
      by_cases hi : wt i = g <;> (simp [hi, hgh]; rfl)
  wtProj_sum := by
    have hlin : (∑ g ∈ Finset.univ.image wt,
        fh (X := ff (ι → R)) (Y := ff (ι → R)) (basisProjL wt g)) =
        fh (∑ g ∈ Finset.univ.image wt, basisProjL (R := R) wt g) := by
      induction (Finset.univ.image wt) using Finset.cons_induction with
      | empty => rfl
      | cons a s ha ih => rw [Finset.sum_cons, ih, fh_add, Finset.sum_cons]
    rw [hlin, FreeFin.id_eq]
    apply fh_inj; apply LinearMap.ext; intro (f : ι → R); ext i
    simp only [LinearMap.sum_apply, basisProjL_apply, Finset.sum_apply, LinearMap.id_apply]
    rw [Finset.sum_ite_eq (Finset.univ.image wt) (wt i) (fun _ => f i)]
    simp

lemma fixed_wtProj_iff_all {u : Rˣ} {Y : CartanCat R u} (w₀ : Wt) (v : Y.V.obj)
    (hfix : (Y.wtProj w₀).hom v = v) (g : Wt) :
    (Y.wtProj g).hom v = if w₀ = g then v else 0 := by
  calc (Y.wtProj g).hom v
      = (Y.wtProj g).hom ((Y.wtProj w₀).hom v) := by rw [hfix]
    _ = ((Y.wtProj w₀ ≫ Y.wtProj g).hom) v := rfl
    _ = (if w₀ = g then Y.wtProj w₀ else 0).hom v := by rw [Y.wtProj_mul]
    _ = if w₀ = g then v else 0 := by split_ifs <;> [exact hfix; rfl]

lemma tensorProj_eb_tmul (u : Rˣ) {ι κ : Type} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] (wt₁ : ι → Wt) (wt₂ : κ → Wt) (k : Wt) (i : ι) (j : κ) :
    (((mkBasisObj (R := R) u wt₁ ⊗ mkBasisObj u wt₂).wtProj k).hom) (eb i ⊗ₜ[R] eb j) =
      if wt₁ i + wt₂ j = k then eb i ⊗ₜ[R] eb j else 0 := by
  change (tensorProj (mkBasisObj u wt₁) (mkBasisObj u wt₂) k).hom (eb i ⊗ₜ[R] eb j) = _
  unfold tensorProj
  simp only [ff_hom_sum, LinearMap.sum_apply]
  rw [Finset.sum_eq_single (wt₁ i)
    (fun a _ hne => by
      apply Finset.sum_eq_zero; intro b _
      split_ifs with hab
      · change TensorProduct.map (basisProjL wt₁ a) (basisProjL wt₂ b) (eb i ⊗ₜ eb j) = 0
        rw [TensorProduct.map_tmul, basisProjL_eb, if_neg hne.symm, zero_tmul]
      · rfl)
    (fun hnot => absurd (Finset.mem_image_of_mem wt₁ (Finset.mem_univ i)) hnot)]
  rw [Finset.sum_eq_single (wt₂ j)
    (fun b _ hne => by
      split_ifs with hab
      · change TensorProduct.map (basisProjL wt₁ (wt₁ i)) (basisProjL wt₂ b) (eb i ⊗ₜ eb j) = 0
        rw [TensorProduct.map_tmul, basisProjL_eb, basisProjL_eb, if_neg hne.symm, tmul_zero]
      · rfl)
    (fun hnot => absurd (Finset.mem_image_of_mem wt₂ (Finset.mem_univ j)) hnot)]
  split_ifs with hab
  · change TensorProduct.map (basisProjL wt₁ (wt₁ i)) (basisProjL wt₂ (wt₂ j)) (eb i ⊗ₜ eb j) = _
    rw [TensorProduct.map_tmul, basisProjL_eb, basisProjL_eb, if_pos rfl, if_pos rfl]
  · rfl

lemma braidRaw_eb_tmul (u : Rˣ) {ι κ : Type} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] (wt₁ : ι → Wt) (wt₂ : κ → Wt) (i : ι) (j : κ) :
    (braidRaw (R := R) u (mkBasisObj u wt₁) (mkBasisObj u wt₂)).hom (eb i ⊗ₜ[R] eb j) =
      (((u ^ lorentzForm (wt₁ i) (wt₂ j) : Rˣ) : R)) • (eb j ⊗ₜ[R] eb i) := by
  have hproj : ((mkBasisObj (R := R) u wt₁).wtProj (wt₁ i) ⊗ₘ
      (mkBasisObj u wt₂).wtProj (wt₂ j)).hom (eb i ⊗ₜ[R] eb j) = eb i ⊗ₜ[R] eb j := by
    change TensorProduct.map (basisProjL wt₁ (wt₁ i)) (basisProjL wt₂ (wt₂ j)) (eb i ⊗ₜ eb j) = _
    rw [TensorProduct.map_tmul, basisProjL_eb, basisProjL_eb, if_pos rfl, if_pos rfl]
  calc (braidRaw (R := R) u (mkBasisObj u wt₁) (mkBasisObj u wt₂)).hom (eb i ⊗ₜ[R] eb j)
      = ((((mkBasisObj (R := R) u wt₁).wtProj (wt₁ i) ⊗ₘ
            (mkBasisObj u wt₂).wtProj (wt₂ j)) ≫
          braidRaw u (mkBasisObj u wt₁) (mkBasisObj u wt₂)).hom) (eb i ⊗ₜ[R] eb j) := by
          rw [ff_comp_apply, hproj]
    _ = (((u ^ lorentzForm (wt₁ i) (wt₂ j) : Rˣ) : R)) • (eb j ⊗ₜ[R] eb i) := by
          rw [braidRaw_on_proj, ff_smul_apply,
            ff_comp_apply, hproj, braiding_hom_eq]
          rfl

lemma twist_eb (u : Rˣ) {ι : Type} [Fintype ι] [DecidableEq ι] (wt : ι → Wt) (i : ι) :
    (MathlibExt.BalancedCategory.twist (mkBasisObj (R := R) u wt)).hom.hom (eb i) =
      (((u ^ quadForm (wt i) : Rˣ) : R)) • eb i := by
  have hproj : ((mkBasisObj (R := R) u wt).wtProj (wt i)).hom (eb i) = eb i := by
    change basisProjL wt (wt i) (eb i) = eb i
    rw [basisProjL_eb, if_pos rfl]
  calc (twistRaw (R := R) u (mkBasisObj u wt)).hom (eb i)
      = (((mkBasisObj (R := R) u wt).wtProj (wt i) ≫ twistRaw u (mkBasisObj u wt)).hom) (eb i) := by
          rw [ff_comp_apply, hproj]
    _ = (((u ^ quadForm (wt i) : Rˣ) : R)) • eb i := by
          rw [twistRaw_on_proj, ff_smul_apply, hproj]

/-- Construct a morphism `mkBasisObj u wt₁ ⟶ Y` by checking `L (eb i)` has weight `wt₁ i`. -/
def mkHomBasisTo (u : Rˣ) {ι : Type} [Fintype ι] [DecidableEq ι] (wt₁ : ι → Wt)
    (Y : CartanCat R u) (L : (ι → R) →ₗ[R] Y.V.obj)
    (hwt : ∀ i : ι, (Y.wtProj (wt₁ i)).hom (L (eb i)) = L (eb i)) :
    mkBasisObj u wt₁ ⟶ Y where
  hom := fh (X := (mkBasisObj u wt₁).V) (Y := Y.V) L
  comm g := by
    apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply LinearMap.ext; intro x
    rw [pi_eq_sum_eb x]
    simp only [ff_comp_apply, map_sum, map_smul]
    apply Finset.sum_congr rfl; intro i _
    congr 1
    change L (basisProjL wt₁ g (eb i)) = (Y.wtProj g).hom (L (eb i))
    rw [basisProjL_eb, fixed_wtProj_iff_all (wt₁ i) (L (eb i)) (hwt i) g]
    split_ifs <;> simp

/-- Construct a morphism `mkBasisObj u wt₁ ⊗ mkBasisObj u wt₂ ⟶ Y` by checking pure basis tensors. -/
def mkHomTensorTo (u : Rˣ) {ι κ : Type} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] (wt₁ : ι → Wt) (wt₂ : κ → Wt)
    (Y : CartanCat R u) (L : ((ι → R) ⊗[R] (κ → R)) →ₗ[R] Y.V.obj)
    (hwt : ∀ (i : ι) (j : κ),
      (Y.wtProj (wt₁ i + wt₂ j)).hom (L (eb i ⊗ₜ[R] eb j)) = L (eb i ⊗ₜ[R] eb j)) :
    (mkBasisObj u wt₁ ⊗ mkBasisObj u wt₂) ⟶ Y where
  hom := fh (X := (mkBasisObj u wt₁ ⊗ mkBasisObj u wt₂).V) (Y := Y.V) L
  comm g := by
    apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply eq_of_eb_tmul; intro i j
    try simp only [ff_comp_apply, ff_hom_comp, LinearMap.comp_apply]
    change L (((mkBasisObj u wt₁ ⊗ mkBasisObj u wt₂).wtProj g).hom (eb i ⊗ₜ[R] eb j)) =
      (Y.wtProj g).hom (L (eb i ⊗ₜ[R] eb j))
    rw [tensorProj_eb_tmul, fixed_wtProj_iff_all (wt₁ i + wt₂ j) _ (hwt i j) g]
    split_ifs <;> simp

/-- Construct a morphism `𝟙_ (CartanCat R u) ⟶ Y` from a weight-`0` element `L 1`. -/
def mkHomUnitTo (u : Rˣ) (Y : CartanCat R u) (L : R →ₗ[R] Y.V.obj)
    (hwt : (Y.wtProj 0).hom (L 1) = L 1) :
    𝟙_ (CartanCat R u) ⟶ Y where
  hom := fh (X := (𝟙_ (CartanCat R u)).V) (Y := Y.V) L
  comm g := by
    apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply LinearMap.ext_ring
    try simp only [ff_comp_apply, ff_hom_comp, LinearMap.comp_apply]
    change L (((𝟙_ (CartanCat R u)).wtProj g).hom (1 : R)) = (Y.wtProj g).hom (L 1)
    rw [fixed_wtProj_iff_all 0 (L 1) hwt g, CartanCat.tensorUnit_wtProj]
    rcases eq_or_ne g 0 with rfl | hg
    · simp
    · rw [if_neg hg, if_neg hg.symm, ff_zero_apply, map_zero]

/-! ### Matrix Algebra `A = M₂(R)` on Null-Cone Weights `![(0,0), (2,2), (-2,-2), (0,0)]` -/

/-- Four-component underlying module `M₂(R)` in basis `(E_{00}, E_{01}, E_{10}, E_{11})`. -/
abbrev F4 (R : Type w) := Fin 4 → R

/-- Null-cone weights for `(E_{00}, E_{01}, E_{10}, E_{11})` from `U = R_{(1,1)} ⊕ R_{(-1,-1)}`. -/
def wtA : Fin 4 → Wt := ![((0, 0), (0, 0)), ((2, 2), (0, 0)), ((-2, -2), (0, 0)), ((0, 0), (0, 0))]

/-- All pairwise Lorentzian pairings among `wtA` vanish (`B(±(2,2), ±(2,2)) = 0`). -/
lemma lorentzForm_wtA_zero (i j : Fin 4) : lorentzForm (wtA i) (wtA j) = 0 := by
  fin_cases i <;> fin_cases j <;> rfl

/-- The Frobenius–Hopf carrier object `A = M₂(R)` in `CartanCat R u`. -/
abbrev objA (u : Rˣ) : CartanCat R u := mkBasisObj u wtA

/-- Matrix multiplication `(X, Y) ↦ X · Y` on `F4 R`. -/
noncomputable def mulAL : F4 R ⊗[R] F4 R →ₗ[R] F4 R :=
  TensorProduct.lift
    { toFun := fun x =>
        { toFun := fun y =>
            ![x 0 * y 0 + x 1 * y 2,
              x 0 * y 1 + x 1 * y 3,
              x 2 * y 0 + x 3 * y 2,
              x 2 * y 1 + x 3 * y 3]
          map_add' := fun y y' => by ext k; fin_cases k <;> simp <;> ring
          map_smul' := fun r y => by ext k; fin_cases k <;> simp <;> ring }
      map_add' := fun x x' => by ext y k; fin_cases k <;> simp <;> ring
      map_smul' := fun r x => by ext y k; fin_cases k <;> simp <;> ring }

@[simp] lemma mulAL_tmul (x y : F4 R) :
    mulAL (x ⊗ₜ[R] y) =
      ![x 0 * y 0 + x 1 * y 2,
        x 0 * y 1 + x 1 * y 3,
        x 2 * y 0 + x 3 * y 2,
        x 2 * y 1 + x 3 * y 3] := rfl

/-- Identity matrix `r ↦ r · (E_{00} + E_{11})`. -/
noncomputable def unitAL : R →ₗ[R] F4 R :=
  LinearMap.toSpanSingleton R (F4 R) (eb 0 + eb 3)

@[simp] lemma unitAL_apply (r : R) : unitAL r = r • (eb 0 + eb 3) := rfl

/-- Trace functional `X ↦ X_{00} + X_{11}` (Frobenius form and counit). -/
def counitAL : F4 R →ₗ[R] R where
  toFun x := x 0 + x 3
  map_add' x y := by simp; abel
  map_smul' r x := by simp; ring

@[simp] lemma counitAL_apply (x : F4 R) : counitAL x = x 0 + x 3 := rfl

/-- Symplectic adjugate involution `S([[a, b], [c, d]]) = [[d, -b], [-c, a]]`. -/
def antipodeAL : F4 R →ₗ[R] F4 R where
  toFun x := ![x 3, -x 1, -x 2, x 0]
  map_add' x y := by ext k; fin_cases k <;> simp <;> abel
  map_smul' r x := by ext k; fin_cases k <;> simp

@[simp] lemma antipodeAL_apply (x : F4 R) : antipodeAL x = ![x 3, -x 1, -x 2, x 0] := rfl

/-- Matrix Frobenius coproduct `Δ(E_{ij}) = E_{i0} ⊗ E_{0j} + E_{i1} ⊗ E_{1j}`. -/
noncomputable def comulAL : F4 R →ₗ[R] F4 R ⊗[R] F4 R where
  toFun x :=
    x 0 • (eb 0 ⊗ₜ[R] eb 0 + eb 1 ⊗ₜ[R] eb 2) +
    x 1 • (eb 0 ⊗ₜ[R] eb 1 + eb 1 ⊗ₜ[R] eb 3) +
    x 2 • (eb 2 ⊗ₜ[R] eb 0 + eb 3 ⊗ₜ[R] eb 2) +
    x 3 • (eb 2 ⊗ₜ[R] eb 1 + eb 3 ⊗ₜ[R] eb 3)
  map_add' x y := by simp only [Pi.add_apply, add_smul]; abel
  map_smul' r x := by simp only [Pi.smul_apply, smul_eq_mul, mul_smul, RingHom.id_apply, smul_add]

@[simp] lemma comulAL_apply (x : F4 R) :
    comulAL x =
      x 0 • (eb 0 ⊗ₜ[R] eb 0 + eb 1 ⊗ₜ[R] eb 2) +
      x 1 • (eb 0 ⊗ₜ[R] eb 1 + eb 1 ⊗ₜ[R] eb 3) +
      x 2 • (eb 2 ⊗ₜ[R] eb 0 + eb 3 ⊗ₜ[R] eb 2) +
      x 3 • (eb 2 ⊗ₜ[R] eb 1 + eb 3 ⊗ₜ[R] eb 3) := rfl

/-- Trace-pairing coevaluation `1 ↦ E_{00} ⊗ E_{00} + E_{01} ⊗ E_{10} + E_{10} ⊗ E_{01} + E_{11} ⊗ E_{11}`. -/
noncomputable def coevAL : R →ₗ[R] F4 R ⊗[R] F4 R :=
  LinearMap.toSpanSingleton R _
    (eb 0 ⊗ₜ[R] eb 0 + eb 1 ⊗ₜ[R] eb 2 + eb 2 ⊗ₜ[R] eb 1 + eb 3 ⊗ₜ[R] eb 3)

@[simp] lemma coevAL_apply (r : R) :
    coevAL r = r • (eb 0 ⊗ₜ[R] eb 0 + eb 1 ⊗ₜ[R] eb 2 + eb 2 ⊗ₜ[R] eb 1 + eb 3 ⊗ₜ[R] eb 3) := rfl

lemma braidRaw_objA_eq_comm (u : Rˣ) :
    braidRaw (R := R) u (objA u) (objA u) =
      fh (X := (objA u ⊗ objA u).V) (Y := (objA u ⊗ objA u).V)
        (TensorProduct.comm R (F4 R) (F4 R)).toLinearMap := by
  apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply eq_of_eb_tmul; intro i j
  change (braidRaw u (mkBasisObj u wtA) (mkBasisObj u wtA)).hom (eb i ⊗ₜ eb j) = eb j ⊗ₜ eb i
  rw [braidRaw_eb_tmul, lorentzForm_wtA_zero, zpow_zero, Units.val_one, one_smul]

noncomputable def mulAC (u : Rˣ) : (objA (R := R) u ⊗ objA u) ⟶ objA u :=
  mkHomTensorTo u wtA wtA (objA u) mulAL (by
    intro i j; ext k
    fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [wtA, eb])

noncomputable def unitAC (u : Rˣ) : 𝟙_ (CartanCat R u) ⟶ objA u :=
  mkHomUnitTo u (objA u) unitAL (by
    ext k; fin_cases k <;> simp [wtA, eb])

def counitAC (u : Rˣ) : objA (R := R) u ⟶ 𝟙_ (CartanCat R u) :=
  mkHomBasisTo u wtA (𝟙_ (CartanCat R u)) counitAL (by
    refine forall_fin4 ?_ ?_ ?_ ?_
    · simp [wtA]
    · change (((𝟙_ (CartanCat R u)).wtProj (wtA 1)).hom) (counitAL (R := R) (eb 1)) =
        counitAL (R := R) (eb 1)
      simp [wtA, counitAL_apply, eb]
    · change (((𝟙_ (CartanCat R u)).wtProj (wtA 2)).hom) (counitAL (R := R) (eb 2)) =
        counitAL (R := R) (eb 2)
      simp [wtA, counitAL_apply, eb]
    · simp [wtA])

def antipodeAC (u : Rˣ) : objA (R := R) u ⟶ objA u :=
  mkHomBasisTo u wtA (objA u) antipodeAL (by
    intro i; ext k
    fin_cases i <;> fin_cases k <;> simp [wtA, eb])

lemma comulAL_eb0 : comulAL (eb 0 : F4 R) = eb 0 ⊗ₜ[R] eb 0 + eb 1 ⊗ₜ[R] eb 2 := by
  simp [comulAL_apply, eb]
lemma comulAL_eb1 : comulAL (eb 1 : F4 R) = eb 0 ⊗ₜ[R] eb 1 + eb 1 ⊗ₜ[R] eb 3 := by
  simp [comulAL_apply, eb]
lemma comulAL_eb2 : comulAL (eb 2 : F4 R) = eb 2 ⊗ₜ[R] eb 0 + eb 3 ⊗ₜ[R] eb 2 := by
  simp [comulAL_apply, eb]
lemma comulAL_eb3 : comulAL (eb 3 : F4 R) = eb 2 ⊗ₜ[R] eb 1 + eb 3 ⊗ₜ[R] eb 3 := by
  simp [comulAL_apply, eb]

lemma eb0_eq : (eb 0 : F4 R) = ![1, 0, 0, 0] := by ext k; fin_cases k <;> simp [eb]
lemma eb1_eq : (eb 1 : F4 R) = ![0, 1, 0, 0] := by ext k; fin_cases k <;> simp [eb]
lemma eb2_eq : (eb 2 : F4 R) = ![0, 0, 1, 0] := by ext k; fin_cases k <;> simp [eb]
lemma eb3_eq : (eb 3 : F4 R) = ![0, 0, 0, 1] := by ext k; fin_cases k <;> simp [eb]
lemma vec0_eq : (![(0 : R), 0, 0, 0] : F4 R) = 0 := by ext k; fin_cases k <;> simp

noncomputable def comulAC (u : Rˣ) : objA (R := R) u ⟶ (objA u ⊗ objA u) :=
  mkHomBasisTo u wtA (objA u ⊗ objA u) comulAL (by
    refine forall_fin4 ?_ ?_ ?_ ?_
    · change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtA 0)).hom)
        (comulAL (eb 0 : F4 R)) = comulAL (eb 0 : F4 R)
      rw [comulAL_eb0, LinearMap.map_add, tensorProj_eb_tmul, tensorProj_eb_tmul]; simp [wtA]
    · change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtA 1)).hom)
        (comulAL (eb 1 : F4 R)) = comulAL (eb 1 : F4 R)
      rw [comulAL_eb1, LinearMap.map_add, tensorProj_eb_tmul, tensorProj_eb_tmul]; simp [wtA]
    · change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtA 2)).hom)
        (comulAL (eb 2 : F4 R)) = comulAL (eb 2 : F4 R)
      rw [comulAL_eb2, LinearMap.map_add, tensorProj_eb_tmul, tensorProj_eb_tmul]; simp [wtA]
    · change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtA 3)).hom)
        (comulAL (eb 3 : F4 R)) = comulAL (eb 3 : F4 R)
      rw [comulAL_eb3, LinearMap.map_add, tensorProj_eb_tmul, tensorProj_eb_tmul]; simp [wtA])

noncomputable def coevAC (u : Rˣ) : 𝟙_ (CartanCat R u) ⟶ (objA u ⊗ objA u) :=
  mkHomUnitTo u (objA u ⊗ objA u) coevAL (by
    change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj 0).hom) (coevAL (1 : R)) =
      coevAL (1 : R)
    rw [coevAL_apply, one_smul, LinearMap.map_add, LinearMap.map_add, LinearMap.map_add,
      tensorProj_eb_tmul, tensorProj_eb_tmul, tensorProj_eb_tmul, tensorProj_eb_tmul]
    simp [wtA])

/-! ### Linear-Level Verification of the 15 `FrobeniusHopfData` Axioms & Symmetric Trace -/

lemma snake_left_M2 :
    (TensorProduct.lid R (F4 R)).toLinearMap ∘ₗ (counitAL ∘ₗ mulAL).rTensor (F4 R) ∘ₗ
      (TensorProduct.assoc R (F4 R) (F4 R) (F4 R)).symm.toLinearMap ∘ₗ coevAL.lTensor (F4 R) ∘ₗ
      (TensorProduct.rid R (F4 R)).symm.toLinearMap = LinearMap.id := by
  apply LinearMap.ext; intro x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply,
    show ((TensorProduct.rid R (F4 R)).symm.toLinearMap x) = (TensorProduct.rid R (F4 R)).symm x from rfl,
    TensorProduct.rid_symm_apply, LinearMap.lTensor_tmul, coevAL_apply, one_smul,
    TensorProduct.tmul_add, TensorProduct.tmul_add, TensorProduct.tmul_add,
    LinearMap.map_add, LinearMap.map_add, LinearMap.map_add]
  simp only [LinearEquiv.coe_toLinearMap, TensorProduct.assoc_symm_tmul, LinearMap.map_add,
    LinearMap.rTensor_tmul, LinearMap.comp_apply, mulAL_tmul, counitAL_apply,
    TensorProduct.lid_tmul, LinearMap.id_apply]
  ext k; fin_cases k <;> simp [eb]

lemma snake_right_M2 :
    (TensorProduct.rid R (F4 R)).toLinearMap ∘ₗ (counitAL ∘ₗ mulAL).lTensor (F4 R) ∘ₗ
      (TensorProduct.assoc R (F4 R) (F4 R) (F4 R)).toLinearMap ∘ₗ coevAL.rTensor (F4 R) ∘ₗ
      (TensorProduct.lid R (F4 R)).symm.toLinearMap = LinearMap.id := by
  apply LinearMap.ext; intro x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply,
    show ((TensorProduct.lid R (F4 R)).symm.toLinearMap x) = (TensorProduct.lid R (F4 R)).symm x from rfl,
    TensorProduct.lid_symm_apply, LinearMap.rTensor_tmul, coevAL_apply, one_smul,
    TensorProduct.add_tmul, TensorProduct.add_tmul, TensorProduct.add_tmul,
    LinearMap.map_add, LinearMap.map_add, LinearMap.map_add]
  simp only [LinearEquiv.coe_toLinearMap, TensorProduct.assoc_tmul, LinearMap.map_add,
    LinearMap.lTensor_tmul, LinearMap.comp_apply, mulAL_tmul, counitAL_apply,
    TensorProduct.rid_tmul, LinearMap.id_apply]
  ext k; fin_cases k <;> simp [eb]

lemma frob_rel_M2 :
    comulAL ∘ₗ (mulAL : F4 R ⊗[R] F4 R →ₗ[R] F4 R) =
      mulAL.lTensor (F4 R) ∘ₗ (TensorProduct.assoc R (F4 R) (F4 R) (F4 R)).toLinearMap ∘ₗ
        comulAL.rTensor (F4 R) := by
  apply eq_of_eb_tmul; intro i j
  revert i j
  refine forall_fin4 ?_ ?_ ?_ ?_ <;> refine forall_fin4 ?_ ?_ ?_ ?_ <;>
    { simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.rTensor_tmul,
        comulAL_eb0, comulAL_eb1, comulAL_eb2, comulAL_eb3,
        TensorProduct.add_tmul, LinearMap.map_add]
      simp only [LinearEquiv.coe_toLinearMap, TensorProduct.assoc_tmul,
        LinearMap.lTensor_tmul]
      simp [eb, ← eb0_eq, ← eb1_eq, ← eb2_eq, ← eb3_eq, vec0_eq] }

lemma one_mul_M2 :
    (mulAL : F4 R ⊗[R] F4 R →ₗ[R] F4 R) ∘ₗ unitAL.rTensor (F4 R) =
      (TensorProduct.lid R (F4 R)).toLinearMap := by
  apply TensorProduct.ext'; intro r x; ext k
  fin_cases k <;> simp [eb, LinearMap.rTensor_tmul, add_tmul]

lemma mul_one_M2 :
    (mulAL : F4 R ⊗[R] F4 R →ₗ[R] F4 R) ∘ₗ unitAL.lTensor (F4 R) =
      (TensorProduct.rid R (F4 R)).toLinearMap := by
  apply TensorProduct.ext'; intro x r; ext k
  fin_cases k <;> simp [eb, LinearMap.lTensor_tmul, tmul_add, tmul_smul, mul_comm]

lemma mul_assoc_M2 :
    (mulAL : F4 R ⊗[R] F4 R →ₗ[R] F4 R) ∘ₗ mulAL.rTensor (F4 R) =
      mulAL ∘ₗ mulAL.lTensor (F4 R) ∘ₗ
        (TensorProduct.assoc R (F4 R) (F4 R) (F4 R)).toLinearMap := by
  apply TensorProduct.ext_threefold; intro x y z; ext k
  fin_cases k <;> simp <;> ring

lemma counit_comul_M2 :
    counitAL.rTensor (F4 R) ∘ₗ (comulAL : F4 R →ₗ[R] _) =
      (TensorProduct.lid R (F4 R)).symm.toLinearMap := by
  apply LinearMap.ext; intro x
  conv_rhs => rw [pi_eq_sum_eb x, Fin.sum_univ_four]
  simp [eb, LinearMap.rTensor_tmul, tmul_add, tmul_smul]

lemma comul_counit_M2 :
    counitAL.lTensor (F4 R) ∘ₗ (comulAL : F4 R →ₗ[R] _) =
      (TensorProduct.rid R (F4 R)).symm.toLinearMap := by
  apply LinearMap.ext; intro x
  conv_rhs => rw [pi_eq_sum_eb x, Fin.sum_univ_four]
  simp [eb, LinearMap.lTensor_tmul, add_tmul, smul_tmul']

lemma comul_assoc_M2 :
    comulAL.lTensor (F4 R) ∘ₗ (comulAL : F4 R →ₗ[R] _) =
      (TensorProduct.assoc R (F4 R) (F4 R) (F4 R)).toLinearMap ∘ₗ
        comulAL.rTensor (F4 R) ∘ₗ comulAL := by
  have hi : ∀ i : Fin 4,
      (comulAL.lTensor (F4 R) ∘ₗ comulAL) (eb i : F4 R) =
        ((TensorProduct.assoc R (F4 R) (F4 R) (F4 R)).toLinearMap ∘ₗ
          comulAL.rTensor (F4 R) ∘ₗ comulAL) (eb i) := by
    refine forall_fin4 ?_ ?_ ?_ ?_ <;>
      { simp only [LinearMap.coe_comp, Function.comp_apply,
          comulAL_eb0, comulAL_eb1, comulAL_eb2, comulAL_eb3,
          LinearMap.map_add, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul,
          TensorProduct.tmul_add, TensorProduct.add_tmul]
        simp only [LinearEquiv.coe_toLinearMap, TensorProduct.assoc_tmul]
        abel }
  apply LinearMap.ext; intro x
  rw [pi_eq_sum_eb x]
  simp only [map_sum, map_smul]
  apply Finset.sum_congr rfl; intro i _
  rw [hi i]

lemma anti_mul_M2 :
    antipodeAL ∘ₗ (mulAL : F4 R ⊗[R] F4 R →ₗ[R] F4 R) =
      mulAL ∘ₗ (TensorProduct.comm R (F4 R) (F4 R)).toLinearMap ∘ₗ
        TensorProduct.map antipodeAL antipodeAL := by
  apply TensorProduct.ext'; intro x y; ext k
  fin_cases k <;> simp <;> ring

lemma anti_comul_M2 :
    (comulAL : F4 R →ₗ[R] _) ∘ₗ antipodeAL =
      TensorProduct.map antipodeAL antipodeAL ∘ₗ
        (TensorProduct.comm R (F4 R) (F4 R)).toLinearMap ∘ₗ comulAL := by
  have hs0 : antipodeAL (eb 0 : F4 R) = eb 3 := by ext k; fin_cases k <;> simp [eb]
  have hs1 : antipodeAL (eb 1 : F4 R) = -eb 1 := by ext k; fin_cases k <;> simp [eb]
  have hs2 : antipodeAL (eb 2 : F4 R) = -eb 2 := by ext k; fin_cases k <;> simp [eb]
  have hs3 : antipodeAL (eb 3 : F4 R) = eb 0 := by ext k; fin_cases k <;> simp [eb]
  have hi : ∀ i : Fin 4,
      (comulAL ∘ₗ antipodeAL) (eb i : F4 R) =
        (TensorProduct.map antipodeAL antipodeAL ∘ₗ
          (TensorProduct.comm R (F4 R) (F4 R)).toLinearMap ∘ₗ comulAL) (eb i) := by
    refine forall_fin4 ?_ ?_ ?_ ?_
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, hs0, comulAL_eb3,
        comulAL_eb0, LinearMap.map_add, LinearMap.map_add, LinearEquiv.coe_toLinearMap,
        comm_tmul, comm_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul,
        hs0, hs1, hs2, neg_tmul, tmul_neg]
      abel
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, hs1, map_neg,
        comulAL_eb1, LinearMap.map_add, LinearMap.map_add, LinearEquiv.coe_toLinearMap,
        comm_tmul, comm_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul,
        hs0, hs1, hs3, neg_tmul, tmul_neg]
      abel
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, hs2, map_neg,
        comulAL_eb2, LinearMap.map_add, LinearMap.map_add, LinearEquiv.coe_toLinearMap,
        comm_tmul, comm_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul,
        hs0, hs2, hs3, neg_tmul, tmul_neg]
      abel
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, hs3, comulAL_eb0,
        comulAL_eb3, LinearMap.map_add, LinearMap.map_add, LinearEquiv.coe_toLinearMap,
        comm_tmul, comm_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul,
        hs1, hs2, hs3, neg_tmul, tmul_neg]
      abel
  apply LinearMap.ext; intro x
  rw [pi_eq_sum_eb x]
  simp only [map_sum, map_smul]
  apply Finset.sum_congr rfl; intro i _
  rw [hi i]

lemma anti_unit_M2 : antipodeAL ∘ₗ (unitAL : R →ₗ[R] F4 R) = unitAL := by
  apply LinearMap.ext; intro r; ext k; fin_cases k <;> simp [eb]

lemma anti_counit_M2 : counitAL ∘ₗ (antipodeAL : F4 R →ₗ[R] F4 R) = counitAL := by
  apply LinearMap.ext; intro x; simp [add_comm]

lemma anti_involutive_M2 : (antipodeAL : F4 R →ₗ[R] F4 R) ∘ₗ antipodeAL = LinearMap.id := by
  apply LinearMap.ext; intro x; ext k; fin_cases k <;> simp

lemma counit_mul_tmul (x y : F4 R) :
    counitAL (mulAL (x ⊗ₜ[R] y)) = (x 0 * y 0 + x 1 * y 2) + (x 2 * y 1 + x 3 * y 3) := rfl

lemma trace_sym_M2 (φ : F4 R →ₗ[R] F4 R) :
    counitAL ∘ₗ mulAL ∘ₗ φ.rTensor (F4 R) ∘ₗ coevAL =
      counitAL ∘ₗ mulAL ∘ₗ φ.lTensor (F4 R) ∘ₗ coevAL := by
  have he (i j : Fin 4) : (eb i : F4 R) j = if i = j then 1 else 0 := by
    by_cases h : i = j
    · subst h; simp [eb]
    · simp [eb, h, Ne.symm h]
  apply LinearMap.ext_ring
  simp only [LinearMap.coe_comp, Function.comp_apply, coevAL_apply, one_smul, map_add,
    LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, counit_mul_tmul,
    he, Fin.isValue, Fin.reduceEq, ↓reduceIte]
  ring

/-- All 15 `FrobeniusHopfData` axioms assembled on `objA u` in `CartanCat R u`. -/
noncomputable def frobHopfM2 (u : Rˣ) : QOU.FrobeniusHopfData (CartanCat R u) where
  obj := objA u
  mul := mulAC u
  unit := unitAC u
  comul := comulAC u
  counit := counitAC u
  antipode := antipodeAC u
  frobeniusForm := counitAC u
  coevaluation := coevAC u
  pairing_snake_left := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.whiskerLeft_hom, CartanCat.whiskerRight_hom,
      CartanCat.associator_inv_hom, CartanCat.leftUnitor_hom_hom, CartanCat.rightUnitor_inv_hom,
      CartanCat.id_hom, mulAC, counitAC, coevAC, mkHomTensorTo, mkHomBasisTo, mkHomUnitTo,
      assoc_inv_eq, leftUnitor_hom_eq, rightUnitor_inv_eq, FreeFin.id_eq, fh_comp, fh_whiskerLeft,
      fh_whiskerRight]
    exact fh_inj snake_left_M2
  pairing_snake_right := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.whiskerLeft_hom, CartanCat.whiskerRight_hom,
      CartanCat.associator_hom_hom, CartanCat.leftUnitor_inv_hom, CartanCat.rightUnitor_hom_hom,
      CartanCat.id_hom, mulAC, counitAC, coevAC, mkHomTensorTo, mkHomBasisTo, mkHomUnitTo,
      assoc_hom_eq, leftUnitor_inv_eq, rightUnitor_hom_eq, FreeFin.id_eq, fh_comp, fh_whiskerLeft,
      fh_whiskerRight]
    exact fh_inj snake_right_M2
  frobenius_relation := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.whiskerLeft_hom, CartanCat.whiskerRight_hom,
      CartanCat.associator_hom_hom, mulAC, comulAC, mkHomTensorTo, mkHomBasisTo,
      assoc_hom_eq, fh_comp, fh_whiskerLeft, fh_whiskerRight]
    exact fh_inj frob_rel_M2
  one_mul := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.whiskerRight_hom, CartanCat.leftUnitor_hom_hom,
      mulAC, unitAC, mkHomTensorTo, mkHomUnitTo, leftUnitor_hom_eq, fh_comp, fh_whiskerRight]
    exact fh_inj one_mul_M2
  mul_one := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.whiskerLeft_hom, CartanCat.rightUnitor_hom_hom,
      mulAC, unitAC, mkHomTensorTo, mkHomUnitTo, rightUnitor_hom_eq, fh_comp, fh_whiskerLeft]
    exact fh_inj mul_one_M2
  mul_assoc := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.whiskerLeft_hom, CartanCat.whiskerRight_hom,
      CartanCat.associator_hom_hom, mulAC, mkHomTensorTo, assoc_hom_eq, fh_comp,
      fh_whiskerLeft, fh_whiskerRight]
    exact fh_inj mul_assoc_M2
  counit_comul := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.whiskerRight_hom, CartanCat.leftUnitor_inv_hom,
      comulAC, counitAC, mkHomBasisTo, leftUnitor_inv_eq, fh_comp, fh_whiskerRight]
    exact fh_inj counit_comul_M2
  comul_counit := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.whiskerLeft_hom, CartanCat.rightUnitor_inv_hom,
      comulAC, counitAC, mkHomBasisTo, rightUnitor_inv_eq, fh_comp, fh_whiskerLeft]
    exact fh_inj comul_counit_M2
  comul_assoc := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.whiskerLeft_hom, CartanCat.whiskerRight_hom,
      CartanCat.associator_hom_hom, comulAC, mkHomBasisTo, assoc_hom_eq, fh_comp,
      fh_whiskerLeft, fh_whiskerRight]
    exact fh_inj comul_assoc_M2
  antipode_anti_mul := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.tensorHom_hom, CartanCat.braiding_hom_hom,
      braidRaw_objA_eq_comm, mulAC, antipodeAC, mkHomTensorTo, mkHomBasisTo,
      fh_comp, fh_tensorHom]
    exact fh_inj anti_mul_M2
  antipode_anti_comul := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, CartanCat.tensorHom_hom, CartanCat.braiding_hom_hom,
      braidRaw_objA_eq_comm, comulAC, antipodeAC, mkHomBasisTo, fh_comp, fh_tensorHom]
    exact fh_inj anti_comul_M2
  antipode_unit := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, unitAC, antipodeAC, mkHomUnitTo, mkHomBasisTo, fh_comp]
    exact fh_inj anti_unit_M2
  antipode_counit := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, counitAC, antipodeAC, mkHomBasisTo, fh_comp]
    exact fh_inj anti_counit_M2
  antipode_frobeniusForm := by
    apply CartanCat.Hom.ext
    simp only [CartanCat.comp_hom, counitAC, antipodeAC, mkHomBasisTo, fh_comp]
    exact fh_inj anti_counit_M2

/-- `S ∘ S = 𝟙` holds on this model: a theorem about it, no longer an aether axiom
    (axiom 5 of `def:frobenius-hopf-aether` dropped, owner 2026-12-05). -/
theorem frobHopfM2_antipode_involutive (u : Rˣ) :
    (frobHopfM2 (R := R) u).antipode ≫ (frobHopfM2 (R := R) u).antipode = 𝟙 (frobHopfM2 (R := R) u).obj := by
  apply CartanCat.Hom.ext
  simp only [CartanCat.comp_hom, CartanCat.id_hom, antipodeAC, mkHomBasisTo, FreeFin.id_eq,
    fh_comp]
  exact fh_inj anti_involutive_M2

lemma frobenius_symmetric_M2 (u : Rˣ) (f : objA (R := R) u ⟶ objA u) :
    (frobHopfM2 u).leftTrace f = (frobHopfM2 u).rightTrace f := by
  apply CartanCat.Hom.ext
  simp only [QOU.FrobeniusHopfData.leftTrace, QOU.FrobeniusHopfData.rightTrace,
    QOU.FrobeniusHopfData.ev, frobHopfM2, CartanCat.comp_hom, CartanCat.whiskerLeft_hom,
    CartanCat.whiskerRight_hom, coevAC, mulAC, counitAC, mkHomUnitTo, mkHomTensorTo, mkHomBasisTo]
  rw [fh_hom f.hom]
  simp only [fh_comp, fh_whiskerLeft, fh_whiskerRight]
  exact fh_inj (trace_sym_M2 f.hom.hom.hom)

/-! ### Universal First-Order Differential Calculus `Ω¹(A) = ker μ` (Rank 12) -/

/-- The 4 section basis indices `{(0,0), (0,1), (2,0), (2,1)}` corresponding to `E_{i0} ⊗ E_{0l}`. -/
def secSet : Finset (Fin 4 × Fin 4) := {(0, 0), (0, 1), (2, 0), (2, 1)}

/-- The 12-element basis index type of `Ω¹(A) = ker(μ : M₂(R) ⊗ M₂(R) → M₂(R))`. -/
abbrev KerIdx : Type := { pq : Fin 4 × Fin 4 // pq ∉ secSet }

/-- Weight map on `KerIdx`. -/
def wtKer (pq : KerIdx) : Wt := wtA pq.1.1 + wtA pq.1.2

/-- Universal 1-form object `Ω¹(A)` in `CartanCat R u`. -/
abbrev omega1Obj (u : Rˣ) : CartanCat R u := mkBasisObj (R := R) u wtKer

/-- Weight-homogeneous section `secL(E_{il}) = E_{i0} ⊗ E_{0l}` of `mulAL`. -/
noncomputable def secAL : F4 R →ₗ[R] F4 R ⊗[R] F4 R where
  toFun x :=
    x 0 • (eb 0 ⊗ₜ[R] eb 0) +
    x 1 • (eb 0 ⊗ₜ[R] eb 1) +
    x 2 • (eb 2 ⊗ₜ[R] eb 0) +
    x 3 • (eb 2 ⊗ₜ[R] eb 1)
  map_add' x y := by simp only [Pi.add_apply, add_smul]; abel
  map_smul' r x := by simp only [Pi.smul_apply, smul_eq_mul, mul_smul, RingHom.id_apply, smul_add]

@[simp] lemma secAL_apply (x : F4 R) :
    secAL x =
      x 0 • (eb 0 ⊗ₜ[R] eb 0) +
      x 1 • (eb 0 ⊗ₜ[R] eb 1) +
      x 2 • (eb 2 ⊗ₜ[R] eb 0) +
      x 3 • (eb 2 ⊗ₜ[R] eb 1) := rfl

lemma secAL_eb0 : secAL (eb 0 : F4 R) = eb 0 ⊗ₜ[R] eb 0 := by simp [secAL_apply, eb]
lemma secAL_eb1 : secAL (eb 1 : F4 R) = eb 0 ⊗ₜ[R] eb 1 := by simp [secAL_apply, eb]
lemma secAL_eb2 : secAL (eb 2 : F4 R) = eb 2 ⊗ₜ[R] eb 0 := by simp [secAL_apply, eb]
lemma secAL_eb3 : secAL (eb 3 : F4 R) = eb 2 ⊗ₜ[R] eb 1 := by simp [secAL_apply, eb]

noncomputable def secAC (u : Rˣ) : objA (R := R) u ⟶ (objA u ⊗ objA u) :=
  mkHomBasisTo u wtA (objA u ⊗ objA u) secAL (by
    refine forall_fin4 ?_ ?_ ?_ ?_
    · change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtA 0)).hom)
        (secAL (eb 0 : F4 R)) = secAL (eb 0 : F4 R)
      rw [secAL_eb0, tensorProj_eb_tmul]; simp [wtA]
    · change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtA 1)).hom)
        (secAL (eb 1 : F4 R)) = secAL (eb 1 : F4 R)
      rw [secAL_eb1, tensorProj_eb_tmul]; simp [wtA]
    · change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtA 2)).hom)
        (secAL (eb 2 : F4 R)) = secAL (eb 2 : F4 R)
      rw [secAL_eb2, tensorProj_eb_tmul]; simp [wtA]
    · change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtA 3)).hom)
        (secAL (eb 3 : F4 R)) = secAL (eb 3 : F4 R)
      rw [secAL_eb3, tensorProj_eb_tmul]; simp [wtA])

lemma mulAL_comp_secAL : (mulAL : F4 R ⊗[R] F4 R →ₗ[R] F4 R) ∘ₗ secAL = LinearMap.id := by
  apply LinearMap.ext; intro x; ext k
  fin_cases k <;> simp [eb]

/-- Inclusion `incKL : Ω¹(A) → A ⊗ A` sending `pq ↦ e_p ⊗ e_q - secAL(mulAL(e_p ⊗ e_q))`. -/
noncomputable def incKL : (KerIdx → R) →ₗ[R] F4 R ⊗[R] F4 R where
  toFun f :=
    ∑ pq : KerIdx,
      f pq • (eb pq.1.1 ⊗ₜ[R] eb pq.1.2 - secAL (mulAL (eb pq.1.1 ⊗ₜ[R] eb pq.1.2)))
  map_add' x y := by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' r x := by simp only [Pi.smul_apply, smul_eq_mul, mul_smul, RingHom.id_apply, Finset.smul_sum]

/-- Retraction `offKL : A ⊗ A → Ω¹(A)` reading off coordinates outside `secSet`. -/
noncomputable def offKL : F4 R ⊗[R] F4 R →ₗ[R] (KerIdx → R) :=
  TensorProduct.lift
    { toFun := fun x =>
        { toFun := fun y pq => x pq.1.1 * y pq.1.2
          map_add' := fun y y' => by ext pq; simp [mul_add]
          map_smul' := fun r y => by ext pq; simp; ring }
      map_add' := fun x x' => by ext y pq; simp [add_mul]
      map_smul' := fun r x => by ext y pq; simp; ring }

@[simp] lemma offKL_tmul (x y : F4 R) (pq : KerIdx) :
    offKL (x ⊗ₜ[R] y) pq = x pq.1.1 * y pq.1.2 := rfl

lemma offKL_comp_secAL : (offKL : F4 R ⊗[R] F4 R →ₗ[R] _) ∘ₗ secAL = 0 := by
  apply LinearMap.ext; intro x; ext pq
  rcases pq with ⟨⟨i, j⟩, hnot⟩
  simp only [LinearMap.coe_comp, Function.comp_apply, secAL_apply, map_add, map_smul,
    Pi.add_apply, Pi.smul_apply, offKL_tmul, LinearMap.zero_apply, Pi.zero_apply, smul_eq_mul]
  have h00 : ¬ (i = 0 ∧ j = 0) := fun ⟨h1, h2⟩ => hnot (by subst h1 h2; decide)
  have h01 : ¬ (i = 0 ∧ j = 1) := fun ⟨h1, h2⟩ => hnot (by subst h1 h2; decide)
  have h20 : ¬ (i = 2 ∧ j = 0) := fun ⟨h1, h2⟩ => hnot (by subst h1 h2; decide)
  have h21 : ¬ (i = 2 ∧ j = 1) := fun ⟨h1, h2⟩ => hnot (by subst h1 h2; decide)
  have z00 : (eb 0 : F4 R) i * (eb 0 : F4 R) j = 0 := by
    by_cases hi : i = 0
    · have hj : j ≠ 0 := fun hj => h00 ⟨hi, hj⟩
      simp [eb, hj]
    · simp [eb, hi]
  have z01 : (eb 0 : F4 R) i * (eb 1 : F4 R) j = 0 := by
    by_cases hi : i = 0
    · have hj : j ≠ 1 := fun hj => h01 ⟨hi, hj⟩
      simp [eb, hj]
    · simp [eb, hi]
  have z20 : (eb 2 : F4 R) i * (eb 0 : F4 R) j = 0 := by
    by_cases hi : i = 2
    · have hj : j ≠ 0 := fun hj => h20 ⟨hi, hj⟩
      simp [eb, hj]
    · simp [eb, hi]
  have z21 : (eb 2 : F4 R) i * (eb 1 : F4 R) j = 0 := by
    by_cases hi : i = 2
    · have hj : j ≠ 1 := fun hj => h21 ⟨hi, hj⟩
      simp [eb, hj]
    · simp [eb, hi]
  rw [z00, z01, z20, z21]
  ring

lemma incKL_eb (pq : KerIdx) :
    incKL (eb pq : KerIdx → R) =
      eb pq.1.1 ⊗ₜ[R] eb pq.1.2 - secAL (mulAL (eb pq.1.1 ⊗ₜ[R] eb pq.1.2)) := by
  unfold incKL
  simp only [LinearMap.coe_mk, AddHom.coe_mk]
  rw [Finset.sum_eq_single pq
    (fun q _ hne => by simp [eb, Pi.single_eq_of_ne hne])
    (fun hnot => absurd (Finset.mem_univ pq) hnot)]
  simp [eb]

lemma mulAL_comp_incKL : (mulAL : F4 R ⊗[R] F4 R →ₗ[R] F4 R) ∘ₗ incKL = 0 := by
  apply LinearMap.ext; intro f
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.zero_apply]
  rw [pi_eq_sum_eb f]
  simp only [map_sum, map_smul]
  apply Finset.sum_eq_zero; intro pq _
  rw [incKL_eb, map_sub]
  have hid := congrArg (fun L => L (mulAL (eb pq.1.1 ⊗ₜ[R] eb pq.1.2))) mulAL_comp_secAL
  change mulAL (secAL (mulAL (eb pq.1.1 ⊗ₜ[R] eb pq.1.2))) = mulAL (eb pq.1.1 ⊗ₜ[R] eb pq.1.2) at hid
  rw [hid, sub_self, smul_zero]

lemma offKL_eb_tmul (i j : Fin 4) :
    offKL ((eb i : F4 R) ⊗ₜ[R] eb j) =
      if h : (i, j) ∈ secSet then 0 else eb ⟨(i, j), h⟩ := by
  ext ⟨⟨a, b⟩, hab⟩
  split_ifs with h
  · have hne : (a, b) ≠ (i, j) := fun heq => hab (heq ▸ h)
    by_cases ha : a = i
    · have hb : b ≠ j := fun hb => hne (Prod.ext ha hb)
      simp [eb, hb]
    · simp [eb, ha]
  · by_cases ha : a = i
    · subst ha
      by_cases hb : b = j
      · subst hb
        simp [eb]
      · simp [eb, hb]
    · simp [eb, ha]

lemma offKL_comp_incKL : offKL ∘ₗ (incKL : (KerIdx → R) →ₗ[R] _) = LinearMap.id := by
  apply LinearMap.ext; intro f
  rw [pi_eq_sum_eb f]
  simp only [LinearMap.coe_comp, Function.comp_apply, map_sum, map_smul, LinearMap.id_apply]
  apply Finset.sum_congr rfl; intro pq _
  congr 1
  rw [incKL_eb, map_sub]
  have hz := congrArg (fun L => L (mulAL (eb pq.1.1 ⊗ₜ[R] eb pq.1.2))) offKL_comp_secAL
  change offKL (secAL (mulAL (eb pq.1.1 ⊗ₜ[R] eb pq.1.2))) = 0 at hz
  rw [hz, sub_zero, offKL_eb_tmul, dif_neg pq.2]

set_option maxHeartbeats 800000 in
-- The 16-case `forall_fin4` split of the 4x4 basis needs more than the default
-- 200000 heartbeats; it times out deterministically at the default.
lemma split_M2 :
    (incKL : (KerIdx → R) →ₗ[R] _) ∘ₗ offKL + secAL ∘ₗ mulAL = LinearMap.id := by
  apply eq_of_eb_tmul; intro i j
  revert i j
  refine forall_fin4 ?_ ?_ ?_ ?_ <;> refine forall_fin4 ?_ ?_ ?_ ?_ <;>
    { simp only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply, LinearMap.id_apply]
      rw [offKL_eb_tmul]
      split_ifs with h
      · rw [map_zero, zero_add]
        first | (exfalso; revert h; decide) | simp [secAL_apply, mulAL_tmul, eb]
      · rw [incKL_eb, sub_add_cancel] }

noncomputable def incKC (u : Rˣ) : omega1Obj (R := R) u ⟶ (objA u ⊗ objA u) :=
  mkHomBasisTo u wtKer (objA u ⊗ objA u) incKL (by
    intro pq
    change (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtKer pq)).hom)
      (incKL (eb pq : KerIdx → R)) = incKL (eb pq : KerIdx → R)
    rw [incKL_eb, LinearMap.map_sub]
    have h1 : (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtKer pq)).hom)
        (eb pq.1.1 ⊗ₜ[R] eb pq.1.2) = eb pq.1.1 ⊗ₜ[R] eb pq.1.2 := by
      rw [tensorProj_eb_tmul]; simp [wtKer]
    have h2 : (((mkBasisObj (R := R) u wtA ⊗ mkBasisObj u wtA).wtProj (wtKer pq)).hom)
        (secAL (mulAL (eb pq.1.1 ⊗ₜ[R] eb pq.1.2))) =
        secAL (mulAL (eb pq.1.1 ⊗ₜ[R] eb pq.1.2)) := by
      have hcomm := ((mulAC (R := R) u) ≫ (secAC u)).comm (wtKer pq)
      have happ := congrArg (fun φ => φ.hom (eb pq.1.1 ⊗ₜ[R] eb pq.1.2)) hcomm
      dsimp [mulAC, secAC, mkHomTensorTo, mkHomBasisTo, fh] at happ
      rw [h1] at happ
      exact happ.symm
    rw [h1, h2])

noncomputable def offKC (u : Rˣ) : (objA (R := R) u ⊗ objA u) ⟶ omega1Obj u :=
  mkHomTensorTo u wtA wtA (omega1Obj u) offKL (by
    intro i j
    rw [offKL_eb_tmul]
    split_ifs with h
    · simp
    · change basisProjL wtKer (wtA i + wtA j) (eb ⟨(i, j), h⟩) = eb ⟨(i, j), h⟩
      rw [basisProjL_eb, show wtKer ⟨(i, j), h⟩ = wtA i + wtA j from rfl, if_pos rfl])

lemma incKC_mulAC (u : Rˣ) : incKC (R := R) u ≫ mulAC u = 0 := by
  apply CartanCat.Hom.ext
  simp only [CartanCat.comp_hom, CartanCat.zero_hom, incKC, mulAC, mkHomBasisTo, mkHomTensorTo,
    fh_comp, fh_zero]
  exact fh_inj mulAL_comp_incKL

lemma incKC_offKC (u : Rˣ) : incKC (R := R) u ≫ offKC u = 𝟙 _ := by
  apply CartanCat.Hom.ext
  simp only [CartanCat.comp_hom, CartanCat.id_hom, incKC, offKC, mkHomBasisTo, mkHomTensorTo,
    fh_comp, FreeFin.id_eq]
  exact fh_inj offKL_comp_incKL

lemma split_cat_M2 (u : Rˣ) :
    offKC (R := R) u ≫ incKC u + mulAC u ≫ secAC u = 𝟙 (objA u ⊗ objA u) := by
  apply CartanCat.Hom.ext
  simp only [CartanCat.add_hom, CartanCat.comp_hom, CartanCat.id_hom, offKC, incKC, mulAC, secAC,
    mkHomTensorTo, mkHomBasisTo, fh_comp, fh_add, FreeFin.id_eq]
  exact fh_inj split_M2

noncomputable def kernelForkM2 (u : Rˣ) : Limits.KernelFork (frobHopfM2 (R := R) u).mul :=
  Limits.KernelFork.ofι (incKC u) (incKC_mulAC u)

noncomputable def kernelForkM2_isLimit (u : Rˣ) : Limits.IsLimit (kernelForkM2 (R := R) u) :=
  Limits.KernelFork.IsLimit.ofι _ (incKC_mulAC u)
    (fun g _ => g ≫ offKC u)
    (fun {W} g hg => by
      have hid : g = g ≫ (offKC u ≫ incKC u + mulAC u ≫ secAC u) := by
        rw [split_cat_M2, Category.comp_id]
      conv_rhs => rw [hid]
      rw [Preadditive.comp_add, ← Category.assoc g (mulAC u), hg, Limits.zero_comp,
        add_zero, Category.assoc])
    (fun {W} g _ m hm => by
      show m = g ≫ offKC u
      rw [← hm, Category.assoc, incKC_offKC, Category.comp_id])

/-! ### Reduced Root-Space Adjoint `Ad(A) = R E_{01} ⊕ R E_{10}` & Observability -/

/-- Root-space weights `[(2, 2), (-2, -2)]` of `Ad(A)`. -/
def wtAd : Fin 2 → Wt := ![((2, 2), (0, 0)), ((-2, -2), (0, 0))]

/-- Reduced adjoint object `Ad(A)` in `CartanCat R u`. -/
abbrev adObj (u : Rˣ) : CartanCat R u := mkBasisObj (R := R) u wtAd

/-- Root-space inclusion `(x, y) ↦ [[0, x], [y, 0]]` into `M₂(R)`. -/
def adInclL : (Fin 2 → R) →ₗ[R] F4 R where
  toFun x := ![0, x 0, x 1, 0]
  map_add' x y := by ext k; fin_cases k <;> simp
  map_smul' r x := by ext k; fin_cases k <;> simp

@[simp] lemma adInclL_apply (x : Fin 2 → R) : adInclL x = ![0, x 0, x 1, 0] := rfl

def adInclC (u : Rˣ) : adObj (R := R) u ⟶ objA u :=
  mkHomBasisTo u wtAd (objA u) adInclL (by
    intro i; ext k
    fin_cases i <;> fin_cases k <;> simp [wtAd, wtA, eb])

lemma adInclL_injective : Function.Injective (adInclL (R := R)) := by
  intro x y h
  ext i
  fin_cases i
  · exact congrFun h 1
  · exact congrFun h 2

lemma adInclC_mono (u : Rˣ) : Mono (adInclC (R := R) u) where
  right_cancellation {Z} g h hgh := by
    apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply LinearMap.ext; intro z
    exact adInclL_injective (congrArg (fun φ : Z ⟶ objA u => φ.hom.hom z) hgh)

lemma adInclC_augmented (u : Rˣ) : adInclC (R := R) u ≫ (frobHopfM2 u).counit = 0 := by
  apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
  apply LinearMap.ext; intro (x : Fin 2 → R)
  change counitAL (adInclL x) = (0 : R)
  simp [counitAL_apply, adInclL_apply]

lemma adInclC_ne_zero [Nontrivial R] (u : Rˣ) : adInclC (R := R) u ≠ 0 := by
  intro h
  have h1 := congrArg (fun f : adObj (R := R) u ⟶ objA u => (f.hom.hom (eb 0) : F4 R) 1) h
  simp [adInclC, mkHomBasisTo, fh, eb] at h1
  exact one_ne_zero h1

lemma unit_to_adObj_subsingleton (u : Rˣ) :
    Subsingleton (𝟙_ (CartanCat R u) ⟶ adObj u) := by
  constructor
  intro f g
  have hzero : ∀ φ : 𝟙_ (CartanCat R u) ⟶ adObj u, φ = 0 := by
    intro φ
    apply CartanCat.Hom.ext
    have hc := φ.comm 0
    have h0_unit : (𝟙_ (CartanCat R u)).wtProj 0 = 𝟙 _ := by simp
    have h0_ad : (adObj (R := R) u).wtProj 0 = 0 := by
      apply (adObj (R := R) u).wtProj_outside 0
      change (0 : Wt) ∉ Finset.univ.image wtAd
      decide
    rw [h0_unit, h0_ad, Category.id_comp, Limits.comp_zero] at hc
    simpa using hc
  rw [hzero f, hzero g]

/-! ### Spin-`1/2` Fundamental Doublet `Vf = R_{(1,0)} ⊕ R_{(-1,0)}` & `q`-Volume Constraint -/

/-- Spin-`1/2` Cartan weights `[(1, 0), (-1, 0)]`. -/
def wtV : Fin 2 → Wt := ![((1, 0), (0, 0)), ((-1, 0), (0, 0))]

/-- Fundamental rank-2 object `Vf` in `CartanCat R u`. -/
abbrev objVf (u : Rˣ) : CartanCat R u := mkBasisObj (R := R) u wtV

/-- Antisymmetric `q`-volume functional `detVL(x ⊗ y) = x₀ y₁ - x₁ y₀`. -/
noncomputable def detVL : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] R :=
  TensorProduct.lift
    { toFun := fun x =>
        { toFun := fun y => x 0 * y 1 - x 1 * y 0
          map_add' := fun y y' => by simp; ring
          map_smul' := fun r y => by simp; ring }
      map_add' := fun x x' => by ext y; simp; ring
      map_smul' := fun r x => by ext y; simp; ring }

@[simp] lemma detVL_tmul (x y : Fin 2 → R) : detVL (x ⊗ₜ[R] y) = x 0 * y 1 - x 1 * y 0 := rfl

lemma detVL_surjective : Function.Surjective (detVL (R := R)) := by
  intro r
  refine ⟨(r • eb 0) ⊗ₜ[R] eb 1, ?_⟩
  simp [eb]

noncomputable def detVC (u : Rˣ) : (objVf (R := R) u ⊗ objVf u) ⟶ 𝟙_ (CartanCat R u) :=
  mkHomTensorTo u wtV wtV (𝟙_ (CartanCat R u)) detVL (by
    refine forall_fin2 ?_ ?_ <;> refine forall_fin2 ?_ ?_
    · change (((𝟙_ (CartanCat R u)).wtProj (wtV 0 + wtV 0)).hom)
        (detVL (R := R) (eb 0 ⊗ₜ[R] eb 0)) =
        detVL (R := R) (eb 0 ⊗ₜ[R] eb 0)
      simp [wtV, detVL_tmul, eb]
    · simp [wtV]
    · simp [wtV]
    · change (((𝟙_ (CartanCat R u)).wtProj (wtV 1 + wtV 1)).hom)
        (detVL (R := R) (eb 1 ⊗ₜ[R] eb 1)) =
        detVL (R := R) (eb 1 ⊗ₜ[R] eb 1)
      simp [wtV, detVL_tmul, eb])

lemma detVC_epi (u : Rˣ) : Epi (detVC (R := R) u) where
  left_cancellation {Z} g h hgh := by
    apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply LinearMap.ext; intro r
    obtain ⟨t, rfl⟩ := detVL_surjective (R := R) r
    exact congrArg (fun φ : (objVf u ⊗ objVf u) ⟶ Z => φ.hom.hom t) hgh

/-- **`q`-Faithful Balancing Twist on `Vf`:** `θ_{Vf} = q • 𝟙_{Vf}` (`quadForm (±1, 0) = 1`). -/
lemma twist_objVf (u : Rˣ) :
    MathlibExt.BalancedCategory.twist (objVf (R := R) u) =
      (u : R) • 𝟙 (objVf u) := by
  have hi : ∀ i : Fin 2,
      (MathlibExt.BalancedCategory.twist (mkBasisObj (R := R) u wtV)).hom.hom (eb i) =
        (u : R) • eb i := by
    refine forall_fin2 ?_ ?_
    · rw [twist_eb]
      have hq0 : quadForm (wtV 0) = 1 := rfl
      rw [hq0, zpow_one]
    · rw [twist_eb]
      have hq1 : quadForm (wtV 1) = 1 := rfl
      rw [hq1, zpow_one]
  apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
  apply LinearMap.ext; intro x
  rw [pi_eq_sum_eb x]
  simp only [map_sum, map_smul, CartanCat.smul_hom, CartanCat.id_hom, ff_hom_smul,
    ff_hom_id, LinearMap.smul_apply, LinearMap.id_apply]
  apply Finset.sum_congr rfl; intro i _
  congr 1
  exact hi i

/-- **`q`-Faithful Antisymmetric Volume Law:** `(β_ Vf Vf).hom ≫ detVC = (-u⁻¹) • detVC`. -/
lemma detVC_antisym (u : Rˣ) :
    (β_ (objVf (R := R) u) (objVf u)).hom ≫ detVC u = (-(↑u⁻¹ : R)) • detVC u := by
  apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
  apply eq_of_eb_tmul; intro i j
  simp only [CartanCat.comp_hom, CartanCat.braiding_hom_hom, CartanCat.smul_hom,
    ff_hom_comp, ff_hom_smul, LinearMap.comp_apply, LinearMap.smul_apply]
  change detVL ((braidRaw u (mkBasisObj u wtV) (mkBasisObj u wtV)).hom (eb i ⊗ₜ eb j)) =
    (-(↑u⁻¹ : R)) * detVL (eb i ⊗ₜ eb j)
  rw [braidRaw_eb_tmul, map_smul]
  revert i j
  refine forall_fin2 ?_ ?_ <;> refine forall_fin2 ?_ ?_ <;>
    simp [wtV, lorentzForm, eb]

/-! ### The coform and the vacuum algebra (condition 3(b)) -/

/-- The coform `η = e₁ ⊗ e₀ − e₀ ⊗ e₁ : R → V ⊗ V`, adjoint to `detVL`. -/
noncomputable def coformVL : R →ₗ[R] (Fin 2 → R) ⊗[R] (Fin 2 → R) :=
  LinearMap.toSpanSingleton R _ (eb 1 ⊗ₜ[R] eb 0 - eb 0 ⊗ₜ[R] eb 1)

@[simp] lemma coformVL_apply (r : R) :
    coformVL r = r • ((eb 1 : Fin 2 → R) ⊗ₜ[R] eb 0 - eb 0 ⊗ₜ[R] eb 1) := rfl

set_option synthInstance.maxHeartbeats 200000 in
lemma coform_snake_left_V :
    (TensorProduct.rid R (Fin 2 → R)).toLinearMap ∘ₗ (detVL (R := R)).lTensor (Fin 2 → R) ∘ₗ
      (TensorProduct.assoc R (Fin 2 → R) (Fin 2 → R) (Fin 2 → R)).toLinearMap ∘ₗ
      coformVL.rTensor (Fin 2 → R) ∘ₗ
      (TensorProduct.lid R (Fin 2 → R)).symm.toLinearMap = LinearMap.id := by
  apply LinearMap.ext; intro x
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe,
    TensorProduct.lid_symm_apply, LinearMap.rTensor_tmul, coformVL_apply, TensorProduct.smul_tmul',
    TensorProduct.sub_tmul, map_sub, map_smul, TensorProduct.assoc_tmul, LinearMap.lTensor_tmul,
    TensorProduct.rid_tmul, detVL_tmul, LinearMap.id_apply, one_smul]
  ext i; fin_cases i <;> simp [eb]

set_option synthInstance.maxHeartbeats 200000 in
lemma coform_snake_right_V :
    (TensorProduct.lid R (Fin 2 → R)).toLinearMap ∘ₗ (detVL (R := R)).rTensor (Fin 2 → R) ∘ₗ
      (TensorProduct.assoc R (Fin 2 → R) (Fin 2 → R) (Fin 2 → R)).symm.toLinearMap ∘ₗ
      coformVL.lTensor (Fin 2 → R) ∘ₗ
      (TensorProduct.rid R (Fin 2 → R)).symm.toLinearMap = LinearMap.id := by
  apply LinearMap.ext; intro x
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe,
    TensorProduct.rid_symm_apply, LinearMap.lTensor_tmul, coformVL_apply, TensorProduct.tmul_smul,
    TensorProduct.tmul_sub, map_sub, map_smul, TensorProduct.assoc_symm_tmul,
    LinearMap.rTensor_tmul, TensorProduct.lid_tmul, detVL_tmul, LinearMap.id_apply, one_smul]
  ext i; fin_cases i <;> simp [eb]

/-- The coform as a morphism `𝟙 ⟶ V ⊗ V`; it has weight `(−1,0) + (1,0) = 0`. -/
noncomputable def coformVC (u : Rˣ) : 𝟙_ (CartanCat R u) ⟶ (objVf u ⊗ objVf u) :=
  mkHomUnitTo u (objVf u ⊗ objVf u) coformVL (by
    change (((mkBasisObj (R := R) u wtV ⊗ mkBasisObj u wtV).wtProj 0).hom) (coformVL (1 : R)) =
      coformVL (1 : R)
    rw [coformVL_apply, one_smul, LinearMap.map_sub, tensorProj_eb_tmul, tensorProj_eb_tmul]
    simp [wtV])

lemma coformVC_snake_left (u : Rˣ) :
    (λ_ (objVf (R := R) u)).inv ≫ coformVC u ▷ objVf u ≫ (α_ _ _ _).hom ≫
      objVf u ◁ (detVC u ≫ (Iso.refl (𝟙_ (CartanCat R u))).hom) ≫ (ρ_ (objVf (R := R) u)).hom
      = 𝟙 (objVf u) := by
  simp only [Iso.refl_hom, Category.comp_id]
  apply CartanCat.Hom.ext
  simp only [CartanCat.comp_hom, CartanCat.whiskerLeft_hom, CartanCat.whiskerRight_hom,
    CartanCat.associator_hom_hom, CartanCat.leftUnitor_inv_hom, CartanCat.rightUnitor_hom_hom,
    CartanCat.id_hom, coformVC, detVC, mkHomTensorTo, mkHomUnitTo,
    assoc_hom_eq, leftUnitor_inv_eq, rightUnitor_hom_eq, FreeFin.id_eq, fh_comp, fh_whiskerLeft,
    fh_whiskerRight]
  exact fh_inj coform_snake_left_V

lemma coformVC_snake_right (u : Rˣ) :
    (ρ_ (objVf (R := R) u)).inv ≫ objVf u ◁ coformVC u ≫ (α_ _ _ _).inv ≫
      (detVC u ≫ (Iso.refl (𝟙_ (CartanCat R u))).hom) ▷ objVf u ≫ (λ_ (objVf (R := R) u)).hom
      = 𝟙 (objVf u) := by
  simp only [Iso.refl_hom, Category.comp_id]
  apply CartanCat.Hom.ext
  simp only [CartanCat.comp_hom, CartanCat.whiskerLeft_hom, CartanCat.whiskerRight_hom,
    CartanCat.associator_inv_hom, CartanCat.leftUnitor_hom_hom, CartanCat.rightUnitor_inv_hom,
    CartanCat.id_hom, coformVC, detVC, mkHomTensorTo, mkHomUnitTo,
    assoc_inv_eq, leftUnitor_hom_eq, rightUnitor_inv_eq, FreeFin.id_eq, fh_comp, fh_whiskerLeft,
    fh_whiskerRight]
  exact fh_inj coform_snake_right_V

/-- The transcribed coform is the determinant coform of `R²`. -/
lemma transcribedCoformC_eq (u : Rˣ) :
    MathlibExt.VacuumAlgebra.transcribedCoform (CartanCat.fibreFunctorC R u) (coformVC (R := R) u) =
      MathlibExt.VacuumAlgebra.detCoform R := by
  change coformVL (R := R) (1 : R) = _
  rw [coformVL_apply, one_smul]
  rfl

/-! ### Assembling `qFaithfulQOU` & Proving Strict Non-Symmetry and `V`–`Ad(A)` Monodromy -/

/-- **The finite model over a ring with a unit.**  For a nontrivial commutative Noetherian ring `R`
and any unit `u`, the category `CartanCat R u` with Haar object `End(U) ≅ M₂(R)` and fundamental
doublet `Vf` is a quantum observable universe with twist `u` on `Vf`. -/
noncomputable def unitQOU (R : Type w) [CommRing R] [IsNoetherianRing R] [Nontrivial R] (u : Rˣ) :
    QOU.QuantumObservableUniverse.{w + 1, w, w} R :=
  { C := CartanCat R u
    frobHopf := frobHopfM2 u
    fibreFunctor := CartanCat.fibreFunctorC R u
    frobenius_symmetric := frobenius_symmetric_M2 u
    unitEndEquiv := CartanCat.unitEndEquivC R u
    differentialForms := kernelForkM2 u
    differentialForms_isLimit := kernelForkM2_isLimit u
    adjointObj := adObj u
    adjointIncl := adInclC u
    adjoint_mono := adInclC_mono u
    adjoint_augmented := adInclC_augmented u
    adjoint_nontrivial := adInclC_ne_zero u
    adjoint_vanishing := unit_to_adObj_subsingleton u
    fundamentalObj := objVf u
    exteriorSquare := 𝟙_ (CartanCat R u)
    exteriorSquareProj := detVC u
    exteriorSquare_epi := detVC_epi u
    volumeIso := Iso.refl _
    twistScalar := (u : R)
    twistScalarInv := ((u⁻¹ : Rˣ) : R)
    twistScalar_mul_inv := u.mul_inv
    twist_fundamental := twist_objVf u
    exteriorSquare_antisym := detVC_antisym u
    coform := coformVC u
    coform_snake_left := coformVC_snake_left u
    coform_snake_right := coformVC_snake_right u
    vacuumNoetherian := by
      change MathlibExt.VacuumAlgebra.IsNoetherianAlg (MathlibExt.VacuumAlgebra.Vac R
        (MathlibExt.VacuumAlgebra.transcribedCoform (CartanCat.fibreFunctorC R u) (coformVC (R := R) u)))
      rw [transcribedCoformC_eq]
      exact MathlibExt.VacuumAlgebra.isNoetherianAlg_det R }

/-- `unitQOU` for a parameter `q` with named inverse `qinv` and `q ^ k ≠ 1` for `k ≥ 2`.  Only
`q ^ 2 ≠ 1` is used, for `R ≠ 0`.  `IsUnit (q - qinv)` and `IsUnit (6 : R)` are arguments because
`qFaithfulSemisimpleBlockData` needs them. -/
noncomputable def qFaithfulQOU (R : Type w) [CommRing R] [IsNoetherianRing R] (q qinv : R)
    (hq : q * qinv = 1)
    (_hcasimir : IsUnit (q - qinv))
    (_hsix : IsUnit (6 : R))
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    QOU.QuantumObservableUniverse.{w + 1, w, w} R :=
  haveI _hNontriv : Nontrivial R := ⟨⟨q ^ 2, 1, hgeneric 2 (by omega)⟩⟩
  unitQOU R ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩

/-- **Companion `SemisimpleBlockData` on `qFaithfulQOU` (`qou-ig2d`, `0 sorry`):**
Discharges the single simple matrix block `A = End(U) ≅ M₂(R)` with Frobenius weight `4`
(invertible from `IsUnit (6 : R)`) and quantum dimension `q - qinv` (`hcasimir`). -/
noncomputable def qFaithfulSemisimpleBlockData (R : Type w) [CommRing R] [IsNoetherianRing R] (q qinv : R)
    (hq : q * qinv = 1)
    (hcasimir : IsUnit (q - qinv))
    (hsix : IsUnit (6 : R))
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    QOU.SemisimpleBlockData (qFaithfulQOU R q qinv hq hcasimir hsix hgeneric).toQuantumUniverse :=
  let Q := qFaithfulQOU R q qinv hq hcasimir hsix hgeneric
  letI := Q.catInst
  letI := Q.preInst
  have h2 : IsUnit (2 : R) := by
    have h23 : (2 : R) * 3 = 6 := by norm_num
    exact isUnit_of_mul_isUnit_left (h23.symm ▸ hsix)
  { blocks := PUnit
    centralIdem := fun _ => 𝟙 _
    centralIdem_idem := fun _ => by simp
    centralIdem_orthogonal := by rintro ⟨⟩ ⟨⟩ h; exact absurd rfl h
    centralIdem_complete := by simp
    frobWeight := fun _ => 4
    frobWeight_isUnit := fun _ => by
      have h4 : (4 : R) = 2 * 2 := by norm_num
      rw [h4]
      exact h2.mul h2
    dimQ := fun _ => q - qinv
    dimQ_isUnit := fun _ => hcasimir }

/-- **Existence, in the form with a named inverse (`nonempty_qFaithfulQOU`):**
Inhabits `QOU.QuantumObservableUniverse.{w + 1, w, w} R` for a parameter `q` with named inverse
`qinv` under the hypotheses of `qFaithfulQOU`.  `QOU.Core.QuantumObservableUniverse.exists_instance`
assumes less. -/
theorem nonempty_qFaithfulQOU (R : Type w) [CommRing R] [IsNoetherianRing R] (q qinv : R)
    (hq : q * qinv = 1)
    (hcasimir : IsUnit (q - qinv))
    (hsix : IsUnit (6 : R))
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    Nonempty (QOU.QuantumObservableUniverse.{w + 1, w, w} R) :=
  ⟨qFaithfulQOU R q qinv hq hcasimir hsix hgeneric⟩

/-- **Strict Non-Symmetry of the Braiding on `Vf` (`braiding_not_symmetric_on_Vf`):**
Whenever `q ^ 2 ≠ 1` (`hgeneric 2`), `(β_ Vf Vf).hom ≫ (β_ Vf Vf).hom ≠ 𝟙 (Vf ⊗ Vf)`, proving that
`CartanCat R u` is genuinely non-symmetric (unlike `Z2Witness` where `β² = 𝟙`). -/
theorem braiding_not_symmetric_on_Vf {R : Type w} [CommRing R] (u : Rˣ)
    (hq2 : (u : R) ^ 2 ≠ 1) :
    (β_ (objVf (R := R) u) (objVf u)).hom ≫ (β_ (objVf u) (objVf u)).hom ≠
      𝟙 (objVf u ⊗ objVf u) := by
  intro hsym
  let proj00 : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] R :=
    TensorProduct.lift
      { toFun := fun x =>
          { toFun := fun y => x 0 * y 0
            map_add' := fun _ _ => by simp [mul_add]
            map_smul' := fun _ _ => by simp; ring }
        map_add' := fun _ _ => by ext; simp [add_mul]
        map_smul' := fun _ _ => by ext; simp; ring }
  have heval := congrArg
    (fun φ : (objVf (R := R) u ⊗ objVf u) ⟶ (objVf u ⊗ objVf u) =>
      proj00 (φ.hom.hom (eb 0 ⊗ₜ[R] eb 0))) hsym
  simp only [CartanCat.comp_hom, CartanCat.braiding_hom_hom, CartanCat.id_hom,
    ff_hom_comp, ff_hom_id, LinearMap.comp_apply, LinearMap.id_apply] at heval
  change proj00 ((braidRaw u (mkBasisObj u wtV) (mkBasisObj u wtV)).hom
    ((braidRaw u (mkBasisObj u wtV) (mkBasisObj u wtV)).hom (eb 0 ⊗ₜ[R] eb 0))) =
    proj00 (eb 0 ⊗ₜ[R] eb 0) at heval
  rw [braidRaw_eb_tmul, map_smul, braidRaw_eb_tmul, smul_smul, map_smul] at heval
  have hform : lorentzForm (wtV 0) (wtV 0) = 1 := rfl
  rw [hform] at heval
  have hp00 : proj00 (eb 0 ⊗ₜ[R] eb 0) = (1 : R) := by simp [proj00, eb]
  rw [hp00] at heval
  have hsq : (((u ^ (1 : ℤ) : Rˣ) : R) * ((u ^ (1 : ℤ) : Rˣ) : R)) * 1 = (u : R) ^ 2 := by
    simp [sq]
  rw [smul_eq_mul, hsq] at heval
  exact hq2 heval

/-- **Two-strand chirality of the finite model** (condition 5): for `u ^ 2 ≠ 1` the transcribed
braiding on `V ⊗ V` differs from its inverse. -/
theorem unitQOU_twoStrandChiral (R : Type w) [CommRing R] [IsNoetherianRing R] [Nontrivial R] (u : Rˣ)
    (hu : (u : R) ^ 2 ≠ 1) : (unitQOU R u).TwoStrandChiral := by
  let Q := unitQOU R u
  letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst; letI := Q.fibreFaithful
  intro h
  have h' : (β_ (objVf (R := R) u) (objVf u)).hom = (β_ (objVf u) (objVf u)).inv :=
    Q.fibreFunctor.map_injective h
  refine braiding_not_symmetric_on_Vf u hu ?_
  nth_rewrite 2 [h']
  exact Iso.hom_inv_id _

/-- **Non-Trivial Mutual Braiding Monodromy Between `Vf` and `Ad(A)` (`q⁴ ≠ 1`):**
Whenever `q ^ 4 ≠ 1` (`hgeneric 4`), `(β_ Vf (Ad A)).hom ≫ (β_ (Ad A) Vf).hom ≠ 𝟙 (Vf ⊗ Ad A)`,
proving that the fundamental matter object `Vf` and the reduced adjoint `Ad(A)` interact
non-trivially through the `q`-braiding (`B((1, 0), (2, 2)) = 2`, double braiding `q⁴`). -/
theorem fundamental_adjoint_monodromy_nontrivial {R : Type w} [CommRing R] (u : Rˣ)
    (hq4 : (u : R) ^ 4 ≠ 1) :
    (β_ (objVf (R := R) u) (adObj u)).hom ≫ (β_ (adObj u) (objVf u)).hom ≠
      𝟙 (objVf u ⊗ adObj u) := by
  intro htriv
  let proj00 : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] R :=
    TensorProduct.lift
      { toFun := fun x =>
          { toFun := fun y => x 0 * y 0
            map_add' := fun _ _ => by simp [mul_add]
            map_smul' := fun _ _ => by simp; ring }
        map_add' := fun _ _ => by ext; simp [add_mul]
        map_smul' := fun _ _ => by ext; simp; ring }
  have heval := congrArg
    (fun φ : (objVf (R := R) u ⊗ adObj u) ⟶ (objVf u ⊗ adObj u) =>
      proj00 (φ.hom.hom (eb 0 ⊗ₜ[R] eb 0))) htriv
  simp only [CartanCat.comp_hom, CartanCat.braiding_hom_hom, CartanCat.id_hom,
    ff_hom_comp, ff_hom_id, LinearMap.comp_apply, LinearMap.id_apply] at heval
  change proj00 ((braidRaw u (mkBasisObj u wtAd) (mkBasisObj u wtV)).hom
    ((braidRaw u (mkBasisObj u wtV) (mkBasisObj u wtAd)).hom (eb 0 ⊗ₜ[R] eb 0))) =
    proj00 (eb 0 ⊗ₜ[R] eb 0) at heval
  rw [braidRaw_eb_tmul, map_smul, braidRaw_eb_tmul, smul_smul, map_smul] at heval
  have hf1 : lorentzForm (wtV 0) (wtAd 0) = 2 := rfl
  have hf2 : lorentzForm (wtAd 0) (wtV 0) = 2 := rfl
  rw [hf1, hf2] at heval
  have hp00 : proj00 (eb 0 ⊗ₜ[R] eb 0) = (1 : R) := by simp [proj00, eb]
  rw [hp00] at heval
  have hpow : (((u ^ (2 : ℤ) : Rˣ) : R) * ((u ^ (2 : ℤ) : Rˣ) : R)) * 1 = (u : R) ^ 4 := by
    rw [← Units.val_mul, ← zpow_add]
    change (((u ^ ((4 : ℕ) : ℤ) : Rˣ) : R)) * 1 = (u : R) ^ 4
    rw [zpow_natCast, Units.val_pow_eq_pow_val, mul_one]
  rw [smul_eq_mul, hpow] at heval
  exact hq4 heval


/-- The crossing of the fundamental object, as a linear map on `R² ⊗ R²`. -/
noncomputable def crossVf (u : Rˣ) :
    (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] (Fin 2 → R) ⊗[R] (Fin 2 → R) :=
  (β_ (objVf (R := R) u) (objVf u)).hom.hom.hom.hom

theorem crossVf_eb (u : Rˣ) (i j : Fin 2) :
    crossVf u (eb i ⊗ₜ[R] eb j) =
      ((u ^ lorentzForm (wtV i) (wtV j) : Rˣ) : R) • (eb j ⊗ₜ[R] eb i) :=
  braidRaw_eb_tmul u wtV wtV i j

/-- The coordinate `x_i y_j` of `x ⊗ y`. -/
noncomputable def coordVf (i j : Fin 2) : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] R :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.proj i) (LinearMap.proj j)

@[simp] theorem coordVf_tmul (i j : Fin 2) (x y : Fin 2 → R) :
    coordVf i j (x ⊗ₜ[R] y) = x i * y j := rfl

/-- **The crossing of the fundamental object satisfies no quadratic relation** when `q⁴ ≠ 1`:
it has the three eigenvalues `q, q⁻¹, -q⁻¹`. -/
theorem braiding_objVf_sq_ne (u : Rˣ) (h4 : (u : R) ^ 4 ≠ 1) (a b : R) :
    (β_ (objVf (R := R) u) (objVf u)).hom ≫ (β_ (objVf u) (objVf u)).hom ≠
      a • (β_ (objVf u) (objVf u)).hom + b • 𝟙 (objVf u ⊗ objVf u) := by
  intro h
  have hL : ∀ t, crossVf u (crossVf u t) = a • crossVf u t + b • t := fun t =>
    congrArg (fun φ : (objVf (R := R) u ⊗ objVf u) ⟶ (objVf u ⊗ objVf u) => φ.hom.hom.hom t) h
  have w00 : lorentzForm (wtV 0) (wtV 0) = 1 := rfl
  have w01 : lorentzForm (wtV 0) (wtV 1) = -1 := rfl
  have w10 : lorentzForm (wtV 1) (wtV 0) = -1 := rfl
  have e00 := congrArg (coordVf 0 0) (hL (eb 0 ⊗ₜ[R] eb 0))
  have e01 := congrArg (coordVf 0 1) (hL (eb 0 ⊗ₜ[R] eb 1))
  have e10 := congrArg (coordVf 1 0) (hL (eb 0 ⊗ₜ[R] eb 1))
  simp only [crossVf_eb, map_smul, map_add, w00, w01, w10, zpow_one, zpow_neg, coordVf_tmul,
    smul_eq_mul] at e00 e01 e10
  simp [eb] at e00 e01 e10
  have hu : (u : R) * ↑u⁻¹ = 1 := u.mul_inv
  apply h4
  have ha : a = 0 := by linear_combination -(u : R) * e10 - a * hu
  have hb : (u : R) * u = ↑u⁻¹ * ↑u⁻¹ := by
    rw [e00, ha, e01]; ring
  calc (u : R) ^ 4 = (u * u) * (u * u) := by ring
    _ = (↑u⁻¹ * ↑u⁻¹) * (u * u) := by rw [← hb]
    _ = (u * ↑u⁻¹) * (u * ↑u⁻¹) := by ring
    _ = 1 := by rw [hu, one_mul]

/-- The braiding of the object `A` is an involution. -/
theorem braiding_objA_involutive (u : Rˣ) :
    (β_ (objA (R := R) u) (objA u)).hom ≫ (β_ (objA u) (objA u)).hom = 𝟙 (objA u ⊗ objA u) := by
  apply CartanCat.Hom.ext
  rw [CartanCat.comp_hom, CartanCat.braiding_hom_hom, braidRaw_objA_eq_comm]
  apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
  refine LinearMap.ext fun t => ?_
  exact (TensorProduct.comm R (F4 R) (F4 R)).symm_apply_apply t

end ConcreteWitness

/-! ### The volume form twisted by a unit

For a unit `t`, the diagonal automorphism `(t, 1)` of the fundamental object twists the volume form and the coform:

* the snake identity holds (`twisted_snake_left`), and the loop value is `-(t + t⁻¹)` (`twisted_loop`);
* if `u⁴ ≠ 1`, the braiding is not a combination of the identity and the cup-cap (`braiding_not_span`);
* the form is an eigenvector of the braiding iff `t² = 1` (`twistedForm_eigen_iff`).

So the two hypotheses of `MathlibExt.QuantumSL2.exists_fibreEnd_braiding_eq` are both needed: for `t = 1` the loop value is
`-2`, and for `t² ≠ 1` the form is not an eigenvector. -/

section TwistedForm

open CartanCat Functor.LaxMonoidal Functor.OplaxMonoidal

variable {R : Type w} [CommRing R] (u : Rˣ)

/-- The diagonal map `(t, 1)` of `R²`. -/
def diagL (t : R) : (Fin 2 → R) →ₗ[R] (Fin 2 → R) :=
  LinearMap.pi ![t • LinearMap.proj 0, LinearMap.proj 1]

theorem diagL_eb (t : R) (i : Fin 2) : diagL t (eb i) = (if i = 0 then t else 1) • eb i := by
  ext k
  fin_cases i <;> fin_cases k <;> simp [diagL, eb]

/-- The diagonal endomorphism `(t, 1)` of the fundamental object. -/
def diagVf (t : R) : objVf (R := R) u ⟶ objVf u :=
  mkHomBasisTo u wtV (objVf u) (diagL t) (by
    intro i; ext k
    fin_cases i <;> fin_cases k <;> simp [wtV, eb, diagL])

theorem diagVf_comp {s t : R} (h : s * t = 1) : diagVf u s ≫ diagVf u t = 𝟙 (objVf u) := by
  apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply LinearMap.ext; intro x
  change diagL t (diagL s x) = x
  funext k
  fin_cases k
  · change t * (s * x 0) = x 0; linear_combination x 0 * h
  · rfl

/-- The volume form twisted by `(t, 1)`. -/
noncomputable def twistedForm (t : R) : objVf (R := R) u ⊗ objVf u ⟶ 𝟙_ (CartanCat R u) :=
  diagVf u t ▷ objVf u ≫ detVC u

/-- The coform twisted by the inverse of `(t, 1)`. -/
noncomputable def twistedCoform (t : Rˣ) : 𝟙_ (CartanCat R u) ⟶ objVf (R := R) u ⊗ objVf u :=
  coformVC u ≫ objVf u ◁ diagVf u (↑t⁻¹ : R)

/-- The snake identity for the twisted pair. -/
theorem twisted_snake_left (t : Rˣ) :
    twistedCoform u t ▷ objVf u ≫ (α_ _ _ _).hom ≫ objVf u ◁ twistedForm u (t : R) =
      (λ_ (objVf (R := R) u)).hom ≫ (ρ_ (objVf u)).inv := by
  have h0 := coformVC_snake_left (R := R) u
  simp only [Iso.refl_hom, Category.comp_id] at h0
  rw [Iso.inv_comp_eq, Category.comp_id] at h0
  rw [← h0, Category.assoc, Category.assoc, Category.assoc, Iso.hom_inv_id, Category.comp_id, twistedCoform, twistedForm]
  have h1 : (objVf u ◁ diagVf u (↑t⁻¹ : R)) ▷ objVf u ≫ (α_ (objVf (R := R) u) (objVf u) (objVf u)).hom ≫
      objVf u ◁ (diagVf u (t : R) ▷ objVf u) = (α_ _ _ _).hom := by
    rw [associator_naturality_middle_assoc, ← MonoidalCategory.whiskerLeft_comp, ← comp_whiskerRight,
      diagVf_comp u (Units.inv_mul t), id_whiskerRight, MonoidalCategory.whiskerLeft_id, Category.comp_id]
  rw [comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc, reassoc_of% h1]

/-- The loop value of the twisted pair is `-(t + t⁻¹)`. -/
theorem twisted_loop (t : Rˣ) :
    ε (fibreFunctorC R u) ≫ (fibreFunctorC R u).map (twistedCoform u t ≫ twistedForm u (t : R)) ≫ η (fibreFunctorC R u) =
      (-((t : R) + ↑t⁻¹)) • 𝟙 _ := by
  apply ModuleCat.hom_ext
  refine LinearMap.ext_ring ?_
  change detVL ((diagL (t : R)).rTensor (Fin 2 → R) ((diagL (↑t⁻¹ : R)).lTensor (Fin 2 → R)
    (coformVL (1 : R)))) = -((t : R) + ↑t⁻¹) * 1
  rw [coformVL_apply, one_smul]
  simp only [map_sub, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, diagL_eb, detVL_tmul]
  simp [eb]
  ring

/-- A two-strand endomorphism of the fundamental object on `R² ⊗ R²`. -/
noncomputable abbrev fibreTwo (f : objVf (R := R) u ⊗ objVf u ⟶ objVf u ⊗ objVf u) :=
  μ (fibreFunctorC R u) (objVf u) (objVf u) ≫ (fibreFunctorC R u).map f ≫ δ (fibreFunctorC R u) (objVf u) (objVf u)

/-- **The crossing is not in the span of the identity and the cup-cap**, for every `t`, if `u⁴ ≠ 1`. -/
theorem braiding_not_span (h4 : (u : R) ^ 4 ≠ 1) (t : Rˣ) (a s : R) :
    fibreTwo u (β_ (objVf (R := R) u) (objVf u)).hom ≠
      a • 𝟙 _ + s • fibreTwo u (twistedForm u (t : R) ≫ twistedCoform u t) := by
  intro h
  have hL : ∀ v : (Fin 2 → R) ⊗[R] (Fin 2 → R), crossVf u v = a • v + s • ((diagL (↑t⁻¹ : R)).lTensor (Fin 2 → R)
      (coformVL (detVL ((diagL (t : R)).rTensor (Fin 2 → R) v)))) := fun v =>
    congrArg (fun φ => φ.hom v) h
  have w00 : lorentzForm (wtV 0) (wtV 0) = 1 := rfl
  have w01 : lorentzForm (wtV 0) (wtV 1) = -1 := rfl
  have w10 : lorentzForm (wtV 1) (wtV 0) = -1 := rfl
  have e00 := congrArg (coordVf 0 0) (hL (eb 0 ⊗ₜ[R] eb 0))
  have e01 := congrArg (coordVf 0 1) (hL (eb 0 ⊗ₜ[R] eb 1))
  have e01' := congrArg (coordVf 1 0) (hL (eb 0 ⊗ₜ[R] eb 1))
  have e10 := congrArg (coordVf 1 0) (hL (eb 1 ⊗ₜ[R] eb 0))
  have e10' := congrArg (coordVf 0 1) (hL (eb 1 ⊗ₜ[R] eb 0))
  simp only [crossVf_eb, map_smul, map_add, w00, w01, w10, zpow_one, zpow_neg, coordVf_tmul,
    LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, map_sub, diagL_eb, detVL_tmul, coformVL_apply] at e00 e01 e01' e10 e10'
  simp [eb] at e00 e01 e01' e10 e10'
  have h1 : (u : R) * ↑u⁻¹ = 1 := Units.mul_inv u
  have h2 : (t : R) * ↑t⁻¹ = 1 := Units.mul_inv t
  rw [← e00, ← e01'] at e01 e10
  have f1 : (u : R) ^ 2 = t := by linear_combination -(u : R) * e01 + (t : R) * h1
  have f2 : (u : R) ^ 2 = ↑t⁻¹ := by linear_combination -(u : R) * e10 + (↑t⁻¹ : R) * h1
  exact h4 (by linear_combination (u : R) ^ 2 * f1 + (t : R) * f2 + h2)

/-- The twisted form is an eigenvector of the braiding iff `t² = 1`. -/
theorem twistedForm_eigen_iff (t : R) :
    (∃ l : R, (fibreFunctorC R u).map ((β_ (objVf (R := R) u) (objVf u)).hom ≫ twistedForm u t) =
      l • (fibreFunctorC R u).map (twistedForm u t)) ↔ t ^ 2 = 1 := by
  have h1 : (u : R) * ↑u⁻¹ = 1 := Units.mul_inv u
  have w00 : lorentzForm (wtV 0) (wtV 0) = 1 := rfl
  have w01 : lorentzForm (wtV 0) (wtV 1) = -1 := rfl
  have w10 : lorentzForm (wtV 1) (wtV 0) = -1 := rfl
  have w11 : lorentzForm (wtV 1) (wtV 1) = 1 := rfl
  constructor
  · rintro ⟨l, h⟩
    have hL : ∀ v : (Fin 2 → R) ⊗[R] (Fin 2 → R), detVL ((diagL t).rTensor (Fin 2 → R) (crossVf u v)) =
        l • detVL ((diagL t).rTensor (Fin 2 → R) v) := fun v => congrArg (fun φ => φ.hom v) h
    have e01 := hL (eb 0 ⊗ₜ[R] eb 1)
    have e10 := hL (eb 1 ⊗ₜ[R] eb 0)
    simp only [crossVf_eb, map_smul, w01, w10, zpow_neg, zpow_one, LinearMap.rTensor_tmul, diagL_eb, detVL_tmul] at e01 e10
    simp [eb] at e01 e10
    linear_combination (u : R) * t * e10 + (u : R) * e01 + (1 - t ^ 2) * h1
  · intro ht
    refine ⟨-(↑u⁻¹ * t), ModuleCat.hom_ext ?_⟩
    change detVL ∘ₗ (diagL t).rTensor (Fin 2 → R) ∘ₗ crossVf u = (-(↑u⁻¹ * t)) • (detVL ∘ₗ (diagL t).rTensor (Fin 2 → R))
    apply eq_of_eb_tmul
    refine forall_fin2 ?_ ?_ <;> refine forall_fin2 ?_ ?_ <;>
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, crossVf_eb, map_smul, w00, w01, w10, w11, zpow_neg, zpow_one,
        LinearMap.rTensor_tmul, diagL_eb, detVL_tmul] <;> simp [eb]
    linear_combination -(↑u⁻¹ : R) * ht

end TwistedForm

end QOU.QFaithfulWitness

namespace QOU.Core

/-- **Existence of a quantum observable universe.**  Over a commutative Noetherian ring `R` with a
unit `q` such that `q ^ 2 ≠ 1`, the model `QOU.QFaithfulWitness.unitQOU R q` is a quantum observable
universe with twist `q` on its fundamental object, and it is two-strand chiral (condition 5).
The model with an invariant Haar integral is `QOU.GroupAlgebraObservableUniverse.exists_qouModel`. -/
theorem QuantumObservableUniverse.exists_instance
    (R : Type w) [CommRing R] [IsNoetherianRing R] (q : Rˣ) (hq : (q : R) ^ 2 ≠ 1) :
    ∃ Q : QOU.QuantumObservableUniverse.{w + 1, w, w} R,
      Q.twistScalar = (q : R) ∧ Q.TwoStrandChiral :=
  haveI : Nontrivial R := ⟨⟨_, _, hq⟩⟩
  ⟨QOU.QFaithfulWitness.unitQOU R q, rfl, QOU.QFaithfulWitness.unitQOU_twoStrandChiral R q hq⟩

end QOU.Core

/-! ## The colour fundamental `W` on the `A₂` colour plane

Used by `QOU.FlavouredWitness.flavouredQOU` (`QOU/Core/FlavouredObservableUniverseWitness.lean`).
`W` has weights `(1, 0)`, `(0, 1)`, `(-1, -1)` on the colour plane; `π₃ : (W ⊗ W) ⊗ W → 𝟙` is the
cross product `W ⊗ W → W*` followed by evaluation; `θ_W = q²`; each crossing acts on `π₃` by
`-q⁻¹`; `Hom(𝟙, W ⊗ W) = 0`. -/

namespace QOU.FlavouredWitness

open CategoryTheory MonoidalCategory
open QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat QOU.FreeFin
open scoped TensorProduct

section Colour

variable {R : Type w} [CommRing R]

/-- Colour weights `(1, 0)`, `(0, 1)`, `(-1, -1)` on the colour plane. -/
def wtW : Fin 3 → Wt := ![((0, 0), (1, 0)), ((0, 0), (0, 1)), ((0, 0), (-1, -1))]

/-- Weights of the dual triple. -/
def wtWs : Fin 3 → Wt := fun i => -wtW i

/-- The colour fundamental `W`. -/
abbrev objW (u : Rˣ) : CartanCat R u := mkBasisObj (R := R) u wtW

/-- Its dual `W*`. -/
abbrev objWs (u : Rˣ) : CartanCat R u := mkBasisObj (R := R) u wtWs

lemma forall_fin3 {P : Fin 3 → Prop} (h0 : P 0) (h1 : P 1) (h2 : P 2) : ∀ i : Fin 3, P i := by
  intro i; fin_cases i <;> assumption

/-- The cross product `x × y`. -/
noncomputable def crossL : (Fin 3 → R) ⊗[R] (Fin 3 → R) →ₗ[R] (Fin 3 → R) :=
  TensorProduct.lift
    { toFun := fun x =>
        { toFun := fun y => ![x 1 * y 2 - x 2 * y 1, x 2 * y 0 - x 0 * y 2, x 0 * y 1 - x 1 * y 0]
          map_add' := fun y y' => by ext i; fin_cases i <;> simp <;> ring
          map_smul' := fun r y => by ext i; fin_cases i <;> simp <;> ring }
      map_add' := fun x x' => by ext y i; fin_cases i <;> simp <;> ring
      map_smul' := fun r x => by ext y i; fin_cases i <;> simp <;> ring }

@[simp] lemma crossL_tmul (x y : Fin 3 → R) :
    crossL (x ⊗ₜ[R] y) = ![x 1 * y 2 - x 2 * y 1, x 2 * y 0 - x 0 * y 2, x 0 * y 1 - x 1 * y 0] :=
  rfl

/-- The evaluation pairing `ξ ⊗ x ↦ Σ ξᵢ xᵢ`. -/
noncomputable def evL : (Fin 3 → R) ⊗[R] (Fin 3 → R) →ₗ[R] R :=
  TensorProduct.lift
    { toFun := fun x =>
        { toFun := fun y => x 0 * y 0 + x 1 * y 1 + x 2 * y 2
          map_add' := fun y y' => by simp; ring
          map_smul' := fun r y => by simp; ring }
      map_add' := fun x x' => by ext y; simp; ring
      map_smul' := fun r x => by ext y; simp; ring }

@[simp] lemma evL_tmul (x y : Fin 3 → R) :
    evL (x ⊗ₜ[R] y) = x 0 * y 0 + x 1 * y 1 + x 2 * y 2 := rfl

lemma basisProjL_apply {ι : Type} [DecidableEq ι] (wt : ι → Wt) (g : Wt) (f : ι → R) (i : ι) :
    basisProjL (R := R) wt g f i = if wt i = g then f i else 0 := rfl

/-- The cross product as a morphism `W ⊗ W ⟶ W*`. -/
noncomputable def crossC (u : Rˣ) : (objW (R := R) u ⊗ objW u) ⟶ objWs u :=
  mkHomTensorTo u wtW wtW (objWs u) crossL (by
    intro i j
    change basisProjL wtWs (wtW i + wtW j) (crossL (eb i ⊗ₜ[R] eb j)) = crossL (eb i ⊗ₜ[R] eb j)
    ext k
    rw [basisProjL_apply]
    fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [wtW, wtWs, eb])

/-- The evaluation as a morphism `W* ⊗ W ⟶ 𝟙`. -/
noncomputable def evC (u : Rˣ) : (objWs (R := R) u ⊗ objW u) ⟶ 𝟙_ (CartanCat R u) :=
  mkHomTensorTo u wtWs wtW (𝟙_ (CartanCat R u)) evL (by
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [wtW, wtWs, eb, CartanCat.tensorUnit_wtProj] <;> erw [evL_tmul] <;> simp)

lemma eq_of_eb_tmul3 {M : Type*} [AddCommMonoid M] [Module R M]
    (L₁ L₂ : (((Fin 3 → R) ⊗[R] (Fin 3 → R)) ⊗[R] (Fin 3 → R)) →ₗ[R] M)
    (h : ∀ i j k : Fin 3,
      L₁ ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) = L₂ ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k)) :
    L₁ = L₂ := by
  apply TensorProduct.ext_threefold; intro x y z
  rw [pi_eq_sum_eb x, pi_eq_sum_eb y, pi_eq_sum_eb z]
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum, ← TensorProduct.smul_tmul',
    TensorProduct.tmul_smul, map_smul, h]

/-- `π₃ : (W ⊗ W) ⊗ W ⟶ 𝟙`, the cross product followed by evaluation. -/
noncomputable def piC (u : Rˣ) : ((objW (R := R) u ⊗ objW u) ⊗ objW u) ⟶ 𝟙_ (CartanCat R u) :=
  crossC u ▷ objW u ≫ evC u

lemma piC_hom (u : Rˣ) :
    (piC (R := R) u).hom = fh (X := ((objW (R := R) u ⊗ objW u) ⊗ objW u).V)
      (Y := (𝟙_ (CartanCat R u)).V) (evL ∘ₗ crossL.rTensor (Fin 3 → R)) := by
  simp only [piC, CartanCat.comp_hom, CartanCat.whiskerRight_hom, crossC, evC, mkHomTensorTo]
  rw [fh_whiskerRight, fh_comp]

lemma piC_apply (u : Rˣ) (x y z : Fin 3 → R) :
    (piC (R := R) u).hom.hom ((x ⊗ₜ[R] y) ⊗ₜ[R] z) = evL (crossL (x ⊗ₜ[R] y) ⊗ₜ[R] z) := by
  rw [piC_hom]; rfl

lemma piC_epi (u : Rˣ) : Epi (piC (R := R) u) where
  left_cancellation {Z} g h hgh := by
    apply CartanCat.Hom.ext; apply InducedCategory.hom_ext; apply ModuleCat.hom_ext; apply LinearMap.ext; intro r
    have hr : (piC (R := R) u).hom.hom
        (((((show R from r) • eb 0 : Fin 3 → R)) ⊗ₜ[R] eb 1) ⊗ₜ[R] eb 2) = r := by
      rw [piC_apply]; simp [eb]
    rw [← hr]
    exact congrArg (fun φ : ((objW u ⊗ objW u) ⊗ objW u) ⟶ Z => φ.hom.hom _) hgh

/-- `θ_W = q² • 𝟙_W`: every colour weight has self-pairing `2`. -/
lemma twist_objW (u : Rˣ) :
    MathlibExt.BalancedCategory.twist (objW (R := R) u) =
      (((u ^ (2 : ℤ) : Rˣ) : R)) • 𝟙 (objW u) := by
  have hi : ∀ i : Fin 3,
      (MathlibExt.BalancedCategory.twist (mkBasisObj (R := R) u wtW)).hom.hom (eb i) =
        (((u ^ (2 : ℤ) : Rˣ) : R)) • eb i := by
    refine forall_fin3 ?_ ?_ ?_ <;> (rw [twist_eb]; rfl)
  apply CartanCat.Hom.ext; apply InducedCategory.hom_ext; apply ModuleCat.hom_ext
  apply LinearMap.ext; intro x
  rw [pi_eq_sum_eb x]
  simp only [map_sum, map_smul, CartanCat.smul_hom, CartanCat.id_hom, ff_hom_smul,
    ff_hom_id, LinearMap.smul_apply, LinearMap.id_apply]
  apply Finset.sum_congr rfl; intro i _
  congr 1
  exact hi i

lemma braid_whiskerRight_apply (u : Rˣ) (i j k : Fin 3) :
    ((β_ (objW (R := R) u) (objW u)).hom ▷ objW u).hom.hom ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) =
      (((u ^ lorentzForm (wtW i) (wtW j) : Rˣ) : R)) • ((eb j ⊗ₜ[R] eb i) ⊗ₜ[R] eb k) := by
  rw [CartanCat.whiskerRight_hom, CartanCat.braiding_hom_hom]
  change ((braidRaw u (objW u) (objW u)).hom.hom.rTensor (Fin 3 → R)) ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) = _
  rw [LinearMap.rTensor_tmul, braidRaw_eb_tmul]
  exact (TensorProduct.smul_tmul' _ _ _).symm

/-- The determinant of three colour basis vectors. -/
noncomputable def eps (i j k : Fin 3) : R := evL (crossL ((eb i : Fin 3 → R) ⊗ₜ[R] eb j) ⊗ₜ[R] eb k)

lemma eps_swap (i j k : Fin 3) : eps (R := R) j i k = -eps i j k := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [eps, eb]

lemma eps_rot (i j k : Fin 3) : eps (R := R) i j k = eps j k i := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [eps, eb]

lemma eps_diag (i k : Fin 3) : eps (R := R) i i k = 0 := by
  fin_cases i <;> fin_cases k <;> simp [eps, eb]

lemma lf_wtW (i j : Fin 3) : lorentzForm (wtW i) (wtW j) = if i = j then 2 else -1 := by
  fin_cases i <;> fin_cases j <;> rfl

lemma piC_eb (u : Rˣ) (i j k : Fin 3) :
    (piC (R := R) u).hom.hom ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) = (eps i j k : R) := piC_apply u _ _ _

/-- The crossing scalar `c = -q⁻¹` on `Λ³W`, first crossing. -/
lemma piC_antisym₁ (u : Rˣ) :
    (β_ (objW (R := R) u) (objW u)).hom ▷ objW u ≫ piC u = (-(↑u⁻¹ : R)) • piC u := by
  apply CartanCat.Hom.ext; apply InducedCategory.hom_ext; apply ModuleCat.hom_ext
  apply eq_of_eb_tmul3; intro i j k
  simp only [CartanCat.comp_hom, CartanCat.smul_hom, ff_hom_comp, ff_hom_smul,
    LinearMap.comp_apply, LinearMap.smul_apply]
  erw [braid_whiskerRight_apply, map_smul, piC_eb, piC_eb]
  change (((u ^ lorentzForm (wtW i) (wtW j) : Rˣ) : R)) * eps (R := R) j i k =
    -(↑u⁻¹ : R) * eps (R := R) i j k
  rw [lf_wtW]
  split_ifs with h
  · subst h; simp [eps_diag]
  · rw [eps_swap, zpow_neg_one]; ring

lemma eps_swap23 (i j k : Fin 3) : eps (R := R) i k j = -eps i j k := by
  rw [eps_rot i k j, eps_swap, ← eps_rot]

/-- The second crossing `W ◁ β`, conjugated by the associator, on basis triples. -/
lemma braid2_apply (u : Rˣ) (i j k : Fin 3) :
    ((α_ (objW (R := R) u) (objW u) (objW u)).hom ≫ objW u ◁ (β_ (objW u) (objW u)).hom ≫
        (α_ (objW u) (objW u) (objW u)).inv).hom.hom ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) =
      (((u ^ lorentzForm (wtW j) (wtW k) : Rˣ) : R)) • ((eb i ⊗ₜ[R] eb k) ⊗ₜ[R] eb j) := by
  simp only [CartanCat.comp_hom, CartanCat.associator_hom_hom, CartanCat.associator_inv_hom,
    CartanCat.whiskerLeft_hom, CartanCat.braiding_hom_hom, ff_hom_comp, LinearMap.comp_apply]
  rw [assoc_hom_eq, assoc_inv_eq]
  change (TensorProduct.assoc R (Fin 3 → R) (Fin 3 → R) (Fin 3 → R)).symm
      (((braidRaw u (objW u) (objW u)).hom.hom.lTensor (Fin 3 → R))
        (eb i ⊗ₜ[R] (eb j ⊗ₜ[R] eb k))) = _
  rw [LinearMap.lTensor_tmul, braidRaw_eb_tmul, TensorProduct.tmul_smul, LinearEquiv.map_smul]
  rfl

/-- The second crossing also acts by `c = -q⁻¹`. -/
lemma piC_antisym₂ (u : Rˣ) :
    (α_ (objW (R := R) u) (objW u) (objW u)).hom ≫ objW u ◁ (β_ (objW u) (objW u)).hom ≫
      (α_ (objW u) (objW u) (objW u)).inv ≫ piC u = (-(↑u⁻¹ : R)) • piC u := by
  apply CartanCat.Hom.ext; apply InducedCategory.hom_ext; apply ModuleCat.hom_ext
  apply eq_of_eb_tmul3; intro i j k
  have h := braid2_apply (R := R) u i j k
  simp only [← Category.assoc]
  simp only [CartanCat.comp_hom, CartanCat.smul_hom, ff_hom_comp, ff_hom_smul,
    LinearMap.comp_apply, LinearMap.smul_apply] at h ⊢
  erw [h, map_smul, piC_eb, piC_eb]
  change (((u ^ lorentzForm (wtW j) (wtW k) : Rˣ) : R)) * eps (R := R) i k j =
    -(↑u⁻¹ : R) * eps (R := R) i j k
  rw [lf_wtW]
  split_ifs with hjk
  · subst hjk; rw [eps_rot, eps_diag]; ring
  · rw [eps_swap23, zpow_neg_one]; ring

/-- No two colour weights sum to zero, so the weight-`0` part of `W ⊗ W` vanishes. -/
lemma tensorWW_proj0 (u : Rˣ) :
    ((objW (R := R) u ⊗ objW u).wtProj 0).hom = 0 := by
  apply ModuleCat.hom_ext; apply eq_of_eb_tmul; intro i j
  erw [tensorProj_eb_tmul]

/-- `Hom(𝟙, W ⊗ W) = 0`: `W` is not self-dual. -/
lemma unit_to_WW_subsingleton (u : Rˣ) :
    Subsingleton (𝟙_ (CartanCat R u) ⟶ (objW (R := R) u ⊗ objW u)) := by
  have hz : ∀ f : 𝟙_ (CartanCat R u) ⟶ (objW (R := R) u ⊗ objW u), f.hom = 0 := by
    intro f
    have h := f.comm 0
    rw [CartanCat.tensorUnit_wtProj, if_pos rfl, Category.id_comp] at h
    apply InducedCategory.hom_ext; apply ModuleCat.hom_ext
    rw [h, ff_hom_comp, tensorWW_proj0, ModuleCat.hom_zero, LinearMap.zero_comp]
    rfl
  exact ⟨fun f g => CartanCat.Hom.ext (by rw [hz f, hz g])⟩

end Colour

end QOU.FlavouredWitness
