# M1: candidates for the four-nucleon (rank-4) cell beyond bonds and Brunnian letters (2026-12-11)

Scope (a): probes plus exact identities. Nothing is wired and no number in the model changes. The preregistration
(`computations/probes/m1_rank4_cell/PREREGISTRATION.md`) was committed before any number was computed. The probe and
its output are in the same directory. AME2020 enters only as a reported comparison value. No candidate is chosen by its
miss.

## Literature first
- Turaev–Viro state sum and the Racah–Wigner q-6j symbol as the per-tetrahedron weight: Turaev–Viro, Topology 31 (1992);
  Kirillov–Reshetikhin (1989) for the q-Racah formula; Turaev, *Quantum invariants*, ch. VII (`turaev2010`).
- Wigner SU(4) supermultiplet energy as a Casimir: Wigner, Phys. Rev. 51 (1937). The Casimir of a tensor product is
  Δ(C) = C ⊗ 1 + 1 ⊗ C + 2 Σ_a X_a ⊗ X_a, which has only one- and two-body terms.
- Corpus: the Möbius cell expansion `QOU/Core/CellExpansion.lean` (PR 13520: `cellTerm`, `cellTerm_cellSum`,
  `cellTerm_residual_off_family`); the exact cup–cap cycle terms (PR 13472); the octahedral cavities
  (PR 11745 / 13458); and M1's bound u₄ ≤ 1.97 MeV on the four-body Brunnian letter.

## Results
The unit is E₀ with E₀ ln[2]_{q₀} = 2.953 MeV, so E₀ = 4.2271 MeV.

| candidate | parameter-free value of the four-nucleon cell term | status |
|---|---|---|
| C1 tetrahedral q-6j, bond channel of the ruled word e = q − σ (spin 0) | {0 0 0; 0 0 0} = 1, so **0 MeV** exactly | prediction held |
| C1′ (reported, not chosen) the other Hecke channel (spin 1) | {1 1 1; 1 1 1}_q = q²(q⁴−q²+1)/((q⁴+1)(q²−q+1)(q²+q+1)) exactly (1/6 at q = 1); 0.167787 at q₀, E₀ ln = **−7.55 MeV** | anti-binding |
| C2 Wigner SU(4) Casimir, any coefficient | **0** exactly: the energy is Σ over cells of size ≤ 2, so `cellTerm_cellSum` with P C := #C ≤ 2 kills every cell of size ≥ 3 | prediction held |
| C3 closed K4 web, cup–cap with spin-½ nucleon idempotents | **−0.42 to −0.46 MeV** (PR 13472 / 13520; cited, not recomputed) | anti-binding |
| C4 octahedral cavity | 0 under the corpus Wigner colouring (PR 11745 / 13458), and ⁴He has no octahedron | not applicable |
| (M1) Brunnian four-body letter | ≤ 1.97 MeV (bound) | too small |

## Verdict
None of the four candidates supplies a positive four-nucleon cell. The comparison value is about 9.7 MeV. The two exact
zeros are structural. The ruled bond lives in the singlet channel, where every 6j symbol is trivial. A Casimir is a
two-body object, so its Möbius cells of size 3 and 4 vanish for any coefficient. The two nonzero readings are both
negative. So a positive rank-4 cell needs an object that is neither a function of the bond channels (6j) nor a
coproduct-built central element (Casimir). Two candidates are not covered here: a q-deformed Casimir (not two-body) and
a genuinely four-strand central element, such as the Jones–Wenzl projector p₄ on the four nucleon spin-½ lines, or the
Gelfand–Tsetlin quantum Casimirs of H₄. Those are the next preregistered tests.

## Follow-up: four-strand central elements (preregistered in `PREREGISTRATION_FOUR_STRAND.md`)
Each nucleon is taken as one spin-½ line, and O(X) = ln τ(z(|X|)) for a central idempotent family z of TL. The
four-nucleon cell is O₄ − 4O₃ + 6O₂ − 4O₁ + O₀ (`cellTerm`, PR 13520). Output: `probe_four_strand.out.txt`.

| test | exact cell (in ln units) | at q₀ | MeV |
|---|---|---|---|
| T5 ground (spin-singlet) channel, as in ⁴He | −3 ln 2 − 8 ln[2] | −7.668 | **−32.4** |
| T6 Jones–Wenzl top channel p₄ | ln([5][3]⁶/[4]⁴) − 4 ln[2] | −0.1167 | **−0.49** |
| T7 q-Casimir | not run: non-adjacent subsets need a braiding choice | | |

