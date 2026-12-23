/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Small
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation

set_option autoImplicit false

/-!
# Throwing a short edge across the axis: which apexes are free

Let `[a, b]` be an edge of negative turn, and `s, t` two points of it with `s` before `t`. To throw
`[s, t]` across the vertical axis take the apex `beyond d m η = d̂ + η (d̂ - m)`, where `d̂` is the point
of the axis at height `d`, `m` lies between `s` and `t`, and `η > 0` : it lies just beyond the axis on
the line from `m` through `d̂`. Both new edges turn positively, whatever `d` and `η` are
(`turn_beyond`, `beyond_turn`).

This file decides when the triangle `s, t, apex` avoids an obstacle `K`, for `s, t, m` close to a
point `p` of the edge and `η` small, and `|d|` large.

## What is a THEOREM here

* `eventually_disjoint_tri` : a triangle that misses a closed set still misses it after a small
  change of its corners.
* `segment_free` : an edge `[u, v]` of nonzero turn that misses `p` blocks at most one point of the
  axis from `p`.
* `convex_free` : **a convex compact set that misses `p` leaves free all high points of the axis, or
  all deep ones.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology Filter

/-- The point of the axis at height `d`. -/
def axisPt (d : ℝ) : Fin 3 → ℝ := ![0, 0, d]

/-- The apex beyond the axis on the line from `m` through the axis point at height `d`. -/
def beyond (d : ℝ) (m : Fin 3 → ℝ) (η : ℝ) : Fin 3 → ℝ := (1 + η) • axisPt d - η • m

variable {a b c m p s t u v w x y z : Fin 3 → ℝ} {d η : ℝ} {K : Set (Fin 3 → ℝ)}

lemma turn_beyond (s m : Fin 3 → ℝ) (d η : ℝ) : turn s (beyond d m η) = -η * turn s m := by
  simp [turn, beyond, axisPt]; ring

lemma beyond_turn (m t : Fin 3 → ℝ) (d η : ℝ) : turn (beyond d m η) t = -η * turn m t := by
  simp [turn, beyond, axisPt]; ring

lemma turn_axisPt (s : Fin 3 → ℝ) (d : ℝ) : turn s (axisPt d) = 0 := by simp [turn, axisPt]

/-- The corners of a triangle vary: missing a closed set is an open condition. -/
theorem eventually_disjoint_tri (hK : IsClosed K) (h : Disjoint (convexHull ℝ {u, v, w}) K) :
    ∀ᶠ q : (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) in 𝓝 (u, v, w),
      Disjoint (convexHull ℝ {q.1, q.2.1, q.2.2}) K := by
  have hΔ : IsCompact (stdSimplex ℝ (Fin 3)) := isCompact_stdSimplex (Fin 3)
  have key : ∀ᶠ q : (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) in 𝓝 (u, v, w),
      ∀ k ∈ stdSimplex ℝ (Fin 3), k 0 • q.1 + k 1 • q.2.1 + k 2 • q.2.2 ∈ Kᶜ := by
    refine hΔ.eventually_forall_of_forall_eventually fun k hk => ?_
    have hc : Continuous fun z : ((Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ)) × (Fin 3 → ℝ) =>
        z.2 0 • z.1.1 + z.2 1 • z.1.2.1 + z.2 2 • z.1.2.2 := by fun_prop
    refine hc.continuousAt.eventually_mem (hK.isOpen_compl.mem_nhds ?_)
    refine Set.disjoint_left.1 h (mem_tri.2 ⟨k 0, k 1, k 2, hk.1 0, hk.1 1, hk.1 2, ?_, rfl⟩)
    have := hk.2
    rwa [Fin.sum_univ_three] at this
  filter_upwards [key] with q hq
  rw [Set.disjoint_left]
  intro z hz
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  refine hq ![α, β, γ] ⟨fun i => by fin_cases i <;> simpa, ?_⟩
  rw [Fin.sum_univ_three]; simpa using h4

