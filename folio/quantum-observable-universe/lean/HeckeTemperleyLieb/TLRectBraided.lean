import HeckeTemperleyLieb.TLRectMonoidal
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# The Kauffman braiding on the Temperley–Lieb category (milestone M10 part 1, braided)

`TLRectMonoidal.lean` made `TLCat K δ` a monoidal category (juxtaposition of diagrams) and
defined the Kauffman crossing `σ = A·1 + A⁻¹·U` on two strands, for a unit `A` with
`δ = −(A² + A⁻²)`. This file extends `σ` to a braiding of all objects and proves that it is a
Mathlib `BraidedCategory`, over any commutative ring `K`. The braiding is not symmetric, and no
step assumes that it is.

## The braiding of `n` strands over `m` strands

`colIso n : n ⊗ 1 ≅ 1 ⊗ n` is the block of `n` strands crossing one strand: `σ` on the last two
strands, then `colIso (n − 1)` on the first `n` (a recursion on `n`). `brIso n m : n ⊗ m ≅ m ⊗ n`
is `brIso n (m − 1)` followed by `colIso n` on the last `n + 1` strands (a recursion on `m`).
Both are isomorphisms built from `kaufIso` with `≪≫`, so the inverse braiding is the reversed
word in `σ⁻¹ = A⁻¹·1 + A·U`, written once. `bK X Y = (brIso X.n Y.n).hom`.

## Why the hexagons hold

Write `HexF X Y Z` for `β_{X, Y⊗Z} = (β_{X,Y} ⊗ 1)(1 ⊗ β_{X,Z})` and `HexR X Y Z` for
`β_{X⊗Y, Z} = (1 ⊗ β_{Y,Z})(β_{X,Z} ⊗ 1)` (associators written out). `HexF X Y |` is the
recursion defining `brIso` (`hexF_one`) and `HexR W | |` is the recursion defining `colIso`
(`hexR_one_one`). The general hexagons follow by induction on the strand count of the last
object (`hexF_all`, `hexR_all`); the inductive steps are coherence (Mathlib's `monoidal`
tactic, in an arbitrary monoidal category: `hexF_succ`, `hexR_I_succ`, `hexR_succ`) plus one
exchange of two crossings acting on disjoint strands (`whisker_exchange`). No braid relation is
used. The only facts special to `TLCat` are that associators and unitors are identities of
strand counts, so `brIso` of definitionally equal strand counts agree (`bK_assoc_right`, …).

## Why naturality reduces to sliding a cup and a cap

For a morphism `f`, the property `∀ Z, (f ⊗ Z) ≫ β = β ≫ (Z ⊗ f)` is stable under composition,
sums, scalars and juxtaposition with an object on either side (`natL_comp`,
`natL_whiskerLeft`, `natL_whiskerRight`, from the second hexagon), and for a fixed `f` it passes
from `Z₁`, `Z₂` to `Z₁ ⊗ Z₂` (`natL_tensor`, from the first hexagon); similarly in the other
variable. Every morphism of `TLCat` is generated in this sense by the cup `0 → 2` and the cap
`2 → 0` (`generated`): each generator `Uᵢ` is `i ⊗ (cap ≫ cup) ⊗ …`, a square diagram is a
product of generators (`dg_mem_range`), and a rectangular one is a bending of a morphism closer
to square, through the zigzag identities of the exact pairing `| ⊣ |`
(`instance : ExactPairing (obj δ 1) (obj δ 1)`, `tensorRightHomEquiv`). So naturality is four
Kauffman-bracket computations on three strands (`natL_cup`, `natL_cap`, `natR_cup`, `natR_cap`):
expanding the two crossings `(A + A⁻¹Uᵢ)(A + A⁻¹Uⱼ)` on a cup or cap, every term is one of two
diagrams, the snake identities and `Uᵢ` on a cup or cap closing a loop give coefficients
`A·A⁻¹ = 1` and `A² + A⁻² + δ = 0`. This is Reidemeister II together with the "fork slide".

## Main statements

* `kaufBraided A hδ : BraidedCategory (TLCat K δ)` (a definition, since it depends on `A`);
  `kaufBraided_one_one`: on one strand over one strand the braiding is `kauf δ A`.
* `hexF_all`, `hexR_all` (both hexagons, all objects), `natL_all`, `natR_all` (naturality in
  each variable, all morphisms).
* `generated`: the induction principle "cup, cap, identities, composition, sums, scalars,
  juxtaposition generate all morphisms".
* `instance : MonoidalPreadditive (TLCat K δ)`, `instance : MonoidalLinear K (TLCat K δ)`,
  `instance : ExactPairing (obj δ 1) (obj δ 1)` (one strand is self-dual).
* `braiding_sq_ne_id_rat`: over `ℚ` at `A = 2`, `β_{1,1} ≫ β_{1,1} ≠ 𝟙`; the braiding is not
  symmetric.

## Not proved here

* A ribbon (twist) or pivotal structure, rigidity of all objects as a Mathlib `RigidCategory`
  (only `| ⊣ |` is given), and the relation between the braiding at `A` and at `A⁻¹` (the mirror
  braiding) beyond `σ⁻¹ = kauf δ A⁻¹` on two strands.
* A braided monoidal structure on `Karoubi (TLCat K δ)` and the braided fibre functor (the
  `R`-matrix of `U_q(sl₂)`), the rest of milestone M10.

Non-vacuity: `braiding_sq_ne_id_rat` over `ℚ` at `A = 2`, `δ = −(4 + 1/4)`.

No `sorry`, no axiom, no `native_decide`; `decide` only on stackings of diagrams with at most
three strands (`snake1`, `cupL_U0`, …).
-/

set_option autoImplicit false
namespace QOU.HeckeTemperleyLieb.TLRect
open CategoryTheory MonoidalCategory

section Generic

/-! ## Hexagons and naturality from recursions, in any monoidal category

The braiding of `TLCat` is defined by recursion on strand counts. These lemmas say, for an
arbitrary family `b : X ⊗ Y ⟶ Y ⊗ X` in an arbitrary monoidal category, how the hexagons and
naturality propagate along `Z ↦ Z ⊗ I`. Everything except the marked exchange steps is
coherence, proved by `monoidal`. -/

variable {C : Type*} [Category C] [MonoidalCategory C] (b : ∀ X Y : C, X ⊗ Y ⟶ Y ⊗ X)

