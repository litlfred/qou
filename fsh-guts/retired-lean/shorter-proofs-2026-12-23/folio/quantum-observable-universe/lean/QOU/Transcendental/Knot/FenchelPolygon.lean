import Mathlib.Geometry.Euclidean.Angle.Unoriented.Basic

/-!
# Fenchel's theorem for closed polygons: total curvature is at least `2π`

The first step towards Milnor's total-curvature bridge
(`prop:milnor-total-curvature-bridge`, Milnor 1950): every closed curve has total curvature at
least `2π`, which is the `b(L) ≥ 1` half of `κ ≥ 2π b(L)`. Milnor works with polygons, and so
does this file.

## Setting

A closed polygon is given by its edge vectors `e₀, …, e_{n-1}` in any real inner product space:
each is nonzero, and they sum to zero (the polygon closes up). Its **total curvature** is the sum
of the turning angles between consecutive edges, cyclically,

    K = ∠(e₀, e₁) + ∠(e₁, e₂) + ⋯ + ∠(e_{n-1}, e₀),

where `∠` is the unoriented angle `InnerProductGeometry.angle`. This is the usual total curvature
of a polygon (the sum of its exterior angles), and the total curvature of a smooth curve is the
supremum of `K` over inscribed polygons (Milnor 1950, §2).

## Theorem

`two_pi_le_cycCurv`: for every nonempty list of nonzero vectors summing to zero,
`2π ≤ K`. `two_pi_le_polygonCurv` restates it for the edges of a closed polygon given by its
vertices.

## Proof

Induction on the number of edges, merging two consecutive edges into one.

1. **Spherical triangle inequality** (`angle_le_angle_add_angle`):
   `∠(x, z) ≤ ∠(x, y) + ∠(y, z)` for nonzero `x, y, z`. For unit vectors, with `a = ∠(x,y)` and
   `b = ∠(y,z)`, either `a + b ≥ π` or `cos (a + b) ≤ ⟪x, z⟫`; the second is Cauchy–Schwarz
   for the components of `x` and `z` orthogonal to `y`, whose lengths are `sin a` and `sin b`.
2. **The sum of two vectors lies between them** (`angle_add_angle_add`):
   `∠(u, u + v) + ∠(u + v, v) = ∠(u, v)` when `u, v, u + v` are nonzero. Both sides have the
   same cosine, and both lie in `[0, π]`.
3. **Merging two edges does not increase `K`** (`cycCurv_merge_le`). Replace consecutive
   edges `u, v` by `u + v`. The two new turning angles at `u + v` are bounded by the three old
   ones at `u` and `v`, by 1 and 2. If `u + v = 0`, delete both edges instead
   (`cycCurv_cancel_le`); then `∠(u, v) = π` pays for the triangle inequality across the gap.
4. **Two edges.** A closed polygon with two edges `u, -u` has `K = π + π = 2π`.

Merging keeps the edges nonzero and their sum zero, so after finitely many merges the polygon has
two edges and `K = 2π`; since no merge increased `K`, the original `K ≥ 2π`.

## Scope

This proves Fenchel's inequality for closed polygons in any real inner product space, ℝ³
included. It does not prove Milnor's bound `κ ≥ 2π b(L)` for `b(L) ≥ 2`, which needs the
Crofton formula (an average over directions of the number of height maxima), nor the upper bound.
Milnor's theorem itself, for smooth links, is `MilnorSmooth.milnor_bridge`
(`QOU/Transcendental/Knot/MilnorSmooth/BridgeTheorem.lean`).

## Base ring

`ℝ`: angles are values of `Real.arccos`. No measured value enters.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-- Ref: [fenchel1929] W. Fenchel, Über Krümmung und Windung geschlossener Raumkurven,
--      Math. Ann. 101 (1929) 238–252.
-/

namespace QOU.Transcendental.Knot.FenchelPolygon

open InnerProductGeometry Real

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-! ## 1. The spherical triangle inequality -/

/-- `sin (∠(x, y)) = ‖x - ⟪x, y⟫ • y‖` for unit vectors. -/
theorem sin_angle_eq_norm_perp {x y : V} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    sin (angle x y) = ‖x - ⟪x, y⟫ • y‖ := by
  have hc : cos (angle x y) = ⟪x, y⟫ := by rw [cos_angle, hx, hy]; simp
  have hs0 : 0 ≤ sin (angle x y) := sin_nonneg_of_nonneg_of_le_pi (angle_nonneg x y) (angle_le_pi x y)
  have hsq : ‖x - ⟪x, y⟫ • y‖ ^ 2 = 1 - ⟪x, y⟫ ^ 2 := by
    rw [← real_inner_self_eq_norm_sq]
    simp only [inner_sub_left, inner_sub_right, inner_smul_left, inner_smul_right,
      real_inner_self_eq_norm_sq, hx, hy, real_inner_comm x y, conj_trivial]
    ring
  have h2 : sin (angle x y) ^ 2 = ‖x - ⟪x, y⟫ • y‖ ^ 2 := by rw [sin_sq, hc, hsq]
  exact (pow_left_inj₀ hs0 (norm_nonneg _) two_ne_zero).mp h2

