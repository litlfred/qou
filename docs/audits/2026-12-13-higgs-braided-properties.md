# Higgs properties in braided monoidal terms (2026-12-13)

Thread "Settle weak carrier and EM exponent"; PR #14160; bean `qou-odi6`.

## Question

Which Higgs properties can be stated with braid relations and the R-matrix, and proved?
The owner chose the "weird duality" reading **"the Higgs is its own antiparticle"**
("B but try others", 2026-12-13 17:46Z), with the other readings as backups.

## Literature

- Peskin–Schroeder, ch. 20 (Higgs mechanism; three Goldstones eaten by W±, Z).
- Bakalov–Kirillov, *Lectures on tensor categories and modular functors*, ch. 1–2
  (duality, pivotal structure, `𝟏* ≅ 𝟏`).
- Kitaev 2006, Annals of Physics 321, 2 (topological spin `θ = e^{2πis}`).
- Jones polynomial of `4₁`: `t² − t + 1 − t⁻¹ + t⁻²` (standard; KnotInfo).

## Results (Lean, sorry-free, standard axioms only)

| Row | Statement | File |
|---|---|---|
| Singlet channel | cup–cap `e = q − σ` is mirror-fixed; `e² = [2] e` | `HiggsCupCapChannel` |
| Exchange sign | `qⁿ + q⁻ⁿ` is a polynomial in the loop value `d`, so a mirror-even coupling keeps its sign under particle ↔ antiparticle | `HiggsExchangeSign` |
| Eaten Goldstones | complement of the singlet splits into charge pieces `q², 1, q⁻²` summing to `d² − 1`; mirror swaps `±1`, fixes `0`; each is `1` at `q = 1` | `GoldstoneChargeGrading` |
| Own antiparticle (B) | charge conjugation fixes exactly charge `0`; for generic `q` the mirror fixes an adjoint piece iff its charge is `0` | `HiggsSelfConjugate` |
| Boson vs field | the field `4₁` has a mirror-invariant Jones polynomial (amphichiral); the boson word `σ⁸` is chiral for `q¹⁶ ≠ 1`, and its self-conjugate content is its bar-even part `q⁸ + q⁻⁸` | `HiggsSelfConjugate` |

## Reading B: the Higgs is its own antiparticle

Braided statement: the Higgs is the unit summand of `V ⊗ V*`, the image of the cup, and
`𝟏* ≅ 𝟏`, so its conjugate channel is itself. What is proved is the ring-level shadow:
the channel projector is mirror-fixed and the self-conjugate pieces are exactly charge 0.

What it does NOT separate: the neutral adjoint piece (read as the longitudinal Z) is also
self-conjugate. The Higgs differs from it by being the unit summand, not by self-conjugacy.

Tension found: the dictionary's boson word `σ⁸` (`T(2,8)`) is chiral, while the field `4₁`
is amphichiral. So "own antiparticle" holds for the field and for the bar-even part of the
boson word, not for the word itself. The dictionary already places H in the bar-even sector
`A₊`, consistent with this.

## Backups

- **H and B share the σ⁸ slot.** "Higgs is the highest carrier" is not forced: it is
  equivalent to the shared-slot postulate plus B sitting at the top slot, which is the
  Weinberg-angle assignment. No new Lean; the ordering is trivial once the slots are named.
- **Doublet vs singlet (1 + 3).** This is the row above on eaten Goldstones; proved as a
  grading, with the W±/Z matching an identification.

## Not shown

- The matching of channels to physical particles (longitudinal W±, Z; H as the singlet).
- That the Higgs is the highest carrier without the shared-slot postulate.
- Any statement about the Higgs mass or self-coupling λ (free).
