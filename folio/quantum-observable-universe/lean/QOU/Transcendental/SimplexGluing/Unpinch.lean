import QOU.Core.FoldedProduct
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# SimplexGluing: a layer next to a fold can be absorbed

`Z` is covered by finitely many closed pieces, and the bottom of a pinched product over `Z` is folded by pairs of
pieces, one in `A` and one not in `A`. Let `g ≥ 0` be a function that is zero on the pieces not in `A`, and
suppose the product has positive height over the partners of the points with `g > 0`.

* `exists_unpinch`: the product of height `h + g` with the same folds is homeomorphic to the one of height `h`.
  Over a point and its partner, the interval of the partner is stretched past the fold.

So a product that is pinched at a point, but not at its partner, can be given a positive height at both.

Archimedean step: T3 `exists_unpinch`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

/-- **A layer next to a fold can be absorbed.** The function `G` is `g` at the partner. -/
theorem exists_unpinch {Z S K : Type*} [TopologicalSpace Z] [TopologicalSpace K] [Finite S]
    {ν : S → K → Z} (hν : ∀ s, IsProperMap (ν s)) (hcov : ∀ z, ∃ s a, ν s a = z)
    {φ : S → S} {τ : S → K → K} (hτ : ∀ s, Continuous (τ s)) (hφ : ∀ s, φ (φ s) = s)
    (hττ : ∀ s a, τ (φ s) (τ s a) = a) {A : S → Prop} (hA : ∀ s, A (φ s) ↔ ¬A s)
    {h g G : Z → ℝ} (ch : Continuous h) (cg : Continuous g) (cG : Continuous G)
    (h0 : ∀ z, 0 ≤ h z) (g0 : ∀ z, 0 ≤ g z)
    (hg : ∀ s a, ¬A s → g (ν s a) = 0) (hG : ∀ s a, ¬A s → G (ν s a) = g (ν (φ s) (τ s a)))
    (hG' : ∀ s a, A s → G (ν s a) = 0) (hpos : ∀ z, 0 < G z → 0 < h z)
    (hone : ∀ s s' a a', ν s a = ν s' a' → 0 < g (ν s a) + G (ν s a) →
      ν (φ s) (τ s a) = ν (φ s') (τ s' a')) (r : Z → Z → Prop) :
    ∃ e : Folded h (foldOf ν φ τ) r ≃ Folded (fun z => h z + g z) (foldOf ν φ τ) r,
      Continuous e ∧ Continuous e.symm := by
  -- The partner of a point.
  have hp : ∀ z, ∃ z', ∀ s a, ν s a = z → 0 < g z + G z → z' = ν (φ s) (τ s a) := fun z => by
    obtain ⟨s, a, rfl⟩ := hcov z
    exact ⟨ν (φ s) (τ s a), fun s' a' e h => (hone s' s a' a e (by rw [e]; exact h)).symm⟩
  choose p hp using hp
  have hAA : ∀ s, ¬A s → A (φ s) := fun s h => (hA s).2 h
  have hAn : ∀ s, A s → ¬A (φ s) := fun s h h' => (hA s).1 h' h
  have G0 : ∀ z, 0 ≤ G z := fun z => by
    obtain ⟨s, a, rfl⟩ := hcov z
    by_cases h : A s
    · exact (hG' s a h).ge
    · rw [hG s a h]; exact g0 _
  have hgG : ∀ s a, A s → G (ν (φ s) (τ s a)) = g (ν s a) := fun s a h => by
    rw [hG _ _ (hAn s h), hφ, hττ]
  -- Where one of `g`, `G` is positive.
  have pG : ∀ z, 0 < G z → g z = 0 ∧ g (p z) = G z ∧ G (p z) = 0 ∧ p (p z) = z ∧ foldOf ν φ τ (p z) z := by
    intro z hz
    obtain ⟨s, a, rfl⟩ := hcov z
    have hs : ¬A s := fun h => hz.ne' (hG' s a h)
    have e : p (ν s a) = ν (φ s) (τ s a) := hp _ s a rfl (by have := g0 (ν s a); linarith)
    have e1 : g (ν (φ s) (τ s a)) = G (ν s a) := (hG s a hs).symm
    rw [e]
    refine ⟨hg s a hs, e1, hG' _ _ (hAA s hs), ?_, ⟨φ s, τ s a, rfl, by rw [hφ, hττ]⟩⟩
    rw [hp _ (φ s) (τ s a) rfl (by rw [e1]; have := G0 (ν (φ s) (τ s a)); linarith), hφ, hττ]
  have pg : ∀ z, 0 < g z → G z = 0 ∧ G (p z) = g z ∧ g (p z) = 0 ∧ p (p z) = z ∧ foldOf ν φ τ (p z) z := by
    intro z hz
    obtain ⟨s, a, rfl⟩ := hcov z
    have hs : A s := by_contra fun h => hz.ne' (hg s a h)
    have e : p (ν s a) = ν (φ s) (τ s a) := hp _ s a rfl (by have := G0 (ν s a); linarith)
    rw [e]
    refine ⟨hG' s a hs, hgG s a hs, hg _ _ (hAn s hs), ?_, ⟨φ s, τ s a, rfl, by rw [hφ, hττ]⟩⟩
    rw [hp _ (φ s) (τ s a) rfl (by rw [hgG s a hs]; have := g0 (ν (φ s) (τ s a)); linarith), hφ, hττ]
  -- The points of the two folded products.
  let k : Z → ℝ := fun z => h z + g z
  have k0 : ∀ z, 0 ≤ k z := fun z => add_nonneg (h0 z) (g0 z)
  have mk : ∀ (h : Z → ℝ), (∀ z, 0 ≤ h z) → ∃ q : Z × ℝ → Folded h (foldOf ν φ τ) r,
      ∀ x hx, q x = Quot.mk _ ⟨x, hx⟩ := fun h h0 => by
    have : ∀ x : Z × ℝ, ∃ y : Folded h (foldOf ν φ τ) r, ∀ hx, y = Quot.mk _ ⟨x, hx⟩ := fun x => by
      by_cases hx : 0 ≤ x.2 ∧ x.2 ≤ h x.1
      · exact ⟨Quot.mk _ ⟨x, hx⟩, fun _ => rfl⟩
      · exact ⟨Quot.mk _ ⟨(x.1, 0), le_rfl, h0 _⟩, fun h => absurd h hx⟩
    choose q hq using this
    exact ⟨q, hq⟩
  obtain ⟨q₁, hq₁⟩ := mk h h0
  obtain ⟨q₂, hq₂⟩ := mk k k0
  have b₁ : ∀ z z', foldOf ν φ τ z z' → q₁ (z, 0) = q₁ (z', 0) := fun z z' e => by
    rw [hq₁ _ ⟨le_rfl, h0 _⟩, hq₁ _ ⟨le_rfl, h0 _⟩]; exact Quot.sound (.inl ⟨e, rfl, rfl⟩)
  have b₂ : ∀ z z', foldOf ν φ τ z z' → q₂ (z, 0) = q₂ (z', 0) := fun z z' e => by
    rw [hq₂ _ ⟨le_rfl, k0 _⟩, hq₂ _ ⟨le_rfl, k0 _⟩]; exact Quot.sound (.inl ⟨e, rfl, rfl⟩)
  -- The two maps.
  let c : Z × ℝ → ℝ := fun x => x.2 - G x.1 * (h x.1 - x.2) / h x.1
  let F : Z × ℝ → Folded k (foldOf ν φ τ) r := fun x =>
    if 0 ≤ c x then q₂ (x.1, g x.1 + c x) else q₂ (p x.1, -c x)
  let F' : Z × ℝ → Folded h (foldOf ν φ τ) r := fun x =>
    if g x.1 ≤ x.2 then q₁ (x.1, (x.2 - g x.1 + G x.1) * h x.1 / (h x.1 + G x.1))
    else q₁ (p x.1, (g x.1 - x.2) * h (p x.1) / (h (p x.1) + g x.1))
  have c0 : ∀ x : Z × ℝ, G x.1 = 0 → c x = x.2 := fun x e => by
    change x.2 - G x.1 * (h x.1 - x.2) / h x.1 = _; rw [e]; ring
  have cc : ∀ x : Z × ℝ, 0 < h x.1 → c x = (x.2 * (h x.1 + G x.1)) / h x.1 - G x.1 := fun x e => by
    change x.2 - G x.1 * (h x.1 - x.2) / h x.1 = _; field_simp; ring
  have hc : ∀ x : Z × ℝ, 0 ≤ x.2 ∧ x.2 ≤ h x.1 → -G x.1 ≤ c x ∧ c x ≤ x.2 := fun x hx => by
    rcases (G0 x.1).eq_or_lt with e | e
    · rw [c0 x e.symm, ← e, neg_zero]; exact ⟨hx.1, le_rfl⟩
    · have hh := hpos _ e
      constructor
      · rw [cc x hh]
        have : 0 ≤ x.2 * (h x.1 + G x.1) / h x.1 :=
          div_nonneg (mul_nonneg hx.1 (by linarith)) hh.le
        linarith
      · have : 0 ≤ G x.1 * (h x.1 - x.2) / h x.1 :=
          div_nonneg (mul_nonneg e.le (by linarith [hx.2])) hh.le
        change x.2 - _ ≤ _; linarith
  have v1 : ∀ x : Z × ℝ, 0 ≤ x.2 ∧ x.2 ≤ h x.1 → 0 ≤ c x → 0 ≤ g x.1 + c x ∧ g x.1 + c x ≤ k x.1 :=
    fun x hx h' => ⟨add_nonneg (g0 _) h', by
      have := (hc x hx).2; have := hx.2; change _ ≤ h x.1 + g x.1; linarith⟩
  have neg : ∀ x : Z × ℝ, 0 ≤ x.2 ∧ x.2 ≤ h x.1 → c x < 0 → 0 < G x.1 := fun x hx h' => by
    have := (hc x hx).1; linarith
  -- The bottom.
  have hF0 : ∀ s a, ¬A s → F (ν s a, 0) = F (ν (φ s) (τ s a), 0) := by
    intro s a hs
    have e2 : c (ν (φ s) (τ s a), 0) = 0 := c0 _ (hG' _ _ (hAA s hs))
    have r2 : F (ν (φ s) (τ s a), 0) = q₂ (ν (φ s) (τ s a), G (ν s a)) := by
      change (if 0 ≤ c (ν (φ s) (τ s a), 0) then q₂ (_, g (ν (φ s) (τ s a)) + c _) else _) = _
      rw [if_pos e2.ge, e2, add_zero, ← hG s a hs]
    rw [r2]
    rcases (G0 (ν s a)).eq_or_lt with e | e
    · have e1 : c (ν s a, 0) = 0 := c0 _ e.symm
      change (if 0 ≤ c (ν s a, 0) then q₂ (_, g (ν s a) + c _) else _) = _
      rw [if_pos e1.ge, e1, hg s a hs, add_zero, ← e]
      exact b₂ _ _ ⟨s, a, rfl, rfl⟩
    · have e1 : c (ν s a, 0) = -G (ν s a) := by
        rw [cc _ (hpos _ e)]; simp
      change (if 0 ≤ c (ν s a, 0) then _ else q₂ (p (ν s a), -c _)) = _
      rw [if_neg (by rw [e1]; linarith), e1, neg_neg,
        hp _ s a rfl (by have := g0 (ν s a); linarith)]
  have hF0' : ∀ z z', foldOf ν φ τ z z' → F (z, 0) = F (z', 0) := by
    rintro z z' ⟨s, a, rfl, rfl⟩
    by_cases hs : A s
    · have := hF0 (φ s) (τ s a) (hAn s hs)
      rw [hφ, hττ] at this
      exact this.symm
    · exact hF0 s a hs
  have hF1 : ∀ z, F (z, h z) = q₂ (z, k z) := fun z => by
    have e : c (z, h z) = h z := by
      change h z - G z * (h z - h z) / h z = h z; rw [sub_self, mul_zero, zero_div, sub_zero]
    change (if 0 ≤ c (z, h z) then q₂ (z, g z + c _) else _) = _
    rw [if_pos (by rw [e]; exact h0 z), e, add_comm]
  have hF0'' : ∀ s a, ¬A s → F' (ν s a, 0) = F' (ν (φ s) (τ s a), 0) := by
    intro s a hs
    have l : F' (ν s a, 0) = q₁ (ν s a, G (ν s a) * h (ν s a) / (h (ν s a) + G (ν s a))) := by
      change (if g (ν s a) ≤ 0 then q₁ (_, (0 - g (ν s a) + G (ν s a)) * _ / _) else _) = _
      rw [if_pos (hg s a hs).le, hg s a hs, sub_zero, zero_add]
    have e2 := hG' _ (τ s a) (hAA s hs)
    have e3 := hG s a hs
    rw [l]
    rcases (G0 (ν s a)).eq_or_lt with e | e
    · change _ = if g (ν (φ s) (τ s a)) ≤ 0 then q₁ (_, (0 - g (ν (φ s) (τ s a)) + G (ν (φ s) (τ s a))) *
        _ / _) else _
      rw [← e3, ← e, if_pos le_rfl, e2]
      simp only [sub_zero, add_zero, zero_mul, zero_div]
      exact b₁ _ _ ⟨s, a, rfl, rfl⟩
    · have hz := pg (ν (φ s) (τ s a)) (by rw [← e3]; exact e)
      have e4 : p (ν (φ s) (τ s a)) = ν s a := by
        rw [hp _ (φ s) (τ s a) rfl (by rw [← e3, e2]; linarith), hφ, hττ]
      change _ = if g (ν (φ s) (τ s a)) ≤ 0 then _ else q₁ (p (ν (φ s) (τ s a)),
        (g (ν (φ s) (τ s a)) - 0) * h (p (ν (φ s) (τ s a))) / (h (p (ν (φ s) (τ s a))) + _))
      rw [if_neg (by rw [← e3]; linarith), e4, ← e3, sub_zero]
  have hF1' : ∀ z, F' (z, k z) = q₁ (z, h z) := fun z => by
    have e : (k z - g z + G z) * h z / (h z + G z) = h z := by
      rw [show k z - g z + G z = h z + G z by change h z + g z - g z + G z = _; ring]
      rcases (h0 z).eq_or_lt with e | e
      · rw [← e]; simp
      · have := G0 z
        rw [mul_comm]
        exact mul_div_cancel_right₀ _ (by linarith)
    change (if g z ≤ k z then q₁ (z, (k z - g z + G z) * h z / (h z + G z)) else _) = _
    rw [if_pos (by have := h0 z; change g z ≤ h z + g z; linarith), e]
  -- They are inverse to each other.
  have inv1 : ∀ x : Z × ℝ, 0 ≤ x.2 ∧ x.2 ≤ h x.1 → ∃ y : Under k, F x = Quot.mk _ y ∧ F' y.1 = q₁ x := by
    rintro ⟨z, t⟩ ⟨ht0, hth⟩
    by_cases hx : 0 ≤ c (z, t)
    · refine ⟨⟨(z, g z + c (z, t)), v1 _ ⟨ht0, hth⟩ hx⟩, (if_pos hx).trans (hq₂ _ _), ?_⟩
      change (if g z ≤ g z + c (z, t) then q₁ (z, (g z + c (z, t) - g z + G z) * h z / (h z + G z)) else _) = _
      rw [if_pos (by linarith)]
      refine congrArg (fun t => q₁ (z, t)) ?_
      rcases (h0 z).eq_or_lt with e | e
      · rw [← e, mul_zero, zero_div]; dsimp only at ht0 hth; linarith
      · have := G0 z
        rw [cc _ e]
        change (g z + (t * (h z + G z) / h z - G z) - g z + G z) * h z / (h z + G z) = t
        have : h z + G z ≠ 0 := by linarith
        field_simp
        ring
    · have hx := not_le.1 hx
      have hz := neg _ ⟨ht0, hth⟩ hx
      have hh := hpos _ hz
      obtain ⟨z1, z2, z3, z4, z5⟩ := pG z hz
      have hb := (hc _ ⟨ht0, hth⟩).1
      change -G z ≤ c (z, t) at hb
      refine ⟨⟨(p z, -c (z, t)), by linarith, by
        change _ ≤ h (p z) + g (p z); have := h0 (p z); rw [z2]; linarith⟩,
        (if_neg (not_le.2 hx)).trans (hq₂ (p z, -c (z, t)) _), ?_⟩
      have ct : c (z, t) + G z = t * (h z + G z) / h z := by rw [cc _ hh]; ring
      rcases ht0.eq_or_lt with e | e
      · dsimp only at e
        have e1 : -c (z, t) = G z := by rw [← e] at ct ⊢; rw [zero_mul, zero_div] at ct; linarith
        change (if g (p z) ≤ -c (z, t) then q₁ (p z, (-c (z, t) - g (p z) + G (p z)) * h (p z) / (h (p z) + G (p z)))
          else q₁ (p (p z), (g (p z) - -c (z, t)) * h (p (p z)) / (h (p (p z)) + g (p z)))) = _
        rw [e1, z2, if_pos le_rfl, z3, sub_self, add_zero, zero_mul, zero_div, ← e]
        exact b₁ _ _ z5
      · have h1 : 0 < c (z, t) + G z := by
          rw [ct]; exact div_pos (mul_pos e (by linarith)) hh
        change (if g (p z) ≤ -c (z, t) then q₁ (p z, (-c (z, t) - g (p z) + G (p z)) * h (p z) /
            (h (p z) + G (p z))) else
          q₁ (p (p z), (g (p z) - -c (z, t)) * h (p (p z)) / (h (p (p z)) + g (p z)))) = _
        rw [z2, if_neg (by linarith), z4]
        refine congrArg (fun t => q₁ (z, t)) ?_
        rw [sub_neg_eq_add, add_comm (G z), ct]
        have : h z + G z ≠ 0 := by linarith
        field_simp
  have inv2 : ∀ x : Z × ℝ, 0 ≤ x.2 ∧ x.2 ≤ k x.1 → ∃ y : Under h, F' x = Quot.mk _ y ∧ F y.1 = q₂ x := by
    rintro ⟨z, t⟩ ⟨ht0, hth⟩
    dsimp only at ht0 hth
    change t ≤ h z + g z at hth
    by_cases hx : g z ≤ t
    · have hG0 := G0 z
      have hh0 := h0 z
      have v : 0 ≤ (t - g z + G z) * h z / (h z + G z) ∧ (t - g z + G z) * h z / (h z + G z) ≤ h z := by
        constructor
        · exact div_nonneg (mul_nonneg (by linarith) hh0) (by linarith)
        · refine div_le_of_le_mul₀ (by linarith) hh0 ?_
          rw [mul_comm (h z)]
          exact mul_le_mul_of_nonneg_right (by linarith) hh0
      refine ⟨⟨(z, _), v⟩, (if_pos hx).trans (hq₁ _ v), ?_⟩
      have e1 : c (z, (t - g z + G z) * h z / (h z + G z)) = t - g z := by
        rcases hh0.eq_or_lt with e | e
        · have : G z = 0 := by
            rcases hG0.eq_or_lt with e' | e'
            · exact e'.symm
            · exact absurd (hpos z e') (by linarith)
          rw [c0 _ this]
          change (t - g z + G z) * h z / (h z + G z) = _
          rw [← e, mul_zero, zero_div]; linarith
        · rw [cc _ e]
          change (t - g z + G z) * h z / (h z + G z) * (h z + G z) / h z - G z = _
          have : h z + G z ≠ 0 := by linarith
          field_simp
          ring
      change (if 0 ≤ c (z, _) then q₂ (z, g z + c (z, _)) else _) = _
      rw [e1, if_pos (by linarith), add_sub_cancel]
    · have hx := not_le.1 hx
      have hz : 0 < g z := by linarith
      obtain ⟨z1, z2, z3, z4, z5⟩ := pg z hz
      have hh := hpos (p z) (by rw [z2]; exact hz)
      have v : 0 ≤ (g z - t) * h (p z) / (h (p z) + g z) ∧
          (g z - t) * h (p z) / (h (p z) + g z) ≤ h (p z) := by
        constructor
        · exact div_nonneg (mul_nonneg (by linarith) hh.le) (by linarith)
        · refine div_le_of_le_mul₀ (by linarith) hh.le ?_
          rw [mul_comm (h (p z))]
          exact mul_le_mul_of_nonneg_right (by linarith) hh.le
      refine ⟨⟨(p z, _), v⟩, (if_neg (not_le.2 hx)).trans (hq₁ _ v), ?_⟩
      have e1 : c (p z, (g z - t) * h (p z) / (h (p z) + g z)) = -t := by
        rw [cc _ hh]
        change (g z - t) * h (p z) / (h (p z) + g z) * (h (p z) + G (p z)) / h (p z) - G (p z) = _
        rw [z2]
        have : h (p z) + g z ≠ 0 := by linarith
        field_simp
        ring
      change (if 0 ≤ c (p z, _) then q₂ (p z, g (p z) + c (p z, _)) else q₂ (p (p z), -c (p z, _))) = _
      rw [e1, z3, z4, neg_neg]
      rcases ht0.eq_or_lt with e | e
      · rw [← e, neg_zero, if_pos le_rfl, add_zero]; exact b₂ _ _ z5
      · rw [if_neg (by linarith)]
  -- The maps between the quotients.
  have eF : ∀ z z' t t', z = z' → t = t' → F (z, t) = F (z', t') := fun _ _ _ _ e e' => by rw [e, e']
  have eF' : ∀ z z' t t', z = z' → t = t' → F' (z, t) = F' (z', t') := fun _ _ _ _ e e' => by rw [e, e']
  let Ψ : Folded h (foldOf ν φ τ) r → Folded k (foldOf ν φ τ) r := Quot.lift (fun x => F x.1) (by
    rintro ⟨⟨z, t⟩, hx⟩ ⟨⟨z', t'⟩, hy⟩ (⟨e, e1, e2⟩ | ⟨e, e1, e2⟩)
    · exact (eF _ _ _ _ rfl e1).trans ((hF0' _ _ e).trans (eF _ _ _ _ rfl e2.symm))
    · refine (eF _ _ _ _ rfl e1).trans (Eq.trans ?_ (eF _ _ _ _ rfl e2.symm))
      refine (hF1 _).trans (Eq.trans ?_ (hF1 _).symm)
      rw [hq₂ _ ⟨k0 _, le_rfl⟩, hq₂ _ ⟨k0 _, le_rfl⟩]
      exact Quot.sound (.inr ⟨e, rfl, rfl⟩))
  let Θ : Folded k (foldOf ν φ τ) r → Folded h (foldOf ν φ τ) r := Quot.lift (fun x => F' x.1) (by
    rintro ⟨⟨z, t⟩, hx⟩ ⟨⟨z', t'⟩, hy⟩ (⟨e, e1, e2⟩ | ⟨e, e1, e2⟩)
    · refine (eF' _ _ _ _ rfl e1).trans (Eq.trans ?_ (eF' _ _ _ _ rfl e2.symm))
      obtain ⟨s, a, e3, e4⟩ := e
      dsimp only at e3 e4
      rw [e3, e4]
      by_cases hs : A s
      · have := hF0'' (φ s) (τ s a) (hAn s hs)
        rw [hφ, hττ] at this
        exact this.symm
      · exact hF0'' s a hs
    · refine (eF' _ _ _ _ rfl e1).trans (Eq.trans ?_ (eF' _ _ _ _ rfl e2.symm))
      refine (hF1' _).trans (Eq.trans ?_ (hF1' _).symm)
      rw [hq₁ _ ⟨h0 _, le_rfl⟩, hq₁ _ ⟨h0 _, le_rfl⟩]
      exact Quot.sound (.inr ⟨e, rfl, rfl⟩))
  -- Continuity can be checked on the pieces.
  have cover : ∀ (m : Z → ℝ), Continuous m → ∀ {Q : Type _} [TopologicalSpace Q] (f : Under m → Q),
      (∀ s, Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ m (ν s y.1)} => f ⟨(ν s y.1.1, y.1.2), y.2⟩) →
      Continuous f := by
    intro m cm Q _ f hf
    refine continuous_iff_isClosed.2 fun C hC => ?_
    have : f ⁻¹' C = ⋃ s, (fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ m (ν s y.1)} =>
        (⟨(ν s y.1.1, y.1.2), y.2⟩ : Under m)) '' ((fun y => f ⟨(ν s y.1.1, y.1.2), y.2⟩) ⁻¹' C) := by
      ext ⟨⟨z, t⟩, hx⟩
      constructor
      · intro hz
        obtain ⟨s, a, rfl⟩ := hcov z
        exact mem_iUnion.2 ⟨s, ⟨(a, t), hx⟩, hz, rfl⟩
      · intro hz
        obtain ⟨s, y, hy, e⟩ := mem_iUnion.1 hz
        rw [← e]; exact hy
    rw [this]
    refine isClosed_iUnion_of_finite fun s => ?_
    have hP : IsProperMap (Prod.map (ν s) (id : ℝ → ℝ)) := (hν s).prodMap isProperMap_id
    have cl : IsClosed {y : K × ℝ | 0 ≤ y.2 ∧ y.2 ≤ m (ν s y.1)} :=
      (isClosed_le continuous_const continuous_snd).inter
        (isClosed_le continuous_snd (cm.comp ((hν s).continuous.comp continuous_fst)))
    have h1 := hP.isClosedMap _ (cl.isClosedEmbedding_subtypeVal.isClosedMap _ (hC.preimage (hf s)))
    convert h1.preimage (continuous_subtype_val (p := fun x : Z × ℝ => 0 ≤ x.2 ∧ x.2 ≤ m x.1)) using 1
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.1, ⟨y, hy, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨y, hy, rfl⟩, e⟩
      exact ⟨y, hy, Subtype.ext e⟩
  -- A quotient with a bound that vanishes where the denominator does.
  have quo : ∀ {X : Type _} [TopologicalSpace X] (n d b : X → ℝ), Continuous n → Continuous d → Continuous b →
      (∀ x, 0 ≤ n x / d x) → (∀ x, n x / d x ≤ b x) → (∀ x, d x = 0 → b x = 0) →
      Continuous fun x => n x / d x := by
    intro X _ n d b cn cd cb n0 nb db
    refine continuous_iff_continuousAt.2 fun x => ?_
    by_cases hx : d x = 0
    · have h1 : n x / d x = 0 := le_antisymm ((nb x).trans (db x hx).le) (n0 x)
      change Filter.Tendsto _ _ (𝓝 (n x / d x))
      rw [h1]
      have h2 : Filter.Tendsto b (𝓝 x) (𝓝 0) := by
        rw [← db x hx]; exact cb.continuousAt
      exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h2 n0 nb
    · exact cn.continuousAt.div cd.continuousAt hx
  have cq₁ : ∀ {X : Type _} [TopologicalSpace X] (f : X → Z) (t : X → ℝ), Continuous f → Continuous t →
      (∀ x, 0 ≤ t x ∧ t x ≤ h (f x)) → Continuous fun x => q₁ (f x, t x) := by
    intro X _ f t cf ct v
    have : (fun x => q₁ (f x, t x)) = fun x => Quot.mk _ ⟨(f x, t x), v x⟩ := funext fun x => hq₁ _ (v x)
    rw [this]
    exact continuous_quot_mk.comp ((cf.prodMk ct).subtype_mk _)
  have cq₂ : ∀ {X : Type _} [TopologicalSpace X] (f : X → Z) (t : X → ℝ), Continuous f → Continuous t →
      (∀ x, 0 ≤ t x ∧ t x ≤ k (f x)) → Continuous fun x => q₂ (f x, t x) := by
    intro X _ f t cf ct v
    have : (fun x => q₂ (f x, t x)) = fun x => Quot.mk _ ⟨(f x, t x), v x⟩ := funext fun x => hq₂ _ (v x)
    rw [this]
    exact continuous_quot_mk.comp ((cf.prodMk ct).subtype_mk _)
  have ck : Continuous k := ch.add cg
  have cΨ : Continuous Ψ := by
    refine continuous_quot_lift _ (cover h ch (fun x => F x.1) fun s => ?_)
    have cz : Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ h (ν s y.1)} => ν s y.1.1 :=
      (hν s).continuous.comp (continuous_fst.comp continuous_subtype_val)
    have ct : Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ h (ν s y.1)} => y.1.2 :=
      continuous_snd.comp continuous_subtype_val
    have cz' : Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ h (ν s y.1)} => ν (φ s) (τ s y.1.1) :=
      (hν _).continuous.comp ((hτ s).comp (continuous_fst.comp continuous_subtype_val))
    by_cases hs : A s
    · have : (fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ h (ν s y.1)} => F (ν s y.1.1, y.1.2)) =
          fun y => q₂ (ν s y.1.1, g (ν s y.1.1) + y.1.2) := funext fun y => by
        have e := c0 (ν s y.1.1, y.1.2) (hG' s _ hs)
        change (if 0 ≤ c (ν s y.1.1, y.1.2) then q₂ (_, g (ν s y.1.1) + c _) else _) = _
        rw [e]; exact if_pos y.2.1
      change Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ h (ν s y.1)} => F (ν s y.1.1, y.1.2)
      rw [this]
      exact cq₂ _ _ cz ((cg.comp cz).add ct) fun y => ⟨add_nonneg (g0 _) y.2.1, by
        have := y.2.2; change _ ≤ h _ + g _; linarith⟩
    · have cc' : Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ h (ν s y.1)} => c (ν s y.1.1, y.1.2) := by
        refine ct.sub (quo _ _ (fun y => G (ν s y.1.1)) ((cG.comp cz).mul ((ch.comp cz).sub ct)) (ch.comp cz)
          (cG.comp cz) (fun y => ?_) (fun y => ?_) fun y e => ?_)
        · exact div_nonneg (mul_nonneg (G0 _) (by linarith [y.2.2])) (h0 _)
        · refine div_le_of_le_mul₀ (h0 _) (G0 _) (mul_le_mul_of_nonneg_left ?_ (G0 _))
          linarith [y.2.1]
        · rcases (G0 (ν s y.1.1)).eq_or_lt with e' | e'
          · exact e'.symm
          · exact absurd (hpos _ e') (by dsimp only at e; rw [e]; exact lt_irrefl _)
      have : (fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ h (ν s y.1)} => F (ν s y.1.1, y.1.2)) =
          fun y => if 0 ≤ c (ν s y.1.1, y.1.2) then q₂ (ν s y.1.1, max (c (ν s y.1.1, y.1.2)) 0)
            else q₂ (ν (φ s) (τ s y.1.1), max (-c (ν s y.1.1, y.1.2)) 0) := funext fun y => by
        change (if 0 ≤ c (ν s y.1.1, y.1.2) then q₂ (_, g (ν s y.1.1) + c _) else _) = _
        by_cases hy : 0 ≤ c (ν s y.1.1, y.1.2)
        · rw [if_pos hy, if_pos hy, hg s _ hs, zero_add, max_eq_left hy]
        · have := neg _ y.2 (not_le.1 hy)
          have g1 := g0 (ν s y.1.1)
          rw [if_neg hy, if_neg hy, max_eq_left (by linarith [not_le.1 hy])]
          exact congrArg (fun z => q₂ (z, _)) (hp _ s _ rfl (by dsimp only at this; linarith))
      change Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ h (ν s y.1)} => F (ν s y.1.1, y.1.2)
      rw [this]
      refine Continuous.if_le (cq₂ _ _ cz (cc'.max continuous_const) fun y => ⟨le_max_right _ _, ?_⟩)
        (cq₂ _ _ cz' (cc'.neg.max continuous_const) fun y => ⟨le_max_right _ _, ?_⟩) continuous_const cc'
        fun y e => ?_
      · refine max_le ?_ (k0 _)
        have := (hc (ν s y.1.1, y.1.2) y.2).2; have := y.2.2; have := g0 (ν s y.1.1)
        change _ ≤ h _ + g _; dsimp only at *; linarith
      · refine max_le ?_ (k0 _)
        have := (hc (ν s y.1.1, y.1.2) y.2).1; have := h0 (ν (φ s) (τ s y.1.1))
        change _ ≤ h _ + g _; rw [← hG s _ hs]; dsimp only at *; linarith
      · rw [← e, neg_zero, max_self]; exact b₂ _ _ ⟨s, _, rfl, rfl⟩
  have cΘ : Continuous Θ := by
    refine continuous_quot_lift _ (cover k ck (fun x => F' x.1) fun s => ?_)
    have cz : Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} => ν s y.1.1 :=
      (hν s).continuous.comp (continuous_fst.comp continuous_subtype_val)
    have ct : Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} => y.1.2 :=
      continuous_snd.comp continuous_subtype_val
    have cz' : Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} => ν (φ s) (τ s y.1.1) :=
      (hν _).continuous.comp ((hτ s).comp (continuous_fst.comp continuous_subtype_val))
    -- `u h / (h + w)` for `0 ≤ u ≤ h + w`.
    have frac : ∀ {X : Type _} [TopologicalSpace X] (a v w : X → ℝ), Continuous a → Continuous v →
        Continuous w → (∀ x, 0 ≤ v x) → (∀ x, 0 ≤ w x) → (∀ x, 0 ≤ a x ∧ a x ≤ v x + w x) →
        (Continuous fun x => a x * v x / (v x + w x)) ∧ ∀ x, 0 ≤ a x * v x / (v x + w x) ∧
          a x * v x / (v x + w x) ≤ v x := by
      intro X _ a v w ca cv cw v0 w0 ha
      have hb : ∀ x, 0 ≤ a x * v x / (v x + w x) ∧ a x * v x / (v x + w x) ≤ v x := fun x => by
        have := v0 x; have := w0 x
        refine ⟨div_nonneg (mul_nonneg (ha x).1 (v0 x)) (by linarith), div_le_of_le_mul₀ (by linarith) (v0 x) ?_⟩
        rw [mul_comm (v x)]
        exact mul_le_mul_of_nonneg_right (ha x).2 (v0 x)
      exact ⟨quo _ _ v (ca.mul cv) (cv.add cw) cv (fun x => (hb x).1) (fun x => (hb x).2) fun x e => by
        have := v0 x; have := w0 x; linarith, hb⟩
    by_cases hs : A s
    · obtain ⟨c1, v1⟩ := frac (fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} =>
          max (y.1.2 - g (ν s y.1.1)) 0) (fun y => h (ν s y.1.1)) (fun _ => 0)
        ((ct.sub (cg.comp cz)).max continuous_const) (ch.comp cz) continuous_const (fun _ => h0 _)
        (fun _ => le_rfl) fun y => ⟨le_max_right _ _, max_le (by
          have := y.2.2; change _ ≤ h _ + g _ at this; linarith) (by have := h0 (ν s y.1.1); linarith)⟩
      obtain ⟨c2, v2⟩ := frac (fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} =>
          max (g (ν s y.1.1) - y.1.2) 0) (fun y => h (ν (φ s) (τ s y.1.1))) (fun y => g (ν s y.1.1))
        (((cg.comp cz).sub ct).max continuous_const) (ch.comp cz') (cg.comp cz) (fun _ => h0 _)
        (fun _ => g0 _) fun y => ⟨le_max_right _ _, max_le (by
          have := y.2.1; have := h0 (ν (φ s) (τ s y.1.1)); linarith) (by
          have := h0 (ν (φ s) (τ s y.1.1)); have := g0 (ν s y.1.1); linarith)⟩
      have : (fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} => F' (ν s y.1.1, y.1.2)) =
          fun y => if g (ν s y.1.1) ≤ y.1.2 then
              q₁ (ν s y.1.1, max (y.1.2 - g (ν s y.1.1)) 0 * h (ν s y.1.1) / (h (ν s y.1.1) + 0))
            else q₁ (ν (φ s) (τ s y.1.1), max (g (ν s y.1.1) - y.1.2) 0 * h (ν (φ s) (τ s y.1.1)) /
              (h (ν (φ s) (τ s y.1.1)) + g (ν s y.1.1))) := funext fun y => by
        change (if g (ν s y.1.1) ≤ y.1.2 then q₁ (ν s y.1.1, (y.1.2 - g (ν s y.1.1) + G (ν s y.1.1)) *
          h (ν s y.1.1) / (h (ν s y.1.1) + G (ν s y.1.1))) else q₁ (p (ν s y.1.1), (g (ν s y.1.1) - y.1.2) *
            h (p (ν s y.1.1)) / (h (p (ν s y.1.1)) + g (ν s y.1.1)))) = _
        by_cases hy : g (ν s y.1.1) ≤ y.1.2
        · rw [if_pos hy, if_pos hy, hG' s _ hs, add_zero, max_eq_left (by linarith)]
        · have := not_le.1 hy; have := y.2.1; have := G0 (ν s y.1.1)
          rw [if_neg hy, if_neg hy, max_eq_left (by linarith), hp _ s y.1.1 rfl (by linarith)]
      change Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} => F' (ν s y.1.1, y.1.2)
      rw [this]
      refine Continuous.if_le (cq₁ _ _ cz c1 v1) (cq₁ _ _ cz' c2 v2) (cg.comp cz) ct fun y e => ?_
      rw [e, sub_self, max_self, zero_mul, zero_mul, zero_div, zero_div]
      exact b₁ _ _ ⟨s, _, rfl, rfl⟩
    · have ty : ∀ y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)}, y.1.2 ≤ h (ν s y.1.1) := fun y => by
        have := y.2.2; change _ ≤ h _ + g _ at this; rwa [hg s _ hs, add_zero] at this
      obtain ⟨c1, v1⟩ := frac (fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} =>
          y.1.2 + G (ν s y.1.1)) (fun y => h (ν s y.1.1)) (fun y => G (ν s y.1.1))
        (ct.add (cG.comp cz)) (ch.comp cz) (cG.comp cz) (fun _ => h0 _)
        (fun _ => G0 _) fun y => ⟨add_nonneg y.2.1 (G0 _), by linarith [ty y]⟩
      have : (fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} => F' (ν s y.1.1, y.1.2)) =
          fun y => q₁ (ν s y.1.1, (y.1.2 + G (ν s y.1.1)) * h (ν s y.1.1) /
            (h (ν s y.1.1) + G (ν s y.1.1))) := funext fun y => by
        change (if g (ν s y.1.1) ≤ y.1.2 then q₁ (ν s y.1.1, (y.1.2 - g (ν s y.1.1) + G (ν s y.1.1)) *
          h (ν s y.1.1) / (h (ν s y.1.1) + G (ν s y.1.1))) else _) = _
        rw [hg s _ hs, if_pos y.2.1, sub_zero]
      change Continuous fun y : {y : K × ℝ // 0 ≤ y.2 ∧ y.2 ≤ k (ν s y.1)} => F' (ν s y.1.1, y.1.2)
      rw [this]
      exact cq₁ _ _ cz c1 v1
  refine ⟨⟨Ψ, Θ, fun x => ?_, fun x => ?_⟩, cΨ, cΘ⟩
  · obtain ⟨⟨x, hx⟩, rfl⟩ := Quot.exists_rep x
    obtain ⟨y, e1, e2⟩ := inv1 x hx
    change Θ (F x) = _
    rw [e1]; exact e2.trans (hq₁ x hx)
  · obtain ⟨⟨x, hx⟩, rfl⟩ := Quot.exists_rep x
    obtain ⟨y, e1, e2⟩ := inv2 x hx
    change Ψ (F' x) = _
    rw [e1]; exact e2.trans (hq₂ x hx)

end QOU.Core.SimplexGluing
