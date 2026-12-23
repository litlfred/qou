import MathlibExt.KLR.LevelOne
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Data.Multiset.Fintype
import Mathlib.Data.Fintype.List

/-!
# The level-one cyclotomic KLR algebra of type `A_∞` by generators and relations

`LevelOneKLRAlgebra k α` is the algebra over the commutative ring `k` with generators `e(i)`,
`y_r`, `ψ_r` and the relations of `LevelOneKLR`, for the words `i` with the letters `α`; its unit is
the sum of the `e(i)`. `LevelOneKLRAlgebra.system` says that the relations hold in it, and
`LevelOneKLRAlgebra.lift` that it is universal for them.
-/

set_option autoImplicit false

namespace MathlibExt.KLR

/-- The generators. -/
inductive Gen
  /-- idempotents -/
  | e (i : List ℤ)
  /-- dots -/
  | y (r : ℕ)
  /-- crossings -/
  | ψ (r : ℕ)

/-- A family that satisfies the relations for the words with the letters `α`: words with other
letters give `0`, as do dots and crossings outside the word, and the idempotents add up to `1`. -/
structure BlockKLR (A : Type*) [Ring A] (α : Multiset ℤ) extends LevelOneKLR A where
  e_block : ∀ i : List ℤ, (i : Multiset ℤ) ≠ α → e i = 0
  y_out : ∀ r, Multiset.card α ≤ r → y r = 0
  ψ_out : ∀ r, Multiset.card α ≤ r + 1 → ψ r = 0
  sum_e : ∑ i ∈ α.lists.toFinset, e i = 1

namespace LevelOneKLRAlgebra

variable (k : Type*) [CommRing k]

/-- The generator `e(i)` of the free algebra. -/
abbrev E (i : List ℤ) : FreeAlgebra k Gen := FreeAlgebra.ι k (.e i)

/-- The generator `y_r` of the free algebra. -/
abbrev Y (r : ℕ) : FreeAlgebra k Gen := FreeAlgebra.ι k (.y r)

/-- The generator `ψ_r` of the free algebra. -/
abbrev P (r : ℕ) : FreeAlgebra k Gen := FreeAlgebra.ι k (.ψ r)

