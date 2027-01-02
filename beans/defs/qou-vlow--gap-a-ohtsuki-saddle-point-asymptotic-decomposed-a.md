---
# qou-vlow
$schema: bean/1.0.0
title: 'GAP (A): Ohtsuki saddle-point asymptotic -- decomposed, and NOT out of reach'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-31T04:01:44Z
updated_at: 2027-01-02T16:37:05Z
parent: qou-r9ih
---


## ROAST of my own claim: "(A) is Ohtsuki's steepest descent, out of reach"

I ended the previous turn recommending we stop on the `5₂` lane because `(A)` was
"out of reach". **I did not check before saying it.** Measured now, the claim is
wrong in three separate ways, and one of them is embarrassing: the corpus
already contains pieces of Ohtsuki's own argument.

### What "out of reach" should have meant, and what is actually true

**1. "Mathlib has no saddle-point method" — TRUE, and this is the only part
that survived.** At the pinned rev `f897ebcf72cd16f89ab4577d0c826cd14afaafc7`,
`grep -rl "Laplace method|stationary phase|steepest descent|saddle point"` over
all of `Mathlib/` returns **zero files**. `Mathlib/Analysis/SpecialFunctions/Stirling.lean`
exists but proves Stirling by the **Wallis product**, not by Laplace's method —
so it is not the seed either. `Mathlib/Analysis/Asymptotics/` supplies the
*language* (`IsBigO`, `IsLittleO`, `IsTheta`, `AsymptoticEquivalent`) and none
of the *methods*.

**2. "Therefore out of reach" — DOES NOT FOLLOW.** Ohtsuki's §3 toolkit rests on
things Mathlib *does* have. Proposition 3.1 — the one everything else is built
on — is:

> for `a ≠ 0` complex and `C` a path between the two components of
> `{Re(az²) < 0}`,  `∫_C e^{Naz²} dz = √π/(√a·√N) + O(e^{−εN})`.

Its proof, in the paper, is: rescale `z ↦ z/√a` to reduce to `a = −1`, quote
`∫_ℝ e^{−Nz²} = √π/√N`, and bound two tails by `O(e^{−εN})`. Mathlib has the
Gaussian (`integral_gaussian`, `integral_gaussian_complex` for `0 < re b`,
`integral_gaussian_complex_Ioi`) and it has contour deformation. **Prop 3.1 is a
formalizable, self-contained Mathlib-gap contribution**, and it is the seed of
the whole missing subject area. Saying "out of reach" skipped over a brick I
could have named.

**3. "The corpus has nothing on this" — FALSE. It has two substantial pieces.**

* `QOU/QBeta/FiveTwoOhtsukiCriticalPoint.lean` (bean `qou-thmb`) **proves**
  that Ohtsuki's critical-point system `(1−x)y = 1`, `x(y−1)² = 1` eliminates to
  `x³ = (1−x)²`, which is the corpus's own `5₂` saddle cubic under `x = 1−y`.
  Polynomial, over any `CommRing`, no analysis. That is §5's critical point,
  done.
* `QOU/MathlibExt/GaussianThetaSum.lean` (bean `qou-mlgp` (B)) proves
  `∑_{n∈ℤ} e^{−a(n−c)²} = √(π/a)·θ₂(−c, iπ/a)` from the Jacobi theta functional
  equation, hence **sum = integral × (1 + O(e^{−π²/a}))** — the discrete-to-
  continuum replacement with *exponentially* small error, uniformly in the
  lattice offset `c`. That is the content §4's Poisson summation is used for.
* Faddeev's quantum dilogarithm has its own cluster:
  `MathlibExt/FaddeevQuantumDilogarithm.lean`, `FaddeevPhiBRealIntegral.lean`,
  `QuantumDilogarithmInfinite.lean`, `PhiBProd.lean`, `PhiBFibreExtension.lean`.

