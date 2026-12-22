/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspBottomBound

/-!
# QOU.Core.CuspNearVertex — a low point of a chimney is near a vertex

Let an ideal tetrahedron have one vertex at `∞`, so that it is the chimney over a positively
oriented triangle `a b c`, cut off below by a hemisphere `H ≥ 0` through `a, b, c`. This
module shows that its points of small height crowd into the three finite vertices, quantitatively:

* the chimney over the triangle is bounded horizontally (`tri_re_le`, `tri_im_le`);
* if `z + t j` is in the tetrahedron, then `Σ Λ_x Λ_y |x − y|² ≤ Δ² t²` for the barycentric
  weights `Λ` of `z` (the identity behind `QOU.Core.CuspBottomBound`). One weight, say `Λ_a`, is
  at least `Δ / 3`, so the other two are `O(t²)` and `|z − a|² = O(t⁴)`;
* suppose also that `z + t j` is outside a horoball at each finite vertex `x`:
  `t ≤ κ (|z − x|² + t²)`. Near `a` this says `t ≤ κ (O(t⁴) + t²)`, which fails for small `t`.

The conclusion (`chimney_low_near_vertex`): with `L` the product and `S` the sum of the squared
sides, `1 ≤ t` or `L ≤ κ t (18 S² + L)`. So outside the horoballs at the finite vertices, the
tetrahedron has a positive lower bound on its height. Ring and order arithmetic, no division.

-- Ref: [thurston1978] Ch. 4 (an ideal tetrahedron minus horoball neighbourhoods of its
-- vertices is compact); [ratcliffe] §10.4
-/

namespace QOU.Core.CuspNearVertex

open QOU.Core.IdealTetSideForms QOU.Core.PlaneTriangle QOU.Core.GeodesicHermitianForm
open QOU.Core.QuaternionPoincare QOU.Core.EdgeWedge Quaternion

