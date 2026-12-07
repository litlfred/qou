import QOU.Transcendental.Zeta.SondowIdentity

/-!
# The forward differences of `(x + l)^{−s}` are nonnegative and nonincreasing for real `s > 0`

Archimedean step: T3 QOU.Transcendental.Zeta.HasseDifferenceNonneg.D_nonneg_antitone

For real `s > 0` and `x > 0`, `D_n(s, x) = Δ_n (l ↦ (x + l)^{−s}) ≥ 0`, and
`D_{n+1}(s, x) ≤ D_n(s, x)`: the sequence `(x + l)^{−s}` is completely monotone. The one
archimedean step is the measure identification: Sondow's identity
(`QOU.Transcendental.Zeta.SondowIdentity.fwdDiff_cpow_eq_boxIntegral`) writes `D_n(s, x)` as
`s(s+1)⋯(s+n−1)` times a box integral of a positive function, and an integral of a
nonnegative function over the unit box is nonnegative. The monotonicity is then the algebraic
recurrence `D_{n+1}(x) = D_n(x) − D_n(x + 1)` (`QOU.Core.NewtonDifference.fwdDiff_succ`).
[Sondow 1994, §3; Widder, *The Laplace Transform*, Ch. IV.]

No `sorry`, no axiom, no measured value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.HasseDifferenceNonneg

open QOU.Core.NewtonDifference QOU.Transcendental.Zeta.SondowIdentity Finset

/-- The real forward difference `D_n(s, x) = Δ_n (l ↦ (x + l)^{−s})`. -/
noncomputable def hasseDiff (s : ℝ) (n : ℕ) (x : ℝ) : ℝ := fwdDiff n fun l : ℕ => Real.rpow (x + l) (-s)

/-- The real box integral `∫_{[0,1]^k} (x + t_1 + ⋯ + t_k)^c dt`, one coordinate at a time. -/
noncomputable def rbox : ℕ → ℝ → ℝ → ℝ
  | 0, c, x => x ^ c
  | k + 1, c, x => ∫ t in (0 : ℝ)..1, rbox k c (x + t)

/-- **Complete monotonicity.** For real `s > 0`: `D_n(s, x) ≥ 0` for every `x > 0`, and
`n ↦ D_n(s, x)` is nonincreasing. -/
theorem D_nonneg_antitone {s : ℝ} (hs : 0 < s) :
    (∀ n : ℕ, ∀ x : ℝ, 0 < x → 0 ≤ hasseDiff s n x) ∧
      ∀ n : ℕ, ∀ x : ℝ, 0 < x → hasseDiff s (n + 1) x ≤ hasseDiff s n x := by
  -- the complex box integral at a real exponent is the real one
  have rbox_zero : ∀ c x, rbox 0 c x = x ^ c := fun _ _ => rfl
  have rbox_succ : ∀ k c x, rbox (k + 1) c x = ∫ t in (0 : ℝ)..1, rbox k c (x + t) :=
    fun _ _ _ => rfl
  have hofReal : ∀ (k : ℕ) (c : ℝ) {x : ℝ}, 0 < x →
      boxIntegral k (c : ℂ) x = ((rbox k c x : ℝ) : ℂ) := by
    intro k c
    induction k with
    | zero =>
      intro x hx
      rw [boxIntegral, rbox_zero]
      exact (Complex.ofReal_cpow hx.le c).symm
    | succ k ih =>
      intro x hx
      rw [boxIntegral, rbox_succ, ← intervalIntegral.integral_ofReal]
      refine intervalIntegral.integral_congr fun t ht => ?_
      rw [Set.uIcc_of_le zero_le_one] at ht
      exact ih (by linarith [ht.1])
  have hnn : ∀ (k : ℕ) (c : ℝ) {x : ℝ}, 0 < x → 0 ≤ rbox k c x := by
    intro k c
    induction k with
    | zero => intro x hx; rw [rbox_zero]; exact Real.rpow_nonneg hx.le c
    | succ k ih =>
      intro x hx
      rw [rbox_succ]
      exact intervalIntegral.integral_nonneg zero_le_one fun t ht => ih (by linarith [ht.1])
  -- `D` is the real form of the complex difference in Sondow's identity
  have hD : ∀ (n : ℕ) {x : ℝ}, 0 < x →
      Complex.ofReal (hasseDiff s n x) = fwdDiff n (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-(s : ℂ))) := by
    intro n x hx
    unfold hasseDiff fwdDiff
    simp only [Real.rpow_eq_pow]
    rw [Complex.ofReal_sum]
    refine sum_congr rfl fun l _ => ?_
    have hl : (0 : ℝ) ≤ x + l := by positivity
    rw [Complex.ofReal_mul, Complex.ofReal_mul, Complex.ofReal_cpow hl]
    push_cast
    ring
  have hpos : ∀ (n : ℕ) (x : ℝ), 0 < x → 0 ≤ hasseDiff s n x := by
    intro n x hx
    have h := fwdDiff_cpow_eq_boxIntegral n (s : ℂ) hx
    rw [← hD n hx] at h
    have hc : (-((s : ℂ) + n)) = ((-(s + n) : ℝ) : ℂ) := by push_cast; ring
    rw [hc, hofReal _ _ hx] at h
    have hp : (∏ l ∈ range n, ((s : ℂ) + l)) = ((∏ l ∈ range n, (s + l) : ℝ) : ℂ) := by
      rw [Complex.ofReal_prod]; push_cast; rfl
    rw [hp, ← Complex.ofReal_mul] at h
    rw [Complex.ofReal_injective h]
    exact mul_nonneg (prod_nonneg fun l _ => add_nonneg hs.le (Nat.cast_nonneg l)) (hnn _ _ hx)
  refine ⟨hpos, fun n x hx => ?_⟩
  have hsucc : hasseDiff s (n + 1) x = hasseDiff s n x - hasseDiff s n (x + 1) := by
    unfold hasseDiff
    simp only [Real.rpow_eq_pow]
    rw [fwdDiff_succ]
    congr 2
    funext l
    rw [Nat.cast_succ]
    ring_nf
  rw [hsucc]
  linarith [hpos n (x + 1) (by linarith)]

end QOU.Transcendental.Zeta.HasseDifferenceNonneg
