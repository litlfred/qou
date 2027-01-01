/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Drum
import BraidKnotOctonion.Topology.PL.Schoenflies.CutSphere
import Mathlib.Algebra.Polynomial.Roots

set_option autoImplicit false

/-!
# A flat triangulated surface is determined by its boundary

`area_eq_of_bd`: let two sets of triangles lie in one plane, each a complex with coherent orientations. If they
have the same directed boundary edges, then they cover the same points. (No two triangles of one set may have the same
vertices.)

**Why.** For a point `x` of the plane in general position count the directed edges that cross a fixed ray from `x`,
with sign (`cross`). The three edges of a triangle give `±1` if `x` is inside and `0` if not (`cross_triangle`). In
the sum over a complex the inner edges cancel (`sum_cross`), so the sum depends on the boundary only. At most one
triangle contains `x`, so the sum is not zero exactly if `x` is covered. Points in general position are dense in each
triangle (`exists_generic`), and the covered sets are closed.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

section cross

/-- Twice the signed area of the triangle `x a b` in the coordinates `X`, `Y`. -/
def areaAt (X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (x a b : Fin 3 → ℝ) : ℝ :=
  (X a - X x) * (Y b - Y x) - (X b - X x) * (Y a - Y x)

variable (X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ)

lemma areaAt_swap (x a b : Fin 3 → ℝ) : areaAt X Y x b a = -areaAt X Y x a b := by unfold areaAt; ring

/-- The signed crossing of the edge from `a` to `b` with the ray from `x`. -/
noncomputable def cross (x a b : Fin 3 → ℝ) : ℤ :=
  if Y a < Y x ∧ Y x < Y b ∧ 0 < areaAt X Y x a b then 1
  else if Y b < Y x ∧ Y x < Y a ∧ areaAt X Y x a b < 0 then -1 else 0

lemma cross_swap (x a b : Fin 3 → ℝ) : cross X Y x b a = -cross X Y x a b := by
  unfold cross
  rw [areaAt_swap X Y x a b]
  simp only [Left.neg_pos_iff, Left.neg_neg_iff]
  split_ifs with h1 h2 h2 <;> first | rfl | (exfalso; linarith [h1.1, h1.2.1, h2.1, h2.2.1])

variable {X Y}

/-- **The crossings of the three edges of a triangle.** -/
lemma cross_triangle {x a b c : Fin 3 → ℝ} (ha : Y a ≠ Y x) (hb : Y b ≠ Y x) (hc : Y c ≠ Y x)
    (h1 : areaAt X Y x a b ≠ 0) (h2 : areaAt X Y x b c ≠ 0) (h3 : areaAt X Y x c a ≠ 0) :
    ((0 < areaAt X Y x a b ∧ 0 < areaAt X Y x b c ∧ 0 < areaAt X Y x c a) ∨
      (areaAt X Y x a b < 0 ∧ areaAt X Y x b c < 0 ∧ areaAt X Y x c a < 0)) ↔
    cross X Y x a b + cross X Y x b c + cross X Y x c a ≠ 0 := by
  have key : areaAt X Y x a b * (Y c - Y x) + areaAt X Y x b c * (Y a - Y x) + areaAt X Y x c a * (Y b - Y x) = 0 := by
    unfold areaAt; ring
  unfold cross
  generalize areaAt X Y x a b = p at *
  generalize areaAt X Y x b c = q at *
  generalize areaAt X Y x c a = r at *
  rcases lt_or_gt_of_ne ha with ha | ha <;> rcases lt_or_gt_of_ne hb with hb | hb <;>
    rcases lt_or_gt_of_ne hc with hc | hc <;> rcases lt_or_gt_of_ne h1 with h1 | h1 <;>
    rcases lt_or_gt_of_ne h2 with h2 | h2 <;> rcases lt_or_gt_of_ne h3 with h3 | h3 <;>
    simp only [ha, hb, hc, h1, h2, h3, ha.not_gt, hb.not_gt, hc.not_gt, h1.not_gt, h2.not_gt, h3.not_gt,
      and_true, and_false, if_true, if_false, or_false, or_true, and_self] <;>
    norm_num <;> nlinarith

end cross

section sum

variable {V T : Type} [DecidableEq V] [DecidableEq T] {tri : T → Fin 3 → V} {D : Finset T}

omit [DecidableEq T] in
/-- **Inner edges cancel** in the sum of an antisymmetric function over the edges of the triangles. -/
lemma sum_edges (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))
    {f : V → V → ℤ} (hf : ∀ a b, f b a = -f a b) :
    ∑ t ∈ D, (f (tri t 0) (tri t 1) + f (tri t 1) (tri t 2) + f (tri t 2) (tri t 0)) =
      ∑ x ∈ bd tri D, f x.1 x.2 := by
  have h1 : ∑ x ∈ dirs tri D, f x.1 x.2 =
      ∑ t ∈ D, (f (tri t 0) (tri t 1) + f (tri t 1) (tri t 2) + f (tri t 2) (tri t 0)) := by
    unfold dirs
    rw [sum_image fun x _ y _ h => hcoh h, sum_product]
    exact sum_congr rfl fun t _ => Fin.sum_univ_three _
  rw [← h1, ← sum_filter_add_sum_filter_not (dirs tri D) fun x => x.swap ∉ dirs tri D]
  change ∑ x ∈ bd tri D, f x.1 x.2 + _ = _
  rw [add_eq_left]
  refine sum_involution (fun x _ => x.swap) (fun x _ => ?_) (fun x _ h0 h => h0 ?_) (fun x hx => ?_) fun x _ => Prod.swap_swap x
  · change f x.1 x.2 + f x.2 x.1 = 0; rw [hf x.1 x.2, add_neg_cancel]
  · have h2 := hf x.1 x.2
    have h3 : x.2 = x.1 := congrArg Prod.fst h
    rw [h3] at h2 ⊢; omega
  · rw [mem_filter, not_not] at hx ⊢
    exact ⟨hx.2, by rw [Prod.swap_swap]; exact hx.1⟩

