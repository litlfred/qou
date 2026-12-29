/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CategoricalTime

/-!
# The lantern relation for the time operator

Data: a balanced braided monoidal category with time operator (balancing twist) `T`. Nothing else.

For three strands, `T_{X ⊗ Y ⊗ Z} ∘ (T_X ⊗ T_Y ⊗ T_Z)` is the product of the turns of the three
pairs. The pairs `X, Y` and `Y, Z` are neighbours. The strands `X` and `Z` are not, so `Z` is first
carried past `Y`, the pair turns, and `Z` is carried back. There are two ways to carry it, and each
one goes with its own order of the factors:

* `lantern_three`: `T_{XY} ∘ T'_{XZ} ∘ T_{YZ}`, with `T'_{XZ}` carried by `β_{Z,Y}`;
* `lantern_three_behind`: `T_{XY} ∘ T_{YZ} ∘ T''_{XZ}`, with `T''_{XZ}` carried by `β_{Y,Z}⁻¹`.

For `n + 2` strands, `T` of the whole tensor product times the `n`-th power of the single turns is
the ordered product of the turns of all pairs (`lantern_many`). So the time of any number of strands
is made of the times of single strands and of pairs (`twist_many`).

In Lean `f ≫ g` applies `f` first, so products read in the opposite order to the lines above.
-/

namespace MathlibExt.LanternRelation

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory CategoricalTime

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- A process on `P ⊗ Z`, used on `(P ⊗ Y) ⊗ Z`: carry `Z` past `Y`, act, and carry `Z` back.
As a composite this is `(1 ⊗ β_{Z,Y}) ∘ (f ⊗ 1) ∘ (1 ⊗ β_{Z,Y})⁻¹`. -/
def carry {P Z : C} (Y : C) (f : P ⊗ Z ⟶ P ⊗ Z) : (P ⊗ Y) ⊗ Z ⟶ (P ⊗ Y) ⊗ Z :=
  (α_ P Y Z).hom ≫ P ◁ (β_ Z Y).inv ≫ (α_ P Z Y).inv ≫ f ▷ Y
    ≫ (α_ P Z Y).hom ≫ P ◁ (β_ Z Y).hom ≫ (α_ P Y Z).inv

/-- The same with `Z` carried on the other side of `Y`:
`(1 ⊗ β_{Y,Z})⁻¹ ∘ (f ⊗ 1) ∘ (1 ⊗ β_{Y,Z})`. -/
def carryBehind {P Z : C} (Y : C) (f : P ⊗ Z ⟶ P ⊗ Z) : (P ⊗ Y) ⊗ Z ⟶ (P ⊗ Y) ⊗ Z :=
  (α_ P Y Z).hom ≫ P ◁ (β_ Y Z).hom ≫ (α_ P Z Y).inv ≫ f ▷ Y
    ≫ (α_ P Z Y).hom ≫ P ◁ (β_ Y Z).inv ≫ (α_ P Y Z).inv

/-- A process on the last two strands `Y ⊗ Z`, used on `(P ⊗ Y) ⊗ Z`. -/
def onLast (P : C) {Y Z : C} (g : Y ⊗ Z ⟶ Y ⊗ Z) : (P ⊗ Y) ⊗ Z ⟶ (P ⊗ Y) ⊗ Z :=
  (α_ P Y Z).hom ≫ P ◁ g ≫ (α_ P Y Z).inv

theorem carry_comp {P Z : C} (Y : C) (f g : P ⊗ Z ⟶ P ⊗ Z) :
    carry Y (f ≫ g) = carry Y f ≫ carry Y g := by
  simp [carry]

theorem carry_id (P Y Z : C) : carry Y (𝟙 (P ⊗ Z)) = 𝟙 _ := by
  simp [carry]

omit [BraidedCategory C] in
theorem onLast_comp (P : C) {Y Z : C} (f g : Y ⊗ Z ⟶ Y ⊗ Z) :
    onLast P (f ≫ g) = onLast P f ≫ onLast P g := by
  simp [onLast]

