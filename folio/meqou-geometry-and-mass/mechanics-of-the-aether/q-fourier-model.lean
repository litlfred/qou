import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# QOU.FluidDynamics.QFourierModel — spectrum and Sobolev bound in the Fourier model

Lean side of [`prop:q-fourier-model-spectral-sobolev`](q-fourier-model-spectral-sobolev.md)
for the model of [`def:q-fourier-model`](q-fourier-model.md).

* `qInt q p k = Σ_{j<k} q^j p^(k-1-j)` is the `q`-integer with `p` standing for
  `q⁻¹` (ring-first: the hypothesis `p * q = 1` is used only where needed).
* `qInt_ge_pow`: for `0 ≤ p` and `0 ≤ q`, `q^(k-1) ≤ [k]`, the top term.
* `tendsto_qInt_sq`: for `1 < q`, `[k]² → ∞`; this is the input to the compact
  resolvent of part (a).
* `summable_inv_one_add_qInt_sq`: for `1 < q`, `Σ_k (1 + [k]²)⁻¹ < ∞`, so the
  constant `C_q` of part (c) is finite.
* `sum_le_sobolev`: the weighted Cauchy–Schwarz step of part (c) on every
  finite set of modes, with weights `c_k w_k = 1` (no division in the statement).
-/

namespace QOU.FluidDynamics.QFourierModel

open Finset

/-- The `q`-integer `[k]_q = Σ_{j<k} q^j p^(k-1-j)`, with `p` playing `q⁻¹`. -/
def qInt {R : Type*} [CommSemiring R] (q p : R) (k : ℕ) : R :=
  ∑ j ∈ range k, q ^ j * p ^ (k - 1 - j)

theorem qInt_nonneg {R : Type*} [CommSemiring R] [PartialOrder R] [IsOrderedRing R]
    {q p : R} (hq : 0 ≤ q) (hp : 0 ≤ p) (k : ℕ) : 0 ≤ qInt q p k :=
  sum_nonneg fun _ _ => mul_nonneg (pow_nonneg hq _) (pow_nonneg hp _)

/-- The top term bounds `[k+1]_q` from below: `q^k ≤ [k+1]_q`. -/
theorem qInt_ge_pow {R : Type*} [CommSemiring R] [PartialOrder R] [IsOrderedRing R]
    {q p : R} (hq : 0 ≤ q) (hp : 0 ≤ p) (k : ℕ) : q ^ k ≤ qInt q p (k + 1) := by
  unfold qInt
  have hmem : k ∈ range (k + 1) := self_mem_range_succ k
  have := single_le_sum (f := fun j => q ^ j * p ^ (k + 1 - 1 - j))
    (fun j _ => mul_nonneg (pow_nonneg hq _) (pow_nonneg hp _)) hmem
  simpa using this

/-- For `1 < q`, `[k]_q² → ∞`. -/
theorem tendsto_qInt_sq {q p : ℝ} (hq : 1 < q) (hp : 0 ≤ p) :
    Filter.Tendsto (fun k : ℕ => qInt q p k ^ 2) Filter.atTop Filter.atTop := by
  have hpow : Filter.Tendsto (fun k : ℕ => (q ^ 2) ^ k) Filter.atTop Filter.atTop :=
    tendsto_pow_atTop_atTop_of_one_lt (by nlinarith)
  have hshift : Filter.Tendsto (fun k : ℕ => qInt q p (k + 1) ^ 2) Filter.atTop Filter.atTop := by
    refine Filter.tendsto_atTop_mono (fun k => ?_) hpow
    rw [← pow_mul, mul_comm, pow_mul]
    exact pow_le_pow_left₀ (pow_nonneg (by linarith) _) (qInt_ge_pow (by linarith) hp k) 2
  exact (Filter.tendsto_add_atTop_iff_nat 1).mp hshift

