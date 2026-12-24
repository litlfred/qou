# Q_β ε (y₃): the λ↔λ′ symmetric Markov trace gives ε = 0

2026-12-04. Beans `qou-8t9i`, `qou-99qc`; issue #10846. Follows the Michel-theorem idea of
PR #11197 (Bring/SU(2) thread). Preregistration (written before computing):
`/mnt/project-files/y3-symmetric-point/preregistration.md`, predictions P1–P4. All four held.

## Literature first
- The map `# : σ ↦ −σ⁻¹` is an automorphism of `H_n(q)` in the normalisation
  `σ² = (q−q⁻¹)σ + 1` (Goldman–Iwahori; Kazhdan–Lusztig 1979 use it to define the
  KL involution). It sends `χ_λ` to `χ_λ′`.
- In knot terms it is the transposition symmetry λ ↔ λᵀ of coloured HOMFLY
  (Gukov–Stošić, arXiv:1304.3481 §3, held in `library/arxiv-1304.3481v1`).
- Michel (1971): an isolated point of maximal stabilizer is critical for every invariant function.
- Corpus grep: no prior probe or Lean declaration of the Markov fixed point `z = (q−q⁻¹)/2`
  (the `z_sym` symbols in `qbeta_decay_sdp_solver.py` are symbolic `z_D`, a different object).

## Result
| | statement | where |
|---|---|---|
| P1 | `#` maps the Markov trace at `z` to the Markov trace at `(q−q⁻¹) − z`; unique fixed point `z* = (q²−1)/(2q)` | Lean `markov_swap`, `markov_symmetric_iff`; probe |
| P2 | `τ(J) = y₃ − y₁₁₁` is odd under `#`, so `τ(J)(z*) = 0`, hence `ε(Δ_S) = 0` and Q_β = 0 (−100 %) | Lean `symmetric_tauJ_zero`, `tauJ_swap_odd`; probe |
| P3 | `z*` is a positive trace for every `q > 0`: `y₃ = y₁₁₁ = (q⁴+1)/(4(q⁴+q²+1))`, `y₂₁ = (q²+1)²/(4(q⁴+q²+1))` | Lean `symmetric_weights`, `symmetric_positive` |
| P4 | `z*` is never convention D (`y₁₁₁ ≠ 0`); no Markov trace has `y₃ = y₁₁₁ = 0` | Lean `symmetric_not_conventionD`; probe |

At the proton pin: `z* = 0.10453014939782`, `z_D = 0.612688037146465`,
`y₃ = y₁₁₁ = 0.167863294657294`, `y₂₁ = 0.332136705342706`.

Michel's theorem is satisfied in the expected way: `τ(J)²` is `#`-invariant and critical at `z*`,
but the critical point is its **minimum, zero**. The most symmetric trace is the one that sees no
chirality at all, which is the opposite of what the Q_β ε term needs (`τ(J) ≈ 0.889` / `0.880`).

The coordinator's anticipated degenerate point (convention D plus the symmetry, pure `χ₍₂,₁₎`) is
not a Markov trace for any `q > 0` (P4); as a non-Markov trace it also has `τ(J) = 0`.

## Labels
- Derived: P1–P4 (sorry-free Lean, generic ring for P1–P2 and the weights, ordered field for positivity).
- Reading: none adopted. The symmetric point is **not** proposed for any row; it gives zero.
- Scope (a): a negative about this one point and this symmetry. It does not touch non-Markov
  functionals or the routes still open in `qou-8t9i`.

## Positivity cone (note from the Bring/SU(2) thread)
The positivity used here and in `QBetaChiralityMarkovGap.lean` is `y_λ ≥ 0` at real `q > 0`, the
self-adjoint (`σ* = σ`, Wenzl) cone. The unitary cone (`σ* = σ⁻¹`, `|q| = 1`) is not tested here.
The vanishing `τ(J)(z*) = 0` does not use positivity at all, so it holds on either cone wherever
`#` is defined.

## Files
- Lean: `folio/quantum-observable-universe/lean/QOU/Confinement/QBetaChiralitySymmetricPoint.lean` — lean-direct (`-DautoImplicit=false -s 65536`) exit 0, no warnings; `#print axioms` on all five theorems: propext, Classical.choice, Quot.sound only (no sorryAx)
- Probe: `computations/qbeta/qbeta_y3_symmetric_point_probe.py` (11/11; writes no witness)

## Part 2: a derived input that breaks λ↔λ′ (owner chose "search for a chiral input", 07:23Z)

Preregistration 2 (written before the probe): `/mnt/project-files/y3-symmetric-point/preregistration-chiral-input.md`.

Literature and corpus: in a ribbon category handedness enters only through the twist θ_λ
(Reshetikhin–Turaev); the corpus agrees (chiral-holonomy audit, PRs 10967/10992: planar q-6j is
mirror-invariant). The content κ_λ is odd under transposition, so weights carrying q^κ break the symmetry.
On H₃ the full twist Δ² = (σ₁σ₂)³ is central and acts by q^{2κ_λ} = (q⁶, 1, q⁻⁶).

| candidate | τ(J) at proton pin | Q_β (order-zero E₀ / tower E₀) |
|---|---|---|
| needed | 0.8891 / 0.8804 | 0 % |
| C1 Molien trace, y_λ = q^{−κ}dim_q(λ)/[3]! | −0.1040 = (q⁻³−q³)/([2][3]) | −111.7 % / −111.8 % |
| C1 mirror (q^{+κ}) | +0.1040 | −88.3 % / −88.2 % |
| C2 convention D × one full twist | 0.6565 = (q⁴+1)q⁶/((q⁴+1)q⁶+2q²) | −26.2 % / −25.4 % |
| reference: convention D | 0.5054 | −43.2 % / −42.6 % |

Both preregistered candidates miss, as predicted (probe `qbeta_y3_chiral_input_probe.py`, 7/7, exact sympy
plus mpmath 40 dps). Scope (a).

**Diagnostic only, not admissible.** Taking the twist power m as free, τ(J) rises through 0.656 (m=1),
0.781 (m=2), 0.870 (m=3, −2.2 %), 0.926 (m=4, +4.1 %); the exact hit is m = 3.291, not an integer.
Before preregistering I had estimated m ≈ 3.3 by hand; that is disclosed in the preregistration. m = 3 is
**not** proposed: nothing derived fixes the number of full twists, and choosing it because it lands near the
target is selection against the target. Recorded so no later agent "discovers" m = 3 and wires it.

What would make the twist route a derivation: a reason, from the decay construction itself, for the
framing of the decay channel (a definite number of full twists). None is on record. Lean: none added in
part 2 (the two closed forms are one-line algebra, checked exactly in sympy).
