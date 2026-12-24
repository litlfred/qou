/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Tent
import BraidKnotOctonion.Topology.PL.ConnectedSum.Reverse

set_option autoImplicit false

/-!
# A tent over a triangle

Take a triangle `a, b, c` and coordinates in which it is `{w = 0, 0 ≤ v ≤ 1 - 2 |s|}`, with `a, b, c` at `s = -1/2, 1/2, 0`
(`Coords`). For a large number `N` the convex set `Inside N` given by

`1 ± 2 s ± N w + N v > 0` and `1 ± 2 s ± N w - N / (N + 1) v > 0`

is close to the triangle. `IsDelta.exists_outside` : if a link has a Δ-move across the triangle, then for large `N` the edges of the link other
than `[a, b]` do not meet `Inside N`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- Coordinates for the triangle `a, b, c`. -/
structure Coords (a b c : Fin 3 → ℝ) where
  U : (Fin 3 → ℝ) →ₗ[ℝ] ℝ
  V : (Fin 3 → ℝ) →ₗ[ℝ] ℝ
  W : (Fin 3 → ℝ) →ₗ[ℝ] ℝ
  Ub : U (b - a) = 1
  Vb : V (b - a) = 0
  Wb : W (b - a) = 0
  Uc : U (c - a) = 0
  Vc : V (c - a) = 1
  Wc : W (c - a) = 0
  eq_zero : ∀ x, U x = 0 → V x = 0 → W x = 0 → x = 0

/-- A triangle that is not degenerate has coordinates. -/
theorem exists_coords {a b c : Fin 3 → ℝ} (h : Frame ℝ a b c) : Nonempty (Coords a b c) := by
  have hli : LinearIndependent ℝ ![b - a, c - a] := LinearIndependent.pair_iff.2 fun s t e => h s t e
  have h1 : Submodule.span ℝ (Set.range ![b - a, c - a]) ≠ ⊤ := fun e => by
    have h2 := finrank_span_le_card (R := ℝ) (Set.range ![b - a, c - a])
    rw [e, finrank_top, Module.finrank_fin_fun] at h2
    have h3 := (Set.toFinset_card _).trans_le (Fintype.card_range_le ![b - a, c - a])
    rw [Fintype.card_fin] at h3
    omega
  obtain ⟨n, hn⟩ : ∃ n, n ∉ Submodule.span ℝ (Set.range ![b - a, c - a]) := by
    by_contra hcon
    push_neg at hcon
    exact h1 (eq_top_iff.2 fun x _ => hcon x)
  have hl := linearIndependent_fin_snoc.2 ⟨hli, hn⟩
  let B := basisOfLinearIndependentOfCardEqFinrank hl (by simp)
  have b0 : B 0 = b - a := by simp only [B, coe_basisOfLinearIndependentOfCardEqFinrank]; rfl
  have b1 : B 1 = c - a := by simp only [B, coe_basisOfLinearIndependentOfCardEqFinrank]; rfl
  refine ⟨⟨B.coord 0, B.coord 1, B.coord 2, ?_, ?_, ?_, ?_, ?_, ?_, fun x h0 h1 h2 => ?_⟩⟩
  · rw [← b0]; simp
  · rw [← b0]; simp
  · rw [← b0]; simp
  · rw [← b1]; simp
  · rw [← b1]; simp
  · rw [← b1]; simp
  · refine B.ext_elem fun i => ?_
    rw [map_zero, Finsupp.zero_apply]
    fin_cases i
    exacts [h0, h1, h2]

namespace Coords

variable {a b c : Fin 3 → ℝ} (C : Coords a b c)

/-- `1 + 2 s`, for `σ = 1`, and `1 - 2 s`, for `σ = -1`. -/
def A (σ : ℝ) (x : Fin 3 → ℝ) : ℝ := 1 + σ * (2 * C.U (x - a) + C.V (x - a) - 1)