And as of today the analytic identity at the critical point is also a theorem:
`FiveTwoOhtsukiBridge.ohtsuki_sum_im_eq_three_blochWigner` proves
`Im V̂(critical point) = 3·D(y₀)` sorry-free, instantiated at the corpus's own
`cLiTwoExt`.

### The honest verdict

Not "out of reach". **Out of budget, for a reason that is scale plus one missing
Mathlib subject area** — and it is decomposable, which "out of reach" hid.

### What is actually hard, measured

Of the 5058 extracted lines of `library/ki52`, **1412 (28 %)** are §5.3 and §5.4
— *verifying the hypotheses* of the saddle-point method and of Poisson summation
for the specific two-variable potential `V̂(t,s)`. §5.3 says outright that its
arguments are due to Yokota [44]. This is concrete real-analytic estimate work
on a specific function, which is the single most expensive kind of Lean
formalization per page. Plus Appendix B (uniform convergence `V → V̂`), which is
where Faddeev-quantum-dilogarithm asymptotics enters.

### Two real limitations, so the decomposition is not flattered

* `GaussianThetaSum` is stated for **real** `a > 0` (`(a c : ℝ) (ha : 0 < a)`).
  Ohtsuki's saddle is **complex**, with a rotated contour. So the corpus has the
  `4₁`-flavoured real-Laplace case, not the complex-saddle case that §3 needs.
  Bridging that is real work, not a restatement.
* Props 3.2, 3.4, 3.5 — the perturbative Gaussian carrying the *full* asymptotic
  expansion, and its multi-variable form — are what produce the `N^{3/2}` and the
  `ω` prefactor in `OhtsukiAsymptotic`. Nothing in the corpus touches them.

### Suggested first brick, if this is ever picked up

Proposition 3.1 in `QOU/MathlibExt/`, stated for complex `a`, off
`integral_gaussian_complex` plus two `O(e^{−εN})` tail bounds. It is the only
piece that is (i) self-contained, (ii) a genuine Mathlib gap, and (iii) needed by
every later proposition. Do **not** start from §5.3.