/-- The spherical triangle inequality for unit vectors. -/
theorem angle_le_angle_add_angle_of_unit {x y z : V} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hz : ‖z‖ = 1) : angle x z ≤ angle x y + angle y z := by
  set a := angle x y
  set b := angle y z
  by_cases hab : π ≤ a + b
  · exact (angle_le_pi x z).trans hab
  push_neg at hab
  have ha0 : 0 ≤ a := angle_nonneg x y
  have hb0 : 0 ≤ b := angle_nonneg y z
  have hca : cos a = ⟪x, y⟫ := by simp only [a]; rw [cos_angle, hx, hy]; simp
  have hcb : cos b = ⟪y, z⟫ := by simp only [b]; rw [cos_angle, hy, hz]; simp
  have hcc : cos (angle x z) = ⟪x, z⟫ := by rw [cos_angle, hx, hz]; simp
  have hsa : sin a = ‖x - ⟪x, y⟫ • y‖ := sin_angle_eq_norm_perp hx hy
  have hsb : sin b = ‖z - ⟪z, y⟫ • y‖ := by
    simp only [b]; rw [angle_comm]; exact sin_angle_eq_norm_perp hz hy
  -- the inner product of the two orthogonal components
  have hperp : ⟪x - ⟪x, y⟫ • y, z - ⟪z, y⟫ • y⟫ = ⟪x, z⟫ - ⟪x, y⟫ * ⟪y, z⟫ := by
    simp only [inner_sub_left, inner_sub_right, inner_smul_left, inner_smul_right,
      real_inner_self_eq_norm_sq, hy, real_inner_comm y z, real_inner_comm y x, conj_trivial]
    ring
  have hcs : -(‖x - ⟪x, y⟫ • y‖ * ‖z - ⟪z, y⟫ • y‖) ≤ ⟪x - ⟪x, y⟫ • y, z - ⟪z, y⟫ • y⟫ :=
    neg_le_of_abs_le (abs_real_inner_le_norm _ _)
  have hcos : cos (a + b) ≤ cos (angle x z) := by
    rw [cos_add, hca, hcb, hsa, hsb, hcc]
    linarith
  have hmem1 : angle x z ∈ Set.Icc 0 π := ⟨angle_nonneg x z, angle_le_pi x z⟩
  have hmem2 : a + b ∈ Set.Icc 0 π := ⟨by linarith, hab.le⟩
  exact (strictAntiOn_cos.le_iff_ge hmem2 hmem1).mp hcos

theorem norm_inv_norm_smul {x : V} (hx : x ≠ 0) : ‖‖x‖⁻¹ • x‖ = 1 := by
  rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx)]

/-- **The spherical triangle inequality**: `∠(x, z) ≤ ∠(x, y) + ∠(y, z)` for nonzero vectors. -/
theorem angle_le_angle_add_angle {x y z : V} (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0) :
    angle x z ≤ angle x y + angle y z := by
  have px : 0 < ‖x‖⁻¹ := inv_pos.mpr (norm_pos_iff.mpr hx)
  have py : 0 < ‖y‖⁻¹ := inv_pos.mpr (norm_pos_iff.mpr hy)
  have pz : 0 < ‖z‖⁻¹ := inv_pos.mpr (norm_pos_iff.mpr hz)
  have h := angle_le_angle_add_angle_of_unit (norm_inv_norm_smul hx) (norm_inv_norm_smul hy)
    (norm_inv_norm_smul hz)
  simpa only [angle_smul_left_of_pos _ _ px, angle_smul_right_of_pos _ _ px,
    angle_smul_left_of_pos _ _ py, angle_smul_right_of_pos _ _ py,
    angle_smul_left_of_pos _ _ pz, angle_smul_right_of_pos _ _ pz] using h

/-! ## 2. The sum of two vectors lies between them -/

