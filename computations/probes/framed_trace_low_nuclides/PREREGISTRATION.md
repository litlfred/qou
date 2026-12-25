# Preregistration: framed trace as a Conditional column on the low nuclides (2026-12-12)

Written before the first run of `framed_trace_low_nuclides.py`. Scope (a): this compares
one construction against the raw default; nothing is wired as Derived and the raw column
stays the default.

## Object
Raw production trace: `tr_m_atom_zn(Z, N)` returns (atom, free) Markov traces of
`atom_braid_word_3A` at the proton-pin q0, tower-summed E0 as alpha. Binding from the trace:
`B_sym_exact = alpha ln(tr_free / tr_atom)` and `B_can0 = alpha (tr_free - tr_atom)`.
Mass: `M = Z m_p + N m_n - B` with the dashboard's two-term constituents, percent error against
the AME2020 nuclear mass.

Framed trace (Conditional, carries the class `FramedTraceReading`): `tr^fr(b) = q^(-N e(b)) tr(b)`
with e the exponent sum, extended linearly over the braid group algebra. Letter by letter:
sigma -> q^(-N) sigma, sigma^-1 -> q^N sigma^-1. A production letter `sigma + d` is a Hecke
element; it is lifted to the group algebra without an identity term,
`sigma + d = a sigma + b sigma^-1`, `b = -d/h`, `a = 1 - b` (pure sigma: b = 0, pure sigma^-1:
b = 1, averaged letter: b = 1/2, colour-weighted p-n letter: b = 1/2 - delta/4). Framed letter:
`c' sigma + d'` with `c' = a q^(-N) + b q^N`, `d' = -b q^N h`. This lift is an assumption of the
reading and is stated in the Lean class. N = 2 (fibre dimension); no other N is run for the
headline.

## Predictions fixed in advance
1. Control: N = 0 reproduces the raw traces to 1e-40 relative. If not, the harness is wrong and
   nothing else is reported.
2. Exponent sums: pure letters count +1/-1, averaged letters 0, colour-weighted p-n letter
   `delta/2` (weighted exponent a - b). Reported per word.
3. B_sym_exact and B_can0 columns move for every nuclide with A >= 2 (every bond letter has
   nonzero weighted exponent: pp letter sigma e=+1, nn letter sigma^-1 e=-1, pn weighted).
4. `B_3d_simplex`, the headline `m_can_3d`, does not use the word trace and does not move. If
   the code shows otherwise this is reported as a correction.
5. Decision rule, fixed now: the framed column is called an improvement on a nuclide only if its
   absolute percent mass error is smaller than the raw column's; the verdict is counted over the
   six nuclides and reported whatever the count. No tuning of N, no per-nuclide choice.

## Not claimed
No row is Derived. The reading is open (owner choice of convention, a new register row). The ring
statement (commutative ring R, q a unit) is in `QOU/Core/FramedTraceReading.lean`.