Both are negative, as predicted. A channel weight of four lines is a fusion probability. The negative sign is
consistent with the data-processing inequality of `CentreFusionDataProcessing` (M1, PR #11613), under which such weights
lose under fusion, but no general sign theorem for the rank-4 Möbius term is proved here. Neither tested central
idempotent of the four nucleon lines gives a positive rank-4 cell in this log-trace reading. Together with C1–C4, a positive
four-nucleon cell has to come from something other than bonds, Brunnian letters, 6j weights, Casimirs, or channel
weights of the nucleon lines. The open candidates are an internal (quark-level, 12-strand) object, or a different
energy reading than E₀ · ln τ.

## Quark level: 12-strand colour-singlet closure (preregistered in `PREREGISTRATION_QUARK12.md`)
Four nucleons on 3 quark strands each (12 spin-½ strands), with each nucleon the idempotent P_(2,1), closed in the
lowest-spin (singlet at four nucleons) channel. The preregistered prediction was that the cell equals T5 exactly. The
reason: P_(2,1) is spin ½ with multiplicity 2, so the quark-level log closure differs from T5 by n(ln 2 − 2 ln[2]), and
a term linear in n has no rank-4 Möbius part. Confirmed by direct multiplicity counting (`probe_quark12.out.txt`):
difference below 1e-99 (ball arithmetic), cell **−32.42 MeV** at q₀. Without bonds the quark level adds nothing to T5; with cup–cap bonds it is
the K4 web (C3, −0.44 MeV). The E₀·ln τ reading is unchanged here. Changing it would be a core-definition question for
the owner.

## Exhaustive: every central four-nucleon cell word at once (preregistered in `PREREGISTRATION_CENTRE_SUP.md`)
Carl asked (17:18Z) for enumeration instead of one-at-a-time objects. On the ⁴He P1 route of PR 13472 (12 strands,
P_(2,1) cells, six cup–cap bonds, network B = 15.77 MeV reproduced), the trace is split over the Wedderburn blocks J of
H₁₂ (`probe_centre_sup.out.txt`; over and under agree):

| block J | bonded share π_J | free share ν_J | π_J/ν_J |
|---|---|---|---|
| 0 | 1.02943 | 0.12231 | 8.4164 |
| 1 | −0.02943 | 0.55842 | −0.0527 |
| 2 | 0 (< 1e-56) | 0.31926 | 0 |
| 3–6 | 0 | 0 (absent under P_(2,1)) | — |

The bonds put essentially all the weight in the singlet. A central cell word w shifts the four-nucleon cell by
−E₀ ln(⟨w⟩_π/⟨w⟩_ν). The preregistered interval formula assumed every π_J/ν_J > 0, and that assumption fails here.
Result over the whole positive cone of the centre:
- the singlet idempotent z₀ gives **−9.01 MeV** (anti-binding);
- z₁ has π₁ < 0, so the log is undefined;
- any w with weight on J = 2 drives ⟨w⟩_π/⟨w⟩_ν toward 0, so the shift is **unbounded above**.

So the centre is not a no-go. Every shift from −9.0 MeV upward, and beyond, is reachable by some positive central word.
Enumeration therefore cannot pick the cell: the constraint is not existence but **selection**. Every value is attainable,
so finding the cell needs a principle that fixes w (a derived cell word), never a choice by the miss. The only
parameter-free central words are the identity (0), z₀ (−9.0 MeV), z₁ (undefined) and z₂ (+∞), and none of them is
a finite positive cell.

## q-strand average over all ⁴He strand routings (preregistered in `PREREGISTRATION_QSTRAND.md`)
Carl's suggestion (18:31Z). All 1296 routings ((S₃)⁴ relabellings of the PR 13472 route endpoints; P_(2,1) cells,
cup–cap "over") were computed exactly in ball arithmetic (`probe_qstrand.jsonl`, `summarise_qstrand.out.txt`):

- B over routings: min **13.97**, max **16.38** MeV (identity route 15.77). Histogram: 13 → 1, 14 → 293, 15 → 961,
  16 → 41 (MeV floor: count).
- q-weighted average (q^{2 Σ inv(πᵢ)}, Hecke divided-power weights): **15.24 MeV**. Uniform average: 15.29 MeV.
- The free trace does not depend on the routing, so every positive-weight strand average lies in [13.97, 16.38] MeV.
  Strand averaging cannot reach the comparison value (28.30 MeV) for any positive weights. That is a no-go for strand
  averaging on this route family, and nothing is chosen.
