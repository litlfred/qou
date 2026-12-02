import QOU.Transcendental.Observations.QCltBerryEsseenCited
import QOU.Observations.QCltMarkovTreeBound
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.LinearAlgebra.Lagrange

/-!
# A probability law for the Markov-trace generator sum, under a spectral hypothesis

Gap (a) of `QCltBerryEsseenCited`: the Markov-trace cumulants `kap (mom T n) r` are cumulants
of a linear functional on the Temperley–Lieb algebra, not of a probability measure. This file
builds the measure under a hypothesis that is stated explicitly, proves the hypothesis is
**necessary** (not just sufficient), discharges it at level `n = 1`, and wires the result to
`FMNCorollary30`.

## Results

Generic (any law on `ℝ`):

* `iterate_deriv_mul`: Leibniz rule for `deriv^[n]` of a product of `C^∞` functions.
* `cumulant_eq_kap`: if `e^{tx}` is `μ`-integrable for **every** `t`, then
  `cumulant μ r = kap (k ↦ ∫ x^k dμ) r` for every `r`. (Mathlib's `cgf` cumulants equal the
  moment–cumulant recursion `kap` of `QCltMarkovCumulantsAllOrders`.)

Generic (real algebra `A`, linear `φ : A → ℝ` with `φ 1 = 1`, `s ∈ A`, finite `Λ ⊂ ℝ`):

* Hypothesis `hann : Π_{λ∈Λ} (s − λ) = 0`, i.e. `s` has a split real spectrum inside `Λ`
  (distinct roots). Write `P_λ = Π_{λ'≠λ}(s − λ')/(λ − λ')` (Lagrange) and `w_λ = φ(P_λ)`.
* `aeval_eq_sum`, `phi_aeval`: `f(s) = Σ_λ f(λ) P_λ`, so `φ(f(s)) = Σ_λ w_λ f(λ)`.
* Under `hpos : ∀ λ ∈ Λ, 0 ≤ w_λ`, `specMeasure = Σ_λ w_λ δ_λ` is a probability measure
  (`specMeasure_isProb`) with `∫ x^k = φ(s^k)` (`specMeasure_moment`) and cumulants
  `kap (k ↦ φ(s^k))` (`specMeasure_cumulant`).
* `exists_law_iff`: **a probability law with all polynomial moments equal to `φ(s^k)`
  exists iff every `w_λ ≥ 0`.** So `hpos` is exactly the right hypothesis, not a convenient
  strengthening.

Temperley–Lieb (`T : MarkovTower δ ε` over `ℝ`, `S_n = Σ_i (e_i − ε)`), under `hann`, `hpos`
for `s = S_n`, `φ = τ_n`:

* `lawS_moment`, `lawS_cumulant`, `lawS_mean`, `lawS_variance` (`= n(δε − ε²)`),
  `lawS_hasMGF`.
* `lawS_uniformCumulantBound`: with `TreeGraphBound T` (a named hypothesis from
  `QCltMarkovTreeBound`, not proved), `UniformCumulantBound (lawS …) n 12 (AB δ ε)`.
* `lawS_kolmogorov`: with `FMNCorollary30` (cited, not proved) as well, for `n ≥ 1` and
  `v = δε − ε² > 0`, `|ℙ[S_n/√(nv) ≤ a] − Φ(a)| ≤ 76.36·A³/(√(v/12))³·√(12/n)`.

Level one (unconditional):

* `ann_one`: `(S_1 + ε)(S_1 − δ + ε) = 0` (from `e_0² = δ e_0`), for `δ ≠ 0`.
* `wS_one_top`, `wS_one_bot`: the weights are `ε/δ` at `δ − ε` and `1 − ε/δ` at `−ε`.
* `level_one_law_iff`: for `δ ≠ 0`, a representing law exists iff `0 ≤ ε/δ ≤ 1`;
  `level_one_law_iff_jones`: at `ε = 1/δ`, iff `δ² ≥ 1`.

## What is NOT proved

* `hann` and `hpos` for `n ≥ 2`. Both are open here. `hann` needs a split real spectrum
  of `S_n`; the library has no finite-dimensionality result for `TLFin`, and no `*`-structure
  on it. `hpos` at the Jones parameter `ε = 1/δ` is Jones' positivity theorem (positive for
  `δ ≥ 2` or `δ = 2cos(π/k)`); for other `δ` the trace is not positive at some level, and by
  `exists_law_iff` no representing law exists there whenever `hann` holds.
  For `δ = q + q⁻¹ ≥ 2`, `ε = 1/δ`, `QCltMarkovJonesPositivity` proves `hpos` and gives the
  Kolmogorov bound for a law built on the spin chain, without `hann`.
  -- Ref: [jones1983]; [wenzl1988] (locators not checked here)