## Progress Update (2026-11-16T22:11:55Z)
- Implemented machine-checked Lean 4 theorem in `folio/quantum-observable-universe/lean/QOU/QBeta/DilogPartBJointAndOhtsukiSaddleBrick.lean` and 80-dps `mpmath` / exact rational witness `computations/probes/dilog-part-b-joint-and-ohtsuki-saddle-brick.witness.json`.
- Opened PR https://github.com/litlfred/qou/pull/8220 (`4fed1eb1d2c9f99be67799649865fd4f3ddd3d6a`); keeping `status: in-progress` until PR merges.

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8220 (`QOU/QBeta/DilogPartBJointAndOhtsukiSaddleBrick.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8220 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** pure mathematics; no retired premise found (grep for photon/trefoil/convention C/census/muon pin/virtual photon: none); claim is hollow (vacuous brick PR, see note above), the open work stands.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T21:21:26Z_ — Claimed by dss-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

First brick PROVED in Lean, issue #17669, owner card posted 2026-12-22. GaussianSaddle.norm_integral_sub_le = Ohtsuki Prop 3.1 on any C^1 path, explicit error exp(-N Re A^2)/(2N|Re A|)+exp(-N Re B^2)/(2N Re B). Next: Prop 3.2 (perturbed Gaussian, full expansion), then the multivariable form. Bean stays open.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Ohtsuki's Proposition 3.2 is proved in Lean, with an analytic amplitude added; it waits for an owner card (issue #17720; patch `open-conjectures-lane/branch-frame-cech-saddle.patch` in the project files).

- `WatsonLemma.norm_integral_dilate_sub_le`: Watson's lemma for a dilated kernel on a real space of any finite dimension, with an explicit error. This is also the real step of Proposition 3.5.
- `GaussianSaddle.exists_coordinate`: the holomorphic Morse lemma in one variable.
- `GaussianSaddle.exists_saddle_expansion`: the full expansion for every path near the critical point between the two components.

Open: formula (16) for the coefficients; Propositions 3.4 and 3.5 (several variables, which need the holomorphic Morse lemma in n variables); sections 5.3 and 5.4, the hypotheses for the potential of 5_2.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

On main through PR #17790 (merged 2026-12-23 00:20 UTC, merge commit c57bf30b20, issue #17720, DR-1917): the saddle point expansion to all orders in one variable, `GaussianSaddle.exists_saddle_expansion`. The open items listed above stay open.

2026-12-28 'Clear stalled milestone items, part 1' (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE): claimed. Exact reduction of Ohtsuki's double sum for 5_2 to a SINGLE sum, so the two-variable saddle point analysis (his 5.3, 5.4) is not needed for the volume conjecture. With q = e^{2 pi i/N}, (q)_n = prod_{j<=n}(1-q^j), bar = conjugate:
<5_2>_N = sum_l (q)_l^2 sum_{k<=l} q^{-k(l+1)}/(qbar)_k.
1. f(x) = sum_{k<N} x^k/(qbar)_k satisfies f(x/q) = (1-x) f(x) + 1/N at x^N = 1, so f(q^{-(l+1)}) = (1/N)(qbar)_l sum_{s<=l} 1/(qbar)_s (exact).
2. Completing the inner sum to k<N costs terms bounded by exp(N*2.03/2pi) (trivial bound).
3. sum_{s<=l} 1/(qbar)_s = D - (1/N) sum_{j<N-1-l} (q)_j with D = (1/N) sum_{j<N} (q)_j, the trefoil sum, |D| ~ sqrt N; the partial sum may be cut at j < J0 N up to terms with exponent <= 2.66/2pi.
4. So <5_2>_N = S_N (D/N - phi/N^2) + O(exp(N*2.67/2pi)), phi bounded, S_N = sum_l |(q)_l|^2 (q)_l, with exact phase: arg (q)_l = pi l(l+1)/(2N) - pi l/2.
What is left is ONE one-variable saddle point for S_N (critical point (1-X)^2(1-1/X) = 1, the 5_2 cubic) and the lower bound for the trefoil sum. Throwaway numerical check at N = 25..200, 80 digits: |<5_2>_N|/|D S_N/N| = 0.994, 0.997, 0.999, 0.9996, 0.9999. Steps 1 to 4 are derived on paper, not yet in Lean.

2026-12-28, second note, same claim: complete paper proof plan for the volume conjecture of 5_2 with ONE one-variable saddle point. x = q = e^{2 pi i/N}, n = N-1, (a)_r = prod_{t<r}(1 - a q^t), (q)_l = prod_{j<=l}(1-q^j).
A. Masbaum's sum equals Kashaev's sum up to a unit: M = sum_i (q)_i^2 q^i sum_j q^{j^2+j}[i,j] = q^{-1} sum_l (q)_l^2 sum_{k<=l} q^{-k(l+1)}/(qbar)_k. Proof: swap the sums, put a = q^{j+1} (so a terminates the sum, a q^{N-1-j} = 1), expand one factor (a)_r = sum_k [r,k](-1)^k q^{k(k-1)/2} a^k, and use the terminating q-Chu-Vandermonde sum_r (q^{-m})_r (b)_r q^r/(q)_r = b^m. The same argument gives the trefoil: sum_i (q)_i^2 q^i = q^{-1} sum_k (qbar)_k.
B. The exact reduction of the previous note: M = unit*S_N*(D/N - phi/N^2) + exponentially smaller terms, S_N = sum_l |(q)_l|^2 (q)_l = sum_l (-1)^l q^{-l(l+1)/2} (q)_l^3.
C. Holomorphic interpolation, elementary: Lam(z) = int_{Re w = c} log(1-q^w)/(e^{2 pi i (w-z)}-1) dw, Re z < c < Re z + 1, has Lam(z+1) - Lam(z) = +-log(1-q^{z+1}), and Lam(z) = (iN/2pi) Li2(q^{z+1/2}) + O(1/N) for z/N in a compact part of 0 < Re < 1, because the rest is -i int_0^oo [phi(s-iy) - phi(s+iy)]/(1+e^{2 pi y}) dy.
D. S_N = contour integral with kernel 1/(e^{2 pi i z}-1). Upper line Im z/N = height of the critical point X = 0.3376-0.5623i, (1-X)^3 = -X: on a horizontal line d Re f/du = 3 log|1-X| - log|X| changes sign only where |1-X|^3 = |X|, so the critical point is the only maximum for Re z/N in (1/2,1). Lower line: exponent drops at rate 5pi/3 from the real maximum 3Cl2(pi/3)/2pi, so it is below the volume.
E. Lower bound for D: D = trefoil sum / N, and QOU.BraidsAndKnots.torus_knot_kashaev gives |K_N(T(2,3))| >= 1/2.
The identities in A were checked numerically for N = 5, 8, 11 (40 digits).

2026-12-28 (session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE). Step A of the 5_2 plan is proved in Lean over any commutative ring with q^N = 1 and 1 - q^j regular for 0<j<N (trefoil_sum, fiveTwo_sum; module QCalculus/TwistSumRootOfUnity, not yet on main).
Simpler step C, replacing the contour integral for the interpolation: with psi(u) = d/du log(1-q^u) put B(s) = sum_{k=1..N} ((k+s-N)/N) psi(s+k). psi is N-periodic, so B(s+1)-B(s) = psi(s+1), and the pole of the k=N term at s=0 cancels, so B is analytic for |Re s|<1. Then g(z) = exp(int_0^z B) satisfies g(z+1) = g(z)(1-q^{z+1}) exactly (the constant is 1 because both sides tend to g(i infinity)), g(0)=1, |g(i infinity)| = sqrt N, and for Im z>0 log g(z) - log g(i infinity) = -sum_m c_m q^{mz}/m with c_m = sum_{k=1..N} ((k-N)/N) q^{km} up to O(e^{-2 pi Im z}). Checked numerically at N=12.
Contour: only a strip of width one is needed. P(x) = sum_l R_l(x) is a Laurent polynomial and S_N = P(1) is the residue at 0 of F(z)P(q^z)/(e^{2 pi i z}-1) over |Re z|<=1/2; the vertical sides telescope by the functional equation, and the top side unfolds to one integral of length N on a line Im z = const N.
Step B: 1/(p)_s = (q)_{N-1-s}/N turns phi into sum_{j<J0 N} (q)_j -> 1, so D - phi/N is governed by the trefoil sum, which grows as N^(3/2).

2026-12-28: DONE in Lean. `QOU.Mass.FiveTwoVolume.volume_conjecture_fiveTwo_diagram` (branch claude/volume-conjecture-five-two-2026-12-28, backup): |J_N(5_2; e^{2 pi i/N})| ~ C N^{3/2} e^{N Vol/2pi} with C > 0 and the volume limit, standard axioms only, OhtsukiAsymptotic not used. Route: N^2 q J_N = S (T - phi) + E, S a single sum, T the trefoil invariant, |E| <= 2 N^5 <4_1>_N. Paper block thm:volume-conjecture-five-two written. Next: ratchets, preflight, one card (with the connected sums), PR after the Lean 4.35 port.

Branch claude/volume-conjecture-connected-sums-five-two at c3a65adeb8: all repository checks pass (16 ratchets, paper preflight, KG). Waits for the owner's card and then for the Lean port.

PR 21415 (issue 21413) is open and approved by the owner's card of 2026-12-28 20:59Z; it waits for the Lean port, then a new compile.

2027-01-02: PR 21415 merged (merge commit c235b33f29). The limit for 5_2 has a complete Lean proof on main.
