# Preregistration: the open-shell Wigner premise for heavy-nuclei binding

Owner card 2026-12-26 22:07Z, "Both, Wigner first" (owner-rulings row of that date). Bean qou-k0za.
Written and pushed before the script exists.

## Literature and corpus
- Satuła, Dean, Gary, Mizutori, Nazarewicz, Phys. Lett. B 407 (1997) 103 (nucl-th/9702054): the Wigner energy comes
  from T = 0 neutron–proton pairs, largely in identical orbitals.
- Chamel, Goriely, Pearson (arXiv 0911.3346, eq. 13): the range of the term is fitted, not derived.
- Corpus: `QOU/Nuclear/WignerRangeFromPairStrength.lean` (PR 19751, merged 2026-12-26). Each orbital holds two protons
  and two neutrons, and orbital i gives `4 v_i` once it is full of both kinds. The range of the term is the width of
  the active orbitals. Which orbitals are active is the open input.
- Production's heavy residual (`heavy_overbinding_macroscopic`, T9): a missing binding-reducing term of about
  `+11.9 ± 1.7 · |N − Z| / A` MeV, plus a much larger bulk and Coulomb part.

## The premise (owner-chosen, a Reading)
Closed shells are inert. For a nucleus of mass A, the N = Z Fermi level sits at orbital `m = A/4`. Let M be the
largest magic number (2, 8, 20, 28, 50, 82, 126, 184) with `M ≤ A/2`. The active orbitals are `M/2 ≤ i < m`.
With one strength v, the Wigner binding is `E_W = 4 v · c`, where `c = clamp(min(Z, N)/2 − M/2, 0, m − M/2)` counts
the active orbitals that are full of both kinds.

## Tests
- **S (no scale).** For every AME nucleus, compute c. Count the nuclei with A > 150 that have c > 0.
- **R (scale-free shape).** Over 57 ≤ A ≤ 150, the Spearman correlation between c and production's dB (pred − AME).
  A missing attraction means dB *falls* as c grows, so the predicted sign is negative.
- **V (one candidate scale, a Reading, not derived).** v₀ = b_pair − b_like = 0.48277 MeV, the excess of an unlike
  contact over a like contact in production. Add `E_W` to B_pred and report the median |dB|/B and the signed median dB
  per band. Nothing else changes and nothing is refitted.

## Predictions
- **P1.** Fewer than 10 % of the AME nuclei with A > 150 have c > 0, so the premise **cannot** supply T9's heavy
  `|N − Z|/A` slope. This follows from the shell arithmetic (heavy Z lies below the last magic number under A/2), and I
  expect it to hold.
- **P2.** The Spearman correlation R is negative and below −0.1.
- **P3.** Arm V changes the A > 150 signed median dB by less than 0.5 MeV.
- **P4.** Arm V does not lower the all-nuclei median |dB|/B by more than 0.02 percentage points.

## Reading rule
If P1 holds, the open-shell Wigner term is a scope (a) negative for the heavy overbinding: it can act only near
N = Z, below A ≈ 150. Any light or medium gain from arm V is reported but not wired. Wiring would need a Lean
conjecture class for the open-shell premise and an owner tap, and it would be a Conditional row only.
