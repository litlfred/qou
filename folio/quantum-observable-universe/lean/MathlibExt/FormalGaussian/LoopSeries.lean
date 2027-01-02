import MathlibExt.FormalGaussian.Graded
import MathlibExt.FormalGaussian.Logarithm
import MathlibExt.NegativePolylogRational
import Mathlib.NumberTheory.Bernoulli

/-!
# The higher-loop series of a Neumann-Zagier datum

`integrand` is the series `f_ħ(x; z)` of the source, and `IsLoopSeries` says that the exponential of
`∑_{n≥2} S_n ħ^{n-1}` is its average. `loopSeries`: the series exists, is unique, and has bounded
denominators.

The definitions were tested on the figure-eight knot, in exact arithmetic: they give the values
`S_2 = 11 i / (72 √3)` and `S_3 = -1/54` of §5.6 of the source.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §1.5 and §5.6.
-/

set_option autoImplicit false

open MvPolynomial Finset

namespace MathlibExt.FormalGaussian

variable {ι K : Type*} [CommRing K] [Algebra ℚ K]

/-- **The polylogarithm of index `-s`** at `w`, a rational function: `w A_s(w) / (1 - w)^(s+1)`,
with `A_s` the Eulerian polynomial. Here `v` stands for `1 / (1 - w)`. By `negPolylog_rational`
this is the function whose series is `∑ n^s w^n`. -/
noncomputable def polylogNeg (s : ℕ) (w v : K) : K :=
  w * Polynomial.aeval w (NegativePolylog.eulerianNum ℚ s) * v ^ (s + 1)

/-- The term `ħ^{n+k/2-1} (-x)^k B_n / (n! k!) Li_{2-n-k}(w)` without its power of `ħ`, for
`n + k ≥ 2`. Here `B_1 = 1/2`. -/
noncomputable def vertex (w v : K) (i : ι) (n k : ℕ) : MvPolynomial ι K :=
  C (algebraMap ℚ K (bernoulli' n) * PowerSeries.coeff n (PowerSeries.exp K) *
    PowerSeries.coeff k (PowerSeries.exp K) * polylogNeg (n + k - 2) w v) * (-X i) ^ k

/-- **The exponent of `ψ_ħ(x_i; z_i)`**, as a series in `t = ħ^{1/2}`: the sum over `n`, `k` with
`2 n + k - 2 > 0` of `t^{2n+k-2} (-x_i)^k B_n / (n! k!) Li_{2-n-k}(w)`, with `w = z_i⁻¹`. -/
noncomputable def psiExponent (w v : K) (i : ι) : PowerSeries (MvPolynomial ι K) :=
  PowerSeries.mk fun m => if m = 0 then 0 else
    ∑ n ∈ range (m + 2) with 2 * n ≤ m + 2, vertex w v i n (m + 2 - 2 * n)

variable [Fintype ι]

/-- The exponent of the integrand:
`-(ħ^{1/2} / 2) ∑ u_i x_i + (ħ / 8) c + ∑ log ψ_ħ(x_i; z_i)`, with `u = B⁻¹ ν` and
`c = fᵀ B⁻¹ A f`. -/
noncomputable def exponent (u : ι → ℚ) (c : ℚ) (w v : ι → K) : PowerSeries (MvPolynomial ι K) :=
  PowerSeries.monomial 1 (∑ i, C (algebraMap ℚ K (-(1 / 2) * u i)) * X i) +
    PowerSeries.monomial 2 (C (algebraMap ℚ K (1 / 8 * c))) + ∑ i, psiExponent (w i) (v i) i

/-- **The integrand `f_ħ(x; z)`**, as a series in `t = ħ^{1/2}` whose coefficients are polynomials
in `x`. -/
noncomputable def integrand (u : ι → ℚ) (c : ℚ) (w v : ι → K) : PowerSeries (MvPolynomial ι K) :=
  (PowerSeries.exp (MvPolynomial ι K)).subst (exponent u c w v)

/-- **The higher-loop series.** `S` has no constant term, and `exp S(ħ) = ⟨f⟩`, where `ħ = t²`:
the odd powers of `t` in the average `⟨f⟩` vanish, and the coefficients of the even powers are those
of `exp S`. The `n`-loop invariant, for `n ≥ 2`, is the coefficient of `ħ^{n-1}` of `S`. -/
structure IsLoopSeries (E : MvPolynomial ι K →ₗ[K] K) (f : PowerSeries (MvPolynomial ι K))
    (S : PowerSeries K) : Prop where
  zero : PowerSeries.constantCoeff S = 0
  odd : ∀ n, E (PowerSeries.coeff (2 * n + 1) f) = 0
  even : ∀ n, E (PowerSeries.coeff (2 * n) f) =
    PowerSeries.coeff n ((PowerSeries.exp K).subst S)

variable {P : Subring K} (hP : ∀ r : ℚ, algebraMap ℚ K r ∈ P)
include hP

omit [Fintype ι] in
theorem polylogNeg_mem (s : ℕ) {w v : K} (hw : w ∈ P) (hv : v ∈ P) : polylogNeg s w v ∈ P := by
  refine P.mul_mem (P.mul_mem hw ?_) (P.pow_mem hv _)
  rw [Polynomial.aeval_eq_sum_range]
  exact P.sum_mem fun i _ => by
    rw [Algebra.smul_def]
    exact P.mul_mem (hP _) (P.pow_mem hw _)

omit [Fintype ι] in
theorem vertex_mem {w v : K} (hw : w ∈ P) (hv : v ∈ P) (i : ι) {m n k : ℕ} (h1 : k ≤ 3 * m)
    (h2 : k % 2 = m % 2) : vertex w v i n k ∈ layer P m := by
  have h3 : (-X i : MvPolynomial ι K) ^ k = monomial (Finsupp.single i k) ((-1) ^ k) := by
    rw [neg_pow, X_pow_eq_monomial, ← C_1, ← C_neg, ← C_pow, C_mul_monomial, mul_one]
  rw [vertex, h3, C_mul_monomial]
  refine monomial_mem_layer (P.mul_mem ?_ (P.pow_mem (P.neg_mem P.one_mem) _)) (by simpa) (by simpa)
  refine P.mul_mem (P.mul_mem (P.mul_mem (hP _) ?_) ?_) (polylogNeg_mem hP _ hw hv) <;>
  · rw [PowerSeries.coeff_exp]
    exact hP _

/-- **Each vertex of degree `k` carries at least the power `ħ^{k/6}`.** -/
theorem exponent_mem (u : ι → ℚ) (c : ℚ) {w v : ι → K} (hw : ∀ i, w i ∈ P) (hv : ∀ i, v i ∈ P) :
    exponent u c w v ∈ graded ι P := by
  have h0 : ∀ (k : ℕ) (a : MvPolynomial ι K), a ∈ layer P k →
      PowerSeries.monomial k a ∈ graded ι P := by
    intro k a ha m
    rw [PowerSeries.coeff_monomial]
    split_ifs with h
    · rwa [h]
    · exact AddSubgroup.zero_mem _
  refine Subring.add_mem _ (Subring.add_mem _ (h0 _ _ ?_) (h0 _ _ ?_)) (Subring.sum_mem _ ?_)
  · refine AddSubgroup.sum_mem _ fun i _ => ?_
    rw [X, C_mul_monomial, mul_one]
    exact monomial_mem_layer (hP _) (by simp) (by simp)
  · exact monomial_mem_layer (hP _) (by simp) (by simp)
  · intro i _ m
    rw [psiExponent, PowerSeries.coeff_mk]
    split_ifs with h
    · exact AddSubgroup.zero_mem _
    · refine AddSubgroup.sum_mem _ fun n hn => ?_
      have := (mem_filter.1 hn).2
      exact vertex_mem hP (hw i) (hv i) i (by omega) (by omega)

omit hP in
theorem constantCoeff_exponent (u : ι → ℚ) (c : ℚ) (w v : ι → K) :
    PowerSeries.constantCoeff (exponent u c w v) = 0 := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, exponent, map_add, map_add,
    PowerSeries.coeff_monomial, PowerSeries.coeff_monomial]
  simp [psiExponent, map_sum]

