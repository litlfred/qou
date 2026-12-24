# Reading 3 caps binding at every word length (qou-brng)

Owner card (2026-12-05, "Bound via reading 3 itself", recommended option under the standing rule): find an upper bound on
the binding readout `−ln r / ln 2` (r = τ(xK)/τ(x), proton pin q0) that follows from reading 3 alone, so it holds for
every word length. Background: merges do not cap binding at q0 (PR 11710).

## Result

Human statement. Let `x` be the γγ nucleus (V(0)³ on each of A nucleons, n = 3A strands) and `K` any bond word in the
letters `V(s) = σ_s σ_{s+1}⁻¹`. If `xK` passes reading 3 at the top level (every two-row character `χ_λ(xK) ≥ 0`), then

    −ln r / ln 2  ≤  A·log₂(τ₃(V³)·[2]³) − log₂[3A + 1].

Proof. The trace is `Σ_λ y_λ χ_λ` with `y_λ = [λ₁ − λ₂ + 1]/[2]ⁿ ≥ 0`. On the one-dimensional block `λ = (n)` every
`σ` acts by `q`, so every bond letter acts by 1 and `χ_(n)(xK) = 1`. All other terms are ≥ 0, so
`τ(xK) ≥ y_(n) = [n+1]/[2]ⁿ`; and `τ(x) = τ₃(V³)^A` since the trace is multiplicative over disjoint nucleons.
Lean (sorry-free): `QOU/Nuclear/ReadingThreeTraceFloor.lean` — `weight_le_trace`, `weight_le_ref_mul_ratio`,
`bond_letter_scalar`, `bond_word_scalar` (the order-algebra steps; the Hecke trivial block and the trace formula are the
standard inputs, checked numerically).

At q0 (τ₃(V³) = 0.99856…): ceiling 3.112 (A = 2), 5.492 (A = 3), 7.970 (A = 4), 10.493 (A = 5), 13.038 (A = 6) bits.
As q → 1 it becomes `n − log₂(n+1)`, the classical reading-3 merge cap of PR 9590.

## Checks (`computations/probes/reading_three_trace_floor`)

* F1: `χ_(n)(xK) = 1` on sample bond words at A = 2, 3, 4 (7.8e−40).
* F2: `τ(x) = τ₃(V³)^A` at A = 2, 3, 4 (9.2e−41).
* F3: all 509 known passers with a computed readout (corpus witnesses A = 2, 3; core-extension passers A = 4) lie below.
* Best readouts found by annealing (PR 11710): 2.96 (A = 2, ceiling 3.11), 4.99 (A = 3, ceiling 5.49), 7.07 (A = 4,
  ceiling 7.97). The A = 2 gap is 0.15 bits.

Open: whether the ceiling is the supremum. It would be approached by words whose non-trivial characters all tend to 0
while staying ≥ 0, i.e. `xK` tending to a multiple of the q-symmetriser.

## Literature

* Two-row Markov trace weights and Schur–Weyl duality: V. F. R. Jones, Ann. of Math. 126 (1987) 335–388;
  M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
* The trivial (q-symmetric) Hecke character T_s ↦ q: Dipper–James, Proc. LMS 52 (1986) 20–52.
* Classical reading-3 merge cap n − ⌈log₂(n+1)⌉: PR 9590; strand routing merges: PRs 11330, 11358, 11694.

Nothing fitted; AME not read.