end sum

/-- A triangle contains a point of its plane in general position exactly if the three areas have one sign. -/
lemma mem_hull_iff_areaAt {φ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (hXY : ∀ z, φ z = 0 → X z = 0 → Y z = 0 → z = 0)
    {x a b c : Fin 3 → ℝ} (ha : φ a = φ x) (hb : φ b = φ x) (hc : φ c = φ x)
    (h1 : areaAt X Y x a b ≠ 0) (h2 : areaAt X Y x b c ≠ 0) (h3 : areaAt X Y x c a ≠ 0) :
    x ∈ convexHull ℝ {a, b, c} ↔
      ((0 < areaAt X Y x a b ∧ 0 < areaAt X Y x b c ∧ 0 < areaAt X Y x c a) ∨
        (areaAt X Y x a b < 0 ∧ areaAt X Y x b c < 0 ∧ areaAt X Y x c a < 0)) := by
  constructor
  · intro hx
    have hs : ({a, b, c} : Set (Fin 3 → ℝ)) = ![a, b, c] '' ((univ : Finset (Fin 3)) : Set (Fin 3)) := by
      rw [coe_univ, Set.image_univ]
      ext y
      constructor
      · rintro (rfl | rfl | rfl)
        exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩]
      · rintro ⟨i, rfl⟩
        fin_cases i <;> simp
    rw [hs, mem_hull_iff] at hx
    obtain ⟨w, hw, hx⟩ := hx
    have hw1 := hw.2.1
    unfold realize at hx
    rw [Fin.sum_univ_three] at hx hw1
    change w 0 • a + w 1 • b + w 2 • c = x at hx
    have eX := congrArg X hx
    have eY := congrArg Y hx
    simp only [map_add, map_smul, smul_eq_mul] at eX eY
    have w0 := hw.1 0
    have w1 := hw.1 1
    have w2 := hw.1 2
    set s := areaAt X Y x a b + areaAt X Y x b c + areaAt X Y x c a with hs
    have e0 : w 0 = 1 - w 1 - w 2 := by linarith
    have k2 : areaAt X Y x b c = w 0 * s := by
      rw [hs]; unfold areaAt; rw [← eX, ← eY, e0]; ring
    have k3 : areaAt X Y x c a = w 1 * s := by
      rw [hs]; unfold areaAt; rw [← eX, ← eY, e0]; ring
    have k1 : areaAt X Y x a b = w 2 * s := by
      rw [hs]; unfold areaAt; rw [← eX, ← eY, e0]; ring
    have p0 : 0 < w 0 := lt_of_le_of_ne w0 fun h => h2 (by rw [k2, ← h, zero_mul])
    have p1 : 0 < w 1 := lt_of_le_of_ne w1 fun h => h3 (by rw [k3, ← h, zero_mul])
    have p2 : 0 < w 2 := lt_of_le_of_ne w2 fun h => h1 (by rw [k1, ← h, zero_mul])
    rw [k1, k2, k3]
    rcases lt_trichotomy s 0 with h | h | h
    · exact Or.inr ⟨mul_neg_of_pos_of_neg p2 h, mul_neg_of_pos_of_neg p0 h, mul_neg_of_pos_of_neg p1 h⟩
    · exact absurd (k1.trans (by rw [h, mul_zero])) h1
    · exact Or.inl ⟨mul_pos p2 h, mul_pos p0 h, mul_pos p1 h⟩
  · intro h
    set s := areaAt X Y x a b + areaAt X Y x b c + areaAt X Y x c a with hs
    have hs0 : s ≠ 0 := by rcases h with h | h <;> [exact (by linarith : 0 < s).ne'; exact (by linarith : s < 0).ne]
    have pos : ∀ r, (0 < r ∧ 0 < s) ∨ (r < 0 ∧ s < 0) → 0 ≤ r / s := fun r h =>
      h.elim (fun h => (div_pos h.1 h.2).le) fun h => (div_pos_of_neg_of_neg h.1 h.2).le
    have e : (areaAt X Y x b c / s) • a + (areaAt X Y x c a / s) • b + (areaAt X Y x a b / s) • c = x := by
      have hone : areaAt X Y x b c / s + areaAt X Y x c a / s + areaAt X Y x a b / s = 1 := by
        rw [← add_div, ← add_div, div_eq_one_iff_eq hs0, hs]; ring
      rw [← sub_eq_zero]
      refine hXY _ ?_ ?_ ?_
      · simp only [map_sub, map_add, map_smul, smul_eq_mul, ha, hb, hc]
        rw [← add_mul, ← add_mul, hone]; ring
      · have : areaAt X Y x b c * X a + areaAt X Y x c a * X b + areaAt X Y x a b * X c = s * X x := by
          rw [hs]; unfold areaAt; ring
        simp only [map_sub, map_add, map_smul, smul_eq_mul]
        rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_div, this,
          mul_div_cancel_left₀ _ hs0, sub_self]
      · have : areaAt X Y x b c * Y a + areaAt X Y x c a * Y b + areaAt X Y x a b * Y c = s * Y x := by
          rw [hs]; unfold areaAt; ring
        simp only [map_sub, map_add, map_smul, smul_eq_mul]
        rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_div, this,
          mul_div_cancel_left₀ _ hs0, sub_self]
    have := (convex_convexHull ℝ {a, b, c}).sum_mem (t := (univ : Finset (Fin 3)))
      (w := ![areaAt X Y x b c / s, areaAt X Y x c a / s, areaAt X Y x a b / s]) (z := ![a, b, c])
      (by
        intro l _
        fin_cases l
        · exact pos _ (h.imp (fun h => ⟨h.2.1, by linarith⟩) fun h => ⟨h.2.1, by linarith⟩)
        · exact pos _ (h.imp (fun h => ⟨h.2.2, by linarith⟩) fun h => ⟨h.2.2, by linarith⟩)
        · exact pos _ (h.imp (fun h => ⟨h.1, by linarith⟩) fun h => ⟨h.1, by linarith⟩))
      (by
        rw [Fin.sum_univ_three]
        change areaAt X Y x b c / s + areaAt X Y x c a / s + areaAt X Y x a b / s = 1
        rw [← add_div, ← add_div, div_eq_one_iff_eq hs0, hs]; ring)
      (by intro l _; apply subset_convexHull; fin_cases l <;> simp)
    rw [Fin.sum_univ_three] at this
    rw [← e]; exact this