/-- The convex set around the triangle. -/
def Inside (N : ℝ) (x : Fin 3 → ℝ) : Prop := ∀ σ ∈ ({1, -1} : Set ℝ), ∀ τ ∈ ({1, -1} : Set ℝ),
  0 < C.A σ x + τ * (N * C.W (x - a)) + N * C.V (x - a) ∧ 0 < C.A σ x + τ * (N * C.W (x - a)) - N / (N + 1) * C.V (x - a)

variable {C}

lemma mem_triangle {x : Fin 3 → ℝ} (h1 : C.W (x - a) = 0) (h2 : 0 ≤ C.V (x - a)) (h3 : C.V (x - a) ≤ C.A 1 x) (h4 : C.V (x - a) ≤ C.A (-1) x) :
    x ∈ convexHull ℝ {a, b, c} := by
  have e : x = (1 - C.U (x - a) - C.V (x - a)) • a + C.U (x - a) • b + C.V (x - a) • c := by
    have : x - a - (C.U (x - a) • (b - a) + C.V (x - a) • (c - a)) = 0 := by
      apply C.eq_zero <;> simp only [map_sub C.U (x - a), map_sub C.V (x - a), map_sub C.W (x - a), map_add, map_smul, C.Ub, C.Vb, C.Wb, C.Uc,
        C.Vc, C.Wc, h1, smul_eq_mul] <;> ring
    rw [sub_eq_zero, sub_eq_iff_eq_add] at this
    conv_lhs => rw [this]
    module
  unfold A at h3 h4
  have hs : ∀ y ∈ ({a, b, c} : Set (Fin 3 → ℝ)), y ∈ convexHull ℝ {a, b, c} := fun y hy => subset_convexHull ℝ _ hy
  have key := (convex_convexHull ℝ ({a, b, c} : Set (Fin 3 → ℝ))).sum_mem (t := Finset.univ)
    (w := ![1 - C.U (x - a) - C.V (x - a), C.U (x - a), C.V (x - a)]) (z := ![a, b, c])
    (fun i _ => by
      fin_cases i
      · change 0 ≤ 1 - C.U (x - a) - C.V (x - a); linarith
      · change 0 ≤ C.U (x - a); linarith
      · exact h2)
    (by rw [Fin.sum_univ_three]; change 1 - C.U (x - a) - C.V (x - a) + C.U (x - a) + C.V (x - a) = 1; ring)
    (fun i _ => by
      fin_cases i
      exacts [hs a (by simp), hs b (by simp), hs c (by simp)])
  rw [Fin.sum_univ_three] at key
  rw [e]; exact key

lemma Inside.bounds {N : ℝ} (hN : 1 ≤ N) {x : Fin 3 → ℝ} (h : C.Inside N x) {σ : ℝ} (hσ : σ ∈ ({1, -1} : Set ℝ)) :
    0 < C.A σ x ∧ N * |C.W (x - a)| < C.A σ x ∧ -(N * C.V (x - a)) < C.A σ x ∧ N * (C.V (x - a) - C.A σ x) < C.A σ x := by
  obtain ⟨h1, h2⟩ := h σ hσ 1 (Or.inl rfl)
  obtain ⟨h3, h4⟩ := h σ hσ (-1) (Or.inr rfl)
  set A := C.A σ x
  set w := C.W (x - a)
  set v := C.V (x - a)
  have hr : N / (N + 1) * (N + 1) = N := div_mul_cancel₀ _ (by linarith)
  set r := N / (N + 1)
  have hN1 : 0 < N + 1 := by linarith
  have h2' := mul_pos h2 hN1
  have h4' := mul_pos h4 hN1
  have e2 : (A + 1 * (N * w) - r * v) * (N + 1) = (N + 1) * A + (N + 1) * (N * w) - N * v := by linear_combination (-v) * hr
  have e4 : (A + -1 * (N * w) - r * v) * (N + 1) = (N + 1) * A - (N + 1) * (N * w) - N * v := by linear_combination (-v) * hr
  rw [e2] at h2'
  rw [e4] at h4'
  have p1 : 0 < A + N * w := by
    refine (mul_pos_iff_of_pos_right (show 0 < N + 2 by linarith)).1 ?_
    have : (A + N * w) * (N + 2) = (N + 1) * A + (N + 1) * (N * w) + (A + N * w) := by ring
    linarith
  have p2 : 0 < A - N * w := by
    refine (mul_pos_iff_of_pos_right (show 0 < N + 2 by linarith)).1 ?_
    have : (A - N * w) * (N + 2) = (N + 1) * A - (N + 1) * (N * w) + (A - N * w) := by ring
    linarith
  refine ⟨by linarith, ?_, by linarith, ?_⟩
  · rw [← abs_of_pos (show 0 < N by linarith), ← abs_mul, abs_lt]
    exact ⟨by linarith, by linarith⟩
  · have : N * (v - A) = N * v - N * A := by ring
    linarith

