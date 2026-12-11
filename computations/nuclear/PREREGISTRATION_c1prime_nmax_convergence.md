# Preregistration: C1′, C1 with the number of oscillator shells fixed by an a-priori convergence rule (`qou-9t44`)

- **Date (UTC):** 2026-12-11
- **Branch:** `claude/c1prime-nmax-convergence-2026-12-11`, stacked on #13422 (`claude/c1-qalpha-b2b4gamma-min-2026-12-10`).
- **Owner card (verbatim, 2026-12-11):** *"Prereg C1′ after C2, C3 (Recommended)"*.
- **Why:** C1 (#13422) fired its own refutation (iii). The Strutinsky shell correction changed by 132.7 keV between `N_max = 12` and `N_max = 13`, against a 1 keV limit. C1′ fixes `N_max` by a rule written here, before any run.
- **Built on:** production arm_4 and C1 exactly. Same derived `E_def(β₂, β₄, γ)` (`PREREGISTRATION_c1_qalpha_b2b4gamma_energy_min.md` §1), same 174-point grid and tie rule (§2), same scope `S` (277 emitters with `180 ≤ A ≤ 209` and their daughters, 333 nuclides, 53 particle numbers), same arms c1a (primary) and c1b (diagnostic), same library `triaxial_nilsson_strutinsky.py`. The **only** change is `N_max`.
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`, `selected = "none"`. 95 / 85 dps, no float64, two-step SHA stamp. Run under `heavy.lock` at `nice -n 19`, checkpointed.

## 1. Convergence rule (fixed now)

For `N = 13, 14, …, N_cap`, compute

`Δ(N) = max over grid points g and particle numbers M of |δe(M; g; N_max = N) − δe(M; g; N_max = N − 1)| · ħω₀(A_min)`,

with `A_min = 176`, the smallest `A` in `S`. Its `ħω₀` is the largest, so the per-nuclide differences `|Δδe|·ħω₀(A)` are all bounded by `Δ(N)`.

- **Converged at `N*`:** the first `N` with `Δ(N) < 1 keV`. The C1 producer is then rerun with `N_max = N*`. That is the only code change, a constant committed before the rerun. c1a and c1b are scored exactly as in C1.
- **Evaluation order (no effect on the outcome).** Grid points run in order of decreasing `β₂`, then decreasing `|β₄|`, then decreasing `γ`, with all 53 `M` at each point. As soon as one difference reaches 1 keV, `Δ(N) ≥ 1 keV` is established and the check moves to `N + 1`. The rule's verdict does not depend on this order; only the cost does.

### The cap `N_cap = 24` and why

1. **The spectrum stops being an oscillator spectrum.** Arm_4's centroid law `e₀ = N − D(l(l+1) − N(N+3)/2) ∓ spin-orbit` with `D = 11/500` gives the stretched orbital `l = N` an energy of about `N − D(N² − N)/2 − C_K N`. Its rise per shell, `1 − D(2N − 1)/2 − C_K`, falls below `½ ħω₀` at `N ≈ 21`. Past that point an added shell is no longer a higher-lying correction, so "converged in `N_max`" has no fixed meaning. `N_cap = 24` leaves three shells of margin past it.
2. **Compute.** A shell `N` has `(N+1)(N+2)/2` doublets. With `N_max = 24` there are 2,925 doublets, 6.4 × C1's 455. The C1 table cost about 2.5 hours of wall time under load. A full table at 24 would take about 15 hours or more, which is the most one heavy-lock slot can reasonably take on this shared host.
3. **Hitting the cap fires the refutation.** It is never extended after the fact.

### Pre-run spectrum check (model only, no AME; done before this file was written, and reported because it bears on the outcome)

The lowest single-j deformed level of each whole shell `N`, at two grid corners, in units of ħω₀:

| N | spherical min | (0.35, 0°, +0.12) | (0.35, 60°, −0.08) |
|---|---:|---:|---:|
| 12 | 9.74 | 6.02 | 4.77 |
| 16 | 12.29 | 7.44 | 5.69 |
| 20 | 14.48 | 8.52 | 6.27 |
| 24 | 16.32 | 9.24 | 6.49 |
| 28 | 17.80 | 9.62 | 6.36 |
| 32 | 18.94 | 9.64 | 5.88 |
| 40 | 20.16 | 8.63 | 3.86 |

At the oblate corner every shell up to `N = 40` has a level at 4–6.5 ħω₀, near the Fermi levels of `S` (λ̃ ≈ 5–6.5). With a smoothing width of 1 ħω₀, the smoothed energy keeps changing as shells are added. **So C1′ is expected to hit the cap (refutation (a) below).** The cause is the arm_4 centroid law together with the single-j coupling, which grows with `(N + 3/2)`. It is not the Strutinsky method. This expectation is written down before the run, and the run is still done, as the owner asked.

## 2. Refutation (fixed now)

- **(a)** `N_cap` is reached with `Δ(N_cap) ≥ 1 keV`. C1′ is refuted. No band numbers are reported, because there is no converged table to score.
- **(b)** Converged at `N*`, but the c1a target median (`Q_α`, `180 ≤ A ≤ 209`) is not below arm_4's 32.470 %. The gain has gone.
- **(c)** Converged, but more than half of the deformed `S` nuclides sit on a grid boundary (as in C1).

If none of these fires, C1′ **wins** under `PREREGISTRATION_combined_winners_arm.md`, as C1's replacement. That rule names C1's preregistration; C1′ is the same arm with the truncation fixed, and the owner card directs this substitution. The combined-arm results are then updated: C1′ c1a stacked on arm_4, since there are no other winners.

## 3. Outputs

`Δ(N)` for every `N` checked. For each `N`: the grid point and `M` of the first violation and its size in keV, and the number of `(g, M)` pairs evaluated. The verdict. If converged: the full C1 output set at `N_max = N*`.

## 4. Literature

Strutinsky 1967; Brack et al., Rev. Mod. Phys. 44 (1972) 320 (plateau condition and the need for a complete spectrum above λ); Bengtsson & Ragnarsson 1985 (the modified oscillator `l²` term and its `⟨l²⟩_N` subtraction); Nilsson 1955.
