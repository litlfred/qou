# The antiparticle is the dual process; N32 becomes a convention (2026-12-29)

## Question

Axiom W0 of a quantum observable universe says that an antiparticle is the dual X^∨ and keeps the time of its particle, T_{X^∨} = (T_X)^∨. Since 2026-12-07 `def:antiparticle` was the CP image: the mirror word with dual weights. The mirror inverts the time at the same q, so the two did not agree, and row N32 bridged them by choosing to read the CP image at 1/q.

## Result

| Statement | Where | Lean |
|---|---|---|
| The loop of a process and the loop of its dual are equal, with one turn of time included | any braided category with a time, dual keeping time | `MathlibExt.DualTrace.loop_dualMap` |
| If one turn is the scalar s, one turn of the antiparticle is s, not 1/s | same, linear | `MathlibExt.DualTrace.scalar_time` |
| Reversing all crossings turns the time T into the time T⁻¹, and the mirror picture read there is the original | same | `MathlibExt.DualTrace.reversedTime`, `mirror_crossing`, `mirror_time` |
| The dual word on dual weights has its particle's mass at the same q | three strands, any commutative ring, q a unit | `QOU.StandardModel.AntiparticleDual.massDual_eq` |
| The CP image read at 1/q has the same mass | same | `QOU.StandardModel.AntiparticleDual.massDual_eq_mirror_at_inverse` |

So the reading at 1/q is a consequence and not a choice. The first three statements need no transcription. The last two need a q and are made for the transcribed three-strand representation.

## What stays of N32

The name q of one of the two roots of x² − δx + 1. Rows N5, F10, F32 and the derivation of the bar split in N12 use it. It is listed as a convention, like N37 and N45, and is not counted. That the normaliser of row F32 and the Planck constant are read at the same root is an assumption of F32 and not part of the convention. That the words are the positive ones when q > 1 comes from N26 and the calibration. The count goes from 17 to 16. The ratchet's list of active IDs does not change, because conventions stay in it.

## Uses of the antineutrino's framing −1

| Place | Uses −1 how | Action |
|---|---|---|
| `def:antineutrino-knot`, `def:neutrino-knot`, `def:particle-knot-notation` | as the word of the picture | wording |
| `QOU.StandardModel.ChiralFermionBraidWords`, lepton number as the sign of the writhe | on the picture words; the page already refutes this candidate | none |
| `QOU.Nuclear.NeutronAntineutrinoFraming` (β⁻ factor) | at q itself, in a reading that pass 12 of the neutron audit replaced; no page cites it | none |
| clause 1 of `ident:bring-a4-seesaw-pmns-weinberg-lock` | at q itself: the full twist carries σ₁⁻¹ to σ₁ | states the extra assumption (owner card 15:03:15Z) |

## Not shown

The mass equality is proved for three-strand words with every strand the weak fundamental. For other labels the general theorem applies once the word is read as a process in the category; that translation is not formalised.

## N71 and stale text

The weight of the flavour module is f = Q − B/2 with Q = T₃ + Y, so it is not chosen. The dependency list, the table of derived results and row F12 quoted old closures of N20, N43, N44 and N69, which are counted again; they now name those rows as premises.

Open PR 19567 also uses the label N71, for the Higgs gauge embedding. It needs another number when it is rebased.
