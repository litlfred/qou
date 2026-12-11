# Preregistration: dn2m stage 1′, the deformed oscillator with the bean's ΔN ≤ 2 hexadecapole coupling (`qou-dn2m`)

- **Date (UTC):** 2026-12-11
- **Branch:** `claude/dn2m-deformed-oscillator-2026-12-11` (PR #13543), on top of stage 1.
- **Owner card (verbatim, 2026-12-11 17:00Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMUmpnDvnCy1sJBsuedWt8Et):** *"Bean-literal ΔN≤2 Y40, same basis"*.
- **Disclosure.** This operator choice is **informed by stage 1's exploratory diagnostic** (`RESULTS_dn2m_stage1.md`). At the slow corner `(0.35, 0°, +0.12)`, with `|ΔN| ≤ 2` hexadecapole, it gave 0.022 keV at N = 32. The choice is also the bean's literal wording: *"Include the ΔN = 2 couplings of `r²Y₂μ` and `r²Y₄₀`"*. Stage 1 kept more than that, namely the far `l → l+4` couplings of `ρ²Y₄₀` to every higher shell. Because of the diagnostic, stage 1′ is not blind at that one corner. It is blind everywhere else, at the scored Strutinsky setting, and for the plateau.
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`, `selected = "none"`. Model only; no AME quantity is read.

## 1. Hamiltonian (fixed; the only change from stage 1 §1)

`H(g)` is stage 1's, with `ρ²Y₄₀` replaced by `P₂(ρ²Y₄₀)`. Here `P₂` keeps the matrix elements between shells with `|N − N'| ≤ 2` and sets the others to zero. This defines a fixed operator on the full space, independent of `N_max`: block-tridiagonal in shell pairs of equal parity. `ρ²Y₂μ` is already ladder (ΔN = 0, ±2). Unchanged from stage 1: κ = 1, `C_K`, `D = 11/500`, the volume scale `s(g)` from `f_g`, and the blocks and precision bound.

## 2. Checks (fixed)

- **S1b, S1c:** as in stage 1, at the 8 corners. S1a, the positivity of `f`, is reported but no longer proves boundedness, because `P₂` is not a multiplication operator. S1b and S1c carry that check.
- **S2 convergence, at the setting stage 2 will score with: order 6, width γ_s = 1.20 ħω₀.** This is the oscillator setting of Brack et al. (1972), and stage 1's S3 found a plateau through it for 9,222 of 9,222 pairs.
  - `Δ(N)` is defined as in stage 1, over all 174 points and 53 particle numbers.
  - Converged at `N*` = the first `N ≥ 13` with `Δ(N) < 1 keV` and `Δ(N + 1) < 1 keV`.
  - Cap `N_cap = 32`, for the same reasons as stage 1. It is never raised.
  - For every `N ≥ N* − 1` the full maximum over all pairs is recorded, not only the first violation. C1's setting (order 2, width 1.0) is reported alongside, but does not decide anything.
- **S3 plateau at `N*`:** as stage 1 §4. Pass if ≥ 95 % of pairs have an order-6 plateau through 1.20.
- **D sensitivity (report only):** `Δ(N*)` and `Δ(N* + 1)` at `D = 0.020137` and `D = 0.025560`.

## 3. Outcome (written before any run)

- **Passes** if S1b and S1c hold, S2 converges at `N* ≤ 31`, and S3 passes. Stage 2 (scoring against arm_4) is then preregistered separately.
- **Refutations:** (a) cap reached; (b) S3 fails; (c) S1b fails; (d) S1c fails.
- **Expected:** convergence near `N* ≈ 26–30`; the stage-1 corners other than prolate `β₄ = +0.12` were already below 1 keV by N ≈ 24. The wider order-6 smoothing reaches higher levels, so convergence may be one or two shells slower than at order 2.

## 4. Run discipline

`nice -n 19`. δe rows are checkpointed per (grid point, `N`, setting) to a JSONL file keyed by the library hash, so a restart resumes. Witness `dn2m-stage1prime-ladder-y40-convergence.witness.json`.
