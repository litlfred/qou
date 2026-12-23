import MathlibExt.RealizationPoints
import Mathlib.Data.Finset.Sort

/-!
# Normal form of the points of a realization

Every point of `|K|` is `[y, s]` for exactly one nondegenerate simplex `y` and one point `s` in the
interior of the simplex (`SSet.exists_normalForm`, `SSet.normalForm_unique`). So the realization of
an injective map is injective (`SSet.toTop_map_injective`).
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The map of topological simplices of a monotone map. -/
abbrev push (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m) : simplex.{u} n := SimplexCategory.toTop.map θ t

theorem push_comp (θ : ⦋m⦌ ⟶ ⦋n⦌) (η : ⦋l⦌ ⟶ ⦋m⦌) (t : simplex.{u} l) :
    push (η ≫ θ) t = push θ (push η t) :=
  ConcreteCategory.congr_hom (SimplexCategory.toTop.map_comp η θ) t

theorem push_apply (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m)
    (i : Fin (n + 1)) : (push θ t).down.1 i =
      ∑ j ∈ Finset.univ.filter (fun j : Fin (m + 1) => θ.toOrderHom j = i), t.down.1 j := by
  classical
  refine (SimplexCategory.coe_toTopMap θ t.down i).trans ?_
  refine Finset.sum_congr ?_ fun _ _ => rfl
  ext j
  simp only [Finset.mem_filter]
  exact Iff.rfl

theorem push_ne_zero_iff (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m) (i : Fin (n + 1)) :
    (push θ t).down.1 i ≠ 0 ↔ ∃ j : Fin (m + 1), θ.toOrderHom j = i ∧ t.down.1 j ≠ 0 := by
  classical
  rw [push_apply, Ne, Finset.sum_eq_zero_iff]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, not_forall, exists_prop]

theorem push_mono_apply (θ : ⦋m⦌ ⟶ ⦋n⦌) (h : Function.Injective θ.toOrderHom) (t : simplex.{u} m)
    (j : Fin (m + 1)) : (push θ t).down.1 (θ.toOrderHom j) = t.down.1 j := by
  classical
  rw [push_apply, Finset.sum_eq_single j]
  · intro b hb hbj
    exact absurd (h (Finset.mem_filter.mp hb).2) hbj
  · intro hj
    exact absurd (Finset.mem_filter.mpr ⟨Finset.mem_univ j, (rfl : θ.toOrderHom j = _)⟩) hj

/-- The points in the interior of the simplex. -/
def Interior (t : simplex.{u} n) : Prop := ∀ i : Fin (n + 1), t.down.1 i ≠ 0

theorem Interior.push {t : simplex.{u} m} (ht : Interior t) (θ : ⦋m⦌ ⟶ ⦋n⦌)
    (h : Function.Surjective θ.toOrderHom) : Interior (push θ t) := fun i => by
  obtain ⟨j, rfl⟩ := h i
  exact (push_ne_zero_iff θ t _).mpr ⟨j, rfl, ht j⟩

/-- Every point of the simplex lies in the interior of a face. -/
theorem exists_face (t : simplex.{u} n) : ∃ (m : ℕ) (θ : ⦋m⦌ ⟶ ⦋n⦌) (s : simplex.{u} m),
    Function.Injective θ.toOrderHom ∧ Interior s ∧ push θ s = t := by
  classical
  let S : Finset (Fin (n + 1)) := Finset.univ.filter fun i => t.down.1 i ≠ 0
  have sum : ∑ i ∈ S, t.down.1 i = 1 := by
    refine Eq.trans ?_ t.down.2
    exact Finset.sum_filter_ne_zero _
  have hS : S.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty.mp h, Finset.sum_empty] at sum
    exact zero_ne_one sum
  obtain ⟨m, hm⟩ : ∃ m, S.card = m + 1 := ⟨S.card - 1, by have := hS.card_pos; omega⟩
  let e := S.orderEmbOfFin hm
  have he (j) : e j ∈ S := S.orderEmbOfFin_mem hm j
  let θ : ⦋m⦌ ⟶ ⦋n⦌ := SimplexCategory.mkHom e.toOrderHom
  let s : simplex.{u} m := ⟨⟨fun j => t.down.1 (e j), by
    change ∑ j : Fin (m + 1), t.down.1 (e j) = 1
    rw [← sum, ← Finset.image_orderEmbOfFin_univ S hm, Finset.sum_image fun a _ b _ h => e.injective h]⟩⟩
  refine ⟨m, θ, s, e.injective, fun j => (Finset.mem_filter.mp (he j)).2, ?_⟩
  refine hom_ext_coord fun i => ?_
  by_cases hi : t.down.1 i = 0
  · rw [hi]
    by_contra h
    obtain ⟨j, rfl, hj⟩ := (push_ne_zero_iff θ s i).mp h
    exact hj hi
  · have : i ∈ Set.range e := by
      rw [Finset.range_orderEmbOfFin]; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩
    obtain ⟨j, rfl⟩ := this
    exact push_mono_apply θ e.injective s j

