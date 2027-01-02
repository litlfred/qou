# Four nuclear choices are free, separately and together (2027-01-01)

**Scope:** (b), relative to the premises listed. **Lean:** [`QOU/Nuclear/PairingChoicesIndependent.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/PairingChoicesIndependent.lean)
(no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`). No number, label or page changes, and no measured value is used.

## Question

The accuracy rows of the nuclear calculation rest on choices of the model. Can the pairing strength, the pairing window,
the spacing of the Pauli ladder or the like-pair bonus be derived from what the paper already states, or from one another?

## Answer: no

| Choice | Value used | What is proved |
|---|---|---|
| Pairing strength, the 3 in `gap = 3w/√A` | 3 | The three Lipkin–Nogami premises hold for every factor `κ > 0` (`premises_exist`). |
| Pairing window | 10 doublets each side | They hold for every non-empty window, and a wider window needs a strictly smaller strength (`window_matters`). So windows are different models, not different descriptions of one. |
| Pauli ladder spacing | Fermi gas at the density of the bond network | Every Fermi energy occurs (`fermiSpacing_exists`, 2026-12-23). |
| Like-pair bonus `P` | `−U₁ ln μ₊(q₀)` | Every `P` occurs (`pairBonus_exists`), and one odd-odd decay step reads it off (`pairBonus_unique`). |

`choices_jointly_free` puts them together: every combination of the four values has a model. Fixing three does not fix the fourth.

## What it does not say

- It is relative to these premises. A new premise that ties one of the numbers to `q` is not excluded.
- The `√A` in the gap law is part of the premise; only its factor is varied here.
- The factor `w` itself is derived elsewhere; the theorem varies what multiplies it.

## What a derivation would need

- **Strength.** One nucleon per site gives pairing strength zero (`2026-12-23-packed-network-asymmetry-pairing.md`). So it needs a premise
  that nucleons spread over several sites, with the size of the hop.
- **Window.** A pairing energy that converges as the window grows. The five stages recorded with `DeformedLevelPairingShell` found none.
- **Spacing.** The number of sites for each nucleon, or a level gap that does not come from motion (`2026-12-28-ladder-spacing-derivation-criterion.md`).
- **Bonus.** A reason that a completed like pair is one triplet interface at the scale `U₁`.

## Literature

The gap `GΩ/2` of one degenerate level, for every strength `G`, is classical (Racah 1943; Kerman 1961), and is `prop:quasi-spin-pairing-gap` here. That
the strength must be readjusted when the window changes is standard for a contact pairing force; `window_matters` is that statement for
the premises used here. The search was limited to the sources already cited in the corpus audits named above.
