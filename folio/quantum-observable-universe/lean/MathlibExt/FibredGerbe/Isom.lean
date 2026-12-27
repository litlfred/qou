import MathlibExt.FibredGerbe.Defs

/-!
# Isomorphisms between restrictions of objects

Let `𝒢` be a category fibred in groupoids over `C`, `x` an object over `S`, `y` an object over `S'`,
and `a : T ⟶ S`, `b : T ⟶ S'`. An isomorphism from the restriction of `x` along `a` to the
restriction of `y` along `b` is given by its effect on the morphisms `t → x` over `a`, for `t` over
`T` (`Isom`). No choice of the restrictions is needed, and composition is strictly associative.

* `Isom.refl`, `Isom.symm`, `Isom.trans`, and the group `Isom x x a a`.
* `Isom.res`: the restriction along `φ : T' ⟶ T`.
* `Isom.ext_hom`: an isomorphism is determined by its value on one morphism.
* `Isom.toHom`: an isomorphism over `𝟙 T` is a morphism of `𝒢`.

-- Ref: [yekutieli2010] §2, arXiv:0801.0083.
-/

set_option autoImplicit false

universe w₁ w₂ v u

namespace MathlibExt.FibredGerbe

open CategoryTheory

variable {C : Type u} [Category.{v} C] {𝒢 : FibredGroupoid.{w₁, w₂} C}