* `TreeGraphBound T` and `FMNCorollary30` are hypotheses, as in their own files.
* At `ε = 0`, `v = 0`, so `lawS_kolmogorov` does not apply (its `hv` fails).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure

open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders

/-! ## 1. Leibniz rule and the cumulant–moment recursion for a law with an entire mgf -/

section Cumulants

/-- General Leibniz rule for iterated derivatives of smooth real functions. -/
theorem iterate_deriv_mul {f g : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (n : ℕ) :
    deriv^[n] (fun x => f x * g x) = fun x =>
      ∑ ij ∈ antidiagonal n, (n.choose ij.1 : ℝ) * (deriv^[ij.1] f x * deriv^[ij.2] g x) := by
  have hdf : ∀ k, Differentiable ℝ (deriv^[k] f) := fun k =>
    (hf.iterate_deriv k).differentiable (by simp)
  have hdg : ∀ k, Differentiable ℝ (deriv^[k] g) := fun k =>
    (hg.iterate_deriv k).differentiable (by simp)
  induction n with
  | zero => funext x; simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    funext x
    have key := sum_antidiagonal_choose_succ_nsmul (M := ℝ)
      (fun i j => deriv^[i] f x * deriv^[j] g x) n
    simp only [nsmul_eq_mul] at key
    rw [key]
    rw [deriv_fun_sum (fun ij _ => ((hdf ij.1 x).mul (hdg ij.2 x)).const_mul _)]
    rw [← sum_add_distrib]
    refine sum_congr rfl fun ⟨i, j⟩ hij => ?_
    dsimp only
    have hd : HasDerivAt (fun y => (n.choose i : ℝ) * (deriv^[i] f y * deriv^[j] g y))
        ((n.choose i : ℝ) * (deriv (deriv^[i] f) x * deriv^[j] g x
          + deriv^[i] f x * deriv (deriv^[j] g) x)) x :=
      ((hdf i x).hasDerivAt.mul (hdg j x).hasDerivAt).const_mul _
    rw [hd.deriv, n.choose_symm_of_eq_add (mem_antidiagonal.1 hij).symm,
      Function.iterate_succ_apply', Function.iterate_succ_apply']
    ring

/-- **Cumulants of a law with an everywhere-finite mgf are the moment-recursion cumulants.**
If `x ↦ e^{tx}` is `μ`-integrable for every real `t`, then for every `r`
`cumulant μ r = kap (k ↦ ∫ x^k dμ) r`. -/
theorem cumulant_eq_kap (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (r : ℕ) :
    cumulant μ r = kap (fun k => ∫ x, x ^ k ∂μ) r := by
  have hI : interior (integrableExpSet id μ) = Set.univ := by
    have : integrableExpSet id μ = Set.univ := Set.eq_univ_of_forall fun t => hexp t
    rw [this, interior_univ]
  have hM : ContDiff ℝ ∞ (mgf id μ) :=
    AnalyticOnNhd.contDiff (fun t _ => analyticAt_mgf (by rw [hI]; trivial))
  have hK : ContDiff ℝ ∞ (cgf id μ) :=
    AnalyticOnNhd.contDiff (fun t _ => analyticAt_cgf (by rw [hI]; trivial))
  have hMK : ∀ t, mgf id μ t = Real.exp (cgf id μ t) := fun t => (exp_cgf (hexp t)).symm
  have hdM : deriv (mgf id μ) = fun t => deriv (cgf id μ) t * mgf id μ t := by
    funext t
    have hKd : DifferentiableAt ℝ (cgf id μ) t := (hK.differentiable (by simp)) t
    rw [show mgf id μ = fun t => Real.exp (cgf id μ t) from funext hMK,
      (hKd.hasDerivAt.exp).deriv]
    ring
  have hdK : ContDiff ℝ ∞ (deriv (cgf id μ)) := by
    have := hK.iterate_deriv 1; simpa using this
  have hmom : ∀ k, iteratedDeriv k (mgf id μ) 0 = ∫ x, x ^ k ∂μ := by
    intro k
    rw [iteratedDeriv_mgf_zero (by rw [hI]; trivial)]
    rfl
  refine (kap_eq_of_rec (fun k => ∫ x, x ^ k ∂μ) (fun k => cumulant μ k) ?_ ?_ ?_ r).symm
  · simp [cumulant, cgf_zero]
  · simp
  · intro r
    dsimp only
    rw [← hmom, iteratedDeriv_succ', hdM, iteratedDeriv_eq_iterate,
      iterate_deriv_mul hdK hM r]
    refine sum_congr rfl fun ⟨i, j⟩ _ => ?_
    dsimp only
    rw [← hmom, iteratedDeriv_eq_iterate, cumulant, iteratedDeriv_eq_iterate,
      Function.iterate_succ_apply]
    ring

end Cumulants

/-! ## 2. Finite atomic laws -/

section Atomic

/-- The finite atomic measure `Σ_{λ∈Λ} w(λ) δ_λ` (weights clipped at `0`). -/
noncomputable def atomic (Λ : Finset ℝ) (w : ℝ → ℝ) : Measure ℝ :=
  ∑ l ∈ Λ, ENNReal.ofReal (w l) • Measure.dirac l

theorem integrable_atomic (Λ : Finset ℝ) (w : ℝ → ℝ) (g : ℝ → ℝ) :
    Integrable g (atomic Λ w) := by
  unfold atomic
  rw [integrable_finset_sum_measure]
  intro l _
  exact (integrable_dirac (by simp)).smul_measure ENNReal.ofReal_ne_top

theorem integral_atomic (Λ : Finset ℝ) (w : ℝ → ℝ) (hw : ∀ l ∈ Λ, 0 ≤ w l) (g : ℝ → ℝ) :
    ∫ x, g x ∂(atomic Λ w) = ∑ l ∈ Λ, w l * g l := by
  unfold atomic
  rw [integral_finset_sum_measure (fun l _ =>
    (integrable_dirac (by simp)).smul_measure ENNReal.ofReal_ne_top)]
  refine sum_congr rfl fun l hl => ?_
  rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (hw l hl), smul_eq_mul]

theorem atomic_univ (Λ : Finset ℝ) (w : ℝ → ℝ) (hw : ∀ l ∈ Λ, 0 ≤ w l) :
    atomic Λ w Set.univ = ENNReal.ofReal (∑ l ∈ Λ, w l) := by
  unfold atomic
  rw [Measure.coe_finset_sum, Finset.sum_apply, ENNReal.ofReal_sum_of_nonneg hw]
  refine sum_congr rfl fun l _ => ?_
  simp

end Atomic

/-! ## 3. A linear functional on a real algebra, and an element with real split spectrum -/

section Spectral

variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ) (s : A) (Λ : Finset ℝ)

