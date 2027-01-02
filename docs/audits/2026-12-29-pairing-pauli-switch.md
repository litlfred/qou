# The Pauli switch for the odd-odd pn pair

Date 2026-12-29. Follows [PR 21593](https://github.com/litlfred/qou/pull/21593) (merged;
`docs/audits/2026-12-29-pairing-backscatter-coframe.md`). Scope (a). Nothing selected or wired.
Preregistration (committed before the run):
[`PREREGISTRATION_PAULI.md`](../../computations/probes/pairing_backscatter_coframe/PREREGISTRATION_PAULI.md).
Probe `probe_pauli.py`, witness `pairing-backscatter-coframe-pauli.witness.json`.

## Question

After PR 21593 the measured odd-odd pn residual sat between two readings: S2 (a cup in both spin and
isospin, `r/Δ = 0.233`) fits nuclei above A ≈ 40, while nuclei whose odd proton and odd neutron share a
j-subshell measure higher (0.51 and 0.44). Does the antisymmetriser (PR 21572, exterior states of a sum)
give a derived reason?

## Literature

Brennan and Bernstein (1960) and the Nordheim rules: the odd-odd ground-state coupling depends on
whether the odd nucleons share an orbital. Two nucleons in one spatial orbital have even relative motion
and so are antisymmetric in spin-isospin (the T = 0 pair is S = 1, the deuteron channel; Bohr–Mottelson
Vol. I §1-4). The exterior-square splitting used here is the Lean of PR 21572.

## Derivation

Same spatial orbital: the spin-isospin state lies in `Λ²(C² ⊗ C²)`. The double cup is symmetric and is
excluded there; among the remaining pn states the isospin-cup share is `[3]/[2]²` (reading S1,
`w = 0.376`). Different orbitals: odd relative motion allows the double cup (S2, `w = 0.124`). On a shared
j-subshell the pair occupies one of `j + ½` time-reversed orbital pairs; Markov-uniform, it shares a
spatial orbital with probability `g = 2/(2j+1)`. Reading PS1: `w = g·w_S1 + (1 − g)·w_S2` on a shared
subshell, `w_S2` otherwise; `r/Δ = 2w − (1 − w)c₁` (Lean `oddodd_residual_weighted`).

## Results (T13, cells with n ≥ 5)

| Cell | n | measured | PS (always S1 when shared) | PS1 | PS2 |
|---|---|---|---|---|---|
| A<40, shared | 18 | 0.513 | 0.743 | 0.488 | 0.488 |
| A<40, unshared | 26 | 0.281 | 0.233 | 0.233 | 0.233 |
| 40–100, shared | 24 | 0.437 | 0.743 | 0.360 | 0.360 |
| 40–100, unshared | 93 | 0.308 | 0.233 | 0.233 | 0.233 |
| 100–150, unshared | 127 | 0.248 | 0.233 | 0.233 | 0.233 |
| ≥150, unshared | 197 | 0.218 | 0.233 | 0.233 | 0.233 |

- **PS fails**, as predicted (shared cells off by 0.23 and 0.31).
- **PS1 passes**, as predicted: every cell within 0.1 (largest gap 0.077), with no fitted constant.
  Declared in the preregistration: I had estimated this by hand from typical light subshells before
  writing it, so the prediction was informed by the data.
- **PS2 is malformed, not a pass.** Its vacancy share `(Ω − k_p − k_n + 2)/Ω` goes negative past
  half-filling (9 shared nuclei below A = 100), so it is not a probability there. Its medians equal PS1's
  only because the median nucleus has `k_p + k_n = Ω`. A correct vacancy count would use holes past
  half-filling; that was not preregistered and is not run.
- **β Q (T14)** fails, as predicted: PS1 gives 11.97 % (C1 11.75 %, production 11.97 %); oo→ee 12.64 %,
  ee→oo 13.81 %.

## Reading

The antisymmetriser gives a derived switch between the two cups, and with the orbital-pair share it
matches the measured odd-odd residual in all six cells. What it does not give:

- the scatter inside cells: N = Z nuclei measure far higher (for example ²²Na 0.66, ⁴⁶V 1.13, ⁵⁸Cu
  0.92), which is the Wigner rise already seen in PR 21593 (T5) and is not in PS1;
- a better β Q: the pairing-term change is too small against the model's other errors;
- the unit `U(A)`, still a Reading.