/-- The relations. -/
inductive Rel (α : Multiset ℤ) : FreeAlgebra k Gen → FreeAlgebra k Gen → Prop
  | e_mul_self (i : List ℤ) :
      Rel α (E k i * E k i)
        (E k i)
  | e_mul_ne (i : List ℤ) (j : List ℤ) (h0 : i ≠ j) :
      Rel α (E k i * E k j)
        (0)
  | y_comm (r : ℕ) (s : ℕ) :
      Rel α (Y k r * Y k s)
        (Y k s * Y k r)
  | y_e (r : ℕ) (i : List ℤ) :
      Rel α (Y k r * E k i)
        (E k i * Y k r)
  | ψ_e (u : List ℤ) (x : ℤ) (z : ℤ) (v : List ℤ) :
      Rel α (P k u.length * E k (u ++ x :: z :: v))
        (E k (u ++ z :: x :: v) * P k u.length)
  | ψ_y_far (r : ℕ) (s : ℕ) (h0 : s ≠ r) (h1 : s ≠ r + 1) :
      Rel α (P k r * Y k s)
        (Y k s * P k r)
  | ψ_ψ_far (r : ℕ) (s : ℕ) (h0 : r + 1 < s) :
      Rel α (P k r * P k s)
        (P k s * P k r)
  | ψ_y_ne (u : List ℤ) (x : ℤ) (z : ℤ) (v : List ℤ) (h0 : x ≠ z) :
      Rel α (P k u.length * Y k (u.length + 1) * E k (u ++ x :: z :: v))
        (Y k u.length * P k u.length * E k (u ++ x :: z :: v))
  | ψ_y_eq (u : List ℤ) (x : ℤ) (v : List ℤ) :
      Rel α (P k u.length * Y k (u.length + 1) * E k (u ++ x :: x :: v))
        ((Y k u.length * P k u.length + 1) * E k (u ++ x :: x :: v))
  | y_ψ_ne (u : List ℤ) (x : ℤ) (z : ℤ) (v : List ℤ) (h0 : x ≠ z) :
      Rel α (Y k (u.length + 1) * P k u.length * E k (u ++ x :: z :: v))
        (P k u.length * Y k u.length * E k (u ++ x :: z :: v))
  | y_ψ_eq (u : List ℤ) (x : ℤ) (v : List ℤ) :
      Rel α (Y k (u.length + 1) * P k u.length * E k (u ++ x :: x :: v))
        ((P k u.length * Y k u.length + 1) * E k (u ++ x :: x :: v))
  | ψ_sq_eq (u : List ℤ) (x : ℤ) (v : List ℤ) :
      Rel α (P k u.length * P k u.length * E k (u ++ x :: x :: v))
        (0)
  | ψ_sq_far (u : List ℤ) (x : ℤ) (z : ℤ) (v : List ℤ) (h0 : x ≠ z) (h1 : z ≠ x + 1)
      (h2 : x ≠ z + 1) :
      Rel α (P k u.length * P k u.length * E k (u ++ x :: z :: v))
        (E k (u ++ x :: z :: v))
  | ψ_sq_up (u : List ℤ) (x : ℤ) (v : List ℤ) :
      Rel α (P k u.length * P k u.length * E k (u ++ x :: (x + 1) :: v))
        ((Y k (u.length + 1) - Y k u.length) * E k (u ++ x :: (x + 1) :: v))
  | ψ_sq_down (u : List ℤ) (x : ℤ) (v : List ℤ) :
      Rel α (P k u.length * P k u.length * E k (u ++ (x + 1) :: x :: v))
        ((Y k u.length - Y k (u.length + 1)) * E k (u ++ (x + 1) :: x :: v))
  | braid (u : List ℤ) (x : ℤ) (z : ℤ) (w : ℤ) (v : List ℤ)
      (h0 : ¬ (x = w ∧ (z = x + 1 ∨ x = z + 1))) :
      Rel α (P k u.length * P k (u.length + 1) * P k u.length * E k (u ++ x :: z :: w :: v))
        (P k (u.length + 1) * P k u.length * P k (u.length + 1) * E k (u ++ x :: z :: w :: v))
  | braid_up (u : List ℤ) (x : ℤ) (v : List ℤ) :
      Rel α (P k u.length * P k (u.length + 1) * P k u.length * E k (u ++ x :: (x + 1) :: x :: v))
        ((P k (u.length + 1) * P k u.length * P k (u.length + 1) + 1)
          * E k (u ++ x :: (x + 1) :: x :: v))
  | braid_down (u : List ℤ) (x : ℤ) (v : List ℤ) :
      Rel α (P k u.length * P k (u.length + 1) * P k u.length
          * E k (u ++ (x + 1) :: x :: (x + 1) :: v))
        ((P k (u.length + 1) * P k u.length * P k (u.length + 1) - 1)
          * E k (u ++ (x + 1) :: x :: (x + 1) :: v))
  | cyclotomic (v : List ℤ) :
      Rel α (Y k 0 * E k (0 :: v))
        (0)
  | cyclotomic_ne (x : ℤ) (v : List ℤ) (h0 : x ≠ 0) :
      Rel α (E k (x :: v))
        (0)
  | e_block (i : List ℤ) (h0 : (i : Multiset ℤ) ≠ α) : Rel α (E k i) 0
  | y_out (r : ℕ) (h0 : Multiset.card α ≤ r) : Rel α (Y k r) 0
  | ψ_out (r : ℕ) (h0 : Multiset.card α ≤ r + 1) : Rel α (P k r) 0
  | sum_e : Rel α (∑ i ∈ α.lists.toFinset, E k i) 1

end LevelOneKLRAlgebra

/-- **The level-one cyclotomic KLR algebra of type `A_∞`** for the letters `α`. -/
def LevelOneKLRAlgebra (k : Type*) [CommRing k] (α : Multiset ℤ) : Type _ :=
  RingQuot (LevelOneKLRAlgebra.Rel k α)

namespace LevelOneKLRAlgebra

variable (k : Type*) [CommRing k] (α : Multiset ℤ)

noncomputable instance : Ring (LevelOneKLRAlgebra k α) := inferInstanceAs (Ring (RingQuot _))

noncomputable instance : Algebra k (LevelOneKLRAlgebra k α) :=
  inferInstanceAs (Algebra k (RingQuot _))