/-- `∠(u, u + v) + ∠(u + v, v) = ∠(u, v)` for nonzero `u, v` with `u + v ≠ 0`. -/
theorem angle_add_angle_add {u v : V} (hu : u ≠ 0) (hv : v ≠ 0) (huv : u + v ≠ 0) :
    angle u (u + v) + angle (u + v) v = angle u v := by
  set p := ‖u‖
  set r := ‖v‖
  set N := ‖u + v‖
  set k := ⟪u, v⟫
  have hp : 0 < p := norm_pos_iff.mpr hu
  have hr : 0 < r := norm_pos_iff.mpr hv
  have hN : 0 < N := norm_pos_iff.mpr huv
  have hN2 : N ^ 2 = p ^ 2 + 2 * k + r ^ 2 := norm_add_sq_real u v
  have hk : |k| ≤ p * r := abs_real_inner_le_norm u v
  have hk1 : -(p * r) ≤ k := neg_le_of_abs_le hk
  have hk2 : k ≤ p * r := le_of_abs_le hk
  set β := angle u (u + v)
  set γ := angle (u + v) v
  set α := angle u v
  have hcβ : cos β = (p ^ 2 + k) / (p * N) := by
    simp only [β]; rw [cos_angle, inner_add_right, real_inner_self_eq_norm_sq]
  have hcγ : cos γ = (k + r ^ 2) / (N * r) := by
    simp only [γ]; rw [cos_angle, inner_add_left, real_inner_self_eq_norm_sq]
  have hcα : cos α = k / (p * r) := by simp only [α]; rw [cos_angle]
  have hβ0 : 0 ≤ β := angle_nonneg _ _
  have hγ0 : 0 ≤ γ := angle_nonneg _ _
  have hβπ : β ≤ π := angle_le_pi _ _
  have hγπ : γ ≤ π := angle_le_pi _ _
  -- the product of the two sines, through its square
  have hsβ : sin β ^ 2 = (p ^ 2 * r ^ 2 - k ^ 2) / (p ^ 2 * N ^ 2) := by
    rw [sin_sq, hcβ]
    field_simp
    rw [hN2]; ring
  have hsγ : sin γ ^ 2 = (p ^ 2 * r ^ 2 - k ^ 2) / (N ^ 2 * r ^ 2) := by
    rw [sin_sq, hcγ]
    field_simp
    rw [hN2]; ring
  have hD : 0 ≤ p ^ 2 * r ^ 2 - k ^ 2 := by nlinarith
  have hss : sin β * sin γ = (p ^ 2 * r ^ 2 - k ^ 2) / (p * N ^ 2 * r) := by
    have h0 : 0 ≤ sin β * sin γ :=
      mul_nonneg (sin_nonneg_of_nonneg_of_le_pi hβ0 hβπ) (sin_nonneg_of_nonneg_of_le_pi hγ0 hγπ)
    have h1 : 0 ≤ (p ^ 2 * r ^ 2 - k ^ 2) / (p * N ^ 2 * r) := by positivity
    refine (pow_left_inj₀ h0 h1 two_ne_zero).mp ?_
    rw [mul_pow, hsβ, hsγ]
    field_simp
  have hcos : cos (β + γ) = cos α := by
    rw [cos_add, hcβ, hcγ, hss, hcα]
    field_simp
    rw [hN2]; ring
  -- `β + γ ≤ π`, because `cos β + cos γ ≥ 0`
  have hsum : β + γ ≤ π := by
    have hnn : 0 ≤ cos β + cos γ := by
      rw [hcβ, hcγ, div_add_div _ _ (by positivity) (by positivity)]
      apply div_nonneg _ (by positivity)
      nlinarith [mul_nonneg (add_pos hp hr).le (by linarith : (0 : ℝ) ≤ p * r + k)]
    have h1 : cos (π - γ) ≤ cos β := by rw [cos_pi_sub]; linarith
    have hm1 : π - γ ∈ Set.Icc 0 π := ⟨by linarith, by linarith⟩
    have hm2 : β ∈ Set.Icc 0 π := ⟨hβ0, hβπ⟩
    have := (strictAntiOn_cos.le_iff_ge hm1 hm2).mp h1
    linarith
  exact injOn_cos ⟨by linarith, hsum⟩ ⟨angle_nonneg u v, angle_le_pi u v⟩ hcos

/-! ## 3. Total curvature of a closed polygon, and the merge step -/

/-- The sum of the turning angles along an open chain of edges. -/
noncomputable def chainCurv : List V → ℝ
  | [] => 0
  | [_] => 0
  | a :: b :: l => angle a b + chainCurv (b :: l)

