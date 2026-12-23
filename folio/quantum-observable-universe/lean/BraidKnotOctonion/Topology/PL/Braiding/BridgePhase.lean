/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollAngular

set_option autoImplicit false

/-!
# Bending a generic braid closure into an angular closed braid

The closure of a generic braid `B` (`GenBraid.genClosure`) is not an angular closed braid: its
strip lies between the *parallel* planes `x = x j`, and its closing rectangle of level `a` turns
about the two points `(0, 0)` and `(m, 0)`, `m = x K`. This file writes down one family of passes
`Bridge.V B s`, `s ∈ [0, 1]`, that bends it into one:

* the strip is the image of the strip of `B` under the projective map `Bridge.proj m s`, which
  fixes the line `y = 0`, shrinks `x - m / 2` by `μ = 1 - s / 2`, and sends the point at infinity
  of the strip planes to the finite point `(m / 2, m / (2 s))`;
* the corners of the closing rectangle of level `a` are `P + ρ (1, -1)`, `P + ρ (1, 1)`,
  `P' + ρ (-1, 1)`, `P' + ρ (-1, -1)`, `ρ = a + s m / 2`, with `P, P' = (m / 2 ± δ, s m / 2)` and
  `δ = μ (m / 2) (1 - s ^ 2)`; the two ends of the closing arc are the projective images of
  `(m, -a)` and `(0, -a)`, on the rays from `P`, `P'` of direction `(± μ s, -1)`.

At `s = 0` this is the closure of `B` (`V_zero`). At `s = 1`, `δ = 0` and both centres are
`c = (m / 2, m / 2)`: every vertex lies on a ray from `c`, and the family, translated by `-c`, is
the angular closed braid `angVert (dirS B) (datS B)` (`V_one`), whose strip data are the strip
positions of `B` read affinely, `(1 + 2 y / m, z)`.

## Why the passes never meet (`V_passInjective`)

In coordinates `(ξ, η) = (x - m / 2, y - s m / 2)`:

* strip points satisfy `η < 0`, `(ξ - δ) + μ s η < 0`, `(ξ + δ) - μ s η ≥ 0`: multiplied by the
  positive denominator of `proj`, the last two are `μ (x - m)` and `μ x` for the strip point
  `(x, y, z)` of `B`, `0 ≤ x < m`;
* each closing side lies in a region cut out by the same three functionals and by `ξ`, `η`,
  `ξ - δ + η`, `ξ + δ - η` (`regions`); the regions of different sides, and of the strip, are
  disjoint by linear arithmetic;
* two strip points are the images of two strip points of `B` (`proj` is injective and sends
  segments onto segments, `piece_strip`), so `GenBraid.pt_injective` applies; two points of one
  closing side of levels `a, a'` have the same weights on the two rays bounding the side, and the
  radii on both rays increase with the level (`chord_eq`).

## What is a DEFINITION here

* `Bridge.proj m s` — the projective map.
* `Bridge.U B s`, `Bridge.V B s` — the family of passes, before and after the translation by
  `-s (m / 2, m / 2, 0)`.
* `Bridge.dirS B`, `Bridge.datS B` — the angular closed braid at `s = 1`.
* `Bridge.Good B` — `0 < K` and every strand of `B` stays at `y > -m / 2`.

## What is a THEOREM here

* `Bridge.V_zero`, `Bridge.V_one` — the ends of the family.
* `Bridge.V_passInjective` — **the passes of `V B s` never meet, for `s ∈ [0, 1]`.**

Ring arithmetic and the order of `ℝ`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (closureRect lvl one_le_lvl lvl_injective)

namespace Bridge

/-! ## 1. Parameters -/

/-- The horizontal shrinking factor. -/
noncomputable def mu (s : ℝ) : ℝ := 1 - s / 2
/-- The projective coefficient. -/
noncomputable def lam (m s : ℝ) : ℝ := 2 * s / m
/-- The height of the centres. -/
noncomputable def tt (m s : ℝ) : ℝ := s * m / 2
/-- The half-distance of the centres. -/
noncomputable def dl (m s : ℝ) : ℝ := mu s * (m / 2) * (1 - s ^ 2)
/-- The slope of the end rays. -/
noncomputable def ph (s : ℝ) : ℝ := mu s * s
/-- The denominator of `proj` at height `y`. -/
noncomputable def qq (m s y : ℝ) : ℝ := 1 + lam m s * y
/-- The radius of the corners of level `a`. -/
noncomputable def rho (m s a : ℝ) : ℝ := a + tt m s
/-- The radius of the ends of level `a`. -/
noncomputable def rt (m s a : ℝ) : ℝ := tt m s + a / qq m s (-a)

section params
variable {m s : ℝ} (hm : 0 < m) (hs : s ∈ Icc (0 : ℝ) 1)
include hm hs

lemma mu_pos : 0 < mu s := by unfold mu; linarith [hs.2]
lemma tt_nonneg : 0 ≤ tt m s := by unfold tt; have := hs.1; positivity
lemma dl_nonneg : 0 ≤ dl m s := by
  unfold dl; have := mu_pos hm hs; have : s ^ 2 ≤ 1 := by nlinarith [hs.1, hs.2]
  exact mul_nonneg (mul_nonneg (mu_pos hm hs).le (by linarith)) (by linarith)
lemma ph_nonneg : 0 ≤ ph s := mul_nonneg (mu_pos hm hs).le hs.1
lemma ph_lt_one : ph s < 1 := by unfold ph mu; nlinarith [hs.1, hs.2]
lemma dl_ph_pos : 0 < dl m s + ph s := by
  unfold dl ph
  have hmu := mu_pos hm hs
  rcases eq_or_lt_of_le hs.1 with h0 | h0
  · subst h0; simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_zero,
      mul_one, mul_zero, add_zero]; positivity
  · have : 0 ≤ (1 - s ^ 2) := by nlinarith [hs.2]
    have : 0 ≤ mu s * (m / 2) * (1 - s ^ 2) := by positivity
    have : 0 < mu s * s := mul_pos hmu h0
    linarith
/-- The centres and the slopes fit: `δ + μ s t = μ m / 2`. -/
lemma dl_add : dl m s + ph s * tt m s = mu s * (m / 2) := by
  unfold dl ph tt; ring
omit hs in
lemma lam_half : lam m s * (m / 2) = s := by
  have h := mul_inv_cancel₀ hm.ne'
  unfold lam; rw [div_eq_mul_inv]; linear_combination s * h