/-- The projection from the free algebra. -/
noncomputable def mk : FreeAlgebra k Gen →ₐ[k] LevelOneKLRAlgebra k α :=
  RingQuot.mkAlgHom k (Rel k α)

variable {k α} in
theorem mk_rel {a b : FreeAlgebra k Gen} (h : Rel k α a b) : mk k α a = mk k α b :=
  RingQuot.mkAlgHom_rel k h

/-- The generators of `LevelOneKLRAlgebra k α` satisfy the relations. -/
noncomputable def system : BlockKLR (LevelOneKLRAlgebra k α) α where
  e i := mk k α (E k i)
  y r := mk k α (Y k r)
  ψ r := mk k α (P k r)
  e_mul_self := fun i => by simpa using mk_rel (k := k) (α := α) (.e_mul_self i)
  e_mul_ne := fun i j h0 => by simpa using mk_rel (k := k) (α := α) (.e_mul_ne i j h0)
  y_comm := fun r s => by simpa using mk_rel (k := k) (α := α) (.y_comm r s)
  y_e := fun r i => by simpa using mk_rel (k := k) (α := α) (.y_e r i)
  ψ_e := fun u x z v => by simpa using mk_rel (k := k) (α := α) (.ψ_e u x z v)
  ψ_y_far := fun r s h0 h1 => by simpa using mk_rel (k := k) (α := α) (.ψ_y_far r s h0 h1)
  ψ_ψ_far := fun r s h0 => by simpa using mk_rel (k := k) (α := α) (.ψ_ψ_far r s h0)
  ψ_y_ne := fun u x z v h0 => by simpa using mk_rel (k := k) (α := α) (.ψ_y_ne u x z v h0)
  ψ_y_eq := fun u x v => by simpa using mk_rel (k := k) (α := α) (.ψ_y_eq u x v)
  y_ψ_ne := fun u x z v h0 => by simpa using mk_rel (k := k) (α := α) (.y_ψ_ne u x z v h0)
  y_ψ_eq := fun u x v => by simpa using mk_rel (k := k) (α := α) (.y_ψ_eq u x v)
  ψ_sq_eq := fun u x v => by simpa using mk_rel (k := k) (α := α) (.ψ_sq_eq u x v)
  ψ_sq_far := fun u x z v h0 h1 h2 => by
    simpa using mk_rel (k := k) (α := α) (.ψ_sq_far u x z v h0 h1 h2)
  ψ_sq_up := fun u x v => by simpa using mk_rel (k := k) (α := α) (.ψ_sq_up u x v)
  ψ_sq_down := fun u x v => by simpa using mk_rel (k := k) (α := α) (.ψ_sq_down u x v)
  braid := fun u x z w v h0 => by simpa using mk_rel (k := k) (α := α) (.braid u x z w v h0)
  braid_up := fun u x v => by simpa using mk_rel (k := k) (α := α) (.braid_up u x v)
  braid_down := fun u x v => by simpa using mk_rel (k := k) (α := α) (.braid_down u x v)
  cyclotomic := fun v => by simpa using mk_rel (k := k) (α := α) (.cyclotomic v)
  cyclotomic_ne := fun x v h0 => by simpa using mk_rel (k := k) (α := α) (.cyclotomic_ne x v h0)
  e_block := fun i h0 => by simpa using mk_rel (k := k) (α := α) (.e_block i h0)
  y_out := fun r h0 => by simpa using mk_rel (k := k) (α := α) (.y_out r h0)
  ψ_out := fun r h0 => by simpa using mk_rel (k := k) (α := α) (.ψ_out r h0)
  sum_e := by simpa using mk_rel (k := k) (α := α) (.sum_e)

variable {k α} {B : Type*} [Ring B] [Algebra k B]

