import MathlibExt.FibredGerbe.Defs
import Mathlib.CategoryTheory.Sites.Spaces

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The obstruction to lifting objects along a central extension of gerbes

`X` is a final object of the site and `j` an object of `ℋ` over `X`. For a cover `𝒰` of `X`:

* `LocalLift`: objects `obj k` of `𝒢` over the members of `𝒰`, with isomorphisms
  `hom k : F (obj k) → j`.
* `Gluing`: isomorphisms `g k l` from `obj k` to `obj l` on the overlaps, which lift
  `(hom l)⁻¹ ∘ hom k`. An isomorphism on an overlap `T` is given by its effect on the morphisms
  `t → obj k`, where `t` is over `T`.
* `Gluing.Represents`: the 2-cocycle `c` with `g l m ∘ g k l = c k l m ⬝ g k m`.

Then:

* `Gluing.exists_represents`: such a cocycle exists (Lemma 4.11).
* `cechClass_eq`: its class in the colimit over all covers does not depend on any choice
  (Lemma 4.12).
  So `IsObstructionClass` determines the class.
* `yekutieli_theorem_4_17`: `j` lifts to an object of `𝒢` over `X` if and only if the class is
  trivial.
* `yekutieli_theorem_4_17_opens`: the same for a topological space, the setting of the paper.

-- Ref: [yekutieli2010] §4. arXiv:0801.0083.
-/

set_option autoImplicit false

universe w₁ w₂ w₃ w₄ w v u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite Limits _root_.CentralExtension.CechGerbe

variable {C : Type u} [Category.{v} C]

/-! ### Covers from sieves -/

theorem mem_sieve_iff {X : C} (𝒰 : Cover.{max u v} X) {V : C} (s : V ⟶ X) :
    𝒰.sieve s ↔ ∃ (k : 𝒰.ι) (a : V ⟶ 𝒰.obj k), a ≫ 𝒰.arr k = s := by
  constructor
  · rintro ⟨_, a, _, ⟨k⟩, h⟩
    exact ⟨k, a, h⟩
  · rintro ⟨k, a, h⟩
    exact ⟨_, a, _, ⟨k⟩, h⟩

