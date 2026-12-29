import QOU.OperatorAlgebra.DaggerConvolution
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.Transport
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Unitary representations of `U_q(su₂)` in a dagger tensor category

For a commutative `*`-ring `R`, a unit `q ∈ R` and a dagger monoidal `R`-linear category `C`,
`UqRep R q C` is the category of `*`-representations of `U_q(su₂)` in `C`: an object `X` with
endomorphisms `E, F, K, K⁻¹, L` satisfying, as operators,

* `K E = q² E K`, `K F = q⁻² F K`, `K L = L K`, `K K⁻¹ = K⁻¹ K = 1`;
* `E F − F E = L`, `(q − q⁻¹) L = K − K⁻¹`;
* `L E − E L = q (E K + K⁻¹ E)`, `L F − F L = −q⁻¹ (F K + K⁻¹ F)`;
* `E* = F K`, `K* = K`, `L* = L`, and `K = S* S` for some `S` (`K` is positive);

and as morphisms the intertwiners. The generator `L` is `[E, F]`; for `q² ≠ 1` it is
`(K − K⁻¹)/(q − q⁻¹)`, and the last two relations then follow, while at `q = 1` they are the relations
`[H, E] = 2E`, `[H, F] = −2F` of `sl₂` with `H = L` (and `K = 1` by positivity). So for every `q` these
are the unitary representations of `U_q(su₂)` (De Concini–Kac form).

The tensor product is the coproduct `Δ E = E ⊗ K + 1 ⊗ E`, `Δ F = F ⊗ 1 + K⁻¹ ⊗ F`, `Δ K = K ⊗ K`,
`Δ L = L ⊗ K + K⁻¹ ⊗ L`, the unit is the counit representation, and the dagger is that of `C`.

* `UqRep.instMonoidalCategory`, `MonoidalPreadditive`, `MonoidalLinear R`;
* `UqRep.instDaggerMonoidal`: the adjoint of an intertwiner is an intertwiner.

Everything is algebraic: the composition order is that of `C` (`f ≫ g` is "first `f`").

## Base ring (§7c)

Every commutative `*`-ring `R` and every unit `q`; no hypothesis on `q`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

section TensorLinear

variable {R : Type*} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]

theorem tensorHom_smul_right {X Y X' Y' : C} (f : X ⟶ Y) (r : R) (g : X' ⟶ Y') :
    f ⊗ₘ (r • g) = r • (f ⊗ₘ g) := by
  rw [tensorHom_def, tensorHom_def, MonoidalLinear.whiskerLeft_smul, Linear.comp_smul]

theorem tensorHom_smul_left {X Y X' Y' : C} (r : R) (f : X ⟶ Y) (g : X' ⟶ Y') :
    (r • f) ⊗ₘ g = r • (f ⊗ₘ g) := by
  rw [tensorHom_def, tensorHom_def, MonoidalLinear.smul_whiskerRight, Linear.smul_comp]

