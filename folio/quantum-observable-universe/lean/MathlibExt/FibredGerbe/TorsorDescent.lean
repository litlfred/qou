import MathlibExt.FibredGerbe.Torsor

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Descent for torsors: the torsors under a sheaf of groups form a stack

Given torsors `x k` over the members `𝒰.obj k` of a covering family of `X`, and compatible
isomorphisms `g k l` between them on the overlaps (natural in the test object and satisfying the
cocycle condition), there is a torsor over `X` which restricts to them.

The glued torsor has, over `s : V ⟶ X`, the *descent sections*: families `σ t k a` of sections of
`x k` over every `a : W ⟶ 𝒰.obj k` lying over `t ≫ s`, compatible with restriction and carried
into one another by the transition maps. Its fibres therefore live in a universe containing the
objects and arrows of `C` and the index of the cover, which is why the stack statement is made for
torsors with fibres in `max u v w' t`.

-- Ref: J. Giraud, *Cohomologie non abélienne*, Springer 1971, Chap. II §1.4 (descent for
--   sheaves) and Chap. III §1.4 (the torsors form a stack).
-- Ref: [yekutieli2010] §2, arXiv:0801.0083.
-/

set_option autoImplicit false

universe t w w' v u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite _root_.CentralExtension.CechGerbe

variable {C : Type u} [Category.{v} C] {J : GrothendieckTopology C} {𝒩 : Cᵒᵖ ⥤ GrpCat.{w}}

namespace Torsor

section Descent