/-- **The total curvature of a closed polygon** with edges `e₀, …, e_{n-1}`:
`∠(e₀, e₁) + ⋯ + ∠(e_{n-1}, e₀)`. -/
noncomputable def cycCurv : List V → ℝ
  | [] => 0
  | a :: l => chainCurv (a :: l ++ [a])

theorem chainCurv_append_single (b : V) :
    ∀ (l : List V) (h : l ≠ []), chainCurv (l ++ [b]) = chainCurv l + angle (l.getLast h) b
  | [], h => absurd rfl h
  | [a], _ => by simp [chainCurv]
  | a :: c :: l, _ => by
      have ih := chainCurv_append_single b (c :: l) (List.cons_ne_nil _ _)
      simp only [List.cons_append, chainCurv] at ih ⊢
      rw [ih, List.getLast_cons_cons]
      ring

theorem cycCurv_cons_cons_cons (a b r : V) (l : List V) :
    cycCurv (a :: b :: r :: l)
      = angle a b + angle b r + chainCurv (r :: l)
          + angle ((r :: l).getLast (List.cons_ne_nil _ _)) a := by
  have h := chainCurv_append_single a (r :: l) (List.cons_ne_nil _ _)
  simp only [cycCurv, List.cons_append, chainCurv] at h ⊢
  rw [h]; ring

theorem cycCurv_cons_cons (m r : V) (l : List V) :
    cycCurv (m :: r :: l)
      = angle m r + chainCurv (r :: l) + angle ((r :: l).getLast (List.cons_ne_nil _ _)) m := by
  have h := chainCurv_append_single m (r :: l) (List.cons_ne_nil _ _)
  simp only [cycCurv, List.cons_append, chainCurv] at h ⊢
  rw [h]; ring

theorem cycCurv_cons (r : V) (l : List V) :
    cycCurv (r :: l) = chainCurv (r :: l) + angle ((r :: l).getLast (List.cons_ne_nil _ _)) r := by
  have h := chainCurv_append_single r (r :: l) (List.cons_ne_nil _ _)
  simpa only [cycCurv, List.cons_append] using h

/-- **Merging two consecutive edges does not increase the total curvature.** -/
theorem cycCurv_merge_le {a b r : V} (l : List V) (ha : a ≠ 0) (hb : b ≠ 0) (hab : a + b ≠ 0)
    (hr : r ≠ 0) (hlast : (r :: l).getLast (List.cons_ne_nil _ _) ≠ 0) :
    cycCurv ((a + b) :: r :: l) ≤ cycCurv (a :: b :: r :: l) := by
  rw [cycCurv_cons_cons, cycCurv_cons_cons_cons]
  set z := (r :: l).getLast (List.cons_ne_nil _ _)
  have h1 : angle (a + b) r ≤ angle (a + b) b + angle b r := angle_le_angle_add_angle hab hb hr
  have h2 : angle z (a + b) ≤ angle z a + angle a (a + b) := angle_le_angle_add_angle hlast ha hab
  have h3 := angle_add_angle_add ha hb hab
  linarith

/-- **Deleting two opposite edges does not increase the total curvature.** -/
theorem cycCurv_cancel_le {a b r : V} (l : List V) (ha : a ≠ 0) (hab : a + b = 0)
    (hr : r ≠ 0) (hlast : (r :: l).getLast (List.cons_ne_nil _ _) ≠ 0) :
    cycCurv (r :: l) ≤ cycCurv (a :: b :: r :: l) := by
  have hb : b = -a := eq_neg_of_add_eq_zero_right hab
  rw [cycCurv_cons, cycCurv_cons_cons_cons]
  set z := (r :: l).getLast (List.cons_ne_nil _ _)
  have h1 : angle z r ≤ angle z a + angle a r := angle_le_angle_add_angle hlast ha hr
  have h2 : angle a r = π - angle b r := by rw [hb, angle_neg_left]; ring
  have h3 : angle a b = π := by rw [hb]; exact angle_self_neg_of_nonzero ha
  have h4 : 0 ≤ angle b r := angle_nonneg _ _
  linarith

/-! ## 4. Fenchel's theorem -/

omit [InnerProductSpace ℝ V] in
theorem getLast_mem' (l : List V) (h : l ≠ []) : l.getLast h ∈ l := List.getLast_mem h

