import QOU.Transcendental.MathlibExt.RealizationTopology
import QOU.Transcendental.MathlibExt.RelativeChains

/-!
# Attaching one simplex to a simplicial set

`SSet.IsAttach f y` says that `K` is obtained from the subcomplex `f : F ⟶ K` by attaching the
nondegenerate simplex `y` along its boundary.

* `SSet.IsAttach.retract_homotopic`: `|F|` is a deformation retract of `|K|` without the centre of `y`.
* `SSet.IsAttach.cellHomeo`: the interior of the simplex is homeomorphic to `|K|` without `|F|`.
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

/-- `K` is obtained from `F` by attaching the simplex `y` along its boundary. -/
structure IsAttach (f : F ⟶ K) (y : K _⦋m⦌) : Prop where
  mono : Mono f
  nonDegenerate : y ∈ K.nonDegenerate m
  cover (n : ℕ) (x : K _⦋n⦌) : (∃ a, f.app _ a = x) ∨ ∃ τ : ⦋n⦌ ⟶ ⦋m⦌, Epi τ ∧ K.map τ.op y = x
  boundary (l : ℕ) (θ : ⦋l⦌ ⟶ ⦋m⦌) (h : ¬Epi θ) : ∃ a, f.app _ a = K.map θ.op y
  disjoint (a : F _⦋m⦌) : f.app _ a ≠ y

/-- The centre of the simplex. -/
noncomputable def bary (m : ℕ) : simplex.{u} m := centre m m (vertices m)

theorem bary_apply (i : Fin (m + 1)) : (bary.{u} m).down.1 i = ((m : NNReal) + 1)⁻¹ := by
  rw [bary, centre, comb_vertices]

theorem interior_bary : Interior (bary.{u} m) := fun i => by
  rw [bary_apply]; positivity

theorem sum_eq_one (t : simplex.{u} m) : ∑ i : Fin (m + 1), t.down.1 i = 1 := t.down.2

/-- The point with all coordinates equal is the centre. -/
theorem eq_bary (t : simplex.{u} m) (h : ∀ i j : Fin (m + 1), t.down.1 i = t.down.1 j) :
    t = bary m := by
  refine hom_ext_coord fun i => ?_
  have s := sum_eq_one t
  rw [Finset.sum_congr rfl fun j _ => h j i, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, Nat.cast_add, Nat.cast_one] at s
  rw [bary_apply]
  exact eq_inv_of_mul_eq_one_right s

/-- The smallest coordinate. -/
noncomputable def minCoord (t : simplex.{u} m) : NNReal :=
  Finset.univ.inf' Finset.univ_nonempty fun i : Fin (m + 1) => t.down.1 i

theorem minCoord_le (t : simplex.{u} m) (i : Fin (m + 1)) : minCoord t ≤ t.down.1 i :=
  Finset.inf'_le _ (Finset.mem_univ i)

theorem exists_minCoord (t : simplex.{u} m) : ∃ i : Fin (m + 1), t.down.1 i = minCoord t := by
  obtain ⟨i, _, h⟩ := Finset.exists_mem_eq_inf' (Finset.univ_nonempty (α := Fin (m + 1)))
    fun i => t.down.1 i
  exact ⟨i, h.symm⟩

theorem continuous_coord (i : Fin (m + 1)) : Continuous fun t : simplex.{u} m => t.down.1 i :=
  (continuous_apply i).comp (continuous_subtype_val.comp continuous_uliftDown)

theorem continuous_minCoord : Continuous (minCoord (m := m) : simplex.{u} m → NNReal) :=
  Continuous.finset_inf'_apply _ fun i _ => continuous_coord i

theorem minCoord_eq_zero {t : simplex.{u} m} (h : ¬Interior t) : minCoord t = 0 := by
  simp only [Interior, not_forall, not_not] at h
  obtain ⟨i, hi⟩ := h
  exact le_antisymm (hi ▸ minCoord_le t i) (zero_le _)