variable [DecidableEq ι] {H G : ι → ι → K} {E : MvPolynomial ι K →ₗ[K] K}

/-- **Denominators of the higher-loop invariants.** Let `P` be a ring that contains `ℚ`, the
arguments `w`, `v`, a number `d` and the entries of `d H⁻¹`. Then the loop series exists and is
unique, and the coefficients of `ħ^n` in `S` and in `exp S` are in `d^{-3n} P`. -/
theorem loopSeries (hE : IsAverage H E) (hG : IsInverse H G) {d : K} (hd : d ∈ P)
    (hdG : ∀ i j, d * G i j ∈ P) (u : ι → ℚ) (c : ℚ) {w v : ι → K} (hw : ∀ i, w i ∈ P)
    (hv : ∀ i, v i ∈ P) : (∃! S : PowerSeries K, IsLoopSeries E (integrand u c w v) S) ∧
      ∀ S : PowerSeries K, IsLoopSeries E (integrand u c w v) S → ∀ n,
        d ^ (3 * n) * PowerSeries.coeff n ((PowerSeries.exp K).subst S) ∈ P ∧
          d ^ (3 * n) * PowerSeries.coeff n S ∈ P := by
  obtain ⟨h1, h2⟩ := hE.graded_mem hG hd hdG
    (exp_mem_graded hP (exponent_mem hP u c hw hv) (constantCoeff_exponent u c w v))
  refine ⟨?_, fun S hS => ?_⟩
  · set g : PowerSeries K := PowerSeries.mk fun n =>
      E (PowerSeries.coeff (2 * n) (integrand u c w v)) with hg
    have h3 : PowerSeries.constantCoeff g = 1 := by
      rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, hg, PowerSeries.coeff_mk, mul_zero,
        PowerSeries.coeff_zero_eq_constantCoeff_apply, integrand,
        constantCoeff_exp_subst (constantCoeff_exponent u c w v), hE.one]
    obtain ⟨S, ⟨hS0, hS⟩, huniq⟩ := existsUnique_log h3
    refine ⟨S, ⟨hS0, h1, fun n => by rw [hS, hg, PowerSeries.coeff_mk]⟩, ?_⟩
    rintro T hT
    refine huniq T ⟨hT.zero, ?_⟩
    ext n
    rw [← hT.even, hg, PowerSeries.coeff_mk]
  · have h4 : ∀ n, d ^ (3 * n) * PowerSeries.coeff n ((PowerSeries.exp K).subst S) ∈ P :=
      fun n => by rw [← hS.even]; exact h2 n
    exact fun n => ⟨h4 n, log_mem hP hS.zero h4 n⟩

end MathlibExt.FormalGaussian
