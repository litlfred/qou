# Preregistration: do the convention-D TL sweep cells cut along 2-strand cables?

Issue #12702, bean `qou-sv7h` (also `qou-2tuv`, `qou-53p1`). Written and committed before any
number of this probe is computed. Owner approval: "Do all of these" on the bean-scan card,
2026-12-07.

## Objects

- The cells of `computations/probes/light_nuclei_a2_a3/binding-scale-tl.witness.json`: the ruled
  γγ bond (photon vertex σ_iσ_{i+1}⁻¹, V³), convention D (z_D = q³/(q²+1), the TL / sl₂ point),
  nucleon order Z protons then N neutrons, routes "gg chain" (bonds (j−1, j)) and "sequential
  capture" (each new nucleon J bonds to J−1, …, 0), variants over and under.
- The trace engine `hecke_tl.py` (`atom_program`, `sweep_trace`), unchanged. It already accepts
  the nucleon blocks as black boxes on three strands (`block_fn`); that is the only hook used.
- The cable cut of PR #12649 (`QOU/MassTheory/MTower/CableCut.lean`): `reduce_to_cable`,
  `cable_cut`, `cable_chain`; colour 2 via `two_symmetriser_absorbs`.

## Already known before this probe (not a result of it)

- The gg-chain cells are one-strand connected sums (`towerTr_ggChain`, proved; the bond V³ sits
  on the last strand of nucleon j−1 and the first two of nucleon j). So the chain ratio is a
  product of per-nucleon factors and is already linear in A. The 15,500 s cost at ¹²C is the
  sequential-capture route (66 bonds, sweep width A + 2, 2,674,440 = Catalan(14) peak terms).

## The test statistic: the cut rank

Each nucleon block occurs exactly once in the atom word, so the cell trace
tr_D(W(B_0, …, B_{A−1})) is multilinear in the blocks B_J ∈ H₃(q), and at convention D it factors
through TL₃ (dim 5). For a bipartition S | Sᶜ of the nucleons, flatten it to the matrix
M_S[x, y] = tr_D(W) with the blocks in S running over a basis of TL₃^{⊗S} and those in Sᶜ over a
basis of TL₃^{⊗Sᶜ}. Its rank r_S is the cut rank.

**Bound used.** If the closure is cut along a k-strand cable separating the blocks in S from
those in Sᶜ, then by `reduce_to_cable` the far side reduces to an element of the k-strand cable
algebra, so tr = Σ_{basis b of the cable algebra} α_b(B_S) β_b(B_{Sᶜ}) and r_S ≤ dim TL_k = Catalan(k)
(1, 2, 5, 14, 42 …). This holds in any layout and after any isotopy, because r_S depends only on
the multilinear form. A one-strand cut (connected sum) gives r_S = 1.

Basis of TL₃: the words 1, e₁, e₂, e₁e₂, e₂e₁ (independence checked in the probe).

## Arithmetic

Exact only. ℚ at q = 3/2 (python-flint `fmpq`) where it runs, and ranks over 𝔽_p (p = 2⁶¹ − 1)
at q = 3/2, at the rational 50-digit proton pin, and at a random q, each reduced mod p. A rank
over 𝔽_p is a lower bound on the rank over ℚ at that rational q, which is a lower bound on the
generic rank over ℚ(q). So a measured rank ≥ 3 anywhere is a proof that the generic form (and the
form at that q) does not cut along 2 strands. A rank ≤ 2 is only claimed from exact ℚ ranks.

## Controls (must pass before any sequential-capture rank is read)

- **K1.** TL₃ basis words independent (rank 5).
- **K2.** With the production proton / neutron blocks, the flattening's entries reproduce the
  witness `ratio_atom_over_free` cells it covers (A ≤ 6, both routes and variants) to 1e-40 at
  the pin (arb, 768 bits), through the same `atom_program`.
- **K3.** gg chain: r_S = 1 at every prefix cut {0..J} | {J+1..A−1} (one-strand cut, proved).

