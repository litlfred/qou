# The tau mass rule: equipartition is independent, and no rational mass rule gives it (2026-12-23)

Scope: premise K-b of the `m_tau_over_m_e` row. It is the last premise of that row in
`docs/audits/2026-12-13-muon-and-koide-premises-definition-or-choice.md`. No number and no status label
changes. No measured value is used.

## Statement

Let `u = (u_e, u_μ, u_τ)` with `u_ℓ² = m_ℓ`, `u_ℓ ≥ 0`, `u ≠ 0`, and `S = u_e + u_μ + u_τ`. Let `P₁` be the
projection to the span of `(1,1,1)` and `P_std = 1 − P₁`.

> **K-b.** `‖P₁u‖² = ‖P_std u‖²`. Equivalently `3‖u‖² = 2S²`, or
> `m_e + m_μ + m_τ = 4(u_e u_μ + u_μ u_τ + u_τ u_e)`.

This is Koide's relation (1983), in Foot's form (1994).

## Literature and corpus

- Koide, Phys. Rev. D 28 (1983) 252; Foot, hep-ph/9402242; Koide, *Challenge to the mystery of the charged
  lepton mass formula*, hep-ph/0506247; Sumino 2009 (a family gauge symmetry). None derives K-b from a trace.
  A web search on 2026-12-23 found no statement that K-b excludes rational mass ratios. One search does not
  establish that it is new.
- Already in Lean: K-b ⇔ `Q = 2/3` (`KoideSingletDoubletEquipartition`), ⇔ equal sector weights
  (`KoideCentralBalance`), ⇔ maximal entropy (`KoideCentralEntropy`); the trace weights are equal
  (`OpenStrandTraceUniqueness`). `KoideFibreGenerationWeight` and `LeptonTwoRuleReading` assume K-b.

## Results (Lean, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`)

`QOU/MassTheory/LeptonEquipartitionIndependence.lean` and
`QOU/Transcendental/MassTheory/LeptonEquipartitionIndependenceReal.lean`:

1. `tau_unique`: for `0 ≤ u_e ≤ u_μ`, at most one `u_τ > u_μ` satisfies K-b.
2. `premises_leave_tau_free`: the other premises of `LeptonTwoRuleReading` (the volume rule for the muon and
   three unit conditions) do not constrain `u_τ`, except that the sum of the roots is a unit.
3. `balance_independent`, `balance_independent_real`: over ℝ, take any `q` with `ħ_q ≠ 0`, any `v > ħ_q²` and
   any `u_e > 0`, and let the volume rule give `u_μ`. Then every `u_τ > u_μ` satisfies all premises except K-b, and
   exactly one of them, `2(u_e + u_μ) + √(3(u_e² + 4u_e u_μ + u_μ²))`, satisfies K-b. **So K-b is independent of the
   other premises of the reading.**

`QOU/MassTheory/Backing/KoideRationalNoGo.lean`:

4. `koide_masses_not_integer`: no nonzero integer masses satisfy K-b, whatever the signs of the roots. The same
   holds for rational masses, by clearing denominators.
5. `koide_masses_not_rational`: the same for masses in any ring `A` in which `a² + b² = 3c²` has only the zero
   solution, up to one common positive factor. `NoThree.polynomial` passes the property from `A` to `A[X]`, so
   `ℤ[v][q]` has it.
6. `muon_rule_and_koide_tau_not_rational`: suppose `q` and `v` satisfy no polynomial relation over ℤ, and
   `m_μ/m_e = v/ħ_q²`. Then under K-b, `m_τ/m_e` is not a quotient of integer polynomials in `q` and `v`.
7. `own_trace_forces_massless`: the trace on the three-dimensional generation space gives the doublet twice the
   singlet weight. For `u ≥ 0` that makes two of the masses zero. Equal weights come only from the
   eight-dimensional `V^{⊗3}`, which is not the space `u` lives in.

**Why 5 holds.** With `T = Σm`, K-b reads `T = 4(xy + yz + zx)`. Since `(xy)(yz) = y²·xz`, squaring
`T − 4xz = 4(xy + yz)` leaves an equation that is linear in `xz`, with the coefficient `8(4y² + T) > 0`. So
every product of two roots is a rational expression in the masses. Then `(x², xy, xz)` is a zero of Koide's
quadratic form with rational entries. That form reduces to `a² + b² = 3c²`, which has none but zero (descent at 3,
then at `q = 0`, `v = 0`).

## What this rules out, and what it does not

- **Ruled out:** deriving K-b from mass rules in which every mass ratio is a rational expression in `q` and the
  volume. This covers traces with values in `ℤ[q, q⁻¹]`, quantum integers, and the muon's volume rule. An
  identity in `q` and `v` cannot give K-b there.
- **Not ruled out:** K-b at one special `q` that satisfies a polynomial relation over ℤ, alone or with the volume.
  Whether q₀ does is not known, and nothing in the paper supplies such a relation.
- **Not ruled out:** a rule that brings in a square root, as the resolvent does
  (`u_τ = 2(u_e + u_μ) + √(3(u_e² + 4u_e u_μ + u_μ²))`).
- **Scope of independence:** result 3 concerns the premises bundled in `LeptonTwoRuleReading`. It is not a model
  of every definition in the paper. In the blocks read for this note, no other premise mentions the tau's root
  mass, but that is a reading, not a theorem.

## What is missing

One premise that puts the lepton root-mass vector at equal weight on the two sectors. By 5 and 6 it must be
irrational in `q` and the volume, so it has to be a condition on the vector `u` (an extremum or a state on the sector
centre), not a further mass formula of the present kind. By 7 it must also say why `u` is weighed by the trace of
`V^{⊗3}`. Maximal entropy is such a condition, but it is equivalent to K-b, so assuming it derives nothing.

## The conjecture block (`conj:lepton-equipartition`, owner card 2026-12-23)

> **Conjecture (lepton equipartition).** The charged-lepton root-mass vector `u = (√m_e, √m_μ, √m_τ)` has equal
> norm in the singlet and the doublet of the three-generation space: `‖P₁u‖² = ‖P_std u‖²`.
>
> *Remark.* The conjecture is independent of the volume rule for the muon. Together with that rule and
> `m_τ > m_μ` it fixes `m_τ/m_e`, and that ratio is not a rational expression in `q` and the volume when these are
> algebraically independent.

Lean carrier: `KoideBalance` in `LeptonEquipartitionIndependence.lean`.
