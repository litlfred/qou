/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Triple

set_option autoImplicit false

/-!
# Choosing the crossing point

The turning point `m` of the second link of a skein triple can be moved inside the triangle `a, b, m`, as
long as `[c, d]` still passes inside. So every inner point of `[a, b]` can be made the crossing point `x₁`
(`SkeinAt.realign`).

Both crossing points can be made vertices. The third link then goes from `a` to `x₂` and on to `d`, and
from `c` to `x₁` and on to `b` (`SkeinAt.bend`): the two crossing points are the same for the three
links, and the links differ in the order in which they are joined.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c d m z u v w : Fin 3 → ℝ} {μ κ ν τ : ℝ}
  {P N O : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma tri_val (f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (hz : z ∈ convexHull ℝ {u, v, w}) :
    ∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧ α + β + γ = 1 ∧ f z = α * f u + β * f v + γ * f w := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  exact ⟨α, β, γ, h1, h2, h3, h4, aff_three f _ _ _ h4⟩

/-- Barycentric coordinates in the triangle `a, b, m`. -/
lemma Chart.bary {X Y Z : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} (C : Chart X Y Z a b c d m μ κ ν) :
    ∃ A B G : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, (A a = 1 ∧ A b = 0 ∧ A m = 0) ∧ (B a = 0 ∧ B b = 1 ∧ B m = 0) ∧
      (G a = 0 ∧ G b = 0 ∧ G m = 1) ∧ (A c = (1 - μ) * (1 - ν) ∧ A d = (1 - μ) * (1 - ν)) ∧
      (B c = μ * (1 - ν) ∧ B d = μ * (1 - ν)) ∧ G c = ν ∧ G d = ν := by
  let I : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ := AffineMap.const ℝ _ 1
  have hA : ∀ z, ((1 - μ) • (I - Z) - X) z = (1 - μ) * (1 - Z z) - X z := fun z => rfl
  have hB : ∀ z, (μ • (I - Z) + X) z = μ * (1 - Z z) + X z := fun z => rfl
  refine ⟨(1 - μ) • (I - Z) - X, μ • (I - Z) + X, Z, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨C.Za, C.Zb, C.Zm⟩,
    ⟨?_, ?_⟩, ⟨?_, ?_⟩, C.Zc, C.Zd⟩ <;> first | rw [hA] | rw [hB]
  all_goals
    simp only [C.Xa, C.Xb, C.Xc, C.Xd, C.Xm, C.Za, C.Zb, C.Zc, C.Zd, C.Zm]; ring

/-- The numbers that place the new turning point. -/
lemma weights {μ' : ℝ} (μ0 : 0 < μ) (μ1 : μ < 1) (ν0 : 0 < ν) (ν1 : ν < 1) (h0 : 0 < μ') (h1 : μ' < 1) :
    ∃ t α β γ : ℝ, 0 < t ∧ 0 < α ∧ 0 < β ∧ 0 < γ ∧ α + β + γ = 1 ∧
      α = (1 + t) * ((1 - μ) * (1 - ν)) - t * (1 - μ') ∧ β = (1 + t) * (μ * (1 - ν)) - t * μ' ∧
      γ = (1 + t) * ν := by
  have p1 : 0 < 1 - μ := by linarith
  have p2 : 0 < 1 - ν := by linarith
  obtain ⟨t, ht⟩ : ∃ t, t = μ * (1 - μ) * (1 - ν) / 2 := ⟨_, rfl⟩
  have t0 : 0 < t := by rw [ht]; positivity
  have t1 : 2 * t < μ * (1 - ν) := by
    rw [ht]; nlinarith [mul_pos (mul_pos μ0 p2) μ0]
  have t2 : 2 * t < (1 - μ) * (1 - ν) := by
    rw [ht]; nlinarith [mul_pos (mul_pos p1 p2) p1]
  refine ⟨t, _, _, _, t0, ?_, ?_, ?_, ?_, rfl, rfl, rfl⟩
  · nlinarith [mul_pos t0 (mul_pos p1 p2), mul_pos t0 h0]
  · nlinarith [mul_pos t0 (mul_pos μ0 p2), mul_pos t0 (sub_pos.2 h1)]
  · positivity
  · ring

/-- The two moves that take the turning point to another place in the triangle. -/
lemma SkeinAt.move_m (h : SkeinAt S a b c d m μ κ ν P N O) {μ' t α β γ : ℝ} (h0 : 0 < μ') (h1 : μ' < 1)
    (t0 : 0 < t) (α0 : 0 < α) (β0 : 0 < β) (γ0 : 0 < γ) (hsum : α + β + γ = 1)
    (hα : α = (1 + t) * ((1 - μ) * (1 - ν)) - t * (1 - μ')) (hβ : β = (1 + t) * (μ * (1 - ν)) - t * μ')
    (hγ : γ = (1 + t) * ν) {m' : Fin 3 → ℝ} (hm' : m' = α • a + β • b + γ • m)
    (k' : m' ∈ convexHull ℝ {a, b, c, d, m}) :
    ∃ N', DeltaEquiv N N' ∧ N'.dedges = insert (a, m') (insert (m', b) (insert (c, d) S)) := by
  obtain ⟨fX, fY, fZ, C, -⟩ := h.cross.exists_chart
  generalize affAt (pt a b μ) fX = X at C
  generalize affAt (pt a b μ) fY = Y at C
  generalize affAt (pt a b μ) fZ = Z at C
  have κ0 := h.cross.κ0
  have κ1 := h.cross.κ1
  have ν0 := h.cross.ν0
  obtain ⟨A, B, G, ⟨Aa, Ab, Am⟩, ⟨Ba, Bb, Bm⟩, ⟨Ga, Gb, Gm⟩, ⟨Ac, Ad⟩, ⟨Bc, Bd⟩, Gc, Gd⟩ := C.bary
  have val : ∀ F : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, F m' = α * F a + β * F b + γ * F m := fun F => by
    rw [hm', aff_three F _ _ _ hsum]
  have Am' : A m' = α := by rw [val, Aa, Ab, Am]; ring
  have Bm' : B m' = β := by rw [val, Ba, Bb, Bm]; ring
  have Gm' : G m' = γ := by rw [val, Ga, Gb, Gm]; ring
  have Ym' : Y m' = 0 := by rw [val, C.Ya, C.Yb, C.Ym]; ring
  have yc : Y c ≠ 0 := by rw [C.Yc]; linarith
  have yd : Y d ≠ 0 := by rw [C.Yd]; linarith
  obtain ⟨F₁, hF₁⟩ : ∃ F : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, ∀ z, F z = α * B z - 2 * β * A z :=
    ⟨α • B - (2 * β) • A, fun _ => rfl⟩
  obtain ⟨F₂, hF₂⟩ : ∃ F : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, ∀ z, F z = β * G z - γ * B z :=
    ⟨β • G - γ • B, fun _ => rfl⟩
  obtain ⟨F₃, hF₃⟩ : ∃ F : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, ∀ z, F z = α * G z - γ * A z :=
    ⟨α • G - γ • A, fun _ => rfl⟩
  -- the first move
  have hcl1 : Clean a m m' (insert (m, b) (insert (c, d) S)) := by
    refine Clean.insert (fun z hz hz' => ?_) (Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri c5a c5m k' fun z hz hz' => ?_))
    · have T := tri_top (f := F₁) (r := 0) (by rw [hF₁, Aa, Ba]; linarith)
        (by rw [hF₁, Am, Bm]; ring) (by rw [hF₁, Am', Bm']; nlinarith [mul_pos α0 β0]) hz
      exact Or.inr (T.2 (seg_ge (by rw [hF₁, Am, Bm]; linarith) (by rw [hF₁, Ab, Bb]; linarith) hz'))
    · exfalso
      have e1 : F₂ z = β * ν - γ * (μ * (1 - ν)) :=
        seg_const (f := F₂) (by rw [hF₂, Gc, Bc])
          (by rw [hF₂, Gd, Bd]) hz'
      obtain ⟨x, y, w, x0, y0, w0, hs, e2⟩ := tri_val F₂ hz
      have e3 : F₂ a = 0 := by rw [hF₂, Ga, Ba]; ring
      have e4 : F₂ m = β := by rw [hF₂, Gm, Bm]; ring
      have e5 : F₂ m' = 0 := by rw [hF₂, Gm', Bm']; ring
      rw [e1, e3, e4, e5] at e2
      have e6 : β * ν - γ * (μ * (1 - ν)) = -(t * μ' * ν) := by rw [hβ, hγ]; ring
      rw [e6] at e2
      have := mul_pos (mul_pos t0 h0) ν0
      have := mul_nonneg y0 β0.le
      linarith
    · have e := tri_const C.Ya C.Ym Ym' hz
      rcases hz' with rfl | rfl | rfl | rfl
      · exact Or.inl rfl
      · exfalso
        have T := tri_top (f := F₁) (r := 0) (by rw [hF₁, Aa, Ba]; linarith)
          (by rw [hF₁, Am, Bm]; ring) (by rw [hF₁, Am', Bm']; nlinarith [mul_pos α0 β0]) hz
        rw [hF₁, Ab, Bb] at T; linarith [T.1]
      · exact absurd e yc
      · exact absurd e yd
  obtain ⟨N₁, dN₁, eN₁⟩ := exists_insert h.other (Or.inl (frame_of (f := B) (g := G) (by
    rw [Ba, Ga, Bm, Gm, Bm', Gm']; intro e; linarith))) hcl1
  -- the second move
  have hcl2 : Clean m' b m (insert (a, m') (insert (c, d) S)) := by
    have T : ∀ z ∈ convexHull ℝ {m', b, m}, A z ≤ α ∧ (α ≤ A z → z = m') := fun z hz =>
      tri_top (f := A) (u := b) (v := m') (w := m) (by rw [Ab]; exact α0) Am' (by rw [Am]; exact α0)
        (by rwa [insert_comm] at hz)
    have α1 : α ≤ 1 := by linarith
    refine Clean.insert (fun z hz hz' => ?_) (Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri k' c5b c5m fun z hz hz' => ?_))
    · exact Or.inl ((T z hz).2 (seg_ge (by rw [Aa]; exact α1) Am'.ge hz'))
    · exfalso
      have e1 : F₃ z = α * ν - γ * ((1 - μ) * (1 - ν)) :=
        seg_const (f := F₃) (by rw [hF₃, Gc, Ac])
          (by rw [hF₃, Gd, Ad]) hz'
      obtain ⟨x, y, w, x0, y0, w0, hs, e2⟩ := tri_val F₃ hz
      have e3 : F₃ m' = 0 := by rw [hF₃, Gm', Am']; ring
      have e4 : F₃ b = 0 := by rw [hF₃, Gb, Ab]; ring
      have e5 : F₃ m = α := by rw [hF₃, Gm, Am]; ring
      rw [e1, e3, e4, e5] at e2
      have e6 : α * ν - γ * ((1 - μ) * (1 - ν)) = -(t * (1 - μ') * ν) := by rw [hα, hγ]; ring
      rw [e6] at e2
      have := mul_pos (mul_pos t0 (sub_pos.2 h1)) ν0
      have := mul_nonneg w0 α0.le
      linarith
    · have e := tri_const Ym' C.Yb C.Ym hz
      rcases hz' with rfl | rfl | rfl | rfl
      · exact Or.inl ((T _ hz).2 (by rw [Aa]; exact α1))
      · exact Or.inr rfl
      · exact absurd e yc
      · exact absurd e yd
  have hm'b : m' ≠ b := fun e => by rw [e, Ab] at Am'; linarith
  obtain ⟨N', dN', eN'⟩ := exists_remove (L' := N₁) (S := insert (a, m') (insert (c, d) S))
    (by rw [eN₁]; ext e; simp only [mem_insert_iff]; tauto) hm'b hcl2
  refine ⟨N', Relation.EqvGen.trans _ _ _ dN₁.deltaEquiv (Relation.EqvGen.symm _ _ dN'.deltaEquiv), ?_⟩
  rw [eN']; ext e; simp only [mem_insert_iff]; tauto

/-- **Every inner point of `[a, b]` can be the crossing point.** -/
theorem SkeinAt.realign (h : SkeinAt S a b c d m μ κ ν P N O) {μ' : ℝ} (h0 : 0 < μ') (h1 : μ' < 1) :
    ∃ m' ν' N', SkeinAt S a b c d m' μ' κ ν' P N' O ∧ DeltaEquiv N N' := by
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := id h.cross
  obtain ⟨t, α, β, γ, t0, α0, β0, γ0, hsum, hα, hβ, hγ⟩ := weights μ0 μ1 ν0 ν1 h0 h1
  obtain ⟨m', hm'⟩ : ∃ m', m' = α • a + β • b + γ • m := ⟨_, rfl⟩
  have k' : m' ∈ convexHull ℝ {a, b, c, d, m} :=
    hull_five c5a c5b c5m (mem_tri.2 ⟨α, β, γ, α0.le, β0.le, γ0.le, hsum, hm'.symm⟩)
  obtain ⟨N', dN, eN'⟩ := h.move_m h0 h1 t0 α0 β0 γ0 hsum hα hβ hγ hm' k'
  have q : 0 < 1 + t := by linarith
  refine ⟨m', 1 / (1 + t), N', ⟨⟨hpos, h0, h1, κ0, κ1, by positivity, ?_, ?_⟩, ?_, h.pass, eN', h.smooth⟩,
    dN⟩
  · rw [div_lt_one q]; linarith
  · have e1 : (1 + t) * (1 / (1 + t)) = 1 := mul_one_div_cancel q.ne'
    generalize 1 / (1 + t) = r at e1 ⊢
    have e2 : pt (pt a b μ') m' r = (1 - r) • pt a b μ' + r • m' := by unfold pt; module
    have e3 : m' = (1 + t) • pt c d κ - t • pt a b μ' := by
      rw [heq, hm', hα, hβ, hγ]; unfold pt; module
    have e4 : r * t = 1 - r := by linarith
    rw [e2, e3, smul_sub, smul_smul, smul_smul, mul_comm r (1 + t), e1, e4]; module
  · intro e he z hz hz'
    exact h.clean e he z (five_sub c5a c5b c5c c5d k' hz) hz'

/-- The second strand of the second link gets the vertex `x₂`. -/
lemma SkeinAt.bend_other (h : SkeinAt S a b c d m μ κ ν P N O) :
    ∃ N', DeltaEquiv N N' ∧
      N'.dedges = insert (a, m) (insert (m, b) (insert (c, pt c d κ) (insert (pt c d κ, d) S))) := by
  obtain ⟨fX, fY, fZ, C, -⟩ := h.cross.exists_chart
  generalize affAt (pt a b μ) fX = X at C
  generalize affAt (pt a b μ) fY = Y at C
  generalize affAt (pt a b μ) fZ = Z at C
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := id h.cross
  have k₁ : pt a b μ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5a c5b μ0.le μ1.le
  have k₂ : pt c d κ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5c c5d κ0.le κ1.le
  have X₁ : X (pt a b μ) = 0 := by rw [aff_pt, C.Xa, C.Xb]; ring
  have Y₁ : Y (pt a b μ) = 0 := by rw [aff_pt, C.Ya, C.Yb]; ring
  have Z₁ : Z (pt a b μ) = 0 := by rw [aff_pt, C.Za, C.Zb]; ring
  have X₂ : X (pt c d κ) = 0 := by rw [aff_pt, C.Xc, C.Xd]; ring
  have Y₂ : Y (pt c d κ) = 0 := by rw [aff_pt, C.Yc, C.Yd]; ring
  have Z₂ : Z (pt c d κ) = ν := by rw [aff_pt, C.Zc, C.Zd]; ring
  have op : pt c d κ ∈ openSegment ℝ c d := pt_open κ0 κ1
  generalize pt a b μ = x₁ at *
  generalize pt c d κ = x₂ at *
  -- the second link
  have hclN : Clean c d x₂ (insert (a, m) (insert (m, b) S)) := by
    refine Clean.insert (fun z hz hz' => ?_) (Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri c5c c5d k₂ fun z hz hz' => ?_))
    · have e1 := tri_const C.Xc C.Xd X₂ hz
      have e2 := tri_const C.Zc C.Zd Z₂ hz
      exfalso
      obtain ⟨β, b0, b1, rfl⟩ := aff_seg hz'
      rw [aff_pt] at e1 e2
      simp only [C.Xa, C.Xm, C.Za, C.Zm] at e1 e2
      nlinarith
    · have e1 := tri_const C.Xc C.Xd X₂ hz
      have e2 := tri_const C.Zc C.Zd Z₂ hz
      exfalso
      obtain ⟨β, b0, b1, rfl⟩ := aff_seg hz'
      rw [aff_pt] at e1 e2
      simp only [C.Xm, C.Zm, C.Xb, C.Zb] at e1 e2
      nlinarith
    · have e := tri_const C.Zc C.Zd Z₂ hz
      rcases hz' with rfl | rfl | rfl | rfl
      · rw [C.Za] at e; linarith
      · rw [C.Zb] at e; linarith
      · exact Or.inl rfl
      · exact Or.inr rfl
  obtain ⟨N', dN, eN⟩ := exists_insert (S := insert (a, m) (insert (m, b) S)) (h.other.trans (by
    ext e; simp only [mem_insert_iff]; tauto)) (Or.inr op) hclN
  refine ⟨N', dN.deltaEquiv, ?_⟩
  rw [eN]; ext e; simp only [mem_insert_iff]; tauto

/-- The strands of the third link get the vertices `x₂` and `x₁`. -/
lemma SkeinAt.bend_smooth (h : SkeinAt S a b c d m μ κ ν P N O) :
    ∃ O', DeltaEquiv O O' ∧ O'.dedges = insert (a, pt c d κ) (insert (pt c d κ, d)
        (insert (c, pt a b μ) (insert (pt a b μ, b) S))) := by
  obtain ⟨fX, fY, fZ, C, -⟩ := h.cross.exists_chart
  generalize affAt (pt a b μ) fX = X at C
  generalize affAt (pt a b μ) fY = Y at C
  generalize affAt (pt a b μ) fZ = Z at C
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := id h.cross
  have k₁ : pt a b μ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5a c5b μ0.le μ1.le
  have k₂ : pt c d κ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5c c5d κ0.le κ1.le
  have X₁ : X (pt a b μ) = 0 := by rw [aff_pt, C.Xa, C.Xb]; ring
  have Y₁ : Y (pt a b μ) = 0 := by rw [aff_pt, C.Ya, C.Yb]; ring
  have Z₁ : Z (pt a b μ) = 0 := by rw [aff_pt, C.Za, C.Zb]; ring
  have X₂ : X (pt c d κ) = 0 := by rw [aff_pt, C.Xc, C.Xd]; ring
  have Y₂ : Y (pt c d κ) = 0 := by rw [aff_pt, C.Yc, C.Yd]; ring
  have Z₂ : Z (pt c d κ) = ν := by rw [aff_pt, C.Zc, C.Zd]; ring
  generalize pt a b μ = x₁ at *
  generalize pt c d κ = x₂ at *
  obtain ⟨F, hF⟩ : ∃ F : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, ∀ z, F z = X z - Y z := ⟨X - Y, fun _ => rfl⟩
  -- the third link, first strand
  have fa : F a < 0 := by rw [hF, C.Xa, C.Ya]; linarith
  have fd : F d < 0 := by rw [hF, C.Xd, C.Yd]; linarith
  have fb : 0 < F b := by rw [hF, C.Xb, C.Yb]; linarith
  have fc : 0 < F c := by rw [hF, C.Xc, C.Yc]; linarith
  have f₁ : F x₁ = 0 := by rw [hF, X₁, Y₁, sub_zero]
  have f₂ : F x₂ = 0 := by rw [hF, X₂, Y₂, sub_zero]
  have hcl1 : Clean a d x₂ (insert (c, b) S) := by
    have T : ∀ z ∈ convexHull ℝ {a, d, x₂}, F z ≤ 0 := fun z hz =>
      (tri_top (f := F) (u := a) (v := x₂) (w := d) fa f₂ fd (by
        rwa [show ({a, x₂, d} : Set (Fin 3 → ℝ)) = {a, d, x₂} by
          ext; simp only [mem_insert_iff, mem_singleton_iff]; tauto])).1
    refine Clean.insert (fun z hz hz' => ?_) (h.clean_tri c5a c5d k₂ fun z hz hz' => ?_)
    · exfalso
      obtain ⟨β, b0, b1, rfl⟩ := aff_seg hz'
      have := T _ hz
      rw [aff_pt] at this
      rcases b0.eq_or_lt with rfl | b0
      · linarith
      · nlinarith [mul_pos b0 fb, mul_nonneg (sub_nonneg.2 b1) fc.le]
    · rcases hz' with rfl | rfl | rfl | rfl
      · exact Or.inl rfl
      · linarith [T _ hz]
      · linarith [T _ hz]
      · exact Or.inr rfl
  obtain ⟨O₁, dO₁, eO₁⟩ := exists_insert h.smooth (Or.inl (frame_of (f := X) (g := Y) (by
    rw [C.Xa, C.Ya, C.Xd, C.Yd, X₂, Y₂]; intro e; nlinarith [mul_pos μ0 (sub_pos.2 κ1)]))) hcl1
  -- the third link, second strand
  have hcl2 : Clean c b x₁ (insert (a, x₂) (insert (x₂, d) S)) := by
    have T : ∀ z ∈ convexHull ℝ {c, b, x₁}, 0 ≤ F z ∧ (F z ≤ 0 → z = x₁) := fun z hz =>
      tri_bot (f := F) (u := x₁) (v := c) (w := b) f₁ fc fb (by
        rwa [show ({x₁, c, b} : Set (Fin 3 → ℝ)) = {c, b, x₁} by
          ext; simp only [mem_insert_iff, mem_singleton_iff]; tauto])
    have key : ∀ {y}, F y < 0 → 0 ≤ Z y → x₁ ∈ segment ℝ y x₂ → False := by
      intro y hy hy' hx
      obtain ⟨β, b0, b1, e⟩ := aff_seg hx
      have e1 := congrArg F e
      have e2 := congrArg Z e
      rw [aff_pt, f₁, f₂] at e1
      rw [aff_pt, Z₁, Z₂] at e2
      have : 1 - β = 0 := by
        by_contra hc
        have : 0 < 1 - β := lt_of_le_of_ne (sub_nonneg.2 b1) (Ne.symm hc)
        nlinarith [mul_pos this (neg_pos.2 hy)]
      rw [this] at e2
      nlinarith
    refine Clean.insert (fun z hz hz' => ?_) (Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri c5c c5b k₁ fun z hz hz' => ?_))
    · have e := (T z hz).2 (seg_le fa.le f₂.le hz')
      exact (key fa C.Za.ge (e ▸ hz')).elim
    · have e := (T z hz).2 (seg_le f₂.le fd.le hz')
      rw [segment_symm] at hz'
      exact (key fd (by rw [C.Zd]; exact ν0.le) (e ▸ hz')).elim
    · rcases hz' with rfl | rfl | rfl | rfl
      · linarith [(T _ hz).1]
      · exact Or.inr rfl
      · exact Or.inl rfl
      · linarith [(T _ hz).1]
  obtain ⟨O', dO', eO'⟩ := exists_insert (L := O₁) (S := insert (a, x₂) (insert (x₂, d) S))
    (by rw [eO₁]; ext e; simp only [mem_insert_iff]; tauto) (Or.inl (frame_of (f := X) (g := Y) (by
    rw [C.Xc, C.Yc, C.Xb, C.Yb, X₁, Y₁]; intro e; nlinarith [mul_pos κ0 (sub_pos.2 μ1)]))) hcl2
  refine ⟨O', Relation.EqvGen.trans _ _ _ dO₁.deltaEquiv dO'.deltaEquiv, ?_⟩
  rw [eO']; ext e; simp only [mem_insert_iff]; tauto

/-- **Both crossing points become vertices.** -/
theorem SkeinAt.bend (h : SkeinAt S a b c d m μ κ ν P N O) :
    ∃ N' O', DeltaEquiv N N' ∧ DeltaEquiv O O' ∧
      N'.dedges = insert (a, m) (insert (m, b) (insert (c, pt c d κ) (insert (pt c d κ, d) S))) ∧
      O'.dedges = insert (a, pt c d κ) (insert (pt c d κ, d)
        (insert (c, pt a b μ) (insert (pt a b μ, b) S))) := by
  obtain ⟨N', dN, eN⟩ := h.bend_other
  obtain ⟨O', dO, eO⟩ := h.bend_smooth
  exact ⟨N', O', dN, dO, eN, eO⟩

end QOU.MathlibExt.PL
