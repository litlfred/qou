# Pre-registration: row sums of the q-Schulten–Gordon recursion (audit gap 3, bean qou-q6j5)

Written 2026-12-31 before the first run. Session https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo.
Source of the question: `docs/audits/2026-12-17-sixj-askey-vs-spectral-duality-connection.md`, connection 3.

## Objects (from `QOU/MassTheory/RacahSchultenGordon.lean`, proved recursion `qSchultenGordon_ring`)

`coefUp(j) v(j+1) + midP(j; j₄) v(j) + coefDn(j) v(j−1) = 0`, with, for labels j, j₂, j₃, j₄, j₅, j₆ ∈ ℕ,

- `W(j) = [2j][2j+1][2j+2]`, `E(j₄) = [j₄+j₃+j₅+1][j₃+j₅−j₄]`,
- `t2(j) = [2j][j₂+j₃−j][j₂+j−j₃+1][j₆+j₅−j][j₆+j−j₅+1]`,
- `t3(j) = [2j+2][j₂+j+j₃+1][j₃+j−j₂][j₆+j₅+j+1][j₅+j−j₆]`,
- `midP = W·E − t2 − t3`, `coefUp = [2j]·upF(j,j₂,j₃)·upF(j,j₅,j₆)`, `coefDn = [2j+2]·dnF(j,j₂,j₃)·dnF(j,j₅,j₆)`.

Only `E` depends on `j₄`. `[n]` is the quantum integer in the loop variable δ: `[0] = 0`, `[1] = 1`,
`[n+2] = δ[n+1] − [n]` (`qintB_eq_qInt`).

## Hypothesis H (the audit's sentence made exact, in the Racah gauge)

Put `ρ(j) = coefUp(j) + coefDn(j) − t2(j) − t3(j)`. H: for fixed (j₂, j₃, j₅, j₆) there is κ, independent of j,
with `ρ(j) = κ · W(j)` for every admissible j ≥ 1 (admissible: `Tri j j₂ j₃` and `Tri j j₅ j₆`). Equivalently
the row sum is `coefUp + midP + coefDn = W(j)·(E(j₄) + κ)`: the recursion is a path-graph Laplacian (zero row
sums) plus (eigenvalue − constant) × weight, with the constant vector in the kernel at `E(j₄) = −κ`.

## Test, fixed now

Exact integer arithmetic at δ = 3, 5, 7. All (j₂, j₃, j₅, j₆) with entries in 0..6; for each, all pairs j, j′ of
admissible values ≥ 1: `ρ(j)·W(j′) = ρ(j′)·W(j)`. Tuples with fewer than two admissible j are skipped and
counted. PASS iff no pair fails at any δ. Natural-number subtraction as in the Lean (truncated), which is exact
on admissible labels.

If H fails: reported as a negative result, with the count and the smallest failing case. No other gauge or
normalisation is tried in this run; a further variant needs a new entry here first. No measured value, no
fitting, no floating point.

## Literature

Taylor, Woodward, "6j symbols for U_q(sl₂) and non-Euclidean tetrahedra", Selecta Math. 11 (2005), Prop. 4.1.1
(the recursion). Schulten, Gordon, J. Math. Phys. 16 (1975) (classical three-term recursion and its reading as a
second-order difference operator). Koekoek, Lesky, Swarttouw (2010), §14.2 (q-Racah difference equation, whose
standard form `B(x)(y(x+1) − y(x)) + D(x)(y(x−1) − y(x))` has zero row sums up to the eigenvalue term). The last
item is the reason to expect H in SOME gauge; whether the Racah-sum gauge of the Lean is that gauge is what is
tested.

## Result (2026-12-31, `sg_row_sum_probe.out.txt`)

H FAILS. At δ = 3, 5 and 7: 1156 label tuples with at least two admissible j (1245 skipped), 10311 pairs, and
every pair fails; the smallest failing case is (j₂, j₃, j₅, j₆) = (1, 1, 1, 1), j = 1, j′ = 2. So in the
Racah-sum gauge of the Lean the row sum `coefUp + midP + coefDn` is not `W(j)` times a function of `j₄` alone:
the recursion is not "Laplacian plus (eigenvalue − constant) × weight" in that gauge.

Instrument control, added after the first run and not part of H: the transcribed `coefUp`, `midP`, `coefDn`
satisfy the proved recursion with the Racah column on 2891 label tuples (entries 0..4) at δ = 3 and 5, zero
failures. The first run (before the control was added) gave the same H lines.

Not tested: any other gauge (the unitary one needs square roots; the q-Racah polynomial gauge of
Koekoek–Lesky–Swarttouw §14.2, where zero row sums hold by construction for the difference equation in the
polynomial variable). A statement in one of those gauges needs its own entry here first.