/-- **The real step at one vertex.** With barycentric weights `Λ_a ≥ Δ/3`, the bottom bound
`Σ Λ Λ |side|² ≤ Δ² t²`, `Δ² |z − a|² ≤ 2 (Λ_b² |b − a|² + Λ_c² |c − a|²)` and the horoball
bound `t ≤ κ (|z − a|² + t²)`: either `1 ≤ t` or `L ≤ κ t (18 S² + L)`. -/
theorem vertex_case (Λa Λb Λc Δ t κ ab bc ac za : ℝ) (hΔ : 0 < Δ) (ha : 0 ≤ Λa)
    (hb : 0 ≤ Λb) (hc : 0 ≤ Λc) (hbig : Δ ≤ 3 * Λa)
    (hbot : Λa * Λb * ab + Λb * Λc * bc + Λa * Λc * ac ≤ Δ ^ 2 * t ^ 2)
    (hab : 0 < ab) (hbc : 0 < bc) (hac : 0 < ac)
    (hza : Δ ^ 2 * za ≤ 2 * (Λb ^ 2 * ab + Λc ^ 2 * ac)) (ht : 0 < t) (hκ : 0 ≤ κ)
    (hk : t ≤ κ * (za + t ^ 2)) :
    1 ≤ t ∨ ab * bc * ac ≤ κ * t * (18 * (ab + bc + ac) ^ 2 + ab * bc * ac) := by
  rcases le_or_gt 1 t with h1 | h1
  · exact Or.inl h1
  right
  have hΔ2 : 0 < Δ ^ 2 := by positivity
  -- the other two weights are `O(t²)`
  have hb1 : Λb * ab ≤ 3 * Δ * t ^ 2 := by
    have e1 : Λa * Λb * ab ≤ Δ ^ 2 * t ^ 2 := by
      nlinarith [mul_nonneg (mul_nonneg hb hc) hbc.le, mul_nonneg (mul_nonneg ha hc) hac.le]
    have e2 : Δ * (Λb * ab) ≤ 3 * (Λa * Λb * ab) := by
      nlinarith [mul_nonneg hb hab.le]
    nlinarith
  have hc1 : Λc * ac ≤ 3 * Δ * t ^ 2 := by
    have e1 : Λa * Λc * ac ≤ Δ ^ 2 * t ^ 2 := by
      nlinarith [mul_nonneg (mul_nonneg ha hb) hab.le, mul_nonneg (mul_nonneg hb hc) hbc.le]
    have e2 : Δ * (Λc * ac) ≤ 3 * (Λa * Λc * ac) := by
      nlinarith [mul_nonneg hc hac.le]
    nlinarith
  -- so `|z − a|² = O(t⁴)`
  have hb2 : (Λb * ab) ^ 2 ≤ 9 * Δ ^ 2 * t ^ 4 := by
    have := pow_le_pow_left₀ (mul_nonneg hb hab.le) hb1 2
    nlinarith [this]
  have hc2 : (Λc * ac) ^ 2 ≤ 9 * Δ ^ 2 * t ^ 4 := by
    have := pow_le_pow_left₀ (mul_nonneg hc hac.le) hc1 2
    nlinarith [this]
  have hz1 : Δ ^ 2 * (za * ab * ac) ≤ Δ ^ 2 * (18 * t ^ 4 * (ab + ac)) := by
    have e : Δ ^ 2 * za * (ab * ac) ≤ 2 * (Λb ^ 2 * ab + Λc ^ 2 * ac) * (ab * ac) :=
      mul_le_mul_of_nonneg_right hza (by positivity)
    have e2 : 2 * (Λb ^ 2 * ab + Λc ^ 2 * ac) * (ab * ac) =
        2 * (ac * (Λb * ab) ^ 2 + ab * (Λc * ac) ^ 2) := by ring
    nlinarith [mul_le_mul_of_nonneg_left hb2 hac.le, mul_le_mul_of_nonneg_left hc2 hab.le]
  have hz2 : za * ab * ac ≤ 18 * t ^ 4 * (ab + ac) := le_of_mul_le_mul_left hz1 hΔ2
  set S := ab + bc + ac with hS
  set L := ab * bc * ac with hL
  have hz3 : za * L ≤ 18 * t ^ 4 * S ^ 2 := by
    have e : za * L = (za * ab * ac) * bc := by rw [hL]; ring
    have e2 : (ab + ac) * bc ≤ S ^ 2 := by rw [hS]; nlinarith [mul_pos hab hac, mul_pos hab hbc]
    rw [e]
    calc za * ab * ac * bc ≤ 18 * t ^ 4 * (ab + ac) * bc :=
          mul_le_mul_of_nonneg_right hz2 hbc.le
      _ = 18 * t ^ 4 * ((ab + ac) * bc) := by ring
      _ ≤ 18 * t ^ 4 * S ^ 2 := mul_le_mul_of_nonneg_left e2 (by positivity)
  -- the horoball bound fails for small `t`
  have hL0 : 0 < L := by rw [hL]; positivity
  have hk2 : t * L ≤ κ * (18 * t ^ 4 * S ^ 2 + t ^ 2 * L) := by
    have e : t * L ≤ κ * (za + t ^ 2) * L := mul_le_mul_of_nonneg_right hk hL0.le
    have e2 : κ * (za + t ^ 2) * L = κ * (za * L + t ^ 2 * L) := by ring
    rw [e2] at e
    linarith [mul_le_mul_of_nonneg_left hz3 hκ]
  clear hz1 hz2 hz3 hb2 hc2 hb1 hc1 hbot hza hk hbig
  have ht2 : t ^ 2 ≤ 1 := by
    have : t ^ 2 ≤ 1 ^ 2 := pow_le_pow_left₀ ht.le h1.le 2
    simpa using this
  have ht3 : t ^ 3 ≤ t := by
    calc t ^ 3 = t * t ^ 2 := by ring
      _ ≤ t * 1 := mul_le_mul_of_nonneg_left ht2 ht.le
      _ = t := mul_one t
  have hk3 : t * L ≤ t * (κ * t * (18 * S ^ 2 + L)) := by
    have e : κ * (18 * t ^ 4 * S ^ 2 + t ^ 2 * L) = t * (κ * (18 * t ^ 3 * S ^ 2 + t * L)) := by
      ring
    rw [e] at hk2
    have e3 : κ * (18 * t ^ 3 * S ^ 2 + t * L) ≤ κ * t * (18 * S ^ 2 + L) := by
      have : 18 * t ^ 3 * S ^ 2 ≤ 18 * t * S ^ 2 :=
        mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg S)
      linarith [mul_le_mul_of_nonneg_left this hκ]
    linarith [mul_le_mul_of_nonneg_left e3 ht.le]
  exact le_of_mul_le_mul_left hk3 ht

