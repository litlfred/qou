# 1/N fixed-order cut for 4₁: Lean plan (Carl tapped "Yes, 1/N fixed-order cut", Dec 18 22:30Z)

Target: for every N ≥ N₀ (explicit), |⟨4₁⟩_N / (3^{-1/4}N^{3/2}e^{NV/2π}) − 1 − (11√3/216)·(2π/N)| ≤ K·N^{−3/2}·(log N)^c,
with K and N₀ explicit closed forms (no measured inputs). This is Andersen–Hansen order 1, proved as a per-level cut.

Already on main (reuse):
- `abs_log_kashaevProd_sub_main_le`: log kashaevProd(N,k) = logKashaevMain(N,k) + O(1/N²), uniform, with
  Main = −(2N/π)Lob(θ) + log(2N sin θ) + (π/6N) cot θ, θ = kπ/N.
- The window and tails machinery of `KashaevConstantCut` (window_mem', cutT tails, quarter_le_sin).

Stages:
1. Core (algebraic): Taylor data of Main at θ* = 5π/6, from `cotPoly` (Core/FourOneEpsJet):
   Lob′ = −log(2 sin), Lob″ = −cot, Lob‴ = csc², Lob⁗ = −2 cot csc², with cot = −√3 and csc² = 4.
   The exact polynomial model P(d) = quadratic + cubic + quartic + linear (from log(2N sin θ)) in d = k − 5N/6.
   Gaussian moment identities: the 1/N coefficient = (moment of quartic) + ½(moment of cubic²) + … = a₁·2π equals 11√3π/108.
   This is checked against `omegaJetList` ω₁ = 11√3/108·π.
2. Transcendental: the explicit Taylor remainder of Main on the window (fifth-order term ≤ c·|d|⁵/N⁴ + |d|³/N³ + 1/N²).
3. Transcendental: discrete Gaussian moment sums Σ_d d^p e^{−a d²} vs √(π/a)·moment, using exact Jacobi theta (Poisson). The error is ≤ explicit·e^{−π²/a}, with π²/a = πN/√3.
4. Assemble: exp(x) = 1 + x + x²/2 + R with |R| ≤ |x|³e^{|x|}/6 on the window; tails by cutT; per-level cut `kashaev_mem_oneOverN_cut`.

Estimate: stage 1 is a few hours; stages 2–4 are a multi-session formalisation (~600–1000 lines). The PR will open after stage 1 compiles and will grow stage by stage.

## Progress

- Stage 1 (Core/FourOneOneOverNModel): done.
- Stage 2 (MathlibExt/TaylorRemainderFour, BraidKnotOctonion/LobTaylorFour, KashaevRatioQuartic): done.
- Stage 3, part 1 (MathlibExt/GaussPoly/): done. Route changed from differentiating the theta series to
  composite Euler–Maclaurin, because every needed moment is a polynomial times a Gaussian:
  - `hasDerivAt_gaussPoly`: (p e^{−ax²})′ = (gaussD a p) e^{−ax²}, gaussD p = p′ − 2aXp (algebraic tower in ℝ[X]).
  - `pow_two_mul_mul_exp_le`, `abs_pow_mul_exp_le`, `abs_gaussPoly_le`: |q(x)|e^{−ax²} ≤ Σ|q_i|·gaussPowBound a i,
    homogeneous of weight a^{−i/2}.
  - `abs_integral_sub_sum_gaussPoly_le`: window sum vs window integral, error K·M₄/720 plus endpoint terms;
    for p = X^m this is a^{2−m/2}·K, two orders of a below the moment.
  - `integral_pow_add_two_mul_exp_neg_mul_sq`, `integral_mul_exp_neg_mul_sq`: exact interval moment recursion.
  - The m = 0 moment with a linear tilt already has the theta bound (`abs_sum_Icc_tilted_sub_le`).
- Stage 3, part 2: done. `abs_sum_sub_integral_gaussPoly_le` (window sum vs window integral, endpoint terms
  with half the Gaussian decay), `abs_gauss_window_sub_sqrt_le`, `abs_window_moment_sub_le` (every order, by
  the recursion), `abs_window_gaussPoly_sub_le` (linearity).
- Stage 4a: done. `abs_log_kashaevProd_sub_quartic_at` (any base angle) and
  `abs_log_kashaevProd_sub_saddle_quartic` (exact saddle 5π/6: tilt vanishes, model = stage-1 polynomial).
- Stage 4b, part 1: done. `abs_window_fourOneModel_sub_le`: p = 1 + R₁ + R₂ + R₁²/2 (degree 6), and
  ∫_ℝ p e^{−√3ε d²} = √(π/a)(1 + (11√3/108)ε) exactly, proved from the Gaussian moments.
- Stage 4b, part 2: done. `abs_exp_second_order_le`, `abs_kashaevProd_sub_model_term_le`,
  `abs_window_model_sum_sub_le`, `abs_window_kashaev_sub_oneOverN_le`.
- Stage 4c: done. `abs_kashaev_sub_oneOverN_le` (whole sum; tails from KashaevBeyondWindow; the below region
  needed a sharper bound, `sum_kashaevProd_below_le_sharp`, since the old one cost O(N^{-1/2})).
- Stage 4d: done. `abs_log_kashaevProd_sub_saddle_quartic_window` (constants 1536, 128, 16 on
  [3π/4, 11π/12]) and the final `abs_kashaev_sub_oneOverN_cut` under closed-form conditions on N, W, w.
- Size (probe oneovern_budget.py, not a proof): relative error ≈ 450 N^{-3/2} at W ≈ 3√N; the 1/N
  term is resolved from about N = 10^6.
- Open follow-up: a Lean statement that the closed-form error is ≤ K·N^{-3/2} for N ≥ N₀ (an
  asymptotic of explicit elementary expressions), and an instance at a concrete N₀, W(N), w(N).

## Follow-up: error ≤ K·N^{−3/2} beyond N₀ (branch claude/fourone-one-over-n-asymptotic-2026-12-19, no PR yet)

Coordinator asked (Carl's standing "derive what you can") to start this on a branch; opening the PR waits on Carl's card.
Choice: W = 3·⌊√N⌋, w = ⌈2N/3⌉. Pieces, each relative to the leading term A·√(π/a), a = √3π/N:
1. Window term sum: Σ e^{−ad²}·termErr ≤ Σ_i c_i·gaussPowBound(a/2, i)·√(2π/a)(1+θ) with |d|-polynomial
   bounds for |R₁|, |R₂|, |R|³ — `sum_Icc_abs_pow_mul_shifted_gauss_le` (done). Relative size ε^{3/2}.
2. Euler–Maclaurin constant gaussUnifConst(D⁴p): needs a coefficient bound for gaussD; size a^{2}.
3. Endpoint and moment-error terms: each carries e^{−a(W)²/2} ≤ e^{−(9√3π/2)·⌊√N⌋²/N} ≈ e^{−24}: needs W ≈ c√(N log N)
   for a true N^{−3/2}; take W = ⌊√(N log N)⌋·c or keep W = 3√N and absorb e^{−24.5}·poly into K for N ≤ N₁.
   Decision: use W = ⌊2√(N·log N)⌋-style choice so every tail is ≤ N^{−2}.
4. Below/left/right tails: e^{−πW²/(√3N)} with W² ≥ 4N log N gives N^{−7}; below region e^{−cN}.
5. Assemble: error/lead ≤ K·N^{−3/2} for N ≥ N₀, explicit K, N₀.
   Note: with W = 3√N the endpoint factor is the constant e^{−24.5}, so it stops being O(N^{−3/2}) near N ≈ 10⁹;
   the asymptotic statement needs W ≍ √(N log N).
2'. Route for the Euler–Maclaurin constant: scaling. With S q(x) = q(√a x): D_a(S q) = √a·S(D_1 q) and
   X^i = a^{−i/2} S(X^i), so |gaussPoly a (D_a⁴ X^i) x| = a^{2−i/2} |gaussPoly 1 (D_1⁴ X^i)(√a x)|
   ≤ a^{2−i/2}·gaussUnifConst 1 (D_1⁴ X^i), a fixed number per i ≤ 6 (Hermite-type polynomials).