/-- The spectral weight `φ(P_λ)`, with `P_λ = Π_{λ'≠λ} (s − λ')/(λ − λ')` the Lagrange
idempotent of `λ` evaluated at `s`. -/
noncomputable def specWeight (l : ℝ) : ℝ := φ (aeval s (Lagrange.basis Λ id l))

/-- The candidate law `μ = Σ_{λ∈Λ} φ(P_λ) δ_λ`. -/
noncomputable def specMeasure : Measure ℝ := atomic Λ (specWeight φ s Λ)

variable {s Λ}

/-- If `Π_{λ∈Λ}(s − λ) = 0` (distinct real roots), every polynomial in `s` is a combination
of the Lagrange idempotents: `f(s) = Σ_λ f(λ) P_λ`. -/
theorem aeval_eq_sum (hann : aeval s (Lagrange.nodal Λ id) = 0) (f : ℝ[X]) :
    aeval s f = ∑ l ∈ Λ, f.eval l • aeval s (Lagrange.basis Λ id l) := by
  set p := Lagrange.nodal Λ id with hp
  have hmon : p.Monic := Lagrange.nodal_monic
  have h1 : aeval s f = aeval s (f %ₘ p) := by
    conv_lhs => rw [← modByMonic_add_div f hmon]
    rw [map_add, map_mul, hann, zero_mul, add_zero]
  have hdeg : (f %ₘ p).degree < (Λ.card : WithBot ℕ) := by
    rw [← Lagrange.degree_nodal (s := Λ) (v := id)]
    exact degree_modByMonic_lt f hmon
  have h2 := Lagrange.eq_interpolate (s := Λ) (v := id) (Set.injOn_id _) hdeg
  have hev : ∀ l ∈ Λ, (f %ₘ p).eval l = f.eval l := by
    intro l hl
    have h0 : p.eval l = 0 := Lagrange.eval_nodal_at_node (v := id) hl
    conv_rhs => rw [← modByMonic_add_div f hmon]
    rw [eval_add, eval_mul, h0, zero_mul, add_zero]
  rw [h1, h2, Lagrange.interpolate_apply, map_sum]
  refine sum_congr rfl fun l hl => ?_
  rw [map_mul, aeval_C, Algebra.smul_def, id, hev l hl]

