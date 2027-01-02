import QOU.Transcendental.Observations.QCollatzConvergence.Backward

/-!
# A curve on which every `q`-Collatz orbit is bounded

For `|u| = 1` let `q(u) + 1 = (420 u + 159 - 134 u⁻¹ - 45 u⁻²) / 400`. In the files the parameter is
`v = u⁻¹`, and `q + 1 = phi v / v`. With `x = Re u`,

* `|[2]_q|² - 1 = (1 - x)(x + 3/5) a(x)`,
* `|[2]_q|² - |[3]_q|² = (1 - x)(x + 3/5) b(x)`,

where `a, b ≥ 1` on `[-1, 1]`. So the arc `x > -3/5` lies in the outer region and the arc `x < -3/5`
in the inner one. The weight `wt` has modulus `4 (1 - x) |x + 3/5|` and absorbs the loss at the
crossing points. Hence one constant bounds the weighted orbit on the whole curve (`curve_bound`).

Archimedean step: T3 `curve_bound`.
-/

open Complex Filter Topology

namespace QOU.Transcendental.Observations.QCollatz

/-- `|[2]_q|² - 1` on the curve. -/
lemma curve_A (x y : ℝ) (h : x ^ 2 + y ^ 2 = 1) :
    ((102 + 143 * x - 45 * x ^ 2) / 200) ^ 2 + (y * (277 + 45 * x) / 200) ^ 2 - 1
      = (1 - x) * (x + 3 / 5) * (189 / 200 * x + 15711 / 8000) := by
  linear_combination ((277 + 45 * x) / 200) ^ 2 * h

/-- `|[2]_q|² - |[3]_q|²` on the curve. -/
lemma curve_B (x y : ℝ) (h : x ^ 2 + y ^ 2 = 1) (a b : ℝ)
    (ha : a = (102 + 143 * x - 45 * x ^ 2) / 200) (hb : b = y * (277 + 45 * x) / 200) :
    a ^ 2 + b ^ 2 - ((a ^ 2 - b ^ 2 - a + 1) ^ 2 + (2 * a * b - b) ^ 2)
      = (1 - x) * (x + 3 / 5) * (35721 / 40000 * x ^ 4 + 2343411 / 800000 * x ^ 3
        + 160410033 / 64000000 * x ^ 2 - 192562401 / 160000000 * x + 433622237 / 320000000) := by
  have hb2 : b ^ 2 = (1 - x ^ 2) * ((277 + 45 * x) / 200) ^ 2 := by
    rw [hb]; linear_combination ((277 + 45 * x) / 200) ^ 2 * h
  have : a ^ 2 + b ^ 2 - ((a ^ 2 - b ^ 2 - a + 1) ^ 2 + (2 * a * b - b) ^ 2)
      = a ^ 2 + b ^ 2 - ((a ^ 2 - b ^ 2 - a + 1) ^ 2 + (2 * a - 1) ^ 2 * b ^ 2) := by ring
  rw [this, hb2, ha]; ring

/-- The second cofactor is at least `1`. -/
lemma quart_pos (x : ℝ) (h1 : -1 ≤ x) :
    1 ≤ 35721 / 40000 * x ^ 4 + 2343411 / 800000 * x ^ 3
        + 160410033 / 64000000 * x ^ 2 - 192562401 / 160000000 * x + 433622237 / 320000000 := by
  nlinarith [sq_nonneg (x ^ 2 + x),
    sq_nonneg (x - 1 / 5), mul_nonneg (sq_nonneg x) (by linarith : 0 ≤ x + 1),
    mul_nonneg (sq_nonneg (x - 1 / 5)) (by linarith : 0 ≤ x + 1),
    sq_nonneg (x ^ 2 - 1 / 25), sq_nonneg (x ^ 2 + x - 1 / 5)]

/-- `v` times the curve. -/
noncomputable def phi (v : ℂ) : ℂ := (420 + 159 * v - 134 * v ^ 2 - 45 * v ^ 3) / 400

/-- The weight that vanishes where the curve crosses from one region to the other. -/
noncomputable def wt (v : ℂ) : ℂ := (1 - v) ^ 2 * (1 + 6 / 5 * v + v ^ 2)