/-- The face with a given point in its interior is unique. -/
theorem face_unique {m₁ m₂ : ℕ} (θ₁ : ⦋m₁⦌ ⟶ ⦋n⦌) (θ₂ : ⦋m₂⦌ ⟶ ⦋n⦌) (s₁ : simplex.{u} m₁)
    (s₂ : simplex.{u} m₂) (h₁ : Function.Injective θ₁.toOrderHom)
    (h₂ : Function.Injective θ₂.toOrderHom) (i₁ : Interior s₁) (i₂ : Interior s₂)
    (h : push θ₁ s₁ = push θ₂ s₂) : ∃ e : m₁ = m₂, by subst e; exact θ₁ = θ₂ ∧ s₁ = s₂ := by
  classical
  have r (i : Fin (n + 1)) : (∃ j : Fin (m₁ + 1), θ₁.toOrderHom j = i) ↔
      ∃ j : Fin (m₂ + 1), θ₂.toOrderHom j = i := by
    have a := push_ne_zero_iff θ₁ s₁ i
    have b := push_ne_zero_iff θ₂ s₂ i
    rw [h] at a
    constructor
    · rintro ⟨j, hj⟩
      obtain ⟨j', hj', _⟩ := b.mp (a.mpr ⟨j, hj, i₁ j⟩)
      exact ⟨j', hj'⟩
    · rintro ⟨j, hj⟩
      obtain ⟨j', hj', _⟩ := a.mp (b.mpr ⟨j, hj, i₂ j⟩)
      exact ⟨j', hj'⟩
  let f₁ : Fin (m₁ + 1) → Fin (n + 1) := θ₁.toOrderHom
  let f₂ : Fin (m₂ + 1) → Fin (n + 1) := θ₂.toOrderHom
  have im : Finset.univ.image f₁ = Finset.univ.image f₂ := by
    ext i; simpa [f₁, f₂] using r i
  have c₁ : (Finset.univ.image f₁).card = m₁ + 1 := by
    rw [Finset.card_image_of_injective _ h₁, Finset.card_univ]; exact Fintype.card_fin _
  have c₂ : (Finset.univ.image f₁).card = m₂ + 1 := by
    rw [im, Finset.card_image_of_injective _ h₂, Finset.card_univ]; exact Fintype.card_fin _
  obtain rfl : m₁ = m₂ := by omega
  refine ⟨rfl, ?_⟩
  have e₁ := Finset.orderEmbOfFin_unique c₁ (f := f₁) (fun x => Finset.mem_image_of_mem _
    (Finset.mem_univ x)) (θ₁.toOrderHom.monotone.strictMono_of_injective h₁)
  have e₂ := Finset.orderEmbOfFin_unique c₁ (f := f₂) (fun x => im ▸ Finset.mem_image_of_mem _
    (Finset.mem_univ x)) (θ₂.toOrderHom.monotone.strictMono_of_injective h₂)
  have e : θ₁ = θ₂ := SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ (e₁.trans e₂.symm))
  subst e
  refine ⟨rfl, hom_ext_coord fun j => ?_⟩
  rw [← push_mono_apply θ₁ h₁ s₁, ← push_mono_apply θ₁ h₁ s₂, h]

/-- `(y, s)` is the normal form of `(x, t)`. -/
def IsNormalForm (x : K _⦋n⦌) (t : simplex.{u} n) (y : K _⦋m⦌) (s : simplex.{u} m) : Prop :=
  y ∈ K.nonDegenerate m ∧ ∃ (l : ℕ) (θ : ⦋l⦌ ⟶ ⦋n⦌) (r : simplex.{u} l) (σ : ⦋l⦌ ⟶ ⦋m⦌),
    Function.Injective θ.toOrderHom ∧ Interior r ∧ push θ r = t ∧ Epi σ ∧
      K.map θ.op x = K.map σ.op y ∧ push σ r = s

theorem exists_isNormalForm (x : K _⦋n⦌) (t : simplex.{u} n) :
    ∃ (m : ℕ) (y : K _⦋m⦌) (s : simplex.{u} m), IsNormalForm x t y s := by
  obtain ⟨l, θ, r, h1, h2, h3⟩ := exists_face t
  obtain ⟨m, σ, hσ, y, hy⟩ := K.exists_nonDegenerate (K.map θ.op x)
  exact ⟨m, y, push σ r, y.2, l, θ, r, σ, h1, h2, h3, hσ, hy, rfl⟩