theorem phi_aeval (hann : aeval s (Lagrange.nodal Λ id) = 0) (f : ℝ[X]) :
    φ (aeval s f) = ∑ l ∈ Λ, specWeight φ s Λ l * f.eval l := by
  rw [aeval_eq_sum hann, map_sum]
  refine sum_congr rfl fun l _ => ?_
  rw [map_smul, smul_eq_mul, specWeight, mul_comm]

/-- Under the annihilation hypothesis, `φ(f(s)²) = Σ_λ φ(P_λ) f(λ)²`; so nonnegative
spectral weights give a positive moment functional. -/
theorem phi_sq_nonneg (hann : aeval s (Lagrange.nodal Λ id) = 0)
    (hpos : ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l) (f : ℝ[X]) :
    0 ≤ φ (aeval s f * aeval s f) := by
  rw [← map_mul, phi_aeval φ hann]
  exact sum_nonneg fun l hl => by rw [eval_mul]; exact mul_nonneg (hpos l hl) (mul_self_nonneg _)

theorem specMeasure_isProb (hann : aeval s (Lagrange.nodal Λ id) = 0) (h1 : φ 1 = 1)
    (hpos : ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l) : IsProbabilityMeasure (specMeasure φ s Λ) := by
  constructor
  rw [specMeasure, atomic_univ _ _ hpos]
  have := phi_aeval φ hann 1
  rw [map_one, h1] at this
  simp only [eval_one, mul_one] at this
  rw [← this, ENNReal.ofReal_one]

theorem specMeasure_moment (hann : aeval s (Lagrange.nodal Λ id) = 0)
    (hpos : ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l) (k : ℕ) :
    ∫ x, x ^ k ∂(specMeasure φ s Λ) = φ (s ^ k) := by
  rw [specMeasure, integral_atomic _ _ hpos,
    ← aeval_X_pow (R := ℝ) s (n := k), phi_aeval φ hann]
  simp

theorem specMeasure_exp (t : ℝ) :
    Integrable (fun x => Real.exp (t * x)) (specMeasure φ s Λ) :=
  integrable_atomic _ _ _

/-- **The cumulants of the spectral law are the moment-recursion cumulants of `φ(s^k)`.** -/
theorem specMeasure_cumulant (hann : aeval s (Lagrange.nodal Λ id) = 0) (h1 : φ 1 = 1)
    (hpos : ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l) (r : ℕ) :
    @cumulant (specMeasure φ s Λ) r = kap (fun k => φ (s ^ k)) r := by
  haveI := specMeasure_isProb φ hann h1 hpos
  rw [cumulant_eq_kap _ (specMeasure_exp φ) r]
  congr 1
  funext k
  exact specMeasure_moment φ hann hpos k

end Spectral

/-! ## 4. Necessity: any representing law forces nonnegative spectral weights -/

section Necessity

variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ) {s : A} {Λ : Finset ℝ}

/-- If a measure has all polynomial moments and they agree with `φ(s^k)`, then integrating
any polynomial agrees with `φ` applied to it at `s`. -/
theorem integral_eval_eq (μ : Measure ℝ) (hint : ∀ k : ℕ, Integrable (fun x => x ^ k) μ)
    (hmom : ∀ k : ℕ, ∫ x, x ^ k ∂μ = φ (s ^ k)) (f : ℝ[X]) :
    Integrable (fun x => f.eval x) μ ∧ ∫ x, f.eval x ∂μ = φ (aeval s f) := by
  induction f using Polynomial.induction_on' with
  | add p q hp hq =>
    refine ⟨by simpa [eval_add] using hp.1.add hq.1, ?_⟩
    simp only [eval_add, map_add]
    rw [integral_add hp.1 hq.1, hp.2, hq.2]
  | monomial k a =>
    refine ⟨by simpa [eval_monomial] using (hint k).const_mul a, ?_⟩
    simp only [eval_monomial, aeval_monomial]
    rw [integral_const_mul, hmom k, ← Algebra.smul_def, map_smul, smul_eq_mul]