/-- A direction that does not point into the triangle does not point into `Inside N` for large `N`. -/
lemma exists_direction {α w v : ℝ} (h : ¬(w = 0 ∧ 0 ≤ v ∧ v ≤ α)) :
    ∃ N₀ : ℝ, ∀ N ≥ N₀, ¬(0 < α ∧ N * |w| < α ∧ -(N * v) < α ∧ N * (v - α) < α) := by
  have main : ∀ δ : ℝ, 0 < δ → ∀ N ≥ |α| / δ, ¬N * δ < α := fun δ hδ N hN h => by
    have := (div_le_iff₀ hδ).1 hN
    linarith [le_abs_self α]
  by_cases hw : w = 0
  · by_cases hv : 0 ≤ v
    · have : 0 < v - α := by by_contra hc; exact h ⟨hw, hv, by linarith⟩
      exact ⟨_, fun N hN h' => main _ this N hN h'.2.2.2⟩
    · push_neg at hv
      exact ⟨_, fun N hN h' => main (-v) (by linarith) N hN (by have := h'.2.2.1; linarith)⟩
  · exact ⟨_, fun N hN h' => main |w| (abs_pos.2 hw) N hN h'.2.1⟩

variable (C)

lemma A_add_smul (σ τ : ℝ) (p e : Fin 3 → ℝ) : C.A σ (p + τ • e) = C.A σ p + τ * (σ * (2 * C.U e + C.V e)) := by
  unfold A
  simp only [map_sub, map_add, map_smul, smul_eq_mul]; ring

lemma A_left : C.A 1 a = 0 ∧ C.A (-1) a = 2 := by
  unfold A; simp only [sub_self, map_zero]; constructor <;> norm_num

lemma A_right : C.A 1 b = 2 ∧ C.A (-1) b = 0 := by
  unfold A; rw [C.Ub, C.Vb]; constructor <;> norm_num

