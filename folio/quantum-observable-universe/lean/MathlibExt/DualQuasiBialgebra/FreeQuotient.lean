import MathlibExt.DualQuasiBialgebra.GroupAlgebra
import Mathlib.Algebra.Free
import Mathlib.Algebra.Group.WithOne.Basic
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# Algebras given by generators and relations, without associativity

`Free R X` is the free unital algebra on `X` over a commutative ring `R`, with no associativity. A set
`F` of relations generates a two-sided ideal, and `Presented R F` is the quotient. Linear maps that
respect products and units (`IsAlg`) out of it are determined by the values on `X`, and every
assignment that satisfies the relations extends.
-/

set_option autoImplicit false

open TensorProduct

namespace DualQuasiBialgebra

section IsAlg

variable {R A B C D : Type*} [CommRing R] [NonAssocRing A] [Module R A] [NonAssocRing B] [Module R B]
  [NonAssocRing C] [Module R C] [NonAssocRing D] [Module R D]

/-- A linear map that respects products and units. -/
structure IsAlg (f : A →ₗ[R] B) : Prop where
  map_one : f 1 = 1
  map_mul : ∀ a b, f (a * b) = f a * f b

theorem IsAlg.id : IsAlg (LinearMap.id : A →ₗ[R] A) := ⟨rfl, fun _ _ => rfl⟩

theorem IsAlg.comp {g : B →ₗ[R] C} {f : A →ₗ[R] B} (hg : IsAlg g) (hf : IsAlg f) :
    IsAlg (g ∘ₗ f) :=
  ⟨by rw [LinearMap.comp_apply, hf.map_one, hg.map_one],
    fun a b => by simp only [LinearMap.comp_apply, hf.map_mul, hg.map_mul]⟩

variable [SMulCommClass R A A] [IsScalarTower R A A] [SMulCommClass R B B] [IsScalarTower R B B]
  [SMulCommClass R C C] [IsScalarTower R C C] [SMulCommClass R D D] [IsScalarTower R D D]

theorem IsAlg.tmap {f : A →ₗ[R] B} {g : C →ₗ[R] D} (hf : IsAlg f) (hg : IsAlg g) :
    IsAlg (TensorProduct.map f g) := by
  refine ⟨?_, fun x y => ?_⟩
  · rw [Algebra.TensorProduct.one_def, TensorProduct.map_tmul, hf.map_one, hg.map_one]
    rfl
  · induction x with
    | zero => simp
    | add a b ha hb => simp only [add_mul, map_add, ha, hb]
    | tmul a c =>
      induction y with
      | zero => simp
      | add a b ha hb => simp only [mul_add, map_add, ha, hb]
      | tmul a' c' =>
        simp only [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.map_tmul, hf.map_mul,
          hg.map_mul]

