import QOU.Core.FoldedProduct
import QOU.Transcendental.SimplexGluing.ZipModel
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Order.OrderClosed

/-!
# SimplexGluing: folding a part of the bottom of a product

`Z` contains a closed band `κ (x, j)`, `|x| ≤ 2`. The bottom of `Z × [0, 1]` is folded: on the part `|x| ≤ 1` of the
band by `x ↦ -x`, and outside of this part by some relation. The band may have special arcs `δ j = 0`, of which only
the open part `|x| < 1` is in `Z`; they run from one end of `Z` to another.

* `exists_zip_band`: folding `|x| ≤ 1` only takes the special arcs away from the bottom. The rest is a product
  again, with the bottom folded by the relation outside, after the points with `1 ≤ |x| ≤ 2` are moved by
  `x ↦ 2 (|x| - 1)` over the band. The top does not change.

Archimedean step: T3 `exists_zip_band`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- The parameters of a band whose arcs `δ j = 0` are open and shorter. -/
abbrev Band {J : Type*} (δ : J → ℝ) : Type _ := {y : ℝ × J // |y.1| ≤ 2 ∧ (δ y.2 = 0 → |y.1| < 1)}

/-- A map on a part of `X` is continuous if it is so on two closed pieces. -/
private theorem continuous_of_pieces {A B X Q : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace X] [TopologicalSpace Q] {p₁ : A → X} {p₂ : B → X} (h₁ : IsClosedMap p₁)
    (h₂ : IsClosedMap p₂) (hs : ∀ x, x ∈ range p₁ ∨ x ∈ range p₂) {S : Set X} {f : S → Q}
    (c₁ : Continuous fun w : {w // p₁ w ∈ S} => f ⟨p₁ w, w.2⟩)
    (c₂ : Continuous fun w : {w // p₂ w ∈ S} => f ⟨p₂ w, w.2⟩) : Continuous f := by
  refine continuous_iff_isClosed.2 fun U hU => ?_
  obtain ⟨V₁, v₁, e₁⟩ := isClosed_induced_iff.1 (hU.preimage c₁)
  obtain ⟨V₂, v₂, e₂⟩ := isClosed_induced_iff.1 (hU.preimage c₂)
  refine isClosed_induced_iff.2 ⟨p₁ '' V₁ ∪ p₂ '' V₂, (h₁ _ v₁).union (h₂ _ v₂), ?_⟩
  have k₁ : ∀ w (hw : p₁ w ∈ S), w ∈ V₁ ↔ f ⟨p₁ w, hw⟩ ∈ U := fun w hw => Set.ext_iff.1 e₁ ⟨w, hw⟩
  have k₂ : ∀ w (hw : p₂ w ∈ S), w ∈ V₂ ↔ f ⟨p₂ w, hw⟩ ∈ U := fun w hw => Set.ext_iff.1 e₂ ⟨w, hw⟩
  ext ⟨x, hx⟩
  constructor
  · rintro (⟨w, hw, rfl⟩ | ⟨w, hw, rfl⟩)
    · exact (k₁ w hx).1 hw
    · exact (k₂ w hx).1 hw
  · intro h
    rcases hs x with ⟨w, rfl⟩ | ⟨w, rfl⟩
    · exact .inl ⟨w, (k₁ w hx).2 h, rfl⟩
    · exact .inr ⟨w, (k₂ w hx).2 h, rfl⟩

/-- The sides `ε = ± 1` of a band. -/
private theorem side {j x : ℝ} {ε : ℝ} (hε : ε = 1 ∨ ε = -1) (h0 : 0 ≤ x) (h2 : x ≤ 2) (h : j = 0 → x < 1) :
    |ε * x| ≤ 2 ∧ (j = 0 → |ε * x| < 1) := by
  rcases hε with rfl | rfl
  · rw [one_mul, abs_of_nonneg h0]; exact ⟨h2, h⟩
  · rw [neg_one_mul, abs_neg, abs_of_nonneg h0]; exact ⟨h2, h⟩

/-- **A map given on the band and on the rest.** `V` are the points `(x, j, s)`, `x ≥ 0`, over which the map is
given on the two sides `ε = ± 1` of the band. -/
private theorem exists_desc {Z J Q : Type*} [TopologicalSpace Z] [TopologicalSpace J] [TopologicalSpace Q]
    {δ : J → ℝ} {κ : Band δ → Z} (hκ : IsClosedEmbedding κ) {b : ℝ → J → Z}
    (hb : ∀ y : Band δ, b y.1.1 y.1.2 = κ y) {C : Set Z} (hC : IsClosed C) (hcov : ∀ z, z ∈ C ∨ z ∈ range κ)
    (hCκ : ∀ y, κ y ∈ C → |y.1.1| = 2) {S : Set (Z × ℝ)} {V : Set (ℝ × J × ℝ)}
    (hV : ∀ ε, ε = 1 ∨ ε = -1 → ∀ x j s, 0 ≤ x → x ≤ 2 → (δ j = 0 → x < 1) →
      (b (ε * x) j, s) ∈ S → (x, j, s) ∈ V)
    {f₀ : Z × ℝ → Q} {f : ℝ → ℝ → J → ℝ → Q} (c₀ : ContinuousOn f₀ {x | x.1 ∈ C ∧ x ∈ S})
    (cf : ∀ ε, ε = 1 ∨ ε = -1 → ContinuousOn (fun y : ℝ × J × ℝ => f ε y.1 y.2.1 y.2.2) V)
    (h0 : ∀ j s, (0, j, s) ∈ V → f 1 0 j s = f (-1) 0 j s)
    (h2 : ∀ ε, ε = 1 ∨ ε = -1 → ∀ j s, (2, j, s) ∈ V → f ε 2 j s = f₀ (b (ε * 2) j, s)) :
    ∃ Φ : S → Q, Continuous Φ ∧ (∀ x : S, x.1.1 ∈ C → Φ x = f₀ x) ∧
      ∀ ε, ε = 1 ∨ ε = -1 → ∀ x j s, 0 ≤ x → x ≤ 2 → (δ j = 0 → x < 1) → ∀ h : (b (ε * x) j, s) ∈ S,
        Φ ⟨_, h⟩ = f ε x j s := by
  have ex : ∀ x : S, ∃ y : Q, (x.1.1 ∈ C → y = f₀ x) ∧ ∀ ε, ε = 1 ∨ ε = -1 → ∀ u j, 0 ≤ u → u ≤ 2 →
      (δ j = 0 → u < 1) → b (ε * u) j = x.1.1 → y = f ε u j x.1.2 := by
    rintro ⟨⟨z, s⟩, hx⟩
    have onC : ∀ ε, ε = 1 ∨ ε = -1 → ∀ u j, 0 ≤ u → u ≤ 2 → (δ j = 0 → u < 1) → b (ε * u) j = z → z ∈ C →
        f₀ (z, s) = f ε u j s := by
      rintro ε he u j a1 a2 a3 rfl hz
      have hv := hV ε he u j s a1 a2 a3 hx
      have e := hb ⟨(ε * u, j), side he a1 a2 a3⟩
      dsimp only at e
      have : |ε * u| = 2 := hCκ _ (e ▸ hz)
      have e2 : u = 2 := by
        rcases he with rfl | rfl
        · rwa [one_mul, abs_of_nonneg a1] at this
        · rwa [neg_one_mul, abs_neg, abs_of_nonneg a1] at this
      subst e2
      exact (h2 ε he j s hv).symm
    by_cases hz : z ∈ C
    · exact ⟨f₀ (z, s), fun _ => rfl, fun ε he u j a1 a2 a3 e => onC ε he u j a1 a2 a3 e hz⟩
    · obtain ⟨⟨⟨t, j⟩, ht1, ht2⟩, rfl⟩ := (hcov z).resolve_left hz
      obtain ⟨ε, u, he, a1, rfl⟩ : ∃ ε u : ℝ, (ε = 1 ∨ ε = -1) ∧ 0 ≤ u ∧ ε * u = t := by
        rcases le_total 0 t with h | h
        · exact ⟨1, t, .inl rfl, h, one_mul t⟩
        · exact ⟨-1, -t, .inr rfl, by linarith, by ring⟩
      refine ⟨f ε u j s, fun h => absurd h hz, fun ε' he' u' j' a1' a2' a3' e => ?_⟩
      have := hκ.injective ((hb ⟨(ε' * u', j'), side he' a1' a2' a3'⟩).symm.trans e)
      have e1 : ε' * u' = ε * u := congrArg (fun y : Band δ => y.1.1) this
      have e2 : j' = j := congrArg (fun y : Band δ => y.1.2) this
      subst e2
      have hv := hV ε' he' u' j' s a1' a2' a3' (by rw [e]; exact hx)
      rcases he with rfl | rfl <;> rcases he' with rfl | rfl
      · rw [one_mul, one_mul] at e1; rw [e1]
      · obtain rfl : u' = 0 := by linarith
        obtain rfl : u = 0 := by linarith
        exact h0 _ _ hv
      · obtain rfl : u' = 0 := by linarith
        obtain rfl : u = 0 := by linarith
        exact (h0 _ _ hv).symm
      · obtain rfl : u' = u := by linarith
        rfl
  choose Φ hΦ using ex
  have val : ∀ ε, ε = 1 ∨ ε = -1 → ∀ x j s, 0 ≤ x → x ≤ 2 → (δ j = 0 → x < 1) → ∀ h : (b (ε * x) j, s) ∈ S,
      Φ ⟨_, h⟩ = f ε x j s := fun ε he x j s a1 a2 a3 h => (hΦ ⟨_, h⟩).2 ε he x j a1 a2 a3 rfl
  refine ⟨Φ, ?_, fun x => (hΦ x).1, val⟩
  refine continuous_of_pieces (p₁ := fun x : C × ℝ => ((x.1.1, x.2) : Z × ℝ))
    (p₂ := fun x : Band δ × ℝ => (κ x.1, x.2))
    (hC.isClosedEmbedding_subtypeVal.isProperMap.prodMap isProperMap_id).isClosedMap
    (hκ.isProperMap.prodMap isProperMap_id).isClosedMap ?_ ?_ ?_
  · rintro ⟨z, s⟩
    rcases hcov z with h | ⟨y, rfl⟩
    · exact .inl ⟨(⟨z, h⟩, s), rfl⟩
    · exact .inr ⟨(y, s), rfl⟩
  · have : Continuous fun w : {w : C × ℝ // ((w.1.1, w.2) : Z × ℝ) ∈ S} => f₀ (w.1.1.1, w.1.2) :=
      c₀.comp_continuous (((continuous_subtype_val.comp continuous_fst).prodMk continuous_snd).comp
        continuous_subtype_val) fun w => ⟨w.1.1.2, w.2⟩
    exact this.congr fun w => ((hΦ ⟨_, w.2⟩).1 w.1.1.2).symm
  · have cx : Continuous fun w : {w : Band δ × ℝ // ((κ w.1, w.2) : Z × ℝ) ∈ S} => w.1.1.1.1 :=
      continuous_fst.comp (continuous_subtype_val.comp (continuous_fst.comp continuous_subtype_val))
    have cj : Continuous fun w : {w : Band δ × ℝ // ((κ w.1, w.2) : Z × ℝ) ∈ S} => w.1.1.1.2 :=
      continuous_snd.comp (continuous_subtype_val.comp (continuous_fst.comp continuous_subtype_val))
    have cs : Continuous fun w : {w : Band δ × ℝ // ((κ w.1, w.2) : Z × ℝ) ∈ S} => w.1.2 :=
      continuous_snd.comp continuous_subtype_val
    -- One of the two signs describes the point.
    have inV : ∀ w : {w : Band δ × ℝ // ((κ w.1, w.2) : Z × ℝ) ∈ S}, (|w.1.1.1.1|, w.1.1.1.2, w.1.2) ∈ V := by
      rintro ⟨⟨⟨⟨x, j⟩, hx1, hx2⟩, s⟩, hw⟩
      have e : ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ ε * |x| = x := by
        rcases le_total 0 x with h | h
        · exact ⟨1, .inl rfl, by rw [one_mul, abs_of_nonneg h]⟩
        · exact ⟨-1, .inr rfl, by rw [neg_one_mul, abs_of_nonpos h, neg_neg]⟩
      obtain ⟨ε, he, e⟩ := e
      refine hV ε he _ _ _ (abs_nonneg x) hx1 hx2 ?_
      dsimp only
      rw [e, hb ⟨(x, j), hx1, hx2⟩]; exact hw
    have cg : ∀ ε, ε = 1 ∨ ε = -1 → Continuous fun w : {w : Band δ × ℝ // ((κ w.1, w.2) : Z × ℝ) ∈ S} =>
        f ε |w.1.1.1.1| w.1.1.1.2 w.1.2 := fun ε he =>
      (cf ε he).comp_continuous (cx.abs.prodMk (cj.prodMk cs)) inV
    refine ((cg 1 (.inl rfl)).if_le (cg (-1) (.inr rfl)) (continuous_const (y := (0 : ℝ))) cx ?_).congr ?_
    · intro w hw
      have := inV w
      rw [← hw, abs_zero] at this ⊢
      exact h0 _ _ this
    · rintro ⟨⟨⟨⟨x, j⟩, hx1, hx2⟩, s⟩, hw⟩
      dsimp only at hx1 hx2 hw ⊢
      split_ifs with h
      · refine ((hΦ ⟨_, hw⟩).2 1 (.inl rfl) _ _ (abs_nonneg x) hx1 hx2 ?_).symm
        exact (congrArg (b · j) (show 1 * |x| = x by rw [one_mul, abs_of_nonneg h])).trans
          (hb ⟨(x, j), hx1, hx2⟩)
      · refine ((hΦ ⟨_, hw⟩).2 (-1) (.inr rfl) _ _ (abs_nonneg x) hx1 hx2 ?_).symm
        exact (congrArg (b · j) (show -1 * |x| = x by rw [neg_one_mul, abs_of_neg (not_le.1 h), neg_neg])).trans
          (hb ⟨(x, j), hx1, hx2⟩)

/-- **Folding a band of the bottom.** -/
theorem exists_zip_band {Z J : Type*} [TopologicalSpace Z] [TopologicalSpace J] {δ : J → ℝ} (cδ : Continuous δ)
    (hδ : ∀ j, 0 ≤ δ j ∧ δ j ≤ 1) {κ : Band δ → Z} (hκ : IsClosedEmbedding κ) {C : Set Z} (hC : IsClosed C)
    (hcov : ∀ z, z ∈ C ∨ z ∈ range κ) (hCκ : ∀ y, κ y ∈ C → |y.1.1| = 2) {k : Z → Z} (kC : ∀ z ∈ C, k z = z)
    (kκ : ∀ y y' : Band δ, y'.1.2 = y.1.2 → (0 ≤ y.1.1 → 1 ≤ y.1.1 ∧ y'.1.1 = 2 * (y.1.1 - 1)) →
      (y.1.1 ≤ 0 → y.1.1 ≤ -1 ∧ y'.1.1 = 2 * (y.1.1 + 1)) → k (κ y) = κ y')
    {r₀ : Z → Z → Prop} (hr : ∀ y y' : Band δ, y'.1.2 = y.1.2 → y'.1.1 = -y.1.1 → |y.1.1| ≤ 1 → r₀ (κ y) (κ y'))
    (hr' : ∀ z z', r₀ z z' → ((∀ y, κ y = z → 1 ≤ |y.1.1|) ∧ ∀ y, κ y = z' → 1 ≤ |y.1.1|) ∨
      ∃ y y' : Band δ, y'.1.2 = y.1.2 ∧ y'.1.1 = -y.1.1 ∧ |y.1.1| ≤ 1 ∧ κ y = z ∧ κ y' = z')
    (r₁ : Z → Z → Prop) :
    ∃ e : Folded (fun _ => (1 : ℝ)) r₀ r₁ ≃
      Quot fun x y : {x : Z × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.2 = 0 → ∀ y, κ y = x.1 → δ y.1.2 ≠ 0)} =>
        ((∃ z z', r₀ z z' ∧ (∀ y, κ y = z → 1 ≤ |y.1.1|) ∧ (∀ y, κ y = z' → 1 ≤ |y.1.1|) ∧
          x.1.1 = k z ∧ y.1.1 = k z') ∧ x.1.2 = 0 ∧ y.1.2 = 0) ∨ (r₁ x.1.1 y.1.1 ∧ x.1.2 = 1 ∧ y.1.2 = 1),
      Continuous e ∧ Continuous e.symm := by
  obtain ⟨F, G, cF, cG, FG⟩ := exists_zip
  let T : Set (Z × ℝ) := {x | (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.2 = 0 → ∀ y, κ y = x.1 → δ y.1.2 ≠ 0)}
  let D : Set (Z × ℝ) := {x | 0 ≤ x.2 ∧ x.2 ≤ 1}
  -- The band, with a value also outside of the parameters.
  obtain ⟨b, hb⟩ : ∃ b : ℝ → J → Z, ∀ y : Band δ, b y.1.1 y.1.2 = κ y := by
    have : ∀ x j, ∃ z, ∀ h, z = κ ⟨(x, j), h⟩ := fun x j => by
      by_cases h : |x| ≤ 2 ∧ (δ j = 0 → |x| < 1)
      · exact ⟨κ ⟨(x, j), h⟩, fun _ => rfl⟩
      · exact ⟨κ ⟨(0, j), by rw [abs_zero]; exact ⟨zero_le_two, fun _ => one_pos⟩⟩, fun h' => absurd h' h⟩
    choose b hb using this
    exact ⟨b, fun y => hb _ _ y.2⟩
  have cb : ∀ {Y : Type _} [TopologicalSpace Y] {A : Set Y} {u : Y → ℝ} {i : Y → J}, ContinuousOn u A →
      ContinuousOn i A → (∀ y ∈ A, |u y| ≤ 2 ∧ (δ (i y) = 0 → |u y| < 1)) →
      ContinuousOn (fun y => b (u y) (i y)) A := by
    intro Y _ A u i hu hi h
    rw [continuousOn_iff_continuous_restrict] at hu hi ⊢
    refine (hκ.continuous.comp ((hu.prodMk hi).subtype_mk fun y => h y.1 y.2)).congr fun y => ?_
    exact (hb _).symm
  have inj : ∀ {x x' : ℝ} {j j' : J}, |x| ≤ 2 ∧ (δ j = 0 → |x| < 1) → |x'| ≤ 2 ∧ (δ j' = 0 → |x'| < 1) →
      b x j = b x' j' → x = x' ∧ j = j' := by
    intro x x' j j' h h' e
    have := hκ.injective ((hb ⟨(x, j), h⟩).symm.trans (e.trans (hb ⟨(x', j'), h'⟩)))
    exact ⟨congrArg (fun y : Band δ => y.1.1) this, congrArg (fun y : Band δ => y.1.2) this⟩
  have cases : ∀ z, z ∈ C ∨ ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ ∃ x j, 0 ≤ x ∧ x ≤ 2 ∧ (δ j = 0 → x < 1) ∧
      b (ε * x) j = z := by
    intro z
    refine (hcov z).imp_right ?_
    rintro ⟨⟨⟨x, j⟩, h1, h2⟩, rfl⟩
    rcases le_total 0 x with h | h
    · refine ⟨1, .inl rfl, x, j, h, (le_abs_self x).trans h1, fun e => (le_abs_self x).trans_lt (h2 e), ?_⟩
      rw [one_mul]; exact hb ⟨(x, j), h1, h2⟩
    · refine ⟨-1, .inr rfl, -x, j, by linarith, (neg_le_abs x).trans h1, fun e => (neg_le_abs x).trans_lt (h2 e), ?_⟩
      rw [neg_one_mul, neg_neg]; exact hb ⟨(x, j), h1, h2⟩
  have inT : ∀ {ε x s : ℝ} {j : J}, (ε = 1 ∨ ε = -1) → 0 ≤ x → x ≤ 2 → (δ j = 0 → x < 1) →
      ((b (ε * x) j, s) ∈ T ↔ (0 ≤ s ∧ s ≤ 1) ∧ (s = 0 → δ j ≠ 0)) := by
    intro ε x s j he h0 h2 h1
    refine and_congr_right fun _ => forall_congr' fun hs => ⟨fun h => ?_, fun h y e => ?_⟩
    · exact h ⟨(ε * x, j), side he h0 h2 h1⟩ (hb _).symm
    · have := (inj y.2 (side he h0 h2 h1) ((hb y).trans e)).2
      rwa [this]
  have inTC : ∀ {z : Z} {s : ℝ}, z ∈ C → 0 ≤ s ∧ s ≤ 1 → (z, s) ∈ T := by
    rintro z s hz hs
    refine ⟨hs, fun _ y e h => ?_⟩
    have h1 := hCκ y (by rw [e]; exact hz)
    have h2 := y.2.2 h
    linarith
  let mk : D → Folded (fun _ : Z => (1 : ℝ)) r₀ r₁ := fun x => Quot.mk _ x
  have cmk : Continuous mk := continuous_quot_mk
  obtain ⟨q, hq⟩ : ∃ q : Z × ℝ → Folded (fun _ : Z => (1 : ℝ)) r₀ r₁, ∀ x : D, q x = mk x := by
    have : ∀ x : Z × ℝ, ∃ y, ∀ hx : x ∈ D, y = mk ⟨x, hx⟩ := fun x => by
      by_cases hx : x ∈ D
      · exact ⟨mk ⟨x, hx⟩, fun _ => rfl⟩
      · exact ⟨mk ⟨(x.1, 0), le_rfl, zero_le_one⟩, fun h => absurd h hx⟩
    choose q hq using this
    exact ⟨q, fun x => hq x.1 x.2⟩
  have cq : ContinuousOn q D := continuousOn_iff_continuous_restrict.2 (cmk.congr fun x => (hq x).symm)
  -- The two maps.
  obtain ⟨Φ, cΦ, ΦC, Φb⟩ := exists_desc (S := D) (Q := Z × ℝ) (f₀ := id)
    (V := {y | (0 ≤ y.1 ∧ y.1 ≤ 2) ∧ (0 ≤ y.2.2 ∧ y.2.2 ≤ 1) ∧ (δ y.2.1 = 0 → y.1 < 1)})
    (f := fun ε x j s => (b (ε * (F (δ j, x, s)).1) j, (F (δ j, x, s)).2)) hκ hb hC hcov hCκ
    (fun ε he x j s h0 h2 h1 hs => ⟨⟨h0, h2⟩, hs, h1⟩) continuousOn_id
    (fun ε he => by
      have c : ContinuousOn (fun y : ℝ × J × ℝ => F (δ y.2.1, y.1, y.2.2))
          {y | (0 ≤ y.1 ∧ y.1 ≤ 2) ∧ (0 ≤ y.2.2 ∧ y.2.2 ≤ 1) ∧ (δ y.2.1 = 0 → y.1 < 1)} :=
        cF.comp (((cδ.comp (continuous_fst.comp continuous_snd)).prodMk
          (continuous_fst.prodMk (continuous_snd.comp continuous_snd))).continuousOn)
          fun y hy => ⟨hδ _, hy.1, hy.2.1, hy.2.2⟩
      refine (cb (continuousOn_const.mul (continuous_fst.comp_continuousOn c))
        (continuous_fst.comp continuous_snd).continuousOn ?_).prodMk (continuous_snd.comp_continuousOn c)
      rintro ⟨x, j, s⟩ ⟨⟨h0, h2⟩, ⟨s0, s1⟩, h1⟩
      obtain ⟨a, -, c, -⟩ := (FG _ (hδ j).1 (hδ j).2).1 x s h0 h2 s0 s1 h1
      exact side he a.1 a.2 fun e => (c e).1)
    (fun j s h => by
      have := ((FG _ (hδ j).1 (hδ j).2).1 0 s le_rfl zero_le_two h.2.1.1 h.2.1.2 h.2.2).2.2.2.2.1.2 (.inl rfl)
      dsimp only
      rw [this, mul_zero, mul_zero])
    (fun ε he j s h => by
      dsimp only
      rw [(FG _ (hδ j).1 (hδ j).2).2.2.2.1 s h.2.1.1 h.2.1.2]; rfl)
  obtain ⟨Ψ, cΨ, ΨC, Ψb⟩ := exists_desc (S := T) (Q := Folded (fun _ : Z => (1 : ℝ)) r₀ r₁) (f₀ := q)
    (V := {y | (0 ≤ y.1 ∧ y.1 ≤ 2) ∧ (0 ≤ y.2.2 ∧ y.2.2 ≤ 1) ∧ (δ y.2.1 = 0 → y.1 < 1 ∧ 0 < y.2.2)})
    (f := fun ε x j s => q (b (ε * (G (δ j, x, s)).1) j, (G (δ j, x, s)).2)) hκ hb hC hcov hCκ
    (fun ε he x j s h0 h2 h1 hs => by
      obtain ⟨h3, h4⟩ := (inT he h0 h2 h1).1 hs
      exact ⟨⟨h0, h2⟩, h3, fun e => ⟨h1 e, h3.1.lt_of_ne fun h => h4 h.symm e⟩⟩)
    (cq.mono fun x hx => hx.2.1)
    (fun ε he => by
      have c : ContinuousOn (fun y : ℝ × J × ℝ => G (δ y.2.1, y.1, y.2.2))
          {y | (0 ≤ y.1 ∧ y.1 ≤ 2) ∧ (0 ≤ y.2.2 ∧ y.2.2 ≤ 1) ∧ (δ y.2.1 = 0 → y.1 < 1 ∧ 0 < y.2.2)} :=
        cG.comp (((cδ.comp (continuous_fst.comp continuous_snd)).prodMk
          (continuous_fst.prodMk (continuous_snd.comp continuous_snd))).continuousOn)
          fun y hy => ⟨hδ _, hy.1, hy.2.1, hy.2.2⟩
      refine cq.comp ((cb (continuousOn_const.mul (continuous_fst.comp_continuousOn c))
        (continuous_fst.comp continuous_snd).continuousOn ?_).prodMk (continuous_snd.comp_continuousOn c)) ?_
      · rintro ⟨x, j, s⟩ ⟨⟨h0, h2⟩, ⟨s0, s1⟩, h1⟩
        obtain ⟨a, -, c, -⟩ := (FG _ (hδ j).1 (hδ j).2).2.1 x s h0 h2 s0 s1 h1
        exact side he a.1 a.2 c
      · rintro ⟨x, j, s⟩ ⟨⟨h0, h2⟩, ⟨s0, s1⟩, h1⟩
        exact ((FG _ (hδ j).1 (hδ j).2).2.1 x s h0 h2 s0 s1 h1).2.1)
    (fun j s h => by
      -- A point over the fold line comes from the fold line or from the folded part of the bottom.
      obtain ⟨⟨h0, h2⟩, ⟨s0, s1⟩, h1⟩ := h
      dsimp only at s0 s1 h1 ⊢
      obtain ⟨a, a', c, e⟩ := (FG _ (hδ j).1 (hδ j).2).2.1 0 s h0 h2 s0 s1 h1
      have hz := ((FG _ (hδ j).1 (hδ j).2).1 _ _ a.1 a.2 a'.1 a'.2 c).2.2.2.2.1.1 (congrArg Prod.fst e)
      rcases hz with h | ⟨h, h'⟩
      · rw [h, mul_zero, mul_zero]
      · have k1 := side (.inl rfl : (1 : ℝ) = 1 ∨ (1 : ℝ) = -1) a.1 a.2 c
        have k2 := side (.inr rfl : (-1 : ℝ) = 1 ∨ (-1 : ℝ) = -1) a.1 a.2 c
        rw [h, hq ⟨(b (1 * _) j, 0), le_rfl, zero_le_one⟩, hq ⟨(b (-1 * _) j, 0), le_rfl, zero_le_one⟩]
        refine Quot.sound (.inl ⟨?_, rfl, rfl⟩)
        have := hr ⟨(_, j), k1⟩ ⟨(_, j), k2⟩ rfl (by dsimp only; ring) (by
          dsimp only; rw [one_mul, abs_of_nonneg a.1]; exact h')
        rwa [← hb, ← hb] at this)
    (fun ε he j s h => by
      obtain ⟨⟨h0, h2⟩, ⟨s0, s1⟩, h1⟩ := h
      dsimp only at s0 s1 h1 ⊢
      have h3 : δ j = 0 → (2 : ℝ) < 1 := fun e => (h1 e).1
      have := ((FG _ (hδ j).1 (hδ j).2).1 2 s h0 h2 s0 s1 h3).2.2.2.1
      rw [(FG _ (hδ j).1 (hδ j).2).2.2.2.1 s s0 s1] at this
      rw [this])
  have ΦT : ∀ x, Φ x ∈ T := by
    rintro ⟨⟨z, s⟩, hs⟩
    rcases cases z with hz | ⟨ε, he, x, j, h0, h2, h1, rfl⟩
    · rw [ΦC _ hz]; exact inTC hz hs
    · rw [Φb ε he x j s h0 h2 h1]
      obtain ⟨a, a', c, -⟩ := (FG _ (hδ j).1 (hδ j).2).1 x s h0 h2 hs.1 hs.2 h1
      exact (inT he a.1 a.2 fun e => (c e).1).2 ⟨a', fun e e' => (c e').2.ne' e⟩
  -- They are inverse to each other.
  have ΨΦ : ∀ x, Ψ ⟨Φ x, ΦT x⟩ = mk x := by
    rintro ⟨⟨z, s⟩, hs⟩
    rcases cases z with hz | ⟨ε, he, x, j, h0, h2, h1, rfl⟩
    · have e : (⟨Φ ⟨(z, s), hs⟩, ΦT _⟩ : T) = ⟨(z, s), inTC hz hs⟩ := Subtype.ext (ΦC _ hz)
      rw [e, ΨC _ hz]; exact hq ⟨(z, s), hs⟩
    · obtain ⟨a, a', c, d, -⟩ := (FG _ (hδ j).1 (hδ j).2).1 x s h0 h2 hs.1 hs.2 h1
      have e1 := Φb ε he x j s h0 h2 h1 hs
      have hT := ΦT ⟨(b (ε * x) j, s), hs⟩
      rw [e1] at hT
      have e : (⟨Φ ⟨(b (ε * x) j, s), hs⟩, ΦT _⟩ : T) = ⟨_, hT⟩ := Subtype.ext e1
      rw [e, Ψb ε he _ j _ a.1 a.2 fun e => (c e).1]
      change q (b (ε * (G (δ j, F (δ j, x, s))).1) j, (G (δ j, F (δ j, x, s))).2) = _
      rw [d]; exact hq ⟨_, hs⟩
  have back : ∀ t : T, ∃ x, Ψ t = mk x ∧ (⟨Φ x, ΦT x⟩ : T) = t := by
    rintro ⟨⟨z, s⟩, ht⟩
    rcases cases z with hz | ⟨ε, he, x, j, h0, h2, h1, rfl⟩
    · exact ⟨⟨(z, s), ht.1⟩, (ΨC _ hz).trans (hq ⟨(z, s), ht.1⟩), Subtype.ext (ΦC _ hz)⟩
    · obtain ⟨h3, h4⟩ := (inT he h0 h2 h1).1 ht
      obtain ⟨a, a', c, d⟩ := (FG _ (hδ j).1 (hδ j).2).2.1 x s h0 h2 h3.1 h3.2 fun e =>
        ⟨h1 e, h3.1.lt_of_ne fun h => h4 h.symm e⟩
      refine ⟨⟨(b (ε * (G (δ j, x, s)).1) j, (G (δ j, x, s)).2), a'⟩, ?_, Subtype.ext ?_⟩
      · rw [Ψb ε he x j s h0 h2 h1]; exact hq ⟨_, a'⟩
      · refine (Φb ε he _ j _ a.1 a.2 c a').trans ?_
        change (b (ε * (F (δ j, G (δ j, x, s))).1) j, (F (δ j, G (δ j, x, s))).2) = _
        rw [d]
  -- The top, and the bottom outside of the folded part.
  have top : ∀ z h, Φ ⟨(z, 1), h⟩ = (z, 1) := by
    intro z h
    rcases cases z with hz | ⟨ε, he, x, j, h0, h2, h1, rfl⟩
    · exact ΦC _ hz
    · rw [Φb ε he x j 1 h0 h2 h1, (FG _ (hδ j).1 (hδ j).2).2.2.1 x h0 h2]
  have bot : ∀ z h, (∀ y, κ y = z → 1 ≤ |y.1.1|) → Φ ⟨(z, 0), h⟩ = (k z, 0) := by
    intro z h hz'
    rcases cases z with hz | ⟨ε, he, x, j, h0, h2, h1, rfl⟩
    · rw [ΦC _ hz, kC z hz]; rfl
    · have hx := side he h0 h2 h1
      have h3 : 1 ≤ x := by
        have := hz' ⟨(ε * x, j), hx⟩ (hb _).symm
        dsimp only at this
        rcases he with rfl | rfl
        · rwa [one_mul, abs_of_nonneg h0] at this
        · rwa [neg_one_mul, abs_neg, abs_of_nonneg h0] at this
      have hδ' : 0 < δ j := (hδ j).1.lt_of_ne fun e => absurd (h1 e.symm) (not_lt.2 h3)
      have hy := side he (by linarith : 0 ≤ 2 * (x - 1)) (by linarith) fun e => absurd e hδ'.ne'
      rw [Φb ε he x j 0 h0 h2 h1, (FG _ (hδ j).1 (hδ j).2).2.2.2.2 x h3 hδ']
      refine Prod.ext ?_ rfl
      dsimp only
      have key := kκ ⟨(ε * x, j), hx⟩ ⟨(ε * (2 * (x - 1)), j), hy⟩ rfl
      dsimp only at key
      rw [← hb, ← hb] at key
      refine (key ?_ ?_).symm
      · rcases he with rfl | rfl
        · intro _; exact ⟨by linarith, by ring⟩
        · intro h; exact absurd h (by linarith)
      · rcases he with rfl | rfl
        · intro h; exact absurd h (by linarith)
        · intro _; exact ⟨by linarith, by ring⟩
  have fold : ∀ (y y' : Band δ) h h', y'.1.2 = y.1.2 → y'.1.1 = -y.1.1 → |y.1.1| ≤ 1 →
      Φ ⟨(κ y, 0), h⟩ = Φ ⟨(κ y', 0), h'⟩ := by
    have one : ∀ (y : Band δ) h, |y.1.1| ≤ 1 → Φ ⟨(κ y, 0), h⟩ = (b 0 y.1.2, (F (δ y.1.2, |y.1.1|, 0)).2) := by
      rintro ⟨⟨t, j⟩, h1, h2⟩ h h3
      dsimp only at h1 h2 h3 ⊢
      obtain ⟨ε, he, e⟩ : ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ ε * |t| = t := by
        rcases le_total 0 t with h | h
        · exact ⟨1, .inl rfl, by rw [one_mul, abs_of_nonneg h]⟩
        · exact ⟨-1, .inr rfl, by rw [neg_one_mul, abs_of_nonpos h, neg_neg]⟩
      have e' : (⟨(κ ⟨(t, j), h1, h2⟩, 0), h⟩ : D) = ⟨(b (ε * |t|) j, 0), h⟩ :=
        Subtype.ext (Prod.ext (by dsimp only; rw [e]; exact (hb _).symm) rfl)
      have h0 := ((FG _ (hδ j).1 (hδ j).2).1 |t| 0 (abs_nonneg t) h1 le_rfl zero_le_one h2).2.2.2.2.1.2
        (.inr ⟨rfl, h3⟩)
      rw [e', Φb ε he |t| j 0 (abs_nonneg t) h1 h2, h0, mul_zero]
    intro y y' h h' e1 e2 h3
    rw [one y h h3, one y' h' (by rw [e2, abs_neg]; exact h3), e1, e2, abs_neg]
  refine ⟨⟨Quot.lift (fun x => Quot.mk _ ⟨Φ x, ΦT x⟩) ?_, Quot.lift Ψ ?_, ?_, ?_⟩, ?_, ?_⟩
  · rintro ⟨⟨z, s⟩, hx⟩ ⟨⟨z', s'⟩, hx'⟩ (⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩)
    · dsimp only at h1 h2 h3
      subst h2 h3
      rcases hr' z z' h1 with ⟨o, o'⟩ | ⟨y, y', e1, e2, e3, rfl, rfl⟩
      · refine Quot.sound (.inl ⟨⟨z, z', h1, o, o', ?_, ?_⟩, ?_, ?_⟩)
        · exact congrArg Prod.fst (bot z hx o)
        · exact congrArg Prod.fst (bot z' hx' o')
        · exact congrArg Prod.snd (bot z hx o)
        · exact congrArg Prod.snd (bot z' hx' o')
      · exact congrArg (Quot.mk _) (Subtype.ext (fold y y' hx hx' e1 e2 e3))
    · dsimp only at h1 h2 h3
      subst h2 h3
      refine Quot.sound (.inr ⟨?_, ?_, ?_⟩)
      · change r₁ (Φ _).1 (Φ _).1
        rw [top z hx, top z' hx']; exact h1
      · exact congrArg Prod.snd (top z hx)
      · exact congrArg Prod.snd (top z' hx')
  · rintro ⟨⟨z, s⟩, hx⟩ ⟨⟨z', s'⟩, hx'⟩ (⟨⟨w, w', h1, o, o', h4, h5⟩, h2, h3⟩ | ⟨h1, h2, h3⟩)
    · dsimp only at h4 h5 h2 h3
      subst h2 h3 h4 h5
      have m : ∀ v, ((v, 0) : Z × ℝ) ∈ D := fun v => ⟨le_rfl, zero_le_one⟩
      have e : ∀ v (hv : (k v, (0 : ℝ)) ∈ T), (∀ y, κ y = v → 1 ≤ |y.1.1|) → Ψ ⟨(k v, 0), hv⟩ = mk ⟨(v, 0), m v⟩ :=
        fun v hv ov => (congrArg Ψ (Subtype.ext (bot v (m v) ov).symm)).trans (ΨΦ _)
      rw [e w hx o, e w' hx' o']
      exact Quot.sound (.inl ⟨h1, rfl, rfl⟩)
    · dsimp only at h1 h2 h3
      subst h2 h3
      have m : ∀ v, ((v, 1) : Z × ℝ) ∈ D := fun v => ⟨zero_le_one, le_rfl⟩
      have e : ∀ v (hv : (v, (1 : ℝ)) ∈ T), Ψ ⟨(v, 1), hv⟩ = mk ⟨(v, 1), m v⟩ :=
        fun v hv => (congrArg Ψ (Subtype.ext (top v (m v)).symm)).trans (ΨΦ _)
      rw [e z hx, e z' hx']
      exact Quot.sound (.inr ⟨h1, rfl, rfl⟩)
  · rintro ⟨x⟩; exact ΨΦ x
  · rintro ⟨t⟩
    obtain ⟨x, h1, h2⟩ := back t
    change Quot.lift _ _ (Ψ t) = Quot.mk _ t
    rw [h1]; exact congrArg (Quot.mk _) h2
  · exact continuous_quot_lift _ (continuous_quot_mk.comp (cΦ.subtype_mk ΦT))
  · exact continuous_quot_lift _ cΨ

end QOU.Core.SimplexGluing