/-- `cross (u, v)² ≤ |u|² |v|²` (Lagrange's identity). -/
theorem cross_sq_le (u₁ u₂ v₁ v₂ : ℝ) :
    (u₁ * v₂ - u₂ * v₁) ^ 2 ≤ (u₁ ^ 2 + u₂ ^ 2) * (v₁ ^ 2 + v₂ ^ 2) := by
  nlinarith [sq_nonneg (u₁ * v₁ + u₂ * v₂)]

/-- `|u + v|² ≤ 2 |u|² + 2 |v|²`. -/
theorem sq_add_le_two (u₁ u₂ v₁ v₂ : ℝ) :
    (u₁ + v₁) ^ 2 + (u₂ + v₂) ^ 2 ≤ 2 * (u₁ ^ 2 + u₂ ^ 2) + 2 * (v₁ ^ 2 + v₂ ^ 2) := by
  nlinarith [sq_nonneg (u₁ - v₁), sq_nonneg (u₂ - v₂)]

/-- **A triangle is bounded**: each coordinate of a point of a positively oriented triangle is
at most the sum of the absolute values of that coordinate at the vertices. -/
theorem tri_coord_bound {a b c z : ℂ} (hor : 0 < cross (b - a) (c - a)) (hz : z ∈ tri a b c) :
    |z.re| ≤ |a.re| + |b.re| + |c.re| ∧ |z.im| ≤ |a.im| + |b.im| + |c.im| := by
  obtain ⟨h1, h2, h3⟩ := hz
  simp only [cross, Complex.sub_re, Complex.sub_im] at h1 h2 h3 hor
  obtain ⟨Λa, hΛa⟩ : ∃ L, L = (c.re - b.re) * (z.im - b.im) - (c.im - b.im) * (z.re - b.re) :=
    ⟨_, rfl⟩
  obtain ⟨Λb, hΛb⟩ : ∃ L, L = (a.re - c.re) * (z.im - c.im) - (a.im - c.im) * (z.re - c.re) :=
    ⟨_, rfl⟩
  obtain ⟨Λc, hΛc⟩ : ∃ L, L = (b.re - a.re) * (z.im - a.im) - (b.im - a.im) * (z.re - a.re) :=
    ⟨_, rfl⟩
  obtain ⟨Δ, hΔ⟩ : ∃ L, L = (b.re - a.re) * (c.im - a.im) - (b.im - a.im) * (c.re - a.re) :=
    ⟨_, rfl⟩
  rw [← hΛa] at h2
  rw [← hΛb] at h3
  rw [← hΛc] at h1
  rw [← hΔ] at hor
  have hsum : Λa + Λb + Λc = Δ := by rw [hΛa, hΛb, hΛc, hΔ]; ring
  have hx : Δ * z.re = Λa * a.re + Λb * b.re + Λc * c.re := by rw [hΛa, hΛb, hΛc, hΔ]; ring
  have hy : Δ * z.im = Λa * a.im + Λb * b.im + Λc * c.im := by rw [hΛa, hΛb, hΛc, hΔ]; ring
  clear hΛa hΛb hΛc hΔ
  have bnd : ∀ u v w s : ℝ, Δ * s = Λa * u + Λb * v + Λc * w → |s| ≤ |u| + |v| + |w| := by
    intro u v w s hs
    have hu := abs_le.mp (le_refl |u|)
    have hv := abs_le.mp (le_refl |v|)
    have hw := abs_le.mp (le_refl |w|)
    have hu' := le_abs_self u
    have hv' := le_abs_self v
    have hw' := le_abs_self w
    have hu'' := neg_abs_le u
    have hv'' := neg_abs_le v
    have hw'' := neg_abs_le w
    have k1 : Λa * u ≤ Λa * |u| := mul_le_mul_of_nonneg_left hu' h2
    have k2 : Λb * v ≤ Λb * |v| := mul_le_mul_of_nonneg_left hv' h3
    have k3 : Λc * w ≤ Λc * |w| := mul_le_mul_of_nonneg_left hw' h1
    have k4 : -(Λa * |u|) ≤ Λa * u := by nlinarith
    have k5 : -(Λb * |v|) ≤ Λb * v := by nlinarith
    have k6 : -(Λc * |w|) ≤ Λc * w := by nlinarith
    have m1 : Λa * |u| ≤ Δ * |u| := mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg u)
    have m2 : Λb * |v| ≤ Δ * |v| := mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg v)
    have m3 : Λc * |w| ≤ Δ * |w| := mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg w)
    have up : Δ * s ≤ Δ * (|u| + |v| + |w|) := by linarith
    have lo : Δ * (-(|u| + |v| + |w|)) ≤ Δ * s := by linarith
    exact abs_le.mpr ⟨le_of_mul_le_mul_left lo hor, le_of_mul_le_mul_left up hor⟩
  exact ⟨bnd _ _ _ _ hx, bnd _ _ _ _ hy⟩

