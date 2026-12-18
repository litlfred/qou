# Preregistration: a proof attempt for C3, the nucleon mass-split scale (2026-12-14)

Bean `qou-tcnr` ("Settle conj:decay-energy-scale"). Coordinator instruction (project thread "Prove the decay energy scale for n–p", owner "Work all open gaps"): stop the remainder sweeps and try to prove C3 itself.
Committed and pushed before any number is computed or any Lean is written. Nothing is wired; no scored row moves; no content block changes.
Measured values enter no step. CODATA `m_n − m_p` is not used at all in this attempt (the remainder is not the subject).

## The statement

`conj:decay-energy-scale` (reading R2, covariant unit, owner rulings 2026-12-07 17:10Z, 20:15Z, 21:02Z):

    m_n − m_p = |ε| · Λ,   Λ = m_e · [2]² / m_rw · T,

with `ε = ε̂_udd(V³) − ε̂_uud(V³)` the per-state sector-mass difference (N33, per-state ruling 2026-12-05),
`m_rw = [2] q⁻² (q − q⁻¹)` the electron's rewrite channel (T12b of `2026-12-04-e0-pole-in-decay.md`),
`[2]²` the per-state electron count (K2) and `T = 1/(1 − ħ_q²)` the tower.
Lean carrier `QOU.Nuclear.SplitScale.NucleonSplitScale` (a class with no instance).

## What a proof needs

The left side is a difference of physical masses; the right side is a ring element times `m_e`.
The corpus links the two only through the comparison step of `def:mass-identity` and premise H
(owner 2026-12-07: a ratio of physical masses is a ratio of class masses, degree 0). So a proof is a
derivation of the dimensionless identity

    (m_n − m_p)/m_e = T · [2] q² · (t/3),   t = tr V³ on one nucleon weight space,

from definitions and adopted premises only.

## Steps and predictions (fixed list; no additions after any number)

| id | step | prediction | scope if it holds |
|---|---|---|---|
| P1 | **Reduction (Lean, ring-first).** With class masses `𝔪_n, 𝔪_p, 𝔪_e` and premise H (`Δ_np/m_e = (𝔪_n − 𝔪_p)/𝔪_e` for one normalisation κ of all class masses), C3 holds iff (N) `𝔪_n − 𝔪_p = κ·T·ε` and (E) `𝔪_e = κ·m_rw/[2]²`, given the other. κ cancels (degree 0). | holds (algebra) | (b): C3 is exactly N ∧ E under H |
| P2 | **Channel identity (exact, sympy + Lean).** `ε = −(q − q⁻¹)·t/3` and `m_rw = (q − q⁻¹)·[2]/q²`, so the cell is the ratio of the two `h`-coefficients and `h = q − q⁻¹` cancels identically. | holds | (b) for the identity; it says what E selects, not that E is true |
| P3 | **Is N a consequence of the production mass?** The production nucleon mass (`m_p/m_e = 2(Vol/ℏ_q²)F_Bor − 12`, `F_Bor` from `tr_M(β_Bor)`, `β_Bor = V³`) is a whole-space Markov trace, i.e. the sum of the four sector shares. Evaluate the same production functional on the proton and neutron labels. | the production functional is isospin-blind: it gives `𝔪_n − 𝔪_p = 0` identically, so N does not follow from it; N needs the per-state sector mass to be (part of) the nucleon's own mass, which is a second definition of mass with no bridge to the production identity (gap 2) | (b) negative: N is a premise, not a consequence |
| P4 | **Is E a consequence of H?** Under H applied literally, the electron's class mass is its whole class mass `[4]/q³` (`= m_rw + m_free`, T12b). | literal H gives `(m_n − m_p)/m_e → 0` at `q = 1` (V2 of `2026-12-07-np-u1-unit-covariance.md`), so E (rewrite channel only, per state) is not H; it is a further reading (K2 and the choice of channel) | (b) negative: E is a premise, not a consequence |
| P5 | **Uniqueness of the channel among the corpus channels.** Among the electron denominators `{[4]/q³, m_rw, m_free}` (each divided by any bar-invariant count `c(q)` with `c(1) ≠ 0`), only `m_rw` gives a finite nonzero classical value of the cell. | holds (order of the zero at `q = 1`: `m_rw` has a simple zero, the others none) | (b) within this finite list only; not a uniqueness over all functionals |

## What would count as a proof

C3 is proved if P3 or P4 comes out the other way, i.e. if N or E follows from `def:mass-identity`,
`def:sector-labelled-mass` and the adopted premises with no new reading. Expected outcome: **not proved**.
C3 reduces exactly to two smaller premises, N (the per-state sector difference, with one tower, is the
nucleon mass difference) and E (the electron's comparison mass is its per-state rewrite channel), and
each is a reading the owner has ruled on but which no definition supplies.

## Rules

No fitting; no target enters any step; nothing is selected by residual. Lean, if written:
`QOU/Nuclear/NPSplitScaleReduction.lean`, ring-first, no fractions, no `sorry`, measured values absent.
