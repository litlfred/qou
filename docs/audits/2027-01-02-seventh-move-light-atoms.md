# The seventh move: derived light-atom normal forms

Draft, 2027-01-02. Nothing is merged before the owner has seen it.

## What moves

The section "Derived Light-Atom Normal Forms" of *Nuclear Interactions and Binding* is dissolved. It has nine pages with tables and opening. I read all of them in full.

| Page | Where it goes | Why |
|---|---|---|
| `rem:helium-hopf-diagram` | *Molecular Construction from Nucleon Braids*, directly before the computed energy of helium; shortened | it is about electrons, not about nuclei; the page on noble gases uses it |
| `ex:hydrogen-derived-nf` with two tables | Recycle Bin | see below. The weights of the trace, the one formula another page linked to, stand in `prop:h3-markov-wenzl-weights` |
| `ex:helium4-derived-nf`, `ex:li6-derived-nf` with its table, `ex:o16-derived-nf` | Recycle Bin | no result uses them; see below |
| section opening | Recycle Bin | |

The old texts are in the Recycle Bin, `retired-blocks/2027-01-02-derived-light-atoms`. The cut follows the accepted plan; the plan did not name a new place for the helium page.

## What was wrong or unclear

1. **Proton and electron on the same strands.** The hydrogen page multiplies the proton, one crossing and the electron in $H_3(q)$. Proton and electron have three strands each, so hydrogen has six. The product puts both on the same three strands. I repeated the multiplication from the printed proton: the printed numbers are right as arithmetic, but they belong to a word on three strands, not to the atom. The normal forms of helium-4 and lithium-6 are also given in $H_3(q)$.
2. **The crossing rule.** Protons and neutrons cross by the rule made for up and down quarks. This is an assumption that the pages do not name.
3. **Helium's closed shell.** The old page said that the links of a third electron cost more energy than they bring. Nothing computes this. The page now says so.
4. **Oxygen-16** had no computed result, only an expected sequence.

## What stays open

The oxygen page applied one conjecture to oxygen-16: among nuclei of the same mass number, the stable one has the smallest sum of negative coefficients. The conjecture stays in the nuclear chapter as `rem:periodic-table-demand`.

## What changes elsewhere

- `rem:confinement-operator-selection-interpretation` links to the weights in the Geometry volume.
- The openings of the nuclear chapter and of the section on electron shells are adapted.
- The annex on notation loses two links to the lithium and oxygen pages.

## Lean

None of the nine pages has a Lean file.

## Before it can merge

- The owner's yes to this cut.
- A fresh reading of the helium page and of the changed sentences.