/-- **Necessity of positivity.** If `Π_{λ∈Λ}(s − λ) = 0` and some measure `μ` represents the
moments `φ(s^k)` (with every `x^k` integrable), then every spectral weight is `≥ 0`. So the
positivity hypothesis of §3 is not an extra assumption: it is equivalent to the existence of
a representing law. -/
theorem specWeight_nonneg_of_law (hann : aeval s (Lagrange.nodal Λ id) = 0) (μ : Measure ℝ)
    (hint : ∀ k : ℕ, Integrable (fun x => x ^ k) μ)
    (hmom : ∀ k : ℕ, ∫ x, x ^ k ∂μ = φ (s ^ k)) {l : ℝ} (hl : l ∈ Λ) :
    0 ≤ specWeight φ s Λ l := by
  set q := Lagrange.basis Λ id l
  have h := (integral_eval_eq φ μ hint hmom (q * q)).2
  rw [phi_aeval φ hann] at h
  have hsum : ∑ l' ∈ Λ, specWeight φ s Λ l' * (q * q).eval l' = specWeight φ s Λ l := by
    rw [sum_eq_single l]
    · rw [eval_mul, show q.eval l = 1 from Lagrange.eval_basis_self (v := id) (Set.injOn_id _) hl]
      ring
    · intro b hb hbl
      rw [eval_mul, show q.eval b = 0 from Lagrange.eval_basis_of_ne (v := id) (Ne.symm hbl) hb]
      ring
    · intro h'; exact absurd hl h'
  rw [← hsum, ← h]
  exact integral_nonneg fun x => by rw [eval_mul]; exact mul_self_nonneg _

/-- **Existence of a representing law ⇔ nonnegative spectral weights.** Under
`Π_{λ∈Λ}(s − λ) = 0` and `φ 1 = 1`, there is a probability measure on `ℝ` with every `x^k`
integrable and `∫ x^k dμ = φ(s^k)` for all `k` iff every `φ(P_λ) ≥ 0`. -/
theorem exists_law_iff (hann : aeval s (Lagrange.nodal Λ id) = 0) (h1 : φ 1 = 1) :
    (∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧
        ∀ k : ℕ, ∫ x, x ^ k ∂μ = φ (s ^ k)) ↔ ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l := by
  constructor
  · rintro ⟨μ, _, hint, hmom⟩ l hl
    exact specWeight_nonneg_of_law φ hann μ hint hmom hl
  · intro hpos
    exact ⟨specMeasure φ s Λ, specMeasure_isProb φ hann h1 hpos,
      fun k => integrable_atomic _ _ _, specMeasure_moment φ hann hpos⟩

end Necessity

/-! ## 5. The Temperley–Lieb generator sum -/

section Tower

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulants
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- The candidate law of `S_n` under `τ_n`: `Σ_{λ∈Λ} τ_n(P_λ) δ_λ`. -/
noncomputable def lawS (n : ℕ) (Λ : Finset ℝ) : Measure ℝ :=
  specMeasure (T.τ n) (S (δ := δ) ε n) Λ

/-- The spectral weights `τ_n(P_λ)` of `S_n`. -/
noncomputable def wS (n : ℕ) (Λ : Finset ℝ) (l : ℝ) : ℝ :=
  specWeight (T.τ n) (S (δ := δ) ε n) Λ l

variable {T}
variable {n : ℕ} {Λ : Finset ℝ}
  (hann : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ id) = 0)
  (hpos : ∀ l ∈ Λ, 0 ≤ wS T n Λ l)
include hann hpos

theorem lawS_isProb : IsProbabilityMeasure (lawS T n Λ) :=
  specMeasure_isProb (T.τ n) hann (tau_one T n) hpos

/-- **Moments.** `∫ x^k d(lawS) = τ_n(S_n^k)`. -/
theorem lawS_moment (k : ℕ) : ∫ x, x ^ k ∂(lawS T n Λ) = mom T n k :=
  specMeasure_moment (T.τ n) hann hpos k

