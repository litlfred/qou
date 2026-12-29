import MathlibExt.IndiscreteChains
import MathlibExt.NerveChains

/-!
# The covering of the nerve of a group given by a homomorphism

Let `π : P →* Q` be a homomorphism of groups.

* `SSet.nerveCover π`: the simplicial set of the simplices `x` of the nerve of `P` with a label in
  `Q` on each vertex, such that the edge from `i` to `j` multiplies the label by its image under `π`.
* `SSet.nerveCover.proj`, `SSet.nerveCover.label`: the maps to the nerve and to the labels.
* `SSet.nerveCover.deck`: the action of `Q`. The fibres of `proj` are its orbits
  (`SSet.nerveCover.proj_eq_iff`).
* `SSet.copies Q K`: the disjoint union of copies of `K`, one for each element of `Q`, with the
  action of `Q` by translation (`SSet.copies.deck`).
* `SSet.nerveCover.lift`: a homomorphism `a : A →* P` with `π ∘ a = 1` lifts to the copies of the
  nerve of `A`.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

variable {P Q A : Type u} [Group P] [Group Q] [Group A]

/-- The arrow of the group from vertex `i` to vertex `j` of a simplex of the nerve. -/
def nerveArrow {m : SimplexCategoryᵒᵖ} (x : (nerve (SingleObj P)).obj m)
    {i j : Fin (m.unop.len + 1)} (h : i ≤ j) : P := x.map (homOfLE h)