/-- Side-by-side processes on `P` and `Z` do not see how `Z` was carried. -/
theorem carry_tensor {P Z : C} (Y : C) (a : P ⟶ P) (c : Z ⟶ Z) :
    carry Y (a ⊗ₘ c) = (a ▷ Y) ⊗ₘ c := by
  have h : P ◁ (β_ Z Y).inv ≫ (α_ P Z Y).inv ≫ (a ⊗ₘ c) ▷ Y
      = (a ⊗ₘ (Y ◁ c)) ≫ P ◁ (β_ Z Y).inv ≫ (α_ P Z Y).inv := by
    rw [← tensorHom_id, ← associator_inv_naturality, tensorHom_id, ← id_tensorHom,
      tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc, Category.id_comp,
      Category.comp_id, braiding_inv_naturality_right]
  rw [carry, reassoc_of% h]
  simp [← id_tensorHom, ← tensorHom_id]

omit [BraidedCategory C] in
theorem onLast_tensor (P : C) {Y Z : C} (b : Y ⟶ Y) (c : Z ⟶ Z) :
    onLast P (b ⊗ₘ c) = (P ◁ b) ⊗ₘ c := by
  simp [onLast, ← id_tensorHom]

/-- Going round `P ⊗ Y` is going round `Y` and then round `P`. -/
theorem meeting_tensor_left (P Y Z : C) :
    meeting (P ⊗ Y) Z = onLast P (meeting Y Z) ≫ carry Y (meeting P Z) := by
  simp [meeting, onLast, carry, braiding_tensor_left_hom, braiding_tensor_right_hom]

/-- The two ways of carrying `Z` past `Y` differ by a meeting of `Y` and `Z`. -/
theorem carryBehind_onLast {P Z : C} (Y : C) (f : P ⊗ Z ⟶ P ⊗ Z) :
    carryBehind Y f ≫ onLast P (meeting Y Z) = onLast P (meeting Y Z) ≫ carry Y f := by
  simp [meeting, onLast, carry, carryBehind]

theorem carryBehind_tensor {P Z : C} (Y : C) (a : P ⟶ P) (c : Z ⟶ Z) :
    carryBehind Y (a ⊗ₘ c) = (a ▷ Y) ⊗ₘ c := by
  have h : P ◁ (β_ Y Z).hom ≫ (α_ P Z Y).inv ≫ (a ⊗ₘ c) ▷ Y
      = (a ⊗ₘ (Y ◁ c)) ≫ P ◁ (β_ Y Z).hom ≫ (α_ P Z Y).inv := by
    rw [← tensorHom_id, ← associator_inv_naturality, tensorHom_id, ← id_tensorHom,
      tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc, Category.id_comp,
      Category.comp_id, braiding_naturality_right]
  rw [carryBehind, reassoc_of% h]
  simp [← id_tensorHom, ← tensorHom_id]

/-- Side-by-side processes pass through the turn of a pair, wherever it is used. -/
theorem tensor_comp_carry {P Y Z : C} (a : P ⟶ P) (c : Z ⟶ Z) (b : Y ⟶ Y) :
    ((a ⊗ₘ b) ⊗ₘ c) ≫ carry Y (meeting P Z) = carry Y (meeting P Z) ≫ ((a ⊗ₘ b) ⊗ₘ c) := by
  have h1 := meeting_naturality (a ⊗ₘ b) c
  have h2 : ((a ⊗ₘ b) ⊗ₘ c) ≫ onLast P (meeting Y Z)
      = onLast P (meeting Y Z) ≫ ((a ⊗ₘ b) ⊗ₘ c) := by
    have h := meeting_naturality b c
    simp only [onLast, associator_naturality_assoc, Category.assoc,
      ← associator_inv_naturality]
    congr 1
    rw [← id_tensorHom, tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc, h,
      Category.id_comp, Category.comp_id]
  rw [meeting_tensor_left, ← Category.assoc, h2, Category.assoc, Category.assoc] at h1
  have : IsIso (onLast P (meeting Y Z)) := by unfold onLast meeting; infer_instance
  exact (cancel_epi _).1 h1

section Balanced

variable [BalancedCategory C]

theorem onLast_twist (P Y Z : C) :
    onLast P (twist (Y ⊗ Z)) = onLast P (meeting Y Z) ≫ ((P ◁ twist Y) ⊗ₘ twist Z) := by
  rw [twist_pair, onLast_comp, onLast_tensor]

