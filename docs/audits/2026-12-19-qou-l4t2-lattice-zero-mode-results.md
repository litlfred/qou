# Results: does a lattice zero-mode line still give Δ_B₃? (bean qou-l4t2)

**Date:** 2026-12-19. **Recipe:** [`2026-12-19-qou-l4t2-lattice-zero-mode-preregistration.md`](2026-12-19-qou-l4t2-lattice-zero-mode-preregistration.md). The preregistration was committed in `7384bb819`. Amendment A1 (`7fbe3350b`) was made before any run.

- **Probe:** [`lattice_zero_mode_probe.py`](../../computations/probes/formc_lattice_zero_mode/lattice_zero_mode_probe.py).
- **Witness:** [`lattice-zero-mode.witness.json`](../../computations/probes/formc_lattice_zero_mode/lattice-zero-mode.witness.json).
- **Arithmetic:** mpmath at 30 dps for the quadratures and 80 dps for the polylogarithms. No float64.
- **Run:** 3385 quadratures, 7 minutes.
- **Inputs:** no measured value enters, and nothing is selected.

## Short answer

1. **The naive first-order lattice line gives 4 · 2πΔ_B₃ in the continuum limit, not 2πΔ_B₃.** There is one copy for each of the four zeros of sin at the corners of the Brillouin zone, with corrections of order s⁻². (On the preregistered grid this is a trend, not a decision; see L1.)
2. **A Wilson term recovers exactly one Δ_B₃,** with corrections of order s⁻⁴.
3. **The no-second-order-germ obstruction survives at every fixed lattice spacing, for all three symbols.** The log(1/x) growth of the Lean second difference is exactly n_z times the continuum value. So a lattice does not open a finite, analytic route to c₂, and the H-resum premise stands on the lattice too.
4. **The corpus's own root-weighted hopping gaps the four corners but does not remove them.** At fixed spacing its sum is not Δ_B₃. As q → 1 it tends to the naive 4×.

Here s = w/a (the Dirac weight over the lattice spacing), and s → ∞ is the continuum limit.

## Tail check

The large-t expansion, with B̄ the angular mean of the r⁴ coefficient of g², derived symbolically, compared with quadrature:

| symbol | n_z | B̄ | relative difference at t = 100 | at t = 400 |
|---|---|---|---|---|
| naive | 4 | −1/4 | 3.8 × 10⁻⁷ | 1.5 × 10⁻⁹ |
| Wilson | 1 | 0 | 3.7 × 10⁻⁸ | 1.5 × 10⁻¹⁰ |
| root | 4 (gapped) | −1/4 | — | — |

The difference scales as t⁻² from 100 to 400, which is the next (t⁻⁶) term. Its effect on S is below 10⁻¹² of S at every grid point.

## L1: doubling

The ratio S_naive / S_c by s, where S_c = 2πΔ_B₃:

| x | s = 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|
| 1 | 4.4958 | 4.7088 | 4.1968 | 4.0403 | 4.0097 |
| 1/4 | 4.4896 | 4.6443 | 4.1781 | 4.0366 | 4.0088 |
| 1/16 | 4.4741 | 4.6025 | 4.1662 | 4.0342 | 4.0082 |
| 1/64 | 4.4640 | 4.5836 | 4.1609 | 4.0331 | 4.0079 |
| x₀ = 2 log q₀ | 4.4876 | 4.6372 | 4.1760 | 4.0362 | 4.0087 |

**The preregistered decision rule is not met.** It asked for s = 32 within 10⁻³ of 4 and monotone approach over the grid. At s = 32 the ratio is off by about 0.009, and it rises from s = 2 to s = 4 before falling. So L1 is **not decided** on this grid.

What the run does show:
- From s = 8 on, the gap to 4 falls by factors 4.9 and 4.2. That is the s⁻² rate predicted by the nonzero B̄ = −1/4.
- Extrapolating that rate, s = 64 would be about 4.002. This is an extrapolation, not a measurement.
- The count 4 itself is not in doubt. It is the number of zeros of sin² u₁ + sin² u₂ on [−π, π]², which is the invariant N66 already records.

## L2: Wilson

The ratio S_Wilson / S_c:

| x | s = 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|
| 1 | 1.04739 | 1.01014 | 1.000671 | 1.0000437 | 1.0000028 |
| x₀ | 1.04231 | 1.00897 | 1.000593 | 1.0000387 | 1.0000025 |

**L2 is decided yes.** The ratio is within 10⁻³ at s = 32 and approaches monotonically.

The rate is s⁻⁴: successive gaps fall by factors 15.1, 15.4 and 15.7. This is because B̄ = 0 for r = 1: the Wilson term cancels the first rotation-breaking term of the dispersion. That is the mechanism of Hegde–Karsch–Laermann–Shcheredin (arXiv:0801.4883).

The price is a second-order (jet order 2) term at scale a. Addendum 3 of the Form C audit excludes such a term in the continuum.

## L3: the germ obstruction at fixed spacing

D(x)/x², with D(x) = 3S(2x) − 2S(x) − S(4x), was evaluated at x = 2⁻⁴ … 2⁻¹⁴. The table gives the increase per halving of x, divided by log 2, over the last three halvings:

| | s = 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|
| continuum | 18.848 (any s) | | | | |
| naive | 75.401 | 75.396 | 75.392 | 75.391 | 75.391 |
| Wilson | 18.848 | 18.848 | 18.848 | 18.848 | 18.848 |
| root | 75.417 | 75.536 | 76.093 | 78.323 | 87.222 (still falling) |