/-- The cover by all arrows of a sieve. -/
def sieveCover {X : C} (R : Sieve X) : Cover.{max u v} X where
  ι := {q : Σ V : C, V ⟶ X // R q.2}
  obj q := q.1.1
  arr q := q.1.2

theorem sieveCover_covering {J : GrothendieckTopology C} {X : C} {R : Sieve X} (h : R ∈ J X) :
    IsCovering J (sieveCover R) :=
  J.superset_covering
    (fun V s hs => (mem_sieve_iff _ s).2 ⟨⟨⟨V, s⟩, hs⟩, 𝟙 V, Category.id_comp s⟩) h

/-- A cover whose members factor through the members of `𝒰` refines `𝒰`. -/
theorem sieveCover_refines {X : C} {R : Sieve X} (𝒰 : Cover.{max u v} X) (h : R ≤ 𝒰.sieve) :
    Nonempty ((sieveCover R).Refines 𝒰) := by
  have H : ∀ q : (sieveCover R).ι, ∃ (k : 𝒰.ι) (a : (sieveCover R).obj q ⟶ 𝒰.obj k),
      a ≫ 𝒰.arr k = (sieveCover R).arr q := fun q => (mem_sieve_iff 𝒰 _).1 (h _ q.2)
  choose r f w using H
  exact ⟨⟨r, f, w⟩⟩

/-- Two covers of a site have a common refinement. No pullbacks are needed. -/
theorem isCoverDirected (J : GrothendieckTopology C) (X : C) :
    IsCoverDirected (IsCovering J : Cover.{max u v} X → Prop) := fun 𝒱 𝒲 h𝒱 h𝒲 =>
  ⟨sieveCover (𝒱.sieve ⊓ 𝒲.sieve), sieveCover_covering (J.intersection_covering h𝒱 h𝒲),
    sieveCover_refines 𝒱 inf_le_left, sieveCover_refines 𝒲 inf_le_right⟩

/-- The cover of `X` by itself. -/
def selfCover (X : C) : Cover.{max u v} X where
  ι := PUnit
  obj _ := X
  arr _ := 𝟙 X

theorem selfCover_covering (J : GrothendieckTopology C) (X : C) : IsCovering J (selfCover X) :=
  J.superset_covering (fun _ s _ => (mem_sieve_iff _ s).2 ⟨PUnit.unit, s, Category.comp_id s⟩)
    (J.top_mem X)

/-- The trivial class in the colimit over the covers of `X`. -/
def trivialClass (J : GrothendieckTopology C) (X : C) (𝒩 : Cᵒᵖ ⥤ GrpCat.{w}) :
    CechH2 𝒩 (IsCovering J : Cover.{max u v} X → Prop) :=
  cechClass (selfCover X) (selfCover_covering J X) TwoCocycle.one

theorem cechClass_one {J : GrothendieckTopology C} {X : C} {𝒩 : Cᵒᵖ ⥤ GrpCat.{w}}
    (𝒰 : Cover.{max u v} X) (h𝒰 : IsCovering J 𝒰) :
    cechClass 𝒰 h𝒰 (TwoCocycle.one : TwoCocycle 𝒰.obj 𝒩) = trivialClass J X 𝒩 :=
  cechClass_one_pull (selfCover X) 𝒰 _ h𝒰
    ⟨fun _ => PUnit.unit, fun k => 𝒰.arr k, fun _ => Category.comp_id _⟩

/-! ### Local lifts and their cocycles -/

namespace CentralExtension

variable {J : GrothendieckTopology C} {𝒢 : FibredGroupoid.{w₁, w₂} C}
  {ℋ : FibredGroupoid.{w₃, w₄} C} {𝒩 : Cᵒᵖ ⥤ GrpCat.{w}}
  (E : CentralExtension.{max u v} J 𝒢 ℋ 𝒩)

/-- Two natural families of morphisms with the same image in `ℋ` differ by one section of `𝒩`. -/
theorem exists_section {S S' T : C} {a : T ⟶ S} {b : T ⟶ S'} {x : 𝒢.Obj S} {y : 𝒢.Obj S'}
    (P Q : ∀ t : 𝒢.Obj T, 𝒢.Hom a t x → 𝒢.Hom b t y)
    (hP : ∀ {t' t : 𝒢.Obj T} (c : 𝒢.Hom (𝟙 T) t' t) (α : 𝒢.Hom a t x),
      P t' (𝒢.comp (Category.id_comp a) c α) = 𝒢.comp (Category.id_comp b) c (P t α))
    (hQ : ∀ {t' t : 𝒢.Obj T} (c : 𝒢.Hom (𝟙 T) t' t) (α : 𝒢.Hom a t x),
      Q t' (𝒢.comp (Category.id_comp a) c α) = 𝒢.comp (Category.id_comp b) c (Q t α))
    (hF : ∀ t α, E.F.map (P t α) = E.F.map (Q t α)) :
    ∃ n : 𝒩.obj (op T), ∀ t α, Q t α = E.act n (P t α) := by
  obtain ⟨t₀, ⟨α₀⟩⟩ := 𝒢.pull a x
  obtain ⟨n, hn⟩ := E.exists_act_eq (hF t₀ α₀)
  refine ⟨n, fun t α => ?_⟩
  obtain ⟨c, rfl, -⟩ := 𝒢.lift (Category.id_comp a) α₀ α
  rw [hP, hQ, hn, E.comp_act]
  simp

variable {X : C} (j : ℋ.Obj X)

/-- Objects of `𝒢` over the members of a cover which lift `j`. -/
structure LocalLift (𝒰 : Cover.{max u v} X) where
  obj : ∀ k, 𝒢.Obj (𝒰.obj k)
  hom : ∀ k, ℋ.Hom (𝒰.arr k) (E.F.obj (obj k)) j

variable {E j}

/-- Isomorphisms between the objects of a local lift on the overlaps which lift the isomorphisms
`(hom l)⁻¹ ∘ hom k` of `ℋ`. -/
structure Gluing {𝒰 : Cover.{max u v} X} (L : E.LocalLift j 𝒰) where
  map : ∀ (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (t : 𝒢.Obj T),
    𝒢.Hom a t (L.obj k) → 𝒢.Hom b t (L.obj l)
  natural : ∀ (k l : 𝒰.ι) {T T' : C} {φ : T' ⟶ T} {a : T ⟶ 𝒰.obj k} {b : T ⟶ 𝒰.obj l}
    {a' : T' ⟶ 𝒰.obj k} {b' : T' ⟶ 𝒰.obj l} (ha : φ ≫ a = a') (hb : φ ≫ b = b')
    {t : 𝒢.Obj T} {t' : 𝒢.Obj T'} (c : 𝒢.Hom φ t' t) (α : 𝒢.Hom a t (L.obj k)),
    map k l a' b' t' (𝒢.comp ha c α) = 𝒢.comp hb c (map k l a b t α)
  lifts : ∀ (k l : 𝒰.ι) {T : C} {a : T ⟶ 𝒰.obj k} {b : T ⟶ 𝒰.obj l} {s : T ⟶ X}
    (ha : a ≫ 𝒰.arr k = s) (hb : b ≫ 𝒰.arr l = s) {t : 𝒢.Obj T} (α : 𝒢.Hom a t (L.obj k)),
    ℋ.comp hb (E.F.map (map k l a b t α)) (L.hom l) = ℋ.comp ha (E.F.map α) (L.hom k)

namespace Gluing

variable {𝒰 : Cover.{max u v} X} {L : E.LocalLift j 𝒰} (G : Gluing L)

theorem map_act (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (t : 𝒢.Obj T)
    (n : 𝒩.obj (op T)) (α : 𝒢.Hom a t (L.obj k)) :
    G.map k l a b t (E.act n α) = E.act n (G.map k l a b t α) :=
  G.natural k l _ _ _ _

/-- `c` is the 2-cocycle of the gluing. -/
def Represents (c : TwoCocycle 𝒰.obj 𝒩) : Prop :=
  ∀ (k l m : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (d : T ⟶ 𝒰.obj m) (t : 𝒢.Obj T)
    (α : 𝒢.Hom a t (L.obj k)),
    G.map l m b d t (G.map k l a b t α) = E.act (c.ev k l m a b d) (G.map k m a d t α)

/-- **Lemma 4.11.** The isomorphisms of a gluing have a 2-cocycle with values in `𝒩`. -/
theorem exists_represents (hX : IsTerminal X) : ∃ c : TwoCocycle 𝒰.obj 𝒩, G.Represents c := by
  have H : ∀ (k l m : 𝒰.ι) (T : C) (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (d : T ⟶ 𝒰.obj m),
      ∃ n : 𝒩.obj (op T), ∀ (t : 𝒢.Obj T) (α : 𝒢.Hom a t (L.obj k)),
        G.map l m b d t (G.map k l a b t α) = E.act n (G.map k m a d t α) := by
    intro k l m T a b d
    refine E.exists_section (fun t α => G.map k m a d t α)
      (fun t α => G.map l m b d t (G.map k l a b t α)) (fun c α => G.natural _ _ _ _ _ _)
      (fun c α => ?_) (fun t α => ?_)
    · beta_reduce
      rw [G.natural k l _ (Category.id_comp b), G.natural l m _ (Category.id_comp d)]
    · refine FibredGroupoid.cancel (hX.hom_ext _ _ : d ≫ 𝒰.arr m = a ≫ 𝒰.arr k) (L.hom m) ?_
      rw [G.lifts k m rfl, G.lifts l m (hX.hom_ext _ _), G.lifts k l rfl]
  choose ev hev using H
  refine ⟨⟨⟨fun k l m T a b d => ev k l m T a b d, ?_⟩, ?_⟩, fun k l m T a b d t α => hev ..⟩
  · intro k l m T T' φ a b d
    obtain ⟨t, ⟨α⟩⟩ := 𝒢.pull a (L.obj k)
    obtain ⟨t', ⟨c⟩⟩ := 𝒢.pull φ t
    refine E.act_injective (G.map k m (φ ≫ a) (φ ≫ d) t' (𝒢.comp rfl c α)) ?_
    rw [← hev, G.natural k l rfl rfl, G.natural l m rfl rfl, hev, E.comp_act, G.natural k m rfl rfl]
  · intro i k l m T a b c d
    obtain ⟨t, ⟨α⟩⟩ := 𝒢.pull a (L.obj i)
    refine E.act_injective (G.map i m a d t α) ?_
    change E.act (ev i k l T a b c * ev i l m T a c d) _ =
      E.act (ev k l m T b c d * ev i k m T a b d) _
    rw [← E.act_act, ← E.act_act, ← hev, ← hev, ← hev k l m, ← G.map_act, ← hev]

/-- Two gluings of one local lift have cohomologous cocycles: step (a) of the proof of
Lemma 4.12. -/
theorem rel_of_represents (hX : IsTerminal X) (G' : Gluing L) {c c' : TwoCocycle 𝒰.obj 𝒩}
    (h : G.Represents c) (h' : G'.Represents c') : TwoCocycle.Rel c c' := by
  have H : ∀ (k l : 𝒰.ι) (T : C) (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l),
      ∃ n : 𝒩.obj (op T), ∀ (t : 𝒢.Obj T) (α : 𝒢.Hom a t (L.obj k)),
        G'.map k l a b t α = E.act n (G.map k l a b t α) := by
    intro k l T a b
    refine E.exists_section (fun t α => G.map k l a b t α) (fun t α => G'.map k l a b t α)
      (fun c α => G.natural _ _ _ _ _ _) (fun c α => G'.natural _ _ _ _ _ _) (fun t α => ?_)
    refine FibredGroupoid.cancel (hX.hom_ext _ _ : b ≫ 𝒰.arr l = a ≫ 𝒰.arr k) (L.hom l) ?_
    rw [G.lifts k l rfl, G'.lifts k l rfl]
  choose n hn using H
  refine ⟨⟨fun k l T a b => n k l T a b, ?_⟩, ?_⟩
  · intro k l T T' φ a b
    obtain ⟨t, ⟨α⟩⟩ := 𝒢.pull a (L.obj k)
    obtain ⟨t', ⟨c⟩⟩ := 𝒢.pull φ t
    refine E.act_injective (G.map k l (φ ≫ a) (φ ≫ b) t' (𝒢.comp rfl c α)) ?_
    rw [← hn, G'.natural k l rfl rfl, hn, E.comp_act, G.natural k l rfl rfl]
  · intro i k l T a b d
    obtain ⟨t, ⟨α⟩⟩ := 𝒢.pull a (L.obj i)
    have key : c'.ev i k l a b d * n i l T a d
        = n k l T b d * n i k T a b * c.ev i k l a b d := by
      refine E.act_injective (G.map i l a d t α) ?_
      rw [← E.act_act, ← E.act_act, ← E.act_act, ← hn, ← h', ← h, hn i k, hn k l, G.map_act]
    change _ = c.ev i k l a b d * (n i k T a b * n k l T b d * (n i l T a d)⁻¹)
    rw [eq_mul_inv_of_mul_eq key, E.mul_comm _ _ (c.ev i k l a b d), E.mul_comm _ (n k l T b d),
      mul_assoc]

/-- A gluing pulls back to a refinement, and so does its cocycle. -/
theorem exists_pull {𝒱 : Cover.{max u v} X} (ρ : 𝒱.Refines 𝒰) (L' : E.LocalLift j 𝒱)
    (p : ∀ m, 𝒢.Hom (ρ.f m) (L'.obj m) (L.obj (ρ.r m)))
    (hp : ∀ m, ℋ.comp (ρ.w m) (E.F.map (p m)) (L.hom (ρ.r m)) = L'.hom m)
    {c : TwoCocycle 𝒰.obj 𝒩} (h : G.Represents c) :
    ∃ G' : Gluing L', G'.Represents (c.pull ρ.r ρ.f) := by
  have H : ∀ (m n : 𝒱.ι) (T : C) (a : T ⟶ 𝒱.obj m) (b : T ⟶ 𝒱.obj n) (t : 𝒢.Obj T)
      (α : 𝒢.Hom a t (L'.obj m)), ∃ β : 𝒢.Hom b t (L'.obj n), 𝒢.comp rfl β (p n)
        = G.map (ρ.r m) (ρ.r n) (a ≫ ρ.f m) (b ≫ ρ.f n) t (𝒢.comp rfl α (p m)) :=
    fun m n T a b t α => (𝒢.lift rfl (p n) _).exists
  choose g hg using H
  refine ⟨⟨fun m n T a b t α => g m n T a b t α, ?_, ?_⟩, ?_⟩
  · intro m n T T' φ a b a' b' ha hb t t' c α
    subst ha hb
    refine FibredGroupoid.cancel rfl (p n) ?_
    rw [hg, 𝒢.assoc _ _ rfl (Category.assoc _ _ _).symm,
      𝒢.assoc _ _ rfl (Category.assoc _ _ _).symm,
      hg, G.natural]
  · intro m n T a b s ha hb t α
    subst ha
    have e : (b ≫ ρ.f n) ≫ 𝒰.arr (ρ.r n) = a ≫ 𝒱.arr m := by rw [Category.assoc, ρ.w, hb]
    have e' : (a ≫ ρ.f m) ≫ 𝒰.arr (ρ.r m) = a ≫ 𝒱.arr m := by rw [Category.assoc, ρ.w]
    rw [← hp n, ← hp m, ← ℋ.assoc rfl e, ← ℋ.assoc rfl e', ← E.F.map_comp, ← E.F.map_comp, hg,
      G.lifts _ _ e' e]
  · intro m n q T a b d t α
    refine FibredGroupoid.cancel rfl (p q) ?_
    change 𝒢.comp rfl (g n q T b d t (g m n T a b t α)) (p q) = _
    rw [hg, hg, h, E.act_comp]
    exact congrArg _ (hg m q T a d t α).symm

/-- If the cocycle is a coboundary, then the isomorphisms can be changed so that they satisfy the
cocycle condition. -/
theorem exists_strict {c : TwoCocycle 𝒰.obj 𝒩} (h : G.Represents c)
    (hc : TwoCocycle.Rel TwoCocycle.one c) : ∃ G' : Gluing L,
      ∀ (k l m : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (d : T ⟶ 𝒰.obj m) (t : 𝒢.Obj T)
        (α : 𝒢.Hom a t (L.obj k)),
        G'.map l m b d t (G'.map k l a b t α) = G'.map k m a d t α := by
  obtain ⟨n, hn⟩ := hc
  refine ⟨⟨fun k l T a b t α => E.act (n.ev k l a b)⁻¹ (G.map k l a b t α), ?_, ?_⟩, ?_⟩
  · intro k l T T' φ a b a' b' ha hb t t' c α
    subst ha hb
    beta_reduce
    rw [G.natural k l rfl rfl, E.comp_act, map_inv, n.ev_precomp]
  · intro k l T a b s ha hb t α
    rw [E.map_act, G.lifts k l ha hb]
  · intro k l m T a b d t α
    change E.act _ (G.map l m b d t (E.act _ (G.map k l a b t α))) = E.act _ (G.map k m a d t α)
    rw [G.map_act, h, E.act_act, E.act_act, hn]
    congr 1
    have h1 : (TwoCocycle.one : TwoCocycle 𝒰.obj 𝒩).ev k l m a b d = 1 := rfl
    rw [h1]
    group

end Gluing

/-! ### The class does not depend on the choices -/

/-- **Lemma 4.12.** Two cocycles of local lifts of `j`, on any two covers, have the same class. -/
theorem cechClass_eq (hX : IsTerminal X) {𝒰 𝒰' : Cover.{max u v} X} (h𝒰 : IsCovering J 𝒰)
    (h𝒰' : IsCovering J 𝒰') {L : E.LocalLift j 𝒰} {L' : E.LocalLift j 𝒰'} (G : Gluing L)
    (G' : Gluing L') {c : TwoCocycle 𝒰.obj 𝒩} {c' : TwoCocycle 𝒰'.obj 𝒩} (h : G.Represents c)
    (h' : G'.Represents c') : cechClass 𝒰 h𝒰 c = cechClass 𝒰' h𝒰' c' := by
  -- The arrows over which the two local lifts are identified form a covering sieve.
  let R : Sieve X :=
    { arrows := fun V s => ∃ (k : 𝒰.ι) (a : V ⟶ 𝒰.obj k) (ha : a ≫ 𝒰.arr k = s)
        (k' : 𝒰'.ι) (a' : V ⟶ 𝒰'.obj k') (ha' : a' ≫ 𝒰'.arr k' = s) (z : 𝒢.Obj V)
        (p : 𝒢.Hom a z (L.obj k)) (p' : 𝒢.Hom a' z (L'.obj k')),
        ℋ.comp ha (E.F.map p) (L.hom k) = ℋ.comp ha' (E.F.map p') (L'.hom k')
      downward_closed := by
        rintro V W s ⟨k, a, rfl, k', a', ha', z, p, p', hz⟩ φ
        obtain ⟨y, ⟨q⟩⟩ := 𝒢.pull φ z
        refine ⟨k, φ ≫ a, Category.assoc _ _ _, k', φ ≫ a', by rw [Category.assoc, ha'], y,
          𝒢.comp rfl q p, 𝒢.comp rfl q p', ?_⟩
        rw [E.F.map_comp, E.F.map_comp, ℋ.assoc _ _ rfl rfl, ℋ.assoc _ _ ha' rfl, hz] }
  have hR : R ∈ J X := by
    refine J.transitive (J.intersection_covering h𝒰 h𝒰') R ?_
    rintro V s ⟨hs, hs'⟩
    obtain ⟨k, a, rfl⟩ := (mem_sieve_iff 𝒰 _).1 hs
    obtain ⟨k', a', ha'⟩ := (mem_sieve_iff 𝒰' _).1 hs'
    obtain ⟨y, ⟨q⟩⟩ := 𝒢.pull a (L.obj k)
    obtain ⟨y', ⟨q'⟩⟩ := 𝒢.pull a' (L'.obj k')
    obtain ⟨θ, hθ, -⟩ := ℋ.lift (Category.id_comp _) (ℋ.comp ha' (E.F.map q') (L'.hom k'))
      (ℋ.comp rfl (E.F.map q) (L.hom k))
    obtain ⟨S, hS, hz⟩ := E.weakEpi.iso_surj y y' θ
    refine J.superset_covering (fun W g hg => ?_) hS
    obtain ⟨z, b, b', hb⟩ := hz g hg
    refine ⟨k, g ≫ a, Category.assoc _ _ _, k', g ≫ a', by rw [Category.assoc, ha'], z,
      𝒢.comp rfl b q, 𝒢.comp rfl b' q', ?_⟩
    rw [E.F.map_comp, E.F.map_comp, ℋ.assoc _ _ rfl rfl, ℋ.assoc _ _ ha' rfl, ← hθ, hb,
      ℋ.assoc _ _ (Category.id_comp _) rfl]
  -- On the cover by this sieve both cocycles come from one local lift.
  have H : ∀ q : (sieveCover R).ι, R ((sieveCover R).arr q) := fun q => q.2
  choose k a ha k' a' ha' z p p' hz using H
  let ρ : (sieveCover R).Refines 𝒰 := ⟨k, a, ha⟩
  let ρ' : (sieveCover R).Refines 𝒰' := ⟨k', a', ha'⟩
  let M : E.LocalLift j (sieveCover R) := ⟨z, fun q => ℋ.comp (ha q) (E.F.map (p q)) (L.hom (k q))⟩
  obtain ⟨G₁, h₁⟩ := G.exists_pull ρ M p (fun q => rfl) h
  obtain ⟨G₂, h₂⟩ := G'.exists_pull ρ' M p' (fun q => (hz q).symm) h'
  have hR' := sieveCover_covering hR
  rw [← cechClass_pull 𝒰 (sieveCover R) h𝒰 hR' ρ, ← cechClass_pull 𝒰' (sieveCover R) h𝒰' hR' ρ']
  exact cechClass_eq_of_rel _ hR' (G₁.rel_of_represents hX G₂ h₁ h₂)

variable (E j) in
/-- `x` is the obstruction class `cl²_F(j)`: it is the class of the cocycle of some gluing of some
local lift of `j` (Definition 4.15). -/
def IsObstructionClass (x : CechH2 𝒩 (IsCovering J : Cover.{max u v} X → Prop)) : Prop :=
  ∃ (𝒰 : Cover.{max u v} X) (h𝒰 : IsCovering J 𝒰) (L : E.LocalLift j 𝒰) (G : Gluing L)
    (c : TwoCocycle 𝒰.obj 𝒩), G.Represents c ∧ cechClass 𝒰 h𝒰 c = x

/-- **Definition 4.15 is well posed:** there is at most one obstruction class, whatever the cover, the
local lift and the gluing.

Cited result: arxiv-0801.0083v4#definition:4.15 -/
theorem IsObstructionClass.unique (hX : IsTerminal X)
    {x y : CechH2 𝒩 (IsCovering J : Cover.{max u v} X → Prop)} (hx : E.IsObstructionClass j x)
    (hy : E.IsObstructionClass j y) : x = y := by
  obtain ⟨𝒰, h𝒰, L, G, c, h, rfl⟩ := hx
  obtain ⟨𝒰', h𝒰', L', G', c', h', rfl⟩ := hy
  exact cechClass_eq hX h𝒰 h𝒰' G G' h h'

/-- The class is defined as soon as `j` has a local lift with a gluing. -/
theorem Gluing.exists_isObstructionClass (hX : IsTerminal X) {𝒰 : Cover.{max u v} X}
    (h𝒰 : IsCovering J 𝒰) {L : E.LocalLift j 𝒰} (G : Gluing L) :
    ∃ x, E.IsObstructionClass j x := by
  obtain ⟨c, hc⟩ := G.exists_represents hX
  exact ⟨_, 𝒰, h𝒰, L, G, c, hc, rfl⟩

/-! ### The theorem -/

/-- If `j` lifts to an object over `X`, then the trivial class is an obstruction class. -/
theorem isObstructionClass_trivial (hX : IsTerminal X) (i : 𝒢.Obj X)
    (θ : ℋ.Hom (𝟙 X) (E.F.obj i) j) : E.IsObstructionClass j (trivialClass J X 𝒩) := by
  have e : ∀ {T : C} (a b : T ⟶ X), 𝟙 T ≫ a = b := fun a b => hX.hom_ext _ _
  let L : E.LocalLift j (selfCover X) := ⟨fun _ => i, fun _ => θ⟩
  let G : Gluing L :=
    { map := fun _ _ T a b t α => 𝒢.comp (e a b) (𝒢.id t) α
      natural := by
        intro _ _ T T' φ a b a' b' ha hb t t' c α
        obtain rfl : a = b := hX.hom_ext _ _
        subst ha hb
        rw [𝒢.id_comp, 𝒢.id_comp]
      lifts := by
        intro _ _ T a b s ha hb t α
        obtain rfl : a = b := hX.hom_ext _ _
        rw [𝒢.id_comp] }
  refine ⟨selfCover X, selfCover_covering J X, L, G, TwoCocycle.one, ?_, rfl⟩
  intro _ _ _ T a b d t α
  obtain rfl : a = b := hX.hom_ext _ _
  change 𝒢.comp _ (𝒢.id t) (𝒢.comp _ (𝒢.id t) α) = E.act 1 (𝒢.comp _ (𝒢.id t) α)
  rw [E.act_one, 𝒢.id_comp (e a a)]

/-- If the isomorphisms of a gluing satisfy the cocycle condition, then `j` lifts to an object
over `X`. -/
theorem exists_lift_of_strict {𝒰 : Cover.{max u v} X} (h𝒰 : IsCovering J 𝒰)
    {L : E.LocalLift j 𝒰} (G : Gluing L)
    (hG : ∀ (k l m : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (d : T ⟶ 𝒰.obj m)
      (t : 𝒢.Obj T) (α : 𝒢.Hom a t (L.obj k)),
      G.map l m b d t (G.map k l a b t α) = G.map k m a d t α) :
    ∃ i : 𝒢.Obj X, Nonempty (ℋ.Hom (𝟙 X) (E.F.obj i) j) := by
  obtain ⟨i, ψ, hψ⟩ := E.isGerbe.isStack.2 𝒰 h𝒰 L.obj (fun k l T a b _ t α => G.map k l a b t α)
    (fun k l T T' φ a b a' b' ha hb _ _ t t' c α => G.natural k l ha hb c α)
    (fun k l m T a b d _ _ t α => hG k l m a b d t α)
  have hψ' : ∀ (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) {s : T ⟶ X}
      (ha : a ≫ 𝒰.arr k = s) (hb : b ≫ 𝒰.arr l = s) (t : 𝒢.Obj T) (α : 𝒢.Hom a t (L.obj k)),
      𝒢.comp ha α (ψ k) = 𝒢.comp hb (G.map k l a b t α) (ψ l) := by
    intro k l T a b s ha hb t α
    subst hb
    exact hψ k l a b ha t α
  refine ⟨i, ?_⟩
  -- Over each member of the sieve there is one morphism to `j` compatible with all `hom k`.
  have H : ∀ {V : C} (g : V ⟶ X), 𝒰.sieve g → ∀ (y : ℋ.Obj V) (α : ℋ.Hom g y (E.F.obj i)),
      ∃ m : ℋ.Hom (g ≫ 𝟙 X) y j, ∀ (l : 𝒰.ι) (b : V ⟶ 𝒰.obj l) (hb : b ≫ 𝒰.arr l = g)
        (hb' : b ≫ 𝒰.arr l = g ≫ 𝟙 X) (β : ℋ.Hom b y (E.F.obj (L.obj l))),
        ℋ.comp hb β (E.F.map (ψ l)) = α → ℋ.comp hb' β (L.hom l) = m := by
    intro V g hg y α
    obtain ⟨k, a, rfl⟩ := (mem_sieve_iff 𝒰 _).1 hg
    obtain ⟨γ, hγ, -⟩ := ℋ.lift rfl (E.F.map (ψ k)) α
    refine ⟨ℋ.comp (Category.comp_id _).symm γ (L.hom k), fun l b hb hb' β hβ => ?_⟩
    obtain ⟨t, ⟨τ⟩⟩ := 𝒢.pull a (L.obj k)
    obtain ⟨u, rfl, -⟩ := ℋ.lift (Category.id_comp a) (E.F.map τ) γ
    have hβ' : β = ℋ.comp (Category.id_comp b) u (E.F.map (G.map k l a b t τ)) := by
      refine FibredGroupoid.cancel hb (E.F.map (ψ l)) ?_
      rw [hβ, ← hγ, ℋ.assoc _ _ rfl (Category.id_comp _), ℋ.assoc _ _ hb (Category.id_comp _),
        ← E.F.map_comp, ← E.F.map_comp, hψ' k l a b rfl hb t τ]
    rw [hβ', ℋ.assoc _ _ hb' (Category.id_comp _),
      ℋ.assoc _ _ (Category.comp_id _).symm (Category.id_comp _),
      G.lifts k l (Category.comp_id _).symm hb']
  choose m hm using @H
  obtain ⟨M, -, -⟩ := E.isGerbe'.isStack.1 (𝟙 X) (E.F.obj i) j 𝒰.sieve h𝒰
    (fun g hg y α => m g hg y α) (by
      intro V V' g hg κ hκ y y' c α
      obtain ⟨k, a, rfl⟩ := (mem_sieve_iff 𝒰 _).1 hg
      obtain ⟨γ, hγ, -⟩ := ℋ.lift rfl (E.F.map (ψ k)) α
      beta_reduce
      rw [← hm _ hg y α k a rfl (Category.comp_id _).symm γ hγ]
      rw [← hm _ hκ y' _ k (κ ≫ a) (Category.assoc _ _ _)
        ((Category.assoc _ _ _).trans (Category.comp_id _).symm) (ℋ.comp rfl c γ)
        (by rw [ℋ.assoc _ _ rfl rfl, hγ])]
      exact ℋ.assoc _ _ _ _ _ _ _)
  exact ⟨M⟩

/-- **Yekutieli, Theorem 4.17 (obstruction to lifting objects).** Let `1 → 𝒩 → 𝒢 → ℋ → 1` be a
central extension of gerbes on a site with final object `X`. Let `j` be an object of `ℋ` over `X`
whose obstruction class `x = cl²_F(j)` in `Ȟ²(X, 𝒩)` is defined. Then there is an object `i` of `𝒢`
over `X` with an isomorphism `F(i) ≅ j` if and only if `x` is trivial. -/
theorem yekutieli_theorem_4_17 (hX : IsTerminal X)
    {x : CechH2 𝒩 (IsCovering J : Cover.{max u v} X → Prop)} (hx : E.IsObstructionClass j x) :
    (∃ i : 𝒢.Obj X, Nonempty (ℋ.Hom (𝟙 X) (E.F.obj i) j)) ↔ x = trivialClass J X 𝒩 := by
  constructor
  · rintro ⟨i, ⟨θ⟩⟩
    exact hx.unique hX (isObstructionClass_trivial hX i θ)
  · rintro rfl
    obtain ⟨𝒰, h𝒰, L, G, c, h, hc⟩ := hx
    rw [← cechClass_one 𝒰 h𝒰, cechClass_eq_one_iff E.mul_comm (isCoverDirected J X)] at hc
    obtain ⟨𝒱, h𝒱, ρ, hρ⟩ := hc
    have H : ∀ m, ∃ (z : 𝒢.Obj (𝒱.obj m)) (_ : 𝒢.Hom (ρ.f m) z (L.obj (ρ.r m))), True := fun m => by
      obtain ⟨z, ⟨p⟩⟩ := 𝒢.pull (ρ.f m) (L.obj (ρ.r m))
      exact ⟨z, p, trivial⟩
    choose z p _ using H
    obtain ⟨G₁, h₁⟩ := G.exists_pull ρ
      ⟨z, fun m => ℋ.comp (ρ.w m) (E.F.map (p m)) (L.hom (ρ.r m))⟩ p (fun m => rfl) h
    obtain ⟨G₂, h₂⟩ := G₁.exists_strict h₁ hρ
    exact exists_lift_of_strict h𝒱 G₂ h₂

/-- **Theorem 4.17 for a topological space `Y`,** the setting of the paper. The site is that of the
open sets of `Y`, and `j` is a global object of `ℋ`.

Cited result: arxiv-0801.0083v4#theorem:4.17 -/
theorem yekutieli_theorem_4_17_opens {Y : Type u} [TopologicalSpace Y]
    {𝒢 : FibredGroupoid.{w₁, w₂} (TopologicalSpace.Opens Y)}
    {ℋ : FibredGroupoid.{w₃, w₄} (TopologicalSpace.Opens Y)}
    {𝒩 : (TopologicalSpace.Opens Y)ᵒᵖ ⥤ GrpCat.{w}}
    (E : CentralExtension.{u} (Opens.grothendieckTopology Y) 𝒢 ℋ 𝒩) (j : ℋ.Obj ⊤)
    {x : CechH2 𝒩 (IsCovering (Opens.grothendieckTopology Y) :
      Cover.{u} (⊤ : TopologicalSpace.Opens Y) → Prop)} (hx : E.IsObstructionClass j x) :
    (∃ i : 𝒢.Obj ⊤, Nonempty (ℋ.Hom (𝟙 ⊤) (E.F.obj i) j)) ↔
      x = trivialClass (Opens.grothendieckTopology Y) ⊤ 𝒩 :=
  yekutieli_theorem_4_17 isTerminalTop hx

end CentralExtension

end MathlibExt.FibredGerbe