/-- **An edge at the corner `a` or `b`**, that does not go into the triangle. -/
lemma exists_outside_corner {p e : Fin 3 → ℝ} (hp : p = a ∨ p = b) (h : ∀ τ : ℝ, 0 < τ → τ ≤ 1 → p + τ • e ∉ convexHull ℝ {a, b, c}) :
    ∃ N₀ : ℝ, ∀ N ≥ N₀, ∀ τ : ℝ, 0 ≤ τ → ¬C.Inside N (p + τ • e) := by
  obtain ⟨σ, hσ, h1, h2, h3, h4⟩ : ∃ σ ∈ ({1, -1} : Set ℝ), C.A σ p = 0 ∧ C.A (-σ) p = 2 ∧ C.V (p - a) = 0 ∧ C.W (p - a) = 0 := by
    rcases hp with rfl | rfl
    · exact ⟨1, Or.inl rfl, C.A_left.1, C.A_left.2, by simp, by simp⟩
    · exact ⟨-1, Or.inr rfl, C.A_right.2, by rw [neg_neg]; exact C.A_right.1, C.Vb, C.Wb⟩
  set α := σ * (2 * C.U e + C.V e) with hα
  have eA : ∀ τ : ℝ, C.A σ (p + τ • e) = τ * α := fun τ => by rw [C.A_add_smul, h1, zero_add]
  have eA' : ∀ τ : ℝ, C.A (-σ) (p + τ • e) = 2 - τ * α := fun τ => by rw [C.A_add_smul, h2, hα]; ring
  have eV : ∀ τ : ℝ, C.V (p + τ • e - a) = τ * C.V e := fun τ => by rw [add_sub_right_comm, map_add, h3, map_smul, smul_eq_mul, zero_add]
  have eW : ∀ τ : ℝ, C.W (p + τ • e - a) = τ * C.W e := fun τ => by rw [add_sub_right_comm, map_add, h4, map_smul, smul_eq_mul, zero_add]
  have hdir : ¬(C.W e = 0 ∧ 0 ≤ C.V e ∧ C.V e ≤ α) := by
    rintro ⟨k1, k2, k3⟩
    have hpos : 0 < 1 + α := by linarith
    have ht : (1 + α)⁻¹ * α ≤ 1 := by
      have : (1 + α)⁻¹ * (1 + α) = 1 := inv_mul_cancel₀ hpos.ne'
      have h0 : 0 < (1 + α)⁻¹ := inv_pos.2 hpos
      linarith [mul_add (1 + α)⁻¹ 1 α]
    have ht0 : 0 < (1 + α)⁻¹ := inv_pos.2 hpos
    have ht1 : (1 + α)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith)
    refine h _ ht0 ht1 ?_
    have g1 := mul_le_mul_of_nonneg_left k3 ht0.le
    have g2 : C.V (p + (1 + α)⁻¹ • e - a) ≤ C.A σ (p + (1 + α)⁻¹ • e) := by rw [eV, eA]; exact g1
    have g3 : C.V (p + (1 + α)⁻¹ • e - a) ≤ C.A (-σ) (p + (1 + α)⁻¹ • e) := by rw [eV, eA']; linarith
    refine mem_triangle (C := C) (by rw [eW, k1, mul_zero]) (by rw [eV]; exact mul_nonneg ht0.le k2) ?_ ?_
    · rcases hσ with rfl | rfl; exacts [g2, by rwa [neg_neg] at g3]
    · rcases hσ with rfl | rfl; exacts [g3, g2]
  obtain ⟨N₀, hN₀⟩ := exists_direction hdir
  refine ⟨max 1 N₀, fun N hN τ hτ hI => hN₀ N ((le_max_right _ _).trans hN) ?_⟩
  obtain ⟨b1, b2, b3, b4⟩ := hI.bounds ((le_max_left _ _).trans hN) hσ
  rw [eA] at b1 b2 b3 b4
  rw [eW, abs_mul, abs_of_nonneg hτ] at b2
  rw [eV] at b3 b4
  have hτ' : 0 < τ := lt_of_le_of_ne hτ fun h => by rw [← h, zero_mul] at b1; exact lt_irrefl _ b1
  refine ⟨(mul_pos_iff_of_pos_left hτ').1 b1, lt_of_mul_lt_mul_left ?_ hτ, lt_of_mul_lt_mul_left ?_ hτ, lt_of_mul_lt_mul_left ?_ hτ⟩
  · linarith [mul_left_comm τ N |C.W e|]
  · linarith [mul_left_comm τ N (C.V e), mul_neg τ (N * C.V e)]
  · have : τ * (N * (C.V e - α)) = N * (τ * C.V e - τ * α) := by ring
    linarith

/-- **An edge that does not meet the triangle.** -/
lemma exists_outside_far {p q : Fin 3 → ℝ} (h : ∀ x ∈ segment ℝ p q, x ∉ convexHull ℝ {a, b, c}) :
    ∃ N₀ : ℝ, ∀ N ≥ N₀, ∀ x ∈ segment ℝ p q, ¬C.Inside N x := by
  let θ : (Fin 3 → ℝ) → ℝ := fun x => max |C.W (x - a)| (max (-C.V (x - a)) (max (C.V (x - a) - C.A 1 x) (C.V (x - a) - C.A (-1) x)))
  have cont : ∀ ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, Continuous fun x => ψ (x - a) := fun ψ =>
    ψ.continuous_of_finiteDimensional.comp (continuous_id.sub continuous_const)
  have cA : ∀ σ, Continuous (C.A σ) := fun σ =>
    continuous_const.add (continuous_const.mul ((((continuous_const.mul (cont C.U)).add (cont C.V))).sub continuous_const))
  have hθ : Continuous θ := (cont C.W).abs.max ((cont C.V).neg.max (((cont C.V).sub (cA 1)).max ((cont C.V).sub (cA (-1)))))
  have hcomp : IsCompact (segment ℝ p q) := by rw [← convexHull_pair]; exact (Set.toFinite _).isCompact_convexHull
  obtain ⟨x₀, hx₀, hmin⟩ := hcomp.exists_isMinOn ⟨p, left_mem_segment ℝ p q⟩ hθ.continuousOn
  have hpos : 0 < θ x₀ := by
    by_contra hcon
    push_neg at hcon
    obtain ⟨g1, g2⟩ := max_le_iff.1 hcon
    obtain ⟨g2, g3⟩ := max_le_iff.1 g2
    obtain ⟨g3, g4⟩ := max_le_iff.1 g3
    exact h x₀ hx₀ (mem_triangle (abs_nonpos_iff.1 g1) (by linarith) (by linarith) (by linarith))
  refine ⟨max 1 (2 / θ x₀), fun N hN x hx hI => ?_⟩
  have hN1 : 1 ≤ N := (le_max_left _ _).trans hN
  have hN2 : 2 ≤ N * θ x₀ := (div_le_iff₀ hpos).1 ((le_max_right _ _).trans hN)
  obtain ⟨b1, b2, b3, b4⟩ := hI.bounds hN1 (Or.inl rfl)
  obtain ⟨c1, c2, c3, c4⟩ := hI.bounds hN1 (Or.inr rfl)
  have hsum : C.A 1 x + C.A (-1) x = 2 := by unfold A; ring
  have hlt : N * θ x < 2 := by
    have hN0 : 0 ≤ N := by linarith
    simp only [θ, mul_max_of_nonneg _ _ hN0]
    refine max_lt (by linarith) (max_lt ?_ (max_lt (by linarith) (by linarith)))
    rw [mul_neg]; linarith
  have := mul_le_mul_of_nonneg_left (isMinOn_iff.1 hmin x hx) (by linarith : (0 : ℝ) ≤ N)
  linarith

end Coords

/-- **The other edges stay outside.** -/
theorem PolygonalLink.IsDelta.exists_outside {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} {a b c : Fin 3 → ℝ} (h : IsDelta L L' a b c) (C : Coords a b c) :
    ∃ N₀ : ℝ, ∀ N ≥ N₀, ∀ f ∈ L.dedges, f ≠ (a, b) → ∀ x ∈ segment ℝ f.1 f.2, ¬C.Inside N x := by
  have one : ∀ f ∈ L.dedges, f ≠ (a, b) → ∃ N₀ : ℝ, ∀ N ≥ N₀, ∀ x ∈ segment ℝ f.1 f.2, ¬C.Inside N x := by
    rintro ⟨p, q⟩ hf hne
    have meet : ∀ x ∈ segment ℝ p q, x ∈ convexHull ℝ {a, b, c} → (x = b ∧ x = p) ∨ (x = a ∧ x = q) := fun x hx hx' =>
      L.dedges_meet h.mem hf (Ne.symm hne) (h.tri _ hf ⟨hx', hx⟩) hx
    have hpq : p ≠ q := PolygonalLink.dedges_ne hf
    have two : ¬(p = b ∧ q = a) := by
      rintro ⟨rfl, rfl⟩
      have h1 := segment_subset_convexHull (𝕜 := ℝ) (s := {q, p, c}) (x := p) (y := q) (by simp) (by simp)
      have hm : midpoint ℝ p q ∈ segment ℝ p q := midpoint_mem_segment p q
      rcases meet _ hm (h1 hm) with ⟨-, h2⟩ | ⟨-, h2⟩
      exacts [hpq ((midpoint_eq_left_iff ℝ).1 h2), hpq ((midpoint_eq_right_iff ℝ).1 h2)]
    have line : ∀ r s : Fin 3 → ℝ, ∀ x ∈ segment ℝ r s, ∃ τ : ℝ, 0 ≤ τ ∧ τ ≤ 1 ∧ r + τ • (s - r) = x := by
      rintro r s x hx
      rw [segment_eq_image'] at hx
      obtain ⟨τ, ⟨t0, t1⟩, rfl⟩ := hx
      exact ⟨τ, t0, t1, rfl⟩
    have line' : ∀ r s : Fin 3 → ℝ, ∀ τ : ℝ, 0 < τ → τ ≤ 1 → r + τ • (s - r) ∈ segment ℝ r s := fun r s τ t0 t1 => by
      rw [segment_eq_image']; exact ⟨τ, ⟨t0.le, t1⟩, rfl⟩
    have nz : ∀ r s : Fin 3 → ℝ, r ≠ s → ∀ τ : ℝ, 0 < τ → r + τ • (s - r) ≠ r := fun r s hrs τ t0 e => by
      rw [add_eq_left, smul_eq_zero] at e
      exact e.elim t0.ne' fun e => hrs (sub_eq_zero.1 e).symm
    by_cases hpb : p = b
    · obtain ⟨N₀, hN₀⟩ := C.exists_outside_corner (p := p) (e := q - p) (Or.inr hpb) fun τ t0 t1 hx => by
        rcases meet _ (line' p q τ t0 t1) hx with ⟨-, h2⟩ | ⟨h2, h3⟩
        exacts [nz p q hpq τ t0 h2, two ⟨hpb, h3.symm.trans h2⟩]
      refine ⟨N₀, fun N hN x hx => ?_⟩
      obtain ⟨τ, t0, -, rfl⟩ := line p q x hx
      exact hN₀ N hN τ t0
    by_cases hqa : q = a
    · obtain ⟨N₀, hN₀⟩ := C.exists_outside_corner (p := q) (e := p - q) (Or.inl hqa) fun τ t0 t1 hx => by
        have hx2 : q + τ • (p - q) ∈ segment ℝ p q := by rw [segment_symm]; exact line' q p τ t0 t1
        rcases meet _ hx2 hx with ⟨h2, h3⟩ | ⟨-, h2⟩
        exacts [hpb (h3.symm.trans h2), nz q p hpq.symm τ t0 h2]
      refine ⟨N₀, fun N hN x hx => ?_⟩
      simp only [segment_symm ℝ p q] at hx
      obtain ⟨τ, t0, -, rfl⟩ := line q p x hx
      exact hN₀ N hN τ t0
    · exact C.exists_outside_far fun x hx hx' => by
        rcases meet x hx hx' with ⟨h2, h3⟩ | ⟨h2, h3⟩
        exacts [hpb (h3.symm.trans h2), hqa (h3.symm.trans h2)]
  choose! F hF using one
  obtain ⟨M, hM⟩ := (L.dedges_finite.image F).bddAbove
  exact ⟨M, fun N hN f hf hne => hF f hf hne N ((hM ⟨f, hf, rfl⟩).trans hN)⟩

end QOU.MathlibExt.PL
