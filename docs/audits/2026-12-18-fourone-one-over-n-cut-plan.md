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