/-- **Cumulants.** The classical cumulants of the law are the moment-recursion cumulants
`kap (mom T n) r` of `QCltMarkovCumulantsAllOrders`. -/
theorem lawS_cumulant (r : ℕ) : cumulant (lawS T n Λ) r = kap (mom T n) r :=
  specMeasure_cumulant (T.τ n) hann (tau_one T n) hpos r

omit hann hpos in
theorem lawS_hasMGF : HasMGFNearZero (lawS T n Λ) :=
  ⟨1, one_pos, fun t _ => specMeasure_exp (T.τ n) t⟩

theorem lawS_mean : ∫ x, x ∂(lawS T n Λ) = 0 := by
  have := lawS_moment hann hpos 1
  simp only [pow_one] at this
  rw [this, mom_one]

/-- **Variance.** `Var(lawS) = n·(δε − ε²)`. -/
theorem lawS_variance : variance id (lawS T n Λ) = n * (δ * ε - ε ^ 2) := by
  haveI := lawS_isProb hann hpos
  rw [variance_eq_integral measurable_id.aemeasurable]
  simp only [id]
  rw [lawS_mean hann hpos]
  simp only [sub_zero]
  rw [lawS_moment hann hpos 2, mom_two]

/-- **The FMN uniform cumulant bound, conditional on the tree-graph bound.** -/
theorem lawS_uniformCumulantBound (hT : TreeGraphBound T) :
    UniformCumulantBound (lawS T n Λ) n 12 (AB δ ε) := by
  intro r hr
  rw [lawS_cumulant hann hpos]
  exact abs_kap_mom_le_fmn_of_treeGraphBound T hT n r hr

/-- **Conditional Berry–Esseen bound for the law of `S_n`.** Assume the cited
Féray–Méliot–Nikeghbali Corollary 30 (`hFMN`), the tree-graph bound (`hT`), a real split
spectrum `Λ` for `S_n` with nonnegative spectral weights (`hann`, `hpos`), `n ≥ 1` and
`v = δε − ε² > 0`. Then for every `a`,
`|ℙ[S_n/√(n v) ≤ a] − Φ(a)| ≤ 76.36 · A³ / (√(v/12))³ · √(12/n)`, `A = AB δ ε`. -/
theorem lawS_kolmogorov (hFMN : FMNCorollary30) (hT : TreeGraphBound T) (hn : 1 ≤ n)
    (hv : 0 < δ * ε - ε ^ 2) (a : ℝ) :
    |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * ε - ε ^ 2))))
        - (gaussianReal 0 1).real (Set.Iic a)|
      ≤ (7636 / 100 : ℝ) * AB δ ε ^ 3 / (√((δ * ε - ε ^ 2) / 12)) ^ 3 * √(12 / n) := by
  haveI := lawS_isProb hann hpos
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hA : 0 < AB δ ε := lt_of_lt_of_le one_pos one_le_AB
  have hvar := lawS_variance hann hpos
  have key := hFMN (lawS T n Λ) n 12 (AB δ ε) hN (by norm_num) hA lawS_hasMGF
    (lawS_mean hann hpos) (by rw [hvar]; positivity) (lawS_uniformCumulantBound hann hpos hT) a
  rw [hvar] at key
  have hred : (n : ℝ) * (δ * ε - ε ^ 2) / (n * 12) = (δ * ε - ε ^ 2) / 12 := by
    field_simp
  rw [hred] at key
  exact key

end Tower

/-! ## 6. Level one: the hypothesis is discharged, and it is sharp -/

section LevelOne

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulantsGeneral

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- The spectrum of `S_1 = e_0 − ε`: `{−ε, δ − ε}`. -/
noncomputable def specOne (δ ε : ℝ) : Finset ℝ := {-ε, δ - ε}

theorem S_one : S (δ := δ) ε 1 = gen (0 : Fin 1) - algebraMap ℝ _ ε := by
  simp [S, QCltMarkovSecondMoment.X]

theorem specOne_ne (hδ : δ ≠ 0) : -ε ≠ δ - ε := by
  intro h; apply hδ; linarith