/-- Isomorphisms from the restriction of `x` along `a` to the restriction of `y` along `b`. -/
structure Isom {S S' T : C} (x : 𝒢.Obj S) (y : 𝒢.Obj S') (a : T ⟶ S) (b : T ⟶ S') where
  /-- The effect on the morphisms to `x`. -/
  toFun : ∀ t : 𝒢.Obj T, 𝒢.Hom a t x → 𝒢.Hom b t y
  natural : ∀ {t' t : 𝒢.Obj T} (c : 𝒢.Hom (𝟙 T) t' t) (α : 𝒢.Hom a t x),
    toFun t' (𝒢.comp (Category.id_comp a) c α) = 𝒢.comp (Category.id_comp b) c (toFun t α)

namespace Isom

variable {S S' S'' T T' T'' : C} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} {z : 𝒢.Obj S''}
  {a : T ⟶ S} {b : T ⟶ S'} {d : T ⟶ S''}

@[ext]
theorem ext {f g : Isom x y a b} (h : ∀ t α, f.toFun t α = g.toFun t α) : f = g := by
  cases f; cases g
  congr
  funext t α
  exact h t α

/-- An isomorphism is determined by its value on one morphism. -/
theorem ext_hom {f g : Isom x y a b} {t : 𝒢.Obj T} (α : 𝒢.Hom a t x)
    (h : f.toFun t α = g.toFun t α) : f = g := by
  refine ext fun t' α' => ?_
  obtain ⟨c, rfl, -⟩ := 𝒢.lift (Category.id_comp a) α α'
  rw [f.natural, g.natural, h]

/-- The isomorphism with a given value on one morphism. -/
theorem exists_ofHom {t : 𝒢.Obj T} (α : 𝒢.Hom a t x) (β : 𝒢.Hom b t y) :
    ∃ f : Isom x y a b, f.toFun t α = β := by
  choose c hc hc' using fun (t' : 𝒢.Obj T) (α' : 𝒢.Hom a t' x) =>
    𝒢.lift (Category.id_comp a) α α'
  refine ⟨⟨fun t' α' => 𝒢.comp (Category.id_comp b) (c t' α') β, fun {t' t''} e α' => ?_⟩, ?_⟩
  · have h : c t' (𝒢.comp (Category.id_comp a) e α') =
        𝒢.comp (Category.id_comp _) e (c t'' α') := by
      refine (hc' _ _ _ ?_).symm
      beta_reduce
      rw [𝒢.assoc _ _ (Category.id_comp a) (Category.id_comp a), hc]
    beta_reduce
    rw [h, 𝒢.assoc _ _ (Category.id_comp b) (Category.id_comp b)]
  · have h : c t α = 𝒢.id t := (hc' _ _ _ (𝒢.id_comp _ _)).symm
    change 𝒢.comp _ (c t α) β = β
    rw [h, 𝒢.id_comp]

theorem bijective (f : Isom x y a b) (t : 𝒢.Obj T) : Function.Bijective (f.toFun t) := by
  constructor
  · intro α α' h
    obtain ⟨c, rfl, -⟩ := 𝒢.lift (Category.id_comp a) α' α
    rw [f.natural] at h
    have : c = 𝒢.id t := FibredGroupoid.cancel (Category.id_comp b) (f.toFun t α') (by
      rw [h, 𝒢.id_comp])
    rw [this, 𝒢.id_comp]
  · intro β
    obtain ⟨t₀, ⟨α₀⟩⟩ := 𝒢.pull a x
    obtain ⟨c, rfl, -⟩ := 𝒢.lift (Category.id_comp b) (f.toFun t₀ α₀) β
    exact ⟨_, f.natural c α₀⟩

/-- The identity. -/
def refl (x : 𝒢.Obj S) (a : T ⟶ S) : Isom x x a a := ⟨fun _ α => α, fun _ _ => rfl⟩

/-- The composition, first `f` and then `g`. -/
def trans (f : Isom x y a b) (g : Isom y z b d) : Isom x z a d :=
  ⟨fun t α => g.toFun t (f.toFun t α), fun c α => by
    beta_reduce
    rw [f.natural, g.natural]⟩

/-- The inverse. -/
noncomputable def symm (f : Isom x y a b) : Isom y x b a where
  toFun t := (Equiv.ofBijective _ (f.bijective t)).symm
  natural {t' t} c β := by
    rw [Equiv.symm_apply_eq]
    refine ((f.natural c _).trans ?_).symm
    exact congrArg _ ((Equiv.ofBijective _ (f.bijective t)).apply_symm_apply β)

@[simp] theorem trans_symm (f : Isom x y a b) : f.trans f.symm = refl x a :=
  ext fun t α => (Equiv.ofBijective _ (f.bijective t)).symm_apply_apply α

@[simp] theorem symm_trans (f : Isom x y a b) : f.symm.trans f = refl y b :=
  ext fun t β => (Equiv.ofBijective _ (f.bijective t)).apply_symm_apply β

@[simp] theorem refl_trans (f : Isom x y a b) : (refl x a).trans f = f := rfl

@[simp] theorem trans_refl (f : Isom x y a b) : f.trans (refl y b) = f := rfl

theorem trans_assoc {R : C} {w : 𝒢.Obj R} {e : T ⟶ R} (f : Isom x y a b) (g : Isom y z b d)
    (h : Isom z w d e) : (f.trans g).trans h = f.trans (g.trans h) := rfl

/-- The automorphisms of a restriction, with `f * g` the composition of `g` and then `f`. -/
noncomputable instance : Group (Isom x x a a) where
  mul f g := g.trans f
  one := refl x a
  inv f := f.symm
  mul_assoc _ _ _ := rfl
  one_mul _ := rfl
  mul_one _ := rfl
  inv_mul_cancel f := f.trans_symm

theorem mul_def (f g : Isom x x a a) : f * g = g.trans f := rfl

theorem one_def : (1 : Isom x x a a) = refl x a := rfl

theorem inv_def (f : Isom x x a a) : f⁻¹ = f.symm := rfl

/-! ### Restriction -/

section Res

variable {φ : T' ⟶ T} {a' : T' ⟶ S} {b' : T' ⟶ S'} {d' : T' ⟶ S''}

theorem exists_res (f : Isom x y a b) (ha : φ ≫ a = a') (hb : φ ≫ b = b') :
    ∃ g : Isom x y a' b', ∀ (t' : 𝒢.Obj T') (t : 𝒢.Obj T) (c : 𝒢.Hom φ t' t) (α : 𝒢.Hom a t x),
      g.toFun t' (𝒢.comp ha c α) = 𝒢.comp hb c (f.toFun t α) := by
  obtain ⟨t₀, ⟨α₀⟩⟩ := 𝒢.pull a x
  obtain ⟨t₁, ⟨c₁⟩⟩ := 𝒢.pull φ t₀
  obtain ⟨g, hg⟩ := exists_ofHom (𝒢.comp ha c₁ α₀) (𝒢.comp hb c₁ (f.toFun t₀ α₀))
  refine ⟨g, fun t' t c α => ?_⟩
  obtain ⟨e, rfl, -⟩ := 𝒢.lift (Category.id_comp a) α₀ α
  obtain ⟨e', he', -⟩ := 𝒢.lift (Category.id_comp φ) c₁ (𝒢.comp (Category.comp_id φ) c e)
  rw [f.natural, ← 𝒢.assoc (Category.comp_id φ) ha, ← 𝒢.assoc (Category.comp_id φ) hb, ← he',
    𝒢.assoc _ _ ha (Category.id_comp a'), 𝒢.assoc _ _ hb (Category.id_comp b'), g.natural, hg]

/-- The restriction along `φ`. -/
noncomputable def res (f : Isom x y a b) (ha : φ ≫ a = a') (hb : φ ≫ b = b') : Isom x y a' b' :=
  (f.exists_res ha hb).choose

theorem res_comp (f : Isom x y a b) (ha : φ ≫ a = a') (hb : φ ≫ b = b') {t' : 𝒢.Obj T'}
    {t : 𝒢.Obj T} (c : 𝒢.Hom φ t' t) (α : 𝒢.Hom a t x) :
    (f.res ha hb).toFun t' (𝒢.comp ha c α) = 𝒢.comp hb c (f.toFun t α) :=
  (f.exists_res ha hb).choose_spec t' t c α

/-- An isomorphism with the defining property of the restriction is the restriction. -/
theorem eq_res (f : Isom x y a b) (ha : φ ≫ a = a') (hb : φ ≫ b = b') {g : Isom x y a' b'}
    (h : ∀ (t' : 𝒢.Obj T') (t : 𝒢.Obj T) (c : 𝒢.Hom φ t' t) (α : 𝒢.Hom a t x),
      g.toFun t' (𝒢.comp ha c α) = 𝒢.comp hb c (f.toFun t α)) : g = f.res ha hb := by
  obtain ⟨t₀, ⟨α₀⟩⟩ := 𝒢.pull a x
  obtain ⟨t₁, ⟨c₁⟩⟩ := 𝒢.pull φ t₀
  exact ext_hom (𝒢.comp ha c₁ α₀) (by rw [h, res_comp])

theorem res_refl (ha : φ ≫ a = a') : (refl x a).res ha ha = refl x a' :=
  (eq_res _ ha ha fun _ _ _ _ => rfl).symm

theorem res_trans (f : Isom x y a b) (g : Isom y z b d) (ha : φ ≫ a = a') (hb : φ ≫ b = b')
    (hd : φ ≫ d = d') : (f.trans g).res ha hd = (f.res ha hb).trans (g.res hb hd) := by
  refine (eq_res _ ha hd fun t' t c α => ?_).symm
  change (g.res hb hd).toFun t' ((f.res ha hb).toFun t' _) = 𝒢.comp hd c (g.toFun t (f.toFun t α))
  rw [res_comp, res_comp]

theorem res_symm (f : Isom x y a b) (ha : φ ≫ a = a') (hb : φ ≫ b = b') :
    f.symm.res hb ha = (f.res ha hb).symm := by
  have h : (f.res ha hb).trans (f.symm.res hb ha) = refl x a' := by
    rw [← res_trans, trans_symm, res_refl]
  calc f.symm.res hb ha = ((f.res ha hb).symm.trans (f.res ha hb)).trans (f.symm.res hb ha) := by
        rw [symm_trans, refl_trans]
    _ = _ := by rw [trans_assoc, h, trans_refl]

theorem res_res {ψ : T'' ⟶ T'} {χ : T'' ⟶ T} {a'' : T'' ⟶ S} {b'' : T'' ⟶ S'}
    (f : Isom x y a b) (ha : φ ≫ a = a') (hb : φ ≫ b = b') (ha' : ψ ≫ a' = a'')
    (hb' : ψ ≫ b' = b'') (hχ : ψ ≫ φ = χ) (ha'' : χ ≫ a = a'') (hb'' : χ ≫ b = b'') :
    (f.res ha hb).res ha' hb' = f.res ha'' hb'' := by
  obtain ⟨t₀, ⟨α₀⟩⟩ := 𝒢.pull a x
  obtain ⟨t₁, ⟨c₁⟩⟩ := 𝒢.pull φ t₀
  obtain ⟨t₂, ⟨c₂⟩⟩ := 𝒢.pull ψ t₁
  refine ext_hom (𝒢.comp ha' c₂ (𝒢.comp ha c₁ α₀)) ?_
  rw [res_comp, res_comp, ← 𝒢.assoc hχ ha'' ha ha', res_comp, 𝒢.assoc hχ hb'' hb hb']

theorem res_id (f : Isom x y a b) : f.res (Category.id_comp a) (Category.id_comp b) = f :=
  (eq_res _ _ _ fun _ _ c α => f.natural c α).symm

/-- Restriction as a homomorphism of groups. -/
noncomputable def resHom (ha : φ ≫ a = a') : Isom x x a a →* Isom x x a' a' where
  toFun f := f.res ha ha
  map_one' := res_refl ha
  map_mul' f g := res_trans g f ha ha ha

@[simp] theorem resHom_apply (ha : φ ≫ a = a') (f : Isom x x a a) :
    resHom ha f = f.res ha ha := rfl

end Res

/-- An isomorphism of objects over `T` is a morphism of `𝒢` over `𝟙 T`. -/
theorem nonempty_hom {x y : 𝒢.Obj T} (f : Isom x y (𝟙 T) (𝟙 T)) : Nonempty (𝒢.Hom (𝟙 T) x y) :=
  ⟨f.toFun x (𝒢.id x)⟩

/-- A morphism `m : x → y` over `f` is an isomorphism of `x` with a restriction of `y`. -/
theorem exists_ofMor {f : S ⟶ S'} (m : 𝒢.Hom f x y) (e : a ≫ f = b) :
    ∃ g : Isom x y a b, ∀ t α, g.toFun t α = 𝒢.comp e α m :=
  ⟨⟨fun _ α => 𝒢.comp e α m, fun _ _ => 𝒢.assoc _ _ _ _ _ _ _⟩, fun _ _ => rfl⟩

end Isom

end MathlibExt.FibredGerbe
