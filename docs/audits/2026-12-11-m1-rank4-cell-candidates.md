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