/-- `(S_1 + ε)(S_1 − δ + ε) = e_0 (e_0 − δ) = 0`. -/
theorem ann_one (hδ : δ ≠ 0) : aeval (S (δ := δ) ε 1) (Lagrange.nodal (specOne δ ε) id) = 0 := by
  rw [Lagrange.nodal, specOne, prod_insert (by simpa using specOne_ne hδ), prod_singleton]
  simp only [map_mul, map_sub, aeval_X, aeval_C, id, S_one, Algebra.algebraMap_eq_smul_one]
  have hsq := e_sq' (K := ℝ) (δ := δ) (0 : Fin 1)
  rw [show gen (δ := δ) (0 : Fin 1) - ε • (1 : TLFin ℝ δ 1) - (δ • 1 - ε • 1)
      = gen 0 - δ • 1 by abel,
    show gen (δ := δ) (0 : Fin 1) - ε • (1 : TLFin ℝ δ 1) - (-ε) • 1 = gen 0 by
      rw [neg_smul, sub_neg_eq_add, sub_add_cancel],
    mul_sub, mul_smul_comm, mul_one]
  exact sub_eq_zero.2 hsq

theorem wS_one_top (hδ : δ ≠ 0) : wS T 1 (specOne δ ε) (δ - ε) = ε / δ := by
  rw [wS, specWeight, specOne, Lagrange.basis_pair_right (v := id) (specOne_ne hδ),
    Lagrange.basisDivisor]
  simp only [map_mul, map_sub, aeval_X, aeval_C, id, S_one, Algebra.algebraMap_eq_smul_one,
    smul_mul_assoc, one_mul]
  rw [show (δ - ε - -ε) = δ by ring, neg_smul, sub_neg_eq_add, sub_add_cancel, map_smul,
    tau_e T, smul_eq_mul]
  field_simp

theorem wS_one_bot (hδ : δ ≠ 0) : wS T 1 (specOne δ ε) (-ε) = 1 - ε / δ := by
  rw [wS, specWeight, specOne, Lagrange.basis_pair_left (v := id) (specOne_ne hδ),
    Lagrange.basisDivisor]
  simp only [map_mul, map_sub, aeval_X, aeval_C, id, S_one, Algebra.algebraMap_eq_smul_one,
    smul_mul_assoc, one_mul]
  rw [show (-ε - (δ - ε)) = -δ by ring]
  simp only [map_smul, map_sub, tau_e T, tau_one T, smul_eq_mul]
  field_simp
  ring

/-- **Level one, sharp.** For `δ ≠ 0`, a probability law on `ℝ` with moments
`∫ x^k = τ_1(S_1^k)` exists iff `0 ≤ ε/δ ≤ 1`. (It is the two-point law
`(1 − ε/δ) δ_{−ε} + (ε/δ) δ_{δ−ε}`.) -/
theorem level_one_law_iff (hδ : δ ≠ 0) :
    (∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧
        ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T 1 k) ↔ (0 ≤ ε / δ ∧ ε / δ ≤ 1) := by
  have h := exists_law_iff (T.τ 1) (s := S (δ := δ) ε 1) (Λ := specOne δ ε)
    (ann_one (ε := ε) hδ) (tau_one T 1)
  simp only [mom] at h ⊢
  rw [h]
  have e1 := wS_one_top T hδ
  have e2 := wS_one_bot T hδ
  simp only [wS] at e1 e2
  constructor
  · intro hp
    have a := hp (δ - ε) (by simp [specOne])
    have b := hp (-ε) (by simp [specOne])
    rw [e1] at a; rw [e2] at b
    exact ⟨a, by linarith⟩
  · rintro ⟨a, b⟩ l hl
    simp only [specOne, mem_insert, mem_singleton] at hl
    rcases hl with rfl | rfl
    · rw [e2]; linarith
    · rw [e1]; exact a

/-- **Level one at the Jones parameter `ε = 1/δ`:** a representing law exists iff `δ² ≥ 1`. -/
theorem level_one_law_iff_jones (hJ : δ * ε = 1) :
    (∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧
        ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T 1 k) ↔ 1 ≤ δ ^ 2 := by
  have hδ : δ ≠ 0 := by rintro rfl; simp at hJ
  rw [level_one_law_iff T hδ]
  have he : ε / δ = 1 / δ ^ 2 := by
    rw [eq_inv_of_mul_eq_one_right hJ]
    field_simp
  rw [he]
  have hp : 0 < δ ^ 2 := by positivity
  constructor
  · rintro ⟨_, b⟩; rwa [div_le_one hp] at b
  · intro h; exact ⟨by positivity, by rwa [div_le_one hp]⟩

end LevelOne

end QOU.Observations.QCltMarkovSpectralMeasure
