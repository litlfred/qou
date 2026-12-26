# Preregistration: why kite-tail reconciliation fails on main (bean qou-bb0i)

Written 2026-12-19, before `probe.py` was run.

## Observation that prompted it
`computations/kite_tail_reconciliation.py` re-run on main fails 3 of its 4
assertions under both intra words (bean qou-bb0i, PR #15964). The committed
witness is dated 2026-05-09 and passed. Re-running the producer today prints
un-reduced denominators `4·u^18·(u^4+1)^2` (proton, neutron) and
`192·u^46·(u^4+1)^5` (deuteron). The committed witness shows `4·u^19·(u^2+1)^2`
and `32·u^40·(u^2+1)^5`.

## Literature and corpus (read first)
- No external literature bears on this. It is about which Markov parameter the
  code uses. The relevant sources are in the corpus:
- `hecke_symbolic.z_markov` switched from convention C (`z = √q/(q+1)`) to
  convention D (`z = q^3/(q^2+1)`) on 2026-08-09 (bean qou-wgta; owner rulings
  2026-08-09 and 2026-08-15).
- `prop:full-pole-structure-mass-trace` (`habiro-residue-sum-equivalence.md`)
  already states `D(u) = u^e (u^4+1)^{n-1}` at `z = q^3/(q^2+1)`.
- AGENTS.md: the Markov-peel deuteron denominator under D is `192·q^23·(q^2+1)^3`
  (one `(q^2+1)` per peel); convention C cannot produce it.
- With `u = √q`: convention C contributes `(q+1) = (u^2+1)`; convention D
  contributes `(q^2+1) = (u^4+1)`. The producer hardcodes
  `KITE_FACTOR = u^2 + 1`.

## Hypothesis H
The failure comes from the C → D switch of the Markov parameter. It is not caused
by the intra word, by a change in `tr_M_atomic`'s braid word, or by sympy. The
producer's `KITE_FACTOR` and the PR #545 form `2^(2A+1)·u^shift·(1+u^2)^(3A-1)`
are convention-C objects.

## Predictions (fixed before running)
P1. Evaluating the same atom words on today's main with `z` set back to
    convention C reproduces the 2026-05-09 witness denominators exactly, for
    both forms (together and cancel) and for all three atoms (p, n, d).
P2. With `z = z_D` and the kite factor read as `(u^4+1)`, the un-reduced
    kite power is `3A - 1` for all three atoms (2, 2, 5). This is the content
    block's `(u^4+1)^{n-1}`, with `n = 3A`.
P3. Under D, the u-shift and the power of 2 do not match PR #545's
    `2^(2A+1)·u^shift`. This means the PR #545 prefactor and shift are
    convention-C statements only.

## What refutes H
P1 failing (convention C on today's main does not give back the old witness)
refutes H. Something else on main moved, and the hunt continues: the atom
word, `tr_M_element`, `lift_q_to_u`.

## Arithmetic
Exact: sympy rationals in `q` and `u`. No float.

## Addendum 1 (2026-12-19, written after the first run and before the second)
First run: P2 and P3 hold. P1 holds for the proton and the neutron (convention C
on today's main reproduces the 2026-05-09 witness exactly). P1 fails for the
deuteron: under C, today's main gives `192·u^48·(u^2+1)^5`, but the witness has
`32·u^40·(u^2+1)^5`. The `(u^2+1)` powers match; the prefactor and the u-shift do
not. So C → D is the whole story at A = 1, but at A = 2 a second thing moved.

Only the deuteron's word has an interface letter. On 2026-05-09 the p-n
interface was the colour-blind `σ − (h/2)·1`. Since the 2026-06-01 owner
directive it is the colour-weighted `σ − h·(1/2 − δ/4)·1`
(`pn_convention="bring_color_weighted"`).

H2: the deuteron's remaining drift is the p-n interface letter.
P4: under convention C with `pn_convention="strict_averaged"` (colour-blind),
today's main reproduces the 2026-05-09 deuteron denominators exactly (both forms).
If P4 fails, look next at the intra ordering. The docstring of
`atom_braid_word_3A` records that absolute traces moved by 3.785× when the
ordering changed.
