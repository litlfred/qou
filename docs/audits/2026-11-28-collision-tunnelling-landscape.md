# Collisions between confined states: local minima and gaps with tunnelling

Owner guidance 2026-11-28 (ledger row in `docs/coordination/owner-rulings.md`):
only endpoints of a calculation need be confined; confined states are local
minima; a collision may or may not cover the gap between two of them.

## Formal layer (Lean, sorry-free, standard axioms)

`folio/quantum-observable-universe/lean/ToricConicOpt/CollisionBarrier.lean`,
namespace `QOU.Optimization.CollisionBarrier`. Abstract: states, symmetric
moves, height `h : S → ℕ`, predicate `Confined`, collision energy `E : ℕ`.
`Allowed E a b`: both ends confined, and some path from `a` to `b` stays at
height `≤ h a + E` (interior unconstrained). Proved:

| theorem | content |
|---|---|
| `allowed_iff_gap_le` | the transition is allowed iff `E ≥ gap a b` (least sufficient energy) |
| `allowed_threshold`, `height_diff_le_gap` | `h b ≤ h a + E`: an allowed jump never ends higher than the energy brought |
| `allowed_mono` | more energy never forbids a transition |
| `allowedConf_imp_allowed` | tunnelling only lowers barriers (stepwise-confined paths are a special case) |
| `allowed_reverse` | detailed balance: `gap(a→b) − gap(b→a) = h b − h a` |
| `reach_ultrametric` | the shared ceiling is an ultrametric: minima form a disconnectivity tree |
| `allowed_iff_of_bottom`, `metastable_iff_global_min` | if unconfined states cost nothing beyond crossings (every state descends to a common bottom), all barriers vanish and the only metastable confined state is the global minimum |

Confined = `FrobeniusFeasible` (thread "Tie confinement to γγ production"),
not an idempotent or block. Conjugation by an invertible photon preserves every
χ_λ, so elastic collisions never cross a gap (thread "Prove coherent q-tower
structure survives collisions").

## Consequence

The last row is a negative: with crossing count as the height and free
passage through unconfined states there are no metastable confined states.
Unconfined interior states must cost height. The probe uses the one-parameter
family `h_μ = crossings + μ·viol`, `viol` the negative character mass (reading
3, convention D, proton pin), `μ ≥ 0` formal. `μ = ∞` is the old impassable
rule (`jostle_barrier_probe`).

## Probe results (model units, q at the proton pin)

One particle `V^k ∈ H_3`, k = 0..12, moves k ± 1. Confined exactly at k ≡ 0 mod 3
(viol = 1.044, 0.911, 0, 1.171, 0.772, 0, 1.291, 0.630, 0, …).
`V^{3j+3}` is metastable iff `μ > min(2/v_{3j+2}, 4/v_{3j+1})`: V³ from μ ≈ 2.20,
V⁶ from ≈ 2.59, V⁹ from ≈ 3.18. Gaps at μ = 3.25: vacuum → V³ 6.96, V³ → vacuum 0.96,
V³ → V⁶ 6.51, V⁶ → V³ 0.51. Up-gaps are ≈ 6 (one V³ quantum of crossings) plus the
down-gap, as `allowed_reverse` requires.

Three-particle open chain (k_i ∈ 1..6, m_b ∈ 1..3, 1944 states): μ = 0 leaves only
the mirror pair (3,3,3;1,2)/(3,3,3;2,1), cost 30, and they interconvert at zero
gap. μ ≥ 3.5 recovers all 16 metastable states of the μ = ∞ rule, with finite
gaps ≈ 6.2–7.2 per extra V³ and ≈ 12.2–12.7 for two. The mirror gap is
`max(0, 0.0895 μ − 4)` capped at 4: the isomers tunnel through (3,3,3;1,1)
(viol 0.0895, cost 26) unless μ > 44.7, and the old barrier 4 holds only above μ ≈ 89.

## Open

μ is a free formal parameter; nothing here derives it. Candidates: the LP
dual of the reading-3 constraint (`lagr_barrier_probe`), or the
exceptional-divisor kernel normalisation (`EDMultiplier.lean`, itself a
choice). No momentum (conserved grading) is used: every move here has exponent
sum 0, so writhe gives no selection rule. The exceptional-divisor "reflow"
(`approach-to-exceptional-divisor.md`, three moments) names the SDP as a
thimble flow of a potential that the corpus never defines; this file does not
define it either.