theorem IsNormalForm.unique {m₁ m₂ : ℕ} {x : K _⦋n⦌} {t : simplex.{u} n} {y₁ : K _⦋m₁⦌}
    {s₁ : simplex.{u} m₁} {y₂ : K _⦋m₂⦌} {s₂ : simplex.{u} m₂} (h₁ : IsNormalForm x t y₁ s₁)
    (h₂ : IsNormalForm x t y₂ s₂) :
    (⟨m₁, y₁, s₁⟩ : Σ m : ℕ, (K _⦋m⦌) × simplex.{u} m) = ⟨m₂, y₂, s₂⟩ := by
  obtain ⟨d₁, l₁, θ₁, r₁, σ₁, a₁, b₁, c₁, e₁, f₁, rfl⟩ := h₁
  obtain ⟨d₂, l₂, θ₂, r₂, σ₂, a₂, b₂, c₂, e₂, f₂, rfl⟩ := h₂
  obtain ⟨rfl, rfl, rfl⟩ := face_unique θ₁ θ₂ r₁ r₂ a₁ a₂ b₁ b₂ (c₁.trans c₂.symm)
  obtain rfl := K.unique_nonDegenerate_dim _ σ₁ ⟨y₁, d₁⟩ f₁ σ₂ ⟨y₂, d₂⟩ f₂
  obtain rfl := congrArg Subtype.val
    (K.unique_nonDegenerate_simplex _ σ₁ ⟨y₁, d₁⟩ f₁ σ₂ ⟨y₂, d₂⟩ f₂)
  obtain rfl := K.unique_nonDegenerate_map _ σ₁ ⟨y₁, d₁⟩ f₁ σ₂ ⟨y₁, d₂⟩ f₂
  rfl

theorem IsNormalForm.map {x : K _⦋n⦌} {t : simplex.{u} l} {α : ⦋l⦌ ⟶ ⦋n⦌} {y : K _⦋m⦌}
    {s : simplex.{u} m} (h : IsNormalForm (K.map α.op x) t y s) : IsNormalForm x (push α t) y s := by
  obtain ⟨d, i, θ, r, σ, a, b, rfl, e, f, rfl⟩ := h
  -- factor `θ ≫ α` as a surjection followed by an injection
  obtain ⟨j, ε, ι, hε, hι, hf⟩ : ∃ (j : ℕ) (ε : ⦋i⦌ ⟶ ⦋j⦌) (ι : ⦋j⦌ ⟶ ⦋n⦌), Epi ε ∧ Mono ι ∧
      ε ≫ ι = θ ≫ α := ⟨(Limits.image (θ ≫ α)).len, Limits.factorThruImage (θ ≫ α),
    Limits.image.ι (θ ≫ α), inferInstance, inferInstance, Limits.image.fac _⟩
  obtain ⟨m₂, σ₂, hσ₂, y₂, hy₂⟩ := K.exists_nonDegenerate (K.map ι.op x)
  have key : K.map θ.op (K.map α.op x) = K.map (ε ≫ σ₂).op y₂ := by
    rw [op_comp, FunctorToTypes.map_comp_apply, ← hy₂, ← FunctorToTypes.map_comp_apply,
      ← FunctorToTypes.map_comp_apply, ← op_comp, ← op_comp, hf]
  have : Epi (ε ≫ σ₂) := epi_comp _ _
  obtain rfl := K.unique_nonDegenerate_dim _ σ ⟨y, d⟩ f (ε ≫ σ₂) y₂ key
  obtain rfl := congrArg Subtype.val
    (K.unique_nonDegenerate_simplex _ σ ⟨y, d⟩ f (ε ≫ σ₂) y₂ key)
  obtain rfl := K.unique_nonDegenerate_map _ σ ⟨y₂.1, d⟩ f (ε ≫ σ₂) y₂ key
  refine ⟨d, j, ι, push ε r, σ₂, SimplexCategory.mono_iff_injective.mp hι,
    b.push ε (SimplexCategory.epi_iff_surjective.mp hε), ?_, hσ₂, hy₂, (push_comp _ _ _).symm⟩
  rw [← push_comp, hf, push_comp]

/-- A choice of a normal form. -/
noncomputable def chooseForm (x : K _⦋n⦌) (t : simplex.{u} n) :
    Σ m : ℕ, (K _⦋m⦌) × simplex.{u} m :=
  ⟨_, (exists_isNormalForm x t).choose_spec.choose,
    (exists_isNormalForm x t).choose_spec.choose_spec.choose⟩

theorem chooseForm_eq {x : K _⦋n⦌} {t : simplex.{u} n} {y : K _⦋m⦌} {s : simplex.{u} m}
    (h : IsNormalForm x t y s) : chooseForm x t = ⟨m, y, s⟩ :=
  (exists_isNormalForm x t).choose_spec.choose_spec.choose_spec.unique h