lemma qq_pos {y : ℝ} (hy : -(m / 2) < y) : 0 < qq m s y := by
  unfold qq lam
  rcases le_or_gt 0 y with h | h
  · have : 0 ≤ 2 * s / m * y := mul_nonneg (div_nonneg (by linarith [hs.1]) hm.le) h
    linarith
  · have h1 : 2 * s / m * y ≥ 2 / m * y := by
      have : 2 * s / m * y - 2 / m * y = 2 * (1 - s) / m * (-y) := by ring
      have : 0 ≤ 2 * (1 - s) / m * (-y) :=
        mul_nonneg (div_nonneg (by linarith [hs.2]) hm.le) (by linarith)
      linarith
    have h2 : 2 / m * y > -1 := by
      rw [gt_iff_lt, ← sub_pos]
      have : 2 / m * y - -1 = 2 / m * (y + m / 2) := by
        have h := mul_inv_cancel₀ hm.ne'
        rw [div_eq_mul_inv]; linear_combination (-1 : ℝ) * h
      rw [this]; exact mul_pos (by positivity) (by linarith)
    linarith
lemma rho_pos {a : ℝ} (ha : 1 ≤ a) : 0 < rho m s a := by
  unfold rho; linarith [tt_nonneg hm hs]
lemma rt_ge {a : ℝ} (ha : 1 ≤ a) (ham : a < m / 2) : rho m s a ≤ rt m s a := by
  unfold rho rt
  have hq := qq_pos hm hs (y := -a) (by linarith)
  have hq1 : qq m s (-a) ≤ 1 := by
    unfold qq lam
    have : 0 ≤ 2 * s / m * a := mul_nonneg (div_nonneg (by linarith [hs.1]) hm.le) (by linarith)
    linarith
  have : a ≤ a / qq m s (-a) := by rw [le_div_iff₀ hq]; nlinarith
  linarith
lemma rt_pos {a : ℝ} (ha : 1 ≤ a) (ham : a < m / 2) : 0 < rt m s a :=
  lt_of_lt_of_le (rho_pos hm hs ha) (rt_ge hm hs ha ham)
