/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.Algebra.MonoidAlgebra.Module
import Mathlib.Algebra.FreeMonoid.Basic
import Mathlib.LinearAlgebra.Finsupp.Supported

/-!
# Linear monoidal categories by generators and relations: the syntax

The objects are the words in an alphabet `A`. A morphism is a combination of strings of layers; a
layer is a generator with some strands on its left and on its right.
-/

set_option autoImplicit false

namespace MathlibExt.PresentedMonoidal

/-- The generators of a strict monoidal category whose objects are the words in the letters `A`. -/
structure Signature (A : Type*) where
  /-- The generating morphisms. -/
  Gen : Type*
  /-- The source of a generator. -/
  src : Gen → List A
  /-- The target of a generator. -/
  tgt : Gen → List A

variable {A : Type*} {σ : Signature A}

/-- A **layer**: the generator `g` with the strands `l` to its left and `r` to its right. -/
@[ext]
structure Step (σ : Signature A) where
  /-- Strands to the left of the generator. -/
  l : List A
  /-- The generator. -/
  g : σ.Gen
  /-- Strands to the right of the generator. -/
  r : List A

namespace Step

/-- Source of a layer. -/
def src (s : Step σ) : List A := s.l ++ (σ.src s.g ++ s.r)

/-- Target of a layer. -/
def tgt (s : Step σ) : List A := s.l ++ (σ.tgt s.g ++ s.r)

/-- Whisker a layer by `a` on the left and `b` on the right. -/
def whisk (a b : List A) (s : Step σ) : Step σ := ⟨a ++ s.l, s.g, s.r ++ b⟩

@[simp] theorem whisk_l (a b : List A) (s : Step σ) : (s.whisk a b).l = a ++ s.l := rfl
@[simp] theorem whisk_g (a b : List A) (s : Step σ) : (s.whisk a b).g = s.g := rfl
@[simp] theorem whisk_r (a b : List A) (s : Step σ) : (s.whisk a b).r = s.r ++ b := rfl

theorem whisk_src (a b : List A) (s : Step σ) : (s.whisk a b).src = a ++ (s.src ++ b) := by
  simp [src, whisk]

theorem whisk_tgt (a b : List A) (s : Step σ) : (s.whisk a b).tgt = a ++ (s.tgt ++ b) := by
  simp [tgt, whisk]

@[simp] theorem whisk_nil (s : Step σ) : s.whisk [] [] = s := by
  ext <;> simp [whisk]

theorem whisk_whisk (a b c d : List A) (s : Step σ) :
    (s.whisk a b).whisk c d = s.whisk (c ++ a) (b ++ d) := by
  ext <;> simp [whisk]

theorem whisk_comp (a b c d : List A) :
    Step.whisk (σ := σ) c d ∘ Step.whisk a b = Step.whisk (c ++ a) (b ++ d) :=
  funext (whisk_whisk a b c d)

end Step

/-- `Valid x π y`: the list of layers `π` is a composable string from `x` to `y`. -/
def Valid : List A → List (Step σ) → List A → Prop
  | x, [], y => x = y
  | x, s :: π, y => x = s.src ∧ Valid s.tgt π y

@[simp] theorem valid_nil (x y : List A) : Valid (σ := σ) x [] y ↔ x = y := Iff.rfl

@[simp] theorem valid_cons (x y : List A) (s : Step σ) (π : List (Step σ)) :
    Valid x (s :: π) y ↔ x = s.src ∧ Valid s.tgt π y := Iff.rfl

theorem valid_refl (x : List A) : Valid (σ := σ) x [] x := rfl