/-- The factor of the radial projection from the centre. -/
noncomputable def scale (t : simplex.{u} m) : NNReal := ∑ i : Fin (m + 1), (t.down.1 i - minCoord t)

theorem continuous_scale : Continuous (scale (m := m) : simplex.{u} m → NNReal) :=
  continuous_finset_sum _ fun i _ => (continuous_coord i).sub continuous_minCoord

theorem scale_ne_zero {t : simplex.{u} m} (h : t ≠ bary m) : scale t ≠ 0 := by
  intro h0
  rw [scale, Finset.sum_eq_zero_iff] at h0
  have e (i : Fin (m + 1)) : t.down.1 i = minCoord t :=
    le_antisymm (tsub_eq_zero_iff_le.mp (h0 i (Finset.mem_univ i))) (minCoord_le t i)
  exact h (eq_bary t fun i j => (e i).trans (e j).symm)

/-- The straight homotopy to the radial projection from the centre to the boundary. -/
noncomputable def radial (s : I) (t : {t : simplex.{u} m // t ≠ bary m}) : simplex.{u} m :=
  ⟨⟨fun i => toNNReal (σ s) * t.1.down.1 i +
      toNNReal s * ((t.1.down.1 i - minCoord t.1) * (scale t.1)⁻¹), by
    change ∑ i : Fin (m + 1), _ = _
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.sum_mul, sum_eq_one]
    change _ + _ * (scale t.1 * _) = _
    rw [mul_inv_cancel₀ (scale_ne_zero t.2), mul_one, mul_one]
    ext; simp⟩⟩

theorem radial_apply (s : I) (t : {t : simplex.{u} m // t ≠ bary m}) (i : Fin (m + 1)) :
    (radial s t).down.1 i = toNNReal (σ s) * t.1.down.1 i +
      toNNReal s * ((t.1.down.1 i - minCoord t.1) * (scale t.1)⁻¹) := rfl

theorem continuous_radial :
    Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => radial p.1 p.2 := by
  refine continuous_uliftUp.comp (Continuous.subtype_mk (continuous_pi fun i => ?_) _)
  have c1 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => p.2.1.down.1 i :=
    (continuous_coord i).comp (continuous_subtype_val.comp continuous_snd)
  have c2 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => minCoord p.2.1 :=
    continuous_minCoord.comp (continuous_subtype_val.comp continuous_snd)
  have c3 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => (scale p.2.1)⁻¹ :=
    (continuous_scale.comp (continuous_subtype_val.comp continuous_snd)).inv₀
      fun p => scale_ne_zero p.2.2
  have c4 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => toNNReal p.1 :=
    toNNReal_continuous.comp continuous_fst
  have c5 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => toNNReal (σ p.1) :=
    toNNReal_continuous.comp (continuous_symm.comp continuous_fst)
  exact (c5.mul c1).add (c4.mul ((c1.sub c2).mul c3))

theorem radial_zero (t : {t : simplex.{u} m // t ≠ bary m}) : radial 0 t = t.1 := by
  refine hom_ext_coord fun i => (radial_apply 0 t i).trans ?_
  rw [show toNNReal 0 = 0 from rfl, show σ 0 = 1 by simp, show toNNReal 1 = 1 from rfl,
    zero_mul, one_mul, add_zero]

theorem radial_boundary (s : I) (t : {t : simplex.{u} m // t ≠ bary m}) (h : ¬Interior t.1) :
    radial s t = t.1 := by
  refine hom_ext_coord fun i => (radial_apply s t i).trans ?_
  have e : scale t.1 = 1 := by
    rw [scale, minCoord_eq_zero h]; simp only [tsub_zero]; exact sum_eq_one t.1
  rw [minCoord_eq_zero h, e, tsub_zero, inv_one, mul_one, ← add_mul]
  have : toNNReal (σ s) + toNNReal s = 1 := by ext; simp
  rw [this, one_mul]

theorem not_interior_radial_one (t : {t : simplex.{u} m // t ≠ bary m}) :
    ¬Interior (radial 1 t) := by
  obtain ⟨i, hi⟩ := exists_minCoord t.1
  refine fun h => h i ((radial_apply 1 t i).trans ?_)
  rw [hi, show σ 1 = 0 by simp, show toNNReal 0 = 0 from rfl, tsub_self]
  simp

theorem radial_ne (s : I) (t : {t : simplex.{u} m // t ≠ bary m}) : radial s t ≠ bary m := by
  intro h
  refine t.2 (eq_bary t.1 ?_)
  have mono (i j : Fin (m + 1)) (hij : t.1.down.1 i < t.1.down.1 j) :
      (radial s t).down.1 i < (radial s t).down.1 j := by
    rw [radial_apply, radial_apply]
    have h1 : t.1.down.1 i - minCoord t.1 < t.1.down.1 j - minCoord t.1 :=
      tsub_lt_tsub_right_of_le (minCoord_le t.1 i) hij
    have h2 : 0 < (scale t.1)⁻¹ := pos_iff_ne_zero.mpr (inv_ne_zero (scale_ne_zero t.2))
    have h3 := mul_lt_mul_of_pos_right h1 h2
    by_cases hs : toNNReal s = 0
    · have : toNNReal (σ s) = 1 := by
        have h0 : (s : ℝ) = 0 := congrArg NNReal.toReal hs
        ext; simp [h0]
      rw [hs, this]; simpa using hij
    · exact add_lt_add_of_le_of_lt (mul_le_mul_left' hij.le _)
        (mul_lt_mul_of_pos_left h3 (pos_iff_ne_zero.mpr hs))
  have e (i j : Fin (m + 1)) : (radial s t).down.1 i = (radial s t).down.1 j := by
    rw [h, bary_apply, bary_apply]
  intro i j
  rcases lt_trichotomy (t.1.down.1 i) (t.1.down.1 j) with hij | hij | hij
  · exact absurd (e i j) (mono i j hij).ne
  · exact hij
  · exact absurd (e j i) (mono j i hij).ne

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem mem_range_iff (t : simplex.{u} m) :
    pointOf y t ∈ Set.range (toTop.map f) ↔ ¬Interior t := by
  have := h.mono
  constructor
  · rintro ⟨p, hp⟩ ht
    obtain ⟨k, b, s, hb, hs, rfl⟩ := exists_normalForm p
    rw [toTop_map_pointOf] at hp
    have e := normalForm_unique ((nonDegenerate_iff_of_mono f _).mpr hb) hs h.nonDegenerate ht hp
    obtain rfl := congrArg Sigma.fst e
    exact h.disjoint b (congrArg Prod.fst (eq_of_heq (Sigma.mk.inj e).2))
  · intro ht
    obtain ⟨k, θ, r, _, hr, rfl⟩ := exists_face t
    obtain ⟨a, ha⟩ := h.boundary k θ fun hθ =>
      ht (hr.push θ (SimplexCategory.epi_iff_surjective.mp hθ))
    exact ⟨pointOf a r, by rw [toTop_map_pointOf, ha, pointOf_map]⟩

theorem eq_of_interior {t t' : simplex.{u} m} (ht : Interior t) (e : pointOf y t = pointOf y t') :
    t = t' := by
  have ht' : Interior t' := by
    by_contra h'
    exact (h.mem_range_iff t).mp (e ▸ (h.mem_range_iff t').mpr h') ht
  have e := normalForm_unique h.nonDegenerate ht h.nonDegenerate ht' e
  exact congrArg Prod.snd (eq_of_heq (Sigma.mk.inj e).2)

theorem exists_point (p : toTop.obj K) :
    p ∈ Set.range (toTop.map f) ∨ ∃ t, Interior t ∧ pointOf y t = p := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  rcases h.cover n x with ⟨a, rfl⟩ | ⟨τ, _, rfl⟩
  · exact Or.inl ⟨pointOf a t, toTop_map_pointOf f a t⟩
  · rw [pointOf_map]
    by_cases ht : Interior (push τ t)
    · exact Or.inr ⟨_, ht, rfl⟩
    · exact Or.inl ((h.mem_range_iff _).mpr ht)

theorem isClosed_iff_attach (C : Set (toTop.obj K)) :
    IsClosed C ↔ IsClosed (toTop.map f ⁻¹' C) ∧ IsClosed (pointOf y ⁻¹' C) := by
  constructor
  · exact fun hC => ⟨hC.preimage (toTop.map f).hom.continuous,
      hC.preimage (charMap y).hom.continuous⟩
  · rintro ⟨h₁, h₂⟩
    rw [isClosed_iff]
    intro n x
    rcases h.cover n x with ⟨a, rfl⟩ | ⟨τ, _, rfl⟩
    · have : pointOf (f.app _ a) ⁻¹' C = pointOf a ⁻¹' (toTop.map f ⁻¹' C) := by
        ext t
        rw [Set.mem_preimage, Set.mem_preimage, Set.mem_preimage, toTop_map_pointOf]
      rw [this]
      exact h₁.preimage (charMap a).hom.continuous
    · have : pointOf (K.map τ.op y) ⁻¹' C = push τ ⁻¹' (pointOf y ⁻¹' C) := by
        ext t
        rw [Set.mem_preimage, Set.mem_preimage, Set.mem_preimage, pointOf_map]
      rw [this]
      exact h₂.preimage (SimplexCategory.toTop.map τ).hom.continuous

omit h in
/-- The map from the disjoint union of `|F|` and the simplex. -/
noncomputable def total (f : F ⟶ K) (y : K _⦋m⦌) : toTop.obj F ⊕ simplex.{u} m → toTop.obj K :=
  Sum.elim (toTop.map f) (pointOf y)

theorem isQuotientMap_total : IsQuotientMap (total f y) := by
  refine isQuotientMap_iff_isClosed.mpr ⟨fun p => ?_, fun C => ?_⟩
  · rcases h.exists_point p with ⟨a, ha⟩ | ⟨t, _, ht⟩
    · exact ⟨Sum.inl a, ha⟩
    · exact ⟨Sum.inr t, ht⟩
  · rw [h.isClosed_iff_attach, isClosed_sum_iff]; rfl

/-- The complement of the centre of the attached simplex. -/
abbrev punctured (y : K _⦋m⦌) : Set (toTop.obj K) := {p | p ≠ pointOf y (bary m)}

omit h in
theorem isOpen_punctured (y : K _⦋m⦌) : IsOpen (punctured y) :=
  (isClosed_singleton (pointOf y (bary m))).isOpen_compl

theorem map_mem_punctured (p : toTop.obj F) : toTop.map f p ∈ punctured y := fun e =>
  (h.mem_range_iff (bary m)).mp ⟨p, e⟩ interior_bary

/-- The inclusion of `|F|` in the complement of the centre. -/
noncomputable def toPunctured : toTop.obj F ⟶ of (punctured y) :=
  ofHom ⟨fun p => ⟨toTop.map f p, h.map_mem_punctured p⟩,
    (toTop.map f).hom.continuous.subtype_mk _⟩

omit h in
/-- The homotopy on the disjoint union. -/
noncomputable def preHomotopy (s : I) (z : total f y ⁻¹' punctured y) : toTop.obj K :=
  match z with
  | ⟨Sum.inl a, _⟩ => toTop.map f a
  | ⟨Sum.inr t, ht⟩ => pointOf y (radial s ⟨t, fun e => ht (congrArg (pointOf y) e)⟩)

theorem preHomotopy_mem (s : I) (z : total f y ⁻¹' punctured y) :
    preHomotopy s z ∈ punctured y := by
  obtain ⟨a | t, hz⟩ := z
  · exact h.map_mem_punctured a
  · exact fun e => radial_ne s _ (h.eq_of_interior interior_bary e.symm).symm

theorem continuous_preHomotopy :
    Continuous fun p : I × (total f y ⁻¹' punctured y) => preHomotopy p.1 p.2 := by
  let W := total f y ⁻¹' punctured y
  have op {A : Type u} [TopologicalSpace A] (g : A → W)
      (hg : IsOpenMap fun a => (g a : toTop.obj F ⊕ simplex.{u} m)) : IsOpenMap g := by
    intro U hU
    have e : g '' U = Subtype.val ⁻¹' ((fun a => (g a : toTop.obj F ⊕ simplex.{u} m)) '' U) := by
      ext w
      exact ⟨fun ⟨a, ha, e⟩ => ⟨a, ha, congrArg _ e⟩, fun ⟨a, ha, e⟩ => ⟨a, ha, Subtype.ext e⟩⟩
    rw [e]
    exact (hg U hU).preimage continuous_subtype_val
  let g₁ : toTop.obj F → W := fun a => ⟨Sum.inl a, h.map_mem_punctured a⟩
  let g₂ : {t : simplex.{u} m // t ≠ bary m} → W := fun t => ⟨Sum.inr t.1, fun e =>
    t.2 (h.eq_of_interior interior_bary e.symm).symm⟩
  have o₁ : IsOpenMap g₁ := op g₁ isOpenMap_inl
  have o₂ : IsOpenMap g₂ := op g₂ (isOpenMap_inr.comp (isOpen_ne.isOpenMap_subtype_val))
  have c₁ : Continuous g₁ := continuous_inl.subtype_mk _
  have c₂ : Continuous g₂ := (continuous_inr.comp continuous_subtype_val).subtype_mk _
  let e : (I × toTop.obj F) ⊕ (I × {t : simplex.{u} m // t ≠ bary m}) → I × W :=
    Sum.elim (Prod.map id g₁) (Prod.map id g₂)
  have q : IsQuotientMap e := by
    refine IsOpenMap.isQuotientMap ?_ ?_ ?_
    · exact isOpenMap_sum.mpr ⟨IsOpenMap.id.prodMap o₁, IsOpenMap.id.prodMap o₂⟩
    · exact (continuous_id.prodMap c₁).sumElim (continuous_id.prodMap c₂)
    · rintro ⟨s, ⟨a | t, hz⟩⟩
      · exact ⟨Sum.inl (s, a), rfl⟩
      · exact ⟨Sum.inr (s, ⟨t, fun e => hz (congrArg (pointOf y) e)⟩), rfl⟩
  rw [q.continuous_iff, continuous_sum_dom]
  exact ⟨(toTop.map f).hom.continuous.comp continuous_snd,
    (charMap y).hom.continuous.comp continuous_radial⟩

/-- The homotopy that pushes the complement of the centre to `|F|`. -/
noncomputable def homotopyFun (s : I) (p : punctured y) : toTop.obj K :=
  preHomotopy s ((h.isQuotientMap_total.surjective.restrictPreimage (punctured y) p).choose)

theorem homotopyFun_total (s : I) (z : total f y ⁻¹' punctured y) :
    h.homotopyFun s ⟨total f y z, z.2⟩ = preHomotopy s z := by
  have e : ∀ z z' : total f y ⁻¹' punctured y, total f y z = total f y z' →
      preHomotopy s z = preHomotopy s z' := by
    have bd (a : toTop.obj F) (t : simplex.{u} m) (ht) (e : toTop.map f a = pointOf y t) :
        toTop.map f a = preHomotopy (f := f) (y := y) s ⟨Sum.inr t, ht⟩ := by
      have hi := (h.mem_range_iff t).mp ⟨a, e⟩
      exact e.trans (congrArg (pointOf y) (radial_boundary s ⟨t, _⟩ hi).symm)
    rintro ⟨a | t, hz⟩ ⟨a' | t', hz'⟩ e
    · exact e
    · exact bd a t' hz' e
    · exact (bd a' t hz e.symm).symm
    · by_cases hi : Interior t
      · obtain rfl := h.eq_of_interior hi e; rfl
      · obtain ⟨a, ha⟩ := (h.mem_range_iff t).mpr hi
        exact (bd a t hz ha).symm.trans (bd a t' hz' (ha.trans e))
  have := (h.isQuotientMap_total.surjective.restrictPreimage (punctured y)
    ⟨total f y z, z.2⟩).choose_spec
  exact e _ _ (congrArg Subtype.val this)

theorem continuous_homotopyFun :
    Continuous fun p : I × punctured y => h.homotopyFun p.1 p.2 := by
  refine (h.isQuotientMap_total.restrictPreimage_isOpen
    (isOpen_punctured y)).continuous_lift_prod_right ?_
  exact h.continuous_preHomotopy.congr fun p => (h.homotopyFun_total p.1 p.2).symm

theorem homotopyFun_mem (s : I) (p : punctured y) : h.homotopyFun s p ∈ punctured y :=
  h.preHomotopy_mem s _

theorem homotopyFun_zero (p : punctured y) : h.homotopyFun 0 p = p := by
  obtain ⟨z, rfl⟩ := h.isQuotientMap_total.surjective.restrictPreimage (punctured y) p
  refine (h.homotopyFun_total 0 z).trans ?_
  obtain ⟨a | t, hz⟩ := z
  · rfl
  · exact congrArg (pointOf y) (radial_zero _)

theorem homotopyFun_map (s : I) (a : toTop.obj F) :
    h.homotopyFun s (h.toPunctured a) = toTop.map f a :=
  h.homotopyFun_total s ⟨Sum.inl a, h.map_mem_punctured a⟩

theorem homotopyFun_one (p : punctured y) : h.homotopyFun 1 p ∈ Set.range (toTop.map f) := by
  obtain ⟨z, rfl⟩ := h.isQuotientMap_total.surjective.restrictPreimage (punctured y) p
  refine (h.homotopyFun_total 1 z).symm ▸ ?_
  obtain ⟨a | t, hz⟩ := z
  · exact ⟨a, rfl⟩
  · exact (h.mem_range_iff _).mpr (not_interior_radial_one _)

/-- The retraction to `|F|`. -/
noncomputable def retract : of (punctured y) ⟶ toTop.obj F :=
  ofHom ⟨fun p => (h.homotopyFun_one p).choose, by
    have := h.mono
    rw [(isClosedEmbedding_toTop_map f).isInducing.continuous_iff]
    refine Continuous.congr (h.continuous_homotopyFun.comp
      (Continuous.prodMk_right (1 : I))) fun p => ?_
    exact (h.homotopyFun_one p).choose_spec.symm⟩

theorem map_retract (p : punctured y) : toTop.map f (h.retract p) = h.homotopyFun 1 p :=
  (h.homotopyFun_one p).choose_spec

theorem toPunctured_retract : h.toPunctured ≫ h.retract = 𝟙 _ := by
  have := h.mono
  refine TopCat.hom_ext (ContinuousMap.ext fun a => toTop_map_injective f ?_)
  exact (h.map_retract _).trans (h.homotopyFun_map 1 a)

theorem retract_homotopic :
    (ContinuousMap.id (punctured y)).Homotopic (h.retract ≫ h.toPunctured).hom :=
  ⟨{ toFun := fun p => ⟨h.homotopyFun p.1 p.2, h.homotopyFun_mem _ _⟩
     continuous_toFun := h.continuous_homotopyFun.subtype_mk _
     map_zero_left := fun p => Subtype.ext (h.homotopyFun_zero p)
     map_one_left := fun p => Subtype.ext (h.map_retract p).symm }⟩

/-- `|F|` and the complement of the centre have the same homology. -/
theorem quasiIso_toPunctured (k : Type u) [Ring k] :
    QuasiIso ((TopCat.chains k).map h.toPunctured) := by
  rw [quasiIso_iff]
  intro i
  rw [quasiIsoAt_iff_isIso_homologyMap]
  exact isIso_homologyMap_of_homotopic _ h.retract
    (h.toPunctured_retract ▸ ContinuousMap.Homotopic.refl _) h.retract_homotopic.symm i

end IsAttach

end SSet