/-- **Universal property.** Elements of an algebra that satisfy the relations are the images of the
generators under one homomorphism. -/
noncomputable def lift (S : BlockKLR B α) : LevelOneKLRAlgebra k α →ₐ[k] B :=
  RingQuot.liftAlgHom k ⟨FreeAlgebra.lift k fun
    | .e i => S.e i
    | .y r => S.y r
    | .ψ r => S.ψ r, fun a b h => by
    induction h with
    | e_mul_self i => simpa using S.e_mul_self i
    | e_mul_ne i j h0 => simpa using S.e_mul_ne i j h0
    | y_comm r s => simpa using S.y_comm r s
    | y_e r i => simpa using S.y_e r i
    | ψ_e u x z v => simpa using S.ψ_e u x z v
    | ψ_y_far r s h0 h1 => simpa using S.ψ_y_far r s h0 h1
    | ψ_ψ_far r s h0 => simpa using S.ψ_ψ_far r s h0
    | ψ_y_ne u x z v h0 => simpa using S.ψ_y_ne u x z v h0
    | ψ_y_eq u x v => simpa using S.ψ_y_eq u x v
    | y_ψ_ne u x z v h0 => simpa using S.y_ψ_ne u x z v h0
    | y_ψ_eq u x v => simpa using S.y_ψ_eq u x v
    | ψ_sq_eq u x v => simpa using S.ψ_sq_eq u x v
    | ψ_sq_far u x z v h0 h1 h2 => simpa using S.ψ_sq_far u x z v h0 h1 h2
    | ψ_sq_up u x v => simpa using S.ψ_sq_up u x v
    | ψ_sq_down u x v => simpa using S.ψ_sq_down u x v
    | braid u x z w v h0 => simpa using S.braid u x z w v h0
    | braid_up u x v => simpa using S.braid_up u x v
    | braid_down u x v => simpa using S.braid_down u x v
    | cyclotomic v => simpa using S.cyclotomic v
    | cyclotomic_ne x v h0 => simpa using S.cyclotomic_ne x v h0
    | e_block i h0 => simpa using S.e_block i h0
    | y_out r h0 => simpa using S.y_out r h0
    | ψ_out r h0 => simpa using S.ψ_out r h0
    | sum_e => simpa using S.sum_e⟩

theorem lift_e (S : BlockKLR B α) (i : List ℤ) : lift (k := k) S ((system k α).e i) = S.e i := by
  change lift S (mk k α (E k i)) = _
  rw [lift, mk]; exact (RingQuot.liftAlgHom_mkAlgHom_apply ..).trans (FreeAlgebra.lift_ι_apply _ _)

theorem lift_y (S : BlockKLR B α) (r : ℕ) : lift (k := k) S ((system k α).y r) = S.y r := by
  change lift S (mk k α (Y k r)) = _
  rw [lift, mk]; exact (RingQuot.liftAlgHom_mkAlgHom_apply ..).trans (FreeAlgebra.lift_ι_apply _ _)

theorem lift_ψ (S : BlockKLR B α) (r : ℕ) : lift (k := k) S ((system k α).ψ r) = S.ψ r := by
  change lift S (mk k α (P k r)) = _
  rw [lift, mk]; exact (RingQuot.liftAlgHom_mkAlgHom_apply ..).trans (FreeAlgebra.lift_ι_apply _ _)

variable (k α) in
/-- The generators generate. -/
theorem adjoin_eq_top : Algebra.adjoin k (Set.range (system k α).e ∪ Set.range (system k α).y
    ∪ Set.range (system k α).ψ) = ⊤ := by
  have h : (⊤ : Subalgebra k (LevelOneKLRAlgebra k α))
      = (Algebra.adjoin k (Set.range (FreeAlgebra.ι k))).map (mk k α) := by
    rw [FreeAlgebra.adjoin_range_ι, Algebra.map_top]
    exact ((AlgHom.range_eq_top _).2 (RingQuot.mkAlgHom_surjective k _)).symm
  rw [h, AlgHom.map_adjoin]
  congr 1
  ext a
  constructor
  · rintro ((⟨i, rfl⟩ | ⟨i, rfl⟩) | ⟨i, rfl⟩)
    · exact ⟨_, ⟨.e i, rfl⟩, rfl⟩
    · exact ⟨_, ⟨.y i, rfl⟩, rfl⟩
    · exact ⟨_, ⟨.ψ i, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨g, rfl⟩, rfl⟩
    cases g with
    | e i => exact .inl (.inl ⟨i, rfl⟩)
    | y i => exact .inl (.inr ⟨i, rfl⟩)
    | ψ i => exact .inr ⟨i, rfl⟩

end LevelOneKLRAlgebra

end MathlibExt.KLR