/-- **Fenchel's theorem for closed polygons**: the edges of a closed polygon (nonzero vectors
summing to zero) have total curvature at least `2π`. -/
theorem two_pi_le_cycCurv :
    ∀ (n : ℕ) (l : List V), l.length = n → l ≠ [] → (∀ v ∈ l, v ≠ 0) → l.sum = 0 →
      2 * π ≤ cycCurv l := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro l hn hne hnz hsum
  match l, hn, hne, hnz, hsum with
  | [a], _, _, hnz, hsum =>
      exact absurd (by simpa using hsum) (hnz a (by simp))
  | [a, b], _, _, hnz, hsum =>
      have ha : a ≠ 0 := hnz a (by simp)
      have hb : b = -a := eq_neg_of_add_eq_zero_right (by simpa using hsum)
      have e1 : angle a b = π := by rw [hb]; exact angle_self_neg_of_nonzero ha
      have e2 : angle b a = π := by rw [hb]; exact angle_neg_self_of_nonzero ha
      simp only [cycCurv, List.cons_append, List.nil_append, chainCurv, e1, e2]
      linarith
  | a :: b :: r :: l, hn, _, hnz, hsum =>
      have ha : a ≠ 0 := hnz a (by simp)
      have hb : b ≠ 0 := hnz b (by simp)
      have hr : r ≠ 0 := hnz r (by simp)
      have hlast : (r :: l).getLast (List.cons_ne_nil _ _) ≠ 0 :=
        hnz _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (getLast_mem' _ _)))
      have hsum' : a + b + (r :: l).sum = 0 := by
        simpa only [List.sum_cons, add_assoc] using hsum
      by_cases hab : a + b = 0
      · -- delete the two opposite edges
        have hsr : (r :: l).sum = 0 := by rw [hab, zero_add] at hsum'; exact hsum'
        have hle := cycCurv_cancel_le l ha hab hr hlast
        have := ih (r :: l).length (by rw [← hn]; simp) (r :: l) rfl (List.cons_ne_nil _ _)
          (fun v hv => hnz v (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hv))) hsr
        linarith
      · -- merge the first two edges
        have hle := cycCurv_merge_le l ha hb hab hr hlast
        have hnz' : ∀ v ∈ (a + b) :: r :: l, v ≠ 0 := by
          intro v hv
          rcases List.mem_cons.mp hv with rfl | hv
          · exact hab
          · exact hnz v (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hv))
        have hs : ((a + b) :: r :: l).sum = 0 := by rw [List.sum_cons]; exact hsum'
        have := ih ((a + b) :: r :: l).length (by rw [← hn]; simp) _ rfl
          (List.cons_ne_nil _ _) hnz' hs
        linarith

/-- The edges `p (i+1) - p i` of the closed polygon with vertices `p 0, …, p n`
(indices mod `n + 1`). -/
noncomputable def polygonEdges {n : ℕ} (p : Fin (n + 1) → V) : List V :=
  List.ofFn fun i => p (finRotate (n + 1) i) - p i

/-- The total curvature of the closed polygon with vertices `p 0, …, p n`. -/
noncomputable def polygonCurv {n : ℕ} (p : Fin (n + 1) → V) : ℝ := cycCurv (polygonEdges p)

omit [InnerProductSpace ℝ V] in
theorem polygonEdges_sum {n : ℕ} (p : Fin (n + 1) → V) : (polygonEdges p).sum = 0 := by
  rw [polygonEdges, List.sum_ofFn, Finset.sum_sub_distrib,
    Equiv.sum_comp (finRotate (n + 1)) p, sub_self]

/-- **Fenchel's theorem for closed polygons, by vertices**: a closed polygon whose consecutive
vertices are distinct has total curvature at least `2π`. -/
theorem two_pi_le_polygonCurv {n : ℕ} (p : Fin (n + 1) → V)
    (hp : ∀ i, p (finRotate (n + 1) i) ≠ p i) : 2 * π ≤ polygonCurv p := by
  refine two_pi_le_cycCurv _ _ rfl ?_ ?_ (polygonEdges_sum p)
  · simp [polygonEdges]
  · intro v hv
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hv
    exact sub_ne_zero.mpr (hp i)

/-! ## Non-vacuity

The hypotheses hold for every closed polygon whose consecutive vertices are distinct. The
smallest example is the degenerate two-gon `0 → 1 → 0` on the real line, whose two edges `1, -1`
turn by `π` twice: its total curvature is exactly `2π`, so the bound is sharp. -/

theorem twoGon_hyp : ∀ i, (![0, 1] : Fin 2 → ℝ) (finRotate 2 i) ≠ (![0, 1] : Fin 2 → ℝ) i := by
  intro i; fin_cases i <;> simp [finRotate_succ_apply]

theorem two_pi_le_twoGon : 2 * π ≤ polygonCurv (![0, 1] : Fin 2 → ℝ) :=
  two_pi_le_polygonCurv _ twoGon_hyp

end QOU.Transcendental.Knot.FenchelPolygon