/-- The normal form of a point of the realization. -/
noncomputable def normalForm : toTop.obj K → ULift.{u} (Σ m : ℕ, (K _⦋m⦌) × simplex.{u} m) :=
  descFun (fun _ x t => ⟨chooseForm x t⟩) fun m n θ x t => by
    obtain ⟨_, y, s, h⟩ := exists_isNormalForm (K.map θ.op x) t
    exact congrArg ULift.up ((chooseForm_eq h).trans (chooseForm_eq h.map).symm)

theorem normalForm_pointOf {x : K _⦋n⦌} {t : simplex.{u} n} {y : K _⦋m⦌} {s : simplex.{u} m}
    (h : IsNormalForm x t y s) : normalForm (pointOf x t) = ⟨⟨m, y, s⟩⟩ :=
  (descFun_pointOf _ _ x t).trans (congrArg ULift.up (chooseForm_eq h))

theorem IsNormalForm.pointOf_eq {x : K _⦋n⦌} {t : simplex.{u} n} {y : K _⦋m⦌} {s : simplex.{u} m}
    (h : IsNormalForm x t y s) : pointOf x t = pointOf y s := by
  obtain ⟨_, l, θ, r, σ, _, _, rfl, _, e, rfl⟩ := h
  rw [← pointOf_map, e, pointOf_map]

/-- A nondegenerate simplex and an interior point are their own normal form. -/
theorem isNormalForm_self {y : K _⦋m⦌} (hy : y ∈ K.nonDegenerate m) {s : simplex.{u} m}
    (hs : Interior s) : IsNormalForm y s y s :=
  ⟨hy, m, 𝟙 _, s, 𝟙 _, fun _ _ h => h, hs,
    ConcreteCategory.congr_hom (SimplexCategory.toTop.map_id _) s, inferInstance, rfl,
    ConcreteCategory.congr_hom (SimplexCategory.toTop.map_id _) s⟩

theorem IsNormalForm.interior {x : K _⦋n⦌} {t : simplex.{u} n} {y : K _⦋m⦌} {s : simplex.{u} m}
    (h : IsNormalForm x t y s) : Interior s := by
  obtain ⟨_, l, θ, r, σ, _, i, _, e, _, rfl⟩ := h
  exact i.push σ (SimplexCategory.epi_iff_surjective.mp e)

/-- **Normal form.** Every point of the realization is `[y, s]` with `y` nondegenerate and `s` in the
interior of the simplex. -/
theorem exists_normalForm (p : toTop.obj K) : ∃ (m : ℕ) (y : K _⦋m⦌) (s : simplex.{u} m),
    y ∈ K.nonDegenerate m ∧ Interior s ∧ pointOf y s = p := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  obtain ⟨m, y, s, h⟩ := exists_isNormalForm x t
  exact ⟨m, y, s, h.1, h.interior, h.pointOf_eq.symm⟩

/-- The normal form is unique. -/
theorem normalForm_unique {y₁ : K _⦋n⦌} {s₁ : simplex.{u} n} {y₂ : K _⦋m⦌} {s₂ : simplex.{u} m}
    (h₁ : y₁ ∈ K.nonDegenerate n) (i₁ : Interior s₁) (h₂ : y₂ ∈ K.nonDegenerate m)
    (i₂ : Interior s₂) (h : pointOf y₁ s₁ = pointOf y₂ s₂) :
    (⟨n, y₁, s₁⟩ : Σ m : ℕ, (K _⦋m⦌) × simplex.{u} m) = ⟨m, y₂, s₂⟩ := by
  have := congrArg normalForm h
  rw [normalForm_pointOf (isNormalForm_self h₁ i₁), normalForm_pointOf (isNormalForm_self h₂ i₂)]
    at this
  exact congrArg ULift.down this

/-- The realization of an injective map is injective. -/
theorem toTop_map_injective (f : K ⟶ L) [Mono f] : Function.Injective (toTop.map f) := by
  intro p q h
  obtain ⟨n, y₁, s₁, h₁, i₁, rfl⟩ := exists_normalForm p
  obtain ⟨m, y₂, s₂, h₂, i₂, rfl⟩ := exists_normalForm q
  rw [toTop_map_pointOf, toTop_map_pointOf] at h
  have e := normalForm_unique ((nonDegenerate_iff_of_mono f _).mpr h₁) i₁
    ((nonDegenerate_iff_of_mono f _).mpr h₂) i₂ h
  obtain rfl := congrArg Sigma.fst e
  have e' := eq_of_heq (Sigma.mk.inj e).2
  obtain rfl := congrArg Prod.snd e'
  have inj : Function.Injective (f.app (op ⦋n⦌)) :=
    (mono_iff_injective _).mp ((NatTrans.mono_iff_mono_app f).mp inferInstance _)
  rw [inj (congrArg Prod.fst e')]

end SSet