/-- **An edge of nonzero turn blocks at most one point of the axis.** -/
theorem segment_free (huv : turn u v ≠ 0) (hp : p ∉ segment ℝ u v) :
    ∃ d₀ : ℝ, ∀ d ≠ d₀, Disjoint (segment ℝ p (axisPt d)) (segment ℝ u v) := by
  -- `p = α u + β v` in the horizontal plane
  set D := turn u v with hD
  set α := turn p v / D with hα
  set β := turn u p / D with hβ
  have e0 : p 0 = α * u 0 + β * v 0 := by
    rw [hα, hβ, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff huv, hD]
    unfold turn; ring
  have e1 : p 1 = α * u 1 + β * v 1 := by
    rw [hα, hβ, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff huv, hD]
    unfold turn; ring
  set k := α + β with hk
  -- the only candidate for the parameter on `[p, d̂]`
  refine ⟨((α * u 2 + β * v 2) / k - p 2 / k) / (1 - 1 / k), fun d hd => ?_⟩
  rw [Set.disjoint_left]
  rintro z ⟨μ', μ, h1, h2, h3, rfl⟩ ⟨ν', ν, h1', h2', h3', h4⟩
  obtain rfl : μ' = 1 - μ := by linarith
  obtain rfl : ν' = 1 - ν := by linarith
  have c0 := congrFun h4 0
  have c1 := congrFun h4 1
  have c2 := congrFun h4 2
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, axisPt, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
    mul_zero, add_zero] at c0 c1 c2
  have f1 : ((1 - ν) - (1 - μ) * α) * D = 0 := by
    rw [hD]; unfold turn; rw [e0, e1] at *; linear_combination v 1 * c0 - v 0 * c1
  have f2 : (ν - (1 - μ) * β) * D = 0 := by
    rw [hD]; unfold turn; rw [e0, e1] at *; linear_combination u 0 * c1 - u 1 * c0
  have g1 : 1 - ν = (1 - μ) * α := by
    linarith [(mul_eq_zero.1 f1).resolve_right huv]
  have g2 : ν = (1 - μ) * β := by
    linarith [(mul_eq_zero.1 f2).resolve_right huv]
  have g3 : (1 - μ) * k = 1 := by rw [hk]; linarith
  have hk0 : k ≠ 0 := fun h => by rw [h] at g3; simp at g3
  have hμk : 1 - μ = 1 / k := by rw [eq_div_iff hk0]; exact g3
  have hμ0 : μ ≠ 0 := by
    rintro rfl
    refine hp ⟨1 - ν, ν, h1', h2', by ring, ?_⟩
    rw [h4]; module
  have hμ : μ = 1 - 1 / k := by linarith
  refine hd ?_
  rw [eq_div_iff (by rw [← hμ]; exact hμ0), ← hμ]
  have g4 : (1 - ν) * u 2 + ν * v 2 = (α * u 2 + β * v 2) / k := by
    rw [g1, g2, hμk]; ring
  rw [← g4, c2, hμk]; ring

/-- The same, for all high and all deep points. -/
theorem segment_free' (huv : turn u v ≠ 0) (hp : p ∉ segment ℝ u v) :
    (∀ᶠ d in atTop, Disjoint (segment ℝ p (axisPt d)) (segment ℝ u v)) ∧
      ∀ᶠ d in atBot, Disjoint (segment ℝ p (axisPt d)) (segment ℝ u v) := by
  obtain ⟨d₀, h⟩ := segment_free huv hp
  exact ⟨(eventually_ne_atTop d₀).mono h, (eventually_ne_atBot d₀).mono h⟩

