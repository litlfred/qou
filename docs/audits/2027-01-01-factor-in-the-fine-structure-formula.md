# Which factor do the axioms allow in 1/alpha?

2027-01-01. Lean: `MathlibExt/CrossingOfAPair.lean` (`slide`, `on_cup`, `unimodular_collapse`, `unimodular_collapse_swap`, `sq_on_cup`, `scale_sq`; the first three were compiled by an independent checker; no sorry, standard axioms).
The rule below was written and time-stamped (2027-01-01 22:31 UTC) before the number was computed.

## The rule

1. q is the aether deformation parameter: the loop of the degree-two strand is [2]_q. S0 uses the same q in (g - q)(g + 1/q) = 0.
2. The prefactor keeps the page's own definition: the square of the self-crossing on the volume quotient of V, times the trace 1 of that quotient.
3. [9][10] is not touched. N0-N2, W2, W3 and S0-S2 contain no rule that produces it.
4. The value is reported whatever it is. No other orientation, root or rescaling is tried afterwards to improve it.

## Derivation

1. **W2 alone.** In degree two the crossing acts on the volume quotient by -1/T, T the time of the strand. Its square is T^-2. W2 does not relate T to q.
2. **With S0.** V is a Hecke strand of degree two, so its crossing is `a + b P`. Sliding gives `b = 1/a`, loop `-(a^2 + a^-2)`,
   values `a` and `-a^-3`. Put `p = a^2` up to sign: loop `[2]_p` up to sign, ratio `-p^2`, square on the singlet `p^-3` up to sign.
   This assumes that the square of the loop minus 1, which is `[3]_p`, is not a zero divisor.
3. **Which p.** S0 writes the crossing as r g with `(g - q)(g + 1/q) = 0`, so the singlet value is `-r/q`. The sign needs care. The loop cap
   after cup is `-(a^2 + a^-2)`; if it is set equal to `+[2]_q`, then `r^2 q = -1` and the square is `-q^-3`. In the comodule model of
   O_q(SL_2), `r^2 q = 1`, this loop is `-[2]_q`, the quantum dimension is `+[2]_q`, and the square is **q^-3**. W2 agrees: the square is T^-2,
   and there T = s^3 with s^2 = q. So q^-3 is exact for `r^2 q = 1`, and the bare loop gives it only up to sign. Confirmed by an independent check, by hand and with exact matrices.
4. **So the page's own rule, done consistently, gives `1/alpha = q^3 [9][10]`, not `q [9][10]`.** N0, N1, N2 and W3 do not enter.
5. **[9] and [10] stay free.** I found nothing in N0-N2, W2, W3, S0-S2 that produces them, or that says a coupling is this trace divided by them.

**Value.** At q0 = 1.1099785827513808 (the pin quoted in the audit of 2026-05-04): q^3[9][10] = 168.57, against 136.82 for q[9][10] and
137.04 measured. The consistent factor is much worse. It was not adjusted. It is not a prediction either, because 9 and 10 are chosen.

Not checked: `prop` for alpha-em-categorical-trace reaches `1/(q[9][10])` by another formula; the mirror crossing exchanges q and 1/q.

## Independent check, 2027-01-01

The derivation is correct. In one formula: the square on the singlet is `(r^2 q) q^-3`, with `(r^2 q)^2 = 1`. Conditions it needs:
- `r^2 q = 1`, equivalent to cap after cup = `-[2]_q`. Without it the sign is open.
- The singlet carries the eigenvalue `-1/q` of g. The definition of a Hecke strand says so (`c = -r/q`). With q and 1/q exchanged it is q^3.
- `[3]_q` is no zero divisor; this fails if q^2 is a primitive cube root of 1.
- [9] and [10], and why they enter, were not checked.

## Literature

- L. Kauffman, *State models and the Jones polynomial*, Topology 26 (1987): a crossing `a + b P` that is compatible with sliding has `b = 1/a` and
  loop `-(a^2 + a^-2)`. Cited from memory, not reread. The argument used here is proved in the Lean file.
- Corpus: `prop:em-coupling-projection`, `thm:em-spectral-completeness`, `rem:two-strand-singlet-unit-trace`, `def:hecke-strand`,
  `def:aether-parameter`, `def:fundamental-object` (W2). Searched by text patterns, not by the full six-path check.