/-- The first hexagon, solved for `β_{X, Y ⊗ Z}` (Mathlib's `braiding_tensor_right_hom`). -/
def HexF (X Y Z : C) : Prop :=
  b X (Y ⊗ Z) = (α_ X Y Z).inv ≫ b X Y ▷ Z ≫ (α_ Y X Z).hom ≫ Y ◁ b X Z ≫ (α_ Y Z X).inv

/-- The second hexagon, solved for `β_{X ⊗ Y, Z}` (Mathlib's `braiding_tensor_left_hom`). -/
def HexR (X Y Z : C) : Prop :=
  b (X ⊗ Y) Z = (α_ X Y Z).hom ≫ X ◁ b Y Z ≫ (α_ X Z Y).inv ≫ b X Z ▷ Y ≫ (α_ Z X Y).hom

/-- Naturality of `b` in the left variable, against `f`, at the object `Z`. -/
def NatL {X X' : C} (f : X ⟶ X') (Z : C) : Prop := f ▷ Z ≫ b X' Z = b X Z ≫ Z ◁ f

/-- Naturality of `b` in the right variable, against `g`, at the object `X`. -/
def NatR (X : C) {Y Y' : C} (g : Y ⟶ Y') : Prop := X ◁ g ≫ b X Y' = b X Y ≫ g ▷ X

variable {b}

/-- The first hexagon passes from `Z` to `Z ⊗ I`, given it for `I` (the recursion) and that `b` reads `Y ⊗ (Z ⊗ I)` as `(Y ⊗ Z) ⊗ I`. -/
theorem hexF_succ {I X Y Z : C} (R1 : ∀ W, HexF b X W I)
    (Rα : b X (Y ⊗ (Z ⊗ I)) = X ◁ (α_ Y Z I).inv ≫ b X ((Y ⊗ Z) ⊗ I) ≫ (α_ Y Z I).hom ▷ X)
    (h : HexF b X Y Z) : HexF b X Y (Z ⊗ I) := by
  unfold HexF at *
  rw [Rα, R1 (Y ⊗ Z), R1 Z, h]
  monoidal

/-- The first hexagon at the unit. -/
theorem hexF_unit {X Y : C}
    (Rρ : b X (Y ⊗ 𝟙_ C) = X ◁ (ρ_ Y).hom ≫ b X Y ≫ (ρ_ Y).inv ▷ X)
    (R0 : b X (𝟙_ C) = (ρ_ X).hom ≫ (λ_ X).inv) : HexF b X Y (𝟙_ C) := by
  unfold HexF; rw [Rρ, R0]; monoidal

/-- The second hexagon at `Z = I` passes from `Y` to `Y ⊗ I`. -/
theorem hexR_I_succ {I X Y : C} (R2 : ∀ W, HexR b W I I)
    (Rα : b (X ⊗ (Y ⊗ I)) I = (α_ X Y I).inv ▷ I ≫ b ((X ⊗ Y) ⊗ I) I ≫ I ◁ (α_ X Y I).hom)
    (h : HexR b X Y I) : HexR b X (Y ⊗ I) I := by
  unfold HexR at *
  rw [Rα, R2 (X ⊗ Y), h, R2 Y]
  monoidal

/-- The second hexagon at `Y = 𝟙`, `Z = I`. -/
theorem hexR_I_unit {I X : C}
    (Rρ : b (X ⊗ 𝟙_ C) I = (ρ_ X).hom ▷ I ≫ b X I ≫ I ◁ (ρ_ X).inv)
    (R0 : b (𝟙_ C) I = (λ_ I).hom ≫ (ρ_ I).inv) : HexR b X (𝟙_ C) I := by
  unfold HexR; rw [Rρ, R0]; monoidal

/-- The second hexagon passes from `Z` to `Z ⊗ I`. Expanding both sides with the first hexagon, the crossings `β_{X,Z}` and `β_{Y,I}` occur in opposite orders; they act on disjoint strands, so `whisker_exchange` swaps them (written through `⊗ₘ`). -/
theorem hexR_succ {I X Y Z : C} (R1 : ∀ V W, HexF b V W I) (hI : HexR b X Y I)
    (h : HexR b X Y Z) : HexR b X Y (Z ⊗ I) := by
  unfold HexR HexF at *
  rw [R1 (X ⊗ Y) Z, h, hI, R1 Y Z, R1 X Z]
  calc _ = 𝟙 _ ⊗≫ X ◁ b Y Z ▷ I ⊗≫ (b X Z ⊗ₘ b Y I) ⊗≫ Z ◁ b X I ▷ Y ⊗≫ 𝟙 _ := by
          rw [tensorHom_def]; monoidal
    _ = _ := by rw [tensorHom_def, ← whisker_exchange]; monoidal

/-- The second hexagon at the unit. -/
theorem hexR_unit {X Y : C} (R0 : ∀ V, b V (𝟙_ C) = (ρ_ V).hom ≫ (λ_ V).inv) :
    HexR b X Y (𝟙_ C) := by
  unfold HexR; simp only [R0]; monoidal

/-- Left naturality at `Z₁` and at `Z₂` gives it at `Z₁ ⊗ Z₂` (first hexagon). -/
theorem natL_tensor {X X' Z1 Z2 : C} {f : X ⟶ X'} (hX : HexF b X Z1 Z2) (hX' : HexF b X' Z1 Z2)
    (h1 : NatL b f Z1) (h2 : NatL b f Z2) : NatL b f (Z1 ⊗ Z2) := by
  unfold NatL HexF at *
  rw [hX, hX']
  calc _ = 𝟙 _ ⊗≫ (f ▷ Z1 ≫ b X' Z1) ▷ Z2 ⊗≫ Z1 ◁ b X' Z2 ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (b X Z1 ≫ Z1 ◁ f) ▷ Z2 ⊗≫ Z1 ◁ b X' Z2 ⊗≫ 𝟙 _ := by rw [h1]
    _ = 𝟙 _ ⊗≫ b X Z1 ▷ Z2 ⊗≫ Z1 ◁ (f ▷ Z2 ≫ b X' Z2) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ b X Z1 ▷ Z2 ⊗≫ Z1 ◁ (b X Z2 ≫ Z2 ◁ f) ⊗≫ 𝟙 _ := by rw [h2]
    _ = _ := by monoidal

/-- Left naturality at the unit. -/
theorem natL_unit {X X' : C} {f : X ⟶ X'} (R0 : ∀ V, b V (𝟙_ C) = (ρ_ V).hom ≫ (λ_ V).inv) :
    NatL b f (𝟙_ C) := by
  unfold NatL; rw [R0, R0]; monoidal

/-- Left naturality survives `f ↦ f ⊗ W` (second hexagon and one exchange). -/
theorem natL_whiskerRight (hR : ∀ U V W : C, HexR b U V W) {X X' : C} {f : X ⟶ X'}
    (h : ∀ Z, NatL b f Z) (W Z : C) : NatL b (f ▷ W) Z := by
  unfold NatL at *
  rw [hR X W Z, hR X' W Z]
  calc _ = 𝟙 _ ⊗≫ (f ▷ (W ⊗ Z) ≫ X' ◁ b W Z) ⊗≫ b X' Z ▷ W ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (X ◁ b W Z ≫ f ▷ (Z ⊗ W)) ⊗≫ b X' Z ▷ W ⊗≫ 𝟙 _ := by rw [whisker_exchange]
    _ = 𝟙 _ ⊗≫ X ◁ b W Z ⊗≫ (f ▷ Z ≫ b X' Z) ▷ W ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ X ◁ b W Z ⊗≫ (b X Z ≫ Z ◁ f) ▷ W ⊗≫ 𝟙 _ := by rw [h]
    _ = _ := by monoidal

/-- Left naturality survives `f ↦ W ⊗ f` (second hexagon and one exchange). -/
theorem natL_whiskerLeft (hR : ∀ U V W : C, HexR b U V W) {X X' : C} {f : X ⟶ X'}
    (h : ∀ Z, NatL b f Z) (W Z : C) : NatL b (W ◁ f) Z := by
  unfold NatL at *
  rw [hR W X Z, hR W X' Z]
  calc _ = 𝟙 _ ⊗≫ W ◁ (f ▷ Z ≫ b X' Z) ⊗≫ b W Z ▷ X' ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ W ◁ (b X Z ≫ Z ◁ f) ⊗≫ b W Z ▷ X' ⊗≫ 𝟙 _ := by rw [h]
    _ = 𝟙 _ ⊗≫ W ◁ b X Z ⊗≫ ((W ⊗ Z) ◁ f ≫ b W Z ▷ X') ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ W ◁ b X Z ⊗≫ (b W Z ▷ X ≫ (Z ⊗ W) ◁ f) ⊗≫ 𝟙 _ := by rw [whisker_exchange]
    _ = _ := by monoidal

/-- Right naturality at `X₁` and `X₂` gives it at `X₁ ⊗ X₂` (second hexagon). -/
theorem natR_tensor {X1 X2 Y Y' : C} {g : Y ⟶ Y'} (hY : HexR b X1 X2 Y) (hY' : HexR b X1 X2 Y')
    (h1 : NatR b X1 g) (h2 : NatR b X2 g) : NatR b (X1 ⊗ X2) g := by
  unfold NatR HexR at *
  rw [hY, hY']
  calc _ = 𝟙 _ ⊗≫ X1 ◁ (X2 ◁ g ≫ b X2 Y') ⊗≫ b X1 Y' ▷ X2 ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ X1 ◁ (b X2 Y ≫ g ▷ X2) ⊗≫ b X1 Y' ▷ X2 ⊗≫ 𝟙 _ := by rw [h2]
    _ = 𝟙 _ ⊗≫ X1 ◁ b X2 Y ⊗≫ (X1 ◁ g ≫ b X1 Y') ▷ X2 ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ X1 ◁ b X2 Y ⊗≫ (b X1 Y ≫ g ▷ X1) ▷ X2 ⊗≫ 𝟙 _ := by rw [h1]
    _ = _ := by monoidal

/-- Right naturality at the unit. -/
theorem natR_unit {Y Y' : C} {g : Y ⟶ Y'} (R0 : ∀ V, b (𝟙_ C) V = (λ_ V).hom ≫ (ρ_ V).inv) :
    NatR b (𝟙_ C) g := by
  unfold NatR; rw [R0, R0]; monoidal

/-- Right naturality survives `g ↦ g ⊗ W` (first hexagon and one exchange). -/
theorem natR_whiskerRight (hF : ∀ U V W : C, HexF b U V W) {Y Y' : C} {g : Y ⟶ Y'}
    (h : ∀ X, NatR b X g) (X W : C) : NatR b X (g ▷ W) := by
  unfold NatR at *
  rw [hF X Y W, hF X Y' W]
  calc _ = 𝟙 _ ⊗≫ (X ◁ g ≫ b X Y') ▷ W ⊗≫ Y' ◁ b X W ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (b X Y ≫ g ▷ X) ▷ W ⊗≫ Y' ◁ b X W ⊗≫ 𝟙 _ := by rw [h]
    _ = 𝟙 _ ⊗≫ b X Y ▷ W ⊗≫ (g ▷ (X ⊗ W) ≫ Y' ◁ b X W) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ b X Y ▷ W ⊗≫ (Y ◁ b X W ≫ g ▷ (W ⊗ X)) ⊗≫ 𝟙 _ := by rw [← whisker_exchange]
    _ = _ := by monoidal

/-- Right naturality survives `g ↦ W ⊗ g` (first hexagon and one exchange). -/
theorem natR_whiskerLeft (hF : ∀ U V W : C, HexF b U V W) {Y Y' : C} {g : Y ⟶ Y'}
    (h : ∀ X, NatR b X g) (X W : C) : NatR b X (W ◁ g) := by
  unfold NatR at *
  rw [hF X W Y, hF X W Y']
  calc _ = 𝟙 _ ⊗≫ ((X ⊗ W) ◁ g ≫ b X W ▷ Y') ⊗≫ W ◁ b X Y' ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (b X W ▷ Y ≫ (W ⊗ X) ◁ g) ⊗≫ W ◁ b X Y' ⊗≫ 𝟙 _ := by rw [whisker_exchange]
    _ = 𝟙 _ ⊗≫ b X W ▷ Y ⊗≫ W ◁ (X ◁ g ≫ b X Y') ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ b X W ▷ Y ⊗≫ W ◁ (b X Y ≫ g ▷ X) ⊗≫ 𝟙 _ := by rw [h]
    _ = _ := by monoidal

/-- Left naturality is stable under composition. -/
theorem natL_comp {X X' X'' : C} {f : X ⟶ X'} {f' : X' ⟶ X''} {Z : C} (h : NatL b f Z)
    (h' : NatL b f' Z) : NatL b (f ≫ f') Z := by
  unfold NatL at *
  rw [MonoidalCategory.comp_whiskerRight, Category.assoc, h', ← Category.assoc, h,
    Category.assoc, MonoidalCategory.whiskerLeft_comp]

/-- Right naturality is stable under composition. -/
theorem natR_comp {X Y Y' Y'' : C} {g : Y ⟶ Y'} {g' : Y' ⟶ Y''} (h : NatR b X g)
    (h' : NatR b X g') : NatR b X (g ≫ g') := by
  unfold NatR at *
  rw [MonoidalCategory.whiskerLeft_comp, Category.assoc, h', ← Category.assoc, h,
    Category.assoc, MonoidalCategory.comp_whiskerRight]

/-- Identities are natural. -/
theorem natL_id {X Z : C} : NatL b (𝟙 X) Z := by unfold NatL; simp
/-- Identities are natural. -/
theorem natR_id {X Y : C} : NatR b X (𝟙 Y) := by unfold NatR; simp

/-- `b 𝟙 Y` is the unitor composite for `Y ⊗ I` once it is for `Y` and `I`. -/
theorem braid_unit_left_succ {I Y : C} (R1 : HexF b (𝟙_ C) Y I)
    (hY : b (𝟙_ C) Y = (λ_ Y).hom ≫ (ρ_ Y).inv) (hI : b (𝟙_ C) I = (λ_ I).hom ≫ (ρ_ I).inv) :
    b (𝟙_ C) (Y ⊗ I) = (λ_ (Y ⊗ I)).hom ≫ (ρ_ (Y ⊗ I)).inv := by
  unfold HexF at R1; rw [R1, hY, hI]; monoidal

/-- `b 𝟙 𝟙` is the unitor composite (the two unitors of `𝟙` agree). -/
theorem braid_unit_unit (R0 : b (𝟙_ C) (𝟙_ C) = (ρ_ (𝟙_ C)).hom ≫ (λ_ (𝟙_ C)).inv) :
    b (𝟙_ C) (𝟙_ C) = (λ_ (𝟙_ C)).hom ≫ (ρ_ (𝟙_ C)).inv := by
  rw [R0]; monoidal

end Generic

section TLBraid

universe u

variable {K : Type u} [CommRing K] {δ : K} (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

/-- Induction over objects: every object is the unit or an object with one more strand. -/
theorem obj_induction {P : TLCat K δ → Prop} (h0 : P (𝟙_ _))
    (hs : ∀ Z, P Z → P (Z ⊗ obj δ 1)) : ∀ X, P X := by
  rintro ⟨n⟩
  induction n with
  | zero => exact h0
  | succ n ih => exact hs _ ih

/-- The Kauffman crossing as an automorphism of `| ⊗ |`. -/
noncomputable def sigK : obj δ 1 ⊗ obj δ 1 ≅ obj δ 1 ⊗ obj δ 1 := kaufIso δ A hδ

/-- `colIso n`: the block of `n` strands crosses over one strand. -/
noncomputable def colIso : (n : ℕ) → (obj δ n ⊗ obj δ 1 ≅ obj δ 1 ⊗ obj δ n)
  | 0 => λ_ (obj δ 1) ≪≫ (ρ_ (obj δ 1)).symm
  | n + 1 => α_ (obj δ n) (obj δ 1) (obj δ 1) ≪≫ whiskerLeftIso (obj δ n) (sigK A hδ) ≪≫
      (α_ (obj δ n) (obj δ 1) (obj δ 1)).symm ≪≫ whiskerRightIso (colIso n) (obj δ 1) ≪≫
      α_ (obj δ 1) (obj δ n) (obj δ 1)

/-- `brIso n m`: the block of `n` strands crosses over the block of `m` strands. -/
noncomputable def brIso (n : ℕ) : (m : ℕ) → (obj δ n ⊗ obj δ m ≅ obj δ m ⊗ obj δ n)
  | 0 => ρ_ (obj δ n) ≪≫ (λ_ (obj δ n)).symm
  | m + 1 => (α_ (obj δ n) (obj δ m) (obj δ 1)).symm ≪≫ whiskerRightIso (brIso n m) (obj δ 1) ≪≫
      α_ (obj δ m) (obj δ n) (obj δ 1) ≪≫ whiskerLeftIso (obj δ m) (colIso A hδ n) ≪≫
      (α_ (obj δ m) (obj δ 1) (obj δ n)).symm

/-- The braiding morphisms, as a family indexed by objects. -/
noncomputable def bK (X Y : TLCat K δ) : X ⊗ Y ⟶ Y ⊗ X := (brIso A hδ X.n Y.n).hom

/-! In `TLCat`, associators and unitors are `eqToHom` of identities of strand counts; when the
two strand counts are definitionally equal they are identity morphisms. -/

theorem lam_one_hom : (λ_ (obj δ 1)).hom = 𝟙 (obj δ 1) := rfl
theorem lam_one_inv : (λ_ (obj δ 1)).inv = 𝟙 (obj δ 1) := rfl
theorem rho_hom (X : TLCat K δ) : (ρ_ X).hom = 𝟙 X := rfl
theorem rho_inv (X : TLCat K δ) : (ρ_ X).inv = 𝟙 X := rfl
theorem assoc_one_hom (X Y : TLCat K δ) : (α_ X Y (obj δ 1)).hom = 𝟙 ((X ⊗ Y) ⊗ obj δ 1) := rfl
theorem assoc_one_inv (X Y : TLCat K δ) : (α_ X Y (obj δ 1)).inv = 𝟙 ((X ⊗ Y) ⊗ obj δ 1) := rfl

/-- Coherence form of `brIso n 1`: `n` over one strand is `colIso n` up to the unitors of `|`. -/
theorem brIso_one_aux (n : ℕ) : (brIso A hδ n 1).hom =
    obj δ n ◁ (λ_ (obj δ 1)).hom ≫ (colIso A hδ n).hom ≫ (λ_ (obj δ 1)).inv ▷ obj δ n := by
  show (α_ (obj δ n) (𝟙_ _) (obj δ 1)).inv ≫ ((ρ_ (obj δ n)).hom ≫ (λ_ (obj δ n)).inv) ▷ obj δ 1 ≫
    (α_ (𝟙_ _) (obj δ n) (obj δ 1)).hom ≫ (𝟙_ _) ◁ (colIso A hδ n).hom ≫
    (α_ (𝟙_ _) (obj δ 1) (obj δ n)).inv = _
  monoidal

/-- `β_{n,1}` is the column crossing `colIso n`. -/
theorem brIso_one (n : ℕ) : (brIso A hδ n 1).hom = (colIso A hδ n).hom := by
  rw [brIso_one_aux, lam_one_inv, lam_one_hom]
  erw [MonoidalCategory.whiskerLeft_id, MonoidalCategory.id_whiskerRight, Category.id_comp,
    Category.comp_id]

/-- Coherence form of `colIso 1`. -/
theorem colIso_one_aux : (colIso A hδ 1).hom =
    (λ_ (obj δ 1)).hom ▷ obj δ 1 ≫ (sigK A hδ).hom ≫ obj δ 1 ◁ (λ_ (obj δ 1)).inv := by
  show (α_ (𝟙_ _) (obj δ 1) (obj δ 1)).hom ≫ (𝟙_ _) ◁ (sigK A hδ).hom ≫
    (α_ (𝟙_ _) (obj δ 1) (obj δ 1)).inv ≫ ((λ_ (obj δ 1)).hom ≫ (ρ_ (obj δ 1)).inv) ▷ obj δ 1 ≫
    (α_ (obj δ 1) (𝟙_ _) (obj δ 1)).hom = _
  monoidal

/-- One strand over one strand is the Kauffman crossing. -/
theorem colIso_one : (colIso A hδ 1).hom = (sigK A hδ).hom := by
  rw [colIso_one_aux, lam_one_hom, lam_one_inv]
  erw [MonoidalCategory.whiskerLeft_id, MonoidalCategory.id_whiskerRight, Category.id_comp,
    Category.comp_id]

/-- `b X | = colIso X.n`. -/
theorem bK_one (X : TLCat K δ) : bK A hδ X (obj δ 1) = (colIso A hδ X.n).hom := brIso_one A hδ X.n

/-- `b | | = σ`. -/
theorem bK_I_I : bK A hδ (obj δ 1) (obj δ 1) = (sigK A hδ).hom := by
  rw [bK_one]; exact colIso_one A hδ

/-- `b X 𝟙` is the unitor composite (the `m = 0` case of `brIso`). -/
theorem bK_unit_right (X : TLCat K δ) : bK A hδ X (𝟙_ _) = (ρ_ X).hom ≫ (λ_ X).inv := rfl

/-- `b 𝟙 |` is the unitor composite (the `n = 0` case of `colIso`). -/
theorem bK_unit_one : bK A hδ (𝟙_ _) (obj δ 1) = (λ_ (obj δ 1)).hom ≫ (ρ_ (obj δ 1)).inv := by
  rw [bK_one]; rfl

/-- **The first hexagon at `Z = |`** is the recursion step of `brIso`. -/
theorem hexF_one (X W : TLCat K δ) : HexF (bK A hδ) X W (obj δ 1) := by
  unfold HexF
  rw [bK_one]
  rfl

/-- `b X` reads `Y ⊗ (Z ⊗ |)` and `(Y ⊗ Z) ⊗ |` alike: the two strand counts are definitionally equal. -/
theorem bK_assoc_right (X Y Z : TLCat K δ) : bK A hδ X (Y ⊗ (Z ⊗ obj δ 1)) =
    X ◁ (α_ Y Z (obj δ 1)).inv ≫ bK A hδ X ((Y ⊗ Z) ⊗ obj δ 1) ≫ (α_ Y Z (obj δ 1)).hom ▷ X := by
  rw [assoc_one_inv, assoc_one_hom]
  erw [MonoidalCategory.whiskerLeft_id, MonoidalCategory.id_whiskerRight, Category.id_comp,
    Category.comp_id]
  rfl

/-- `b X` reads `Y ⊗ 𝟙` as `Y`. -/
theorem bK_rho_right (X Y : TLCat K δ) : bK A hδ X (Y ⊗ 𝟙_ _) =
    X ◁ (ρ_ Y).hom ≫ bK A hδ X Y ≫ (ρ_ Y).inv ▷ X := by
  rw [rho_hom, rho_inv]
  erw [MonoidalCategory.whiskerLeft_id, MonoidalCategory.id_whiskerRight, Category.id_comp,
    Category.comp_id]
  rfl

/-- **The second hexagon at `Y = Z = |`** is the recursion step of `colIso`. -/
theorem hexR_one_one (W : TLCat K δ) : HexR (bK A hδ) W (obj δ 1) (obj δ 1) := by
  unfold HexR
  rw [bK_I_I]
  simp only [bK_one]
  rfl

/-- `b _ |` reads `X ⊗ (Y ⊗ |)` and `(X ⊗ Y) ⊗ |` alike. -/
theorem bK_assoc_left (X Y : TLCat K δ) : bK A hδ (X ⊗ (Y ⊗ obj δ 1)) (obj δ 1) =
    (α_ X Y (obj δ 1)).inv ▷ obj δ 1 ≫ bK A hδ ((X ⊗ Y) ⊗ obj δ 1) (obj δ 1) ≫
      obj δ 1 ◁ (α_ X Y (obj δ 1)).hom := by
  rw [assoc_one_inv, assoc_one_hom]
  erw [MonoidalCategory.whiskerLeft_id, MonoidalCategory.id_whiskerRight, Category.id_comp,
    Category.comp_id]
  rfl

/-- `b _ |` reads `X ⊗ 𝟙` as `X`. -/
theorem bK_rho_left (X : TLCat K δ) : bK A hδ (X ⊗ 𝟙_ _) (obj δ 1) =
    (ρ_ X).hom ▷ obj δ 1 ≫ bK A hδ X (obj δ 1) ≫ obj δ 1 ◁ (ρ_ X).inv := by
  rw [rho_hom, rho_inv]
  erw [MonoidalCategory.whiskerLeft_id, MonoidalCategory.id_whiskerRight, Category.id_comp,
    Category.comp_id]
  rfl

/-- **The first hexagon** `β_{X, Y ⊗ Z} = (β_{X,Y} ⊗ 1)(1 ⊗ β_{X,Z})` (with associators), by
induction on the strand count of `Z`: for `Z ⊗ |` it is the defining recursion of `brIso`. -/
theorem hexF_all (X Y Z : TLCat K δ) : HexF (bK A hδ) X Y Z := by
  refine obj_induction (P := fun Z => HexF (bK A hδ) X Y Z) ?_ ?_ Z
  · exact hexF_unit (bK_rho_right A hδ X Y) (bK_unit_right A hδ X)
  · intro Z h
    exact hexF_succ (hexF_one A hδ X) (bK_assoc_right A hδ X Y Z) h

/-- The second hexagon at `Z = |`, by induction on `Y`. -/
theorem hexR_one (X Y : TLCat K δ) : HexR (bK A hδ) X Y (obj δ 1) := by
  refine obj_induction (P := fun Y => HexR (bK A hδ) X Y (obj δ 1)) ?_ ?_ Y
  · exact hexR_I_unit (bK_rho_left A hδ X) (bK_unit_one A hδ)
  · intro Y h
    exact hexR_I_succ (hexR_one_one A hδ) (bK_assoc_left A hδ X Y) h

/-- **The second hexagon** `β_{X ⊗ Y, Z} = (1 ⊗ β_{Y,Z})(β_{X,Z} ⊗ 1)` (with associators), by
induction on the strand count of `Z`. The step exchanges two crossings acting on disjoint strands
(`whisker_exchange`); no braid relation is used. -/
theorem hexR_all (X Y Z : TLCat K δ) : HexR (bK A hδ) X Y Z := by
  refine obj_induction (P := fun Z => HexR (bK A hδ) X Y Z) ?_ ?_ Z
  · exact hexR_unit (bK_unit_right A hδ)
  · intro Z h
    exact hexR_succ (hexF_one A hδ) (hexR_one A hδ X Y) h

/-- The unit braids trivially from the left: `b 𝟙 Y = λ ≫ ρ⁻¹`. -/
theorem bK_unit_left (Y : TLCat K δ) : bK A hδ (𝟙_ _) Y = (λ_ Y).hom ≫ (ρ_ Y).inv := by
  refine obj_induction (P := fun Y => bK A hδ (𝟙_ _) Y = (λ_ Y).hom ≫ (ρ_ Y).inv) ?_ ?_ Y
  · exact braid_unit_unit (bK_unit_right A hδ _)
  · intro Y h
    exact braid_unit_left_succ (hexF_one A hδ _ _) h (bK_unit_one A hδ)

end TLBraid

/-! ## Small diagrams on one and three strands -/

section Small

open RTL RTL.Assoc

/-- `∪ ⊗ |`. -/
def dCupL : TLDiagram 1 3 := tensD (Cup 0) (TLDiagram.id 1)
/-- `| ⊗ ∪`. -/
def dCupR : TLDiagram 1 3 := tensD (TLDiagram.id 1) (Cup 0)
/-- `∩ ⊗ |`. -/
def dCapL : TLDiagram 3 1 := tensD (Cap 0) (TLDiagram.id 1)
/-- `| ⊗ ∩`. -/
def dCapR : TLDiagram 3 1 := tensD (TLDiagram.id 1) (Cap 0)

/-- The zigzag `(| ⊗ ∪)(∩ ⊗ |) = |` on diagrams, with no closed loop. -/
theorem snake1 : dCupR.comp dCapL = some (TLDiagram.id 1, 0) := by decide
/-- The zigzag `(∪ ⊗ |)(| ⊗ ∩) = |` on diagrams, with no closed loop. -/
theorem snake2 : dCupL.comp dCapR = some (TLDiagram.id 1, 0) := by decide
/-- Stackings of `U₁`, `U₂` with a cup or cap on three strands: a loop closes when the generator caps the cup (resp. cups the cap), and otherwise a snake straightens. -/
theorem cupL_U0 : dCupL.comp (U 3 0 (by omega)) = some (dCupL, 1) := by decide
theorem cupL_U1 : dCupL.comp (U 3 1 (by omega)) = some (dCupR, 0) := by decide
theorem cupR_U0 : dCupR.comp (U 3 0 (by omega)) = some (dCupL, 0) := by decide
theorem cupR_U1 : dCupR.comp (U 3 1 (by omega)) = some (dCupR, 1) := by decide
theorem U0_capL : (U 3 0 (by omega)).comp dCapL = some (dCapL, 1) := by decide
theorem U1_capL : (U 3 1 (by omega)).comp dCapL = some (dCapR, 0) := by decide
theorem U0_capR : (U 3 0 (by omega)).comp dCapR = some (dCapL, 0) := by decide
theorem U1_capR : (U 3 1 (by omega)).comp dCapR = some (dCapR, 1) := by decide

/-- `| ⊗ … ⊗ | ⊗ U₁` (`i` strands on the left) is the generator `Uᵢ` on `i + 2` strands. -/
theorem tensD_id_U2 (i : ℕ) : tensD (TLDiagram.id i) (U 2 0 (by omega)) = U (i + 2) i (by omega) := by
  refine ext_partner fun p hp => ?_
  rw [partner_tensD _ _ hp]
  simp only [U]
  rw [partner_mkD hp]
  unfold tensPi
  split_ifs with h1 h2
  · rw [partner_id (by omega)]; unfold tsh sw4; split_ifs <;> omega
  · rw [partner_mkD (by omega)]; unfold sw4; split_ifs <;> omega
  · rw [partner_id (by omega)]; unfold tsh sw4; split_ifs <;> omega

end Small

/-! ## Linearity of whiskering, the exact pairing `| ⊣ |`, and generation by cups and caps -/

section Gen

open RTL RTL.Assoc
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- Whiskering on the right is juxtaposition with an identity. -/
theorem whiskerRight_eq {X Y : TLCat K δ} (f : X ⟶ Y) (Z : TLCat K δ) :
    f ▷ Z = tensL δ (n := X.n) (m := Y.n) f (𝟙 (obj δ Z.n)) := rfl

/-- Whiskering on the left is juxtaposition with an identity. -/
theorem whiskerLeft_eq (Z : TLCat K δ) {X Y : TLCat K δ} (f : X ⟶ Y) :
    Z ◁ f = tensL δ (𝟙 (obj δ Z.n)) (n' := X.n) (m' := Y.n) f := rfl

/-- Whiskering is additive: `tensL` is bilinear. -/
noncomputable instance : MonoidalPreadditive (TLCat K δ) where
  whiskerLeft_zero := by intros; simp only [whiskerLeft_eq, map_zero]
  zero_whiskerRight := by intros; simp only [whiskerRight_eq, map_zero, LinearMap.zero_apply]
  whiskerLeft_add := by intros; simp only [whiskerLeft_eq, map_add]
  add_whiskerRight := by intros; simp only [whiskerRight_eq, map_add, LinearMap.add_apply]

noncomputable instance : MonoidalLinear K (TLCat K δ) where
  whiskerLeft_smul := by intros; simp only [whiskerLeft_eq, map_smul]
  smul_whiskerRight := by intros; simp only [whiskerRight_eq, map_smul, LinearMap.smul_apply]

/-- Whiskering a diagram on the left juxtaposes the identity diagram. -/
theorem wl_dg (k : ℕ) {n m : ℕ} (d : TLDiagram n m) :
    obj δ k ◁ dg (δ := δ) d = dg (δ := δ) (tensD (TLDiagram.id k) d) := by
  show tensL δ (𝟙 (obj δ k)) (dg d) = _
  rw [id_eq_dg, tensL_dg_dg]

/-- Whiskering a diagram on the right juxtaposes the identity diagram. -/
theorem wr_dg (k : ℕ) {n m : ℕ} (d : TLDiagram n m) :
    dg (δ := δ) d ▷ obj δ k = dg (δ := δ) (tensD d (TLDiagram.id k)) := by
  show tensL δ (dg d) (𝟙 (obj δ k)) = _
  rw [id_eq_dg, tensL_dg_dg]

/-- `∪ ⊗ |`, `| ⊗ ∪`, `∩ ⊗ |`, `| ⊗ ∩` as basis morphisms. -/
theorem cup_wr : cupH (δ := δ) 0 ▷ obj δ 1 = dg dCupL := wr_dg 1 _
theorem cup_wl : obj δ 1 ◁ cupH (δ := δ) 0 = dg dCupR := wl_dg 1 _
theorem cap_wr : capH (δ := δ) 0 ▷ obj δ 1 = dg dCapL := wr_dg 1 _
theorem cap_wl : obj δ 1 ◁ capH (δ := δ) 0 = dg dCapR := wl_dg 1 _

/-- The zigzags as morphisms. -/
theorem dg_snake1 : dg (δ := δ) dCupR ≫ dg dCapL = 𝟙 (obj δ 1) := by
  rw [dg_comp snake1, pow_zero, one_smul, id_eq_dg]
theorem dg_snake2 : dg (δ := δ) dCupL ≫ dg dCapR = 𝟙 (obj δ 1) := by
  rw [dg_comp snake2, pow_zero, one_smul, id_eq_dg]

/-- **One strand is self-dual**: the cup `0 → 2` and the cap `2 → 0` satisfy the two zigzag
(snake) identities, each a stacking of two diagrams on three strands with no closed loop. -/
noncomputable instance : ExactPairing (obj δ 1) (obj δ 1) where
  coevaluation' := cupH 0
  evaluation' := capH 0
  coevaluation_evaluation' := by
    rw [assoc_one_inv, rho_hom, lam_one_inv]
    erw [Category.id_comp, Category.comp_id, cup_wl, cap_wr]
    exact dg_snake1
  evaluation_coevaluation' := by
    rw [assoc_one_hom, lam_one_hom, rho_inv]
    erw [Category.id_comp, Category.comp_id, cup_wr, cap_wl]
    exact dg_snake2

/-- Morphisms between strand counts of different parity vanish: there is no diagram. -/
theorem hom_zero_of_odd {n m : ℕ} (h : (n + m) % 2 = 1) (f : obj δ n ⟶ obj δ m) : f = 0 := by
  funext d
  have : Fintype.card (TLDiagram n m) = 0 := by rw [card_general, if_neg (by omega)]
  exact ((Fintype.card_eq_zero_iff.mp this).false d).elim

/-- `Uᵢ` on `i + 2` strands is `i` strands beside the cap followed by the cup. -/
theorem Uh_eq_wl (i : ℕ) : Uh (δ := δ) (i + 2) i (by omega) = obj δ i ◁ (capH 0 ≫ cupH 0) := by
  rw [dg_comp Cap_comp_Cup, pow_zero, one_smul]
  erw [wl_dg, tensD_id_U2]

/-- `Uᵢ` on `N + 1` strands is `Uᵢ` on `N` strands beside one strand. -/
theorem Uh_succ {N i : ℕ} (h : i + 1 < N) :
    Uh (δ := δ) (N + 1) i (by omega) = Uh (δ := δ) N i h ▷ obj δ 1 := by
  erw [wr_dg, ← addD_eq_tensD, addD_U]

/-- **Generation.** A property of morphisms of `TLCat K δ` that holds for the cup `0 → 2` and the
cap `2 → 0`, and is stable under identities, composition, sums, scalars and juxtaposition with an
object on either side, holds for every morphism.

Why: `Uᵢ = i ⊗ (cap ≫ cup) ⊗ …`, so every generator has the property; a square diagram is a
product of generators (`dg_mem_range`); a morphism is a combination of diagrams; a rectangular
morphism `n → m` with `n < m` is the bending `(1 ⊗ cup) ≫ (g ⊗ 1)` of a morphism
`g : n + 1 → m − 1` (and dually with the cap when `n > m`), by the zigzag identities
(`tensorRightHomEquiv` of the exact pairing), which reduces `|n − m|` by two. Morphisms between
strand counts of different parity are zero. -/
theorem generated (P : ∀ {X Y : TLCat K δ}, (X ⟶ Y) → Prop)
    (hcomp : ∀ {X Y Z : TLCat K δ} (f : X ⟶ Y) (g : Y ⟶ Z), P f → P g → P (f ≫ g))
    (hid : ∀ X : TLCat K δ, P (𝟙 X))
    (hadd : ∀ {X Y : TLCat K δ} (f g : X ⟶ Y), P f → P g → P (f + g))
    (hsmul : ∀ {X Y : TLCat K δ} (r : K) (f : X ⟶ Y), P f → P (r • f))
    (hzero : ∀ X Y : TLCat K δ, P (0 : X ⟶ Y))
    (hwr : ∀ {X Y : TLCat K δ} (f : X ⟶ Y) (W : TLCat K δ), P f → P (f ▷ W))
    (hwl : ∀ {X Y : TLCat K δ} (f : X ⟶ Y) (W : TLCat K δ), P f → P (W ◁ f))
    (hcup : P (cupH (δ := δ) 0)) (hcap : P (capH (δ := δ) 0)) :
    ∀ {X Y : TLCat K δ} (f : X ⟶ Y), P f := by
  -- sums
  have hsum : ∀ {X Y : TLCat K δ} {ι : Type} (s : Finset ι) (F : ι → (X ⟶ Y)),
      (∀ i, P (F i)) → P (∑ i ∈ s, F i) := fun s F hF =>
    Finset.sum_induction F (fun g => P g) (fun a b ha hb => hadd a b ha hb) (hzero _ _)
      (fun i _ => hF i)
  have hdg : ∀ {n m : ℕ}, (∀ d : TLDiagram n m, P (dg (δ := δ) d)) →
      ∀ f : obj δ n ⟶ obj δ m, P f := fun h f => by
    rw [eq_sum_dg δ f]; exact hsum _ _ fun d => hsmul _ _ (h d)
  -- generators
  have hU : ∀ (N i : ℕ) (h : i + 1 < N), P (Uh (δ := δ) N i h) := by
    intro N i h
    obtain ⟨k, rfl⟩ : ∃ k, N = i + 2 + k := ⟨N - (i + 2), by omega⟩
    induction k with
    | zero => rw [Uh_eq_wl]; exact hwl _ _ (hcomp _ _ hcap hcup)
    | succ k ih =>
      show P (Uh (i + 2 + k + 1) i (by omega))
      rw [Uh_succ (N := i + 2 + k) (by omega)]; exact hwr _ _ (ih (by omega))
  have hEnd : ∀ (n : ℕ) (x : TLFin K δ n), P (toEnd δ n x).asHom := by
    intro n x
    induction mem_adjoin_e x using Algebra.adjoin_induction with
    | mem y hy =>
      obtain ⟨i, rfl⟩ := hy
      rw [toEnd_e]; exact hU _ _ _
    | algebraMap r =>
      rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, End.smul_asHom]
      exact hsmul r _ (hid _)
    | add x y _ _ hx hy => rw [map_add, toEnd_add_asHom]; exact hadd _ _ hx hy
    | mul x y _ _ hx hy => rw [toEnd_mul]; exact hcomp _ _ hy hx
  have hsq : ∀ (N : ℕ) (f : obj δ N ⟶ obj δ N), P f := by
    intro N
    refine hdg fun d => ?_
    cases N with
    | zero =>
      have : d = TLDiagram.id 0 := TLDiagram.ext' (by
        have h1 := d.len; have h2 := (TLDiagram.id 0).len
        rw [List.length_eq_zero_iff.mp h1, List.length_eq_zero_iff.mp h2])
      rw [this, ← id_eq_dg]; exact hid _
    | succ n =>
      obtain ⟨x, hx⟩ := dg_mem_range δ n d
      rw [show dg (δ := δ) d = (toEnd δ n x).asHom from (congrArg End.asHom hx).symm]
      exact hEnd n x
  have hρi : ∀ X : TLCat K δ, P (ρ_ X).inv := fun X => by rw [rho_inv]; exact hid _
  have hρh : ∀ X : TLCat K δ, P (ρ_ X).hom := fun X => by rw [rho_hom]; exact hid _
  have hαi : ∀ X Y : TLCat K δ, P (α_ X Y (obj δ 1)).inv := fun X Y => by
    rw [assoc_one_inv]; exact hid _
  have hαh : ∀ X Y : TLCat K δ, P (α_ X Y (obj δ 1)).hom := fun X Y => by
    rw [assoc_one_hom]; exact hid _
  have key : ∀ k n m : ℕ, (n - m) + (m - n) = k → ∀ f : obj δ n ⟶ obj δ m, P f := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      intro n m hk f
      by_cases hpar : (n + m) % 2 = 1
      · rw [hom_zero_of_odd hpar f]; exact hzero _ _
      rcases lt_trichotomy n m with hnm | rfl | hnm
      · -- bend the last top point down with the cap: `f = (1 ⊗ cup) ≫ (g ⊗ 1)`
        obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
        let E := tensorRightHomEquiv (obj δ n) (obj δ 1) (obj δ 1) (obj δ m')
        have hg := ih (m' - (n + 1)) (by omega) (n + 1) m' (by omega) (E.symm f)
        have hf : f = E (E.symm f) := (E.apply_symm_apply f).symm
        rw [hf]
        exact hcomp _ _ (hρi _) (hcomp _ _ (hwl _ _ hcup) (hcomp _ _ (hαi _ _) (hwr _ _ hg)))
      · exact hsq n f
      · -- bend the last bottom point up with the cup: `f = (g ⊗ 1) ≫ (1 ⊗ cap)`
        obtain ⟨n', rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
        let E := tensorRightHomEquiv (obj δ n') (obj δ 1) (obj δ 1) (obj δ m)
        have hg := ih (n' - (m + 1)) (by omega) n' (m + 1) (by omega) (E f)
        have hf : f = E.symm (E f) := (E.symm_apply_apply f).symm
        rw [hf]
        exact hcomp _ _ (hwr _ _ hg) (hcomp _ _ (hαh _ _) (hcomp _ _ (hwl _ _ hcap) (hρh _)))
  intro X Y f
  exact key _ X.n Y.n rfl f

end Gen

/-! ## Cups and caps slide through the crossing -/

section Slides

open RTL RTL.Assoc

universe u

variable {K : Type u} [CommRing K] {δ : K} (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

/-- The stackings above as morphisms, with `δ` for each closed loop. -/
@[reassoc] theorem cupL_Uh0 : dg (δ := δ) dCupL ≫ Uh 3 0 (by omega) = δ • dg dCupL := by
  rw [dg_comp cupL_U0, pow_one]
@[reassoc] theorem cupL_Uh1 : dg (δ := δ) dCupL ≫ Uh 3 1 (by omega) = dg dCupR := by
  rw [dg_comp cupL_U1, pow_zero, one_smul]
@[reassoc] theorem cupR_Uh0 : dg (δ := δ) dCupR ≫ Uh 3 0 (by omega) = dg dCupL := by
  rw [dg_comp cupR_U0, pow_zero, one_smul]
@[reassoc] theorem cupR_Uh1 : dg (δ := δ) dCupR ≫ Uh 3 1 (by omega) = δ • dg dCupR := by
  rw [dg_comp cupR_U1, pow_one]
theorem Uh0_capL : Uh (δ := δ) 3 0 (by omega) ≫ dg dCapL = δ • dg dCapL := by
  rw [dg_comp U0_capL, pow_one]
theorem Uh1_capL : Uh (δ := δ) 3 1 (by omega) ≫ dg dCapL = dg dCapR := by
  rw [dg_comp U1_capL, pow_zero, one_smul]
theorem Uh0_capR : Uh (δ := δ) 3 0 (by omega) ≫ dg dCapR = dg dCapL := by
  rw [dg_comp U0_capR, pow_zero, one_smul]
theorem Uh1_capR : Uh (δ := δ) 3 1 (by omega) ≫ dg dCapR = δ • dg dCapR := by
  rw [dg_comp U1_capR, pow_one]

variable (δ) in
/-- `| ⊗ σ` on three strands. -/
noncomputable def kL : obj δ 3 ⟶ obj δ 3 := (A : K) • 𝟙 _ + ((A⁻¹ : Kˣ) : K) • Uh 3 1 (by omega)

variable (δ) in
/-- `σ ⊗ |` on three strands. -/
noncomputable def kR : obj δ 3 ⟶ obj δ 3 := (A : K) • 𝟙 _ + ((A⁻¹ : Kˣ) : K) • Uh 3 0 (by omega)

/-- `| ⊗ σ = A + A⁻¹U₂` (`id_tens_kauf`). -/
theorem sig_wl : obj δ 1 ◁ (sigK A hδ).hom = kL δ A := id_tens_kauf A

/-- `σ ⊗ | = A + A⁻¹U₁` (`kauf_tens_id`). -/
theorem sig_wr : (sigK A hδ).hom ▷ obj δ 1 = kR δ A := kauf_tens_id A

/-- Composing with an associator that is an identity of strand counts. -/
theorem assoc_inv_comp {X Y W : TLCat K δ} (f : (X ⊗ Y) ⊗ obj δ 1 ⟶ W) :
    (α_ X Y (obj δ 1)).inv ≫ f = f := Category.id_comp f
theorem assoc_hom_comp {X Y W : TLCat K δ} (f : X ⊗ (Y ⊗ obj δ 1) ⟶ W) :
    (α_ X Y (obj δ 1)).hom ≫ f = f := Category.id_comp f
theorem comp_assoc_inv {X Y W : TLCat K δ} (f : W ⟶ X ⊗ (Y ⊗ obj δ 1)) :
    f ≫ (α_ X Y (obj δ 1)).inv = f := Category.comp_id f
theorem comp_assoc_hom {X Y W : TLCat K δ} (f : W ⟶ (X ⊗ Y) ⊗ obj δ 1) :
    f ≫ (α_ X Y (obj δ 1)).hom = f := Category.comp_id f

/-- Two strands over one: the crossing on strands `1, 2`, then on strands `0, 1`. -/
theorem bK_two_one : bK A hδ (obj δ 2) (obj δ 1) = kL δ A ≫ kR δ A := by
  rw [bK_one]
  show (α_ (obj δ 1) (obj δ 1) (obj δ 1)).hom ≫ obj δ 1 ◁ (sigK A hδ).hom ≫
    (α_ (obj δ 1) (obj δ 1) (obj δ 1)).inv ≫ (colIso A hδ 1).hom ▷ obj δ 1 ≫
    (α_ (obj δ 1) (obj δ 1) (obj δ 1)).hom = _
  rw [colIso_one, assoc_hom_comp, assoc_inv_comp, comp_assoc_hom, sig_wl, sig_wr]

/-- One strand over two: the crossing on strands `0, 1`, then on strands `1, 2`. -/
theorem bK_one_two : bK A hδ (obj δ 1) (obj δ 2) = kR δ A ≫ kL δ A := by
  show (α_ (obj δ 1) (obj δ 1) (obj δ 1)).inv ≫ (brIso A hδ 1 1).hom ▷ obj δ 1 ≫
    (α_ (obj δ 1) (obj δ 1) (obj δ 1)).hom ≫ obj δ 1 ◁ (colIso A hδ 1).hom ≫
    (α_ (obj δ 1) (obj δ 1) (obj δ 1)).inv = _
  rw [brIso_one, colIso_one, assoc_inv_comp, assoc_hom_comp, comp_assoc_inv, sig_wl, sig_wr]

/-- The empty block braids trivially with one strand. -/
theorem bK_zero_one : bK A hδ (obj δ 0) (obj δ 1) = 𝟙 (obj δ 1) := by
  show bK A hδ (𝟙_ _) (obj δ 1) = _
  rw [bK_unit_one, lam_one_hom, rho_inv]
  exact Category.id_comp _

/-- One strand braids trivially with the empty block. -/
theorem bK_one_zero : bK A hδ (obj δ 1) (obj δ 0) = 𝟙 (obj δ 1) := by
  show bK A hδ (obj δ 1) (𝟙_ _) = _
  rw [bK_unit_right, rho_hom, lam_one_inv]
  exact Category.id_comp _

include hδ in
/-- `(∪ ⊗ |)(| ⊗ σ)(σ ⊗ |) = | ⊗ ∪`: the terms on `∪ ⊗ |` carry `A² + A⁻² + δ = 0`. -/
theorem cupL_kk : dg (δ := δ) dCupL ≫ kL δ A ≫ kR δ A = dg dCupR := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  simp only [kL, kR, Preadditive.comp_add, Preadditive.add_comp, Linear.comp_smul,
    Linear.smul_comp, Category.comp_id, Category.id_comp, cupL_Uh0, cupL_Uh1, cupR_Uh0,
    cupL_Uh1_assoc, smul_smul]
  match_scalars <;> first
    | linear_combination hab
    | linear_combination (-1 : K) * hab
    | linear_combination δ * hab + hδ

include hδ in
/-- `(| ⊗ ∪)(σ ⊗ |)(| ⊗ σ) = ∪ ⊗ |`. -/
theorem cupR_kk : dg (δ := δ) dCupR ≫ kR δ A ≫ kL δ A = dg dCupL := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  simp only [kL, kR, Preadditive.comp_add, Preadditive.add_comp, Linear.comp_smul,
    Linear.smul_comp, Category.comp_id, Category.id_comp, cupL_Uh1, cupR_Uh0, cupR_Uh1,
    cupR_Uh0_assoc, smul_smul]
  match_scalars <;> first
    | linear_combination hab
    | linear_combination (-1 : K) * hab
    | linear_combination δ * hab + hδ

include hδ in
/-- `(| ⊗ σ)(σ ⊗ |)(| ⊗ ∩) = ∩ ⊗ |`. -/
theorem kk_capR : (kL δ A ≫ kR δ A) ≫ dg dCapR = dg (δ := δ) dCapL := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  simp only [kL, kR, Category.assoc, Preadditive.comp_add, Preadditive.add_comp,
    Linear.comp_smul, Linear.smul_comp, Category.comp_id, Category.id_comp, Uh0_capR, Uh1_capR,
    Uh1_capL, smul_smul]
  match_scalars <;> first
    | linear_combination hab
    | linear_combination (-1 : K) * hab
    | linear_combination δ * hab + hδ

include hδ in
/-- `(σ ⊗ |)(| ⊗ σ)(∩ ⊗ |) = | ⊗ ∩`. -/
theorem kk_capL : (kR δ A ≫ kL δ A) ≫ dg dCapL = dg (δ := δ) dCapR := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  simp only [kL, kR, Category.assoc, Preadditive.comp_add, Preadditive.add_comp,
    Linear.comp_smul, Linear.smul_comp, Category.comp_id, Category.id_comp, Uh0_capL, Uh0_capR,
    Uh1_capL, smul_smul]
  match_scalars <;> first
    | linear_combination hab
    | linear_combination (-1 : K) * hab
    | linear_combination δ * hab + hδ

include hδ in
/-- **The cup slides under a strand**: `(∪ ⊗ |) ≫ β_{2,1} = β_{0,1} ≫ (| ⊗ ∪)`. -/
theorem natL_cup : NatL (bK A hδ) (cupH (δ := δ) 0) (obj δ 1) := by
  unfold NatL
  rw [cup_wr, cup_wl, bK_zero_one]
  erw [bK_two_one]
  exact (cupL_kk A hδ).trans (Category.id_comp _).symm

include hδ in
/-- **The cap slides under a strand**: `(∩ ⊗ |) ≫ β_{0,1} = β_{2,1} ≫ (| ⊗ ∩)`. -/
theorem natL_cap : NatL (bK A hδ) (capH (δ := δ) 0) (obj δ 1) := by
  unfold NatL
  rw [cap_wr, cap_wl, bK_zero_one]
  erw [bK_two_one]
  exact (Category.comp_id _).trans (kk_capR A hδ).symm

include hδ in
/-- **A strand crosses over a cup**: `(| ⊗ ∪) ≫ β_{1,2} = β_{1,0} ≫ (∪ ⊗ |)`. -/
theorem natR_cup : NatR (bK A hδ) (obj δ 1) (cupH (δ := δ) 0) := by
  unfold NatR
  rw [cup_wr, cup_wl, bK_one_zero]
  erw [bK_one_two]
  exact (cupR_kk A hδ).trans (Category.id_comp _).symm

include hδ in
/-- **A strand crosses over a cap**: `(| ⊗ ∩) ≫ β_{1,0} = β_{1,2} ≫ (∩ ⊗ |)`. -/
theorem natR_cap : NatR (bK A hδ) (obj δ 1) (capH (δ := δ) 0) := by
  unfold NatR
  rw [cap_wr, cap_wl, bK_one_zero]
  erw [bK_one_two]
  exact (Category.comp_id _).trans (kk_capL A hδ).symm

end Slides

/-! ## Naturality and the braided structure -/

section Braided

universe u

variable {K : Type u} [CommRing K] {δ : K} (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

include hδ in
/-- **Naturality in the left variable**, for every morphism of `TLCat K δ`. The property
`∀ Z, (f ⊗ Z) ≫ β = β ≫ (Z ⊗ f)` is stable under composition, sums, scalars, and juxtaposition
on either side (the second hexagon, `natL_whiskerLeft`, `natL_whiskerRight`); for the cup and the
cap it reduces, by the first hexagon, to `Z = |` (`natL_tensor`), which is the slide
`natL_cup`, `natL_cap`. Generation (`generated`) concludes. -/
theorem natL_all {X X' : TLCat K δ} (f : X ⟶ X') (Z : TLCat K δ) : NatL (bK A hδ) f Z := by
  have hgen : ∀ {X X' : TLCat K δ} (g : X ⟶ X'), NatL (bK A hδ) g (obj δ 1) →
      ∀ Z, NatL (bK A hδ) g Z := fun g h Z =>
    obj_induction (P := fun Z => NatL (bK A hδ) g Z) (natL_unit (bK_unit_right A hδ))
      (fun Z hZ => natL_tensor (hexF_all A hδ _ _ _) (hexF_all A hδ _ _ _) hZ h) Z
  refine generated (P := fun {X X'} f => ∀ Z, NatL (bK A hδ) f Z) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ f Z
  · exact fun f g hf hg Z => natL_comp (hf Z) (hg Z)
  · exact fun X Z => natL_id
  · intro X Y f g hf hg Z
    unfold NatL at *
    rw [MonoidalPreadditive.add_whiskerRight, MonoidalPreadditive.whiskerLeft_add,
      Preadditive.add_comp, Preadditive.comp_add, hf, hg]
  · intro X Y r f hf Z
    unfold NatL at *
    rw [MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp,
      Linear.comp_smul, hf]
  · intro X Y Z
    unfold NatL
    rw [MonoidalPreadditive.zero_whiskerRight, MonoidalPreadditive.whiskerLeft_zero,
      Limits.zero_comp, Limits.comp_zero]
  · exact fun f W hf Z => natL_whiskerRight (hexR_all A hδ) hf W Z
  · exact fun f W hf Z => natL_whiskerLeft (hexR_all A hδ) hf W Z
  · exact hgen _ (natL_cup A hδ)
  · exact hgen _ (natL_cap A hδ)

include hδ in
/-- **Naturality in the right variable**, for every morphism: the same argument with the roles
of the two hexagons exchanged, and the slides `natR_cup`, `natR_cap`. -/
theorem natR_all {Y Y' : TLCat K δ} (g : Y ⟶ Y') (X : TLCat K δ) : NatR (bK A hδ) X g := by
  have hgen : ∀ {Y Y' : TLCat K δ} (g : Y ⟶ Y'), NatR (bK A hδ) (obj δ 1) g →
      ∀ X, NatR (bK A hδ) X g := fun g h X =>
    obj_induction (P := fun X => NatR (bK A hδ) X g) (natR_unit (bK_unit_left A hδ))
      (fun X hX => natR_tensor (hexR_all A hδ _ _ _) (hexR_all A hδ _ _ _) hX h) X
  refine generated (P := fun {Y Y'} g => ∀ X, NatR (bK A hδ) X g) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ g X
  · exact fun f g hf hg X => natR_comp (hf X) (hg X)
  · exact fun Y X => natR_id
  · intro Y Y' f g hf hg X
    unfold NatR at *
    rw [MonoidalPreadditive.add_whiskerRight, MonoidalPreadditive.whiskerLeft_add,
      Preadditive.add_comp, Preadditive.comp_add, hf, hg]
  · intro Y Y' r f hf X
    unfold NatR at *
    rw [MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp,
      Linear.comp_smul, hf]
  · intro Y Y' X
    unfold NatR
    rw [MonoidalPreadditive.zero_whiskerRight, MonoidalPreadditive.whiskerLeft_zero,
      Limits.zero_comp, Limits.comp_zero]
  · exact fun f W hf X => natR_whiskerRight (hexF_all A hδ) hf X W
  · exact fun f W hf X => natR_whiskerLeft (hexF_all A hδ) hf X W
  · exact hgen _ (natR_cup A hδ)
  · exact hgen _ (natR_cap A hδ)

/-- **M10 part 1, the braiding: `TLCat K δ` is a braided monoidal category** with the Kauffman
braiding `σ = A·1 + A⁻¹·U` on one strand over one strand, for a unit `A` with
`δ = −(A² + A⁻²)`. The braiding of `n` strands over `m` strands is the positive braid word
`brIso n m` (`n` over one strand `m` times; `n` over one strand is `σ` applied `n` times).
Hexagons: `hexF_all`, `hexR_all`. Naturality: `natL_all`, `natR_all`. The braiding is not
symmetric (`braiding_sq_ne_id_rat`). -/
noncomputable def kaufBraided : BraidedCategory (TLCat K δ) where
  braiding X Y := brIso A hδ X.n Y.n
  braiding_naturality_right X _ _ f := natR_all A hδ f X
  braiding_naturality_left f Z := natL_all A hδ f Z
  hexagon_forward X Y Z := by
    show (α_ X Y Z).hom ≫ bK A hδ X (Y ⊗ Z) ≫ (α_ Y Z X).hom =
      (bK A hδ X Y ▷ Z) ≫ (α_ Y X Z).hom ≫ (Y ◁ bK A hδ X Z)
    rw [hexF_all A hδ X Y Z]
    monoidal
  hexagon_reverse X Y Z := by
    show (α_ X Y Z).inv ≫ bK A hδ (X ⊗ Y) Z ≫ (α_ Z X Y).inv =
      (X ◁ bK A hδ Y Z) ≫ (α_ X Z Y).inv ≫ (bK A hδ X Z ▷ Y)
    rw [hexR_all A hδ X Y Z]
    monoidal

/-- On one strand over one strand the braiding is the Kauffman crossing `σ`. -/
theorem kaufBraided_one_one :
    ((kaufBraided A hδ).braiding (obj δ 1) (obj δ 1)).hom = kauf δ A :=
  (brIso_one A hδ 1).trans (colIso_one A hδ)

end Braided

/-! ## Non-vacuity over `ℚ` at `A = 2` -/

section Examples

/-- **The braiding is not symmetric** at `A = 2` over `ℚ`: `β_{1,1} ≫ β_{1,1} ≠ 𝟙`. -/
theorem braiding_sq_ne_id_rat :
    ((kaufBraided A2 rfl).braiding (obj δ2 1) (obj δ2 1)).hom ≫
      ((kaufBraided A2 rfl).braiding (obj δ2 1) (obj δ2 1)).hom ≠ 𝟙 _ := by
  rw [kaufBraided_one_one]
  exact kauf_sq_ne_id_rat

/-- The Mathlib braided-category API applies at `A = 2`: the Yang–Baxter equation on three
strands. -/
example : letI := kaufBraided A2 rfl
    (α_ (obj δ2 1) (obj δ2 1) (obj δ2 1)).inv ≫ (β_ (obj δ2 1) (obj δ2 1)).hom ▷ obj δ2 1 ≫
      (α_ (obj δ2 1) (obj δ2 1) (obj δ2 1)).hom ≫ obj δ2 1 ◁ (β_ (obj δ2 1) (obj δ2 1)).hom ≫
      (α_ (obj δ2 1) (obj δ2 1) (obj δ2 1)).inv ≫ (β_ (obj δ2 1) (obj δ2 1)).hom ▷ obj δ2 1 ≫
      (α_ (obj δ2 1) (obj δ2 1) (obj δ2 1)).hom =
    obj δ2 1 ◁ (β_ (obj δ2 1) (obj δ2 1)).hom ≫ (α_ (obj δ2 1) (obj δ2 1) (obj δ2 1)).inv ≫
      (β_ (obj δ2 1) (obj δ2 1)).hom ▷ obj δ2 1 ≫ (α_ (obj δ2 1) (obj δ2 1) (obj δ2 1)).hom ≫
      obj δ2 1 ◁ (β_ (obj δ2 1) (obj δ2 1)).hom :=
  letI := kaufBraided A2 rfl
  BraidedCategory.yang_baxter (obj δ2 1) (obj δ2 1) (obj δ2 1)

end Examples

end QOU.HeckeTemperleyLieb.TLRect