variable {X : C} {𝒰 : Cover.{w'} X} {x : ∀ k, Torsor.{max u v w' t} J 𝒩 (𝒰.obj k)}
  (g : ∀ (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l), a ≫ 𝒰.arr k = b ≫ 𝒰.arr l →
    ∀ z : Torsor.{max u v w' t} J 𝒩 T, Hom a z (x k) → Hom b z (x l))
  (hn : ∀ (k l : 𝒰.ι) {T T' : C} (φ : T' ⟶ T) (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
      (a' : T' ⟶ 𝒰.obj k) (b' : T' ⟶ 𝒰.obj l) (ha : φ ≫ a = a') (hb : φ ≫ b = b')
      (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (e' : a' ≫ 𝒰.arr k = b' ≫ 𝒰.arr l)
      (z : Torsor.{max u v w' t} J 𝒩 T) (z' : Torsor.{max u v w' t} J 𝒩 T') (c : Hom φ z' z)
      (α : Hom a z (x k)),
      g k l a' b' e' z' (Hom.comp ha c α) = Hom.comp hb c (g k l a b e z α))
  (hc : ∀ (k l m : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (d : T ⟶ 𝒰.obj m)
      (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (e' : b ≫ 𝒰.arr l = d ≫ 𝒰.arr m)
      (z : Torsor.{max u v w' t} J 𝒩 T) (α : Hom a z (x k)),
      g l m b d e' z (g k l a b e z α) = g k m a d (e.trans e') z α)

/-- The transition map on sections. -/
def tau (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
    (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (w : (x k).Fib a) : (x l).Fib b :=
  (x l).res (𝟙 T) (by simp)
    ((g k l a b e ((x k).restrict a) ((x k).restrictHom a)).map (𝟙 T) ((x k).res (𝟙 T) rfl w))

include hn in
/-- The gluing isomorphisms are computed by `tau`. -/
theorem g_map_eq (k l : 𝒰.ι) {T W : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
    (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (z : Torsor.{max u v w' t} J 𝒩 T) (α : Hom a z (x k))
    (t' : W ⟶ T) (c : z.Fib t') :
    (g k l a b e z α).map t' c
      = (x l).res (𝟙 W) (by simp)
          (tau.{t} g k l (t' ≫ a) (t' ≫ b) (by simp [e]) (α.map t' c)) := by
  obtain ⟨c₁, hc₁, -⟩ := Hom.lift (rfl : t' ≫ a = t' ≫ a) α ((x k).restrictHom (t' ≫ a))
  have H := hn k l t' a b (t' ≫ a) (t' ≫ b) rfl rfl e (by simp [e]) z ((x k).restrict (t' ≫ a))
    c₁ α
  rw [hc₁] at H
  have hd : c₁.map (𝟙 W) ((x k).res (𝟙 W) rfl (α.map t' c)) = z.res (𝟙 W) (by simp) c := by
    apply α.map_injective
    have h1 := congrArg (fun m : Hom (t' ≫ a) ((x k).restrict (t' ≫ a)) (x k) =>
      m.map (𝟙 W) ((x k).res (𝟙 W) rfl (α.map t' c))) hc₁
    simp only [Hom.comp_map] at h1
    rw [α.map_res (𝟙 W) t' (𝟙 W ≫ t') rfl c]
    have h2 := congrArg ((x k).res (𝟙 W) (by simp : 𝟙 W ≫ 𝟙 W ≫ t' ≫ a = (𝟙 W ≫ t') ≫ a)) h1
    rw [(x k).res_one_one, (x k).res_id' _ rfl] at h2
    rw [h2]
    exact (x k).res_one_one _ _ _ _
    all_goals simp
  dsimp only [tau]
  rw [H, Hom.comp_map, hd, (g k l a b e z α).map_res (𝟙 W) t' (𝟙 W ≫ t') rfl c,
    (x l).res_one_one, (x l).res_one_one, (x l).res_one_one, (x l).res_id' _ rfl]
  all_goals simp

theorem tau_eq (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
    (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (w : (x k).Fib a) :
    tau.{t} g k l a b e w = (x l).res (𝟙 T) (by simp)
      ((g k l a b e ((x k).restrict a) ((x k).restrictHom a)).map (𝟙 T) ((x k).res (𝟙 T) rfl w)) :=
  rfl

theorem tau_congr (k l : 𝒰.ι) {T : C} (a a' : T ⟶ 𝒰.obj k) (b b' : T ⟶ 𝒰.obj l) (ha : a = a')
    (hb : b = b') (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (e' : a' ≫ 𝒰.arr k = b' ≫ 𝒰.arr l)
    (w : (x k).Fib a) :
    tau.{t} g k l a b e w
      = (x l).res (𝟙 T) (by subst hb; simp) (tau.{t} g k l a' b' e' ((x k).res (𝟙 T) (by subst ha; simp) w)) := by
  subst ha hb
  rw [(x k).res_id' _ rfl, (x l).res_id' _ rfl]

include hn in
theorem tau_res (k l : 𝒰.ι) {T T' : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
    (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (h : T' ⟶ T) (w : (x k).Fib a) :
    (x l).res h rfl (tau.{t} g k l a b e w)
      = tau.{t} g k l (h ≫ a) (h ≫ b) (by simp [e]) ((x k).res h rfl w) := by
  rw [tau_eq, (x l).res_res' (𝟙 T) h h (Category.comp_id h),
    ← (g k l a b e ((x k).restrict a) ((x k).restrictHom a)).map_res h (𝟙 T) h (Category.comp_id h),
    g_map_eq.{t} g hn]
  show (x l).res (𝟙 T') _ (tau.{t} g k l (h ≫ a) (h ≫ b) _ ((x k).res h _ ((x k).res (𝟙 T) rfl w))) = _
  rw [(x k).res_res' (𝟙 T) h h (Category.comp_id h) _ _ rfl, (x l).res_id' _ rfl]
  all_goals simp

theorem tau_smul (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
    (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (n : 𝒩.obj (op T)) (w : (x k).Fib a) :
    tau.{t} g k l a b e ((x k).smul n w) = (x l).smul n (tau.{t} g k l a b e w) := by
  rw [tau_eq, tau_eq, (x k).res_smul]
  erw [Hom.map_smul]
  rw [(x l).res_smul]
  simp

include hn hc in
theorem tau_cocycle (k l m : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
    (d : T ⟶ 𝒰.obj m) (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (e' : b ≫ 𝒰.arr l = d ≫ 𝒰.arr m)
    (w : (x k).Fib a) :
    tau.{t} g l m b d e' (tau.{t} g k l a b e w) = tau.{t} g k m a d (e.trans e') w := by
  have H := hc k l m a b d e e' ((x k).restrict a) ((x k).restrictHom a)
  rw [tau_congr.{t} g l m b (𝟙 T ≫ b) d (𝟙 T ≫ d) (by simp) (by simp) e' (by simp [e']),
    tau_eq.{t} g k m, ← H, g_map_eq.{t} g hn l m b d e' _ _ (𝟙 T), tau_eq.{t} g k l, (x l).res_one_one,
    (x l).res_id' _ rfl, (x m).res_one_one]
  all_goals simp

theorem _root_.MathlibExt.FibredGerbe.Torsor.res_one_injective {T U : C} (P : Torsor.{t} J 𝒩 T)
    {s s' : U ⟶ T} (e : 𝟙 U ≫ s = s') {a a' : P.Fib s} (h : P.res (𝟙 U) e a = P.res (𝟙 U) e a') :
    a = a' := by
  have h2 := congrArg (P.res (𝟙 U) (by rw [← e]; simp : 𝟙 U ≫ s' = s)) h
  rwa [P.res_one_one, P.res_one_one, P.res_id' _ rfl, P.res_id' _ rfl] at h2
  all_goals simp

theorem tau_injective (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
    (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) {w w' : (x k).Fib a}
    (h : tau.{t} g k l a b e w = tau.{t} g k l a b e w') : w = w' := by
  rw [tau_eq.{t} g, tau_eq.{t} g] at h
  have h1 := (x l).res_one_injective _ h
  have h2 := Hom.map_injective _ _ h1
  exact (x k).res_one_injective _ h2

include hn hc in
theorem tau_self (k : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (e : a ≫ 𝒰.arr k = a ≫ 𝒰.arr k)
    (w : (x k).Fib a) : tau.{t} g k k a a e w = w :=
  tau_injective.{t} g k k a a e (tau_cocycle.{t} g hn hc k k k a a a e e w)

variable (x) in
/-- **Descent sections** over `s : V ⟶ X`: a section of `x k` over every `a` lying over `t' ≫ s`,
compatible with restriction and carried into one another by `tau`. -/
def DSec {V : C} (s : V ⟶ X) : Type (max u v w' t) :=
  { σ : ∀ {W : C} (t' : W ⟶ V) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k), a ≫ 𝒰.arr k = t' ≫ s → (x k).Fib a //
    (∀ {W W' : C} (t' : W ⟶ V) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k) (ha : a ≫ 𝒰.arr k = t' ≫ s)
      (h : W' ⟶ W), (x k).res h rfl (σ t' k a ha) = σ (h ≫ t') k (h ≫ a) (by simp [ha])) ∧
    (∀ {W : C} (t' : W ⟶ V) (k l : 𝒰.ι) (a : W ⟶ 𝒰.obj k) (b : W ⟶ 𝒰.obj l)
      (ha : a ≫ 𝒰.arr k = t' ≫ s) (hb : b ≫ 𝒰.arr l = t' ≫ s),
      tau.{t} g k l a b (ha.trans hb.symm) (σ t' k a ha) = σ t' l b hb) }

theorem DSec.val_congr {V : C} {s : V ⟶ X} (σ : DSec.{t} x g s) {W : C} {t₁ t₂ : W ⟶ V}
    (h : t₁ = t₂) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k) (h₁ : a ≫ 𝒰.arr k = t₁ ≫ s)
    (h₂ : a ≫ 𝒰.arr k = t₂ ≫ s) : σ.1 t₁ k a h₁ = σ.1 t₂ k a h₂ := by
  subst h; rfl

/-- Restriction of descent sections. -/
def DSec.res {V V' : C} (h : V' ⟶ V) {s : V ⟶ X} {s' : V' ⟶ X} (e : h ≫ s = s')
    (σ : DSec.{t} x g s) : DSec.{t} x g s' :=
  ⟨fun t' k a ha => σ.1 (t' ≫ h) k a (by rw [ha, ← e, Category.assoc]),
    fun t' k a ha h' => by rw [σ.2.1]; exact DSec.val_congr.{t} g σ (Category.assoc _ _ _).symm _ _ _ _,
    fun t' k l a b ha hb => σ.2.2 _ k l a b _ _⟩

theorem DSec.ext {V : C} {s : V ⟶ X} {σ σ' : DSec.{t} x g s}
    (H : ∀ {W : C} (t' : W ⟶ V) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k) (ha : a ≫ 𝒰.arr k = t' ≫ s),
      σ.1 t' k a ha = σ'.1 t' k a ha) : σ = σ' := by
  apply Subtype.ext
  funext W t' k a ha
  exact H t' k a ha

/-- The action on descent sections. -/
def DSec.smul {V : C} {s : V ⟶ X} (n : 𝒩.obj (op V)) (σ : DSec.{t} x g s) : DSec.{t} x g s :=
  ⟨fun t' k a ha => (x k).smul (𝒩.map t'.op n) (σ.1 t' k a ha),
    fun t' k a ha h => by
      rw [(x k).res_smul, σ.2.1]
      show _ = (x k).smul (𝒩.map (h ≫ t').op n) _
      rw [op_comp, Functor.map_comp, GrpCat.comp_apply],
    fun t' k l a b ha hb => by rw [tau_smul, σ.2.2]⟩

include hn hc in
/-- The descent section generated by a section of one `x k`. -/
def secOf (k : 𝒰.ι) {W : C} (a : W ⟶ 𝒰.obj k) (s' : W ⟶ X) (hs : a ≫ 𝒰.arr k = s')
    (w : (x k).Fib a) : DSec.{t} x g s' :=
  ⟨fun t'' l b hb => tau.{t} g k l (t'' ≫ a) b (by rw [Category.assoc, hs, hb]) ((x k).res t'' rfl w),
    fun t'' l b hb h => by
      rw [tau_res.{t} g hn, tau_congr.{t} g k l _ ((h ≫ t'') ≫ a) _ (h ≫ b)
        (Category.assoc _ _ _).symm rfl, (x l).res_id' _ rfl]
      congr 1
      rw [(x k).res_res, (x k).res_res]
      exact (x k).res_congr (by simp) _ _ _
      all_goals simp only [Category.assoc, hs, hb],
    fun t'' l m b d hb hd => tau_cocycle.{t} g hn hc k l m _ b d _ _ _⟩

theorem DSec.res_id {V : C} {s : V ⟶ X} (e : 𝟙 V ≫ s = s) (σ : DSec.{t} x g s) :
    DSec.res.{t} g (𝟙 V) e σ = σ :=
  DSec.ext.{t} g fun t' k a ha => DSec.val_congr.{t} g σ (Category.comp_id t') k a _ ha

theorem DSec.res_res {U V W : C} (h : V ⟶ U) (k : W ⟶ V) {s : U ⟶ X} {s' : V ⟶ X}
    {s'' : W ⟶ X} (e : h ≫ s = s') (e' : k ≫ s' = s'') (σ : DSec.{t} x g s) :
    DSec.res.{t} g k e' (DSec.res.{t} g h e σ)
      = DSec.res.{t} g (k ≫ h) (by rw [Category.assoc, e, e']) σ :=
  DSec.ext.{t} g fun _ l a _ => DSec.val_congr.{t} g σ (Category.assoc _ _ _) l a _ _

theorem DSec.one_smul {V : C} {s : V ⟶ X} (σ : DSec.{t} x g s) : DSec.smul.{t} g 1 σ = σ :=
  DSec.ext.{t} g fun t' k a ha => by
    show (x k).smul (𝒩.map t'.op 1) _ = _
    rw [map_one, (x k).one_smul]

theorem DSec.mul_smul {V : C} {s : V ⟶ X} (m n : 𝒩.obj (op V)) (σ : DSec.{t} x g s) :
    DSec.smul.{t} g (m * n) σ = DSec.smul.{t} g m (DSec.smul.{t} g n σ) :=
  DSec.ext.{t} g fun t' k a ha => by
    show (x k).smul (𝒩.map t'.op (m * n)) _ = (x k).smul (𝒩.map t'.op m) ((x k).smul _ _)
    rw [map_mul, (x k).mul_smul]

theorem DSec.res_smul {U V : C} (h : V ⟶ U) {s : U ⟶ X} {s' : V ⟶ X} (e : h ≫ s = s')
    (n : 𝒩.obj (op U)) (σ : DSec.{t} x g s) :
    DSec.res.{t} g h e (DSec.smul.{t} g n σ) = DSec.smul.{t} g (𝒩.map h.op n) (DSec.res.{t} g h e σ) :=
  DSec.ext.{t} g fun t' k a ha => by
    show (x k).smul (𝒩.map (t' ≫ h).op n) _ = (x k).smul (𝒩.map t'.op (𝒩.map h.op n)) _
    rw [op_comp, Functor.map_comp, GrpCat.comp_apply]
    rfl

theorem mem_sieve_iff {T : C} (f : T ⟶ X) :
    𝒰.sieve f ↔ ∃ (k : 𝒰.ι) (a : T ⟶ 𝒰.obj k), a ≫ 𝒰.arr k = f := by
  constructor
  · rintro ⟨Y, h, _, ⟨k⟩, rfl⟩
    exact ⟨k, h, rfl⟩
  · rintro ⟨k, a, rfl⟩
    exact ⟨_, a, _, ⟨k⟩, rfl⟩

/-- The pointwise quotient of two descent sections does not depend on the chart. -/
theorem DSec.quot_indep {V : C} {s : V ⟶ X} (σ τ : DSec.{t} x g s) {W : C} (t' : W ⟶ V)
    (k l : 𝒰.ι) (a : W ⟶ 𝒰.obj k) (b : W ⟶ 𝒰.obj l) (ha : a ≫ 𝒰.arr k = t' ≫ s)
    (hb : b ≫ 𝒰.arr l = t' ≫ s) :
    (x k).quot (σ.1 t' k a ha) (τ.1 t' k a ha) = (x l).quot (σ.1 t' l b hb) (τ.1 t' l b hb) := by
  symm
  apply (x l).quot_eq
  rw [← σ.2.2 t' k l a b ha hb, ← τ.2.2 t' k l a b ha hb, ← tau_smul, (x k).quot_smul]

/-- **The descent sections form an `𝒩`-torsor fibre**: the action is free and transitive. -/
theorem DSec.regular (h𝒩 : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)) (h𝒰 : 𝒰.sieve ∈ J X)
    {V : C} {s : V ⟶ X} (σ τ : DSec.{t} x g s) :
    ∃! n : 𝒩.obj (op V), DSec.smul.{t} g n σ = τ := by
  have hS : (𝒰.sieve).pullback s ∈ J V := J.pullback_stable s h𝒰
  have H := (isSheaf_iff_isSheaf_of_type J (𝒩 ⋙ forget GrpCat)).mp h𝒩 _ hS
  have hm : ∀ {W : C} (f : W ⟶ V), (𝒰.sieve).pullback s f →
      ∃ (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k), a ≫ 𝒰.arr k = f ≫ s :=
    fun f hf => (mem_sieve_iff (f ≫ s)).mp hf
  let fam : Presieve.FamilyOfElements (𝒩 ⋙ forget GrpCat) ((𝒰.sieve).pullback s).arrows :=
    fun _ f hf => (x (hm f hf).choose).quot
      (σ.1 f _ (hm f hf).choose_spec.choose (hm f hf).choose_spec.choose_spec)
      (τ.1 f _ (hm f hf).choose_spec.choose (hm f hf).choose_spec.choose_spec)
  have hfam : ∀ {W : C} (f : W ⟶ V) (hf : (𝒰.sieve).pullback s f) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k)
      (ha : a ≫ 𝒰.arr k = f ≫ s), fam f hf = (x k).quot (σ.1 f k a ha) (τ.1 f k a ha) :=
    fun f hf k a ha => DSec.quot_indep.{t} g σ τ f _ k _ a _ ha
  have hcomp : fam.Compatible := by
    rw [Presieve.compatible_iff_sieveCompatible]
    intro W W' f k' hf
    obtain ⟨l, a, ha⟩ := hm f hf
    rw [hfam f hf l a ha, hfam (k' ≫ f) (((𝒰.sieve).pullback s).downward_closed hf k') l (k' ≫ a)
      (by rw [Category.assoc, ha, Category.assoc]), ← σ.2.1, ← τ.2.1, (x l).quot_res]
    rfl
  obtain ⟨n, hn', hu⟩ := H fam hcomp
  have key : ∀ {W : C} (t' : W ⟶ V) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k) (ha : a ≫ 𝒰.arr k = t' ≫ s),
      𝒩.map t'.op n = (x k).quot (σ.1 t' k a ha) (τ.1 t' k a ha) := by
    intro W t' k a ha
    have ht : (𝒰.sieve).pullback s t' := (mem_sieve_iff (t' ≫ s)).mpr ⟨k, a, ha⟩
    rw [← hfam t' ht k a ha]
    exact hn' t' ht
  refine ⟨n, DSec.ext.{t} g fun t' k a ha => ?_, fun m hm' => hu m fun W f hf => ?_⟩
  · show (x k).smul (𝒩.map t'.op n) _ = _
    rw [key t' k a ha, (x k).quot_smul]
  · obtain ⟨k, a, ha⟩ := hm f hf
    rw [hfam f hf k a ha]
    symm
    apply (x k).quot_eq
    have := congrArg (fun ρ : DSec.{t} x g s => ρ.1 f k a ha) hm'
    exact this

include hn hc in
/-- **The descent sections are locally nonempty.** -/
theorem DSec.locally (h𝒰 : 𝒰.sieve ∈ J X) {V : C} (s : V ⟶ X) :
    ∃ R ∈ J V, ∀ ⦃W : C⦄ (f : W ⟶ V), R f → Nonempty (DSec.{t} x g (f ≫ s)) := by
  let R : Sieve V :=
    { arrows := fun W f => ∃ (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k), a ≫ 𝒰.arr k = f ≫ s ∧
        Nonempty ((x k).Fib a)
      downward_closed := by
        rintro W W' f ⟨k, a, ha, ⟨w⟩⟩ h
        exact ⟨k, h ≫ a, by rw [Category.assoc, ha, Category.assoc], ⟨(x k).res h rfl w⟩⟩ }
  refine ⟨R, J.transitive (J.pullback_stable s h𝒰) R fun W f hf => ?_,
    fun W f ⟨k, a, ha, ⟨w⟩⟩ => ⟨secOf.{t} g hn hc k a _ ha w⟩⟩
  obtain ⟨k, a, ha⟩ := (mem_sieve_iff (f ≫ s)).mp hf
  obtain ⟨R', hR', hne⟩ := (x k).locally a
  refine J.superset_covering ?_ hR'
  intro W' h hh
  obtain ⟨w⟩ := hne h hh
  exact ⟨k, h ≫ a, by rw [Category.assoc, ha, Category.assoc], ⟨w⟩⟩

/-- Restriction of a component, with the arrows written in any form. -/
theorem DSec.val_res_gen {V : C} {s : V ⟶ X} (σ : DSec.{t} x g s) {W W' : C} (t' : W ⟶ V)
    (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k) (ha : a ≫ 𝒰.arr k = t' ≫ s) (h : W' ⟶ W) {a' : W' ⟶ 𝒰.obj k}
    (e : h ≫ a = a') {t'' : W' ⟶ V} (et : h ≫ t' = t'') (ha' : a' ≫ 𝒰.arr k = t'' ≫ s) :
    (x k).res h e (σ.1 t' k a ha) = σ.1 t'' k a' ha' := by
  subst e et; exact σ.2.1 t' k a ha h

section Glue

variable {U : C} {s : U ⟶ X} {R : Sieve U}
  (b : ∀ ⦃V : C⦄ (f : V ⟶ U), R f → DSec.{t} x g (f ≫ s))
  (hb : ∀ ⦃V V' : C⦄ (f : V ⟶ U) (hf : R f) (k' : V' ⟶ V) (hk : R (k' ≫ f)),
    DSec.res.{t} g k' (Category.assoc k' f s).symm (b f hf) = b (k' ≫ f) hk)

include hb in
theorem bval {W W' : C} (f : W ⟶ U) (hf : R f) (h : W' ⟶ W) {f' : W' ⟶ U} (hf' : R f')
    (hh : h ≫ f = f') (k : 𝒰.ι) (a : W' ⟶ 𝒰.obj k) (ha : a ≫ 𝒰.arr k = h ≫ f ≫ s)
    (ha' : a ≫ 𝒰.arr k = 𝟙 W' ≫ f' ≫ s) :
    (b f hf).1 h k a ha = (b f' hf').1 (𝟙 W') k a ha' := by
  subst hh
  have := congrArg (fun ρ : DSec.{t} x g ((h ≫ f) ≫ s) => ρ.1 (𝟙 W') k a
    (by rw [ha', Category.assoc])) (hb f hf h hf')
  refine (DSec.val_congr.{t} g (b f hf) (Category.id_comp h).symm k a ha _).trans (this.trans ?_)
  exact DSec.val_congr.{t} g _ rfl k a _ _

/-- The family to glue for one component. -/
def bfam {W : C} (t' : W ⟶ U) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k) (ha : a ≫ 𝒰.arr k = t' ≫ s) :
    ∀ ⦃W' : C⦄ (h : W' ⟶ W), R.pullback t' h → (x k).Fib (h ≫ a) :=
  fun W' h hh => (b (h ≫ t') hh).1 (𝟙 W') k (h ≫ a) (by simp [ha])

include hb in
theorem bfam_compat {W : C} (t' : W ⟶ U) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k)
    (ha : a ≫ 𝒰.arr k = t' ≫ s) ⦃V V' : C⦄ (h : V ⟶ W) (hh : R.pullback t' h) (k' : V' ⟶ V)
    (hk : R.pullback t' (k' ≫ h)) :
    (x k).res k' (Category.assoc k' h a).symm (bfam.{t} g b t' k a ha h hh)
      = bfam.{t} g b t' k a ha (k' ≫ h) hk := by
  dsimp only [bfam]
  rw [DSec.val_res_gen.{t} g (b (h ≫ t') hh) (𝟙 V) k (h ≫ a) _ k' (Category.assoc k' h a).symm
    (Category.comp_id k')]
  · exact bval.{t} g b hb (h ≫ t') hh k' hk (Category.assoc _ _ _).symm k _ _ _
  · simp [ha]

variable (hR : R ∈ J U)

include hb in
/-- The glued component. -/
noncomputable def gval {W : C} (t' : W ⟶ U) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k)
    (ha : a ≫ 𝒰.arr k = t' ≫ s) : (x k).Fib a :=
  ((x k).glue a (R.pullback t') (J.pullback_stable t' hR) (bfam.{t} g b t' k a ha)
    (bfam_compat.{t} g b hb t' k a ha)).exists.choose

theorem gval_spec {W : C} (t' : W ⟶ U) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k)
    (ha : a ≫ 𝒰.arr k = t' ≫ s) ⦃W' : C⦄ (h : W' ⟶ W) (hh : R.pullback t' h) :
    (x k).res h rfl (gval.{t} g b hb hR t' k a ha) = bfam.{t} g b t' k a ha h hh :=
  ((x k).glue a (R.pullback t') (J.pullback_stable t' hR) (bfam.{t} g b t' k a ha)
    (bfam_compat.{t} g b hb t' k a ha)).exists.choose_spec h hh

theorem gval_spec_gen {W W' : C} (t' : W ⟶ U) (k : 𝒰.ι) (a : W ⟶ 𝒰.obj k)
    (ha : a ≫ 𝒰.arr k = t' ≫ s) (h : W' ⟶ W) {a' : W' ⟶ 𝒰.obj k} (e : h ≫ a = a')
    {f : W' ⟶ U} (hf : R f) (ef : h ≫ t' = f) (ha' : a' ≫ 𝒰.arr k = 𝟙 W' ≫ f ≫ s) :
    (x k).res h e (gval.{t} g b hb hR t' k a ha) = (b f hf).1 (𝟙 W') k a' ha' := by
  subst e ef
  exact gval_spec.{t} g b hb hR t' k a ha h hf

include hn in
/-- **The glued descent section.** -/
noncomputable def gsec : DSec.{t} x g s :=
  ⟨fun t' k a ha => gval.{t} g b hb hR t' k a ha,
    fun t' k a ha h => by
      apply (x k).ext_of_res (J.pullback_stable (h ≫ t') hR)
      intro W'' h₂ hh₂
      rw [(x k).res_res, gval_spec.{t} g b hb hR (h ≫ t') k (h ≫ a) (by simp [ha]) h₂ hh₂]
      exact gval_spec_gen.{t} g b hb hR t' k a ha (h₂ ≫ h) (Category.assoc _ _ _) hh₂
        (Category.assoc _ _ _) _,
    fun t' k l a b' ha hb' => by
      apply (x l).ext_of_res (J.pullback_stable t' hR)
      intro W'' h hh
      rw [tau_res.{t} g hn, gval_spec.{t} g b hb hR t' k a ha h hh,
        gval_spec.{t} g b hb hR t' l b' hb' h hh]
      exact (b (h ≫ t') hh).2.2 (𝟙 _) k l (h ≫ a) (h ≫ b') _ _⟩

theorem gsec_res ⦃V : C⦄ (f : V ⟶ U) (hf : R f) :
    DSec.res.{t} g f rfl (gsec.{t} g hn b hb hR) = b f hf := by
  refine DSec.ext.{t} g fun t' k a ha => ?_
  show gval.{t} g b hb hR (t' ≫ f) k a _ = _
  refine ((x k).res_id' (𝟙 _) rfl (Category.id_comp a) _).symm.trans ?_
  rw [gval_spec_gen.{t} g b hb hR (t' ≫ f) k a _ (𝟙 _) (Category.id_comp a)
    (R.downward_closed hf t') (Category.id_comp _) (by simp [ha])]
  exact (bval.{t} g b hb f hf t' (R.downward_closed hf t') rfl k a ha _).symm

theorem gsec_unique (σ' : DSec.{t} x g s)
    (H : ∀ ⦃V : C⦄ (f : V ⟶ U) (hf : R f), DSec.res.{t} g f rfl σ' = b f hf) :
    σ' = gsec.{t} g hn b hb hR := by
  refine DSec.ext.{t} g fun t' k a ha => ?_
  apply (x k).ext_of_res (J.pullback_stable t' hR)
  intro W'' h hh
  show _ = (x k).res h rfl (gval.{t} g b hb hR t' k a ha)
  rw [gval_spec.{t} g b hb hR t' k a ha h hh, σ'.2.1]
  dsimp only [bfam]
  rw [← H (h ≫ t') hh]
  exact DSec.val_congr.{t} g σ' (Category.id_comp _).symm k _ _ _

end Glue

include hn hc in
theorem tau_self_gen (k : 𝒰.ι) {T : C} (a a' : T ⟶ 𝒰.obj k) (e : a ≫ 𝒰.arr k = a' ≫ 𝒰.arr k)
    (p : 𝟙 T ≫ a = a') (w : (x k).Fib a) : tau.{t} g k k a a' e w = (x k).res (𝟙 T) p w := by
  have h : a = a' := by simpa using p
  subst h
  rw [tau_self.{t} g hn hc, (x k).res_id' _ rfl]

include hn in
theorem tau_res_gen (k l : 𝒰.ι) {T T' : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l)
    (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l) (h : T' ⟶ T) {a' : T' ⟶ 𝒰.obj k} {b' : T' ⟶ 𝒰.obj l}
    (p : h ≫ a = a') (q : h ≫ b = b') (e' : a' ≫ 𝒰.arr k = b' ≫ 𝒰.arr l) (w : (x k).Fib a) :
    tau.{t} g k l a' b' e' ((x k).res h p w) = (x l).res h q (tau.{t} g k l a b e w) := by
  subst p q
  exact (tau_res.{t} g hn k l a b e h w).symm

include hn hc in
/-- A descent section is generated by any one of its components. -/
theorem DSec.eq_secOf (k : 𝒰.ι) {W : C} (a : W ⟶ 𝒰.obj k) {s' : W ⟶ X}
    (hs : a ≫ 𝒰.arr k = s') (σ : DSec.{t} x g s') (w : (x k).Fib a)
    (hw : σ.1 (𝟙 W) k a (by simp [hs]) = w) : σ = secOf.{t} g hn hc k a s' hs w := by
  subst hw
  refine DSec.ext.{t} g fun t'' l b hb => ?_
  show _ = tau.{t} g k l (t'' ≫ a) b _ ((x k).res t'' rfl (σ.1 (𝟙 W) k a _))
  rw [DSec.val_res_gen.{t} g σ (𝟙 W) k a _ t'' rfl (Category.comp_id t''), σ.2.2]
  simp [hs]

theorem secOf_self (k : 𝒰.ι) {W : C} (a : W ⟶ 𝒰.obj k) {s' : W ⟶ X} (hs : a ≫ 𝒰.arr k = s')
    (w : (x k).Fib a) {a' : W ⟶ 𝒰.obj k} (h : 𝟙 W ≫ a = a')
    (ha' : a' ≫ 𝒰.arr k = 𝟙 W ≫ s') :
    (secOf.{t} g hn hc k a s' hs w).1 (𝟙 W) k a' ha' = (x k).res (𝟙 W) h w := by
  show tau.{t} g k k (𝟙 W ≫ a) a' _ ((x k).res (𝟙 W) rfl w) = _
  rw [tau_self_gen.{t} g hn hc k _ _ _ (by simp [← h]), (x k).res_res]
  exact (x k).res_congr (by simp) _ _ _

/-- **The glued torsor.** -/
noncomputable def glued (h𝒩 : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)) (h𝒰 : 𝒰.sieve ∈ J X) :
    Torsor.{max u v w' t} J 𝒩 X where
  Fib s := DSec.{t} x g s
  res h _ _ e σ := DSec.res.{t} g h e σ
  res_id e σ := DSec.res_id.{t} g e σ
  res_res h k _ _ _ e e' σ := DSec.res_res.{t} g h k e e' σ
  smul n σ := DSec.smul.{t} g n σ
  one_smul σ := DSec.one_smul.{t} g σ
  mul_smul m n σ := DSec.mul_smul.{t} g m n σ
  res_smul h _ _ e n σ := DSec.res_smul.{t} g h e n σ
  regular σ τ := DSec.regular.{t} g h𝒩 h𝒰 σ τ
  locally s := DSec.locally.{t} g hn hc h𝒰 s
  glue _ _ hR b hb := ⟨gsec.{t} g hn b hb hR, gsec_res.{t} g hn b hb hR,
    fun σ' H => gsec_unique.{t} g hn b hb hR σ' H⟩

/-- **The glued torsor restricts to each piece.** -/
noncomputable def psi (h𝒩 : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)) (h𝒰 : 𝒰.sieve ∈ J X)
    (k : 𝒰.ι) : Hom (𝒰.arr k) (x k) (glued.{t} g hn hc h𝒩 h𝒰) where
  map s' w := secOf.{t} g hn hc k s' (s' ≫ 𝒰.arr k) rfl w
  map_res h s s' e w := by
    refine (DSec.eq_secOf.{t} g hn hc k s' rfl _ _ ?_).symm
    dsimp only [glued, DSec.res, secOf]
    rw [tau_self_gen.{t} g hn hc k _ _ _ (by simp [← e]), (x k).res_res]
    exact (x k).res_congr (by simp) _ _ _
  map_smul s n w := by
    refine (DSec.eq_secOf.{t} g hn hc k s rfl _ _ ?_).symm
    show (x k).smul (𝒩.map (𝟙 _).op n) ((secOf.{t} g hn hc k s _ rfl w).1 (𝟙 _) k s _) = _
    rw [secOf_self.{t} g hn hc k s rfl w (Category.id_comp s), (x k).res_id' _ rfl]
    simp

/-- **The restrictions are compatible with the gluing data.** -/
theorem psi_comm (h𝒩 : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)) (h𝒰 : 𝒰.sieve ∈ J X)
    (k l : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (e : a ≫ 𝒰.arr k = b ≫ 𝒰.arr l)
    (z : Torsor.{max u v w' t} J 𝒩 T) (α : Hom a z (x k)) :
    Hom.comp e α (psi.{t} g hn hc h𝒩 h𝒰 k)
      = Hom.comp rfl (g k l a b e z α) (psi.{t} g hn hc h𝒩 h𝒰 l) := by
  refine Hom.ext' fun s' c => ?_
  rw [Hom.comp_map, Hom.comp_map]
  refine (DSec.eq_secOf.{t} g hn hc l (s' ≫ b) (Category.assoc _ _ _) _ _ ?_).trans
    (DSec.eq_secOf.{t} g hn hc l (s' ≫ b) (Category.assoc _ _ _) _ _ rfl).symm
  dsimp only [glued, DSec.res, secOf, psi]
  rw [g_map_eq.{t} g hn, tau_self_gen.{t} g hn hc l _ _ _ ?_,
    tau_res_gen.{t} g hn k l (s' ≫ a) (s' ≫ b) _ _ ?_ ?_, (x l).res_res, (x l).res_res]
  · exact (x l).res_congr (by simp) _ _ _
  all_goals simp

end Descent

end Torsor

/-- **The `𝒩`-torsors form a stack** (Giraud III.1.4.5), for `𝒩` a sheaf of groups. -/
theorem torsors_isStack (h𝒩 : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)) :
    FibredGroupoid.IsStack.{w'} (torsors.{max u v w' t} J 𝒩) J :=
  ⟨torsors_isPrestack J 𝒩, fun {_} _ h𝒰 _ g hn hc =>
    ⟨Torsor.glued.{t} g hn hc h𝒩 h𝒰, Torsor.psi.{t} g hn hc h𝒩 h𝒰,
      fun k l => Torsor.psi_comm.{t} g hn hc h𝒩 h𝒰 k l⟩⟩

namespace Torsor

/-- A torsor with its fibres lifted to a larger universe. -/
def uliftT {T : C} (P : Torsor.{t} J 𝒩 T) : Torsor.{max t w'} J 𝒩 T where
  Fib s := ULift.{w'} (P.Fib s)
  res h _ _ e a := ⟨P.res h e a.down⟩
  res_id e a := ULift.ext (P.res_id e a.down)
  res_res h k _ _ _ e e' a := ULift.ext (P.res_res h k e e' a.down)
  smul n a := ⟨P.smul n a.down⟩
  one_smul a := ULift.ext (P.one_smul a.down)
  mul_smul m n a := ULift.ext (P.mul_smul m n a.down)
  res_smul h _ _ e n a := ULift.ext (P.res_smul h e n a.down)
  regular a b := by
    obtain ⟨n, hn, hu⟩ := P.regular a.down b.down
    exact ⟨n, ULift.ext hn, fun m hm => hu m (congrArg ULift.down hm)⟩
  locally s := by
    obtain ⟨R, hR, h⟩ := P.locally s
    exact ⟨R, hR, fun V f hf => let ⟨a⟩ := h f hf; ⟨⟨a⟩⟩⟩
  glue s R hR b hb := by
    obtain ⟨a, ha, hu⟩ := P.glue s R hR (fun V f hf => (b f hf).down)
      (fun V V' f hf k hk => congrArg ULift.down (hb f hf k hk))
    exact ⟨⟨a⟩, fun V f hf => ULift.ext (ha f hf),
      fun a' ha' => ULift.ext (hu a'.down fun V f hf => congrArg ULift.down (ha' f hf))⟩

end Torsor

/-- **The `𝒩`-torsors form a gerbe** (Giraud III.2.1.1), for `𝒩` a sheaf of groups: a stack in which
any two objects are locally isomorphic and objects exist locally. -/
theorem torsors_isGerbe (h𝒩 : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)) :
    FibredGroupoid.IsGerbe.{w'} (torsors.{max u v w w' t} J 𝒩) J where
  isStack := torsors_isStack.{max w t, w, w', v, u} h𝒩
  locallyNonempty T := ⟨⊤, J.top_mem T, fun V _ _ =>
    ⟨Torsor.uliftT.{w, w, max u v w' t} (Torsor.trivial J 𝒩 h𝒩 V)⟩⟩
  locallyConnected x y := torsors_locallyConnected J 𝒩 x y

end MathlibExt.FibredGerbe