**L3 is decided yes for every symbol and every s.** D(x)/x² grows like c·log(1/x), with c constant over the last halvings, so there is no second-order germ at q = 1 at any fixed spacing. Moreover:
- for naive, c = 4 × 18.848 = 75.39 (n_z times the continuum);
- for Wilson, c equals the continuum value.

The reason is that the large-N terms, which decide x → 0, see only the linear neighbourhood of each zero.

For the root row, c tends to 4 × 18.848 as x → 0. This is exact at the IR level. Its x² log x coefficient is ½ per minimum, independent of κ = μ/x, where μ is the gap in thermal units (s h/√2):
- the Li₃ part gives (2κ + 1)/2;
- the μ·Li₂ part gives −κ;
- their sum is ½.

The approach is slower at large s, because μ = s h/√2 is small only once x ≪ 1/s.

**Scope (b).** The invariant is the linear behaviour of the symbol at its zeros (or at its gapped minima, with gap of order x), counted by n_z. The Lean obstruction `no_second_order_germ_log` therefore carries over to any lattice whose symbol vanishes linearly.

## L4: the root-weighted (corpus) hopping

The ratio S_root / S_c:

| x | s = 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|
| 1 | 2.0036 | 0.8521 | 0.0701 | 3.2 × 10⁻⁴ | 4.5 × 10⁻⁹ |
| 1/4 | 3.9103 | 3.4011 | 1.9133 | 0.6508 | 0.0641 |
| 1/16 | 4.3436 | 4.2947 | 3.4992 | 2.7091 | 1.6769 |
| 1/64 | 4.4328 | 4.5082 | 3.9903 | 3.6685 | 3.2704 |
| x₀ | 4.0123 | 3.5964 | 2.2061 | 0.9138 | 0.1396 |

- The gap h/√2 grows like q − 1. So at fixed s the line is heavy when s·x is large and is the naive 4× when s·x is small.
- No grid point gives ratio 1 except by passing through it in s. No such crossing is selected or reported as meaningful: which s the corpus lattice uses is tied by N64 to q = e^{a/ξ}, and this note does not fix it.
- **IR closed form.** 4 × 2π[Li₃(e^{−μ}) − Li₃(e^{−μ−x}) + μ(Li₂(e^{−μ}) − Li₂(e^{−μ−x}))] agrees with the full sum to within 7 % for s ≥ 8, and within 0.7 % at s = 32 and x₀ (full/IR = 1.0069). The rest is the lattice correction away from the minima.

## What this changes for the Form C premise

The Form C audit says the exact Li₃ needs the continuum plane. The run sharpens that premise into **two** requirements:
- **(i)** the continuum limit;
- **(ii)** a single species on the plane.

A first-order lattice symbol cannot supply (ii) by itself: naive gives 4·Δ_B₃, and the corpus root hopping gives 4·Δ_B₃ in the q → 1 limit. A single species needs one of:
- a Wilson-type second-order term, which conflicts with the jet-order-1 argument of addendum 3;
- a domain-wall or Ginsparg–Wilson construction (N66). That gives a boundary zero mode, and how a boundary mode fills a plane is not addressed here.

**Not addressed.** Whether the factor 4 could be part of a normalisation elsewhere. Proposing that would be fitting, and it is not proposed.

What stands regardless of (i) and (ii): the no-germ obstruction holds on every lattice tested, so H-resum is needed on the lattice as well.

**Lean candidate (not done):** the gapped plane identity ∫_{ℝ²} e^{−t√(|p|²+m²)} d²p = 2π e^{−tm}(1 + tm)/t², together with the κ-independence of the x² log x coefficient.

## Bean

qou-l4t2 stays open. This answers the lattice item of the Form C audit and adds the single-species requirement to it. It does not touch H-rate/H-fact or Bose statistics.

## A2: the naive row at s up to 256

Preregistered as amendment A2 (commit 7ae737f5f) before this run. Script `computations/probes/formc_lattice_zero_mode/a2_naive_extension.py`, witness `lattice-zero-mode-a2.witness.json`, 13 s wall.

Ratio S_naive(x; s) / S_c(x):

| s | x = 1 | x = x₀ | x = 1/64 |
|---|---|---|---|
| 2 | 4.4958 | 4.4876 | 4.4640 |
| 4 | 4.7088 | 4.6372 | 4.5836 |
| 8 | 4.1968 | 4.1760 | 4.1609 |
| 16 | 4.0403 | 4.0362 | 4.0331 |
| 32 | 4.00967 | 4.00868 | 4.00795 |
| 64 | 4.00240 | 4.00215 | 4.00197 |
| 128 | 4.000598 | 4.000537 | 4.000491 |
| 256 | 4.000149 | 4.000134 | 4.000123 |

- **Band:** at s = 256 every grid x is within 10⁻³ of 4 (largest deviation 1.5 × 10⁻⁴).
- **Rate:** the local exponent from successive doublings is 2.013, 2.003, 2.0008 at every x, so the deviation falls as s⁻².
- **Monotonicity:** fails, at one step only. The ratio moves away from 4 between s = 2 and s = 4 at every x, and moves towards 4 at every step from s = 4 on.

**L1 verdict by the preregistered rule: not met**, because the rule asked for monotone approach over the whole grid {2, …, 256} and the s = 2 → 4 step goes the wrong way. Per A2 no further grid is added. What the run does show, outside the rule: from s = 4 on the approach to 4 is monotone at rate s⁻², and at s = 256 the ratio is within 1.5 × 10⁻⁴ of 4. Read as a scope-(a) statement, the naive line counts four species. The invariant behind the 4 is the zero count of sin on the torus (Nielsen–Ninomiya), which is a structural (b) reason for the limit; the rule failure is about the coarsest lattice, not about the limit.