theorem tensorHom_add_right {X Y X' Y' : C} (f : X ⟶ Y) (g g' : X' ⟶ Y') :
    f ⊗ₘ (g + g') = f ⊗ₘ g + f ⊗ₘ g' := by
  rw [tensorHom_def, tensorHom_def, tensorHom_def, MonoidalPreadditive.whiskerLeft_add,
    Preadditive.comp_add]

theorem tensorHom_add_left {X Y X' Y' : C} (f f' : X ⟶ Y) (g : X' ⟶ Y') :
    (f + f') ⊗ₘ g = f ⊗ₘ g + f' ⊗ₘ g := by
  rw [tensorHom_def, tensorHom_def, tensorHom_def, MonoidalPreadditive.add_whiskerRight,
    Preadditive.add_comp]

theorem tensorHom_zero_right {X Y X' Y' : C} (f : X ⟶ Y) : f ⊗ₘ (0 : X' ⟶ Y') = 0 := by
  rw [tensorHom_def, MonoidalPreadditive.whiskerLeft_zero, Limits.comp_zero]

theorem tensorHom_zero_left {X Y X' Y' : C} (g : X' ⟶ Y') : (0 : X ⟶ Y) ⊗ₘ g = 0 := by
  rw [tensorHom_def, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp]

theorem tensorHom_sub_right {X Y X' Y' : C} (f : X ⟶ Y) (g g' : X' ⟶ Y') :
    f ⊗ₘ (g - g') = f ⊗ₘ g - f ⊗ₘ g' := by
  rw [eq_sub_iff_add_eq, ← tensorHom_add_right, sub_add_cancel]

theorem tensorHom_sub_left {X Y X' Y' : C} (f f' : X ⟶ Y) (g : X' ⟶ Y') :
    (f - f') ⊗ₘ g = f ⊗ₘ g - f' ⊗ₘ g := by
  rw [eq_sub_iff_add_eq, ← tensorHom_add_left, sub_add_cancel]

theorem tensorHom_neg_right {X Y X' Y' : C} (f : X ⟶ Y) (g : X' ⟶ Y') :
    f ⊗ₘ (-g) = -(f ⊗ₘ g) := by
  rw [← zero_sub, tensorHom_sub_right, tensorHom_zero_right, zero_sub]

theorem tensorHom_neg_left {X Y X' Y' : C} (f : X ⟶ Y) (g : X' ⟶ Y') :
    (-f) ⊗ₘ g = -(f ⊗ₘ g) := by
  rw [← zero_sub, tensorHom_sub_left, tensorHom_zero_left, zero_sub]

end TensorLinear

/-- **A unitary representation of `U_q(su₂)`** in `C`. -/
structure UqRep (R : Type*) [CommRing R] [StarRing R] (q : Rˣ) (C : Type u) [Category.{v} C]
    [Preadditive C] [Linear R C] [MonoidalCategory C] [DaggerMonoidal R C] where
  /-- The carrier. -/
  X : C
  /-- The raising operator. -/
  E : X ⟶ X
  /-- The lowering operator. -/
  F : X ⟶ X
  /-- The group-like generator. -/
  K : X ⟶ X
  /-- Its inverse. -/
  Ki : X ⟶ X
  /-- The commutator `[E, F]`. -/
  L : X ⟶ X
  /-- A square root witness: `K = S* S`. -/
  S : X ⟶ X
  K_Ki : K ≫ Ki = 𝟙 X
  Ki_K : Ki ≫ K = 𝟙 X
  KE : E ≫ K = (q : R) ^ 2 • (K ≫ E)
  KF : F ≫ K = ((q⁻¹ : Rˣ) : R) ^ 2 • (K ≫ F)
  EF : F ≫ E - E ≫ F = L
  qL : ((q : R) - ((q⁻¹ : Rˣ) : R)) • L = K - Ki
  KL : L ≫ K = K ≫ L
  LE : E ≫ L - L ≫ E = (q : R) • (K ≫ E + E ≫ Ki)
  LF : F ≫ L - L ≫ F = -((q⁻¹ : Rˣ) : R) • (K ≫ F + F ≫ Ki)
  dagE : dag E = K ≫ F
  dagK : dag K = K
  dagL : dag L = L
  posK : K = S ≫ dag S

theorem qqi {R : Type*} [CommRing R] (q : Rˣ) : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by
  rw [← Units.val_mul, mul_inv_cancel, Units.val_one]

namespace UqRep

variable {R : Type*} [CommRing R] [StarRing R] {q : Rˣ} {C : Type u} [Category.{v} C]
  [Preadditive C] [Linear R C] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]
  [DaggerMonoidal R C]

section Lemmas

variable (V : UqRep R q C)

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem KiE : V.Ki ≫ V.E = (q : R) ^ 2 • (V.E ≫ V.Ki) := by
  calc V.Ki ≫ V.E = V.Ki ≫ (V.E ≫ V.K) ≫ V.Ki := by
        rw [Category.assoc, V.K_Ki, Category.comp_id]
    _ = (q : R) ^ 2 • (V.E ≫ V.Ki) := by
        rw [V.KE, Linear.smul_comp, Linear.comp_smul, Category.assoc, ← Category.assoc V.Ki,
          V.Ki_K, Category.id_comp]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem KiF : V.Ki ≫ V.F = ((q⁻¹ : Rˣ) : R) ^ 2 • (V.F ≫ V.Ki) := by
  calc V.Ki ≫ V.F = V.Ki ≫ (V.F ≫ V.K) ≫ V.Ki := by
        rw [Category.assoc, V.K_Ki, Category.comp_id]
    _ = ((q⁻¹ : Rˣ) : R) ^ 2 • (V.F ≫ V.Ki) := by
        rw [V.KF, Linear.smul_comp, Linear.comp_smul, Category.assoc, ← Category.assoc V.Ki,
          V.Ki_K, Category.id_comp]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem KiL : V.Ki ≫ V.L = V.L ≫ V.Ki := by
  calc V.Ki ≫ V.L = V.Ki ≫ (V.L ≫ V.K) ≫ V.Ki := by
        rw [Category.assoc, V.K_Ki, Category.comp_id]
    _ = V.L ≫ V.Ki := by
        rw [V.KL, Category.assoc, ← Category.assoc V.Ki, V.Ki_K, Category.id_comp]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem dagKi : dag V.Ki = V.Ki := by
  have h : dag V.Ki ≫ V.K = 𝟙 V.X := by rw [← V.dagK, ← dag_comp, V.K_Ki, dag_id]
  calc dag V.Ki = (dag V.Ki ≫ V.K) ≫ V.Ki := by rw [Category.assoc, V.K_Ki, Category.comp_id]
    _ = V.Ki := by rw [h, Category.id_comp]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem dagF : dag V.F = V.E ≫ V.Ki := by
  have h : dag V.F ≫ V.K = V.E := by
    rw [← V.dagK, ← dag_comp, ← V.dagE, dag_dag]
  calc dag V.F = (dag V.F ≫ V.K) ≫ V.Ki := by rw [Category.assoc, V.K_Ki, Category.comp_id]
    _ = V.E ≫ V.Ki := by rw [h]

end Lemmas

/-! ### The tensor product of representations -/

/-- The tensor product, by the coproduct. -/
def tensor (V W : UqRep R q C) : UqRep R q C where
  X := V.X ⊗ W.X
  E := V.E ⊗ₘ W.K + 𝟙 V.X ⊗ₘ W.E
  F := V.F ⊗ₘ 𝟙 W.X + V.Ki ⊗ₘ W.F
  K := V.K ⊗ₘ W.K
  Ki := V.Ki ⊗ₘ W.Ki
  L := V.L ⊗ₘ W.K + V.Ki ⊗ₘ W.L
  S := V.S ⊗ₘ W.S
  K_Ki := by rw [tensorHom_comp_tensorHom, V.K_Ki, W.K_Ki, id_tensorHom_id]
  Ki_K := by rw [tensorHom_comp_tensorHom, V.Ki_K, W.Ki_K, id_tensorHom_id]
  KE := by
    simp only [Preadditive.add_comp, Preadditive.comp_add, tensorHom_comp_tensorHom, Category.id_comp, Category.comp_id,
      V.KE, W.KE, tensorHom_smul_left, tensorHom_smul_right, smul_add]
  KF := by
    simp only [Preadditive.add_comp, Preadditive.comp_add, tensorHom_comp_tensorHom, Category.id_comp, Category.comp_id,
      V.KF, W.KF, tensorHom_smul_left, tensorHom_smul_right, smul_add, V.Ki_K, V.K_Ki]
  EF := by
    simp only [Preadditive.add_comp, Preadditive.comp_add, tensorHom_comp_tensorHom, Category.id_comp, Category.comp_id,
      V.KiE, W.KF, tensorHom_smul_left, tensorHom_smul_right, smul_smul]
    rw [← V.EF, ← W.EF, tensorHom_sub_left, tensorHom_sub_right]
    have h : ((q⁻¹ : Rˣ) : R) ^ 2 * (q : R) ^ 2 = 1 := by rw [← mul_pow, mul_comm, qqi q, one_pow]
    rw [h, one_smul]
    abel
  qL := by
    rw [smul_add, ← tensorHom_smul_left, ← tensorHom_smul_right, V.qL, W.qL, tensorHom_sub_left,
      tensorHom_sub_right]
    abel
  KL := by
    simp only [Preadditive.add_comp, Preadditive.comp_add, tensorHom_comp_tensorHom, V.KL, W.KL,
      V.Ki_K, V.K_Ki]
  LE := by
    have hL : ((q : R) ^ 2 - 1) • W.L = (q : R) • (W.K - W.Ki) := by
      rw [← W.qL, smul_smul]; congr 1; linear_combination qqi q
    have hL' : ((q : R) ^ 2 - 1) • V.L = (q : R) • (V.K - V.Ki) := by
      rw [← V.qL, smul_smul]; congr 1; linear_combination qqi q
    have h1 := congrArg (fun z => z ⊗ₘ (W.K ≫ W.K)) V.LE
    have h2 := congrArg (fun z => V.Ki ⊗ₘ z) W.LE
    have h3 := congrArg (fun z => z ⊗ₘ (W.K ≫ W.E)) hL'
    have h4 := congrArg (fun z => (V.E ≫ V.Ki) ⊗ₘ (W.K ≫ z)) hL
    simp only [Preadditive.add_comp, Preadditive.comp_add,
      Preadditive.comp_sub, Linear.comp_smul, tensorHom_comp_tensorHom,
      Category.id_comp, Category.comp_id, tensorHom_add_left, tensorHom_add_right,
      tensorHom_sub_left, tensorHom_sub_right, tensorHom_smul_left, tensorHom_smul_right,
      W.KE, V.KiE, W.KL, W.K_Ki, smul_add, smul_sub] at h1 h2 h3 h4 ⊢
    linear_combination (norm := module) h1 + h2 + h3 - h4
  LF := by
    have hL : (1 - ((q⁻¹ : Rˣ) : R) ^ 2) • W.L = ((q⁻¹ : Rˣ) : R) • (W.K - W.Ki) := by
      rw [← W.qL, smul_smul]; congr 1; linear_combination (-1 : R) * qqi q
    have hL' : (1 - ((q⁻¹ : Rˣ) : R) ^ 2) • V.L = ((q⁻¹ : Rˣ) : R) • (V.K - V.Ki) := by
      rw [← V.qL, smul_smul]; congr 1; linear_combination (-1 : R) * qqi q
    have g1 := congrArg (fun z => z ⊗ₘ W.K) V.LF
    have g2 := congrArg (fun z => (V.Ki ≫ V.Ki) ⊗ₘ z) W.LF
    have g3 := congrArg (fun z => (V.F ≫ V.Ki) ⊗ₘ z) hL
    have g4 := congrArg (fun z => (z ≫ V.Ki) ⊗ₘ (W.K ≫ W.F)) hL'
    simp only [Preadditive.add_comp, Preadditive.comp_add, Preadditive.sub_comp,
      Linear.smul_comp, tensorHom_comp_tensorHom,
      Category.id_comp, Category.comp_id, tensorHom_add_left, tensorHom_add_right,
      tensorHom_sub_left, tensorHom_sub_right, tensorHom_smul_left, tensorHom_smul_right,
      W.KF, V.KiF, V.KiL, V.K_Ki, smul_add, smul_sub, neg_smul, tensorHom_neg_left,
      tensorHom_neg_right] at g1 g2 g3 g4 ⊢
    linear_combination (norm := module) g1 + g2 + g3 - g4
  dagE := by
    rw [dag_add, dag_tensor, dag_tensor, V.dagE, W.dagK, W.dagE, dag_id, Preadditive.comp_add,
      tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, Category.comp_id, V.K_Ki]
  dagK := by rw [dag_tensor, V.dagK, W.dagK]
  dagL := by rw [dag_add, dag_tensor, dag_tensor, V.dagL, W.dagK, V.dagKi, W.dagL]
  posK := by rw [dag_tensor, tensorHom_comp_tensorHom, ← V.posK, ← W.posK]

/-- The trivial representation, by the counit. -/
def unit : UqRep R q C where
  X := 𝟙_ C
  E := 0
  F := 0
  K := 𝟙 _
  Ki := 𝟙 _
  L := 0
  S := 𝟙 _
  K_Ki := Category.id_comp _
  Ki_K := Category.id_comp _
  KE := by simp
  KF := by simp
  EF := by simp
  qL := by simp
  KL := by simp
  LE := by simp
  LF := by simp
  dagE := by
    have h : dag (0 : 𝟙_ C ⟶ 𝟙_ C) = 0 := by
      have := dag_add (0 : 𝟙_ C ⟶ 𝟙_ C) 0
      rw [add_zero] at this
      exact (left_eq_add.1 this)
    rw [h, Limits.comp_zero]
  dagK := dag_id _
  dagL := by
    have := dag_add (0 : 𝟙_ C ⟶ 𝟙_ C) 0
    rw [add_zero] at this
    exact (left_eq_add.1 this)
  posK := by rw [dag_id, Category.id_comp]

/-! ### Intertwiners -/

/-- The intertwiners `V → W`: the morphisms commuting with `E`, `F`, `K` and `L`. -/
def intertwiners (V W : UqRep R q C) : AddSubgroup (V.X ⟶ W.X) where
  carrier := {f | V.E ≫ f = f ≫ W.E ∧ V.F ≫ f = f ≫ W.F ∧ V.K ≫ f = f ≫ W.K ∧
    V.L ≫ f = f ≫ W.L}
  add_mem' {f g} hf hg := by
    simp only [Set.mem_setOf_eq, Preadditive.comp_add, Preadditive.add_comp] at hf hg ⊢
    exact ⟨by rw [hf.1, hg.1], by rw [hf.2.1, hg.2.1], by rw [hf.2.2.1, hg.2.2.1],
      by rw [hf.2.2.2, hg.2.2.2]⟩
  zero_mem' := by simp
  neg_mem' {f} hf := by
    simp only [Set.mem_setOf_eq, Preadditive.comp_neg, Preadditive.neg_comp] at hf ⊢
    exact ⟨by rw [hf.1], by rw [hf.2.1], by rw [hf.2.2.1], by rw [hf.2.2.2]⟩

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem smul_mem {V W : UqRep R q C} (r : R) {f : V.X ⟶ W.X} (hf : f ∈ intertwiners V W) :
    r • f ∈ intertwiners V W := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [Linear.comp_smul, Linear.smul_comp]
  · rw [hf.1]
  · rw [hf.2.1]
  · rw [hf.2.2.1]
  · rw [hf.2.2.2]

instance (V W : UqRep R q C) : SMul R (intertwiners V W) := ⟨fun r f => ⟨r • f.1, smul_mem r f.2⟩⟩

variable {V W U : UqRep R q C}

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem Ki_comp {f : V.X ⟶ W.X} (hf : f ∈ intertwiners V W) : V.Ki ≫ f = f ≫ W.Ki := by
  calc V.Ki ≫ f = V.Ki ≫ f ≫ W.K ≫ W.Ki := by rw [W.K_Ki, Category.comp_id]
    _ = V.Ki ≫ V.K ≫ f ≫ W.Ki := by rw [← Category.assoc f, ← hf.2.2.1, Category.assoc]
    _ = f ≫ W.Ki := by rw [← Category.assoc, V.Ki_K, Category.id_comp]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem id_mem (V : UqRep R q C) : 𝟙 V.X ∈ intertwiners V V := by
  simp [intertwiners]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem comp_mem {f : V.X ⟶ W.X} {g : W.X ⟶ U.X} (hf : f ∈ intertwiners V W)
    (hg : g ∈ intertwiners W U) : f ≫ g ∈ intertwiners V U := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← Category.assoc, hf.1, Category.assoc, hg.1, Category.assoc]
  · rw [← Category.assoc, hf.2.1, Category.assoc, hg.2.1, Category.assoc]
  · rw [← Category.assoc, hf.2.2.1, Category.assoc, hg.2.2.1, Category.assoc]
  · rw [← Category.assoc, hf.2.2.2, Category.assoc, hg.2.2.2, Category.assoc]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem inv_mem {f : V.X ⟶ W.X} {g : W.X ⟶ V.X} (hf : f ∈ intertwiners V W) (hfg : f ≫ g = 𝟙 _)
    (hgf : g ≫ f = 𝟙 _) : g ∈ intertwiners W V := by
  have key : ∀ (a : V.X ⟶ V.X) (b : W.X ⟶ W.X), a ≫ f = f ≫ b → b ≫ g = g ≫ a := by
    intro a b h
    calc b ≫ g = g ≫ f ≫ b ≫ g := by rw [← Category.assoc g, hgf, Category.id_comp]
      _ = g ≫ a ≫ f ≫ g := by rw [← Category.assoc f, ← h, Category.assoc]
      _ = g ≫ a := by rw [hfg, Category.comp_id]
  exact ⟨key _ _ hf.1, key _ _ hf.2.1, key _ _ hf.2.2.1, key _ _ hf.2.2.2⟩

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem dag_mem {f : V.X ⟶ W.X} (hf : f ∈ intertwiners V W) : dag f ∈ intertwiners W V := by
  have hK : W.K ≫ dag f = dag f ≫ V.K := by
    rw [← W.dagK, ← V.dagK, ← dag_comp, ← dag_comp, hf.2.2.1]
  have hKi : W.Ki ≫ dag f = dag f ≫ V.Ki := by
    rw [← W.dagKi, ← V.dagKi, ← dag_comp, ← dag_comp, Ki_comp hf]
  refine ⟨?_, ?_, hK, ?_⟩
  · -- from the `F`-relation: `dag f ≫ E ≫ K⁻¹ = E ≫ K⁻¹ ≫ dag f`
    have h1 : dag f ≫ V.E ≫ V.Ki = W.E ≫ W.Ki ≫ dag f := by
      rw [← V.dagF, ← Category.assoc, ← W.dagF, ← dag_comp, ← dag_comp, hf.2.1]
    calc W.E ≫ dag f = W.E ≫ (dag f ≫ V.Ki) ≫ V.K := by
          rw [Category.assoc, V.Ki_K, Category.comp_id]
      _ = (W.E ≫ W.Ki ≫ dag f) ≫ V.K := by rw [← hKi]; simp only [Category.assoc]
      _ = dag f ≫ V.E := by rw [← h1]; simp only [Category.assoc, V.Ki_K, Category.comp_id]
  · have h1 : dag f ≫ V.K ≫ V.F = W.K ≫ W.F ≫ dag f := by
      rw [← V.dagE, ← Category.assoc, ← W.dagE, ← dag_comp, ← dag_comp, hf.1]
    calc W.F ≫ dag f = W.Ki ≫ W.K ≫ W.F ≫ dag f := by
          rw [← Category.assoc W.Ki, W.Ki_K, Category.id_comp]
      _ = W.Ki ≫ dag f ≫ V.K ≫ V.F := by rw [h1]
      _ = W.Ki ≫ W.K ≫ dag f ≫ V.F := by rw [← Category.assoc (dag f), ← hK, Category.assoc]
      _ = dag f ≫ V.F := by rw [← Category.assoc W.Ki, W.Ki_K, Category.id_comp]
  · rw [← W.dagL, ← V.dagL, ← dag_comp, ← dag_comp, hf.2.2.2]

/-- The tensor product of intertwiners is an intertwiner. -/
theorem tensor_mem {V W V' W' : UqRep R q C} {f : V.X ⟶ W.X} {g : V'.X ⟶ W'.X}
    (hf : f ∈ intertwiners V W) (hg : g ∈ intertwiners V' W') :
    f ⊗ₘ g ∈ intertwiners (V.tensor V') (W.tensor W') := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  simp only [tensor, Preadditive.add_comp, Preadditive.comp_add, tensorHom_comp_tensorHom,
    Category.id_comp, Category.comp_id, hf.1, hf.2.1, hf.2.2.1, hf.2.2.2, hg.1, hg.2.1, hg.2.2.1,
    hg.2.2.2, Ki_comp hf]

end UqRep

/-! ### The category -/

namespace UqRep

variable {R : Type*} [CommRing R] [StarRing R] {q : Rˣ} {C : Type u} [Category.{v} C]
  [Preadditive C] [Linear R C] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]
  [DaggerMonoidal R C]

instance : Category (UqRep R q C) where
  Hom V W := intertwiners V W
  id V := ⟨𝟙 V.X, id_mem V⟩
  comp f g := ⟨f.1 ≫ g.1, comp_mem f.2 g.2⟩

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
@[ext]
theorem hom_ext {V W : UqRep R q C} {f g : V ⟶ W} (h : f.1 = g.1) : f = g := Subtype.ext h

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
@[simp] theorem id_val (V : UqRep R q C) : (𝟙 V : V ⟶ V).1 = 𝟙 V.X := rfl

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
@[simp] theorem comp_val {V W U : UqRep R q C} (f : V ⟶ W) (g : W ⟶ U) :
    (f ≫ g).1 = f.1 ≫ g.1 := rfl

instance : Preadditive (UqRep R q C) where
  homGroup V W := inferInstanceAs (AddCommGroup (intertwiners V W))
  add_comp _ _ _ f f' g := Subtype.ext (Preadditive.add_comp _ _ _ f.1 f'.1 g.1)
  comp_add _ _ _ f g g' := Subtype.ext (Preadditive.comp_add _ _ _ f.1 g.1 g'.1)

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
@[simp] theorem add_val {V W : UqRep R q C} (f g : V ⟶ W) : (f + g).1 = f.1 + g.1 := rfl

instance (V W : UqRep R q C) : SMul R (V ⟶ W) := inferInstanceAs (SMul R (intertwiners V W))

instance : Linear R (UqRep R q C) where
  homModule V W :=
    Function.Injective.module R (M₂ := V ⟶ W) (intertwiners V W).subtype Subtype.val_injective
      fun _ _ => rfl
  smul_comp _ _ _ r f g := Subtype.ext (Linear.smul_comp _ _ _ r f.1 g.1)
  comp_smul _ _ _ f r g := Subtype.ext (Linear.comp_smul _ _ _ f.1 r g.1)

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
@[simp] theorem smul_val {V W : UqRep R q C} (r : R) (f : V ⟶ W) : (r • f).1 = r • f.1 := rfl

/-- The forgetful functor to `C`. -/
def forget : UqRep R q C ⥤ C where
  obj V := V.X
  map f := f.1

instance : (forget : UqRep R q C ⥤ C).Faithful where
  map_injective h := Subtype.ext h

/-- An intertwining isomorphism of `C`. -/
def isoOfMem {V W : UqRep R q C} (e : V.X ≅ W.X) (h : e.hom ∈ intertwiners V W) : V ≅ W where
  hom := ⟨e.hom, h⟩
  inv := ⟨e.inv, inv_mem h e.hom_inv_id e.inv_hom_id⟩
  hom_inv_id := Subtype.ext e.hom_inv_id
  inv_hom_id := Subtype.ext e.inv_hom_id

theorem associator_mem (V W U : UqRep R q C) :
    (α_ V.X W.X U.X).hom ∈ intertwiners ((V.tensor W).tensor U) (V.tensor (W.tensor U)) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  simp only [tensor, tensorHom_add_left, tensorHom_add_right, Preadditive.add_comp,
    Preadditive.comp_add, ← id_tensorHom_id, associator_naturality, add_assoc]

theorem leftUnitor_mem (V : UqRep R q C) :
    (λ_ V.X).hom ∈ intertwiners (unit.tensor V) V := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  simp only [tensor, unit, tensorHom_zero_left, zero_add, id_tensorHom,
    id_whiskerLeft, Category.assoc, Iso.inv_hom_id, Category.comp_id]

theorem rightUnitor_mem (V : UqRep R q C) :
    (ρ_ V.X).hom ∈ intertwiners (V.tensor unit) V := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  simp only [tensor, unit, tensorHom_zero_right, add_zero, tensorHom_id,
    whiskerRight_id, Category.assoc, Iso.inv_hom_id, Category.comp_id]

instance : MonoidalCategoryStruct (UqRep R q C) where
  tensorObj V W := V.tensor W
  whiskerLeft V _ _ f := ⟨V.X ◁ f.1, by rw [← id_tensorHom]; exact tensor_mem (id_mem V) f.2⟩
  whiskerRight f W := ⟨f.1 ▷ W.X, by rw [← tensorHom_id]; exact tensor_mem f.2 (id_mem W)⟩
  tensorHom f g := ⟨f.1 ⊗ₘ g.1, tensor_mem f.2 g.2⟩
  tensorUnit := unit
  associator V W U := isoOfMem (α_ V.X W.X U.X) (associator_mem V W U)
  leftUnitor V := isoOfMem (λ_ V.X) (leftUnitor_mem V)
  rightUnitor V := isoOfMem (ρ_ V.X) (rightUnitor_mem V)

@[simp] theorem tensorObj_X (V W : UqRep R q C) : (V ⊗ W).X = V.X ⊗ W.X := rfl

@[simp] theorem tensorUnit_X : (𝟙_ (UqRep R q C)).X = 𝟙_ C := rfl

instance : MonoidalCategory (UqRep R q C) :=
  Monoidal.induced forget
    { μIso := fun _ _ => Iso.refl _
      whiskerLeft_eq := fun _ _ _ _ => by
        dsimp [forget]; simp only [Category.comp_id]; exact (Category.id_comp _).symm
      whiskerRight_eq := fun _ _ => by
        dsimp [forget]; simp only [Category.comp_id]; exact (Category.id_comp _).symm
      tensorHom_eq := fun _ _ => by
        dsimp [forget]; simp only [Category.comp_id]; exact (Category.id_comp _).symm
      εIso := Iso.refl _
      associator_eq := fun V W U => by
        change (α_ V.X W.X U.X).hom = _
        simp [forget]
      leftUnitor_eq := fun V => by
        change (λ_ V.X).hom = _
        simp [forget]
      rightUnitor_eq := fun V => by
        change (ρ_ V.X).hom = _
        simp [forget] }

section ValLemmas

variable {V W V' W' : UqRep R q C}

@[simp] theorem whiskerLeft_val (U : UqRep R q C) (f : V ⟶ W) : (U ◁ f).1 = U.X ◁ f.1 := rfl
@[simp] theorem whiskerRight_val (f : V ⟶ W) (U : UqRep R q C) : (f ▷ U).1 = f.1 ▷ U.X := rfl
@[simp] theorem tensorHom_val (f : V ⟶ W) (g : V' ⟶ W') : (f ⊗ₘ g).1 = f.1 ⊗ₘ g.1 := rfl
@[simp] theorem associator_hom_val (V W U : UqRep R q C) :
    (α_ V W U).hom.1 = (α_ V.X W.X U.X).hom := rfl
@[simp] theorem associator_inv_val (V W U : UqRep R q C) :
    (α_ V W U).inv.1 = (α_ V.X W.X U.X).inv := rfl
@[simp] theorem leftUnitor_hom_val (V : UqRep R q C) : (λ_ V).hom.1 = (λ_ V.X).hom := rfl
@[simp] theorem leftUnitor_inv_val (V : UqRep R q C) : (λ_ V).inv.1 = (λ_ V.X).inv := rfl
@[simp] theorem rightUnitor_hom_val (V : UqRep R q C) : (ρ_ V).hom.1 = (ρ_ V.X).hom := rfl
@[simp] theorem rightUnitor_inv_val (V : UqRep R q C) : (ρ_ V).inv.1 = (ρ_ V.X).inv := rfl
omit [MonoidalPreadditive C] [MonoidalLinear R C] in
@[simp] theorem zero_val : (0 : V ⟶ W).1 = 0 := rfl

end ValLemmas

instance : MonoidalPreadditive (UqRep R q C) where
  whiskerLeft_zero := hom_ext (by simp)
  zero_whiskerRight := hom_ext (by simp)
  whiskerLeft_add _ _ := hom_ext (by simp)
  add_whiskerRight _ _ := hom_ext (by simp)

instance : MonoidalLinear R (UqRep R q C) where
  whiskerLeft_smul _ _ _ _ _ := hom_ext (by simp)
  smul_whiskerRight _ _ _ _ _ := hom_ext (by simp)

/-- The category of representations is a dagger tensor category: the adjoint of an
intertwiner intertwines. -/
instance : DaggerMonoidal R (UqRep R q C) where
  dag f := ⟨dag f.1, dag_mem f.2⟩
  dag_id V := hom_ext (DaggerMonoidal.dag_id V.X)
  dag_comp f g := hom_ext (DaggerMonoidal.dag_comp f.1 g.1)
  dag_dag f := hom_ext (DaggerMonoidal.dag_dag f.1)
  dag_add f g := hom_ext (DaggerMonoidal.dag_add f.1 g.1)
  dag_smul r f := hom_ext (DaggerMonoidal.dag_smul r f.1)
  dag_tensor f g := hom_ext (DaggerMonoidal.dag_tensor f.1 g.1)
  dag_associator V W U := hom_ext (DaggerMonoidal.dag_associator V.X W.X U.X)
  dag_leftUnitor V := hom_ext (DaggerMonoidal.dag_leftUnitor V.X)
  dag_rightUnitor V := hom_ext (DaggerMonoidal.dag_rightUnitor V.X)

@[simp] theorem dag_val {V W : UqRep R q C} (f : V ⟶ W) : (dag f).1 = dag f.1 := rfl

/-- If every endomorphism of the unit of `C` is a scalar, so is every endomorphism of the trivial
representation: the unit of `UqRep R q C` is simple whenever that of `C` is. -/
theorem end_unit_eq_smul (hone : ∀ f : 𝟙_ C ⟶ 𝟙_ C, ∃ r : R, f = r • 𝟙 (𝟙_ C))
    (f : 𝟙_ (UqRep R q C) ⟶ 𝟙_ (UqRep R q C)) : ∃ r : R, f = r • 𝟙 (𝟙_ (UqRep R q C)) := by
  obtain ⟨r, hr⟩ := hone f.1
  exact ⟨r, hom_ext (by simpa using hr)⟩

end UqRep

end QOU.OperatorAlgebra