/-- For `1 < q`, `Σ_k (1 + [k]_q²)⁻¹` converges. -/
theorem summable_inv_one_add_qInt_sq {q p : ℝ} (hq : 1 < q) (hp : 0 ≤ p) :
    Summable (fun k : ℕ => (1 + qInt q p k ^ 2)⁻¹) := by
  rw [← summable_nat_add_iff 1]
  have hr0 : 0 ≤ (q ^ 2)⁻¹ := inv_nonneg.mpr (by positivity)
  have hr1 : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (by nlinarith)
  refine Summable.of_nonneg_of_le (fun k => inv_nonneg.mpr (by positivity)) (fun k => ?_)
    (summable_geometric_of_lt_one hr0 hr1)
  rw [inv_pow]
  apply inv_anti₀ (by positivity)
  have h1 : q ^ k ≤ qInt q p (k + 1) := qInt_ge_pow (by linarith) hp k
  have h2 : (q ^ 2) ^ k ≤ qInt q p (k + 1) ^ 2 := by
    rw [← pow_mul, mul_comm, pow_mul]
    exact pow_le_pow_left₀ (pow_nonneg (by linarith) _) h1 2
  linarith

/-- **Weighted Cauchy–Schwarz, part (c).** On any finite set of modes, with
    weights `w_k ≥ 0` and `c_k ≥ 0` such that `c_k * w_k = 1`,
    `(Σ |v_k|)² ≤ (Σ c_k) (Σ w_k |v_k|²)`. With `w_k = 1 + [k]_q²` this is the
    Sobolev bound `‖v‖_∞ ≤ C_q ‖v‖_{H¹_q}` restricted to finitely many modes. -/
theorem sum_le_sobolev {R ι : Type*} [CommSemiring R] [LinearOrder R] [IsStrictOrderedRing R]
    [ExistsAddOfLE R] (s : Finset ι) (a c w : ι → R)
    (hc : ∀ k ∈ s, 0 ≤ c k) (hw : ∀ k ∈ s, 0 ≤ w k) (hcw : ∀ k ∈ s, c k * w k = 1) :
    (∑ k ∈ s, a k) ^ 2 ≤ (∑ k ∈ s, c k) * ∑ k ∈ s, w k * a k ^ 2 :=
  sum_sq_le_sum_mul_sum_of_sq_eq_mul s hc (fun k hk => mul_nonneg (hw k hk) (sq_nonneg _))
    (fun k hk => by rw [← mul_assoc, hcw k hk, one_mul])

/-- **`prop:q-fourier-model-spectral-sobolev`, the model facts.** For `1 < q`
    and `p ≥ 0`: the eigenvalues `[k]_q²` tend to infinity (part (a)), and the
    Sobolev constant series converges with the finite-mode bound
    `(Σ_{k∈s} |v_k|)² ≤ (Σ_{k∈s} (1+[k]²)⁻¹) · Σ_{k∈s} (1+[k]²) |v_k|²` (part (c)). -/
theorem q_fourier_model_spectral_sobolev {q p : ℝ} (hq : 1 < q) (hp : 0 ≤ p) :
    Filter.Tendsto (fun k : ℕ => qInt q p k ^ 2) Filter.atTop Filter.atTop ∧
    Summable (fun k : ℕ => (1 + qInt q p k ^ 2)⁻¹) ∧
    ∀ (s : Finset ℕ) (v : ℕ → ℝ),
      (∑ k ∈ s, |v k|) ^ 2 ≤
        (∑ k ∈ s, (1 + qInt q p k ^ 2)⁻¹) * ∑ k ∈ s, (1 + qInt q p k ^ 2) * |v k| ^ 2 := by
  refine ⟨tendsto_qInt_sq hq hp, summable_inv_one_add_qInt_sq hq hp, fun s v => ?_⟩
  exact sum_le_sobolev s (fun k => |v k|) _ _ (fun k _ => inv_nonneg.mpr (by positivity))
    (fun k _ => by positivity) (fun k _ => inv_mul_cancel₀ (by positivity))


end QOU.FluidDynamics.QFourierModel