## Hypothesis and decision rule

**H2.** For the sequential-capture route, both variants, r_S ≤ 2 at every prefix cut, A = 3..6.

- If H2 holds (exact ℚ ranks), build the transfer evaluator from `cable_chain` (2 × 2 matrices,
  channels P = 1 − e/δ and e/δ) and check it against the witness ratios A = 6..12 to 1e-40,
  recording the time per nucleus. Only then is a linear-cost claim made.
- If some prefix cut has r_S ≥ 3, H2 is refuted for that route along nucleon boundaries, in
  every layout. The probe then reports r(A, J, variant), the smallest k with Catalan(k) ≥ r (a
  lower bound on the cable width any cut along that boundary needs), and the ranks for every
  bipartition at A ≤ 5 (not only prefixes), so that no reordering of the nucleons rescues a
  2-strand cut. No speed claim is made.

**Prior (stated, not used to decide).** I expect H2 to fail for sequential capture: at the cut
after nucleon J the J+1 live c strands each bond with later nucleons, and I expect r to grow with
min(J+1, A−J−1).

## Not covered

Cuts that pass through a nucleon block (the blocks are kept whole). Other bond routes (the
witness's two routes only). Convention-A (generic z) traces. No content block is changed; any
content change goes to the owner first.

## Addendum (written after A = 3..5, before any A = 6 rank was printed)

Measured at A = 3..5 (exact ℚ at q = 3/2, and 𝔽_p at the pin and a random q, all agreeing):
sequential-capture prefix cut ranks A = 4: [1, 2, 2]; A = 5: [1, 2, **5**, 2], both variants.
H2 is therefore refuted at A = 5. The ranks fit r_J = min(Catalan(J + 1), Catalan(A − J)).
Prediction for A = 6 from that fit, recorded now: [1, 2, 5, 5, 2]. A miss is reported as such.
K2 deviation: tolerance 1e-38 instead of 1e-40, because the witness prints 40 significant
digits (its own rounding reaches 5e-40).

## Addendum 2 (after the first A = 6 sequential row; before any A ≥ 7 number)

First A = 6 row (sequential capture, over, 𝔽_p at the pin): TL₃ prefix ranks [1, 2, 5, **10**, 2],
best nucleon order 10. **The fit of addendum 1 missed** at J = 3 (10, predicted 5); it is
withdrawn. With the blocks restricted to the physical proton / neutron span, the prefix ranks are
[1, 2, 4, 4, 2], best order 4, and at J = 2 that is below the trivial bound 8.

New hypothesis, **H4s** (stated now, tested next): on the physical blocks, the sequential-capture
prefix cut rank stays ≤ 4 for every A. If it holds, a transfer evaluator of bond dimension 4 over
the species exists along the production order (cost linear in A once the transfer maps are
known); if some prefix rank exceeds 4 at A = 7 or 8, H4s is refuted and no fixed-width species
transfer exists along that order either.

Test: species tensor computed directly (2^A cells, production blocks), exact ℚ at q = 3/2 for
A = 7 and 𝔽_p (pin, random q) for A = 7, 8, both variants. Same rank rules as above (an 𝔽_p rank
is a lower bound; "≤ 4" is claimed only from exact ℚ ranks or, where ℚ does not run, stated as
an 𝔽_p observation).

## Addendum 3 (after species A = 6, 7; before any A = 8 number)

Species (physical p / n blocks) prefix ranks, 𝔽_p at the pin and a random q, both variants:
A = 6 [1, 2, 4, 4, 2] (agrees with the TL₃ run contracted to species); A = 7
[1, 2, 4, **8**, 4, 2], best order 8. **H4s is refuted at A = 7.** The ranks fit
r_J = 2^{min(J, A − 1 − J)}, i.e. full rank except that nucleon 0 enters as a scalar. Prediction
for A = 8 from that fit: [1, 2, 4, 8, 8, 4, 2].