/-- The target of a valid string is determined by its source. -/
theorem Valid.unique {x y y' : List A} : ∀ {π : List (Step σ)}, Valid x π y → Valid x π y' → y = y'
  | [], h, h' => h.symm.trans h'
  | _ :: _, h, h' => Valid.unique h.2 h'.2

/-- The source of a valid string is determined by its target. -/
theorem Valid.unique_left {x x' y : List A} :
    ∀ {π : List (Step σ)}, Valid x π y → Valid x' π y → x = x'
  | [], h, h' => h.trans h'.symm
  | _ :: _, h, h' => h.1.trans h'.1.symm

theorem Valid.append {x y z : List A} :
    ∀ {π π' : List (Step σ)}, Valid x π y → Valid y π' z → Valid x (π ++ π') z
  | [], _, h, h' => by subst h; exact h'
  | _ :: _, _, h, h' => ⟨h.1, Valid.append h.2 h'⟩

theorem valid_append {x z : List A} :
    ∀ {π π' : List (Step σ)}, Valid x (π ++ π') z ↔ ∃ y, Valid x π y ∧ Valid y π' z
  | [], _ => ⟨fun h => ⟨x, rfl, h⟩, fun ⟨_, h, h'⟩ => by subst h; exact h'⟩
  | s :: π, π' => by
      simp only [List.cons_append, valid_cons]
      rw [valid_append]
      constructor
      · rintro ⟨h1, y, h2, h3⟩; exact ⟨y, ⟨h1, h2⟩, h3⟩
      · rintro ⟨y, ⟨h1, h2⟩, h3⟩; exact ⟨h1, y, h2, h3⟩

/-- Whiskering preserves validity. -/
theorem Valid.whisk (a b : List A) {x y : List A} :
    ∀ {π : List (Step σ)}, Valid x π y → Valid (a ++ (x ++ b)) (π.map (Step.whisk a b)) 
      (a ++ (y ++ b))
  | [], h => by subst h; rfl
  | s :: _, h => ⟨by rw [h.1, Step.whisk_src], by
      have := Valid.whisk a b h.2
      rwa [← Step.whisk_tgt] at this⟩

/-! ## The path algebra -/

variable (R : Type*) [CommRing R]

/-- The **path algebra**: formal `R`-linear combinations of lists of layers, multiplied by
concatenation (composition in diagrammatic order). -/
abbrev PA (σ : Signature A) := MonoidAlgebra R (FreeMonoid (Step σ))

variable {R}

/-- The basis element of `PA R σ` attached to a list of layers. -/
noncomputable def pth (π : List (Step σ)) : PA R σ := MonoidAlgebra.single (FreeMonoid.ofList π) 1

theorem pth_mul (π π' : List (Step σ)) : (pth π : PA R σ) * pth π' = pth (π ++ π') := by
  simp [pth, MonoidAlgebra.single_mul_single, FreeMonoid.ofList_append]

theorem pth_nil : (pth [] : PA R σ) = 1 := rfl

variable (R)

/-- The `R`-submodule of `PA R σ` supported on valid strings from `x` to `y`: the hom-module
`x ⟶ y` of the free linear monoidal category on the four generators. -/
noncomputable def supp (σ : Signature A) (x y : List A) : Submodule R (PA R σ) :=
  MonoidAlgebra.supported R R {m : FreeMonoid (Step σ) | Valid x (FreeMonoid.toList m) y}

variable {R}

theorem pth_mem_supp {x y : List A} {π : List (Step σ)} (h : Valid x π y) :
    (pth π : PA R σ) ∈ supp R σ x y :=
  Finsupp.single_mem_supported R _ h

/-- Whiskering on the path algebra, by `a` on the left and `b` on the right. -/
noncomputable def whiskA (a b : List A) : PA R σ →ₗ[R] PA R σ :=
  MonoidAlgebra.mapDomainLinearMap R R (FreeMonoid.map (Step.whisk a b))

theorem whiskA_single (a b : List A) (m : FreeMonoid (Step σ)) (r : R) :
    whiskA a b (MonoidAlgebra.single m r : PA R σ) =
      MonoidAlgebra.single (FreeMonoid.ofList (m.toList.map (Step.whisk a b))) r :=
  MonoidAlgebra.mapDomainLinearMap_single _ _ _

theorem whiskA_pth (a b : List A) (π : List (Step σ)) :
    whiskA a b (pth π : PA R σ) = pth (π.map (Step.whisk a b)) :=
  whiskA_single a b _ 1

theorem whiskA_mul (a b : List A) (f g : PA R σ) :
    whiskA a b (f * g) = whiskA a b f * whiskA a b g :=
  MonoidAlgebra.mapDomain_mul (FreeMonoid.map (Step.whisk a b)) f g

theorem whiskA_one (a b : List A) : whiskA a b (1 : PA R σ) = 1 := by
  rw [← pth_nil, whiskA_pth]; rfl

theorem whiskA_whiskA (a b c d : List A) (f : PA R σ) :
    whiskA c d (whiskA a b f) = whiskA (c ++ a) (b ++ d) f := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, map_add, map_add, hf, hg]
  | single m r =>
      rw [whiskA_single, whiskA_single, whiskA_single]
      congr 1
      simp [List.map_map, Step.whisk_comp]

theorem whiskA_nil (f : PA R σ) : whiskA [] [] f = f := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, hf, hg]
  | single m r =>
      rw [whiskA_single, show Step.whisk [] [] = id from funext Step.whisk_nil, List.map_id]
      rfl

/-- Whiskering maps `supp x y` into `supp (a ++ (x ++ b)) (a ++ (y ++ b))`. -/
theorem whiskA_mem_supp (a b : List A) {x y : List A} {f : PA R σ} (hf : f ∈ supp R σ x y) :
    whiskA a b f ∈ supp R σ (a ++ (x ++ b)) (a ++ (y ++ b)) := by
  rw [supp, MonoidAlgebra.mem_supported] at hf
  rw [← MonoidAlgebra.sum_coeff_single f, Finsupp.sum, map_sum]
  refine Submodule.sum_mem _ fun m hm => ?_
  rw [whiskA_single]
  exact Finsupp.single_mem_supported R _ (Valid.whisk a b (hf hm))

/-! ## Relations -/

/-- Linear relations between combinations of strings of layers, one for each index in `Rel`. -/
structure Relations (R : Type*) [CommRing R] (σ : Signature A) where
  /-- The index of a relation. -/
  Rel : Type*
  /-- The source of a relation. -/
  src : Rel → List A
  /-- The target of a relation. -/
  tgt : Rel → List A
  /-- The left-hand side. -/
  lhs : Rel → PA R σ
  /-- The right-hand side. -/
  rhs : Rel → PA R σ
  lhs_mem : ∀ ρ, lhs ρ ∈ supp R σ (src ρ) (tgt ρ)
  rhs_mem : ∀ ρ, rhs ρ ∈ supp R σ (src ρ) (tgt ρ)

/-- The given relations, and the interchange law for two generators with the strands `m` between
them, which makes the free category on layers a monoidal category. -/
inductive Relator (P : Relations R σ)
  /-- A given relation. -/
  | given (ρ : P.Rel)
  /-- The interchange law. -/
  | ichg (g g' : σ.Gen) (m : List A)

namespace Relator

variable {P : Relations R σ}

/-- The source of a relation. -/
def src : Relator P → List A
  | given ρ => P.src ρ
  | ichg g g' m => σ.src g ++ (m ++ σ.src g')

/-- The target of a relation. -/
def tgt : Relator P → List A
  | given ρ => P.tgt ρ
  | ichg g g' m => σ.tgt g ++ (m ++ σ.tgt g')

/-- The left-hand side of a relation. -/
noncomputable def lhs : Relator P → PA R σ
  | given ρ => P.lhs ρ
  | ichg g g' m => pth [⟨[], g, m ++ σ.src g'⟩, ⟨σ.tgt g ++ m, g', []⟩]

/-- The right-hand side of a relation. -/
noncomputable def rhs : Relator P → PA R σ
  | given ρ => P.rhs ρ
  | ichg g g' m => pth [⟨σ.src g ++ m, g', []⟩, ⟨[], g, m ++ σ.tgt g'⟩]

/-- The difference of the two sides. -/
noncomputable def rel (ρ : Relator P) : PA R σ := ρ.lhs - ρ.rhs

theorem lhs_mem : ∀ ρ : Relator P, ρ.lhs ∈ supp R σ ρ.src ρ.tgt
  | given ρ => P.lhs_mem ρ
  | ichg _ _ _ => pth_mem_supp (by simp [Step.src, Step.tgt, src, tgt])

theorem rhs_mem : ∀ ρ : Relator P, ρ.rhs ∈ supp R σ ρ.src ρ.tgt
  | given ρ => P.rhs_mem ρ
  | ichg _ _ _ => pth_mem_supp (by simp [Step.src, Step.tgt, src, tgt])

theorem rel_mem (ρ : Relator P) : ρ.rel ∈ supp R σ ρ.src ρ.tgt :=
  Submodule.sub_mem _ ρ.lhs_mem ρ.rhs_mem

end Relator

end MathlibExt.PresentedMonoidal