/-- **A low point of a chimney is near a vertex.** Let `z + t j` lie over the positively
oriented triangle `a b c`, on or above the hemisphere `H` through `a, b, c` (`A > 0`), and
outside the horoballs `t > κ (|z − x|² + t²)` at the three vertices. Then `1 ≤ t`, or
`L ≤ κ t (18 S² + L)` with `L` the product and `S` the sum of the squared sides. -/
theorem chimney_low_near_vertex (H : HermForm ℝ) (hβ : Horiz H.β) (hA : 0 < H.A) {a b c : ℂ}
    (ha : qb H (a, 1) = 0) (hb : qb H (b, 1) = 0) (hc : qb H (c, 1) = 0)
    (hor : 0 < cross (b - a) (c - a)) (p : Fin 3 → ℝ) (hz : (⟨p 0, p 1⟩ : ℂ) ∈ tri a b c)
    (hp : 0 < p 2) (hH : 0 ≤ H.eval (emb p)) (κ : ℝ) (hκ : 0 ≤ κ)
    (hka : p 2 ≤ κ * (Complex.normSq (⟨p 0, p 1⟩ - a) + p 2 ^ 2))
    (hkb : p 2 ≤ κ * (Complex.normSq (⟨p 0, p 1⟩ - b) + p 2 ^ 2))
    (hkc : p 2 ≤ κ * (Complex.normSq (⟨p 0, p 1⟩ - c) + p 2 ^ 2)) :
    1 ≤ p 2 ∨ Complex.normSq (b - a) * Complex.normSq (c - b) * Complex.normSq (a - c) ≤
      κ * p 2 * (18 * (Complex.normSq (b - a) + Complex.normSq (c - b) +
        Complex.normSq (a - c)) ^ 2 +
        Complex.normSq (b - a) * Complex.normSq (c - b) * Complex.normSq (a - c)) := by
  have hq : ∀ z : ℂ, qb H (z, 1) = H.A * (z.re ^ 2 + z.im ^ 2) +
      2 * (H.β.re * z.re + H.β.imI * z.im) + H.D := by
    intro z
    simp only [qb, HermForm.evalPair, Quaternion.normSq_def', cq_re, cq_imI, cq_imJ, cq_imK,
      Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
      Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star,
      hβ.1, hβ.2, Complex.one_re, Complex.one_im]
    ring
  rw [hq] at ha hb hc
  rw [eval_emb_expand, hβ.1] at hH
  obtain ⟨h1, h2, h3⟩ := hz
  simp only [cross, Complex.sub_re, Complex.sub_im] at h1 h2 h3 hor
  simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im] at hka hkb hkc ⊢
  set x := p 0
  set y := p 1
  set t := p 2
  set A := H.A
  set β₀ := H.β.re
  set β₁ := H.β.imI
  set D := H.D
  obtain ⟨Λa, hΛa⟩ : ∃ L, L = (c.re - b.re) * (y - b.im) - (c.im - b.im) * (x - b.re) := ⟨_, rfl⟩
  obtain ⟨Λb, hΛb⟩ : ∃ L, L = (a.re - c.re) * (y - c.im) - (a.im - c.im) * (x - c.re) := ⟨_, rfl⟩
  obtain ⟨Λc, hΛc⟩ : ∃ L, L = (b.re - a.re) * (y - a.im) - (b.im - a.im) * (x - a.re) := ⟨_, rfl⟩
  obtain ⟨Δ, hΔ⟩ : ∃ L, L = (b.re - a.re) * (c.im - a.im) - (b.im - a.im) * (c.re - a.re) :=
    ⟨_, rfl⟩
  rw [← hΛa] at h2
  rw [← hΛb] at h3
  rw [← hΛc] at h1
  rw [← hΔ] at hor
  have hsum : Λa + Λb + Λc = Δ := by rw [hΛa, hΛb, hΛc, hΔ]; ring
  have hx : Δ * x = Λa * a.re + Λb * b.re + Λc * c.re := by rw [hΛa, hΛb, hΛc, hΔ]; ring
  have hy : Δ * y = Λa * a.im + Λb * b.im + Λc * c.im := by rw [hΛa, hΛb, hΛc, hΔ]; ring
  -- squared sides
  set ab := (a.re - b.re) ^ 2 + (a.im - b.im) ^ 2 with hab
  set bc := (b.re - c.re) ^ 2 + (b.im - c.im) ^ 2 with hbc
  set ac := (a.re - c.re) ^ 2 + (a.im - c.im) ^ 2 with hac
  -- the bottom bound
  have key : Δ ^ 2 * (A * (x ^ 2 + y ^ 2) + 2 * (β₀ * x + β₁ * y) + D) +
      A * (Λa * Λb * ab + Λb * Λc * bc + Λa * Λc * ac) =
      Δ * (Λa * (A * (a.re ^ 2 + a.im ^ 2) + 2 * (β₀ * a.re + β₁ * a.im) + D) +
        Λb * (A * (b.re ^ 2 + b.im ^ 2) + 2 * (β₀ * b.re + β₁ * b.im) + D) +
        Λc * (A * (c.re ^ 2 + c.im ^ 2) + 2 * (β₀ * c.re + β₁ * c.im) + D)) := by
    rw [hab, hbc, hac]
    linear_combination (A * (Δ * x + (Λa * a.re + Λb * b.re + Λc * c.re)) + 2 * Δ * β₀) * hx +
      (A * (Δ * y + (Λa * a.im + Λb * b.im + Λc * c.im)) + 2 * Δ * β₁) * hy +
      (A * (Λa * (a.re ^ 2 + a.im ^ 2) + Λb * (b.re ^ 2 + b.im ^ 2) + Λc * (c.re ^ 2 + c.im ^ 2)) -
        D * Δ) * hsum
  rw [ha, hb, hc, mul_zero, mul_zero, mul_zero, add_zero, add_zero, mul_zero] at key
  have hbot : Λa * Λb * ab + Λb * Λc * bc + Λa * Λc * ac ≤ Δ ^ 2 * t ^ 2 := by
    have e : A * (Δ ^ 2 * t ^ 2 - (Λa * Λb * ab + Λb * Λc * bc + Λa * Λc * ac)) =
        Δ ^ 2 * (A * (x ^ 2 + y ^ 2 + t ^ 2) + 2 * (β₀ * x + β₁ * y + 0 * t) + D) := by
      linear_combination -key
    have : 0 ≤ A * (Δ ^ 2 * t ^ 2 - (Λa * Λb * ab + Λb * Λc * bc + Λa * Λc * ac)) := by
      rw [e]; exact mul_nonneg (sq_nonneg _) hH
    have := (mul_nonneg_iff_of_pos_left hA).1 this
    linarith
  -- the sides are nonzero: `Δ² ≤ |b − a|² |c − a|²` and `Δ² ≤ |c − b|² |a − b|²`
  have cs := cross_sq_le
  have hΔ2 : 0 < Δ ^ 2 := by positivity
  have c1 : Δ ^ 2 ≤ ab * ac := by
    have := cs (b.re - a.re) (b.im - a.im) (c.re - a.re) (c.im - a.im)
    rw [hΔ, hab, hac]
    linarith [this, show ((b.re - a.re) ^ 2 + (b.im - a.im) ^ 2) * ((c.re - a.re) ^ 2 +
      (c.im - a.im) ^ 2) = ((a.re - b.re) ^ 2 + (a.im - b.im) ^ 2) * ((a.re - c.re) ^ 2 +
      (a.im - c.im) ^ 2) by ring]
  have c2 : Δ ^ 2 ≤ bc * ab := by
    have := cs (c.re - b.re) (c.im - b.im) (a.re - b.re) (a.im - b.im)
    have e : Δ = (c.re - b.re) * (a.im - b.im) - (c.im - b.im) * (a.re - b.re) := by
      rw [hΔ]; ring
    rw [e, hbc, hab]
    linarith [this, show ((c.re - b.re) ^ 2 + (c.im - b.im) ^ 2) * ((a.re - b.re) ^ 2 +
      (a.im - b.im) ^ 2) = ((b.re - c.re) ^ 2 + (b.im - c.im) ^ 2) * ((a.re - b.re) ^ 2 +
      (a.im - b.im) ^ 2) by ring]
  have hab' : 0 ≤ ab := by rw [hab]; positivity
  have hbc' : 0 ≤ bc := by rw [hbc]; positivity
  have hac' : 0 ≤ ac := by rw [hac]; positivity
  have hab0 : 0 < ab := pos_of_mul_pos_left (lt_of_lt_of_le hΔ2 c1) hac'
  have hac0 : 0 < ac := pos_of_mul_pos_right (lt_of_lt_of_le hΔ2 c1) hab'
  have hbc0 : 0 < bc := pos_of_mul_pos_left (lt_of_lt_of_le hΔ2 c2) hab'
  -- `Δ (z − x) = Σ_{y ≠ x} Λ_y (y − x)`, squared
  have sq2 := sq_add_le_two
  have hza : Δ ^ 2 * ((x - a.re) ^ 2 + (y - a.im) ^ 2) ≤ 2 * (Λb ^ 2 * ab + Λc ^ 2 * ac) := by
    have e1 : Δ * (x - a.re) = Λb * (b.re - a.re) + Λc * (c.re - a.re) := by
      linear_combination hx + a.re * hsum
    have e2 : Δ * (y - a.im) = Λb * (b.im - a.im) + Λc * (c.im - a.im) := by
      linear_combination hy + a.im * hsum
    have := sq2 (Λb * (b.re - a.re)) (Λb * (b.im - a.im)) (Λc * (c.re - a.re)) (Λc * (c.im - a.im))
    rw [← e1, ← e2] at this
    have q1 : Δ ^ 2 * ((x - a.re) ^ 2 + (y - a.im) ^ 2) = (Δ * (x - a.re)) ^ 2 + (Δ * (y - a.im)) ^ 2 := by ring
    have q2 : 2 * (Λb ^ 2 * ab + Λc ^ 2 * ac) = 2 * ((Λb * (b.re - a.re)) ^ 2 + (Λb * (b.im - a.im)) ^ 2) +
        2 * ((Λc * (c.re - a.re)) ^ 2 + (Λc * (c.im - a.im)) ^ 2) := by
      simp only [hab, hac]; ring
    rw [q1, q2]
    exact this
  have hzb : Δ ^ 2 * ((x - b.re) ^ 2 + (y - b.im) ^ 2) ≤ 2 * (Λc ^ 2 * bc + Λa ^ 2 * ab) := by
    have e1 : Δ * (x - b.re) = Λc * (c.re - b.re) + Λa * (a.re - b.re) := by
      linear_combination hx + b.re * hsum
    have e2 : Δ * (y - b.im) = Λc * (c.im - b.im) + Λa * (a.im - b.im) := by
      linear_combination hy + b.im * hsum
    have := sq2 (Λc * (c.re - b.re)) (Λc * (c.im - b.im)) (Λa * (a.re - b.re)) (Λa * (a.im - b.im))
    rw [← e1, ← e2] at this
    have q1 : Δ ^ 2 * ((x - b.re) ^ 2 + (y - b.im) ^ 2) = (Δ * (x - b.re)) ^ 2 + (Δ * (y - b.im)) ^ 2 := by ring
    have q2 : 2 * (Λc ^ 2 * bc + Λa ^ 2 * ab) = 2 * ((Λc * (c.re - b.re)) ^ 2 + (Λc * (c.im - b.im)) ^ 2) +
        2 * ((Λa * (a.re - b.re)) ^ 2 + (Λa * (a.im - b.im)) ^ 2) := by
      simp only [hbc, hab]; ring
    rw [q1, q2]
    exact this
  have hzc : Δ ^ 2 * ((x - c.re) ^ 2 + (y - c.im) ^ 2) ≤ 2 * (Λa ^ 2 * ac + Λb ^ 2 * bc) := by
    have e1 : Δ * (x - c.re) = Λa * (a.re - c.re) + Λb * (b.re - c.re) := by
      linear_combination hx + c.re * hsum
    have e2 : Δ * (y - c.im) = Λa * (a.im - c.im) + Λb * (b.im - c.im) := by
      linear_combination hy + c.im * hsum
    have := sq2 (Λa * (a.re - c.re)) (Λa * (a.im - c.im)) (Λb * (b.re - c.re)) (Λb * (b.im - c.im))
    rw [← e1, ← e2] at this
    have q1 : Δ ^ 2 * ((x - c.re) ^ 2 + (y - c.im) ^ 2) = (Δ * (x - c.re)) ^ 2 + (Δ * (y - c.im)) ^ 2 := by ring
    have q2 : 2 * (Λa ^ 2 * ac + Λb ^ 2 * bc) = 2 * ((Λa * (a.re - c.re)) ^ 2 + (Λa * (a.im - c.im)) ^ 2) +
        2 * ((Λb * (b.re - c.re)) ^ 2 + (Λb * (b.im - c.im)) ^ 2) := by
      simp only [hac, hbc]; ring
    rw [q1, q2]
    exact this
  -- the conclusion, in the squared sides
  have eL : ((b.re - a.re) * (b.re - a.re) + (b.im - a.im) * (b.im - a.im)) *
      ((c.re - b.re) * (c.re - b.re) + (c.im - b.im) * (c.im - b.im)) *
      ((a.re - c.re) * (a.re - c.re) + (a.im - c.im) * (a.im - c.im)) = ab * bc * ac := by
    simp only [hab, hbc, hac]; ring
  have eS : (b.re - a.re) * (b.re - a.re) + (b.im - a.im) * (b.im - a.im) +
      ((c.re - b.re) * (c.re - b.re) + (c.im - b.im) * (c.im - b.im)) +
      ((a.re - c.re) * (a.re - c.re) + (a.im - c.im) * (a.im - c.im)) = ab + bc + ac := by
    simp only [hab, hbc, hac]; ring
  rw [eL, eS]
  have hza0 : t ≤ κ * (((x - a.re) ^ 2 + (y - a.im) ^ 2) + t ^ 2) := by
    convert hka using 3; ring
  have hzb0 : t ≤ κ * (((x - b.re) ^ 2 + (y - b.im) ^ 2) + t ^ 2) := by
    convert hkb using 3; ring
  have hzc0 : t ≤ κ * (((x - c.re) ^ 2 + (y - c.im) ^ 2) + t ^ 2) := by
    convert hkc using 3; ring
  clear_value ab bc ac
  rcases le_or_gt Δ (3 * Λa) with hA3 | hA3
  · exact vertex_case Λa Λb Λc Δ t κ ab bc ac _ hor h2 h3 h1 hA3 hbot hab0 hbc0 hac0 hza hp hκ hza0
  rcases le_or_gt Δ (3 * Λb) with hB3 | hB3
  · rcases vertex_case Λb Λc Λa Δ t κ bc ac ab _ hor h3 h1 h2 hB3 (by linarith [hbot]) hbc0 hac0
      hab0 hzb hp hκ hzb0 with r | r
    · exact Or.inl r
    · right
      have e1 : bc * ac * ab = ab * bc * ac := by ring
      have e2 : bc + ac + ab = ab + bc + ac := by ring
      rw [e1, e2] at r
      exact r
  · have hC3 : Δ ≤ 3 * Λc := by linarith
    rcases vertex_case Λc Λa Λb Δ t κ ac ab bc _ hor h1 h2 h3 hC3 (by linarith [hbot]) hac0 hab0
      hbc0 hzc hp hκ hzc0 with r | r
    · exact Or.inl r
    · right
      have e1 : ac * ab * bc = ab * bc * ac := by ring
      have e2 : ac + ab + bc = ab + bc + ac := by ring
      rw [e1, e2] at r
      exact r

end QOU.Core.CuspNearVertex
