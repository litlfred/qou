# Q_β base normalisation: the needed multiplier is 2.23601, within 2.5e-5 of √5 (flag, not a derivation) (2026-12-05)

Epic `qou-2tzh`, beans `qou-cds1`, `qou-pdix`. Coordinates with PR 12061 (per-state base: cap lifted, phase −0.596 rad)
and the sibling's E₀-tower-vs-flavour check. Diagnostic only: nothing wired, no reading adopted.
Preregistration: `computations/probes/qbeta_needed_multiplier/PREREGISTRATION.md`; probe and `result.json` beside it.
(The container needed `python-flint` for `qou_substrate`; this was the `E_CROSS_MP` import error noted in earlier ledgers.)

## Literature and corpus first
The 2026-12-05 classical-localisation audit states the Markov-base gap as ×2.2360 and splits it (×2.041 classical, ×1.095
flow). The per-state reading (`/dim W`, owner 2026-12-05) multiplies the Markov value by [2]³/3 = 2.7105. No audit
records what constant the multiplier would have to be. No outside source fixes a normalisation of the weight-trace.

## Result (proton q₀, tower-summed E₀, U-1 unit)
* E₀ = 4.54503176 MeV, |ε_flavour(V³)| = 0.0769805346 (Markov). Per-state Q_β = 0.94834418 MeV (+21.2 %), as scored.
* The multiplier M on the Markov value that reproduces Q_β(n) = 0.78233343 MeV is **M = 2.2360116**, against the
  per-state [2]³/3 = 2.7105 (ratio 0.82495 = F_required of PR 12061).
* M is within a relative **2.5e-5** of √5 = 2.2360680 (and u² = 7.3e-5 is the size of the ladder's first rung, so the
  gap is of ladder size).

## How surprising (preregistered count)
Family: p/r with p, r ≤ 12 and √n/m with n ≤ 30, m ≤ 6; 152 distinct values in [M/3, 3M]. Expected chance matches at
this distance: **0.0035** (< 0.05, so the preregistered label is "notable"). The family was my choice, so the number is
a look-elsewhere estimate, not a p-value, and the target was used to choose what to count.

## Scope and what this is not
**Flag only (scope a).** A match to a target is selection against the target; the ranking rule here says it earns no
credit. Nothing in the corpus produces √5 as a q₀-dependent normalisation of the weight trace: the Fibonacci material
(`2026-12-04-fibonacci-in-associator.md`) is at the root of unity q = e^{iπ/5}, not the real substrate q₀ = 1.11.
The useful content is the *requirement*: any derived normalisation must equal 2.23601 ± the first ladder rung at q₀;
[2]³/3 (2.7105) and the weak-loop reading (about 2.0 classical) do not. A derivation of a q-dependent object that
reduces to 5^{1/2} at a stated point, before looking at 2.23601, would be a real lead; otherwise this stays a flag.

## Next
Ask the E₀-tower-vs-flavour check (PR 12061 sibling) to report its factor against M, not against the percentage.