/-- **A convex obstacle leaves the high points of the axis free, or the deep ones.** -/
theorem convex_free (hK : Convex ℝ K) (hc : IsCompact K) (hp : p ∉ K) :
    (∀ᶠ d in atTop, Disjoint (segment ℝ p (axisPt d)) K) ∨
      ∀ᶠ d in atBot, Disjoint (segment ℝ p (axisPt d)) K := by
  obtain ⟨f, r, hf, hr⟩ := geometric_hahn_banach_point_closed hK hc.isClosed hp
  -- tilt the functional so that it changes along the axis
  obtain ⟨C, hC⟩ := hc.isBounded.exists_norm_le
  obtain ⟨g, r', hg, hr', hne⟩ : ∃ (g : (Fin 3 → ℝ) →L[ℝ] ℝ) (r' : ℝ), g p < r' ∧
      (∀ z ∈ K, r' < g z) ∧ g (axisPt 1) ≠ 0 := by
    by_cases h0 : f (axisPt 1) = 0
    · set e : (Fin 3 → ℝ) →L[ℝ] ℝ := ContinuousLinearMap.proj 2
      set δ := (r - f p) / (2 * (|C| + |p 2| + 1)) with hδ
      have hq : 0 < 2 * (|C| + |p 2| + 1) := by positivity
      have hδ0 : 0 < δ := div_pos (by linarith) hq
      have hδe : δ * (|C| + |p 2| + 1) = (r - f p) / 2 := by
        rw [hδ, div_mul_eq_mul_div, div_eq_div_iff hq.ne' two_ne_zero]; ring
      refine ⟨f + δ • e, r - δ * |C|, ?_, fun z hz => ?_, ?_⟩
      · show f p + δ * p 2 < _
        nlinarith [le_abs_self (p 2), abs_nonneg C, abs_nonneg (p 2)]
      · show _ < f z + δ * z 2
        have h1 : |z 2| ≤ |C| := ((norm_le_pi_norm z 2).trans (hC z hz)).trans (le_abs_self C)
        nlinarith [neg_abs_le (z 2), hr z hz]
      · show f (axisPt 1) + δ * (axisPt 1) 2 ≠ 0
        rw [h0]; simp [axisPt, hδ0.ne']
    · exact ⟨f, r, hf, hr, h0⟩
  have hax : ∀ d, g (axisPt d) = d * g (axisPt 1) := fun d => by
    rw [show axisPt d = d • axisPt 1 by ext i; fin_cases i <;> simp [axisPt], map_smul, smul_eq_mul]
  have free : ∀ d, g (axisPt d) < r' → Disjoint (segment ℝ p (axisPt d)) K := by
    intro d hd
    rw [Set.disjoint_left]
    rintro z ⟨α, β, h1, h2, h3, rfl⟩ hz
    have h4 := hr' _ hz
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at h4
    have : α * g p + β * g (axisPt d) ≤ α * r' + β * r' :=
      add_le_add (mul_le_mul_of_nonneg_left hg.le h1) (mul_le_mul_of_nonneg_left hd.le h2)
    rw [← add_mul, h3, one_mul] at this
    linarith
  rcases lt_or_gt_of_ne hne with h | h
  · left
    filter_upwards [eventually_gt_atTop (r' / g (axisPt 1))] with d hd
    exact free d (by rw [hax]; rwa [div_lt_iff_of_neg h] at hd)
  · right
    filter_upwards [eventually_lt_atBot (r' / g (axisPt 1))] with d hd
    exact free d (by rw [hax]; rwa [lt_div_iff₀ h] at hd)

/-! ## Obstacles that touch the edge in one of its ends -/

/-- The determinant of three vectors. -/
def det₃ (u v w : Fin 3 → ℝ) : ℝ :=
  u 0 * (v 1 * w 2 - v 2 * w 1) - u 1 * (v 0 * w 2 - v 2 * w 0) + u 2 * (v 0 * w 1 - v 1 * w 0)

/-- The point `α a + β b` of `[a, b]`. -/
lemma eq_line (h : s ∈ segment ℝ a b) : ∃ κ : ℝ, 0 ≤ κ ∧ κ ≤ 1 ∧ s = a + κ • (b - a) := by
  obtain ⟨α, β, h1, h2, h3, rfl⟩ := h
  obtain rfl : α = 1 - β := by linarith
  exact ⟨β, h2, by linarith, by module⟩

/-- **The thrown triangle meets the line of its edge only in its edge.** -/
lemma tri_line (hab : turn a b ≠ 0) (hs : s ∈ segment ℝ a b) (ht : t ∈ segment ℝ a b)
    (hm : m ∈ segment ℝ a b) (hη : 0 < η) {κ : ℝ}
    (hz : a + κ • (b - a) ∈ convexHull ℝ {s, t, beyond d m η}) :
    a + κ • (b - a) ∈ segment ℝ s t := by
  obtain ⟨σ, -, -, rfl⟩ := eq_line hs
  obtain ⟨τ, -, -, rfl⟩ := eq_line ht
  obtain ⟨μ, -, -, rfl⟩ := eq_line hm
  obtain ⟨α, β, γ, h1, h2, h3, h4, h5⟩ := mem_tri.1 hz
  have c0 := congrFun h5 0
  have c1 := congrFun h5 1
  simp only [beyond, axisPt, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    Matrix.cons_val_zero, Matrix.cons_val_one, mul_zero] at c0 c1
  have hγ : γ * (1 + η) * turn a b = 0 := by
    unfold turn
    obtain rfl : α = 1 - β - γ := by linarith
    linear_combination (b 0 - a 0) * c1 - (b 1 - a 1) * c0
  have hγ0 : γ = 0 := by
    rcases mul_eq_zero.1 ((mul_eq_zero.1 hγ).resolve_right hab) with h | h
    · exact h
    · linarith
  subst hγ0
  exact ⟨α, β, h1, h2, by linarith, by rw [← h5]; module⟩

/-- The plane through the edge and the axis point at height `d`, as a functional. -/
lemma det_beyond (hs : s ∈ segment ℝ a b) (ht : t ∈ segment ℝ a b)
    (hm : m ∈ segment ℝ a b) (hz : z ∈ convexHull ℝ {s, t, beyond d m η}) :
    det₃ (b - a) (axisPt d - a) (z - a) = 0 := by
  obtain ⟨σ, -, -, rfl⟩ := eq_line hs
  obtain ⟨τ, -, -, rfl⟩ := eq_line ht
  obtain ⟨μ, -, -, rfl⟩ := eq_line hm
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  obtain rfl : α = 1 - β - γ := by linarith
  simp only [det₃, beyond, axisPt, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons, mul_zero]
  ring

/-- A point that lies in the plane of the edge and `d̂` for two heights `d` lies on the line. -/
lemma exists_height (hab : turn a b ≠ 0) (z : Fin 3 → ℝ) :
    (∃ κ : ℝ, z = a + κ • (b - a)) ∨
      ∃ d₀ : ℝ, ∀ d ≠ d₀, det₃ (b - a) (axisPt d - a) (z - a) ≠ 0 := by
  -- the determinant is `A + d B`
  set B : ℝ := (b 1 - a 1) * (z 0 - a 0) - (b 0 - a 0) * (z 1 - a 1) with hB
  set A : ℝ := det₃ (b - a) (-a) (z - a) with hA
  have hAB : ∀ d, det₃ (b - a) (axisPt d - a) (z - a) = A + d * B := fun d => by
    rw [hA, hB]
    simp only [det₃, axisPt, Pi.sub_apply, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    ring
  by_cases hB0 : B = 0
  · by_cases hA0 : A = 0
    · left
      -- `z - a` is a multiple of `b - a`, first in the plane
      have hturn : turn a b = a 0 * (b 1 - a 1) - a 1 * (b 0 - a 0) := by unfold turn; ring
      refine ⟨(a 0 * (z 1 - a 1) - a 1 * (z 0 - a 0)) / turn a b, ?_⟩
      have key : ∀ i, (z i - a i) * turn a b =
          (a 0 * (z 1 - a 1) - a 1 * (z 0 - a 0)) * (b i - a i) := by
        have h0 : (z 0 - a 0) * turn a b =
            (a 0 * (z 1 - a 1) - a 1 * (z 0 - a 0)) * (b 0 - a 0) := by
          rw [hturn]; rw [hB] at hB0; linear_combination a 0 * hB0
        have h1 : (z 1 - a 1) * turn a b =
            (a 0 * (z 1 - a 1) - a 1 * (z 0 - a 0)) * (b 1 - a 1) := by
          rw [hturn]; rw [hB] at hB0; linear_combination a 1 * hB0
        have h2 : (z 2 - a 2) * turn a b =
            (a 0 * (z 1 - a 1) - a 1 * (z 0 - a 0)) * (b 2 - a 2) := by
          rw [hturn]
          simp only [hA, det₃, Pi.sub_apply, Pi.neg_apply] at hA0
          rw [hB] at hB0
          linear_combination hA0 + a 2 * hB0
        intro i; fin_cases i
        · exact h0
        · exact h1
        · exact h2
      ext i
      simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
      rw [div_mul_eq_mul_div, ← key i, mul_div_cancel_right₀ _ hab]; ring
    · right; exact ⟨0, fun d _ => by rw [hAB, hB0, mul_zero, add_zero]; exact hA0⟩
  · right
    refine ⟨-A / B, fun d hd h => hd ?_⟩
    rw [hAB] at h
    rw [eq_div_iff hB0]; linarith

/-- **An edge that touches `[a, b]` in `p₀`** is touched by the thrown triangles only there,
for all heights but one. -/
theorem edge_touch (hab : turn a b ≠ 0) {p₀ : Fin 3 → ℝ} (hp : p₀ ∈ segment ℝ a b)
    (hz : segment ℝ p₀ z ∩ segment ℝ a b ⊆ {p₀}) :
    ∃ d₀ : ℝ, ∀ d ≠ d₀, ∀ s ∈ segment ℝ a b, ∀ t ∈ segment ℝ a b, ∀ m ∈ segment ℝ a b, ∀ η > 0,
      convexHull ℝ {s, t, beyond d m η} ∩ segment ℝ p₀ z ⊆ {p₀} := by
  obtain ⟨π, hπ0, hπ1, hpe⟩ := eq_line hp
  rcases exists_height hab z with ⟨κ, hκ⟩ | ⟨d₀, h⟩
  · refine ⟨0, fun d _ s hs t ht m hm η hη => ?_⟩
    rintro w ⟨hw, hw'⟩
    refine hz ⟨hw', ?_⟩
    obtain ⟨ρ, -, -, hρ⟩ := eq_line hw'
    have hwe : w = a + (π + ρ * (κ - π)) • (b - a) := by rw [hρ, hκ, hpe]; module
    rw [hwe] at hw ⊢
    exact (convex_segment a b).segment_subset hs ht (tri_line hab hs ht hm hη hw)
  · refine ⟨d₀, fun d hd s hs t ht m hm η hη => ?_⟩
    rintro w ⟨hw, hw'⟩
    have h1 := det_beyond hs ht hm hw
    obtain ⟨ρ, -, -, rfl⟩ := eq_line hw'
    have h2 : det₃ (b - a) (axisPt d - a) (p₀ + ρ • (z - p₀) - a) =
        ρ * det₃ (b - a) (axisPt d - a) (z - a) := by
      rw [hpe]
      simp only [det₃, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [h2] at h1
    rw [(mul_eq_zero.1 h1).resolve_right (h d hd)]
    simp

/-- Three vectors with determinant zero, the first not zero: the second is a multiple of the first,
or the third is a combination of the two. -/
lemma det_zero {u v w : Fin 3 → ℝ} (hu : u ≠ 0) (h : det₃ u v w = 0) :
    (∃ κ : ℝ, v = κ • u) ∨ ∃ κ μ : ℝ, w = κ • u + μ • v := by
  unfold det₃ at h
  by_cases h2 : u 0 * v 1 - u 1 * v 0 = 0
  · by_cases h1 : u 0 * v 2 - u 2 * v 0 = 0
    · by_cases h0 : u 1 * v 2 - u 2 * v 1 = 0
      · left
        have : ∃ i, u i ≠ 0 := by
          by_contra hc; push_neg at hc; exact hu (funext hc)
        obtain ⟨i, hi⟩ := this
        refine ⟨v i / u i, ?_⟩
        ext j
        simp only [Pi.smul_apply, smul_eq_mul]
        rw [div_mul_eq_mul_div, eq_div_iff hi]
        fin_cases i <;> fin_cases j <;> simp <;> linarith
      · right
        refine ⟨(w 1 * v 2 - w 2 * v 1) / (u 1 * v 2 - u 2 * v 1),
          (u 1 * w 2 - u 2 * w 1) / (u 1 * v 2 - u 2 * v 1), ?_⟩
        ext j
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff h0]
        fin_cases j <;> simp
        · linear_combination h
        · ring
        · ring
    · right
      refine ⟨(w 0 * v 2 - w 2 * v 0) / (u 0 * v 2 - u 2 * v 0),
        (u 0 * w 2 - u 2 * w 0) / (u 0 * v 2 - u 2 * v 0), ?_⟩
      ext j
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff h1]
      fin_cases j <;> simp
      · ring
      · linear_combination -h
      · ring
  · right
    refine ⟨(w 0 * v 1 - w 1 * v 0) / (u 0 * v 1 - u 1 * v 0),
      (u 0 * w 1 - u 1 * w 0) / (u 0 * v 1 - u 1 * v 0), ?_⟩
    ext j
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff h2]
    fin_cases j <;> simp
    · ring
    · ring
    · linear_combination h

/-- **A triangle that touches `[a, b]` only in its corner `p₀`** is touched by the thrown triangles
only there, for all high axis points or for all deep ones. -/
theorem triangle_touch (hab : turn a b ≠ 0) {p₀ u₁ u₂ : Fin 3 → ℝ} (hp : p₀ ∈ segment ℝ a b)
    (hF : Frame p₀ u₁ u₂) (hK : convexHull ℝ {p₀, u₁, u₂} ∩ segment ℝ a b ⊆ {p₀}) :
    (∀ᶠ d in atTop, ∀ s ∈ segment ℝ a b, ∀ t ∈ segment ℝ a b, ∀ m ∈ segment ℝ a b, ∀ η > 0,
      convexHull ℝ {s, t, beyond d m η} ∩ convexHull ℝ {p₀, u₁, u₂} ⊆ {p₀}) ∨
    ∀ᶠ d in atBot, ∀ s ∈ segment ℝ a b, ∀ t ∈ segment ℝ a b, ∀ m ∈ segment ℝ a b, ∀ η > 0,
      convexHull ℝ {s, t, beyond d m η} ∩ convexHull ℝ {p₀, u₁, u₂} ⊆ {p₀} := by
  obtain ⟨π, hπ0, hπ1, hpe⟩ := eq_line hp
  by_cases hD : det₃ (b - a) (u₁ - p₀) (u₂ - p₀) = 0
  · -- the line lies in the plane of the triangle
    left
    have key : ∃ d₀ : ℝ, ∀ d ≠ d₀, ∀ α β : ℝ,
        det₃ (b - a) (axisPt d - a) (p₀ + α • (u₁ - p₀) + β • (u₂ - p₀) - a) = 0 →
        ∃ κ : ℝ, p₀ + α • (u₁ - p₀) + β • (u₂ - p₀) = a + κ • (b - a) := by
      have hv : b - a ≠ 0 := fun h => hab (by
        rw [sub_eq_zero.1 h]; unfold turn; ring)
      have lin : ∀ d α β, det₃ (b - a) (axisPt d - a) (p₀ + α • (u₁ - p₀) + β • (u₂ - p₀) - a) =
          α * det₃ (b - a) (axisPt d - a) (u₁ - a) + β * det₃ (b - a) (axisPt d - a) (u₂ - a) := by
        intro d α β
        rw [hpe]
        simp only [det₃, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
      rcases det_zero hv hD with ⟨κ, hκ⟩ | ⟨κ, μ, hκ⟩
      · rcases exists_height hab u₂ with ⟨κ', hκ'⟩ | ⟨d₀, h⟩
        · have e1 := hF 1 0
          have e2 := hF (κ' - π) (-κ) (by
            rw [hκ, hκ', hpe]; module)
          have e3 : κ = 0 := by linarith [e2.2]
          have e4 := e1 (by rw [hκ, e3]; module)
          exact absurd e4.1 one_ne_zero
        · refine ⟨d₀, fun d hd α β h0 => ?_⟩
          have e1 : u₁ = a + (π + κ) • (b - a) := by
            rw [sub_eq_iff_eq_add.1 hκ, hpe]; module
          have e2 : det₃ (b - a) (axisPt d - a) (u₁ - a) = 0 := by
            rw [e1]; simp only [det₃, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
          rw [lin, e2, mul_zero, zero_add] at h0
          rw [(mul_eq_zero.1 h0).resolve_right (h d hd), hκ]
          exact ⟨π + α * κ, by nth_rw 1 [hpe]; module⟩
      · rcases exists_height hab u₁ with ⟨κ', hκ'⟩ | ⟨d₀, h⟩
        · have e1 : u₁ - p₀ = (κ' - π) • (b - a) := by rw [hκ', hpe]; module
          have e2 := hF (κ + μ * (κ' - π)) (-(κ' - π)) (by rw [hκ, e1]; module)
          have e3 : κ' - π = 0 := by linarith [e2.2]
          have e4 := hF 1 0 (by rw [e1, e3]; module)
          exact absurd e4.1 one_ne_zero
        · refine ⟨d₀, fun d hd α β h0 => ?_⟩
          have e2 : det₃ (b - a) (axisPt d - a) (u₂ - a) =
              μ * det₃ (b - a) (axisPt d - a) (u₁ - a) := by
            rw [show u₂ - a = (κ + π - μ * π) • (b - a) + μ • (u₁ - a) by
              rw [show u₂ - a = (u₂ - p₀) + (p₀ - a) by module, hκ, hpe]; module]
            simp only [det₃, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
          rw [lin, e2] at h0
          have e3 : (α + β * μ) * det₃ (b - a) (axisPt d - a) (u₁ - a) = 0 := by linarith
          have e4 := (mul_eq_zero.1 e3).resolve_right (h d hd)
          obtain rfl : α = -(β * μ) := by linarith
          exact ⟨π + β * κ, by rw [hκ]; nth_rw 1 [hpe]; module⟩
    obtain ⟨d₀, h⟩ := key
    filter_upwards [eventually_ne_atTop d₀] with d hd s hs t ht m hm η hη
    rintro w ⟨hw, hw'⟩
    have h1 := det_beyond hs ht hm hw
    obtain ⟨α, β, γ, -, -, -, h4, h5⟩ := mem_tri.1 hw'
    have h6 : w = p₀ + β • (u₁ - p₀) + γ • (u₂ - p₀) := by
      rw [← h5]; obtain rfl : α = 1 - β - γ := by linarith
      module
    rw [h6] at h1
    obtain ⟨κ, hκ⟩ := h d hd β γ h1
    refine hK ⟨hw', ?_⟩
    rw [h6, hκ] at hw ⊢
    exact (convex_segment a b).segment_subset hs ht (tri_line hab hs ht hm hη hw)
  · -- a functional that vanishes on the line and is positive on the triangle
    set D := det₃ (b - a) (u₁ - p₀) (u₂ - p₀) with hDd
    have key : ∃ f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, f (b - a) = 0 ∧ 0 < f (u₁ - p₀) ∧ 0 < f (u₂ - p₀) ∧
        f (axisPt 1) ≠ 0 := by
      -- the coordinates along the two sides
      let g₁ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ :=
        { toFun := fun z => det₃ (b - a) z (u₂ - p₀) / D
          map_add' := fun x y => by simp only [det₃, Pi.add_apply]; ring
          map_smul' := fun r x => by
            simp only [det₃, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
      let g₂ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ :=
        { toFun := fun z => det₃ (b - a) (u₁ - p₀) z / D
          map_add' := fun x y => by simp only [det₃, Pi.add_apply]; ring
          map_smul' := fun r x => by
            simp only [det₃, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
      have a1 : g₁ (b - a) = 0 := by
        change det₃ (b - a) (b - a) (u₂ - p₀) / D = 0
        rw [show det₃ (b - a) (b - a) (u₂ - p₀) = 0 by unfold det₃; ring, zero_div]
      have a2 : g₂ (b - a) = 0 := by
        change det₃ (b - a) (u₁ - p₀) (b - a) / D = 0
        rw [show det₃ (b - a) (u₁ - p₀) (b - a) = 0 by unfold det₃; ring, zero_div]
      have a3 : g₁ (u₁ - p₀) = 1 := div_self hD
      have a4 : g₂ (u₂ - p₀) = 1 := div_self hD
      have a5 : g₁ (u₂ - p₀) = 0 := by
        change det₃ (b - a) (u₂ - p₀) (u₂ - p₀) / D = 0
        rw [show det₃ (b - a) (u₂ - p₀) (u₂ - p₀) = 0 by unfold det₃; ring, zero_div]
      have a6 : g₂ (u₁ - p₀) = 0 := by
        change det₃ (b - a) (u₁ - p₀) (u₁ - p₀) / D = 0
        rw [show det₃ (b - a) (u₁ - p₀) (u₁ - p₀) = 0 by unfold det₃; ring, zero_div]
      by_cases c1 : (g₁ + g₂) (axisPt 1) = 0
      · refine ⟨(2 : ℝ) • g₁ + g₂, ?_, ?_, ?_, fun c2 => hab ?_⟩
        · simp [a1, a2]
        · simp [a3, a6]
        · simp [a4, a5]
        · simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul] at c1 c2
          have c3 : g₁ (axisPt 1) = 0 := by linarith
          have c4 : g₂ (axisPt 1) = 0 := by linarith
          have c5 : det₃ (b - a) (axisPt 1) (u₂ - p₀) = 0 := (div_eq_zero_iff.1 c3).resolve_right hD
          have c6 : det₃ (b - a) (u₁ - p₀) (axisPt 1) = 0 := (div_eq_zero_iff.1 c4).resolve_right hD
          set X := det₃ (axisPt 1) (u₁ - p₀) (u₂ - p₀) with hX
          -- Cramer's rule
          have cr : ∀ i, D * axisPt 1 i = X * (b - a) i := by
            have : ∀ i, D * axisPt 1 i = X * (b - a) i + det₃ (b - a) (axisPt 1) (u₂ - p₀) *
                (u₁ - p₀) i + det₃ (b - a) (u₁ - p₀) (axisPt 1) * (u₂ - p₀) i := by
              intro i
              rw [hX, hDd]
              generalize b - a = v
              generalize axisPt 1 = k
              generalize u₁ - p₀ = e
              generalize u₂ - p₀ = e'
              fin_cases i <;> simp [det₃] <;> ring
            intro i; rw [this, c5, c6]; ring
          have k0 := cr 0
          have k1 := cr 1
          have k2 := cr 2
          simp only [axisPt, Pi.sub_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, mul_zero, mul_one] at k0 k1 k2
          have hX0 : X ≠ 0 := fun h => hD (by rw [k2, h, zero_mul])
          have l0 := (mul_eq_zero.1 k0.symm).resolve_left hX0
          have l1 := (mul_eq_zero.1 k1.symm).resolve_left hX0
          unfold turn
          rw [sub_eq_zero.1 l0, sub_eq_zero.1 l1]; ring
      · refine ⟨g₁ + g₂, ?_, ?_, ?_, c1⟩
        · simp [a1, a2]
        · simp [a3, a6]
        · simp [a4, a5]
    obtain ⟨f, f0, f1, f2, f3⟩ := key
    have hax : ∀ d, f (axisPt d) = d * f (axisPt 1) := fun d => by
      rw [show axisPt d = d • axisPt 1 by ext i; fin_cases i <;> simp [axisPt], map_smul,
        smul_eq_mul]
    have hfab : f b = f a := by rw [map_sub] at f0; linarith
    have hline : ∀ q ∈ segment ℝ a b, f q = f a := by
      intro q hq
      obtain ⟨κ, -, -, rfl⟩ := eq_line hq
      rw [map_add, map_smul, f0, smul_zero, add_zero]
    have fp := hline p₀ hp
    have free : ∀ d, f (axisPt d) < f a → ∀ s ∈ segment ℝ a b, ∀ t ∈ segment ℝ a b,
        ∀ m ∈ segment ℝ a b, ∀ η > 0,
        convexHull ℝ {s, t, beyond d m η} ∩ convexHull ℝ {p₀, u₁, u₂} ⊆ {p₀} := by
      intro d hd s hs t ht m hm η hη
      rintro w ⟨hw, hw'⟩
      obtain ⟨α, β, γ, h1, h2, h3, h4, h5⟩ := mem_tri.1 hw
      obtain ⟨α', β', γ', h1', h2', h3', h4', h5'⟩ := mem_tri.1 hw'
      have e1 : f w ≤ f a := by
        have : f (beyond d m η) < f a := by
          rw [beyond, map_sub, map_smul, map_smul, hline m hm, smul_eq_mul, smul_eq_mul]
          nlinarith
        rw [← h5, map_add, map_add, map_smul, map_smul, map_smul, hline s hs, hline t ht,
          smul_eq_mul, smul_eq_mul, smul_eq_mul]
        have h7 := mul_le_mul_of_nonneg_left this.le h3
        have h8 : α * f a + β * f a + γ * f a = f a := by rw [← add_mul, ← add_mul, h4, one_mul]
        linarith
      have e2 : f w = f a + β' * f (u₁ - p₀) + γ' * f (u₂ - p₀) := by
        rw [← h5', map_add, map_add, map_smul, map_smul, map_smul, map_sub, map_sub, fp,
          smul_eq_mul, smul_eq_mul, smul_eq_mul]
        linear_combination (f a) * h4'
      have e3 : 0 ≤ β' * f (u₁ - p₀) := mul_nonneg h2' f1.le
      have e4 : 0 ≤ γ' * f (u₂ - p₀) := mul_nonneg h3' f2.le
      have hβ : β' = 0 := (mul_eq_zero.1 (by linarith : β' * f (u₁ - p₀) = 0)).resolve_right f1.ne'
      have hγ : γ' = 0 := (mul_eq_zero.1 (by linarith : γ' * f (u₂ - p₀) = 0)).resolve_right f2.ne'
      subst hβ hγ
      rw [mem_singleton_iff, ← h5', show α' = 1 by linarith]; module
    rcases lt_or_gt_of_ne f3 with h | h
    · left
      filter_upwards [eventually_gt_atTop (f a / f (axisPt 1))] with d hd
      exact free d (by rw [hax]; rwa [div_lt_iff_of_neg h] at hd)
    · right
      filter_upwards [eventually_lt_atBot (f a / f (axisPt 1))] with d hd
      exact free d (by rw [hax]; rwa [lt_div_iff₀ h] at hd)

end QOU.MathlibExt.PL
