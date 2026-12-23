/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Steps

set_option autoImplicit false

/-!
# Stabilisation inside a tetrahedron

Let `a, b, u, v` be the corners of a tetrahedron that meets the edges `S` of a closed braid only in `a`
and `b`. Suppose that `a, b, u, v` follow each other round the axis, by less than half a turn each
(`Tet`). Then `S ∪ {(a, b)}` and `S ∪ {(a, u), (u, v), (v, b)}` are two closed braids, and the second one
goes once more round the axis: it is a **stabilisation** of the first one.

The axis passes through the inside of the tetrahedron (`Tet.exists_axis`). Let `h` be a point of the
axis inside.

* Shrink the edge `(a, b)` towards `h` (`Tet.pull`): both closed braids are isotopic to closed braids
  of the same form in which `a` and `b` are the innermost points of their half-planes (`Innermost`).
* Shrink the new edge `(u, v)` towards `h` (`Tet.shrink`): the new part of the second closed braid may
  pass as close to the axis as we like.

All computations are in barycentric coordinates of the tetrahedron.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b u v : Fin 3 → ℝ} {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-! ## Barycentric coordinates -/

/-- The point with barycentric coordinates `w`. -/
def bc (a b u v : Fin 3 → ℝ) (w : Fin 4 → ℝ) : Fin 3 → ℝ := w 0 • a + w 1 • b + w 2 • u + w 3 • v

/-- The four points are the corners of a tetrahedron. -/
def Ind (a b u v : Fin 3 → ℝ) : Prop :=
  ∀ w : Fin 4 → ℝ, w 0 + w 1 + w 2 + w 3 = 0 → bc a b u v w = 0 → ∀ i, w i = 0

/-- The coordinates of a point of the tetrahedron. -/
structure Bary (w : Fin 4 → ℝ) : Prop where
  nonneg : ∀ i, 0 ≤ w i
  sum : w 0 + w 1 + w 2 + w 3 = 1

lemma Ind.eq (h : Ind a b u v) {w w' : Fin 4 → ℝ}
    (hs : w 0 + w 1 + w 2 + w 3 = w' 0 + w' 1 + w' 2 + w' 3) (e : bc a b u v w = bc a b u v w') :
    ∀ i, w i = w' i := by
  intro i
  have := h (fun i => w i - w' i) (by linarith) (by
    rw [← sub_eq_zero] at e; rw [← e]; unfold bc; module) i
  linarith

/-- The triangle and the segment with the given coordinates meet only in the first two corners. -/
def TS (p q x s t : Fin 4 → ℝ) : Prop :=
  ∀ α β γ δ ε : ℝ, 0 ≤ α → 0 ≤ β → 0 ≤ γ → 0 ≤ δ → 0 ≤ ε → α + β + γ = 1 → δ + ε = 1 →
    (∀ i, α * p i + β * q i + γ * x i = δ * s i + ε * t i) → (β = 0 ∧ γ = 0) ∨ (α = 0 ∧ γ = 0)

/-- The coordinates add up to one. -/
def Sum1 (w : Fin 4 → ℝ) : Prop := w 0 + w 1 + w 2 + w 3 = 1

lemma TS.meet' (h : Ind a b u v) {p q x s t : Fin 4 → ℝ} (hp : Sum1 p) (hq : Sum1 q) (hx : Sum1 x)
    (hs : Sum1 s) (ht : Sum1 t) (H : TS p q x s t) :
    ∀ z ∈ convexHull ℝ {bc a b u v p, bc a b u v q, bc a b u v x},
      z ∈ segment ℝ (bc a b u v s) (bc a b u v t) → z = bc a b u v p ∨ z = bc a b u v q := by
  unfold Sum1 at hp hq hx hs ht
  intro z hz hz'
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  obtain ⟨δ, ε, g1, g2, g3, g4⟩ := hz'
  have key := h.eq (w := fun i => α * p i + β * q i + γ * x i) (w' := fun i => δ * s i + ε * t i)
    (by linear_combination α * hp + β * hq + γ * hx - δ * hs - ε * ht + h4 - g3)
    (by rw [← sub_eq_zero] at g4 ⊢; rw [← neg_eq_zero, ← g4]; unfold bc; module)
  rcases H α β γ δ ε h1 h2 h3 g1 g2 h4 g3 key with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · left; rw [show α = 1 by linarith]; module
  · right; rw [show β = 1 by linarith]; module

lemma TS.meet (h : Ind a b u v) {p q x s t : Fin 4 → ℝ} (hp : Bary p) (hq : Bary q) (hx : Bary x)
    (hs : Bary s) (ht : Bary t) (H : TS p q x s t) :
    ∀ z ∈ convexHull ℝ {bc a b u v p, bc a b u v q, bc a b u v x},
      z ∈ segment ℝ (bc a b u v s) (bc a b u v t) → z = bc a b u v p ∨ z = bc a b u v q :=
  H.meet' h hp.sum hq.sum hx.sum hs.sum ht.sum

lemma sharp_of (h : Ind a b u v) {p q x : Fin 4 → ℝ} (hp : Bary p) (hq : Bary q) (hx : Bary x)
    (H : ∀ y z : ℝ, (∀ i, y * (q i - p i) + z * (x i - p i) = 0) → y = 0 ∧ z = 0) :
    Sharp (bc a b u v p) (bc a b u v q) (bc a b u v x) := by
  left
  intro y z e
  refine H y z (h _ ?_ ?_)
  · linear_combination y * (hq.sum - hp.sum) + z * (hx.sum - hp.sum)
  · rw [← e]; unfold bc; module

/-! ## The tetrahedron -/

/-- **A tetrahedron for a stabilisation.** -/
structure Tet (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b u v : Fin 3 → ℝ) : Prop where
  ind : Ind a b u v
  clean : ∀ e ∈ S, ∀ w, Bary w → bc a b u v w ∈ segment ℝ e.1 e.2 → bc a b u v w = a ∨ bc a b u v w = b
  ab : 0 < turn a b
  au : 0 < turn a u
  uv : 0 < turn u v
  vb : 0 < turn v b
  va : 0 < turn v a
  bu : 0 < turn b u

/-- The coordinates of the corners. -/
def e0 : Fin 4 → ℝ := ![1, 0, 0, 0]
/-- The coordinates of the corners. -/
def e1 : Fin 4 → ℝ := ![0, 1, 0, 0]
/-- The coordinates of the corners. -/
def e2 : Fin 4 → ℝ := ![0, 0, 1, 0]
/-- The coordinates of the corners. -/
def e3 : Fin 4 → ℝ := ![0, 0, 0, 1]

lemma bc0 : bc a b u v e0 = a := by simp [bc, e0]
lemma bc1 : bc a b u v e1 = b := by simp [bc, e1]
lemma bc2 : bc a b u v e2 = u := by simp [bc, e2]
lemma bc3 : bc a b u v e3 = v := by simp [bc, e3]

lemma bary0 : Bary e0 := ⟨fun i => by fin_cases i <;> simp [e0], by simp [e0]⟩
lemma bary1 : Bary e1 := ⟨fun i => by fin_cases i <;> simp [e1], by simp [e1]⟩
lemma bary2 : Bary e2 := ⟨fun i => by fin_cases i <;> simp [e2], by simp [e2]⟩
lemma bary3 : Bary e3 := ⟨fun i => by fin_cases i <;> simp [e3], by simp [e3]⟩

/-- A triangle inside of the tetrahedron meets `S` only in its first two corners. -/
lemma Tet.cleanS (h : Tet S a b u v) {p q x : Fin 4 → ℝ} (hp : Bary p) (hq : Bary q) (hx : Bary x)
    (H0 : TS p q x e0 e0) (H1 : TS p q x e1 e1) :
    Clean (bc a b u v p) (bc a b u v q) (bc a b u v x) S := by
  intro e he z hz hz'
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  have e4 : α • bc a b u v p + β • bc a b u v q + γ • bc a b u v x =
      bc a b u v (fun i => α * p i + β * q i + γ * x i) := by unfold bc; module
  have hb : Bary (fun i => α * p i + β * q i + γ * x i) :=
    ⟨fun i => by
      have := mul_nonneg h1 (hp.nonneg i)
      have := mul_nonneg h2 (hq.nonneg i)
      have := mul_nonneg h3 (hx.nonneg i)
      linarith,
      by linear_combination α * hp.sum + β * hq.sum + γ * hx.sum + h4⟩
  rcases h.clean e he _ hb (e4 ▸ hz') with h5 | h5
  · refine H0.meet h.ind hp hq hx bary0 bary0 _ hz ?_
    rw [e4, h5, bc0]; exact left_mem_segment ℝ _ _
  · refine H1.meet h.ind hp hq hx bary1 bary1 _ hz ?_
    rw [e4, h5, bc1]; exact left_mem_segment ℝ _ _

/-- **The axis passes through the inside of the tetrahedron.** -/
lemma Tet.exists_axis (h : Tet S a b u v) : ∃ H : Fin 4 → ℝ, Bary H ∧ (∀ i, 0 < H i) ∧
    bc a b u v H 0 = 0 ∧ bc a b u v H 1 = 0 := by
  have h1 := h.au; have h2 := h.uv; have h3 := h.vb; have h4 := h.va; have h5 := h.bu
  set T := turn u v + turn u v + (turn v b + turn v a) + (turn b u + turn a u) with hT
  have hT0 : 0 < T := by positivity
  have hpos : ∀ i, 0 < (![turn u v / T, turn u v / T, (turn v b + turn v a) / T,
      (turn b u + turn a u) / T] : Fin 4 → ℝ) i := by
    intro i; fin_cases i
    · exact div_pos h2 hT0
    · exact div_pos h2 hT0
    · exact div_pos (add_pos h3 h4) hT0
    · exact div_pos (add_pos h5 h1) hT0
  refine ⟨_, ⟨fun i => (hpos i).le, ?_⟩, hpos, ?_, ?_⟩
  · show turn u v / T + turn u v / T + (turn v b + turn v a) / T + (turn b u + turn a u) / T = 1
    rw [← add_div, ← add_div, ← add_div]; exact div_self hT0.ne'
  · simp only [bc, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Pi.add_apply,
      Pi.smul_apply, smul_eq_mul, div_eq_mul_inv]
    unfold turn; ring
  · simp only [bc, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Pi.add_apply,
      Pi.smul_apply, smul_eq_mul, div_eq_mul_inv]
    unfold turn; ring

/-- The coordinates of a point after shrinking by `ρ` towards the point with coordinates `H`. -/
def sc (H : Fin 4 → ℝ) (ρ : ℝ) (w : Fin 4 → ℝ) : Fin 4 → ℝ := fun i => (1 - ρ) * H i + ρ * w i

lemma sc_bary {H w : Fin 4 → ℝ} {ρ : ℝ} (hH : Bary H) (hw : Bary w) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) :
    Bary (sc H ρ w) :=
  ⟨fun i => add_nonneg (mul_nonneg (by linarith) (hH.nonneg i)) (mul_nonneg h0 (hw.nonneg i)), by
    unfold sc; linear_combination (1 - ρ) * hH.sum + ρ * hw.sum⟩

lemma bc_sc (H w : Fin 4 → ℝ) (ρ : ℝ) :
    bc a b u v (sc H ρ w) = (1 - ρ) • bc a b u v H + ρ • bc a b u v w := by
  unfold bc sc; module

section turns
variable {H w : Fin 4 → ℝ} {ρ : ℝ} (h0 : bc a b u v H 0 = 0) (h1 : bc a b u v H 1 = 0)
include h0 h1

lemma turn_sc_left (z : Fin 3 → ℝ) :
    turn (bc a b u v (sc H ρ w)) z = ρ * turn (bc a b u v w) z := by
  rw [bc_sc]
  simp only [turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul, h0, h1]; ring

lemma turn_sc_right (z : Fin 3 → ℝ) :
    turn z (bc a b u v (sc H ρ w)) = ρ * turn z (bc a b u v w) := by
  rw [bc_sc]
  simp only [turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul, h0, h1]; ring

end turns

/-! ## Triangles and segments in coordinates -/

lemma zero_of_mul {x A : ℝ} (hA : 0 < A) (h : x * A = 0) : x = 0 :=
  (mul_eq_zero.1 h).resolve_right hA.ne'

lemma eq_of_mul {x y A : ℝ} (hA : 0 < A) (h : x * A = y * A) : x = y := mul_right_cancel₀ hA.ne' h

section coords
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {A B U₁ V₁ U₂ V₂ : ℝ} (hA : 0 < A) (hB : 0 < B) (hU : U₂ < U₁) (hV : V₁ < V₂)
include hA hB hU hV

lemma ts1 : TS e2 e3 ![A, B, U₁, V₁] e0 e2 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  obtain rfl := zero_of_mul hB h1
  left; exact ⟨by linarith, rfl⟩

lemma ts1' : TS e2 e3 ![A, B, U₁, V₁] e3 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  obtain rfl := zero_of_mul hA h0
  right; exact ⟨by linarith, rfl⟩

lemma ts1a : TS e2 e3 ![A, B, U₁, V₁] e0 e0 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  obtain rfl := zero_of_mul hB h1
  exfalso; linarith

lemma ts1b : TS e2 e3 ![A, B, U₁, V₁] e1 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  obtain rfl := zero_of_mul hA h0
  exfalso; linarith

lemma ts2 : TS ![A, B, U₁, V₁] e3 ![A, B, U₂, V₂] e0 e2 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have := zero_of_mul (x := α + γ) hB (by linarith)
  right; constructor <;> linarith

lemma ts2' : TS ![A, B, U₁, V₁] e3 ![A, B, U₂, V₂] e2 ![A, B, U₁, V₁] := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h4 := eq_of_mul (x := α + γ) (y := ε) hA (by linarith)
  have h5 : β + γ * (V₂ - V₁) = 0 := by rw [← h4] at h3; linarith
  have h6 := mul_nonneg hg (sub_pos.2 hV).le
  left; exact ⟨by linarith, zero_of_mul (sub_pos.2 hV) (by linarith)⟩

lemma ts2'' : TS ![A, B, U₁, V₁] e3 ![A, B, U₂, V₂] e3 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have := zero_of_mul (x := α + γ) hA (by linarith)
  right; constructor <;> linarith

lemma ts2a : TS ![A, B, U₁, V₁] e3 ![A, B, U₂, V₂] e0 e0 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h4 := zero_of_mul (x := α + γ) hB (by linarith)
  have : (α + γ) * A = 1 := by linarith
  rw [h4] at this; norm_num at this

lemma ts2b : TS ![A, B, U₁, V₁] e3 ![A, B, U₂, V₂] e1 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h4 := zero_of_mul (x := α + γ) hA (by linarith)
  have : (α + γ) * B = 1 := by linarith
  rw [h4] at this; norm_num at this

lemma ts3 : TS e0 ![A, B, U₁, V₁] e2 ![A, B, U₁, V₁] ![A, B, U₂, V₂] := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h4 := eq_of_mul (x := β) (y := δ + ε) hB (by linarith)
  right; constructor <;> linarith

lemma ts3' : TS e0 ![A, B, U₁, V₁] e2 ![A, B, U₂, V₂] e3 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  obtain rfl := eq_of_mul hB h1
  have h5 : β * (V₂ - V₁) + ε = 0 := by linarith
  have h6 := mul_nonneg hb (sub_pos.2 hV).le
  have h7 := zero_of_mul (sub_pos.2 hV) (x := β) (by linarith)
  exfalso; linarith

lemma ts3'' : TS e0 ![A, B, U₁, V₁] e2 e3 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h6 := mul_nonneg hb hA.le
  obtain rfl := zero_of_mul hA (x := β) (by linarith)
  exfalso; linarith

lemma ts3a : TS e0 ![A, B, U₁, V₁] e2 e0 e0 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  obtain rfl := zero_of_mul hB h1
  left; exact ⟨rfl, by linarith⟩

lemma ts3b : TS e0 ![A, B, U₁, V₁] e2 e1 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h6 := mul_nonneg hb hA.le
  obtain rfl := zero_of_mul hA (x := β) (by linarith)
  exfalso; linarith

lemma ts4 : TS ![A, B, U₂, V₂] e1 e3 e0 ![A, B, U₁, V₁] := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h4 : α = ε := by
    apply le_antisymm
    · exact le_of_mul_le_mul_right (by linarith) hB
    · exact le_of_mul_le_mul_right (by linarith) hA
  subst h4
  have := zero_of_mul (sub_pos.2 hU) (x := α) (by linarith)
  exfalso; subst this; linarith

lemma ts4' : TS ![A, B, U₂, V₂] e1 e3 ![A, B, U₁, V₁] ![A, B, U₂, V₂] := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h4 := eq_of_mul (x := α) (y := δ + ε) hA (by linarith)
  left; constructor <;> linarith

lemma ts4a : TS ![A, B, U₂, V₂] e1 e3 e0 e0 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h6 := mul_nonneg ha hB.le
  obtain rfl := zero_of_mul hB (x := α) (by linarith)
  exfalso; linarith

lemma ts4b : TS ![A, B, U₂, V₂] e1 e3 e1 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  obtain rfl := zero_of_mul hA h0
  right; exact ⟨rfl, by linarith⟩

variable {τ : ℝ} (hτ : 0 < τ) (hτ' : τ < 1) (hU' : 0 < U₂) (hV' : 0 < V₁)
include hτ hτ' hU' hV'

lemma ts5 : TS e0 ![A, B, U₁, V₁] ![1 - τ, τ, 0, 0] ![A, B, U₁, V₁] ![A, B, U₂, V₂] := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h5 : 0 ≤ β - δ := by
    by_contra h; push_neg at h; nlinarith
  have h6 : ε ≤ β - δ := le_of_mul_le_mul_right (by nlinarith) hV'
  right; constructor <;> linarith

lemma ts5' : TS e0 ![A, B, U₁, V₁] ![1 - τ, τ, 0, 0] ![A, B, U₂, V₂] e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  have h5 : β ≤ δ := by
    refine le_of_mul_le_mul_right ?_ (hU'.trans hU)
    nlinarith
  have h6 : δ * (V₂ - V₁) ≤ 0 := by nlinarith
  have h7 : δ = 0 := le_antisymm (by
    by_contra h; push_neg at h; nlinarith [sub_pos.2 hV]) hd
  have h8 : β = 0 := le_antisymm (h7 ▸ h5) hb
  subst h7 h8
  exfalso; nlinarith

lemma ts5a : TS e0 ![A, B, U₁, V₁] ![1 - τ, τ, 0, 0] e0 e0 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  obtain rfl := zero_of_mul (hU'.trans hU) h2
  left; exact ⟨rfl, zero_of_mul hτ (by linarith)⟩

lemma ts5b : TS e0 ![A, B, U₁, V₁] ![1 - τ, τ, 0, 0] e1 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  obtain ⟨h0, h1, h2, h3⟩ : _ ∧ _ ∧ _ ∧ _ := ⟨H 0, H 1, H 2, H 3⟩
  clear H
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1 h2 h3
  obtain rfl := zero_of_mul (hU'.trans hU) h2
  exfalso; nlinarith

end coords

end QOU.MathlibExt.PL