/-- The turns of the pairs that `Z` makes with `P` and with `Y`, put together. -/
theorem turn_step {P Y Z : C} (a : P ⟶ P) (c : Z ⟶ Z) :
    onLast P (twist (Y ⊗ Z)) ≫ carry Y (meeting P Z ≫ (a ⊗ₘ c))
      = meeting (P ⊗ Y) Z ≫ ((a ⊗ₘ twist Y) ⊗ₘ (twist Z ≫ c)) := by
  rw [onLast_twist, carry_comp, carry_tensor, meeting_tensor_left]
  have h := tensor_comp_carry (𝟙 P) (twist Z) (twist Y)
  rw [id_tensorHom] at h
  simp only [Category.assoc]
  rw [reassoc_of% h, tensorHom_comp_tensorHom, ← tensorHom_id, ← id_tensorHom,
    tensorHom_comp_tensorHom, Category.id_comp, Category.comp_id]

/-- **The lantern relation**, `Z` carried by `β_{Z,Y}`:
`T_{XYZ} ∘ (T_X ⊗ T_Y ⊗ T_Z) = T_{XY} ∘ T'_{XZ} ∘ T_{YZ}`. -/
theorem lantern_three (X Y Z : C) :
    ((twist X ⊗ₘ twist Y) ⊗ₘ twist Z) ≫ twist ((X ⊗ Y) ⊗ Z)
      = onLast X (twist (Y ⊗ Z)) ≫ carry Y (twist (X ⊗ Z)) ≫ twist (X ⊗ Y) ▷ Z := by
  rw [twist_pair X Z, ← Category.assoc (onLast X _), turn_step, twist_pair (X ⊗ Y) Z,
    ← Category.assoc, meeting_naturality, Category.assoc, Category.assoc,
    tensorHom_comp_tensorHom, ← tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id,
    twist_naturality]

/-- The two carried turns of the pair `X, Z` are conjugate by the meeting of `Y` and `Z`, and the
same holds with the turn of the pair `Y, Z` in place of the meeting. -/
theorem carryBehind_twist (X Y Z : C) :
    carryBehind Y (twist (X ⊗ Z)) ≫ onLast X (twist (Y ⊗ Z))
      = onLast X (twist (Y ⊗ Z)) ≫ carry Y (twist (X ⊗ Z)) := by
  have h : ((X ◁ twist Y) ⊗ₘ twist Z) ≫ carry Y (twist (X ⊗ Z))
      = carry Y (twist (X ⊗ Z)) ≫ ((X ◁ twist Y) ⊗ₘ twist Z) := by
    have h0 := tensor_comp_carry (𝟙 X) (twist Z) (twist Y)
    rw [id_tensorHom] at h0
    rw [twist_pair X Z, carry_comp, carry_tensor, reassoc_of% h0, Category.assoc,
      tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, whisker_exchange]
  rw [onLast_twist, ← Category.assoc, carryBehind_onLast, Category.assoc, Category.assoc, h]

/-- **The lantern relation**, `Z` carried by `β_{Y,Z}⁻¹`:
`T_{XYZ} ∘ (T_X ⊗ T_Y ⊗ T_Z) = T_{XY} ∘ T_{YZ} ∘ T''_{XZ}`. -/
theorem lantern_three_behind (X Y Z : C) :
    ((twist X ⊗ₘ twist Y) ⊗ₘ twist Z) ≫ twist ((X ⊗ Y) ⊗ Z)
      = carryBehind Y (twist (X ⊗ Z)) ≫ onLast X (twist (Y ⊗ Z)) ≫ twist (X ⊗ Y) ▷ Z := by
  rw [lantern_three, ← Category.assoc, ← Category.assoc, carryBehind_twist]

end Balanced

/-! ### Any number of strands -/

/-- The composite of a list of processes on one object, the head applied first. -/
def comps {A : C} (l : List (A ⟶ A)) : A ⟶ A := l.foldr (· ≫ ·) (𝟙 A)

/-- `f` repeated `k` times. -/
def iter {A : C} (f : A ⟶ A) : ℕ → (A ⟶ A)
  | 0 => 𝟙 A
  | k + 1 => iter f k ≫ f

omit [MonoidalCategory C] [BraidedCategory C] in
theorem iter_add {A : C} (f : A ⟶ A) (j k : ℕ) : iter f (j + k) = iter f j ≫ iter f k := by
  induction k with
  | zero => simp [iter]
  | succ k ih => rw [← Nat.add_assoc, iter, iter, ih, Category.assoc]

/-- The strands `X 0, …, X (n - 1)` side by side, bracketed to the left. -/
def strands (X : ℕ → C) : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => strands X n ⊗ X n

