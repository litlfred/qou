import QOU.Core.Band
import QOU.Transcendental.SimplexGluing.ClosedPieces
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.Linarith

/-!
# SimplexGluing: a map given on a band and on the rest

* `exists_band_map`: `Z` is covered by a closed set `C` and a closed band. A map on a part of `Z × ℝ` can be given
  on `C` and on the two sides of the band.

Archimedean step: T3 `exists_band_map`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **A map given on the band and on the rest.** `V` are the points `(x, j, s)`, `x ≥ 0`, over which the map is
given on the two sides `ε = ± 1` of the band. -/
theorem exists_band_map {Z J Q : Type*} [TopologicalSpace Z] [TopologicalSpace J] [TopologicalSpace Q]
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
      have e := hb ⟨(ε * u, j), band_side he a1 a2 a3⟩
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
      have := hκ.injective ((hb ⟨(ε' * u', j'), band_side he' a1' a2' a3'⟩).symm.trans e)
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

end QOU.Core.SimplexGluing
