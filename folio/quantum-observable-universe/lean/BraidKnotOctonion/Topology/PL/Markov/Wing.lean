/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Exist

set_option autoImplicit false

/-!
# A fan on one edge never blocks another edge

The triangles of all fans on an edge `[a', b']` lie in planes through the line `a' b'`, on the side
of the axis. Such a set `O` is a **wing** (`Wing`). From a point `p` of another edge an axis point
that is clear of the whole wing always exists, for infinitely many heights (`Wing.clear`):

* if `p` lies on the side of the axis, let `κ` be the height at which the plane through `a', b', p`
  meets the axis. The segment from `p` to an axis point slightly above `κ` leaves that plane at
  once and does not reach the next plane of the wing;
* if `p` lies on the other side, or above or below the line, the segment to a very high axis point
  (or a very deep one) passes above (below) all planes of the wing.

So the throws on different edges can be chosen to be compatible with any given ones.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology Filter

/-- **The inequality behind the wing theorem.** `α, β` are the two affine functions of the plane
pencil at the end of the edge, `(1-γ) r + γ c` is a point of the thrown triangle. -/
theorem wing_real (α β B : ℝ) (hB : 0 < B) (H : Set ℝ) (hH : H.Finite) :
    ∃ u v : ℝ, u < v ∧ ∃ ε > 0, ∀ d ∈ Ioo u v, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ ρ' ∈ Icc (0 : ℝ) 1,
      ∀ η ∈ Ico 0 ε, ∀ γ ∈ Icc (0 : ℝ) 1,
      0 ≤ (1 - γ) * (ρ * β) + γ * ((1 + η) * B - η * (ρ' * β)) → ∀ κ ∈ H,
      ((1 - γ) * (ρ * α) + γ * ((1 + η) * (-(d * B)) - η * (ρ' * α))) +
        κ * ((1 - γ) * (ρ * β) + γ * ((1 + η) * B - η * (ρ' * β))) = 0 → γ = 0 := by
  obtain ⟨K, hK⟩ : ∃ K, ∀ κ ∈ H, |κ| ≤ K := by
    obtain ⟨K, hK⟩ := hH.isCompact.isBounded.exists_norm_le
    exact ⟨K, hK⟩
  rcases lt_trichotomy β 0 with hβ | rfl | hβ
  · -- the far side: very high axis points
    set F := |α| + |K| * (-β) with hF
    have hF0 : 0 ≤ F := add_nonneg (abs_nonneg _) (mul_nonneg (abs_nonneg _) (by linarith))
    set C := 2 * B - β with hC
    have hC0 : 0 < C := by linarith
    set G := (C * F + 1) / (-β) with hG
    have hG0 : 0 < G := div_pos (by positivity) (by linarith)
    have hGβ : G * (-β) = C * F + 1 := div_mul_cancel₀ _ (by linarith)
    set M := |K| + (G + F) / B with hM
    refine ⟨M, M + 1, by linarith, 1, one_pos, ?_⟩
    rintro d ⟨hd, -⟩ ρ ⟨hρ0, hρ1⟩ ρ' ⟨hρ0', hρ1'⟩ η ⟨hη0, hη1⟩ γ ⟨hγ0, hγ1⟩ hpos κ hκ h0
    by_contra hγ
    have hγ' : 0 < γ := lt_of_le_of_ne hγ0 (Ne.symm hγ)
    have hκ1 := (abs_le.1 (hK κ hκ))
    have hκ2 : κ ≤ |K| := hκ1.2.trans (le_abs_self K)
    have hκ3 : -|K| ≤ κ := by linarith [hκ1.1, le_abs_self K]
    -- the plane function at the end of the edge
    set f := α + κ * β with hf
    have hf1 : |f| ≤ F := by
      rw [hf, hF, abs_le]
      have c1 : κ * (-β) ≤ |K| * (-β) := mul_le_mul_of_nonneg_right hκ2 (by linarith)
      have c2 : -|K| * (-β) ≤ κ * (-β) := mul_le_mul_of_nonneg_right hκ3 (by linarith)
      constructor <;> linarith [neg_abs_le α, le_abs_self α]
    have hB1 : G + F < B * (d - κ) := by
      have : (G + F) / B < d - κ := by linarith
      rwa [div_lt_iff₀ hB, mul_comm] at this
    have e1 : (1 - γ) * ρ * f = γ * ((1 + η) * (B * (d - κ)) + η * ρ' * f) := by
      rw [hf]; linear_combination h0
    have h1 : γ * G < (1 - γ) * ρ * F + 0 := by
      have a1 : (1 - γ) * ρ * f ≤ (1 - γ) * ρ * F :=
        mul_le_mul_of_nonneg_left ((le_abs_self f).trans hf1) (mul_nonneg (by linarith) hρ0)
      have a2 : -F ≤ η * ρ' * f := by
        have b1 : η * ρ' ≤ 1 := mul_le_one₀ hη1.le hρ0' hρ1'
        have b2 : 0 ≤ η * ρ' := mul_nonneg hη0 hρ0'
        have b3 : η * ρ' * (-F) ≤ η * ρ' * f :=
          mul_le_mul_of_nonneg_left (by linarith [(abs_le.1 hf1).1]) b2
        have b4 : η * ρ' * F ≤ 1 * F := mul_le_mul_of_nonneg_right b1 hF0
        linarith
      have a3 : G + F < (1 + η) * (B * (d - κ)) := by
        have b1 : 0 ≤ η * (B * (d - κ)) := mul_nonneg hη0 (by linarith)
        linarith
      have a4 : γ * G < γ * ((1 + η) * (B * (d - κ)) + η * ρ' * f) :=
        mul_lt_mul_of_pos_left (by linarith) hγ'
      linarith
    have h2 : (1 - γ) * ρ * (-β) ≤ γ * C := by
      have a1 : (1 + η) * B - η * (ρ' * β) ≤ C := by
        have b1 : η * ρ' ≤ 1 := mul_le_one₀ hη1.le hρ0' hρ1'
        have b2 : η * ρ' * (-β) ≤ 1 * (-β) := mul_le_mul_of_nonneg_right b1 (by linarith)
        have b3 : η * B ≤ 1 * B := mul_le_mul_of_nonneg_right hη1.le hB.le
        rw [hC]; linarith
      have a2 := mul_le_mul_of_nonneg_left a1 hγ0
      linarith
    have h3 : (1 - γ) * ρ * (-β) * F ≤ γ * C * F := mul_le_mul_of_nonneg_right h2 hF0
    have h4 : γ * G * (-β) < ((1 - γ) * ρ * F + 0) * (-β) :=
      mul_lt_mul_of_pos_right h1 (by linarith)
    have h5 : γ * G * (-β) = γ * C * F + γ := by rw [mul_assoc, hGβ]; ring
    linarith
  · -- above, below, or on the line
    rcases le_or_gt α 0 with hα | hα
    · refine ⟨|K| + 1, |K| + 2, by linarith, B / (|α| + 1), by positivity, ?_⟩
      rintro d ⟨hd, -⟩ ρ ⟨hρ0, hρ1⟩ ρ' ⟨hρ0', hρ1'⟩ η ⟨hη0, hη1⟩ γ ⟨hγ0, hγ1⟩ - κ hκ h0
      by_contra hγ
      have hγ' : 0 < γ := lt_of_le_of_ne hγ0 (Ne.symm hγ)
      have hκ2 : κ ≤ |K| := (abs_le.1 (hK κ hκ)).2.trans (le_abs_self K)
      rw [lt_div_iff₀ (by positivity), abs_of_nonpos hα] at hη1
      have a1 : -(η * (ρ' * α)) < B := by
        have b1 : η * (-α) * ρ' ≤ η * (-α) * 1 :=
          mul_le_mul_of_nonneg_left hρ1' (mul_nonneg hη0 (by linarith))
        linarith
      have a2 : B < (1 + η) * (B * (d - κ)) := by
        have b1 : 0 < B * (d - κ - 1) := mul_pos hB (by linarith)
        have b2 : 0 ≤ η * (B * (d - κ)) := mul_nonneg hη0 (by linarith)
        linarith
      have a3 : (1 - γ) * (ρ * α) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by linarith) (mul_nonpos_of_nonneg_of_nonpos hρ0 hα)
      have a4 : γ * ((1 + η) * (B * (d - κ)) + η * (ρ' * α)) > 0 := mul_pos hγ' (by linarith)
      linarith
    · refine ⟨-|K| - 2, -|K| - 1, by linarith, B / (|α| + 1), by positivity, ?_⟩
      rintro d ⟨-, hd⟩ ρ ⟨hρ0, hρ1⟩ ρ' ⟨hρ0', hρ1'⟩ η ⟨hη0, hη1⟩ γ ⟨hγ0, hγ1⟩ - κ hκ h0
      by_contra hγ
      have hγ' : 0 < γ := lt_of_le_of_ne hγ0 (Ne.symm hγ)
      have hκ3 : -|K| ≤ κ := by linarith [(abs_le.1 (hK κ hκ)).1, le_abs_self K]
      rw [lt_div_iff₀ (by positivity), abs_of_pos hα] at hη1
      have a1 : η * (ρ' * α) < B := by
        have b1 : η * α * ρ' ≤ η * α * 1 :=
          mul_le_mul_of_nonneg_left hρ1' (mul_nonneg hη0 hα.le)
        linarith
      have a2 : B < (1 + η) * (B * (κ - d)) := by
        have b1 : 0 < B * (κ - d - 1) := mul_pos hB (by linarith)
        have b2 : 0 ≤ η * (B * (κ - d)) := mul_nonneg hη0 (by linarith)
        linarith
      have a3 : 0 ≤ (1 - γ) * (ρ * α) := mul_nonneg (by linarith) (mul_nonneg hρ0 hα.le)
      have a4 : γ * ((1 + η) * (B * (κ - d)) - η * (ρ' * α)) > 0 := mul_pos hγ' (by linarith)
      linarith
  · -- the side of the axis: slightly above the height of the end of the edge
    set κ₀ := -α / β with hκ₀
    have hα : α = -(κ₀ * β) := by rw [hκ₀, div_mul_cancel₀ _ hβ.ne']; ring
    obtain ⟨θ, hθ, hgap⟩ : ∃ θ > 0, ∀ κ ∈ H, κ ≤ κ₀ ∨ κ₀ + 2 * θ ≤ κ := by
      have : ∀ᶠ θ in 𝓝[>] (0 : ℝ), ∀ κ ∈ H, κ ≤ κ₀ ∨ κ₀ + 2 * θ ≤ κ := by
        rw [Filter.eventually_all_finite hH]
        intro κ _
        rcases le_or_gt κ κ₀ with h | h
        · exact Eventually.of_forall fun _ => Or.inl h
        · filter_upwards [Ioo_mem_nhdsGT (show 0 < (κ - κ₀) / 2 by linarith)] with θ hθ
          exact Or.inr (by linarith [hθ.2])
      obtain ⟨θ, h1, h2⟩ := (this.and self_mem_nhdsWithin).exists
      exact ⟨θ, h2, h1⟩
    refine ⟨κ₀, κ₀ + θ, by linarith, B / (2 * β), by positivity, ?_⟩
    rintro d ⟨hd, hd'⟩ ρ ⟨hρ0, hρ1⟩ ρ' ⟨hρ0', hρ1'⟩ η ⟨hη0, hη1⟩ γ ⟨hγ0, hγ1⟩ - κ hκ h0
    by_contra hγ
    have hγ' : 0 < γ := lt_of_le_of_ne hγ0 (Ne.symm hγ)
    rw [lt_div_iff₀ (by positivity)] at hη1
    have hx0 : 0 ≤ η * ρ' * β := by positivity
    have hx : 2 * (η * ρ' * β) < B := by
      have : η * β * ρ' ≤ η * β * 1 := mul_le_mul_of_nonneg_left hρ1' (mul_nonneg hη0 hβ.le)
      linarith
    have e1 : (1 - γ) * ρ * β * (κ - κ₀) +
        γ * ((1 + η) * B * (κ - d) - η * ρ' * β * (κ - κ₀)) = 0 := by
      rw [hα] at h0; linear_combination h0
    have hr : 0 ≤ (1 - γ) * ρ * β := mul_nonneg (mul_nonneg (by linarith) hρ0) hβ.le
    generalize η * ρ' * β = X at hx0 hx e1
    rcases hgap κ hκ with h | h
    · have a1 : (1 - γ) * ρ * β * (κ - κ₀) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hr (by linarith)
      have a2 : (1 + η) * B * (κ - d) - X * (κ - κ₀) < 0 := by
        have b1 : 0 ≤ η * B * (d - κ) := mul_nonneg (mul_nonneg hη0 hB.le) (by linarith)
        have b2 : 0 ≤ (B - X) * (κ₀ - κ) := mul_nonneg (by linarith) (by linarith)
        have b3 : 0 < B * (d - κ₀) := mul_pos hB (by linarith)
        linarith
      linarith [mul_neg_of_pos_of_neg hγ' a2]
    · have a1 : 0 ≤ (1 - γ) * ρ * β * (κ - κ₀) := mul_nonneg hr (by linarith)
      have a2 : 0 < (1 + η) * B * (κ - d) - X * (κ - κ₀) := by
        have b1 : 0 ≤ η * B * (κ - d) := mul_nonneg (mul_nonneg hη0 hB.le) (by linarith)
        have b2 : 0 < (B - 2 * X) * (κ - κ₀) := mul_pos (by linarith) (by linarith)
        have b3 : 0 < B * (κ + κ₀ - 2 * d) := mul_pos hB (by linarith)
        linarith
      linarith [mul_pos hγ' a2]

/-- The first function of the pencil of planes through the line `a b`. -/
def penA (a b z : Fin 3 → ℝ) : ℝ := det₃ (b - a) (-a) (z - a)

/-- The second function: positive on the side of the axis when `[a, b]` turns negatively. -/
def penB (a b z : Fin 3 → ℝ) : ℝ := (b 1 - a 1) * (z 0 - a 0) - (b 0 - a 0) * (z 1 - a 1)

variable {a b a' b' c m p q r s t z : Fin 3 → ℝ} {d d₁ η κ κ' ν : ℝ}
  {l l' : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {O O' : Set (Fin 3 → ℝ)} {H H' : Set ℝ}

lemma det_pen (d : ℝ) (z : Fin 3 → ℝ) :
    det₃ (b - a) (axisPt d - a) (z - a) = penA a b z + d * penB a b z := by
  simp only [penA, penB, det₃, axisPt, Pi.sub_apply, Pi.neg_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  ring

lemma penA_axisPt (d : ℝ) : penA a b (axisPt d) = -(d * -turn a b) := by
  simp only [penA, turn, det₃, axisPt, Pi.sub_apply, Pi.neg_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  ring

lemma penB_axisPt (d : ℝ) : penB a b (axisPt d) = -turn a b := by
  simp only [penB, turn, axisPt, Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

lemma penA_comb (α β : ℝ) (y z : Fin 3 → ℝ) (h : α + β = 1) :
    penA a b (α • y + β • z) = α * penA a b y + β * penA a b z := by
  obtain rfl : α = 1 - β := by linarith
  simp only [penA, det₃, Pi.sub_apply, Pi.neg_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

lemma penB_comb (α β : ℝ) (y z : Fin 3 → ℝ) (h : α + β = 1) :
    penB a b (α • y + β • z) = α * penB a b y + β * penB a b z := by
  obtain rfl : α = 1 - β := by linarith
  simp only [penB, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

lemma penA_pt (κ : ℝ) : penA a b (pt a b κ) = 0 := by
  simp only [penA, pt, det₃, Pi.sub_apply, Pi.neg_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

lemma penB_pt (κ : ℝ) : penB a b (pt a b κ) = 0 := by
  simp only [penB, pt, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- **A wing of the edge `[a, b]`**: a closed set on the side of the axis, in the planes through
`a, b` that meet the axis in the heights of `H`. -/
structure Wing (a b : Fin 3 → ℝ) (H : Set ℝ) (O : Set (Fin 3 → ℝ)) : Prop where
  fin : H.Finite
  closed : IsClosed O
  side : ∀ z ∈ O, 0 ≤ penB a b z
  plane : ∀ z ∈ O, ∃ κ ∈ H, penA a b z + κ * penB a b z = 0

lemma Wing.union (h : Wing a b H O) (h' : Wing a b H' O') : Wing a b (H ∪ H') (O ∪ O') :=
  ⟨h.fin.union h'.fin, h.closed.union h'.closed,
    fun z hz => hz.elim (h.side z) (h'.side z),
    fun z hz => hz.elim (fun hz => (h.plane z hz).imp fun _ h => ⟨Or.inl h.1, h.2⟩)
      fun hz => (h'.plane z hz).imp fun _ h => ⟨Or.inr h.1, h.2⟩⟩

lemma beyond_comb (hm : m = (1 - κ) • p + κ • q) : beyond d m η =
    (1 + η) • axisPt d - η • ((1 - κ) • p + κ • q) := by rw [beyond, hm]

/-- **A wing blocks no point outside it, and no edge that touches it in a point of its line.** For
infinitely many heights the axis point is clear. -/
theorem Wing.clear (hO : Wing a' b' H O) (hab' : turn a' b' < 0)
    (h : p ∉ O ∨ ((p = a ∨ p = b) ∧ ∃ κ, p = pt a' b' κ)) :
    ∃ u v : ℝ, u < v ∧ ∀ d₁ ∈ Ioo u v, Clear O a b d₁ p := by
  have hB : 0 < -turn a' b' := by linarith
  rcases h with h | ⟨h, κ, hκ⟩
  · obtain ⟨u, v, huv, ε, hε, H'⟩ := wing_real (penA a' b' p) (penB a' b' p) _ hB H hO.fin
    refine ⟨u, v, huv, fun d₁ hd => clear_of_disjoint hO.closed (Set.disjoint_left.2 ?_)⟩
    rintro z ⟨α, γ, h1, h2, h3, rfl⟩ hz
    obtain rfl : α = 1 - γ := by linarith
    obtain ⟨κ, hκ, h5⟩ := hO.plane _ hz
    have h4 := hO.side _ hz
    rw [penB_comb _ _ _ _ h3, penB_axisPt] at h4 h5
    rw [penA_comb _ _ _ _ h3, penA_axisPt] at h5
    have := H' d₁ hd 1 ⟨zero_le_one, le_rfl⟩ 0 ⟨le_rfl, zero_le_one⟩ 0 ⟨le_rfl, hε⟩ γ
      ⟨h2, by linarith⟩ (by linear_combination h4) κ hκ (by linear_combination h5)
    subst this
    refine h ?_
    have e : (1 - (0 : ℝ)) • p + (0 : ℝ) • axisPt d₁ = p := by module
    rwa [e] at hz
  · -- the other end of the edge
    obtain ⟨w, hw⟩ : ∃ w, segment ℝ a b = segment ℝ p w := by
      rcases h with rfl | rfl
      · exact ⟨b, rfl⟩
      · exact ⟨a, segment_symm ℝ _ _⟩
    obtain ⟨u, v, huv, ε, hε, H'⟩ := wing_real (penA a' b' w) (penB a' b' w) _ hB H hO.fin
    refine ⟨u, v, huv, fun d₁ hd => ?_⟩
    have pA : penA a' b' p = 0 := by rw [hκ, penA_pt]
    have pB : penB a' b' p = 0 := by rw [hκ, penB_pt]
    refine ⟨min ε (min (d₁ - u) (v - d₁)), lt_min hε (lt_min (by linarith [hd.1])
      (by linarith [hd.2])), fun d s t m η hd' hs ht hm _ _ _ h4 h5 => ?_⟩
    rw [lt_min_iff, lt_min_iff] at hd' h5
    rw [hw] at hs ht hm ⊢
    rintro z ⟨hz, hzO⟩
    -- `z = (1 - γ) r + γ c` with `r` on the edge
    obtain ⟨r, hr, γ, hγ0, hγ1, rfl⟩ : ∃ r ∈ segment ℝ p w, ∃ γ : ℝ, 0 ≤ γ ∧ γ ≤ 1 ∧
        (1 - γ) • r + γ • beyond d m η = z := by
      obtain ⟨α, β, γ, h1, h2, h3, h6, rfl⟩ := mem_tri.1 hz
      by_cases hγ : γ = 1
      · refine ⟨s, hs, 1, zero_le_one, le_rfl, ?_⟩
        obtain rfl : α = 0 := by linarith
        obtain rfl : β = 0 := by linarith
        rw [hγ]; module
      · have hγ' : 0 < 1 - γ := lt_of_le_of_ne (by linarith) (fun h => hγ (by linarith))
        refine ⟨(α / (1 - γ)) • s + (β / (1 - γ)) • t, convex_segment p w hs ht
          (div_nonneg h1 hγ'.le) (div_nonneg h2 hγ'.le)
          (by rw [← add_div, div_eq_one_iff_eq hγ'.ne']; linarith), γ, h3, by linarith, ?_⟩
        rw [smul_add, smul_smul, smul_smul, mul_div_cancel₀ _ hγ'.ne', mul_div_cancel₀ _ hγ'.ne']
    obtain ⟨ρ₀, ρ, r1, r2, r3, rfl⟩ := id hr
    obtain ⟨μ₀, μ, m1, m2, m3, rfl⟩ := id hm
    have cA : penA a' b' (beyond d (μ₀ • p + μ • w) η) =
        (1 + η) * (-(d * -turn a' b')) - η * (μ * penA a' b' w) := by
      rw [show beyond d (μ₀ • p + μ • w) η = (1 + η) • axisPt d + (-η) • (μ₀ • p + μ • w) by
        unfold beyond; module, penA_comb _ _ _ _ (by ring), penA_axisPt, penA_comb _ _ _ _ m3, pA]
      ring
    have cB : penB a' b' (beyond d (μ₀ • p + μ • w) η) =
        (1 + η) * (-turn a' b') - η * (μ * penB a' b' w) := by
      rw [show beyond d (μ₀ • p + μ • w) η = (1 + η) • axisPt d + (-η) • (μ₀ • p + μ • w) by
        unfold beyond; module, penB_comb _ _ _ _ (by ring), penB_axisPt, penB_comb _ _ _ _ m3, pB]
      ring
    obtain ⟨κ, hκ, h7⟩ := hO.plane _ hzO
    have h8 := hO.side _ hzO
    rw [penB_comb _ _ _ _ (by ring), penB_comb _ _ _ _ r3, pB, cB] at h7 h8
    rw [penA_comb _ _ _ _ (by ring), penA_comb _ _ _ _ r3, pA, cA] at h7
    have hdI : d ∈ Ioo u v := by
      have := abs_lt.1 hd'.2.1; have := abs_lt.1 hd'.2.2
      constructor <;> linarith [(abs_lt.1 hd'.2.1).1, (abs_lt.1 hd'.2.2).2]
    have := H' d hdI ρ ⟨r2, by linarith⟩ μ ⟨m2, by linarith⟩ η ⟨h4.le, h5.1⟩ γ ⟨hγ0, hγ1⟩
      (by linear_combination h8) κ hκ (by linear_combination h7)
    subst this
    have e : (1 - (0 : ℝ)) • (ρ₀ • p + ρ • w) + (0 : ℝ) • beyond d (μ₀ • p + μ • w) η =
      ρ₀ • p + ρ • w := by module
    rw [e]; exact hr

end QOU.MathlibExt.PL