lemma rt_strictMono {a a' : ℝ} (ha : 1 ≤ a) (ham' : a' < m / 2) (h : a < a') :
    rt m s a < rt m s a' := by
  unfold rt
  have hq := qq_pos hm hs (y := -a) (by linarith)
  have hq' := qq_pos hm hs (y := -a') (by linarith)
  have : a / qq m s (-a) < a' / qq m s (-a') := by
    rw [div_lt_div_iff₀ hq hq']
    unfold qq; nlinarith
  linarith
end params

/-! ## 2. The projective map -/

/-- **The projective map** of the strip. -/
noncomputable def proj (m s : ℝ) (w : Fin 3 → ℝ) : Fin 3 → ℝ :=
  ![m / 2 + mu s * (w 0 - m / 2) / qq m s (w 1), w 1 / qq m s (w 1), w 2 / qq m s (w 1)]

@[simp] lemma proj_zero' (m s : ℝ) (w : Fin 3 → ℝ) :
    proj m s w 0 = m / 2 + mu s * (w 0 - m / 2) / qq m s (w 1) := rfl
@[simp] lemma proj_one' (m s : ℝ) (w : Fin 3 → ℝ) : proj m s w 1 = w 1 / qq m s (w 1) := rfl
@[simp] lemma proj_two' (m s : ℝ) (w : Fin 3 → ℝ) : proj m s w 2 = w 2 / qq m s (w 1) := rfl

lemma proj_at_zero (m : ℝ) (w : Fin 3 → ℝ) : proj m 0 w = w := by
  have h1 : qq m 0 (w 1) = 1 := by simp [qq, lam]
  have h2 : mu 0 = 1 := by simp [mu]
  ext i; fin_cases i <;> simp [proj, h1, h2]

/-- `proj` is injective where its denominator is positive. -/
lemma proj_injective {m s : ℝ} {w w' : Fin 3 → ℝ} (hmu : 0 < mu s) (hq : 0 < qq m s (w 1))
    (hq' : 0 < qq m s (w' 1)) (h : proj m s w = proj m s w') : w = w' := by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  simp only [proj_zero', proj_one', proj_two'] at h0 h1 h2
  rw [div_eq_div_iff hq.ne' hq'.ne'] at h1
  have e1 : w 1 = w' 1 := by unfold qq at h1; nlinarith
  rw [e1] at h0 h2
  rw [div_left_inj' hq'.ne'] at h2
  have : mu s * (w 0 - m / 2) / qq m s (w' 1) = mu s * (w' 0 - m / 2) / qq m s (w' 1) := by
    linarith
  rw [div_left_inj' hq'.ne'] at this
  have e0 : w 0 = w' 0 := by
    have := mul_left_cancel₀ hmu.ne' this; linarith
  ext i; fin_cases i
  · exact e0
  · exact e1
  · exact h2

/-- The reparametrisation of a segment under `proj`. -/
noncomputable def rep (qA qB u : ℝ) : ℝ := u * qA / ((1 - u) * qB + u * qA)

lemma rep_den_pos {qA qB u : ℝ} (hA : 0 < qA) (hB : 0 < qB) (hu : u ∈ Ico (0 : ℝ) 1) :
    0 < (1 - u) * qB + u * qA := by
  have : 0 < (1 - u) * qB := mul_pos (by linarith [hu.2]) hB
  have : 0 ≤ u * qA := mul_nonneg hu.1 hA.le
  linarith

lemma rep_mem {qA qB u : ℝ} (hA : 0 < qA) (hB : 0 < qB) (hu : u ∈ Ico (0 : ℝ) 1) :
    rep qA qB u ∈ Ico (0 : ℝ) 1 := by
  have hd := rep_den_pos hA hB hu
  refine ⟨div_nonneg (mul_nonneg hu.1 hA.le) hd.le, ?_⟩
  rw [rep, div_lt_one hd]
  have : 0 < (1 - u) * qB := mul_pos (by linarith [hu.2]) hB
  linarith

lemma rep_injective {qA qB u u' : ℝ} (hA : 0 < qA) (hB : 0 < qB) (hu : u ∈ Ico (0 : ℝ) 1)
    (hu' : u' ∈ Ico (0 : ℝ) 1) (h : rep qA qB u = rep qA qB u') : u = u' := by
  unfold rep at h
  rw [div_eq_div_iff (rep_den_pos hA hB hu).ne' (rep_den_pos hA hB hu').ne'] at h
  have : (u - u') * (qA * qB) = 0 := by linear_combination h
  rcases mul_eq_zero.1 this with h0 | h0
  · linarith
  · exact absurd h0 (mul_pos hA hB).ne'

lemma rep_combo {qA qC u : ℝ} (hA : 0 < qA) (hC : 0 < qC) (hu : u ∈ Ico (0 : ℝ) 1) (a c : ℝ) :
    (1 - u) * (a / qA) + u * (c / qC) =
      ((1 - rep qA qC u) * a + rep qA qC u * c) / ((1 - rep qA qC u) * qA + rep qA qC u * qC) := by
  have hd := rep_den_pos hA hC hu
  have hv := rep_mem hA hC hu
  have hD : 0 < (1 - rep qA qC u) * qA + rep qA qC u * qC := by
    have := mul_pos (by linarith [hv.2] : (0 : ℝ) < 1 - rep qA qC u) hA
    have := mul_nonneg hv.1 hC.le
    linarith
  rw [eq_div_iff hD.ne']
  have h1 := mul_inv_cancel₀ hA.ne'
  have h2 := mul_inv_cancel₀ hC.ne'
  have h3 := mul_inv_cancel₀ hd.ne'
  unfold rep
  simp only [div_eq_mul_inv]
  linear_combination
    (a * (u - 1) * (((1 - u) * qC + u * qA)⁻¹ * qA * u - ((1 - u) * qC + u * qA)⁻¹ * qC * u - 1))
      * h1 + (c * ((1 - u) * qC + u * qA)⁻¹ * qA * u) * h2 + (u * (a - c * qC⁻¹ * qA)) * h3

lemma qq_affine (m s : ℝ) (v a c : ℝ) :
    qq m s ((1 - v) * a + v * c) = (1 - v) * qq m s a + v * qq m s c := by
  unfold qq; ring

/-- **`proj` sends segments onto segments.** -/
lemma proj_segment (m s : ℝ) (A C : Fin 3 → ℝ) (hA : 0 < qq m s (A 1))
    (hC : 0 < qq m s (C 1)) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    (1 - u) • proj m s A + u • proj m s C =
      proj m s ((1 - rep (qq m s (A 1)) (qq m s (C 1)) u) • A +
        rep (qq m s (A 1)) (qq m s (C 1)) u • C) := by
  set v := rep (qq m s (A 1)) (qq m s (C 1)) u
  ext i; fin_cases i
  · simp only [Fin.zero_eta, Pi.add_apply, Pi.smul_apply, proj_zero', smul_eq_mul]
    rw [qq_affine]
    have key := rep_combo hA hC hu (mu s * (A 0 - m / 2)) (mu s * (C 0 - m / 2))
    have e : mu s * ((1 - v) * A 0 + v * C 0 - m / 2) =
        (1 - v) * (mu s * (A 0 - m / 2)) + v * (mu s * (C 0 - m / 2)) := by ring
    rw [e]
    linear_combination key
  · simp only [Fin.mk_one, Pi.add_apply, Pi.smul_apply, proj_one', smul_eq_mul]
    rw [qq_affine]
    linear_combination rep_combo hA hC hu (A 1) (C 1)
  · simp only [Fin.reduceFinMk, Pi.add_apply, Pi.smul_apply, proj_two', smul_eq_mul]
    rw [qq_affine]
    linear_combination rep_combo hA hC hu (A 2) (C 2)

/-- The projective images of the ends `(m, -a, 0)` and `(0, -a, 0)` of the strip. -/
lemma proj_end_right {m s a : ℝ} (hm : 0 < m) (hq : 0 < qq m s (-a)) :
    proj m s ![m, -a, 0] = ![m / 2 + dl m s + ph s * rt m s a, tt m s - rt m s a, 0] := by
  have hm1 := mul_inv_cancel₀ hm.ne'
  have hQ := mul_inv_cancel₀ hq.ne'
  have e : qq m s (-a) * m = m - 2 * s * a := by
    unfold qq lam; rw [div_eq_mul_inv]; linear_combination (-2 * s * a) * hm1
  ext i; fin_cases i
  · show m / 2 + mu s * (m - m / 2) / qq m s (-a) = m / 2 + dl m s + ph s * rt m s a
    unfold dl ph rt tt mu
    rw [div_eq_mul_inv, div_eq_mul_inv a]
    linear_combination (-(m * (s - 2) / 4)) * hQ + (((qq m s (-a))⁻¹ * (s - 2) / 4)) * e
  · show (-a) / qq m s (-a) = tt m s - rt m s a
    unfold rt; ring
  · show (0 : ℝ) / qq m s (-a) = 0
    simp

lemma proj_end_left {m s a : ℝ} (hm : 0 < m) (hq : 0 < qq m s (-a)) :
    proj m s ![0, -a, 0] = ![m / 2 - dl m s - ph s * rt m s a, tt m s - rt m s a, 0] := by
  have hm1 := mul_inv_cancel₀ hm.ne'
  have hQ := mul_inv_cancel₀ hq.ne'
  have e : qq m s (-a) * m = m - 2 * s * a := by
    unfold qq lam; rw [div_eq_mul_inv]; linear_combination (-2 * s * a) * hm1
  ext i; fin_cases i
  · show m / 2 + mu s * (0 - m / 2) / qq m s (-a) = m / 2 - dl m s - ph s * rt m s a
    unfold dl ph rt tt mu
    rw [div_eq_mul_inv, div_eq_mul_inv a]
    linear_combination ((m * (s - 2) / 4)) * hQ + (-((qq m s (-a))⁻¹ * (s - 2) / 4)) * e
  · show (-a) / qq m s (-a) = tt m s - rt m s a
    unfold rt; ring
  · show (0 : ℝ) / qq m s (-a) = 0
    simp

/-! ## 3. The family -/

/-- The corners of the closing arc of level `a`. -/
noncomputable def corner (m s a : ℝ) : ℕ → Fin 3 → ℝ
  | 1 => ![m / 2 + dl m s + rho m s a, tt m s - rho m s a, 0]
  | 2 => ![m / 2 + dl m s + rho m s a, tt m s + rho m s a, 0]
  | 3 => ![m / 2 - dl m s - rho m s a, tt m s + rho m s a, 0]
  | _ => ![m / 2 - dl m s - rho m s a, tt m s - rho m s a, 0]

variable {n K : ℕ} (B : GenBraid n K)

/-- The strip end `m = x K`. -/
noncomputable def len : ℝ := B.x (Fin.last K)

/-- **The family, before translation.** -/
noncomputable def U (s : ℝ) (p : Fin n) (k : ℕ) : Fin 3 → ℝ :=
  if k ≤ K then proj (len B) s (B.pt p k 0) else corner (len B) s (lvl (B.perm p)) (k - K)

/-- The centre at `s = 1`. -/
noncomputable def ctr : Fin 3 → ℝ := ![len B / 2, len B / 2, 0]

/-- **The family.** -/
noncomputable def V (s : ℝ) (p : Fin n) (k : ℕ) : Fin 3 → ℝ := U B s p k - s • ctr B

/-- The hypotheses on `B`: a strip piece, and strands at `y > -m / 2`. -/
structure Good : Prop where
  K_pos : 0 < K
  pos_gt : ∀ p j, -(len B / 2) < (B.pos p j).1

/-! ## 4. Two chords of one sector -/

/-- Two chords of a sector whose radii on both rays increase never meet. -/
lemma chord_lt {A A' C C' u u' : ℝ} (hA : 0 < A) (hC : 0 < C) (hu : u ∈ Ico (0 : ℝ) 1)
    (hu' : u' ∈ Ico (0 : ℝ) 1) (h1 : (1 - u) * A = (1 - u') * A') (h2 : u * C = u' * C')
    (hAA : A < A') (hCC : C < C') : False := by
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨hu0', hu1'⟩ := hu'
  have hlt : u < u' := by
    by_contra hn; push_neg at hn
    have : (1 - u') * A < (1 - u') * A' := mul_lt_mul_of_pos_left hAA (by linarith)
    nlinarith
  have : u' * C < u' * C' := mul_lt_mul_of_pos_left hCC (by linarith)
  nlinarith

/-! ## 5. The pieces -/

variable {B}

section pieces
variable (hG : Good B) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
include hG

lemma len_pos : 0 < len B := by
  have := B.x_strictMono (show (0 : Fin (K + 1)) < Fin.last K from by
    rw [Fin.lt_def]; simp [hG.K_pos])
  rw [B.x_zero] at this; exact this

lemma lvl_lt (q : Fin n) : lvl q < len B / 2 := by
  obtain ⟨p, rfl⟩ := B.perm.surjective q
  have := hG.pos_gt p (Fin.last K)
  rw [B.pos_last] at this
  simp only at this; linarith

lemma strip_y (p : Fin n) {k : ℕ} (hk : k < K) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    -(len B / 2) < B.pt p k u 1 ∧ B.pt p k u 1 ≤ -1 := by
  have e : B.pt p k u 1 = (B.lerpYZ p ⟨k, hk⟩ u).1 := by rw [B.pt_strip p hk]; rfl
  rw [e]
  refine ⟨?_, B.lerpYZ_fst_le p _ hu⟩
  have h1 := hG.pos_gt p (⟨k, hk⟩ : Fin K).castSucc
  have h2 := hG.pos_gt p (⟨k, hk⟩ : Fin K).succ
  simp only [GenBraid.lerpYZ]
  rcases eq_or_lt_of_le hu.2 with h | h
  · subst h; linarith
  · have : 0 < (1 - u) * ((B.pos p (⟨k, hk⟩ : Fin K).castSucc).1 + len B / 2) :=
      mul_pos (by linarith) (by linarith)
    have : 0 ≤ u * ((B.pos p (⟨k, hk⟩ : Fin K).succ).1 + len B / 2) :=
      mul_nonneg hu.1 (by linarith)
    nlinarith

lemma strip_x (p : Fin n) {k : ℕ} (hk : k < K) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    0 ≤ B.pt p k u 0 ∧ B.pt p k u 0 < len B := by
  have e : B.pt p k u 0 = B.xlerp ⟨k, hk⟩ u := by rw [B.pt_strip p hk]; rfl
  rw [e]
  have h := B.xlerp_mem ⟨k, hk⟩ hu
  exact ⟨le_trans (B.x_nonneg _) h.1, lt_of_lt_of_le h.2 (B.x_le_last _)⟩

/-- The translated coordinates of the closing pieces. -/
noncomputable def cX (m s a : ℝ) (u : ℝ) : ℕ → ℝ
  | 0 => dl m s + (1 - u) * (ph s * rt m s a) + u * rho m s a
  | 1 => dl m s + rho m s a
  | 2 => (dl m s + rho m s a) * (1 - 2 * u)
  | 3 => -(dl m s + rho m s a)
  | _ => -(dl m s + (1 - u) * rho m s a + u * (ph s * rt m s a))

noncomputable def cY (m s a : ℝ) (u : ℝ) : ℕ → ℝ
  | 0 => -((1 - u) * rt m s a + u * rho m s a)
  | 1 => rho m s a * (2 * u - 1)
  | 2 => rho m s a
  | 3 => rho m s a * (1 - 2 * u)
  | _ => -((1 - u) * rho m s a + u * rt m s a)

lemma pt_K (p : Fin n) : B.pt p K 0 = ![len B, -lvl (B.perm p), 0] := by
  rw [B.pt_arc p (lt_irrefl K), Nat.sub_self]
  ext i; fin_cases i <;> simp [closureRect, len]

lemma pt_zero_zero (p : Fin n) : B.pt p 0 0 = ![0, -lvl p, 0] := by
  rw [B.pt_strip p hG.K_pos]
  have e0 : (⟨0, hG.K_pos⟩ : Fin K).castSucc = 0 := Fin.ext rfl
  ext i; fin_cases i <;> simp [GenBraid.xlerp, GenBraid.lerpYZ, e0, B.x_zero, B.pos_zero]

include hs

/-- **A strip piece is the image of a strip piece of `B`.** -/
lemma piece_strip (p : Fin n) {k : ℕ} (hk : k < K) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    passPiece (K + 5) B.perm (U B s) p k u =
      proj (len B) s (B.pt p k (rep (qq (len B) s (B.pt p k 0 1))
        (qq (len B) s (B.pt p k 1 1)) u)) := by
  have hm := len_pos hG
  have hA := qq_pos hm hs (strip_y hG p hk (u := 0) ⟨le_rfl, zero_le_one⟩).1
  have hC := qq_pos hm hs (strip_y hG p hk (u := 1) ⟨zero_le_one, le_rfl⟩).1
  rw [passPiece, passNext, if_pos (by omega)]
  have e1 : U B s p k = proj (len B) s (B.pt p k 0) := by rw [U, if_pos hk.le]
  have e2 : U B s p (k + 1) = proj (len B) s (B.pt p k 1) := by
    rw [U, if_pos (by omega), B.pt_one_succ p (by omega)]
  rw [e1, e2, proj_segment _ _ _ _ hA hC hu, ← B.pt_affine]

/-- **The closing pieces**, in coordinates. -/
lemma piece_close (p : Fin n) {j : ℕ} (hj : j < 5) (u : ℝ) :
    passPiece (K + 5) B.perm (U B s) p (K + j) u =
      ![len B / 2 + cX (len B) s (lvl (B.perm p)) u j,
        tt (len B) s + cY (len B) s (lvl (B.perm p)) u j, 0] := by
  have hm := len_pos hG
  set a := lvl (B.perm p)
  have hq : 0 < qq (len B) s (-a) := qq_pos hm hs (by linarith [lvl_lt hG (B.perm p)])
  have hU : ∀ i, 1 ≤ i → U B s p (K + i) = corner (len B) s a i := by
    intro i hi; rw [U, if_neg (by omega), Nat.add_sub_cancel_left]
  rw [passPiece, passNext]
  interval_cases j
  · rw [if_pos (by omega), show K + 0 = K by rfl, hU 1 le_rfl]
    rw [show U B s p K = proj (len B) s (B.pt p K 0) from by rw [U, if_pos le_rfl], pt_K hG,
      proj_end_right hm hq]
    ext i; fin_cases i <;> simp [corner, cX, cY] <;> ring
  · rw [if_pos (by omega), hU 1 le_rfl, hU 2 (by omega)]
    ext i; fin_cases i <;> simp [corner, cX, cY] <;> ring
  · rw [if_pos (by omega), hU 2 (by omega), hU 3 (by omega)]
    ext i; fin_cases i <;> simp [corner, cX, cY] <;> ring
  · rw [if_pos (by omega), hU 3 (by omega), hU 4 (by omega)]
    ext i; fin_cases i <;> simp [corner, cX, cY] <;> ring
  · rw [if_neg (by omega), hU 4 (by omega)]
    rw [show U B s (B.perm p) 0 = proj (len B) s (B.pt (B.perm p) 0 0) from by
      rw [U, if_pos (Nat.zero_le _)], pt_zero_zero hG, proj_end_left hm hq]
    ext i; fin_cases i <;> simp [corner, cX, cY] <;> ring

/-- The strip points lie below the centres, left of the right end ray and right of the left
one. -/
lemma strip_reg (p : Fin n) {k : ℕ} (hk : k < K) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    passPiece (K + 5) B.perm (U B s) p k u 1 - tt (len B) s < 0 ∧
    (passPiece (K + 5) B.perm (U B s) p k u 0 - len B / 2 - dl (len B) s) +
      ph s * (passPiece (K + 5) B.perm (U B s) p k u 1 - tt (len B) s) < 0 ∧
    0 ≤ (passPiece (K + 5) B.perm (U B s) p k u 0 - len B / 2 + dl (len B) s) -
      ph s * (passPiece (K + 5) B.perm (U B s) p k u 1 - tt (len B) s) := by
  have hm := len_pos hG
  rw [piece_strip hG hs p hk hu]
  have hA := qq_pos hm hs (strip_y hG p hk (u := 0) ⟨le_rfl, zero_le_one⟩).1
  have hC := qq_pos hm hs (strip_y hG p hk (u := 1) ⟨zero_le_one, le_rfl⟩).1
  set v := rep (qq (len B) s (B.pt p k 0 1)) (qq (len B) s (B.pt p k 1 1)) u
  have hv := rep_mem hA hC hu
  set w := B.pt p k v
  have hy := strip_y hG p hk (Ico_subset_Icc_self hv)
  have hx := strip_x hG p hk hv
  have hq := qq_pos hm hs hy.1
  have hmu := mu_pos hm hs
  have ht := tt_nonneg hm hs
  simp only [proj_zero', proj_one']
  set Q := qq (len B) s (w 1) with hQdef
  have hinv : Q⁻¹ * Q = 1 := inv_mul_cancel₀ hq.ne'
  have hd := dl_add (m := len B) (s := s) hm hs
  have hQ1 : mu s * (len B / 2) * Q = mu s * (len B / 2) + ph s * w 1 := by
    have := lam_half (m := len B) (s := s) hm
    rw [hQdef]; unfold qq ph; linear_combination (mu s * w 1) * this
  have e1 : (len B / 2 + mu s * (w 0 - len B / 2) / Q - len B / 2 -
      dl (len B) s) + ph s * (w 1 / Q - tt (len B) s) = mu s * (w 0 - len B) / Q := by
    rw [eq_div_iff hq.ne']
    linear_combination (mu s * (w 0 - len B / 2) + ph s * w 1) * hinv - Q * hd - hQ1
  have e2 : (len B / 2 + mu s * (w 0 - len B / 2) / Q - len B / 2 +
      dl (len B) s) - ph s * (w 1 / Q - tt (len B) s) = mu s * w 0 / Q := by
    rw [eq_div_iff hq.ne']
    linear_combination (mu s * (w 0 - len B / 2) - ph s * w 1) * hinv + Q * hd + hQ1
  refine ⟨?_, ?_, ?_⟩
  · have : w 1 / Q < 0 := div_neg_of_neg_of_pos (by linarith [hy.2]) hq
    linarith
  · rw [e1]; exact div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hmu (by linarith [hx.2])) hq
  · rw [e2]; exact div_nonneg (mul_nonneg hmu.le hx.1) hq.le

end pieces

/-! ## 6. The regions of the closing sides -/

section regions
variable {m s a : ℝ} (hm : 0 < m) (hs : s ∈ Icc (0 : ℝ) 1) (ha : 1 ≤ a) (ham : a < m / 2)
  {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1)
include hm hs ha ham hu

lemma reg0 : 0 < cX m s a u 0 ∧ (cX m s a u 0 - dl m s) + cY m s a u 0 < 0 ∧
    cY m s a u 0 < 0 ∧ 0 ≤ (cX m s a u 0 - dl m s) + ph s * cY m s a u 0 := by
  have hr := rho_pos hm hs ha
  have hrt := rt_pos hm hs ha ham
  have hrt1 : 1 ≤ rt m s a := le_trans (by unfold rho; linarith [tt_nonneg hm hs])
    (rt_ge hm hs ha ham)
  have hd := dl_nonneg hm hs
  have hp := ph_nonneg hm hs
  have hp1 := ph_lt_one hm hs
  have hdp := dl_ph_pos hm hs
  obtain ⟨hu0, hu1⟩ := hu
  simp only [cX, cY]
  refine ⟨?_, ?_, ?_, ?_⟩
  · have : ph s ≤ ph s * rt m s a := le_mul_of_one_le_right hp hrt1
    rcases eq_or_lt_of_le hu0 with h | h
    · subst h; nlinarith
    · nlinarith [mul_pos h hr, mul_nonneg (sub_nonneg.2 hu1.le) (mul_nonneg hp hrt.le)]
  · nlinarith [mul_pos (sub_pos.2 hu1) hrt]
  · nlinarith [mul_pos (sub_pos.2 hu1) hrt, mul_nonneg hu0 hr.le]
  · nlinarith [mul_nonneg hu0 hr.le]

lemma reg1 : 0 < cX m s a u 1 ∧ 0 ≤ (cX m s a u 1 - dl m s) + cY m s a u 1 ∧
    cY m s a u 1 < rho m s a ∧ cX m s a u 1 = dl m s + rho m s a ∧
    0 < (cX m s a u 1 - dl m s) + ph s * cY m s a u 1 := by
  have hr := rho_pos hm hs ha
  have hd := dl_nonneg hm hs
  have hp := ph_nonneg hm hs
  have hp1 := ph_lt_one hm hs
  obtain ⟨hu0, hu1⟩ := hu
  simp only [cX, cY]
  refine ⟨by linarith, by nlinarith, by nlinarith, trivial, ?_⟩
  have : -1 ≤ 2 * u - 1 := by linarith
  nlinarith [mul_nonneg hp hr.le, mul_nonneg (mul_nonneg hp hr.le) (by linarith : (0:ℝ) ≤ 2 * u)]

lemma reg2 : cY m s a u 2 = rho m s a ∧ cX m s a u 2 ≤ dl m s + rho m s a ∧
    -dl m s - rho m s a < cX m s a u 2 ∧ 0 < cY m s a u 2 := by
  have hr := rho_pos hm hs ha
  have hd := dl_nonneg hm hs
  obtain ⟨hu0, hu1⟩ := hu
  simp only [cX, cY]
  refine ⟨trivial, by nlinarith, by nlinarith, hr⟩

lemma reg3 : cX m s a u 3 < 0 ∧ (cX m s a u 3 + dl m s) - cY m s a u 3 < 0 ∧
    cX m s a u 3 = -dl m s - rho m s a ∧ cY m s a u 3 ≤ rho m s a ∧
    (cX m s a u 3 + dl m s) - ph s * cY m s a u 3 < 0 := by
  have hr := rho_pos hm hs ha
  have hd := dl_nonneg hm hs
  have hp := ph_nonneg hm hs
  have hp1 := ph_lt_one hm hs
  obtain ⟨hu0, hu1⟩ := hu
  simp only [cX, cY]
  refine ⟨by linarith, by nlinarith, by ring, by nlinarith, ?_⟩
  nlinarith [mul_nonneg hp hr.le, mul_nonneg (mul_nonneg hp hr.le) (by linarith : (0:ℝ) ≤ 2 * u)]

lemma reg4 : cX m s a u 4 < 0 ∧ 0 ≤ (cX m s a u 4 + dl m s) - cY m s a u 4 ∧
    cY m s a u 4 < 0 ∧ (cX m s a u 4 + dl m s) - ph s * cY m s a u 4 < 0 := by
  have hr := rho_pos hm hs ha
  have hrt := rt_pos hm hs ha ham
  have hd := dl_nonneg hm hs
  have hp := ph_nonneg hm hs
  have hp1 := ph_lt_one hm hs
  obtain ⟨hu0, hu1⟩ := hu
  simp only [cX, cY]
  refine ⟨?_, ?_, ?_, ?_⟩
  · nlinarith [mul_pos (sub_pos.2 hu1) hr, mul_nonneg hu0 (mul_nonneg hp hrt.le)]
  · nlinarith [mul_nonneg hu0 hrt.le]
  · nlinarith [mul_pos (sub_pos.2 hu1) hr, mul_nonneg hu0 hrt.le]
  · nlinarith [mul_pos (sub_pos.2 hu1) hr]

end regions

/-! ## 7. One closing side -/

section same
variable {m s a a' u u' : ℝ} (hm : 0 < m) (hs : s ∈ Icc (0 : ℝ) 1) (ha : 1 ≤ a) (ham : a < m / 2)
  (ha' : 1 ≤ a') (ham' : a' < m / 2) (hu : u ∈ Ico (0 : ℝ) 1) (hu' : u' ∈ Ico (0 : ℝ) 1)
include hm hs ha ham ha' ham' hu hu'

lemma same_side {j : ℕ} (hj : j < 5) (hx : cX m s a u j = cX m s a' u' j)
    (hy : cY m s a u j = cY m s a' u' j) : a = a' ∧ u = u' := by
  have hr := rho_pos hm hs ha
  have hr' := rho_pos hm hs ha'
  have hrt := rt_pos hm hs ha ham
  have hrt' := rt_pos hm hs ha' ham'
  have hd := dl_nonneg hm hs
  have hp1 := ph_lt_one hm hs
  -- the radii increase with the level
  have hmono : a < a' → rho m s a < rho m s a' ∧ rt m s a < rt m s a' := fun h =>
    ⟨by unfold rho; linarith, rt_strictMono hm hs ha ham' h⟩
  have hmono' : a' < a → rho m s a' < rho m s a ∧ rt m s a' < rt m s a := fun h =>
    ⟨by unfold rho; linarith, rt_strictMono hm hs ha' ham h⟩
  have hρ : rho m s a = rho m s a' → a = a' := by unfold rho; intro h; linarith
  interval_cases j <;> simp only [cX, cY] at hx hy
  · -- the right end ray and the corner ray: the weights are equal
    have w1 : u * rho m s a = u' * rho m s a' := by
      have := mul_left_cancel₀ (sub_pos.2 hp1).ne'
        (show (1 - ph s) * (u * rho m s a) = (1 - ph s) * (u' * rho m s a') by
          linear_combination hx + ph s * hy)
      exact this
    have w2 : (1 - u) * rt m s a = (1 - u') * rt m s a' := by
      have := mul_left_cancel₀ (sub_pos.2 hp1).ne'
        (show (1 - ph s) * ((1 - u) * rt m s a) = (1 - ph s) * ((1 - u') * rt m s a') by
          linear_combination (-1 : ℝ) * hy - hx)
      exact this
    rcases lt_trichotomy a a' with h | h | h
    · exact absurd (chord_lt hrt hr hu hu' w2 w1 (hmono h).2 (hmono h).1) id
    · subst h
      refine ⟨rfl, ?_⟩
      have := mul_right_cancel₀ hrt.ne' w2; linarith
    · exact absurd (chord_lt hrt' hr' hu' hu w2.symm w1.symm (hmono' h).2 (hmono' h).1) id
  · have := hρ (by linarith)
    subst this
    refine ⟨rfl, ?_⟩
    have := mul_left_cancel₀ hr.ne' (show rho m s a * (2 * u - 1) = rho m s a * (2 * u' - 1) from hy)
    linarith
  · have := hρ hy
    subst this
    refine ⟨rfl, ?_⟩
    have := mul_left_cancel₀ (by linarith : dl m s + rho m s a ≠ 0) hx
    linarith
  · have := hρ (by linarith)
    subst this
    refine ⟨rfl, ?_⟩
    have := mul_left_cancel₀ hr.ne' hy
    linarith
  · have w1 : u * rt m s a = u' * rt m s a' := by
      exact mul_left_cancel₀ (sub_pos.2 hp1).ne'
        (show (1 - ph s) * (u * rt m s a) = (1 - ph s) * (u' * rt m s a') by
          linear_combination hx - hy)
    have w2 : (1 - u) * rho m s a = (1 - u') * rho m s a' := by
      exact mul_left_cancel₀ (sub_pos.2 hp1).ne'
        (show (1 - ph s) * ((1 - u) * rho m s a) = (1 - ph s) * ((1 - u') * rho m s a') by
          linear_combination ph s * hy - hx)
    rcases lt_trichotomy a a' with h | h | h
    · exact absurd (chord_lt hr hrt hu hu' w2 w1 (hmono h).1 (hmono h).2) id
    · subst h
      refine ⟨rfl, ?_⟩
      have := mul_right_cancel₀ hr.ne' w2; linarith
    · exact absurd (chord_lt hr' hrt' hu' hu w2.symm w1.symm (hmono' h).1 (hmono' h).2) id

end same

/-! ## 8. The passes never meet -/

lemma reg_all {m s a : ℝ} (hm : 0 < m) (hs : s ∈ Icc (0 : ℝ) 1) (ha : 1 ≤ a) (ham : a < m / 2)
    {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    (0 < cX m s a u 0 ∧ (cX m s a u 0 - dl m s) + cY m s a u 0 < 0 ∧
      cY m s a u 0 < 0 ∧ 0 ≤ (cX m s a u 0 - dl m s) + ph s * cY m s a u 0) ∧
    (0 < cX m s a u 1 ∧ 0 ≤ (cX m s a u 1 - dl m s) + cY m s a u 1 ∧
      cY m s a u 1 < rho m s a ∧ cX m s a u 1 = dl m s + rho m s a ∧
      0 < (cX m s a u 1 - dl m s) + ph s * cY m s a u 1) ∧
    (cY m s a u 2 = rho m s a ∧ cX m s a u 2 ≤ dl m s + rho m s a ∧
      -dl m s - rho m s a < cX m s a u 2 ∧ 0 < cY m s a u 2) ∧
    (cX m s a u 3 < 0 ∧ (cX m s a u 3 + dl m s) - cY m s a u 3 < 0 ∧
      cX m s a u 3 = -dl m s - rho m s a ∧ cY m s a u 3 ≤ rho m s a ∧
      (cX m s a u 3 + dl m s) - ph s * cY m s a u 3 < 0) ∧
    (cX m s a u 4 < 0 ∧ 0 ≤ (cX m s a u 4 + dl m s) - cY m s a u 4 ∧
      cY m s a u 4 < 0 ∧ (cX m s a u 4 + dl m s) - ph s * cY m s a u 4 < 0) :=
  ⟨reg0 hm hs ha ham hu, reg1 hm hs ha ham hu, reg2 hm hs ha ham hu, reg3 hm hs ha ham hu,
    reg4 hm hs ha ham hu⟩

/-- **The passes of `U B s` never meet**, for `s ∈ [0, 1]`. -/
theorem U_passInjective (hG : Good B) (hB : B.Distinct) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    PassInjective (K + 5) B.perm (U B s) := by
  intro p p' k k' u u' hk hk' hu hu' h
  have hm := len_pos hG
  have hlvl : ∀ q q' : Fin n, lvl (B.perm q) = lvl (B.perm q') → q = q' :=
    fun q q' e => B.perm.injective (lvl_injective e)
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  rcases lt_or_ge k K with hkK | hkK <;> rcases lt_or_ge k' K with hkK' | hkK'
  · -- two strip pieces: two strip pieces of `B`
    have hA := qq_pos hm hs (strip_y hG p hkK (u := 0) ⟨le_rfl, zero_le_one⟩).1
    have hC := qq_pos hm hs (strip_y hG p hkK (u := 1) ⟨zero_le_one, le_rfl⟩).1
    have hA' := qq_pos hm hs (strip_y hG p' hkK' (u := 0) ⟨le_rfl, zero_le_one⟩).1
    have hC' := qq_pos hm hs (strip_y hG p' hkK' (u := 1) ⟨zero_le_one, le_rfl⟩).1
    have hv := rep_mem hA hC hu
    have hv' := rep_mem hA' hC' hu'
    rw [piece_strip hG hs p hkK hu, piece_strip hG hs p' hkK' hu'] at h
    have hw := proj_injective (mu_pos hm hs)
      (qq_pos hm hs (strip_y hG p hkK (Ico_subset_Icc_self hv)).1)
      (qq_pos hm hs (strip_y hG p' hkK' (Ico_subset_Icc_self hv')).1) h
    obtain ⟨rfl, rfl, he⟩ := B.pt_injective hB (by omega) (by omega) hv hv' hw
    exact ⟨rfl, rfl, rep_injective hA hC hu hu' he⟩
  · -- a strip piece and a closing piece
    exfalso
    obtain ⟨j, rfl⟩ : ∃ j, k' = K + j := ⟨k' - K, by omega⟩
    have hj : j < 5 := by omega
    have hS := strip_reg hG hs p hkK hu
    rw [h0, h1, piece_close hG hs p' hj u'] at hS
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] at hS
    have R := reg_all hm hs (one_le_lvl (B.perm p')) (lvl_lt hG _) hu'
    have hd := dl_nonneg hm hs
    obtain ⟨_, _, _⟩ := hS
    obtain ⟨⟨_, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _⟩⟩ := R
    interval_cases j <;> linarith
  · -- a closing piece and a strip piece
    exfalso
    obtain ⟨j, rfl⟩ : ∃ j, k = K + j := ⟨k - K, by omega⟩
    have hj : j < 5 := by omega
    have hS := strip_reg hG hs p' hkK' hu'
    rw [← h0, ← h1, piece_close hG hs p hj u] at hS
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] at hS
    have R := reg_all hm hs (one_le_lvl (B.perm p)) (lvl_lt hG _) hu
    have hd := dl_nonneg hm hs
    obtain ⟨_, _, _⟩ := hS
    obtain ⟨⟨_, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _⟩⟩ := R
    interval_cases j <;> linarith
  · -- two closing pieces
    obtain ⟨j, rfl⟩ : ∃ j, k = K + j := ⟨k - K, by omega⟩
    obtain ⟨j', rfl⟩ : ∃ j', k' = K + j' := ⟨k' - K, by omega⟩
    have hj : j < 5 := by omega
    have hj' : j' < 5 := by omega
    rw [piece_close hG hs p hj u, piece_close hG hs p' hj' u'] at h0 h1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] at h0 h1
    have hx : cX (len B) s (lvl (B.perm p)) u j = cX (len B) s (lvl (B.perm p')) u' j' := by
      linarith
    have hy : cY (len B) s (lvl (B.perm p)) u j = cY (len B) s (lvl (B.perm p')) u' j' := by
      linarith
    have ha := one_le_lvl (B.perm p)
    have ha' := one_le_lvl (B.perm p')
    have ham := lvl_lt hG (B.perm p)
    have ham' := lvl_lt hG (B.perm p')
    have R := reg_all hm hs ha ham hu
    have R' := reg_all hm hs ha' ham' hu'
    obtain ⟨⟨_, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _⟩⟩ := R
    obtain ⟨⟨_, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _⟩⟩ := R'
    interval_cases j <;> interval_cases j' <;>
      first
      | (exfalso; linarith)
      | (obtain ⟨hae, rfl⟩ := same_side hm hs ha ham ha' ham' hu hu' (by norm_num) hx hy
         exact ⟨hlvl _ _ hae, rfl, rfl⟩)

/-! ## 9. The translation, and the two ends -/

lemma passPiece_sub_const {M : ℕ} (σ : Equiv.Perm (Fin n)) (W : Fin n → ℕ → Fin 3 → ℝ)
    (c : Fin 3 → ℝ) (p : Fin n) (k : ℕ) (u : ℝ) :
    passPiece M σ (fun q i => W q i - c) p k u = passPiece M σ W p k u - c := by
  unfold passPiece passNext
  split_ifs <;> module

lemma passInjective_sub_const {M : ℕ} {σ : Equiv.Perm (Fin n)} {W : Fin n → ℕ → Fin 3 → ℝ}
    (h : PassInjective M σ W) (c : Fin 3 → ℝ) : PassInjective M σ (fun q i => W q i - c) := by
  intro p p' k k' u u' hk hk' hu hu' e
  rw [passPiece_sub_const, passPiece_sub_const, sub_left_inj] at e
  exact h p p' k k' u u' hk hk' hu hu' e

/-- **The passes of the family never meet**, for `s ∈ [0, 1]`. -/
theorem V_passInjective (hG : Good B) (hB : B.Distinct) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    PassInjective (K + 5) B.perm (V B s) :=
  passInjective_sub_const (U_passInjective hG hB hs) (s • ctr B)

/-- **At `s = 0` the family is the closure of `B`.** -/
theorem V_zero : V B 0 = fun p k => B.pt p k 0 := by
  funext p k
  rw [V, zero_smul, sub_zero, U]
  split_ifs with hk
  · exact proj_at_zero _ _
  · rw [B.pt_arc p (by omega)]
    have hd : ∀ m, dl m 0 = m / 2 := fun m => by simp [dl, mu]
    have ht : ∀ m, tt m 0 = 0 := fun m => by simp [tt]
    have hr : ∀ m a, rho m 0 a = a := fun m a => by simp [rho, ht]
    obtain ⟨j, hj, e⟩ : ∃ j, 1 ≤ j ∧ k - K = j := ⟨k - K, by omega, rfl⟩
    rw [e]
    rcases j with _ | _ | _ | _ | j
    · omega
    · ext i; fin_cases i <;> simp [corner, closureRect, hd, ht, hr, len] <;> ring
    · ext i; fin_cases i <;> simp [corner, closureRect, hd, ht, hr, len] <;> ring
    · ext i; fin_cases i <;> simp [corner, closureRect, hd, ht, hr, len] <;> ring
    · ext i; fin_cases i <;> simp [corner, closureRect, hd, ht, hr, len] <;> ring

/-- The corner directions at `s = 1`. -/
def cdir : ℕ → ℝ × ℝ
  | 1 => (1, -1)
  | 2 => (1, 1)
  | 3 => (-1, 1)
  | _ => (-1, -1)

/-- **The directions of the angular closed braid at `s = 1`.** -/
noncomputable def dirS (B : GenBraid n K) (k : ℕ) : ℝ × ℝ :=
  if h : k ≤ K then ((B.x ⟨k, by omega⟩ - len B / 2) / 2, -(len B / 2)) else cdir (k - K)

/-- **The data of the angular closed braid at `s = 1`**: the strip positions of `B` read
affinely, and the inverse radii of the corners. -/
noncomputable def datS (B : GenBraid n K) (p : Fin n) (k : ℕ) : ℝ × ℝ :=
  if k ≤ K then (qq (len B) 1 (B.pt p k 0 1), B.pt p k 0 2)
  else ((rho (len B) 1 (lvl (B.perm p)))⁻¹, 0)

lemma pt_zero_x (hG : Good B) (p : Fin n) {k : ℕ} (hk : k ≤ K) :
    B.pt p k 0 0 = B.x ⟨k, by omega⟩ := by
  rcases lt_or_eq_of_le hk with h | rfl
  · rw [B.pt_strip p h, Matrix.cons_val_zero, B.xlerp_zero]; rfl
  · rw [pt_K hG]; rfl

lemma pt_y_gt (hG : Good B) (p : Fin n) {k : ℕ} (hk : k ≤ K) :
    -(len B / 2) < B.pt p k 0 1 := by
  rcases lt_or_eq_of_le hk with h | rfl
  · exact (strip_y hG p h ⟨le_rfl, zero_le_one⟩).1
  · rw [pt_K hG]
    show -(len B / 2) < -lvl (B.perm p)
    linarith [lvl_lt hG (B.perm p)]

lemma datS_pos (hG : Good B) (p : Fin n) (k : ℕ) : 0 < (datS B p k).1 := by
  have hm := len_pos hG
  unfold datS
  split_ifs with hk
  · exact qq_pos hm ⟨zero_le_one, le_rfl⟩ (pt_y_gt hG p hk)
  · exact inv_pos.2 (rho_pos hm ⟨zero_le_one, le_rfl⟩ (one_le_lvl _))

/-- **At `s = 1` the family is the angular closed braid `angVert (dirS B) (datS B)`.** -/
theorem V_one (hG : Good B) : V B 1 = angVert (dirS B) (datS B) := by
  have hm := len_pos hG
  funext p k
  rw [V, one_smul, U]
  unfold angVert dirS datS
  split_ifs with hk
  · have hq := qq_pos hm ⟨zero_le_one, le_rfl⟩ (pt_y_gt hG p hk)
    have hx := pt_zero_x hG p hk
    have hl := lam_half (m := len B) (s := 1) hm
    set w := B.pt p k 0
    ext i; fin_cases i
    · show len B / 2 + mu 1 * (w 0 - len B / 2) / qq (len B) 1 (w 1) - len B / 2 =
        (qq (len B) 1 (w 1))⁻¹ * ((B.x ⟨k, _⟩ - len B / 2) / 2)
      rw [hx]; unfold mu; rw [div_eq_mul_inv, div_eq_mul_inv]; ring
    · show w 1 / qq (len B) 1 (w 1) - len B / 2 = (qq (len B) 1 (w 1))⁻¹ * (-(len B / 2))
      rw [inv_mul_eq_div, eq_div_iff hq.ne', sub_mul, div_mul_cancel₀ _ hq.ne']
      unfold qq; linear_combination (-(w 1)) * hl
    · show w 2 / qq (len B) 1 (w 1) - 0 = (qq (len B) 1 (w 1))⁻¹ * w 2
      rw [sub_zero, inv_mul_eq_div]
  · have hd : dl (len B) 1 = 0 := by simp [dl]
    have ht : tt (len B) 1 = len B / 2 := by simp [tt]
    obtain ⟨j, hj, e⟩ : ∃ j, 1 ≤ j ∧ k - K = j := ⟨k - K, by omega, rfl⟩
    rw [e]
    have hr := (rho_pos hm ⟨zero_le_one, le_rfl⟩ (one_le_lvl (B.perm p))).ne'
    rcases j with _ | _ | _ | _ | j
    · omega
    all_goals ext i; fin_cases i <;> simp [corner, cdir, ctr, hd, ht] <;> ring

/-- **The angular closed braid at `s = 1` has jointly injective pieces.** -/
theorem angS_passInjective (hG : Good B) (hB : B.Distinct) :
    PassInjective (K + 5) B.perm (angVert (dirS B) (datS B)) := by
  rw [← V_one hG]; exact V_passInjective hG hB ⟨zero_le_one, le_rfl⟩

end Bridge

/-- Closures of equal families of passes are equal. -/
lemma passClosure_congr {n M : ℕ} {σ : Equiv.Perm (Fin n)} {V W : Fin n → ℕ → Fin 3 → ℝ}
    (hM : 3 ≤ M) (e : V = W) (h : PassInjective M σ V) (h' : PassInjective M σ W) :
    passClosure M σ V hM h = passClosure M σ W hM h' := by
  subst e; rfl

end QOU.MathlibExt.PL
