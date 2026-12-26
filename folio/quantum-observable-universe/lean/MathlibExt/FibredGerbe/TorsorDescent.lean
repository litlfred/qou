import MathlibExt.FibredGerbe.Torsor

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
  DSec.ext.{t} g fun t' l a ha => DSec.val_congr.{t} g σ (Category.assoc _ _ _) l a _ _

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

end Descent

end Torsor

end MathlibExt.FibredGerbe