/-- Real and imaginary part of the curve. -/
lemma phi_div (x y : ℝ) (h : x ^ 2 + y ^ 2 = 1) :
    phi ⟨x, y⟩ / ⟨x, y⟩ = ⟨(102 + 143 * x - 45 * x ^ 2) / 200, -(y * (277 + 45 * x) / 200)⟩ := by
  have h0 : (⟨x, y⟩ : ℂ) ≠ 0 := by
    intro e; have := congrArg normSq e; simp [normSq_apply] at this; nlinarith
  have hy : y ^ 2 = 1 - x ^ 2 := by linarith
  have h1 : (⟨x, y⟩ : ℂ) = x + y * I := by apply Complex.ext <;> simp
  have h2 : (⟨(102 + 143 * x - 45 * x ^ 2) / 200, -(y * (277 + 45 * x) / 200)⟩ : ℂ)
      = ((102 + 143 * x - 45 * x ^ 2) / 200 : ℂ) - (y * (277 + 45 * x) / 200 : ℂ) * I := by
    have : ((102 + 143 * x - 45 * x ^ 2) / 200 : ℂ) - (y * (277 + 45 * x) / 200 : ℂ) * I
        = (((102 + 143 * x - 45 * x ^ 2) / 200 : ℝ) : ℂ)
          + ((-(y * (277 + 45 * x) / 200) : ℝ) : ℂ) * I := by push_cast; ring
    rw [this]; apply Complex.ext <;> simp [pow_two]
  rw [div_eq_iff h0, h2, h1, phi]
  have hy' : (y : ℂ) ^ 2 = 1 - (x : ℂ) ^ 2 := by exact_mod_cast hy
  have hy3 : (y : ℂ) ^ 3 = (1 - (x : ℂ) ^ 2) * y := by rw [← hy']; ring
  have hI3 : I ^ 3 = -I := by rw [pow_succ, I_sq]; ring
  ring_nf
  simp only [I_sq, hI3, hy', hy3]
  ring

/-- The size of the weight. -/
lemma norm_wt (x y : ℝ) (h : x ^ 2 + y ^ 2 = 1) :
    ‖wt ⟨x, y⟩‖ = 4 * |(1 - x) * (x + 3 / 5)| := by
  have hy : y ^ 2 = 1 - x ^ 2 := by linarith
  have a : ‖(1 - ⟨x, y⟩ : ℂ)‖ ^ 2 = 2 * (1 - x) := by
    rw [← normSq_eq_norm_sq, normSq_apply]; simp; nlinarith
  have b : ‖(1 + 6 / 5 * ⟨x, y⟩ + ⟨x, y⟩ ^ 2 : ℂ)‖ = 2 * |x + 3 / 5| := by
    have e : (1 + 6 / 5 * ⟨x, y⟩ + ⟨x, y⟩ ^ 2 : ℂ) = ⟨x, y⟩ * ((2 * (x + 3 / 5) : ℝ) : ℂ) := by
      apply Complex.ext
      · simp [pow_two]; nlinarith
      · simp [pow_two]; ring
    have n1 : ‖(⟨x, y⟩ : ℂ)‖ = 1 := by
      have : ‖(⟨x, y⟩ : ℂ)‖ ^ 2 = 1 := by
        rw [← normSq_eq_norm_sq, normSq_apply]; simp; nlinarith
      exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 this
    rw [e, norm_mul, n1, one_mul, norm_real, Real.norm_eq_abs, abs_mul, abs_two]
  have hx : 0 ≤ 1 - x := by nlinarith [sq_nonneg y]
  rw [wt, norm_mul, norm_pow, a, b, abs_mul, abs_of_nonneg hx]; ring

/-- Real form of the two curve identities. -/
lemma curve_real (x y a b R S d : ℝ) (h : x ^ 2 + y ^ 2 = 1)
    (ha : a = (102 + 143 * x - 45 * x ^ 2) / 200) (hb : b = y * (277 + 45 * x) / 200)
    (hR : R = a ^ 2 + b ^ 2) (hS : S = (a ^ 2 - b ^ 2 - a + 1) ^ 2 + (2 * a * b - b) ^ 2)
    (hd : d = (1 - x) * (x + 3 / 5)) :
    d ≤ 16 / 25 ∧ -(4 / 5) ≤ d ∧ R ≤ 4 ∧ (0 < d → 1 + d ≤ R ∧ S + d ≤ R) ∧
      (d < 0 → R + -d ≤ 1 ∧ R + -d ≤ S) := by
  have hA := curve_A x y h
  have hB := curve_B x y h a b ha hb
  rw [← ha, ← hb, ← hR, ← hd] at hA
  rw [← hR, ← hS, ← hd] at hB
  have hx1 : x ≤ 1 := by nlinarith [sq_nonneg y]
  have hx2 : -1 ≤ x := by nlinarith [sq_nonneg y]
  have hq4 := quart_pos x hx2
  have hl : 1 ≤ 189 / 200 * x + 15711 / 8000 := by linarith
  have hl2 : 189 / 200 * x + 15711 / 8000 ≤ 3 := by linarith
  have hdle : d ≤ 16 / 25 := by rw [hd]; nlinarith [sq_nonneg (x - 1 / 5)]
  have hdge : -(4 / 5) ≤ d := by rw [hd]; nlinarith
  revert hA hB hq4 hl hl2
  generalize 189 / 200 * x + 15711 / 8000 = l
  generalize 35721 / 40000 * x ^ 4 + 2343411 / 800000 * x ^ 3
        + 160410033 / 64000000 * x ^ 2 - 192562401 / 160000000 * x + 433622237 / 320000000 = m
  intro hA hB hq4 hl hl2
  clear ha hb hR hS hd h hx1 hx2
  refine ⟨hdle, hdge, ?_, fun h0 => ⟨?_, ?_⟩, fun h0 => ⟨?_, ?_⟩⟩
  · rcases le_total 0 d with h0 | h0 <;> nlinarith
  all_goals nlinarith

/-- What the later steps need to know about a point of the curve. -/
lemma curve_facts (v : ℂ) (hv : ‖v‖ = 1) : ∃ (q : ℂ) (r s d : ℝ), q = phi v / v - 1 ∧
    r = ‖q + 1‖ ∧ s = ‖q ^ 2 + q + 1‖ ∧ ‖wt v‖ = 4 * |d| ∧
    d ≤ 16 / 25 ∧ -(4 / 5) ≤ d ∧ r ^ 2 ≤ 4 ∧ (0 < d → 1 + d ≤ r ^ 2 ∧ s ^ 2 + d ≤ r ^ 2) ∧
      (d < 0 → r ^ 2 + -d ≤ 1 ∧ r ^ 2 + -d ≤ s ^ 2) := by
  obtain ⟨x, y⟩ := v
  have hxy : x ^ 2 + y ^ 2 = 1 := by
    have : ‖(⟨x, y⟩ : ℂ)‖ ^ 2 = 1 := by rw [hv]; norm_num
    rw [← normSq_eq_norm_sq, normSq_apply] at this; simp at this; nlinarith
  obtain ⟨a, ha⟩ : ∃ a, a = (102 + 143 * x - 45 * x ^ 2) / 200 := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, b = y * (277 + 45 * x) / 200 := ⟨_, rfl⟩
  have e : phi ⟨x, y⟩ / ⟨x, y⟩ = ⟨a, -b⟩ := by rw [phi_div x y hxy, ha, hb]
  refine ⟨⟨a, -b⟩ - 1, _, _, (1 - x) * (x + 3 / 5), by rw [e], rfl, rfl, norm_wt x y hxy, ?_⟩
  refine curve_real x y a b _ _ _ hxy ha hb ?_ ?_ rfl
  · rw [sub_add_cancel, ← normSq_eq_norm_sq, normSq_apply]; ring
  · rw [← normSq_eq_norm_sq, normSq_apply]; simp [pow_two]; ring

/-- On the curve every polynomial of the orbit is bounded, after weighting, by one constant. -/
lemma curve_bound (F : ℕ → ℂ → ℂ) (hF : ∀ j, Differentiable ℂ (F j)) (w : ℕ → Bool) (N : ℕ)
    (h : ∀ j q, if w j then (q + 1) * F (j + 1) q = (q ^ 2 + q + 1) * F j q + q ^ N
      else (q + 1) * F (j + 1) q = F j q) :
    ∃ C : ℝ, ∀ j, ∀ v : ℂ, ‖v‖ = 1 → ‖wt v‖ * ‖F j (phi v / v - 1)‖ ≤ C := by
  obtain ⟨K, hK⟩ := (isCompact_closedBall (0 : ℂ) 3).exists_bound_of_continuousOn
    (hF 0).continuous.continuousOn
  have hK0 : 0 ≤ K := (norm_nonneg _).trans (hK 0 (by simp))
  refine ⟨32 * (K + 3 ^ N) + 256 * 3 ^ N, fun j v hv => ?_⟩
  obtain ⟨q, r, s, d, hq, hr, hs, hwt, hdle, hdge, hr4, hout, hin⟩ := curve_facts v hv
  rw [← hq, hwt]
  have hr0 : 0 ≤ r := hr ▸ norm_nonneg _
  have hs0 : 0 ≤ s := hs ▸ norm_nonneg _
  have hrle : r ≤ 2 := by nlinarith
  have hq3 : ‖q‖ ≤ 3 := by
    calc ‖q‖ = ‖(q + 1) - 1‖ := by ring_nf
      _ ≤ ‖q + 1‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ ≤ 3 := by rw [← hr, norm_one]; linarith
  have hS : ‖q ^ N‖ ≤ 3 ^ N := by rw [norm_pow]; exact pow_le_pow_left₀ (norm_nonneg _) hq3 N
  have h3N : (0 : ℝ) ≤ 3 ^ N := by positivity
  rcases lt_trichotomy d 0 with h0 | h0 | h0
  · -- inner arc
    obtain ⟨e1, e2⟩ := hin h0
    have hr1 : r < 1 := by nlinarith
    have hrs : r < s := by nlinarith
    have hs3 : s ≤ 3 := by
      rw [hs]
      calc ‖q ^ 2 + q + 1‖ = ‖(q + 1) ^ 2 - (q + 1) + 1‖ := by ring_nf
        _ ≤ ‖(q + 1) ^ 2‖ + ‖q + 1‖ + ‖(1 : ℂ)‖ :=
            (norm_add_le _ _).trans (by gcongr; exact norm_sub_le _ _)
        _ ≤ 3 := by rw [norm_pow, ← hr, norm_one]; nlinarith
    have hs4 : 1 / 4 ≤ s := by
      by_contra hc
      push Not at hc
      have e : (1 : ℂ) = (q ^ 2 + q + 1) + ((q + 1) - (q + 1) ^ 2) := by ring
      have t1 := norm_add_le (q ^ 2 + q + 1) ((q + 1) - (q + 1) ^ 2)
      rw [← e, norm_one, ← hs] at t1
      have t2 := norm_sub_le (q + 1) ((q + 1) ^ 2)
      rw [norm_pow, ← hr] at t2
      nlinarith
    have hU : q ∈ U := ⟨by rw [← hr]; exact hr1, by rw [← hr, ← hs]; exact hrs⟩
    have := backward (fun i => F (j + i)) (fun i => hF _) (fun i => w (j + i))
      (S := fun q => q ^ N) (by fun_prop) (fun i q => h (j + i) q) hU
      (κ := -d / 16) (B := 4 * 3 ^ N) (by linarith) (by linarith)
      (by rw [← hr]; nlinarith) (by rw [← hr, ← hs]; nlinarith) (by positivity)
      (by rw [← hs]; exact hS.trans (by nlinarith))
    simp only [add_zero] at this
    rw [abs_of_neg h0]
    nlinarith
  · rw [h0]; simp; positivity
  · -- outer arc
    obtain ⟨e1, e2⟩ := hout h0
    have hr1 : 1 < r := by nlinarith
    have hrs : s < r := by nlinarith
    have := forward (fun j => F j q) w q (q ^ N) (d / 8) (by linarith) (by linarith)
      (by rw [← hr]; exact hr1.le) (by rw [← hr]; nlinarith) (by rw [← hr, ← hs]; nlinarith)
      (fun j => h j q) j
    have hk := hK q (by simpa using hq3)
    rw [abs_of_pos h0]
    have hk2 : d / 8 * ‖F 0 q‖ ≤ K := by nlinarith [norm_nonneg (F 0 q)]
    nlinarith

end QOU.Transcendental.Observations.QCollatz