theorem comps_carry {P Z : C} (Y : C) (l : List (P ⊗ Z ⟶ P ⊗ Z)) :
    comps (l.map (carry Y)) = carry Y (comps l) := by
  induction l with
  | nil => exact (carry_id P Y Z).symm
  | cons f l ih => exact (congrArg (carry Y f ≫ ·) ih).trans (carry_comp Y f (comps l)).symm

variable [BalancedCategory C]

/-- The turn of the pair `X i, Z` on `X 0 ⊗ ⋯ ⊗ X (n - 1) ⊗ Z`, for `i < n`: `Z` is carried past
the strands between them by the braidings `β_{Z, X j}`, the pair turns, and `Z` is carried back. -/
def pairTurn (X : ℕ → C) (Z : C) (i : ℕ) : (n : ℕ) → (strands X n ⊗ Z ⟶ strands X n ⊗ Z)
  | 0 => 𝟙 _
  | n + 1 => if i = n then onLast (strands X n) (twist (X n ⊗ Z)) else carry (X n) (pairTurn X Z i n)

/-- The turns of all pairs `X i, Z` with `i < n`, the nearest strand first:
`T_{0,Z} ∘ T_{1,Z} ∘ ⋯ ∘ T_{n-1,Z}`. -/
def row (X : ℕ → C) (Z : C) (n : ℕ) : strands X n ⊗ Z ⟶ strands X n ⊗ Z :=
  comps ((List.range n).reverse.map fun i => pairTurn X Z i n)

/-- The turns of all pairs among the first `n` strands:
`T_{01} ∘ (T_{02} ∘ T_{12}) ∘ (T_{03} ∘ T_{13} ∘ T_{23}) ∘ ⋯`. -/
def allPairs (X : ℕ → C) : (n : ℕ) → (strands X n ⟶ strands X n)
  | 0 => 𝟙 _
  | n + 1 => row X (X n) n ≫ allPairs X n ▷ X n

/-- Every one of the first `n` strands turns `k` times on its own. -/
def singles (X : ℕ → C) (k : ℕ) : (n : ℕ) → (strands X n ⟶ strands X n)
  | 0 => 𝟙 _
  | n + 1 => singles X k n ⊗ₘ iter (twist (X n)) k

theorem singles_add (X : ℕ → C) (j k : ℕ) :
    ∀ n, singles X (j + k) n = singles X j n ≫ singles X k n
  | 0 => (Category.id_comp _).symm
  | n + 1 => by
    show singles X (j + k) n ⊗ₘ iter _ (j + k) = (_ ⊗ₘ _) ≫ (_ ⊗ₘ _)
    rw [singles_add X j k n, iter_add, tensorHom_comp_tensorHom]

theorem row_succ (X : ℕ → C) (Z : C) (n : ℕ) :
    row X Z (n + 1) = onLast (strands X n) (twist (X n ⊗ Z)) ≫ carry (X n) (row X Z n) := by
  have h : (List.range n).reverse.map (fun i => pairTurn X Z i (n + 1))
      = ((List.range n).reverse.map fun i => pairTurn X Z i n).map (carry (X n)) := by
    rw [List.map_map]
    refine List.map_congr_left fun i hi => ?_
    have hi' : i ≠ n := by
      have := List.mem_range.1 (List.mem_reverse.1 hi)
      omega
    exact ite_eq_right hi'
  rw [row, List.range_succ, List.reverse_append, List.reverse_singleton, List.singleton_append,
    List.map_cons, h, row, ← comps_carry]
  exact congrArg (· ≫ _) (ite_eq_left rfl)

/-- The turns of all the pairs with `Z` are one meeting of `Z` with the whole group, one turn of
each strand of the group, and `n` turns of `Z`. -/
theorem row_eq (X : ℕ → C) (Z : C) :
    ∀ n, row X Z n = meeting (strands X n) Z ≫ (singles X 1 n ⊗ₘ iter (twist Z) n)
  | 0 => by
    have h : meeting (𝟙_ C) Z = 𝟙 _ := by
      simp [meeting, braiding_tensorUnit_right, braiding_tensorUnit_left]
    show 𝟙 (𝟙_ C ⊗ Z) = meeting (𝟙_ C) Z ≫ (𝟙 (𝟙_ C) ⊗ₘ 𝟙 Z)
    rw [h, id_tensorHom_id, Category.id_comp]
  | n + 1 => by
    have h1 : iter (twist Z) (n + 1) = twist Z ≫ iter (twist Z) n := by
      rw [Nat.add_comm, iter_add]; simp [iter]
    have h2 : singles X 1 (n + 1) = singles X 1 n ⊗ₘ twist (X n) :=
      congrArg (singles X 1 n ⊗ₘ ·) (Category.id_comp _)
    rw [row_succ, row_eq X Z n, turn_step, h1, h2]
    rfl