/-- **Points in general position are dense in a triangle.** Finitely many affine functions `g k + r k` are given, none of
which is zero on the whole triangle. -/
lemma exists_generic {κ : Type} [Finite κ] (g : κ → (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (r : κ → ℝ) {a b c y : Fin 3 → ℝ}
    (h : ∀ k, ¬ (g k a + r k = 0 ∧ g k b + r k = 0 ∧ g k c + r k = 0)) (hy : y ∈ convexHull ℝ {a, b, c})
    {ε : ℝ} (hε : 0 < ε) : ∃ z ∈ convexHull ℝ {a, b, c}, dist y z < ε ∧ ∀ k, g k z + r k ≠ 0 := by
  let P : κ → Polynomial ℝ := fun k => .C (g k y + r k) + .C (g k a + r k) * .X + .C (g k b + r k) * .X ^ 2 +
    .C (g k c - g k y) * .X ^ 3
  have hP : ∀ k, P k ≠ 0 := fun k h0 => by
    have c0 := congrArg (fun p => Polynomial.coeff p 0) h0
    have c1 := congrArg (fun p => Polynomial.coeff p 1) h0
    have c2 := congrArg (fun p => Polynomial.coeff p 2) h0
    have c3 := congrArg (fun p => Polynomial.coeff p 3) h0
    simp only [P, Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow, Polynomial.coeff_X,
      Polynomial.coeff_C, Polynomial.coeff_zero] at c0 c1 c2 c3
    norm_num at c0 c1 c2 c3
    exact h k ⟨by linarith, by linarith, by linarith⟩
  have hfin : (⋃ k, {s : ℝ | (P k).eval s = 0}).Finite := Set.finite_iUnion fun k =>
    ((P k).roots.toFinset.finite_toSet).subset fun s hs => by
      simp only [mem_coe, Multiset.mem_toFinset]
      exact (Polynomial.mem_roots (hP k)).2 hs
  set M := ‖a‖ + ‖b‖ + ‖c‖ + ‖y‖ + 1 with hM
  have hM0 : 0 < M := by positivity
  obtain ⟨s, ⟨hs0, hs1⟩, hs⟩ := ((Set.Ioo_infinite (lt_min one_pos (div_pos hε hM0))).diff hfin).nonempty
  have hs1' : s < 1 := hs1.trans_le (min_le_left _ _)
  have hsM : s * M < ε := (lt_div_iff₀ hM0).1 (hs1.trans_le (min_le_right _ _))
  set u := 1 + s + s ^ 2 with hu
  have hu0 : 0 < u := by positivity
  have hu1 : 1 ≤ u := by nlinarith
  set w := (1 / u) • a + (s / u) • b + (s ^ 2 / u) • c with hw
  have hwm : w ∈ convexHull ℝ {a, b, c} := mem_hull_three (by positivity) (by positivity) (by positivity) (by
    rw [← add_div, ← add_div, div_eq_one_iff_eq hu0.ne'])
  refine ⟨(1 - s) • y + s • w, convex_convexHull ℝ _ hy hwm (by linarith) hs0.le (by ring), ?_, fun k h0 => ?_⟩
  · have e : y - ((1 - s) • y + s • w) = s • (y - w) := by module
    rw [dist_eq_norm, e, norm_smul, Real.norm_eq_abs, abs_of_pos hs0]
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left ?_ hs0.le) hsM
    have bd : ∀ (t : ℝ) (v : Fin 3 → ℝ), 0 ≤ t → t ≤ 1 → ‖t • v‖ ≤ ‖v‖ := fun t v h0 h1 => by
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg h0]
      exact mul_le_of_le_one_left (norm_nonneg v) h1
    have b1 := bd (1 / u) a (by positivity) ((div_le_one hu0).2 hu1)
    have b2 := bd (s / u) b (by positivity) ((div_le_one hu0).2 (by nlinarith))
    have b3 := bd (s ^ 2 / u) c (by positivity) ((div_le_one hu0).2 (by nlinarith))
    have b4 := norm_add₃_le (a := (1 / u) • a) (b := (s / u) • b) (c := (s ^ 2 / u) • c)
    have b5 := norm_sub_le y w
    rw [← hw] at b4
    linarith
  · refine hs (Set.mem_iUnion.2 ⟨k, ?_⟩)
    have e : g k ((1 - s) • y + s • w) + r k = 0 := h0
    have e2 : (P k).eval s = u * (g k ((1 - s) • y + s • w) + r k) := by
      simp only [P, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
        Polynomial.eval_pow, hw, map_add, map_smul, smul_eq_mul]
      have hi : u * u⁻¹ = 1 := mul_inv_cancel₀ hu0.ne'
      simp only [div_eq_mul_inv, one_mul]
      linear_combination (-(s * (g k a + s * g k b + s ^ 2 * g k c))) * hi - ((1 - s) * g k y + r k) * hu
    change (P k).eval s = 0
    rw [e2, e, mul_zero]

/-- Coordinates in the planes `φ = c`. -/
lemma exists_flat_coords {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ} (he : φ e = 1) :
    ∃ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, ∀ z, φ z = 0 → X z = 0 → Y z = 0 → z = 0 := by
  have hr : Module.finrank ℝ (LinearMap.ker φ) = 2 := by
    have h1 := φ.finrank_range_add_finrank_ker
    have h2 : LinearMap.range φ = ⊤ := LinearMap.range_eq_top.2 fun r => ⟨r • e, by rw [map_smul, he, smul_eq_mul, mul_one]⟩
    rw [h2, finrank_top, Module.finrank_self, Module.finrank_fin_fun] at h1
    omega
  let b := Module.finBasisOfFinrankEq ℝ (LinearMap.ker φ) hr
  let π : (Fin 3 → ℝ) →ₗ[ℝ] LinearMap.ker φ := (LinearMap.id - φ.smulRight e).codRestrict _ fun z => by
    simp [he]
  refine ⟨b.coord 0 ∘ₗ π, b.coord 1 ∘ₗ π, fun z h0 h1 h2 => ?_⟩
  have h3 : π z = 0 := b.ext_elem fun i => by
    fin_cases i
    · simpa using h1
    · simpa using h2
  have h4 : z - φ z • e = 0 := congrArg Subtype.val h3
  simpa [h0] using h4

/-- Three points of a plane at which two coordinates satisfy a linear relation do not form a triangle. -/
lemma not_frame {φ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (hXY : ∀ z, φ z = 0 → X z = 0 → Y z = 0 → z = 0)
    {a b c : Fin 3 → ℝ} (hf : Frame ℝ a b c) (hb : φ b = φ a) (hc : φ c = φ a) {i j : ℝ} (hij : i ≠ 0 ∨ j ≠ 0)
    (h1 : i * X (b - a) + j * Y (b - a) = 0) (h2 : i * X (c - a) + j * Y (c - a) = 0) : False := by
  have hdet : X (b - a) * Y (c - a) = Y (b - a) * X (c - a) := by
    rcases hij with h | h
    · refine mul_left_cancel₀ h ?_
      linear_combination Y (c - a) * h1 - Y (b - a) * h2
    · refine mul_left_cancel₀ h ?_
      linear_combination (-X (c - a)) * h1 + X (b - a) * h2
  have hφb : φ (b - a) = 0 := by rw [map_sub, hb, sub_self]
  have hφc : φ (c - a) = 0 := by rw [map_sub, hc, sub_self]
  have z1 := hf (X (c - a)) (-X (b - a)) (hXY _ (by simp only [map_add, map_smul, hφb, hφc, smul_zero, add_zero])
    (by simp only [map_add, map_smul, smul_eq_mul]; ring)
    (by simp only [map_add, map_smul, smul_eq_mul]; linear_combination -hdet))
  have z2 := hf (Y (c - a)) (-Y (b - a)) (hXY _ (by simp only [map_add, map_smul, hφb, hφc, smul_zero, add_zero])
    (by simp only [map_add, map_smul, smul_eq_mul]; linear_combination hdet)
    (by simp only [map_add, map_smul, smul_eq_mul]; ring))
  have h0 : b - a = 0 := hXY _ hφb (neg_eq_zero.1 z1.2) (neg_eq_zero.1 z2.2)
  exact one_ne_zero (hf 1 0 (by rw [h0]; module)).1

lemma Triangles.range_eq {T : Type} (Q : Triangles T) (t : T) :
    Set.range (Q.P t) = {Q.P t 0, Q.P t 1, Q.P t 2} := by
  ext y
  constructor
  · rintro ⟨i, rfl⟩
    fin_cases i <;> simp
  · rintro (rfl | rfl | rfl)
    exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩]

lemma areaAt_eq (X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (x a b : Fin 3 → ℝ) :
    areaAt X Y x a b = (X (b - a) • Y - Y (b - a) • X) x + (X a * Y b - X b * Y a) := by
  simp only [areaAt, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul, map_sub]; ring

variable {T T' : Type} [Fintype T] [Fintype T']

/-- One half of `area_eq_of_bd`. -/
lemma area_subset_of_bd {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ} (he : φ e = 1) {c : ℝ} (Q : Triangles T)
    (Q' : Triangles T') (h : ∀ t k, φ (Q.P t k) = c) (h' : ∀ t k, φ (Q'.P t k) = c) {D : Finset T} {D' : Finset T'}
    (hs : ∀ t ∈ D, ∀ u ∈ D, Set.range (Q.P t) = Set.range (Q.P u) → t = u) (hb : bd Q.P D = bd Q'.P D') :
    area ℝ Q.P D ⊆ area ℝ Q'.P D' := by
  obtain ⟨X, Y, hXY⟩ := exists_flat_coords he
  intro y hy
  obtain ⟨t₀, ht₀, hy⟩ := Set.mem_iUnion₂.1 hy
  rw [Triangles.range_eq] at hy
  by_contra hy'
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (isClosed_area Q' D').isOpen_compl y hy'
  -- the lines to avoid
  obtain ⟨z, hz, hd, hg⟩ := exists_generic (κ := (T × Fin 3 ⊕ T' × Fin 3) ⊕ (T × Fin 3 ⊕ T' × Fin 3))
    (Sum.elim (fun _ => Y)
      (Sum.elim (fun x => X (Q.P x.1 (x.2 + 1) - Q.P x.1 x.2) • Y - Y (Q.P x.1 (x.2 + 1) - Q.P x.1 x.2) • X)
        fun x => X (Q'.P x.1 (x.2 + 1) - Q'.P x.1 x.2) • Y - Y (Q'.P x.1 (x.2 + 1) - Q'.P x.1 x.2) • X))
    (Sum.elim (Sum.elim (fun x => -Y (Q.P x.1 x.2)) fun x => -Y (Q'.P x.1 x.2))
      (Sum.elim (fun x => X (Q.P x.1 x.2) * Y (Q.P x.1 (x.2 + 1)) - X (Q.P x.1 (x.2 + 1)) * Y (Q.P x.1 x.2))
        fun x => X (Q'.P x.1 x.2) * Y (Q'.P x.1 (x.2 + 1)) - X (Q'.P x.1 (x.2 + 1)) * Y (Q'.P x.1 x.2)))
    (fun k h0 => by
      have line : ∀ {a b : Fin 3 → ℝ}, φ a = c → φ b = c → a ≠ b → ∀ {r : ℝ},
          ¬ ((X (b - a) • Y - Y (b - a) • X) (Q.P t₀ 0) + r = 0 ∧
            (X (b - a) • Y - Y (b - a) • X) (Q.P t₀ 1) + r = 0 ∧
            (X (b - a) • Y - Y (b - a) • X) (Q.P t₀ 2) + r = 0) := by
        intro a b ha hb hab r ⟨h1, h2, h3⟩
        simp only [LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul] at h1 h2 h3
        refine not_frame hXY (Q.frame t₀) ((h _ _).trans (h _ _).symm) ((h _ _).trans (h _ _).symm)
          (i := -Y (b - a)) (j := X (b - a)) ?_ (by rw [map_sub X (Q.P t₀ 1), map_sub Y (Q.P t₀ 1)]; linear_combination h2 - h1)
          (by rw [map_sub X (Q.P t₀ 2), map_sub Y (Q.P t₀ 2)]; linear_combination h3 - h1)
        by_contra hcon
        rw [not_or, not_not, not_not, neg_eq_zero] at hcon
        exact hab (sub_eq_zero.1 (hXY _ (by rw [map_sub, ha, hb, sub_self]) hcon.2 hcon.1)).symm
      have nk : ∀ k : Fin 3, k ≠ k + 1 := by decide
      rcases k with k | x | x
      · obtain ⟨h1, h2, h3⟩ := h0
        simp only [Sum.elim_inl] at h1 h2 h3
        refine not_frame hXY (Q.frame t₀) ((h _ _).trans (h _ _).symm) ((h _ _).trans (h _ _).symm)
          (i := 0) (j := 1) (Or.inr one_ne_zero) ?_ ?_
        · rw [map_sub Y]; linear_combination h2 - h1
        · rw [map_sub Y]; linear_combination h3 - h1
      · exact line (h _ _) (h _ _) (fun e => nk _ (Q.injective _ e)) h0
      · exact line (h' _ _) (h' _ _) (fun e => nk _ (Q'.injective _ e)) h0) hy hε
  have hφz : φ z = c := by
    have : convexHull ℝ {Q.P t₀ 0, Q.P t₀ 1, Q.P t₀ 2} ⊆ {z | φ z = c} := convexHull_min (by
      rintro _ (rfl | rfl | rfl) <;> exact h _ _) (convex_hyperplane φ.isLinear c)
    exact this hz
  have g1 : ∀ t k, Y (Q.P t k) ≠ Y z := fun t k e => hg (.inl (.inl (t, k))) (by
    change Y z + -Y (Q.P t k) = 0; rw [e, add_neg_cancel])
  have g1' : ∀ t k, Y (Q'.P t k) ≠ Y z := fun t k e => hg (.inl (.inr (t, k))) (by
    change Y z + -Y (Q'.P t k) = 0; rw [e, add_neg_cancel])
  have g2 : ∀ t k, areaAt X Y z (Q.P t k) (Q.P t (k + 1)) ≠ 0 := fun t k e =>
    hg (.inr (.inl (t, k))) (by rw [areaAt_eq] at e; exact e)
  have g2' : ∀ t k, areaAt X Y z (Q'.P t k) (Q'.P t (k + 1)) ≠ 0 := fun t k e =>
    hg (.inr (.inr (t, k))) (by rw [areaAt_eq] at e; exact e)
  let f : T → ℤ := fun t => cross X Y z (Q.P t 0) (Q.P t 1) + cross X Y z (Q.P t 1) (Q.P t 2) + cross X Y z (Q.P t 2) (Q.P t 0)
  let f' : T' → ℤ := fun t => cross X Y z (Q'.P t 0) (Q'.P t 1) + cross X Y z (Q'.P t 1) (Q'.P t 2) +
    cross X Y z (Q'.P t 2) (Q'.P t 0)
  have hf : ∀ t, z ∈ convexHull ℝ (Set.range (Q.P t)) ↔ f t ≠ 0 := fun t => by
    rw [Triangles.range_eq]
    refine (mem_hull_iff_areaAt hXY ((h _ _).trans hφz.symm) ((h _ _).trans hφz.symm)
      ((h _ _).trans hφz.symm) (g2 t 0) (g2 t 1) (g2 t 2)).trans ?_
    exact cross_triangle (g1 _ _) (g1 _ _) (g1 _ _) (g2 t 0) (g2 t 1) (g2 t 2)
  have hf' : ∀ t, z ∈ convexHull ℝ (Set.range (Q'.P t)) ↔ f' t ≠ 0 := fun t => by
    rw [Triangles.range_eq]
    refine (mem_hull_iff_areaAt hXY ((h' _ _).trans hφz.symm) ((h' _ _).trans hφz.symm)
      ((h' _ _).trans hφz.symm) (g2' t 0) (g2' t 1) (g2' t 2)).trans ?_
    exact cross_triangle (g1' _ _) (g1' _ _) (g1' _ _) (g2' t 0) (g2' t 1) (g2' t 2)
  have hsum : ∑ t ∈ D, f t = ∑ t ∈ D', f' t := by
    have e1 := sum_edges (D := D) Q.coh (cross_swap X Y z)
    have e2 := sum_edges (D := D') Q'.coh (cross_swap X Y z)
    rw [hb] at e1
    exact e1.trans e2.symm
  -- no triangle of `D'` contains `z`
  have hz' : ∀ t ∈ D', f' t = 0 := fun t ht => by
    by_contra h0
    exact hball (by rw [Metric.mem_ball, dist_comm]; exact hd) (Set.mem_iUnion₂.2 ⟨t, ht, (hf' t).2 h0⟩)
  rw [sum_eq_zero hz', sum_eq_single_of_mem t₀ ht₀ fun t ht hne => ?_] at hsum
  · exact (hf t₀).1 (by rw [Triangles.range_eq]; exact hz) hsum
  · -- two triangles do not both contain `z`
    by_contra h0
    have z1 := (hf t).2 h0
    have z0 : z ∈ convexHull ℝ (Set.range (Q.P t₀)) := by rw [Triangles.range_eq]; exact hz
    have hm := Q.meet t₀ t z z0 z1
    have hall : ∀ {t u}, z ∈ convexHull ℝ (Set.range (Q.P t) ∩ Set.range (Q.P u)) →
        Set.range (Q.P t) ⊆ Set.range (Q.P u) := by
      rintro t u hm _ ⟨k, rfl⟩
      by_contra hk
      have hsub : Set.range (Q.P t) ∩ Set.range (Q.P u) ⊆ {Q.P t (k + 1), Q.P t (k + 1 + 1)} := by
        rintro _ ⟨⟨l, rfl⟩, hl⟩
        rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 1 + 1) k l with rfl | rfl | rfl
        exacts [absurd hl hk, Or.inl rfl, Or.inr rfl]
      have hz2 := convexHull_mono hsub hm
      rw [convexHull_pair] at hz2
      obtain ⟨i, j, -, -, hij, e⟩ := hz2
      refine g2 t (k + 1) ?_
      obtain rfl : i = 1 - j := by linarith
      rw [← e]
      simp only [areaAt, map_add, map_smul, smul_eq_mul]; ring
    exact hne (hs t ‹_› t₀ ht₀ ((hall (by rw [Set.inter_comm]; exact hm)).antisymm (hall hm)))

/-- **A flat triangulated surface is determined by its boundary.** -/
theorem area_eq_of_bd {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ} (he : φ e = 1) {c : ℝ} (Q : Triangles T)
    (Q' : Triangles T') (h : ∀ t k, φ (Q.P t k) = c) (h' : ∀ t k, φ (Q'.P t k) = c) {D : Finset T} {D' : Finset T'}
    (hs : ∀ t ∈ D, ∀ u ∈ D, Set.range (Q.P t) = Set.range (Q.P u) → t = u)
    (hs' : ∀ t ∈ D', ∀ u ∈ D', Set.range (Q'.P t) = Set.range (Q'.P u) → t = u) (hb : bd Q.P D = bd Q'.P D') :
    area ℝ Q.P D = area ℝ Q'.P D' :=
  (area_subset_of_bd he Q Q' h h' hs hb).antisymm (area_subset_of_bd he Q' Q h' h hs' hb.symm)

end QOU.MathlibExt.PL
