import QOU.Core.OddPowerStep
import QOU.Core.QLiouville

/-!
# QOU.Core.ThetaStep — the Jacobi theta tower `1 + 2Σ q^{(k+1)²}` on cuts

Owner, 2026-12-04 (Carl, tnz1 thread: "these are all the patches … here is
function form on this patch", and the card's remaining options θ / Φ_b): the
one-variable Jacobi theta series in the nome `q`,
`θ(q) = Σ_{n∈ℤ} q^{n²} = 1 + 2 Σ_{k≥0} q^{(k+1)²}`, as a located cut at every
rational `0 ≤ q < 1`. Nothing here mentions `ℝ`.

* **Finite places.** The stages `Θₙ(X) = 1 + Σ_{k<n} 2 X^{(k+1)²}` agree modulo
  `(X^{(n+1)²})` (`thetaTower`): a *lacunary* `X`-adic tower, the gap set is the
  non-squares.
* **The real place.** At a rational `0 ≤ q < 1`, `q^{(k+1)²} ≤ qᵏ`, so the tail
  from `n` is at most `2qⁿ/(1 − q)` (`thetaRate`), by the finite geometric
  identity of `QOU.Core.OddPowerStep`.
* **Tower profile.** Integer coefficients (`Dₙ = 1`), geometric rate, gaps of
  length `2k + 1` after the `k`-th square. Over any commutative ring the
  half-theta series `Σ_{k≥0} q^{k²}` is not rational (`halfTheta_not_rational`,
  the q-side of the Liouville dichotomy, `QOU.Core.QLiouville`): the gaps grow, so
  no finite recurrence fits.

The modular transformation `θ(e^{−π/t}) = √t · θ(e^{−πt})` is *not* stated here:
its two nomes are never both rational, and it is the Poisson-summation step
(archimedean, T3), Mathlib's `jacobiTheta_S_smul`. The naming bridge
`jacobiTheta (i·(−log q)/π) = value (thetaStep q)` lives in
`QOU/Transcendental/Bridges/Exponential/Theta.lean`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ThetaStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ExpStep QOU.Core.OddPowerStep
open Polynomial Finset

/-! ## The lacunary `X`-adic tower -/

/-- Stage `n`: `1 + Σ_{k<n} 2 X^{(k+1)²}`. -/
noncomputable def thetaPoly (n : ℕ) : ℚ[X] :=
  1 + ∑ k ∈ range n, C 2 * X ^ ((k + 1) ^ 2)

/-- **Finite places.** The theta stages agree modulo `(X^{(n+1)²})`. -/
noncomputable def thetaTower : AdicCut ℚ[X] where
  ideal n := xIdeal ((n + 1) ^ 2)
  ideal_anti := fun _ _ h => xIdeal_anti (Nat.pow_le_pow_left (by omega) 2)
  stage := thetaPoly
  compat n := by
    rw [thetaPoly, thetaPoly, Finset.sum_range_succ, ← add_assoc, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

theorem eval_thetaPoly (q : ℚ) (n : ℕ) :
    (thetaPoly n).eval q = 1 + ∑ k ∈ range n, 2 * q ^ ((k + 1) ^ 2) := by
  rw [thetaPoly, eval_add, eval_one, eval_finset_sum]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X]

/-! ## The real place: a geometric rate -/

/-- The tail rate `2qⁿ/(1 − q)`. -/
def thetaRate (q : ℚ) (n : ℕ) : ℚ := 2 * (q ^ n / (1 - q))

/-- A square exponent is at least the linear one: `q^{(k+1)²} ≤ qᵏ` on `[0,1]`. -/
theorem pow_sq_le {q : ℚ} (h0 : 0 ≤ q) (h1 : q ≤ 1) (k : ℕ) : q ^ ((k + 1) ^ 2) ≤ q ^ k :=
  pow_le_pow_of_le_one h0 h1 (by nlinarith)

theorem abs_sum_Ico_le {q : ℚ} (h0 : 0 ≤ q) (h1 : q < 1) {n m : ℕ} (hnm : n ≤ m) :
    |∑ k ∈ Ico n m, 2 * q ^ ((k + 1) ^ 2)| ≤ thetaRate q n := by
  have hpos : 0 ≤ ∑ k ∈ Ico n m, 2 * q ^ ((k + 1) ^ 2) :=
    Finset.sum_nonneg fun k _ => by positivity
  rw [abs_of_nonneg hpos, thetaRate, ← Finset.mul_sum]
  refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
  exact (Finset.sum_le_sum fun k _ => pow_sq_le h0 h1.le k).trans (geom_Ico_le h0 h1 hnm)

theorem thetaRate_small {q : ℚ} (h1 : q < 1) (ε : ℚ) (hε : 0 < ε) :
    ∃ n, thetaRate q n < ε := by
  have hd : 0 < 1 - q := by linarith
  obtain ⟨n, hn⟩ := pow_small h1 (ε / 2 * (1 - q)) (by positivity)
  refine ⟨n, ?_⟩
  have : q ^ n / (1 - q) < ε / 2 := (div_lt_iff₀ hd).mpr hn
  rw [thetaRate]
  linarith

/-- **Jacobi theta at a rational nome, in adelic form.** -/
noncomputable def thetaStep (q : ℚ) (h0 : 0 ≤ q) (h1 : q < 1) : AdelicStep ℚ[X] ℚ where
  tower := thetaTower
  real := evalRingHom q
  rate := thetaRate q
  tail n m hnm := by
    show |(thetaPoly m).eval q - (thetaPoly n).eval q| ≤ thetaRate q n
    rw [eval_thetaPoly, eval_thetaPoly, ← Finset.sum_range_add_sum_Ico _ hnm, ← add_assoc,
      add_sub_cancel_left]
    exact abs_sum_Ico_le h0 h1 hnm
  rate_small := thetaRate_small h1

theorem thetaStep_realStage (q : ℚ) (h0 : 0 ≤ q) (h1 : q < 1) (n : ℕ) :
    (thetaStep q h0 h1).realStage n = 1 + ∑ k ∈ range n, 2 * q ^ ((k + 1) ^ 2) :=
  eval_thetaPoly q n

/-! ## The q-side: lacunary, hence not rational over any commutative ring -/

/-- The half-theta series `Σ_{k≥0} q^{k²}` over a commutative ring. -/
noncomputable def halfTheta (R : Type*) [CommRing R] : PowerSeries R :=
  QOU.Core.QLiouville.exponentSeries (fun k => k ^ 2) (fun _ => True)

/-- **Theta is not a rational q-series.** Over any commutative ring `R`, no
`Q ≠ 0` in `R[q]` multiplies `Σ_{k≥0} q^{k²}` into a polynomial: the gaps
`(k+1)² − k² = 2k + 1` between squares grow without bound. -/
theorem halfTheta_not_rational {R : Type*} [CommRing R] (P Q : R[X]) (hQ : Q ≠ 0) :
    (Q : PowerSeries R) * halfTheta R ≠ (P : PowerSeries R) := by
  refine QOU.Core.QLiouville.exponentSeries_not_rational ?_ ?_ (fun N => ⟨N, le_rfl, trivial⟩)
    P Q hQ
  · exact Nat.pow_left_strictMono (by norm_num)
  · intro d
    refine ⟨d, fun n hn => ?_⟩
    nlinarith

end QOU.Core.ThetaStep