theorem isAlg_assoc : IsAlg (R := R) (A := (A ⊗[R] B) ⊗[R] C) (B := A ⊗[R] (B ⊗[R] C))
    (TensorProduct.assoc R A B C).toLinearMap := by
  refine ⟨rfl, fun x y => ?_⟩
  induction x with
  | zero => simp
  | add a b ha hb => simp only [add_mul, map_add, ha, hb]
  | tmul u c =>
    induction u with
    | zero => simp
    | add a b ha hb => simp only [TensorProduct.add_tmul, add_mul, map_add, ha, hb]
    | tmul a b =>
      induction y with
      | zero => simp
      | add a b ha hb => simp only [mul_add, map_add, ha, hb]
      | tmul u c' =>
        induction u with
        | zero => simp
        | add a b ha hb => simp only [TensorProduct.add_tmul, mul_add, map_add, ha, hb]
        | tmul a' b' =>
          change TensorProduct.assoc R A B C (((a ⊗ₜ b) ⊗ₜ c) * ((a' ⊗ₜ b') ⊗ₜ c')) =
            (a ⊗ₜ (b ⊗ₜ c)) * (a' ⊗ₜ (b' ⊗ₜ c'))
          simp only [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.assoc_tmul]

end IsAlg

/-- The free unital magma on `X`: the bracketed words. -/
abbrev Word (X : Type*) := WithOne (FreeMagma X)

/-- The free unital algebra on `X`, not associative. -/
abbrev Free (R X : Type*) [CommRing R] := MonoidAlgebra R (Word X)

section Free

variable {R X B : Type*} [CommRing R] [NonAssocRing B] [Module R B]

/-- A generator, as a word. -/
def Word.gen (x : X) : Word X := ((FreeMagma.of x : FreeMagma X) : Word X)

theorem Word.induction {p : Word X → Prop} (w : Word X) (one : p 1) (gen : ∀ x, p (Word.gen x))
    (mul : ∀ u v, p u → p v → p (u * v)) : p w := by
  refine WithOne.cases_on w one fun w => ?_
  induction w using FreeMagma.recOnMul with
  | ih1 x => exact gen x
  | ih2 u v hu hv => exact mul _ _ hu hv

/-- The value of a word. -/
def Word.eval {M : Type*} [MulOneClass M] (f : X → M) : Word X →* M :=
  WithOne.lift (FreeMagma.lift f)

@[simp] theorem Word.eval_gen {M : Type*} [MulOneClass M] (f : X → M) (x : X) :
    Word.eval f (Word.gen x) = f x := rfl

theorem δ_mul (u v : Word X) : δ R u * δ R v = δ R (u * v) := by
  simp [δ, MonoidAlgebra.single_mul_single]

theorem δ_one : δ R (1 : Word X) = 1 := rfl

/-- The algebra map out of the free algebra with given values on `X`. -/
noncomputable def freeLift (f : X → B) : Free R X →ₗ[R] B :=
  Finsupp.linearCombination R (Word.eval f)

theorem freeLift_δ (f : X → B) (w : Word X) : freeLift (R := R) f (δ R w) = Word.eval f w :=
  linearCombination_δ _ w

variable [SMulCommClass R B B] [IsScalarTower R B B]

theorem isAlg_freeLift (f : X → B) : IsAlg (freeLift (R := R) f) := by
  refine ⟨(freeLift_δ f 1).trans (map_one _), ?_⟩
  have h : (freeLift f) ∘ₗ LinearMap.mul' R (Free R X) =
      LinearMap.mul' R B ∘ₗ TensorProduct.map (freeLift f) (freeLift f) :=
    δ_ext_right fun u => δ_ext fun v => by
      change freeLift f (δ R u * δ R v) = freeLift f (δ R u) * freeLift f (δ R v)
      rw [δ_mul, freeLift_δ, freeLift_δ, freeLift_δ, map_mul]
  exact fun a b => LinearMap.congr_fun h (a ⊗ₜ b)

omit [SMulCommClass R B B] [IsScalarTower R B B] in
theorem free_ext {f g : Free R X →ₗ[R] B} (hf : IsAlg f) (hg : IsAlg g)
    (h : ∀ x, f (δ R (Word.gen x)) = g (δ R (Word.gen x))) : f = g := by
  refine δ_ext fun w => ?_
  induction w using Word.induction with
  | one => rw [δ_one, hf.map_one, hg.map_one]
  | gen x => exact h x
  | mul u v hu hv => rw [← δ_mul, hf.map_mul, hg.map_mul, hu, hv]

end Free

/-! ### Relations -/

section Presented

variable {R X : Type*} [CommRing R]

/-- The two-sided ideal generated by `F`. -/
def ideal (F : Set (Free R X)) : Submodule R (Free R X) :=
  sInf {J | F ⊆ J ∧ ∀ x y, y ∈ J → x * y ∈ J ∧ y * x ∈ J}

theorem subset_ideal (F : Set (Free R X)) {x : Free R X} (hx : x ∈ F) : x ∈ ideal F :=
  Submodule.mem_sInf.2 fun _ hJ => hJ.1 hx

theorem ideal_mul_left (F : Set (Free R X)) (x : Free R X) {y : Free R X} (hy : y ∈ ideal F) :
    x * y ∈ ideal F :=
  Submodule.mem_sInf.2 fun J hJ => (hJ.2 x y (Submodule.mem_sInf.1 hy J hJ)).1

theorem ideal_mul_right (F : Set (Free R X)) (x : Free R X) {y : Free R X} (hy : y ∈ ideal F) :
    y * x ∈ ideal F :=
  Submodule.mem_sInf.2 fun J hJ => (hJ.2 x y (Submodule.mem_sInf.1 hy J hJ)).2

/-- The algebra with generators `X` and relations `F`. -/
def Presented (F : Set (Free R X)) := Free R X ⧸ ideal F

namespace Presented

variable (F : Set (Free R X))

noncomputable instance : AddCommGroup (Presented F) := inferInstanceAs (AddCommGroup (_ ⧸ ideal F))
noncomputable instance : Module R (Presented F) := inferInstanceAs (Module R (_ ⧸ ideal F))

/-- The quotient map. -/
noncomputable def mk : Free R X →ₗ[R] Presented F := (ideal F).mkQ

variable {F}

theorem mk_surjective : Function.Surjective (mk F) := (ideal F).mkQ_surjective

theorem mk_eq_zero {x : Free R X} : mk F x = 0 ↔ x ∈ ideal F := Submodule.Quotient.mk_eq_zero _

theorem mk_eq {x y : Free R X} : mk F x = mk F y ↔ x - y ∈ ideal F := Submodule.Quotient.eq _

noncomputable instance : Mul (Presented F) :=
  ⟨Quotient.map₂ (· * ·) fun a b hab c d hcd => by
    have h1 := (Submodule.quotientRel_def _).1 hab
    have h2 := (Submodule.quotientRel_def _).1 hcd
    refine (Submodule.quotientRel_def _).2 ?_
    have : a * c - b * d = (a - b) * c + b * (c - d) := by rw [sub_mul, mul_sub]; abel
    rw [this]
    exact add_mem (ideal_mul_right F c h1) (ideal_mul_left F b h2)⟩

noncomputable instance : One (Presented F) := ⟨mk F 1⟩

theorem mk_mul (x y : Free R X) : mk F (x * y) = mk F x * mk F y := rfl
theorem mk_one : mk F 1 = 1 := rfl

noncomputable instance : NonAssocRing (Presented F) where
  __ := inferInstanceAs (AddCommGroup (Presented F))
  left_distrib a b c := by
    obtain ⟨a, rfl⟩ := mk_surjective a
    obtain ⟨b, rfl⟩ := mk_surjective b
    obtain ⟨c, rfl⟩ := mk_surjective c
    rw [← map_add, ← mk_mul, mul_add, map_add, mk_mul, mk_mul]
  right_distrib a b c := by
    obtain ⟨a, rfl⟩ := mk_surjective a
    obtain ⟨b, rfl⟩ := mk_surjective b
    obtain ⟨c, rfl⟩ := mk_surjective c
    rw [← map_add, ← mk_mul, add_mul, map_add, mk_mul, mk_mul]
  zero_mul a := by
    obtain ⟨a, rfl⟩ := mk_surjective a
    rw [← map_zero (mk F), ← mk_mul, zero_mul]
  mul_zero a := by
    obtain ⟨a, rfl⟩ := mk_surjective a
    rw [← map_zero (mk F), ← mk_mul, mul_zero]
  one_mul a := by
    obtain ⟨a, rfl⟩ := mk_surjective a
    rw [← mk_one, ← mk_mul, _root_.one_mul]
  mul_one a := by
    obtain ⟨a, rfl⟩ := mk_surjective a
    rw [← mk_one, ← mk_mul, _root_.mul_one]

instance : IsScalarTower R (Presented F) (Presented F) := ⟨fun r a b => by
  obtain ⟨a, rfl⟩ := mk_surjective a
  obtain ⟨b, rfl⟩ := mk_surjective b
  rw [smul_eq_mul, smul_eq_mul, ← map_smul, ← mk_mul, ← mk_mul, smul_mul_assoc, map_smul]⟩

instance : SMulCommClass R (Presented F) (Presented F) := ⟨fun r a b => by
  obtain ⟨a, rfl⟩ := mk_surjective a
  obtain ⟨b, rfl⟩ := mk_surjective b
  rw [smul_eq_mul, smul_eq_mul, ← map_smul, ← mk_mul, ← mk_mul, mul_smul_comm, map_smul]⟩

theorem isAlg_mk : IsAlg (mk F) := ⟨rfl, fun _ _ => rfl⟩

variable (F) in
/-- A word, in the presented algebra. -/
noncomputable def word (w : Word X) : Presented F := mk F (δ R w)

variable (F) in
/-- A generator. -/
noncomputable def gen (x : X) : Presented F := word F (Word.gen x)

theorem word_one : word F 1 = 1 := rfl

theorem word_mul (u v : Word X) : word F (u * v) = word F u * word F v := by
  rw [word, ← δ_mul, mk_mul]; rfl

theorem linear_ext {M : Type*} [AddCommGroup M] [Module R M] {f g : Presented F →ₗ[R] M}
    (h : ∀ w, f (word F w) = g (word F w)) : f = g := by
  have h' : f ∘ₗ mk F = g ∘ₗ mk F := δ_ext h
  ext a
  obtain ⟨a, rfl⟩ := mk_surjective a
  exact LinearMap.congr_fun h' a

theorem relation {x : Free R X} (hx : x ∈ F) : mk F x = 0 := mk_eq_zero.2 (subset_ideal F hx)

variable {B : Type*} [NonAssocRing B] [Module R B]

theorem alg_ext {f g : Presented F →ₗ[R] B} (hf : IsAlg f) (hg : IsAlg g)
    (h : ∀ x, f (gen F x) = g (gen F x)) : f = g := by
  have h' : f ∘ₗ mk F = g ∘ₗ mk F := free_ext (hf.comp isAlg_mk) (hg.comp isAlg_mk) h
  ext a
  obtain ⟨a, rfl⟩ := mk_surjective a
  exact LinearMap.congr_fun h' a

theorem ideal_le_ker {f : Free R X →ₗ[R] B} (hf : IsAlg f) (h : ∀ x ∈ F, f x = 0) {x : Free R X}
    (hx : x ∈ ideal F) : f x = 0 :=
  Submodule.mem_sInf.1 hx (LinearMap.ker f) ⟨h, fun x y hy => by
    rw [LinearMap.mem_ker] at hy
    rw [LinearMap.mem_ker, LinearMap.mem_ker, hf.map_mul, hf.map_mul, hy, mul_zero, zero_mul]
    exact ⟨rfl, rfl⟩⟩

/-- An algebra map on the free algebra that kills the relations descends. -/
noncomputable def desc (f : Free R X →ₗ[R] B) (hf : IsAlg f) (h : ∀ x ∈ F, f x = 0) :
    Presented F →ₗ[R] B :=
  (ideal F).liftQ f fun _ hx => ideal_le_ker hf h hx

theorem desc_mk (f : Free R X →ₗ[R] B) (hf : IsAlg f) (h : ∀ x ∈ F, f x = 0) (x : Free R X) :
    desc f hf h (mk F x) = f x := rfl

theorem isAlg_desc (f : Free R X →ₗ[R] B) (hf : IsAlg f) (h : ∀ x ∈ F, f x = 0) :
    IsAlg (desc f hf h) :=
  ⟨hf.map_one, fun a b => by
    obtain ⟨a, rfl⟩ := mk_surjective a
    obtain ⟨b, rfl⟩ := mk_surjective b
    rw [← mk_mul, desc_mk, desc_mk, desc_mk, hf.map_mul]⟩

end Presented

end Presented

end DualQuasiBialgebra