theorem nerveArrow_trans {m : SimplexCategoryᵒᵖ} (x : (nerve (SingleObj P)).obj m)
    {i j l : Fin (m.unop.len + 1)} (h : i ≤ j) (h' : j ≤ l) :
    nerveArrow x (h.trans h') = nerveArrow x h' * nerveArrow x h :=
  x.map_comp (homOfLE h) (homOfLE h')

/-- The covering of the nerve of `P` given by `π : P →* Q`. -/
abbrev nerveCover (π : P →* Q) : SSet.{u} where
  obj m := {z : (nerve (SingleObj P)).obj m × (Fin (m.unop.len + 1) → Q) //
    ∀ i j (h : i ≤ j), z.2 j = π (nerveArrow z.1 h) * z.2 i}
  map θ := TypeCat.ofHom fun z => ⟨⟨(nerve (SingleObj P)).map θ z.1.1, z.1.2 ∘ θ.unop.toOrderHom⟩,
    fun i j h => z.2 _ _ (θ.unop.toOrderHom.monotone h)⟩

namespace nerveCover

variable (π : P →* Q)

/-- The projection to the nerve. -/
def proj : nerveCover π ⟶ nerve (SingleObj P) where
  app _ := TypeCat.ofHom fun z => z.1.1

/-- The labels of the vertices. -/
def label : nerveCover π ⟶ indiscrete Q where
  app _ := TypeCat.ofHom fun z => z.1.2

/-- The action of `Q`. -/
def deckHom (g : Q) : nerveCover π ⟶ nerveCover π where
  app _ := TypeCat.ofHom fun z => ⟨⟨z.1.1, fun i => z.1.2 i * g⁻¹⟩, fun i j h => by
    change z.1.2 j * g⁻¹ = _ * (z.1.2 i * g⁻¹)
    rw [z.2 i j h, mul_assoc]⟩

/-- The action of `Q`, as a homomorphism. -/
def deck : Q →* End (nerveCover π) where
  toFun g := .of (deckHom π g)
  map_one' := by
    refine End.ext (NatTrans.ext (funext fun m => ConcreteCategory.hom_ext _ _ fun z => ?_))
    refine Subtype.ext (Prod.ext rfl ?_)
    funext i
    change z.1.2 i * 1⁻¹ = z.1.2 i
    rw [inv_one, mul_one]
  map_mul' g h := by
    refine End.ext (NatTrans.ext (funext fun m => ConcreteCategory.hom_ext _ _ fun z => ?_))
    refine Subtype.ext (Prod.ext rfl ?_)
    funext i
    change z.1.2 i * (g * h)⁻¹ = z.1.2 i * h⁻¹ * g⁻¹
    rw [mul_inv_rev, mul_assoc]

variable {π}

theorem proj_surjective (n : ℕ) : Function.Surjective ((proj π).app (op ⦋n⦌)) := fun x =>
  ⟨⟨⟨x, fun i => π (nerveArrow x (Fin.zero_le i))⟩, fun i j h => by
    change π _ = π _ * π _
    rw [← map_mul, ← nerveArrow_trans]⟩, rfl⟩

theorem proj_eq_iff (n : ℕ) (x y : (nerveCover π) _⦋n⦌) :
    (proj π).app _ x = (proj π).app _ y ↔ ∃ g, (deck π g).asHom.app _ x = y := by
  constructor
  · intro h
    refine ⟨(y.1.2 0)⁻¹ * x.1.2 0, Subtype.ext (Prod.ext h ?_)⟩
    funext i
    change x.1.2 i * ((y.1.2 0)⁻¹ * x.1.2 0)⁻¹ = y.1.2 i
    have h : x.1.1 = y.1.1 := h
    rw [x.2 0 i (Fin.zero_le i), y.2 0 i (Fin.zero_le i), h]
    group
  · rintro ⟨g, rfl⟩; rfl

theorem deck_label (g : Q) : (deck π g).asHom ≫ label π = label π ≫ indiscrete.map (· * g⁻¹) := rfl

end nerveCover

/-- The disjoint union of copies of `K`, one for each element of `Q`. -/
abbrev copies (Q : Type u) (K : SSet.{u}) : SSet.{u} where
  obj m := Q × K.obj m
  map θ := TypeCat.ofHom fun z => (z.1, K.map θ z.2)

namespace copies

variable {K L : SSet.{u}}

/-- The projection to `K`. -/
def proj (Q : Type u) (K : SSet.{u}) : copies Q K ⟶ K where
  app _ := TypeCat.ofHom fun z => z.2

/-- The inclusion of a copy. -/
def incl (q : Q) (K : SSet.{u}) : K ⟶ copies Q K where
  app _ := TypeCat.ofHom fun x => (q, x)

omit [Group Q] in
theorem incl_proj (q : Q) (K : SSet.{u}) : incl q K ≫ proj Q K = 𝟙 K := rfl

/-- The index of the copy. -/
def label (Q : Type u) (K : SSet.{u}) : copies Q K ⟶ indiscrete Q where
  app _ := TypeCat.ofHom fun z => fun _ => z.1

/-- The copies of a map. -/
def map (Q : Type u) (f : K ⟶ L) : copies Q K ⟶ copies Q L where
  app m := TypeCat.ofHom fun z => (z.1, f.app m z.2)
  naturality _ _ θ := by
    refine ConcreteCategory.hom_ext _ _ fun z => ?_
    refine Prod.ext rfl ?_
    exact ConcreteCategory.congr_hom (f.naturality θ) z.2

/-- The action of `Q` by translation. -/
def deck (Q : Type u) [Group Q] (K : SSet.{u}) : Q →* End (copies Q K) where
  toFun g := .of { app := fun _ => TypeCat.ofHom fun z => (z.1 * g⁻¹, z.2) }
  map_one' := by
    refine End.ext (NatTrans.ext (funext fun m => ConcreteCategory.hom_ext _ _ fun z => ?_))
    refine Prod.ext ?_ rfl
    change z.1 * 1⁻¹ = z.1
    rw [inv_one, mul_one]
  map_mul' g h := by
    refine End.ext (NatTrans.ext (funext fun m => ConcreteCategory.hom_ext _ _ fun z => ?_))
    refine Prod.ext ?_ rfl
    change z.1 * (g * h)⁻¹ = z.1 * h⁻¹ * g⁻¹
    rw [mul_inv_rev, mul_assoc]

theorem proj_surjective (n : ℕ) : Function.Surjective ((proj Q K).app (op ⦋n⦌)) :=
  fun x => ⟨(1, x), rfl⟩

theorem proj_eq_iff (n : ℕ) (x y : (copies Q K) _⦋n⦌) :
    (proj Q K).app _ x = (proj Q K).app _ y ↔ ∃ g, (deck Q K g).asHom.app _ x = y := by
  constructor
  · intro h
    refine ⟨y.1⁻¹ * x.1, Prod.ext ?_ h⟩
    change x.1 * (y.1⁻¹ * x.1)⁻¹ = y.1
    group
  · rintro ⟨g, rfl⟩; rfl

theorem deck_label (g : Q) : (deck Q K g).asHom ≫ label Q K = label Q K ≫ indiscrete.map (· * g⁻¹) := rfl

theorem deck_map (g : Q) (f : K ⟶ L) : (deck Q K g).asHom ≫ map Q f = map Q f ≫ (deck Q L g).asHom := rfl

omit [Group Q] in
theorem map_proj (f : K ⟶ L) : map Q f ≫ proj Q L = proj Q K ≫ f := rfl

omit [Group Q] in
theorem map_label (f : K ⟶ L) : map Q f ≫ label Q L = label Q K := rfl

end copies

namespace nerveCover

variable {π : P →* Q} (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The lift of a homomorphism to the kernel of `π`. -/
def lift : copies Q (nerve (SingleObj A)) ⟶ nerveCover π where
  app m := TypeCat.ofHom fun z => ⟨⟨(nerveMap (SingleObj.mapHom A P a)).app m z.2, fun _ => z.1⟩, fun i j hij => by
    change z.1 = π (a (nerveArrow z.2 hij)) * z.1
    rw [h, one_mul]⟩
  naturality _ _ _ := rfl

theorem lift_proj : lift a h ≫ proj π =
    copies.proj Q _ ≫ nerveMap (SingleObj.mapHom A P a) := rfl

theorem lift_label : lift a h ≫ label π = copies.label Q _ := rfl

theorem deck_lift (g : Q) : (copies.deck Q _ g).asHom ≫ lift a h = lift a h ≫ (deck π g).asHom := rfl

end nerveCover

end SSet
