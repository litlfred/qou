/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.Host
import Mathlib.Analysis.Convex.Join

set_option autoImplicit false

/-!
# A Δ-replacement of the edge that carries the knotted piece

The host `N'` is the host `N` with the edge `(a, b)` replaced by `(a, c), (c, b)` across an empty
triangle. An arc on the edge `(a, b)` of `N` can be turned onto the edge `(a, c)` of `N'`
(`carries_corner_iff`): cut both edges in the middle, at `m` and `m'`, and let the vertex run from
`m` to `m'` while the arc, which sits between `a` and the vertex, turns with it
(`carries_turn`). The turn is the shear `x ↦ x + θ λ(x - a) (c - b)`, where `λ` is a linear
functional with `λ(b - a) = λ(c - a) = 1`.

With the reverse of a link this covers the edge `(c, b)` too, and with `carries_delta_iff` every
edge of the host. So `Hosts M M₁ N`, that some edge of `N` carries the arc, depends only on the
Δ-equivalence class of `N` (`hosts_iff_of_deltaEquiv`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric PolygonalLink

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## Points of the triangle -/

lemma mem_triangle {a b c x : E} : x ∈ convexHull ℝ {a, b, c} ↔
    ∃ r s : ℝ, 0 ≤ r ∧ 0 ≤ s ∧ r + s ≤ 1 ∧ x = a + r • (b - a) + s • (c - a) := by
  rw [convexHull_insert (by simp), convexHull_pair]
  simp only [mem_convexJoin, mem_singleton_iff, exists_eq_left]
  constructor
  · rintro ⟨y, ⟨u, v, hu, hv, huv, rfl⟩, ⟨k, l, hk, hl, hkl, rfl⟩⟩
    refine ⟨l * u, l * v, by positivity, by positivity, by rw [← mul_add, huv]; linarith, ?_⟩
    obtain rfl : k = 1 - l := by linarith
    obtain rfl : u = 1 - v := by linarith
    module
  · rintro ⟨r, s, hr, hs, hrs, rfl⟩
    rcases eq_or_lt_of_le (add_nonneg hr hs) with h0 | h0
    · obtain rfl : r = 0 := by linarith
      obtain rfl : s = 0 := by linarith
      exact ⟨b, left_mem_segment ℝ _ _, by simpa using left_mem_segment ℝ a b⟩
    · refine ⟨(r / (r + s)) • b + (s / (r + s)) • c,
        ⟨_, _, by positivity, by positivity, by field_simp, rfl⟩,
        ⟨1 - (r + s), r + s, by linarith, h0.le, by ring, ?_⟩⟩
      rw [smul_add, smul_smul, smul_smul, mul_div_cancel₀ _ h0.ne', mul_div_cancel₀ _ h0.ne']
      module

/-- In a Δ-replacement across a flat triangle the new vertex is inside the edge. -/
lemma PolygonalLink.IsDelta.flat {N N' : PolygonalLink ℝ E} {a b c : E} (h : IsDelta N N' a b c)
    {τ : ℝ} (hc : c = lineMap a b τ) : c ∈ openSegment ℝ a b := by
  have hab := h.ab
  have h1 : τ ≠ 0 := fun h0 => h.ca (by rw [hc, h0, lineMap_apply_zero])
  have h2 : τ ≠ 1 := fun h0 => h.cb_ne (by rw [hc, h0, lineMap_apply_one])
  rcases lt_or_gt_of_ne h1 with h3 | h3
  · have : a ∈ segment ℝ a c ∩ segment ℝ c b := by
      refine ⟨left_mem_segment ℝ _ _, ?_⟩
      rw [hc, right_lineMap (by linarith)]
      exact ⟨0, ⟨h3.le, zero_le_one⟩, lineMap_apply_zero _ _⟩
    exact absurd (h.seg this).symm h.ca
  · rcases lt_or_gt_of_ne h2 with h4 | h4
    · exact mem_openSegment_iff_lineMap.2 ⟨τ, ⟨h3, h4⟩, hc.symm⟩
    · have : b ∈ segment ℝ a c ∩ segment ℝ c b := by
        refine ⟨?_, right_mem_segment ℝ _ _⟩
        rw [hc, left_lineMap (by linarith)]
        exact ⟨1, ⟨zero_le_one, h4.le⟩, lineMap_apply_one _ _⟩
      exact absurd (h.seg this).symm h.cb_ne

/-! ## The turn -/

section turn

variable {N N' : PolygonalLink ℝ E} {a b c : E} (lam : E →L[ℝ] ℝ)

/-- The other edges of the host during the turn: those of `N`, then `(vertex, c)` and `(c, b)`. -/
def turnS (N : PolygonalLink ℝ E) (a b c m : E) : Others N a b ⊕ Bool → E :=
  Sum.elim (fun e => e.1.1) fun o => if o then c else m

/-- Their ends. -/
def turnT (N : PolygonalLink ℝ E) (a b c : E) : Others N a b ⊕ Bool → E :=
  Sum.elim (fun e => e.1.2) fun o => if o then b else c

/-- The vertex during the turn. -/
noncomputable def turnV (a b c : E) (θ : ℝ) : E := a + (1 / 2 : ℝ) • (b - a) + (θ / 2) • (c - b)

variable {lam}

lemma lam_cb (hb : lam (b - a) = 1) (hc : lam (c - a) = 1) : lam (c - b) = 0 := by
  have : c - b = (c - a) - (b - a) := by abel
  rw [this, map_sub, hb, hc, sub_self]

lemma lam_turnV (hb : lam (b - a) = 1) (hc : lam (c - a) = 1) (θ : ℝ) :
    lam (turnV a b c θ - a) = 1 / 2 := by
  have : turnV a b c θ - a = (1 / 2 : ℝ) • (b - a) + (θ / 2) • (c - b) := by
    unfold turnV; abel
  rw [this, map_add, map_smul, map_smul, hb, lam_cb hb hc]; simp

/-- The points `a + γ (vertex - a)` lie in the triangle. -/
lemma turn_mem_triangle {θ γ : ℝ} (hθ : θ ∈ Icc (0 : ℝ) 1) (hγ : γ ∈ Icc (0 : ℝ) 1) :
    lineMap a (turnV a b c θ) γ ∈ convexHull ℝ {a, b, c} := by
  refine mem_triangle.2 ⟨γ * ((1 - θ) / 2), γ * (θ / 2), mul_nonneg hγ.1 (by linarith [hθ.2]),
    mul_nonneg hγ.1 (by linarith [hθ.1]), by nlinarith [hγ.1, hγ.2], ?_⟩
  rw [turnV, lineMap_apply_module']; module

/-- A point of the triangle on another edge of the host is where that edge meets `(a, b)`. -/
lemma PolygonalLink.IsDelta.tri_cases (h : IsDelta N N' a b c) {e : E × E}
    (he : e ∈ N.dedges \ {(a, b)}) {x : E} (hx : x ∈ convexHull ℝ {a, b, c})
    (hx' : x ∈ segment ℝ e.1 e.2) : (x = e.2 ∧ x = a) ∨ (x = e.1 ∧ x = b) :=
  dedges_meet he.1 h.mem he.2 hx' (h.tri e he.1 ⟨hx, hx'⟩)

/-- **The host stays an edge system during the turn.** -/
theorem turn_system (h : IsDelta N N' a b c) (hb : lam (b - a) = 1) (hc : lam (c - a) = 1)
    {θ : ℝ} (hθ : θ ∈ Icc (0 : ℝ) 1) :
    EdgeSystem (fun o : Option (Others N a b ⊕ Bool) => o.elim a (turnS N a b c (turnV a b c θ)))
      (fun o => o.elim (turnV a b c θ) (turnT N a b c)) := by
  set m := turnV a b c θ with hm
  have hlm : lam (m - a) = 1 / 2 := lam_turnV hb hc θ
  have L : ∀ x y : E, lam (x - a) ≠ lam (y - a) → x ≠ y := fun x y h e => h (by rw [e])
  have l0 : lam (a - a) = 0 := by simp
  have am : ∀ x ∈ segment ℝ a m, x ∈ convexHull ℝ {a, b, c} ∧ lam (x - a) ≤ 1 / 2 := by
    intro x hx
    obtain ⟨γ, hγ, rfl⟩ := mem_segment_iff_lineMap.1 hx
    refine ⟨turn_mem_triangle hθ hγ, ?_⟩
    have : (lineMap a m γ : E) - a = γ • (m - a) := by rw [lineMap_apply_module']; abel
    rw [this, map_smul, hlm, smul_eq_mul]; linarith [hγ.2]
  have am1 : ∀ x ∈ segment ℝ a m, lam (x - a) = 1 / 2 → x = m := by
    intro x hx e
    obtain ⟨γ, hγ, rfl⟩ := mem_segment_iff_lineMap.1 hx
    have : (lineMap a m γ : E) - a = γ • (m - a) := by rw [lineMap_apply_module']; abel
    rw [this, map_smul, hlm, smul_eq_mul] at e
    obtain rfl : γ = 1 := by linarith
    exact lineMap_apply_one _ _
  have mc : ∀ x ∈ segment ℝ m c, x ∈ convexHull ℝ {a, b, c} ∧ 1 / 2 ≤ lam (x - a) ∧
      (lam (x - a) = 1 / 2 → x = m) ∧ (lam (x - a) = 1 → x = c) := by
    intro x hx
    obtain ⟨γ, hγ, rfl⟩ := mem_segment_iff_lineMap.1 hx
    have e : lam ((lineMap m c γ : E) - a) = 1 / 2 + γ / 2 := by
      have : (lineMap m c γ : E) - a = (1 - γ) • (m - a) + γ • (c - a) := by
        rw [lineMap_apply_module']; module
      rw [this, map_add, map_smul, map_smul, hlm, hc]; simp only [smul_eq_mul]; ring
    refine ⟨(convex_convexHull ℝ _).segment_subset ?_ (subset_convexHull ℝ _ (by simp)) hx, ?_,
      fun h => ?_, fun h => ?_⟩
    · have := turn_mem_triangle (a := a) (b := b) (c := c) hθ (γ := 1) ⟨zero_le_one, le_rfl⟩
      rwa [lineMap_apply_one] at this
    · rw [e]; linarith [hγ.1]
    · obtain rfl : γ = 0 := by rw [e] at h; linarith
      exact lineMap_apply_zero _ _
    · obtain rfl : γ = 1 := by rw [e] at h; linarith
      exact lineMap_apply_one _ _
  have cb : ∀ x ∈ segment ℝ c b, x ∈ convexHull ℝ {a, b, c} ∧ lam (x - a) = 1 := by
    intro x hx
    refine ⟨(convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ (by simp))
      (subset_convexHull ℝ _ (by simp)) hx, ?_⟩
    obtain ⟨γ, hγ, rfl⟩ := mem_segment_iff_lineMap.1 hx
    have : (lineMap c b γ : E) - a = (1 - γ) • (c - a) + γ • (b - a) := by
      rw [lineMap_apply_module']; module
    rw [this, map_add, map_smul, map_smul, hb, hc]; simp
  let s : Option (Others N a b ⊕ Bool) → E := fun o => o.elim a (turnS N a b c m)
  let t : Option (Others N a b ⊕ Bool) → E := fun o => o.elim m (turnT N a b c)
  let R : Option (Others N a b ⊕ Bool) → Option (Others N a b ⊕ Bool) → Prop := fun i j =>
    ∀ x ∈ segment ℝ (s i) (t i), x ∈ segment ℝ (s j) (t j) →
      (x = t i ∧ x = s j) ∨ (x = s i ∧ x = t j)
  have Rs : ∀ {i j}, R i j → R j i := fun h x hx hx' => (h x hx' hx).symm.imp And.symm And.symm
  have r1 : ∀ e f : Others N a b, e ≠ f → R (some (.inl e)) (some (.inl f)) :=
    fun e f hef x hx hx' => dedges_meet e.2.1 f.2.1 (fun h => hef (Subtype.ext h)) hx hx'
  have r2 : ∀ e : Others N a b, R (some (.inl e)) none := fun e x hx hx' => by
    obtain ⟨h1, h2⟩ := am x hx'
    rcases h.tri_cases e.2 h1 hx with g | g
    · exact Or.inl g
    · rw [g.2, hb] at h2; norm_num at h2
  have r3 : ∀ e : Others N a b, R (some (.inl e)) (some (.inr false)) := fun e x hx hx' => by
    obtain ⟨h1, h2, -, h4⟩ := mc x hx'
    rcases h.tri_cases e.2 h1 hx with g | g
    · rw [g.2, l0] at h2; norm_num at h2
    · exact absurd (g.2.symm.trans (h4 (by rw [g.2, hb]))) h.cb_ne.symm
  have r4 : ∀ e : Others N a b, R (some (.inl e)) (some (.inr true)) := fun e x hx hx' => by
    obtain ⟨h1, h2⟩ := cb x hx'
    rcases h.tri_cases e.2 h1 hx with g | g
    · rw [g.2, l0] at h2; norm_num at h2
    · exact Or.inr g
  have r5 : R none (some (.inr false)) := fun x hx hx' => by
    have h1 : lam (x - a) = 1 / 2 := le_antisymm (am x hx).2 (mc x hx').2.1
    exact Or.inl ⟨am1 x hx h1, am1 x hx h1⟩
  have r6 : R none (some (.inr true)) := fun x hx hx' => by
    have := (am x hx).2
    rw [(cb x hx').2] at this; norm_num at this
  have r7 : R (some (.inr false)) (some (.inr true)) := fun x hx hx' => by
    have h1 := (mc x hx).2.2.2 (cb x hx').2
    exact Or.inl ⟨h1, h1⟩
  have HN := hostSystem h.mem
  refine EdgeSystem.of_closed ?_ ?_ ?_ ?_
  · rintro (_ | e | o)
    · have : lam (a - a) ≠ lam (m - a) := by rw [l0, hlm]; norm_num
      exact L _ _ this
    · exact HN.ne (some e)
    · cases o
      · have : lam (m - a) ≠ lam (c - a) := by rw [hlm, hc]; norm_num
        exact L _ _ this
      · exact h.cb_ne
  · rintro (_ | e | o) (_ | f | o') hij
    · exact absurd rfl hij
    · exact Rs (r2 f)
    · cases o'
      · exact r5
      · exact r6
    · exact r2 e
    · exact r1 e f (by simpa using hij)
    · cases o'
      · exact r3 e
      · exact r4 e
    · cases o
      · exact Rs r5
      · exact Rs r6
    · cases o
      · exact Rs (r3 f)
      · exact Rs (r4 f)
    · cases o <;> cases o'
      · exact absurd rfl hij
      · exact r7
      · exact Rs r7
      · exact absurd rfl hij
  · have old : ∀ k : Option (Others N a b), ∃ i, s i = (k.elim a fun e => e.1.1) := by
      rintro (_ | e)
      · exact ⟨none, rfl⟩
      · exact ⟨some (.inl e), rfl⟩
    rintro (_ | e | o)
    · exact ⟨some (.inr false), rfl⟩
    · obtain ⟨k, hk⟩ := HN.ends (some e)
      obtain ⟨i, hi⟩ := old k
      exact ⟨i, hi.trans hk⟩
    · cases o
      · exact ⟨some (.inr true), rfl⟩
      · obtain ⟨k, hk⟩ := HN.ends none
        obtain ⟨i, hi⟩ := old k
        exact ⟨i, hi.trans hk⟩
  · have old : ∀ k : Option (Others N a b), ∃ i, t i = (k.elim b fun e => e.1.2) := by
      rintro (_ | e)
      · exact ⟨some (.inr true), rfl⟩
      · exact ⟨some (.inl e), rfl⟩
    rintro (_ | e | o)
    · obtain ⟨k, hk⟩ := HN.starts none
      obtain ⟨i, hi⟩ := old k
      exact ⟨i, hi.trans hk⟩
    · obtain ⟨k, hk⟩ := HN.starts (some e)
      obtain ⟨i, hi⟩ := old k
      exact ⟨i, hi.trans hk⟩
    · cases o
      · exact ⟨none, rfl⟩
      · exact ⟨some (.inr false), rfl⟩

/-- **The arc turns with the host**, from vertex `turnV θ₀` to vertex `turnV θ₁`. -/
theorem carries_turn {M M₁ : PolygonalLink ℝ E} (h : IsDelta N N' a b c) (hb : lam (b - a) = 1)
    (hc : lam (c - a) = 1) {θ₀ θ₁ : ℝ} (h0 : θ₀ ∈ Icc (0 : ℝ) 1) (h1 : θ₁ ∈ Icc (0 : ℝ) 1)
    {N₀ N₁ : Set (E × E)}
    (e0 : N₀ \ {(a, turnV a b c θ₀)} = edgeSet (turnS N a b c (turnV a b c θ₀)) (turnT N a b c))
    (e1 : N₁ \ {(a, turnV a b c θ₁)} = edgeSet (turnS N a b c (turnV a b c θ₁)) (turnT N a b c))
    (H : Carries M M₁ N₀ a (turnV a b c θ₀) (lineMap a (turnV a b c θ₀) (1 / 2 : ℝ))) :
    Carries M M₁ N₁ a (turnV a b c θ₁) (lineMap a (turnV a b c θ₁) (1 / 2 : ℝ)) := by
  let f : unitInterval → ℝ := fun θ => θ₀ + θ.1 * (θ₁ - θ₀)
  have cf : Continuous f := by fun_prop
  have hf : ∀ θ, f θ ∈ Icc (0 : ℝ) 1 := fun ⟨θ, g0, g1⟩ => by
    constructor
    · show 0 ≤ θ₀ + θ * (θ₁ - θ₀); nlinarith [h0.1, h1.1]
    · show θ₀ + θ * (θ₁ - θ₀) ≤ 1; nlinarith [h0.2, h1.2]
  have f0 : f 0 = θ₀ := by simp [f]
  have f1 : f 1 = θ₁ := by simp [f]
  have cV : Continuous fun θ => turnV a b c (f θ) := by unfold turnV; fun_prop
  let zz : unitInterval → E := fun θ => lineMap a (turnV a b c (f θ)) (1 / 2 : ℝ)
  have czz : Continuous zz := by
    show Continuous fun θ => (lineMap a (turnV a b c (f θ)) : ℝ →ᵃ[ℝ] E) (1 / 2 : ℝ)
    simp only [lineMap_apply_module']; fun_prop
  have hlz : ∀ θ, lam (zz θ - a) = 1 / 4 := fun θ => by
    have : zz θ - a = (1 / 2 : ℝ) • (turnV a b c (f θ) - a) := by
      simp only [zz, lineMap_apply_module']; abel
    rw [this, map_smul, lam_turnV hb hc]; norm_num
  -- the moving edges stay in the part `1/2 ≤ λ` of the triangle
  let Z : Set E := othersCarrier N a b ∪ {x | (1 / 2 : ℝ) ≤ lam (x - a)}
  have hZ : IsClosed Z := (isClosed_othersCarrier N a b).union
    (isClosed_le continuous_const (by fun_prop))
  obtain ⟨δ, hδ, hd⟩ := exists_ball_disjoint (isCompact_range czz) hZ (by
    rw [Set.disjoint_left]
    rintro _ ⟨θ, rfl⟩ (hx | hx)
    · simp only [othersCarrier, mem_iUnion] at hx
      obtain ⟨e, hx⟩ := hx
      rcases h.tri_cases e.2 (turn_mem_triangle (hf θ) ⟨by norm_num, by norm_num⟩) hx with g | g
      · have := hlz θ
        rw [show zz θ = a from g.2] at this; norm_num at this
      · have := hlz θ
        rw [show zz θ = b from g.2, hb] at this; norm_num at this
    · have : (1 / 2 : ℝ) ≤ lam (zz θ - a) := hx
      rw [hlz] at this; norm_num at this)
  have hhalf : Convex ℝ {x : E | (1 / 2 : ℝ) ≤ lam (x - a)} := by
    have : {x : E | (1 / 2 : ℝ) ≤ lam (x - a)} = {x | 1 / 2 + lam a ≤ lam x} := by
      ext x; simp only [mem_setOf_eq, map_sub]; constructor <;> intro h <;> linarith
    rw [this]
    exact convex_halfSpace_ge (lam : E →ₗ[ℝ] ℝ).isLinear _
  let k : unitInterval → ℝ := fun θ => θ.1 * (θ₁ - θ₀)
  have ck : Continuous k := by fun_prop
  have hk : ∀ θ, |k θ| ≤ 1 := fun ⟨θ, g0, g1⟩ => by
    rw [abs_le]
    constructor
    · show -1 ≤ θ * (θ₁ - θ₀); nlinarith [h0.1, h1.1, h0.2, h1.2]
    · show θ * (θ₁ - θ₀) ≤ 1; nlinarith [h0.1, h1.1, h0.2, h1.2]
  let g : unitInterval → E →ᵃ[ℝ] E := fun θ =>
    { toFun := fun x => x + (k θ * lam (x - a)) • (c - b)
      linear := LinearMap.id + k θ • ((lam : E →ₗ[ℝ] ℝ).smulRight (c - b))
      map_vadd' := fun x v => by
        simp only [vadd_eq_add, LinearMap.add_apply, LinearMap.id_apply, LinearMap.smul_apply,
          LinearMap.smulRight_apply, ContinuousLinearMap.coe_coe, add_sub_assoc, map_add]
        module }
  have hg : ∀ θ x, g θ x = x + (k θ * lam (x - a)) • (c - b) := fun θ x => rfl
  have hcb := lam_cb hb hc
  have lg : ∀ θ x, lam (g θ x) = lam x := fun θ x => by
    rw [hg, map_add, map_smul, hcb, smul_zero, add_zero]
  have ga : ∀ θ, g θ a = a := fun θ => by rw [hg]; simp
  have gV : ∀ θ, g θ (turnV a b c θ₀) = turnV a b c (f θ) := fun θ => by
    rw [hg, lam_turnV hb hc]
    simp only [turnV, f, k]; module
  have gl : ∀ θ γ, g θ (lineMap a (turnV a b c θ₀) γ) = lineMap a (turnV a b c (f θ)) γ :=
    fun θ γ => by rw [apply_lineMap, ga, gV]
  set C := 1 + ‖lam‖ * ‖c - b‖ with hC
  have := H
  rw [← f0] at H e0
  rw [← f1] at e1 ⊢
  refine Carries.transport (b := fun θ => turnV a b c (f θ)) (zz := zz)
    (sh := fun θ => turnS N a b c (turnV a b c (f θ))) (th := fun _ => turnT N a b c)
    H e0 e1 cV ?_ (fun _ => continuous_const) (fun θ => turn_system h hb hc (hf θ)) g ?_ ?_ ?_ ?_
    (ε₀ := 1) (C := C) one_pos (by positivity) hδ ?_ ?_ ?_
  · rintro (e | o)
    · exact continuous_const
    · cases o
      · exact cV
      · exact continuous_const
  · intro x; rw [hg]; simp [k]
  · intro x; simp only [hg]; fun_prop
  · intro θ x y e
    have h2 : lam (x - a) = lam (y - a) := by
      have := congrArg lam e
      rw [lg, lg] at this
      rw [map_sub, map_sub, this]
    rw [hg, hg, h2] at e
    exact add_right_cancel e
  · intro θ φ d
    refine ⟨φ - (k θ * φ (c - b)) • (lam : E →ₗ[ℝ] ℝ), d - k θ * φ (c - b) * lam a, 1, one_pos,
      fun x => ?_⟩
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, ContinuousLinearMap.coe_coe, lg,
      smul_eq_mul]
    rw [hg, map_add, map_smul, map_sub lam x a, smul_eq_mul]; ring
  · rintro θ p q - - ⟨α, β, g0, g1, g2, rfl, rfl⟩
    show Placed a _ (g θ (lineMap a (turnV a b c (f 0)) α)) (g θ (lineMap a (turnV a b c (f 0)) β))
    rw [f0, gl, gl]
    exact ⟨α, β, g0, g1, g2, rfl, rfl⟩
  · intro θ ε x hx
    have e : zz θ = g θ (lineMap a (turnV a b c (f 0)) (1 / 2 : ℝ)) := by rw [f0, gl]
    rw [e, mem_ball, dist_eq_norm]
    rw [mem_ball, dist_eq_norm] at hx
    set z₀ : E := lineMap a (turnV a b c (f 0)) (1 / 2 : ℝ)
    have e2 : g θ x - g θ z₀ = (x - z₀) + (k θ * lam (x - z₀)) • (c - b) := by
      rw [hg, hg, map_sub, map_sub, map_sub]; module
    rw [e2]
    calc ‖(x - z₀) + (k θ * lam (x - z₀)) • (c - b)‖
        ≤ ‖x - z₀‖ + ‖(k θ * lam (x - z₀)) • (c - b)‖ := norm_add_le _ _
      _ = ‖x - z₀‖ + |k θ| * |lam (x - z₀)| * ‖c - b‖ := by
          rw [norm_smul, Real.norm_eq_abs, abs_mul]
      _ ≤ ‖x - z₀‖ + 1 * (‖lam‖ * ‖x - z₀‖) * ‖c - b‖ := by
          have := lam.le_opNorm (x - z₀)
          rw [Real.norm_eq_abs] at this
          gcongr
          exact hk θ
      _ = C * ‖x - z₀‖ := by rw [hC]; ring
      _ < C * ε := mul_lt_mul_of_pos_left hx (by positivity)
  · intro θ j
    refine (hd _ ⟨θ, rfl⟩).mono_right ?_
    rcases j with e | o
    · exact (subset_iUnion (fun e : Others N a b => segment ℝ e.1.1 e.1.2) e).trans
        subset_union_left
    · refine Subset.trans ?_ subset_union_right
      cases o
      · refine hhalf.segment_subset ?_ ?_
        · show (1 / 2 : ℝ) ≤ lam (turnV a b c (f θ) - a); rw [lam_turnV hb hc]
        · show (1 / 2 : ℝ) ≤ lam (c - a); rw [hc]; norm_num
      · refine hhalf.segment_subset ?_ ?_
        · show (1 / 2 : ℝ) ≤ lam (c - a); rw [hc]; norm_num
        · show (1 / 2 : ℝ) ≤ lam (b - a); rw [hb]; norm_num

end turn

/-! ## The corner -/

section corner

variable [FiniteDimensional ℝ E] {N N' : PolygonalLink ℝ E} {a b c : E}

/-- For a triangle that is not flat there is a functional with value `1` on both sides at `a`. -/
lemma exists_lam (hab : a ≠ b) (hflat : ∀ τ : ℝ, c ≠ lineMap a b τ) :
    ∃ lam : E →L[ℝ] ℝ, lam (b - a) = 1 ∧ lam (c - a) = 1 := by
  have hn : b - a ∉ Submodule.span ℝ {c - b} := by
    rw [Submodule.mem_span_singleton]
    rintro ⟨k, hk⟩
    have hk0 : k ≠ 0 := by
      rintro rfl
      rw [zero_smul] at hk
      exact hab (sub_eq_zero.1 hk.symm).symm
    refine hflat (1 + k⁻¹) ?_
    have h1 : c - b = k⁻¹ • (b - a) := by rw [← hk, smul_smul, inv_mul_cancel₀ hk0, one_smul]
    rw [lineMap_apply_module', add_smul, one_smul, ← h1]; abel
  obtain ⟨f, hf, hker⟩ := Submodule.exists_le_ker_of_notMem hn
  have h1 : f (c - b) = 0 := hker (Submodule.mem_span_singleton_self _)
  refine ⟨LinearMap.toContinuousLinearMap ((f (b - a))⁻¹ • f), ?_, ?_⟩
  · simp only [LinearMap.coe_toContinuousLinearMap', LinearMap.smul_apply, smul_eq_mul]
    exact inv_mul_cancel₀ hf
  · have h2 : f (c - a) = f (b - a) := by
      rw [show c - a = (c - b) + (b - a) by abel, map_add, h1, zero_add]
    simp only [LinearMap.coe_toContinuousLinearMap', LinearMap.smul_apply, smul_eq_mul, h2]
    exact inv_mul_cancel₀ hf

lemma lineMap_mem_open {x y : E} {γ : ℝ} (h0 : 0 < γ) (h1 : γ < 1) :
    lineMap x y γ ∈ openSegment ℝ x y := mem_openSegment_iff_lineMap.2 ⟨γ, ⟨h0, h1⟩, rfl⟩

omit [FiniteDimensional ℝ E] in
lemma edgeSet_turn (N : PolygonalLink ℝ E) (a b c m : E) :
    edgeSet (turnS N a b c m) (turnT N a b c) = (N.dedges \ {(a, b)}) ∪ {(m, c), (c, b)} := by
  ext e
  constructor
  · rintro ⟨f | o, rfl⟩
    · exact Or.inl f.2
    · cases o
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)
  · rintro (h | rfl | rfl)
    · exact ⟨.inl ⟨e, h⟩, rfl⟩
    · exact ⟨.inr false, rfl⟩
    · exact ⟨.inr true, rfl⟩

/-- **The arc can be turned onto the new edge `(a, c)`.** -/
theorem carries_corner_iff {M M₁ : PolygonalLink ℝ E} (h : IsDelta N N' a b c) {z z' : E}
    (hz : z ∈ openSegment ℝ a b) (hz' : z' ∈ openSegment ℝ a c) :
    Carries M M₁ N.dedges a b z ↔ Carries M M₁ N'.dedges a c z' := by
  have slideN : ∀ {w w' : E}, w ∈ openSegment ℝ a b → w' ∈ openSegment ℝ a b →
      (Carries M M₁ N.dedges a b w ↔ Carries M M₁ N.dedges a b w') := fun hw hw' =>
    ⟨Carries.slide h.mem hw hw', Carries.slide h.mem hw' hw⟩
  have slideN' : ∀ {w w' : E}, w ∈ openSegment ℝ a c → w' ∈ openSegment ℝ a c →
      (Carries M M₁ N'.dedges a c w ↔ Carries M M₁ N'.dedges a c w') := fun hw hw' =>
    ⟨Carries.slide h.ac hw hw', Carries.slide h.ac hw' hw⟩
  by_cases hflat : ∃ τ : ℝ, c = lineMap a b τ
  · obtain ⟨τ, hτ⟩ := hflat
    have hc := h.flat hτ
    have hzb : z' ∈ openSegment ℝ a b := by
      obtain ⟨μ, hμ, rfl⟩ := mem_openSegment_iff_lineMap.1 hc
      obtain ⟨ζ, hζ, rfl⟩ := mem_openSegment_iff_lineMap.1 hz'
      refine mem_openSegment_iff_lineMap.2 ⟨ζ * μ, ⟨mul_pos hζ.1 hμ.1, by nlinarith [hζ.1, hζ.2, hμ.1, hμ.2]⟩, ?_⟩
      simp only [lineMap_apply_module']; module
    exact (slideN hz hzb).trans (carries_insert_iff h.mem hc h.eq hz')
  · push_neg at hflat
    obtain ⟨lam, hb, hc⟩ := exists_lam h.ab hflat
    set m := turnV a b c 0 with hm
    set m' := turnV a b c 1 with hm'
    have em : m = lineMap a b (1 / 2 : ℝ) := by
      rw [hm, turnV, lineMap_apply_module']; module
    have em' : m' = lineMap a c (1 / 2 : ℝ) := by
      rw [hm', turnV, lineMap_apply_module']; module
    have hmo : m ∈ openSegment ℝ a b := em ▸ lineMap_mem_open (by norm_num) (by norm_num)
    have hmo' : m' ∈ openSegment ℝ a c := em' ▸ lineMap_mem_open (by norm_num) (by norm_num)
    have lm : lam (m - a) = 1 / 2 := lam_turnV hb hc 0
    obtain ⟨m1, m2, -⟩ := openSegment_facts h.ab hmo
    obtain ⟨m1', m2', -⟩ := openSegment_facts h.ca.symm hmo'
    have hmc : c ≠ m := fun e => by rw [← e, hc] at lm; norm_num at lm
    have hmN : (a, m) ∉ N.dedges := fun e => m2 (dedges_fst_unique e h.mem)
    have hmbN : (m, b) ∉ N.dedges := fun e => m1 (dedges_snd_unique e h.mem)
    have hacN : (a, c) ∉ N.dedges := fun e => h.cb_ne (dedges_fst_unique e h.mem)
    -- the vertex `m` on `(a, b)`
    obtain ⟨Nm, -, eNm⟩ := N.exists_insert h.mem hmo
    -- the Δ-replacement of `(m, b)`
    have half : ∀ {x : E}, x ∈ convexHull ℝ {m, b, c} →
        x ∈ convexHull ℝ {a, b, c} ∧ 1 / 2 ≤ lam (x - a) := by
      intro x hx
      obtain ⟨r, s, hr, hs, hrs, rfl⟩ := mem_triangle.1 hx
      constructor
      · refine (convexHull_min ?_ (convex_convexHull ℝ _)) hx
        rintro y (rfl | rfl | rfl)
        · have hs : ({a, b} : Set E) ⊆ {a, b, c} := by
            intro w hw; rcases hw with rfl | rfl <;> simp
          exact convexHull_mono hs
            (by rw [convexHull_pair]; exact openSegment_subset_segment ℝ _ _ hmo)
        · exact subset_convexHull ℝ _ (by simp)
        · exact subset_convexHull ℝ _ (by simp)
      · have e : m + r • (b - m) + s • (c - m) - a =
            (1 - r - s) • (m - a) + r • (b - a) + s • (c - a) := by module
        rw [e, map_add, map_add, map_smul, map_smul, map_smul, lm, hb, hc]
        simp only [smul_eq_mul]; linarith
    have l0 : lam (a - a) = 0 := by simp
    obtain ⟨N1, -, d1⟩ := Nm.exists_isDelta (a := m) (b := b) (c := c) (by rw [eNm]; simp) hmc
      h.cb_ne (by
        rintro x ⟨hx, hx'⟩
        obtain ⟨γ, hγ, rfl⟩ := mem_segment_iff_lineMap.1 hx
        obtain ⟨δ, hδ, e⟩ := mem_segment_iff_lineMap.1 hx'
        have e1 : lam ((lineMap m c γ : E) - a) = 1 / 2 + γ / 2 := by
          have : (lineMap m c γ : E) - a = (1 - γ) • (m - a) + γ • (c - a) := by
            rw [lineMap_apply_module']; module
          rw [this, map_add, map_smul, map_smul, lm, hc]; simp only [smul_eq_mul]; ring
        have e2 : lam ((lineMap c b δ : E) - a) = 1 := by
          have : (lineMap c b δ : E) - a = (1 - δ) • (c - a) + δ • (b - a) := by
            rw [lineMap_apply_module']; module
          rw [this, map_add, map_smul, map_smul, hb, hc]; simp only [smul_eq_mul]; ring
        rw [e, e1] at e2
        obtain rfl : γ = 1 := by linarith
        exact lineMap_apply_one _ _) (by
        rw [eNm]
        rintro e (he | rfl | rfl) x ⟨hx, hx'⟩
        · obtain ⟨h1, h2⟩ := half hx
          rcases h.tri_cases he h1 hx' with g | g
          · rw [g.2, l0] at h2; norm_num at h2
          · rw [g.2]; exact right_mem_segment ℝ _ _
        · obtain ⟨-, h2⟩ := half hx
          obtain ⟨γ, hγ, rfl⟩ := mem_segment_iff_lineMap.1 hx'
          have e1 : (lineMap a m γ : E) - a = γ • (m - a) := by
            rw [lineMap_apply_module']; abel
          rw [e1, map_smul, lm, smul_eq_mul] at h2
          obtain rfl : γ = 1 := by linarith [hγ.2]
          simp only [lineMap_apply_one]; exact left_mem_segment ℝ _ _
        · exact hx')
    -- the vertex `m'` on `(a, c)`
    obtain ⟨N2, -, eN2⟩ := N'.exists_insert h.ac hmo'
    have e0 : N1.dedges \ {(a, turnV a b c 0)} =
        edgeSet (turnS N a b c (turnV a b c 0)) (turnT N a b c) := by
      rw [edgeSet_turn, d1.eq, eNm, ← hm]
      ext e
      have f1 : e = (a, m) → e ∉ N.dedges := by rintro rfl; exact hmN
      have f2 : e = (m, b) → e ∉ N.dedges := by rintro rfl; exact hmbN
      have f3 : e = (m, c) → ¬ e = (a, m) := by rintro rfl g; exact m1 (congrArg Prod.fst g)
      have f4 : e = (c, b) → ¬ e = (a, m) := by rintro rfl g; exact h.ca (congrArg Prod.fst g)
      simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
      generalize (e ∈ N.dedges) = P1 at f1 f2 ⊢
      generalize (e = (a, m)) = C1 at f1 f3 f4 ⊢
      generalize (e = (m, b)) = C2 at f2 ⊢
      generalize (e = (m, c)) = C3 at f3 ⊢
      generalize (e = (c, b)) = C4 at f4 ⊢
      clear * - f1 f2 f3 f4
      by_cases C1 <;> by_cases C2 <;> by_cases C3 <;> by_cases C4 <;> simp_all
    have e1 : N2.dedges \ {(a, turnV a b c 1)} =
        edgeSet (turnS N a b c (turnV a b c 1)) (turnT N a b c) := by
      rw [edgeSet_turn, eN2, h.eq, ← hm']
      ext e
      have f1 : e = (a, m') → e ∈ N.dedges → e = (a, b) := by
        rintro rfl g; rw [dedges_fst_unique g h.mem]
      have f2 : e = (a, c) → e ∉ N.dedges := by rintro rfl; exact hacN
      have f3 : e = (m', c) → ¬ e = (a, m') := by rintro rfl g; exact m1' (congrArg Prod.fst g)
      have f4 : e = (c, b) → ¬ e = (a, m') := by rintro rfl g; exact h.ca (congrArg Prod.fst g)
      have f5 : e = (c, b) → ¬ e = (a, c) := by rintro rfl g; exact h.ca (congrArg Prod.fst g)
      simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
      generalize (e ∈ N.dedges) = P1 at f1 f2 ⊢
      generalize (e = (a, b)) = C0 at f1 ⊢
      generalize (e = (a, m')) = C1 at f1 f3 f4 ⊢
      generalize (e = (a, c)) = C2 at f2 f5 ⊢
      generalize (e = (m', c)) = C3 at f3 ⊢
      generalize (e = (c, b)) = C4 at f4 f5 ⊢
      clear * - f1 f2 f3 f4 f5
      by_cases C1 <;> by_cases C2 <;> by_cases C3 <;> by_cases C4 <;> simp_all
    have h01 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
    have h11 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
    have zo : lineMap a m (1 / 2 : ℝ) ∈ openSegment ℝ a m :=
      lineMap_mem_open (by norm_num) (by norm_num)
    have zo' : lineMap a m' (1 / 2 : ℝ) ∈ openSegment ℝ a m' :=
      lineMap_mem_open (by norm_num) (by norm_num)
    have sub : ∀ {x y : E}, x ≠ y → ∀ {w : E}, w = lineMap x y (1 / 2 : ℝ) →
        lineMap x w (1 / 2 : ℝ) ∈ openSegment ℝ x y := fun {x y} _ {w} hw => by
      refine mem_openSegment_iff_lineMap.2 ⟨1 / 4, ⟨by norm_num, by norm_num⟩, ?_⟩
      rw [hw]; simp only [lineMap_apply_module']; module
    have hamm : (a, m) ∈ Nm.dedges := by rw [eNm]; simp
    refine (slideN hz (sub h.ab em)).trans ?_
    refine (carries_insert_iff h.mem hmo eNm zo).trans ?_
    refine (carries_delta_iff d1 hamm (fun g => m1 (congrArg Prod.fst g).symm) zo).trans ?_
    refine Iff.trans ?_ (slideN' (sub h.ca.symm em') hz')
    refine Iff.trans ?_ (carries_insert_iff h.ac hmo' eN2 zo').symm
    exact ⟨carries_turn h hb hc h01 h11 e0 e1, carries_turn h hb hc h11 h01 e1 e0⟩

end corner

/-! ## All edges of the host -/

section hosts

/-- **Some edge of the host `N` carries the arc.** -/
def Hosts (M M₁ N : PolygonalLink ℝ E) : Prop :=
  ∃ a b z, (a, b) ∈ N.dedges ∧ z ∈ openSegment ℝ a b ∧ Carries M M₁ N.dedges a b z

variable {M M₁ N N' : PolygonalLink ℝ E} {a b c z : E}

/-- Reversing all links. -/
theorem Carries.reverse {R R₁ S : PolygonalLink ℝ E} (hR : IsReverse M R) (hR₁ : IsReverse M₁ R₁)
    (hS : IsReverse N S) (h : Carries M M₁ N.dedges a b z) : Carries R R₁ S.dedges b a z := by
  intro ε hε
  obtain ⟨n, s, t, p, q, K, K₁, hT, hP, hb, hK, eK, hK₁, eK₁⟩ := h ε hε
  obtain ⟨L, hL⟩ := K.exists_reverse
  obtain ⟨L₁, hL₁⟩ := K₁.exists_reverse
  have hst : ∀ x y, (x, y) ∈ edgeSet t s ↔ (y, x) ∈ edgeSet s t := fun x y => by
    constructor <;> rintro ⟨i, hi⟩ <;>
      exact ⟨i, Prod.ext (congrArg Prod.snd hi) (congrArg Prod.fst hi)⟩
  refine ⟨n, t, s, q, p, L, L₁, hT.reverse, hP.reverse, fun i => by rw [segment_symm]; exact hb i,
    hK.reverse hR hL, ?_, hK₁.reverse hR₁ hL₁, ?_⟩
  · ext ⟨x, y⟩
    rw [hL, eK]
    simp only [insEdges, mem_union, mem_diff, mem_insert_iff, mem_singleton_iff, Prod.mk.injEq,
      hS x y, hst]
    generalize ((y, x) ∈ N.dedges) = P1
    generalize ((y, x) ∈ edgeSet s t) = P2
    clear * -
    tauto
  · ext ⟨x, y⟩
    rw [hL₁, eK₁]
    simp only [mem_insert_iff, Prod.mk.injEq, hst]
    generalize ((y, x) ∈ edgeSet s t) = P2
    clear * -
    tauto

/-- A Δ-replacement, reversed. -/
theorem PolygonalLink.IsDelta.reverse (h : IsDelta N N' a b c) {S S' : PolygonalLink ℝ E}
    (hS : IsReverse N S) (hS' : IsReverse N' S') : IsDelta S S' b a c := by
  refine ⟨(hS _ _).2 h.mem, ?_, ?_⟩
  · rintro ⟨x, y⟩ he z ⟨hz, hz'⟩
    rw [segment_symm]
    refine h.tri _ ((hS _ _).1 he) ⟨?_, by rwa [segment_symm]⟩
    rwa [Set.insert_comm] at hz
  · ext ⟨x, y⟩
    rw [hS', h.eq]
    simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff, Prod.mk.injEq, hS x y]
    generalize ((y, x) ∈ N.dedges) = P
    clear * -
    tauto

variable [FiniteDimensional ℝ E]

/-- **The arc can be turned onto the new edge `(c, b)`.** -/
theorem carries_corner_iff' (h : IsDelta N N' a b c) {z z' : E} (hz : z ∈ openSegment ℝ a b)
    (hz' : z' ∈ openSegment ℝ c b) :
    Carries M M₁ N.dedges a b z ↔ Carries M M₁ N'.dedges c b z' := by
  obtain ⟨R, hR⟩ := M.exists_reverse
  obtain ⟨R₁, hR₁⟩ := M₁.exists_reverse
  obtain ⟨S, hS⟩ := N.exists_reverse
  obtain ⟨S', hS'⟩ := N'.exists_reverse
  have k := carries_corner_iff (M := R) (M₁ := R₁) (h.reverse hS hS')
    (by rwa [openSegment_symm]) (z := z) (z' := z') (by rwa [openSegment_symm])
  exact ⟨fun H => (k.1 (H.reverse hR hR₁ hS)).reverse hR.symm hR₁.symm hS'.symm,
    fun H => (k.2 (H.reverse hR hR₁ hS')).reverse hR.symm hR₁.symm hS.symm⟩

/-- **A Δ-replacement of the host does not matter.** -/
theorem hosts_iff_of_isDelta (h : IsDelta N N' a b c) : Hosts M M₁ N ↔ Hosts M M₁ N' := by
  have mid : ∀ x y : E, lineMap x y (1 / 2 : ℝ) ∈ openSegment ℝ x y := fun x y =>
    lineMap_mem_open (by norm_num) (by norm_num)
  constructor
  · rintro ⟨x, y, z, hxy, hz, H⟩
    by_cases e : (x, y) = (a, b)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      exact ⟨x, c, _, h.ac, mid _ _, (carries_corner_iff h hz (mid _ _)).1 H⟩
    · exact ⟨x, y, z, by rw [h.eq]; exact Or.inl ⟨hxy, e⟩, hz, (carries_delta_iff h hxy e hz).1 H⟩
  · rintro ⟨x, y, z, hxy, hz, H⟩
    have hxy' := hxy
    rw [h.eq] at hxy'
    rcases hxy' with ⟨h1, e⟩ | e | e
    · exact ⟨x, y, z, h1, hz, (carries_delta_iff h h1 e hz).2 H⟩
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      exact ⟨x, b, _, h.mem, mid _ _, (carries_corner_iff h (mid _ _) hz).2 H⟩
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      exact ⟨a, y, _, h.mem, mid _ _, (carries_corner_iff' h (mid _ _) hz).2 H⟩

/-- **Whether a host carries the arc depends only on its Δ-equivalence class.** -/
theorem hosts_iff_of_deltaEquiv (h : DeltaEquiv N N') : Hosts M M₁ N ↔ Hosts M M₁ N' := by
  induction h with
  | rel N N' h =>
    rcases h.dedges with e | ⟨a, b, c, h⟩
    · unfold Hosts; rw [e]
    · exact hosts_iff_of_isDelta h
  | refl N => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

end hosts

end QOU.MathlibExt.PL
