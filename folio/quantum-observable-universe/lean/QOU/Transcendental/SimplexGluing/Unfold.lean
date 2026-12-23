import QOU.Core.FoldedProduct
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# SimplexGluing: opening a pinch that lies on a fold line

The bottom of a folded product over `Z` is folded along a line in a closed strip `κ t d`, `-1 ≤ t ≤ 1`, by
`t ↦ -t`.

* `exists_unfold`: if the height is `|t| c` on the strip and `c` elsewhere, with `c > 0` on the strip, then the
  folded product is homeomorphic to the one of height `c`. So a product that is pinched along the fold line can be
  given a positive height there.

With `v = s / c` the map is `(t, v) ↦ (t + (1 - v) (1 - t) / 2, v t)` for `t ≥ 0`, and the mirror image for
`t ≤ 0`. The fold line goes to the part `t ≤ 1 / 2` of the bottom.

Archimedean step: T3 `exists_unfold`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

/-- **A pinch on a fold line can be opened.** -/
theorem exists_unfold {Z J : Type*} [TopologicalSpace Z] [TopologicalSpace J] {κ : ℝ → J → Z}
    (hκ : IsClosedEmbedding fun x : Icc (-1 : ℝ) 1 × J => κ x.1 x.2) {C : Set Z} (hC : IsClosed C)
    (hcov : ∀ z, z ∈ C ∨ ∃ t ∈ Icc (-1 : ℝ) 1, ∃ d, κ t d = z)
    (hCκ : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, κ t d ∈ C → |t| = 1) {c h : Z → ℝ} (cc : Continuous c) (ch : Continuous h)
    (c0 : ∀ z, 0 ≤ c z) (cκ : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, 0 < c (κ t d)) (hhC : ∀ z ∈ C, h z = c z)
    (hhκ : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, h (κ t d) = |t| * c (κ t d)) {r₀ : Z → Z → Prop}
    (hr : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, r₀ (κ t d) (κ (-t) d))
    (hr' : ∀ z z', r₀ z z' → (z ∈ C ∧ z' ∈ C) ∨ ∃ t ∈ Icc (-1 : ℝ) 1, ∃ d, z = κ t d ∧ z' = κ (-t) d)
    (r₁ : Z → Z → Prop) :
    ∃ e : Folded c r₀ r₁ ≃ Folded h r₀ r₁, Continuous e ∧ Continuous e.symm := by
  have h0 : ∀ z, 0 ≤ h z := fun z => by
    rcases hcov z with hz | ⟨t, ht, d, rfl⟩
    · rw [hhC z hz]; exact c0 z
    · rw [hhκ t ht]; exact mul_nonneg (abs_nonneg _) (c0 _)
  have mk : ∀ (h : Z → ℝ), (∀ z, 0 ≤ h z) → ∃ q : Z × ℝ → Folded h r₀ r₁, ∀ x hx, q x = Quot.mk _ ⟨x, hx⟩ :=
    fun h h0 => by
    have : ∀ x : Z × ℝ, ∃ y : Folded h r₀ r₁, ∀ hx, y = Quot.mk _ ⟨x, hx⟩ := fun x => by
      by_cases hx : 0 ≤ x.2 ∧ x.2 ≤ h x.1
      · exact ⟨Quot.mk _ ⟨x, hx⟩, fun _ => rfl⟩
      · exact ⟨Quot.mk _ ⟨(x.1, 0), le_rfl, h0 _⟩, fun h => absurd h hx⟩
    choose q hq using this
    exact ⟨q, hq⟩
  obtain ⟨p, hp⟩ := mk c c0
  obtain ⟨q, hq⟩ := mk h h0
  -- A side `ε = ± 1` of the strip.
  have side : ∀ {ε t : ℝ}, (ε = 1 ∨ ε = -1) → 0 ≤ t → t ≤ 1 → ε * t ∈ Icc (-1 : ℝ) 1 ∧ |ε * t| = t := by
    rintro ε t (rfl | rfl) h1 h2
    · rw [one_mul]; exact ⟨⟨by linarith, h2⟩, abs_of_nonneg h1⟩
    · rw [neg_one_mul, abs_neg]; exact ⟨⟨by linarith, by linarith⟩, abs_of_nonneg h1⟩
  have bq : ∀ {ε ε' x : ℝ} (d : J), (ε = 1 ∨ ε = -1) → (ε' = 1 ∨ ε' = -1) → 0 ≤ x → x ≤ 1 →
      q (κ (ε * x) d, 0) = q (κ (ε' * x) d, 0) ∧ p (κ (ε * x) d, 0) = p (κ (ε' * x) d, 0) := by
    intro ε ε' x d he he' h1 h2
    have key : ε = ε' ∨ ε' * x = -(ε * x) := by
      rcases he with rfl | rfl <;> rcases he' with rfl | rfl
      · exact .inl rfl
      · exact .inr (by ring)
      · exact .inr (by ring)
      · exact .inl rfl
    rcases key with rfl | e
    · exact ⟨rfl, rfl⟩
    · rw [e, hq _ ⟨le_rfl, h0 _⟩, hq _ ⟨le_rfl, h0 _⟩, hp _ ⟨le_rfl, c0 _⟩, hp _ ⟨le_rfl, c0 _⟩]
      have := hr _ (side he h1 h2).1 d
      exact ⟨Quot.sound (.inl ⟨this, rfl, rfl⟩), Quot.sound (.inl ⟨this, rfl, rfl⟩)⟩
  -- The formulas.
  let X : ℝ → ℝ → ℝ := fun t v => t + (1 - v) * (1 - t) / 2
  let T : ℝ → ℝ → ℝ := fun x w => (2 * x - 1 - w + √((2 * x - 1 - w) ^ 2 + 4 * w)) / 2
  let V : ℝ → ℝ → ℝ := fun x w => (-(2 * x - 1 - w) + √((2 * x - 1 - w) ^ 2 + 4 * w)) / 2
  have hX : ∀ {t v : ℝ}, 0 ≤ t → t ≤ 1 → 0 ≤ v → v ≤ 1 → 0 ≤ X t v ∧ X t v ≤ 1 ∧ v * t ≤ X t v := by
    intro t v a b a' b'
    have h1 : 0 ≤ (1 - v) * (1 - t) := mul_nonneg (by linarith) (by linarith)
    have h2 : 0 ≤ v * (1 - t) := mul_nonneg a' (by linarith)
    have h3 : 0 ≤ (1 - v) * t := mul_nonneg (by linarith) a
    refine ⟨?_, ?_, ?_⟩ <;> · change _ ≤ _; simp only [X]; nlinarith
  have hTV : ∀ {x w : ℝ}, 0 ≤ w → w ≤ x → x ≤ 1 → 0 ≤ T x w ∧ T x w ≤ 1 ∧ 0 ≤ V x w ∧ V x w ≤ 1 ∧
      X (T x w) (V x w) = x ∧ V x w * T x w = w := by
    intro x w a b b'
    have e0 : 0 ≤ (2 * x - 1 - w) ^ 2 + 4 * w := by positivity
    have e1 := Real.sq_sqrt e0
    have e2 : |2 * x - 1 - w| ≤ √((2 * x - 1 - w) ^ 2 + 4 * w) := by
      rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_le_sqrt (by linarith)
    have e3 := abs_le.1 e2
    have t0 : 0 ≤ T x w := by simp only [T]; linarith [e3.1]
    have v0 : 0 ≤ V x w := by simp only [V]; linarith [e3.2]
    have d1 : T x w - V x w = 2 * x - 1 - w := by simp only [T, V]; ring
    have d2 : V x w * T x w = w := by simp only [T, V]; nlinarith
    refine ⟨t0, ?_, v0, ?_, ?_, d2⟩
    · by_contra hc
      have := mul_pos (sub_pos.2 (not_le.1 hc)) (by linarith : 0 < 1 + V x w)
      nlinarith
    · by_contra hc
      have := mul_pos (sub_pos.2 (not_le.1 hc)) (by linarith : 0 < 1 + T x w)
      nlinarith
    · simp only [X]; nlinarith
  have hXT : ∀ {t v : ℝ}, 0 ≤ t → 0 ≤ v → T (X t v) (v * t) = t ∧ V (X t v) (v * t) = v := by
    intro t v a b
    have e1 : 2 * X t v - 1 - v * t = t - v := by simp only [X]; ring
    have e2 : √((2 * X t v - 1 - v * t) ^ 2 + 4 * (v * t)) = t + v := by
      rw [e1, show (t - v) ^ 2 + 4 * (v * t) = (t + v) ^ 2 by ring, Real.sqrt_sq (by linarith)]
    constructor
    · change (2 * X t v - 1 - v * t + √((2 * X t v - 1 - v * t) ^ 2 + 4 * (v * t))) / 2 = t
      rw [e2, e1]; ring
    · change (-(2 * X t v - 1 - v * t) + √((2 * X t v - 1 - v * t) ^ 2 + 4 * (v * t))) / 2 = v
      rw [e2, e1]; ring
  let A : ℝ → ℝ → J → ℝ → Folded h r₀ r₁ := fun ε t d v =>
    q (κ (ε * X t v) d, v * t * c (κ (ε * X t v) d))
  let B : ℝ → ℝ → J → ℝ → Folded c r₀ r₁ := fun ε x d w =>
    p (κ (ε * T x w) d, V x w * c (κ (ε * T x w) d))
  -- Maps out of a folded product, piece by piece.
  have desc : ∀ (m : Z → ℝ), Continuous m → ∀ {Q : Type _} [TopologicalSpace Q] (f₀ : Z × ℝ → Q)
      (f : ℝ → ℝ → J → ℝ → Q) (g : Z → Q),
      (Continuous fun x : {x : Z × ℝ // x.1 ∈ C ∧ 0 ≤ x.2 ∧ x.2 ≤ m x.1} => f₀ x.1) →
      (∀ ε, ε = 1 ∨ ε = -1 → Continuous fun x : {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧
        0 ≤ x.2 ∧ x.2 ≤ m (κ (ε * x.1.1) x.1.2)} => f ε x.1.1.1 x.1.1.2 x.1.2) →
      (∀ ε, ε = 1 ∨ ε = -1 → ∀ d s, 0 ≤ s → s ≤ m (κ (ε * 1) d) → κ (ε * 1) d ∈ C →
        f ε 1 d s = f₀ (κ (ε * 1) d, s)) →
      (∀ d s, 0 ≤ s → s ≤ m (κ 0 d) → f 1 0 d s = f (-1) 0 d s) →
      (∀ t d, 0 ≤ t → t ≤ 1 → f 1 t d 0 = f (-1) t d 0) →
      (∀ z ∈ C, ∀ z' ∈ C, r₀ z z' → f₀ (z, 0) = f₀ (z', 0)) → (∀ z ∈ C, f₀ (z, m z) = g z) →
      (∀ ε, ε = 1 ∨ ε = -1 → ∀ t d, 0 ≤ t → t ≤ 1 → f ε t d (m (κ (ε * t) d)) = g (κ (ε * t) d)) →
      (∀ z z', r₁ z z' → g z = g z') →
      ∃ Φ : Folded m r₀ r₁ → Q, Continuous Φ ∧ (∀ x hx, x.1 ∈ C → Φ (Quot.mk _ ⟨x, hx⟩) = f₀ x) ∧
        ∀ ε, ε = 1 ∨ ε = -1 → ∀ t d s, 0 ≤ t → t ≤ 1 → ∀ hx,
          Φ (Quot.mk _ ⟨(κ (ε * t) d, s), hx⟩) = f ε t d s := by
    intro m cm Q _ f₀ f g cf₀ cf f1 f2 f3 f4 f5 f6 f7
    have ex : ∀ x : Under m, ∃ y : Q, (x.1.1 ∈ C → y = f₀ x.1) ∧ ∀ ε, ε = 1 ∨ ε = -1 → ∀ t d, 0 ≤ t →
        t ≤ 1 → κ (ε * t) d = x.1.1 → y = f ε t d x.1.2 := by
      rintro ⟨⟨z, s⟩, hs0, hs1⟩
      dsimp only at hs0 hs1 ⊢
      have onC : ∀ ε, ε = 1 ∨ ε = -1 → ∀ t d, 0 ≤ t → t ≤ 1 → κ (ε * t) d = z → z ∈ C →
          f₀ (z, s) = f ε t d s := by
        rintro ε he t d h1 h2 rfl hz
        have := hCκ _ (side he h1 h2).1 d hz
        rw [(side he h1 h2).2] at this
        subst this
        exact (f1 ε he d s hs0 hs1 hz).symm
      by_cases hz : z ∈ C
      · exact ⟨f₀ (z, s), fun _ => rfl, fun ε he t d h1 h2 e => onC ε he t d h1 h2 e hz⟩
      · obtain ⟨t, ht, d, rfl⟩ := (hcov z).resolve_left hz
        obtain ⟨ε, u, he, h1, h2, rfl⟩ : ∃ ε u : ℝ, (ε = 1 ∨ ε = -1) ∧ 0 ≤ u ∧ u ≤ 1 ∧ ε * u = t := by
          rcases le_total 0 t with h | h
          · exact ⟨1, t, .inl rfl, h, ht.2, one_mul t⟩
          · exact ⟨-1, -t, .inr rfl, by linarith, by linarith [ht.1], by ring⟩
        refine ⟨f ε u d s, fun h => absurd h hz, fun ε' he' u' d' h1' h2' e => ?_⟩
        have := @hκ.injective (⟨_, (side he' h1' h2').1⟩, d') (⟨_, (side he h1 h2).1⟩, d) e
        have e1 : ε' * u' = ε * u := congrArg Subtype.val (congrArg Prod.fst this)
        have e2 : d' = d := congrArg Prod.snd this
        subst e2
        have e3 : u' = u := by rw [← (side he' h1' h2').2, ← (side he h1 h2).2, e1]
        subst e3
        rcases h1'.eq_or_lt with e4 | e4
        · subst e4
          rw [mul_zero] at hs1
          have nn := f2 d' s hs0 hs1
          rcases he with rfl | rfl <;> rcases he' with rfl | rfl
          · rfl
          · exact nn
          · exact nn.symm
          · rfl
        · rw [mul_right_cancel₀ e4.ne' e1]
    choose Φ₀ a1 a2 using ex
    have cΦ : Continuous Φ₀ := by
      let P : ℝ → Type _ := fun ε => {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧
        0 ≤ x.2 ∧ x.2 ≤ m (κ (ε * x.1.1) x.1.2)}
      let π : ∀ ε, P ε → Under m := fun ε x => ⟨(κ (ε * x.1.1.1) x.1.1.2, x.1.2), x.2.2⟩
      let π₀ : {x : Z × ℝ // x.1 ∈ C ∧ 0 ≤ x.2 ∧ x.2 ≤ m x.1} → Under m := fun x => ⟨x.1, x.2.2⟩
      have cl₀ : IsClosedMap π₀ := by
        have h1 : IsClosed {x : Z × ℝ | x.1 ∈ C ∧ 0 ≤ x.2 ∧ x.2 ≤ m x.1} :=
          (hC.preimage continuous_fst).inter ((isClosed_le continuous_const continuous_snd).inter
            (isClosed_le continuous_snd (cm.comp continuous_fst)))
        intro D hD
        convert (h1.isClosedEmbedding_subtypeVal.isClosedMap _ hD).preimage
          (continuous_subtype_val (p := fun x : Z × ℝ => 0 ≤ x.2 ∧ x.2 ≤ m x.1)) using 1
        ext x
        constructor
        · rintro ⟨y, hy, rfl⟩; exact ⟨y, hy, rfl⟩
        · rintro ⟨y, hy, e⟩; exact ⟨y, hy, Subtype.ext e⟩
      have cκ' : Continuous fun x : Icc (-1 : ℝ) 1 × J => κ x.1 x.2 := hκ.continuous
      have cl : ∀ ε, ε = 1 ∨ ε = -1 → IsClosedMap (π ε) := by
        intro ε he D hD
        have ee : ε * ε = 1 := by rcases he with rfl | rfl <;> norm_num
        -- The same piece with the coordinate in `[-1, 1]`.
        let E : Set ((Icc (-1 : ℝ) 1 × J) × ℝ) := {x | 0 ≤ ε * x.1.1 ∧ 0 ≤ x.2 ∧ x.2 ≤ m (κ x.1.1 x.1.2)}
        have hE : IsClosed E := by
          refine IsClosed.inter ?_ (IsClosed.inter ?_ ?_)
          · exact isClosed_le continuous_const
              (continuous_const.mul (continuous_subtype_val.comp (continuous_fst.comp continuous_fst)))
          · exact isClosed_le continuous_const continuous_snd
          · exact isClosed_le continuous_snd (cm.comp (cκ'.comp continuous_fst))
        have m1 : ∀ x : E, ((0 ≤ ε * (x.1.1.1 : ℝ) ∧ ε * (x.1.1.1 : ℝ) ≤ 1) ∧ 0 ≤ x.1.2 ∧
            x.1.2 ≤ m (κ (ε * (ε * (x.1.1.1 : ℝ))) x.1.1.2)) := fun x => by
          have h1 := x.1.1.1.2.1; have h2 := x.1.1.1.2.2
          rw [← mul_assoc, ee, one_mul]
          exact ⟨⟨x.2.1, by rcases he with rfl | rfl <;> linarith⟩, x.2.2⟩
        let j : E → P ε := fun x => ⟨((ε * (x.1.1.1 : ℝ), x.1.1.2), x.1.2), m1 x⟩
        have cj : Continuous j := by
          refine Continuous.subtype_mk (((continuous_const.mul (continuous_subtype_val.comp (continuous_fst.comp
            (continuous_fst.comp continuous_subtype_val)))).prodMk
            (continuous_snd.comp (continuous_fst.comp continuous_subtype_val))).prodMk
            (continuous_snd.comp continuous_subtype_val)) _
        have h1 := (hκ.isProperMap.prodMap (isProperMap_id (X := ℝ))).isClosedMap _
          (hE.isClosedEmbedding_subtypeVal.isClosedMap _ (hD.preimage cj))
        convert h1.preimage (continuous_subtype_val (p := fun x : Z × ℝ => 0 ≤ x.2 ∧ x.2 ≤ m x.1)) using 1
        ext x
        constructor
        · rintro ⟨y, hy, rfl⟩
          have e : ε * (ε * y.1.1.1) = y.1.1.1 := by rw [← mul_assoc, ee, one_mul]
          let w : E := ⟨((⟨ε * y.1.1.1, (side he y.2.1.1 y.2.1.2).1⟩, y.1.1.2), y.1.2),
            by change 0 ≤ ε * (ε * y.1.1.1); rw [e]; exact y.2.1.1, y.2.2⟩
          refine ⟨w.1, ⟨w, ?_, rfl⟩, rfl⟩
          have : j w = y := Subtype.ext (Prod.ext (Prod.ext e rfl) rfl)
          change j w ∈ D
          rw [this]; exact hy
        · rintro ⟨_, ⟨y, hy, rfl⟩, e⟩
          refine ⟨j y, hy, Subtype.ext (Eq.trans ?_ e)⟩
          change (κ (ε * (ε * (y.1.1.1 : ℝ))) y.1.1.2, y.1.2) = (κ y.1.1.1 y.1.1.2, y.1.2)
          rw [← mul_assoc, ee, one_mul]
      refine continuous_iff_isClosed.2 fun D hD => ?_
      have : Φ₀ ⁻¹' D = π₀ '' ((fun x => f₀ x.1) ⁻¹' D) ∪
          (π 1 '' ((fun x => f 1 x.1.1.1 x.1.1.2 x.1.2) ⁻¹' D) ∪
          π (-1) '' ((fun x => f (-1) x.1.1.1 x.1.1.2 x.1.2) ⁻¹' D)) := by
        ext x
        constructor
        · intro hx
          rcases hcov x.1.1 with hz | ⟨t, ht, d, e⟩
          · exact .inl ⟨⟨x.1, hz, x.2⟩, by change f₀ x.1 ∈ D; rw [← a1 x hz]; exact hx, rfl⟩
          · rcases le_total 0 t with h | h
            · have e' : κ (1 * t) d = x.1.1 := by rw [one_mul]; exact e
              refine .inr (.inl ⟨⟨((t, d), x.1.2), ⟨h, ht.2⟩, x.2.1, by dsimp only; rw [e']; exact x.2.2⟩, ?_,
                Subtype.ext (Prod.ext e' rfl)⟩)
              change f 1 t d x.1.2 ∈ D
              rw [← a2 x 1 (.inl rfl) t d h ht.2 e']; exact hx
            · have e' : κ (-1 * -t) d = x.1.1 := by rw [neg_one_mul, neg_neg]; exact e
              refine .inr (.inr ⟨⟨((-t, d), x.1.2), ⟨by linarith, by linarith [ht.1]⟩, x.2.1, by
                dsimp only; rw [e']; exact x.2.2⟩, ?_, Subtype.ext (Prod.ext e' rfl)⟩)
              change f (-1) (-t) d x.1.2 ∈ D
              rw [← a2 x (-1) (.inr rfl) (-t) d (by linarith) (by linarith [ht.1]) e']; exact hx
        · rintro (⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩)
          · change Φ₀ _ ∈ D; rw [a1 _ y.2.1]; exact hy
          · change Φ₀ _ ∈ D; rw [a2 _ 1 (.inl rfl) _ _ y.2.1.1 y.2.1.2 rfl]; exact hy
          · change Φ₀ _ ∈ D; rw [a2 _ (-1) (.inr rfl) _ _ y.2.1.1 y.2.1.2 rfl]; exact hy
      rw [this]
      exact (cl₀ _ (hD.preimage cf₀)).union ((cl 1 (.inl rfl) _ (hD.preimage (cf 1 (.inl rfl)))).union
        (cl (-1) (.inr rfl) _ (hD.preimage (cf (-1) (.inr rfl)))))
    have top : ∀ x : Under m, x.1.2 = m x.1.1 → Φ₀ x = g x.1.1 := by
      rintro ⟨⟨z, s⟩, hx⟩ e
      dsimp only at e
      subst e
      rcases hcov z with hz | ⟨t, ht, d, rfl⟩
      · rw [a1 _ hz]; exact f5 z hz
      · rcases le_total 0 t with h | h
        · have := f6 1 (.inl rfl) t d h ht.2
          rw [one_mul] at this
          rw [a2 _ 1 (.inl rfl) t d h ht.2 (by rw [one_mul])]; exact this
        · have := f6 (-1) (.inr rfl) (-t) d (by linarith) (by linarith [ht.1])
          rw [neg_one_mul, neg_neg] at this
          rw [a2 _ (-1) (.inr rfl) (-t) d (by linarith) (by linarith [ht.1]) (by rw [neg_one_mul, neg_neg])]
          exact this
    have bot : ∀ x y : Under m, r₀ x.1.1 y.1.1 → x.1.2 = 0 → y.1.2 = 0 → Φ₀ x = Φ₀ y := by
      rintro ⟨⟨z, s⟩, hx⟩ ⟨⟨z', s'⟩, hy⟩ e e1 e2
      dsimp only at e e1 e2
      subst e1 e2
      rcases hr' _ _ e with ⟨h1, h2⟩ | ⟨t, ht, d, rfl, rfl⟩
      · rw [a1 _ h1, a1 _ h2]; exact f4 z h1 z' h2 e
      · rcases le_total 0 t with h | h
        · rw [a2 _ 1 (.inl rfl) t d h ht.2 (by rw [one_mul]),
            a2 _ (-1) (.inr rfl) t d h ht.2 (by rw [neg_one_mul])]
          exact f3 t d h ht.2
        · rw [a2 _ (-1) (.inr rfl) (-t) d (by linarith) (by linarith [ht.1]) (by rw [neg_one_mul, neg_neg]),
            a2 _ 1 (.inl rfl) (-t) d (by linarith) (by linarith [ht.1]) (by rw [one_mul])]
          exact (f3 _ d (by linarith) (by linarith [ht.1])).symm
    refine ⟨Quot.lift Φ₀ ?_, continuous_quot_lift _ cΦ, fun x hx h => a1 ⟨x, hx⟩ h,
      fun ε he t d s h1 h2 hx => a2 ⟨_, hx⟩ ε he t d h1 h2 rfl⟩
    rintro x y (⟨e, e1, e2⟩ | ⟨e, e1, e2⟩)
    · exact bot x y e e1 e2
    · rw [top x e1, top y e2]; exact f7 _ _ e
  have cκ' : Continuous fun x : Icc (-1 : ℝ) 1 × J => κ x.1 x.2 := hκ.continuous
  have cqq : ∀ (m : Z → ℝ) (q : Z × ℝ → Folded m r₀ r₁), (∀ x hx, q x = Quot.mk _ ⟨x, hx⟩) →
      Continuous fun x : Under m => q x.1 := by
    intro m q hq
    rw [show (fun x : Under m => q x.1) = Quot.mk _ from funext fun x => hq _ x.2]
    exact continuous_quot_mk
  have cκ₂ : ∀ {Y : Type _} [TopologicalSpace Y] {ε : ℝ}, (ε = 1 ∨ ε = -1) → ∀ (t : Y → ℝ) (d : Y → J), Continuous t → Continuous d → (∀ y, 0 ≤ t y ∧ t y ≤ 1) →
      Continuous fun y => κ (ε * t y) (d y) := by
    intro Y _ ε he t d ct cd ht
    exact cκ'.comp (((continuous_const.mul ct).subtype_mk fun y => (side he (ht y).1 (ht y).2).1).prodMk cd)
  have hκX : ∀ {ε x : ℝ} (d : J), (ε = 1 ∨ ε = -1) → 0 ≤ x → x ≤ 1 →
      0 < c (κ (ε * x) d) ∧ h (κ (ε * x) d) = x * c (κ (ε * x) d) := fun d he h1 h2 =>
    ⟨cκ _ (side he h1 h2).1 d, by rw [hhκ _ (side he h1 h2).1, (side he h1 h2).2]⟩
  -- The first map.
  have rA : ∀ {t v : ℝ} {ε : ℝ} (d : J), (ε = 1 ∨ ε = -1) → 0 ≤ t → t ≤ 1 → 0 ≤ v → v ≤ 1 →
      0 ≤ v * t * c (κ (ε * X t v) d) ∧ v * t * c (κ (ε * X t v) d) ≤ h (κ (ε * X t v) d) := by
    intro t v ε d he h1 h2 h3 h4
    obtain ⟨x0, x1, x2⟩ := hX h1 h2 h3 h4
    rw [(hκX d he x0 x1).2]
    exact ⟨mul_nonneg (mul_nonneg h3 h1) (c0 _), mul_le_mul_of_nonneg_right x2 (c0 _)⟩
  have X1 : ∀ v, X 1 v = 1 := fun v => by simp only [X]; ring
  have Xt : ∀ t, X t 1 = t := fun v => by simp only [X]; ring
  have dv : ∀ {s c : ℝ}, 0 < c → 0 ≤ s → s ≤ c → 0 ≤ s / c ∧ s / c ≤ 1 := fun a b e =>
    ⟨div_nonneg b a.le, (div_le_one a).2 e⟩
  obtain ⟨Ψ, cΨ, Ψ1, Ψ2⟩ := desc c cc q (fun ε t d s => A ε t d (s / c (κ (ε * t) d))) (fun z => q (z, h z))
    ((cqq h q hq).comp (continuous_subtype_val.subtype_mk fun x => ⟨x.2.2.1, by rw [hhC _ x.2.1]; exact x.2.2.2⟩))
    (by
      intro ε he
      have ct : Continuous fun x : {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧ 0 ≤ x.2 ∧
          x.2 ≤ c (κ (ε * x.1.1) x.1.2)} => x.1.1.1 :=
        continuous_fst.comp (continuous_fst.comp continuous_subtype_val)
      have cd : Continuous fun x : {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧ 0 ≤ x.2 ∧
          x.2 ≤ c (κ (ε * x.1.1) x.1.2)} => x.1.1.2 :=
        continuous_snd.comp (continuous_fst.comp continuous_subtype_val)
      have cv : Continuous fun x : {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧ 0 ≤ x.2 ∧
          x.2 ≤ c (κ (ε * x.1.1) x.1.2)} => x.1.2 / c (κ (ε * x.1.1.1) x.1.1.2) :=
        (continuous_snd.comp continuous_subtype_val).div₀ (cc.comp (cκ₂ he _ _ ct cd fun x => x.2.1))
          fun x => (hκX _ he x.2.1.1 x.2.1.2).1.ne'
      have v01 := fun x : {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧ 0 ≤ x.2 ∧
          x.2 ≤ c (κ (ε * x.1.1) x.1.2)} => dv (hκX x.1.1.2 he x.2.1.1 x.2.1.2).1 x.2.2.1 x.2.2.2
      have cX := ct.add (((continuous_const (y := (1 : ℝ))).sub cv |>.mul
        ((continuous_const (y := (1 : ℝ))).sub ct)).div_const 2)
      have ck := cκ₂ he _ _ cX cd fun x => ⟨(hX x.2.1.1 x.2.1.2 (v01 x).1 (v01 x).2).1,
        (hX x.2.1.1 x.2.1.2 (v01 x).1 (v01 x).2).2.1⟩
      exact (cqq h q hq).comp ((ck.prodMk ((cv.mul ct).mul (cc.comp ck))).subtype_mk fun x =>
        rA _ he x.2.1.1 x.2.1.2 (v01 x).1 (v01 x).2))
    (by
      intro ε he d s _ _ _
      change q (κ (ε * X 1 _) d, _ * 1 * c (κ (ε * X 1 _) d)) = _
      rw [X1, mul_one (s / c (κ (ε * 1) d)), div_mul_cancel₀ _ (hκX d he zero_le_one le_rfl).1.ne'])
    (by
      intro d s hs0 hs1
      have p0 : 0 < c (κ 0 d) := cκ _ ⟨by norm_num, by norm_num⟩ d
      obtain ⟨v0, v1⟩ := dv p0 hs0 hs1
      obtain ⟨x0, x1, _⟩ := hX le_rfl zero_le_one v0 v1
      change q (κ (1 * X 0 (s / c (κ (1 * 0) d))) d, _ * 0 * _) =
        q (κ (-1 * X 0 (s / c (κ (-1 * 0) d))) d, _ * 0 * _)
      rw [mul_zero, mul_zero, mul_zero, mul_zero, zero_mul, zero_mul]
      exact (bq d (.inl rfl) (.inr rfl) x0 x1).1)
    (by
      intro t d h1 h2
      obtain ⟨x0, x1, _⟩ := hX h1 h2 le_rfl zero_le_one
      change q (κ (1 * X t (0 / _)) d, 0 / _ * t * _) = q (κ (-1 * X t (0 / _)) d, 0 / _ * t * _)
      rw [zero_div, zero_div, zero_mul, zero_mul, zero_mul]
      exact (bq d (.inl rfl) (.inr rfl) x0 x1).1)
    (by
      intro z _ z' _ e
      rw [hq _ ⟨le_rfl, h0 _⟩, hq _ ⟨le_rfl, h0 _⟩]
      exact Quot.sound (.inl ⟨e, rfl, rfl⟩))
    (fun z hz => by dsimp only; rw [hhC z hz])
    (by
      intro ε he t d h1 h2
      obtain ⟨p0, p1⟩ := hκX d he h1 h2
      change q (κ (ε * X t (_ / _)) d, _ / _ * t * c (κ (ε * X t (_ / _)) d)) = _
      dsimp only
      rw [div_self p0.ne', Xt, one_mul, p1])
    (by
      intro z z' e
      dsimp only
      rw [hq _ ⟨h0 _, le_rfl⟩, hq _ ⟨h0 _, le_rfl⟩]
      exact Quot.sound (.inr ⟨e, rfl, rfl⟩))
  -- The second map.
  have rB : ∀ {x w : ℝ} {ε : ℝ} (d : J), (ε = 1 ∨ ε = -1) → 0 ≤ w → w ≤ x → x ≤ 1 →
      0 ≤ V x w * c (κ (ε * T x w) d) ∧ V x w * c (κ (ε * T x w) d) ≤ c (κ (ε * T x w) d) := by
    intro x w ε d he h1 h2 h3
    obtain ⟨_, _, v0, v1, _⟩ := hTV h1 h2 h3
    exact ⟨mul_nonneg v0 (c0 _), mul_le_of_le_one_left (c0 _) v1⟩
  have T1 : ∀ {w}, 0 ≤ w → T 1 w = 1 ∧ V 1 w = w := fun {w} hw => by
    have := hXT zero_le_one hw
    rwa [X1, mul_one] at this
  have Tx : ∀ {x}, 0 ≤ x → T x x = x ∧ V x x = 1 := fun {w} hw => by
    have := hXT hw zero_le_one
    rwa [Xt, one_mul] at this
  have dw : ∀ {s c x : ℝ}, 0 < c → 0 ≤ s → s ≤ x * c → 0 ≤ s / c ∧ s / c ≤ x := fun a b e =>
    ⟨div_nonneg b a.le, (div_le_iff₀ a).2 e⟩
  obtain ⟨Θ, cΘ, Θ1, Θ2⟩ := desc h ch p (fun ε t d s => B ε t d (s / c (κ (ε * t) d))) (fun z => p (z, c z))
    ((cqq c p hp).comp (continuous_subtype_val.subtype_mk fun x => ⟨x.2.2.1, by rw [← hhC _ x.2.1]; exact x.2.2.2⟩))
    (by
      intro ε he
      have ct : Continuous fun x : {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧ 0 ≤ x.2 ∧
          x.2 ≤ h (κ (ε * x.1.1) x.1.2)} => x.1.1.1 :=
        continuous_fst.comp (continuous_fst.comp continuous_subtype_val)
      have cd : Continuous fun x : {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧ 0 ≤ x.2 ∧
          x.2 ≤ h (κ (ε * x.1.1) x.1.2)} => x.1.1.2 :=
        continuous_snd.comp (continuous_fst.comp continuous_subtype_val)
      have cw : Continuous fun x : {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧ 0 ≤ x.2 ∧
          x.2 ≤ h (κ (ε * x.1.1) x.1.2)} => x.1.2 / c (κ (ε * x.1.1.1) x.1.1.2) :=
        (continuous_snd.comp continuous_subtype_val).div₀ (cc.comp (cκ₂ he _ _ ct cd fun x => x.2.1))
          fun x => (hκX _ he x.2.1.1 x.2.1.2).1.ne'
      have w01 := fun x : {x : (ℝ × J) × ℝ // (0 ≤ x.1.1 ∧ x.1.1 ≤ 1) ∧ 0 ≤ x.2 ∧
          x.2 ≤ h (κ (ε * x.1.1) x.1.2)} => dw (hκX x.1.1.2 he x.2.1.1 x.2.1.2).1 x.2.2.1
            (by rw [← (hκX x.1.1.2 he x.2.1.1 x.2.1.2).2]; exact x.2.2.2)
      have cu := (((continuous_const (y := (2 : ℝ))).mul ct).sub (continuous_const (y := (1 : ℝ)))).sub cw
      have cr := ((cu.pow 2).add ((continuous_const (y := (4 : ℝ))).mul cw)).sqrt
      have cT := (cu.add cr).div_const 2
      have cV := (cu.neg.add cr).div_const 2
      have b := fun x => hTV (w01 x).1 (w01 x).2 x.2.1.2
      have ck := cκ₂ he _ _ cT cd fun x => ⟨(b x).1, (b x).2.1⟩
      exact (cqq c p hp).comp ((ck.prodMk (cV.mul (cc.comp ck))).subtype_mk fun x =>
        rB _ he (w01 x).1 (w01 x).2 x.2.1.2))
    (by
      intro ε he d s hs0 _ _
      obtain ⟨p0, _⟩ := hκX d he zero_le_one le_rfl
      obtain ⟨e1, e2⟩ := T1 (div_nonneg hs0 p0.le)
      change p (κ (ε * T 1 _) d, V 1 _ * c (κ (ε * T 1 _) d)) = _
      rw [e1, e2, div_mul_cancel₀ _ p0.ne'])
    (by
      intro d s hs0 hs1
      have hs : s = 0 := le_antisymm (by
        rw [hhκ 0 ⟨by norm_num, by norm_num⟩, abs_zero, zero_mul] at hs1; exact hs1) hs0
      obtain ⟨e1, _⟩ := Tx le_rfl
      change p (κ (1 * T 0 (s / _)) d, V 0 (s / _) * c (κ (1 * T 0 (s / _)) d)) =
        p (κ (-1 * T 0 (s / _)) d, V 0 (s / _) * c (κ (-1 * T 0 (s / _)) d))
      rw [hs, zero_div, zero_div, e1, mul_zero, mul_zero])
    (by
      intro t d h1 h2
      obtain ⟨t0, t1, _, _, _, e⟩ := hTV le_rfl h1 h2
      change p (κ (1 * T t (0 / _)) d, V t (0 / _) * c (κ (1 * T t (0 / _)) d)) =
        p (κ (-1 * T t (0 / _)) d, V t (0 / _) * c (κ (-1 * T t (0 / _)) d))
      rw [zero_div, zero_div]
      rcases mul_eq_zero.1 e with e | e
      · rw [e, zero_mul, zero_mul]
        exact (bq d (.inl rfl) (.inr rfl) t0 t1).2
      · rw [e, mul_zero, mul_zero])
    (by
      intro z _ z' _ e
      rw [hp _ ⟨le_rfl, c0 _⟩, hp _ ⟨le_rfl, c0 _⟩]
      exact Quot.sound (.inl ⟨e, rfl, rfl⟩))
    (fun z hz => by dsimp only; rw [hhC z hz])
    (by
      intro ε he t d h1 h2
      obtain ⟨p0, p1⟩ := hκX d he h1 h2
      obtain ⟨e1, e2⟩ := Tx h1
      change p (κ (ε * T t (_ / _)) d, V t (_ / _) * c (κ (ε * T t (_ / _)) d)) = _
      rw [p1, mul_div_cancel_right₀ _ p0.ne', e1, e2, one_mul])
    (by
      intro z z' e
      dsimp only
      rw [hp _ ⟨c0 _, le_rfl⟩, hp _ ⟨c0 _, le_rfl⟩]
      exact Quot.sound (.inr ⟨e, rfl, rfl⟩))
  have sgn : ∀ {t : ℝ}, t ∈ Icc (-1 : ℝ) 1 → ∃ ε u : ℝ, (ε = 1 ∨ ε = -1) ∧ 0 ≤ u ∧ u ≤ 1 ∧ ε * u = t := by
    intro t ht
    rcases le_total 0 t with h | h
    · exact ⟨1, t, .inl rfl, h, ht.2, one_mul t⟩
    · exact ⟨-1, -t, .inr rfl, by linarith, by linarith [ht.1], by ring⟩
  refine ⟨⟨Ψ, Θ, ?_, ?_⟩, cΨ, cΘ⟩
  · rintro ⟨⟨⟨z, s⟩, hx⟩⟩
    rcases hcov z with hz | ⟨t, ht, d, rfl⟩
    · refine (congrArg Θ (Ψ1 _ hx hz)).trans ?_
      have hx' : 0 ≤ s ∧ s ≤ h z := by rw [hhC z hz]; exact hx
      rw [hq _ hx']
      exact (Θ1 _ hx' hz).trans (hp _ hx)
    · obtain ⟨ε, t, he, h1, h2, rfl⟩ := sgn ht
      obtain ⟨p0, _⟩ := hκX d he h1 h2
      obtain ⟨v0, v1⟩ := dv p0 hx.1 hx.2
      obtain ⟨x0, x1, _⟩ := hX h1 h2 v0 v1
      have r := rA d he h1 h2 v0 v1
      refine (congrArg Θ ((Ψ2 ε he t d s h1 h2 hx).trans (hq _ r))).trans ((Θ2 ε he _ d _ x0 x1 r).trans ?_)
      change p (κ (ε * T (X t _) (_ / _)) d, V (X t _) (_ / _) * c (κ (ε * T (X t _) (_ / _)) d)) = _
      rw [mul_div_cancel_right₀ _ (hκX d he x0 x1).1.ne', (hXT h1 v0).1, (hXT h1 v0).2,
        div_mul_cancel₀ _ p0.ne']
      exact hp _ hx
  · rintro ⟨⟨⟨z, s⟩, hx⟩⟩
    rcases hcov z with hz | ⟨t, ht, d, rfl⟩
    · refine (congrArg Ψ (Θ1 _ hx hz)).trans ?_
      have hx' : 0 ≤ s ∧ s ≤ c z := by rw [← hhC z hz]; exact hx
      rw [hp _ hx']
      exact (Ψ1 _ hx' hz).trans (hq _ hx)
    · obtain ⟨ε, t, he, h1, h2, rfl⟩ := sgn ht
      obtain ⟨p0, p1⟩ := hκX d he h1 h2
      obtain ⟨w0, w1⟩ := dw p0 hx.1 (by rw [← p1]; exact hx.2)
      obtain ⟨t0, t1, v0, v1, e1, e2⟩ := hTV w0 w1 h2
      have r := rB d he w0 w1 h2
      refine (congrArg Ψ ((Θ2 ε he t d s h1 h2 hx).trans (hp _ r))).trans ((Ψ2 ε he _ d _ t0 t1 r).trans ?_)
      change q (κ (ε * X (T t _) (_ / _)) d, _ / _ * T t _ * c (κ (ε * X (T t _) (_ / _)) d)) = _
      rw [mul_div_cancel_right₀ _ (hκX d he t0 t1).1.ne', e1, e2, div_mul_cancel₀ _ p0.ne']
      exact hq _ hx

end QOU.Core.SimplexGluing
