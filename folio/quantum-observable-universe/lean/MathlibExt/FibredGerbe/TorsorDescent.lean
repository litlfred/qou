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

end Descent

end Torsor

end MathlibExt.FibredGerbe