theorem allPairs_singles (X : ℕ → C) :
    ∀ n, allPairs X n ≫ singles X 2 n = singles X n n ≫ twist (strands X n)
  | 0 => by
    show 𝟙 (𝟙_ C) ≫ 𝟙 (𝟙_ C) = 𝟙 (𝟙_ C) ≫ twist (𝟙_ C)
    rw [twist_unit]
  | n + 1 => by
    have ih := allPairs_singles X n
    have e : iter (twist (X n)) n ≫ iter (twist (X n)) 2
        = iter (twist (X n)) (n + 1) ≫ twist (X n) := (iter_add _ n 2).symm
    show (row X (X n) n ≫ allPairs X n ▷ X n) ≫ (singles X 2 n ⊗ₘ iter (twist (X n)) 2)
      = (singles X (n + 1) n ⊗ₘ iter (twist (X n)) (n + 1)) ≫ twist (strands X n ⊗ X n)
    rw [row_eq, twist_pair, ← Category.assoc (_ ⊗ₘ _) (meeting _ _), meeting_naturality,
      ← tensorHom_id]
    simp only [Category.assoc, tensorHom_comp_tensorHom, Category.id_comp]
    rw [ih, e, Nat.add_comm n 1, singles_add, Category.assoc]

instance singles_isIso (X : ℕ → C) (k : ℕ) : ∀ n, IsIso (singles X k n)
  | 0 => by dsimp [singles]; infer_instance
  | n + 1 => by
    have h : ∀ j, IsIso (iter (twist (X n)) j) := by
      intro j
      induction j with
      | zero => dsimp [iter]; infer_instance
      | succ j _ => dsimp [iter]; infer_instance
    have := singles_isIso X k n
    have := h k
    exact MonoidalCategory.tensor_isIso (singles X k n) (iter (twist (X n)) k)

/-- **The lantern relation for `n + 2` strands.** One turn of the whole and `n` turns of every
single strand make the ordered product of the turns of all pairs. -/
theorem lantern_many (X : ℕ → C) (n : ℕ) :
    singles X n (n + 2) ≫ twist (strands X (n + 2)) = allPairs X (n + 2) := by
  rw [← cancel_mono (singles X 2 (n + 2)), allPairs_singles, singles_add X n 2 (n + 2),
    Category.assoc, Category.assoc, twist_naturality]

/-- **The time of many strands is made of the times of single strands and of pairs.** -/
theorem twist_many (X : ℕ → C) (n : ℕ) :
    twist (strands X (n + 2)) = inv (singles X n (n + 2)) ≫ allPairs X (n + 2) := by
  rw [← lantern_many, IsIso.inv_hom_id_assoc]

/-- Every item of `thm:lantern-relation`. -/
theorem lantern_statement :
    (∀ X Y Z : C, ((twist X ⊗ₘ twist Y) ⊗ₘ twist Z) ≫ twist ((X ⊗ Y) ⊗ Z)
      = onLast X (twist (Y ⊗ Z)) ≫ carry Y (twist (X ⊗ Z)) ≫ twist (X ⊗ Y) ▷ Z) ∧
    (∀ X Y Z : C, ((twist X ⊗ₘ twist Y) ⊗ₘ twist Z) ≫ twist ((X ⊗ Y) ⊗ Z)
      = carryBehind Y (twist (X ⊗ Z)) ≫ onLast X (twist (Y ⊗ Z)) ≫ twist (X ⊗ Y) ▷ Z) ∧
    (∀ (X : ℕ → C) (n : ℕ),
      singles X n (n + 2) ≫ twist (strands X (n + 2)) = allPairs X (n + 2) ∧
      twist (strands X (n + 2)) = inv (singles X n (n + 2)) ≫ allPairs X (n + 2)) :=
  ⟨lantern_three, lantern_three_behind, fun X n => ⟨lantern_many X n, twist_many X n⟩⟩

end MathlibExt.LanternRelation
