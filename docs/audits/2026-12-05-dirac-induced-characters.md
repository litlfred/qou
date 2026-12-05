# Can the Dirac operator induce representations whose characters fill the missing character content? (2026-12-05)

Probe: `computations/probes/dirac_induced_characters/dirac_induced_characters.py` (exact `Fraction`, output in `out.txt`, exit 0).
No measured value enters. Nothing is wired. Classification: **scope (a) negative for a generation label; positive restatement for nucleon (S,T) content.**

## Literature first

* Kostant, *A cubic Dirac operator and the emergence of Euler number multiplets of representations for equal rank subgroups*, Duke Math. J. 100 (1999): for g ⊃ h reductive with spin module S of p = g/h, D² = Cas_g(diag) − Cas_h(diag) + (|ρ_h|² − |ρ_g|²). For equal rank and V a finite-dimensional g-module of highest weight Λ, V ⊗ S = ⊕_{w∈W¹} E_{w(Λ+ρ_g)−ρ_h}, W¹ = W_g/W_h, and D vanishes on all of it.
* Parthasarathy, Ann. Math. 96 (1972) (D² = Casimir difference, discrete series); Atiyah–Schmid, Invent. Math. 42 (1977).
* Huang–Pandžić, *Dirac cohomology, unitary representations and a proof of a conjecture of Vogan*, JAMS 15 (2002) and the book *Dirac Operators in Representation Theory* (2006): an h-type in the Dirac cohomology of X forces the infinitesimal character of X to equal that of the h-type shifted by ρ_h (see also [Dirac cohomology for the cubic Dirac operator](https://arxiv.org/abs/math/0208048)).
* Connes / Chamseddine–Connes–Marcolli (library `arxiv-hep-th-0610241v1`): the Dirac operator on a finite spectral triple is a *choice* constrained by the order-one condition; it does not select the representation content.
* Quantum case (already in the corpus, N12 audit): Dąbrowski–Landi–Sitarz–van Suijlekom–Várilly, [math/0411609](https://arxiv.org/pdf/math/0411609). I did not find a quantum cubic Dirac operator for U_q(sl₂) in the sources I searched; treat that as not read, not as absent.
* Not read this session: Kirillov–Kostant orbit method and Drinfeld–Sokolov (named only; no claim made).

## What a Dirac-induced character is

For (g,h) equal rank the Dirac spinor S of g/h splits into |W¹| h-types, one per coset, all on one Casimir shell. The label is a **coset w ∈ W¹**, equivalently (Howe duality) a Young diagram in an a×b box. Computed both ways (Kostant w(ρ)−ρ_h, and Cauchy) with identical dimensions:

| pair g ⊃ h | \|W¹\| (h-types) | dim S | what the h-types are |
|---|---|---|---|
| su(3) ⊃ u(2) | 3 | 4 | Λ(C²): 1, 2, 1 (CP² cells) |
| su(4) ⊃ su(2)_S×su(2)_T×u(1) | 6 | 16 | s-shell Fock space of 4 nucleon states |
| su(5) ⊃ s(u(2)×u(3)) | 10 | 64 | Fock space of the 12 broken roots (X,Y) |
| su(7) ⊃ s(u(3)×u(4)) | 35 | 4096 | p-shell: Elliott SU(3) × Wigner SU(4) pairs |

## Result 1: nucleon level (positive, but a restatement)

For su(4) ⊃ su(2)×su(2)×u(1) the six h-types are exactly the Pauli-allowed s-shell (S,T) multiplets, by nucleon number k:

| k | (S,T) | dim |
|---|---|---|
| 0 | (0,0) | 1 |
| 1 | (1/2,1/2) | 4 |
| 2 | (1,0) and (0,1) | 3 + 3 |
| 3 | (1/2,1/2) | 4 |
| 4 | (0,0) | 1 |

Kostant's identity is then an exact constraint: S(S+1) + T(T+1) + (k−2)²/2 = 2 on **every** type (checked). This is Wigner supermultiplet theory, so it adds no new character; what it adds is that the s-shell content is the Dirac kernel and sits on one Casimir shell. The p-shell (su(7) row) gives the 35 (Elliott λ, Wigner [f]) pairs. The existing table `2026-12-05-nucleon-su4-character-table.md` (C = S²+T²+2S+4T on the most symmetric shape) is the heavy-nucleus end of the same family. **Missing, and not supplied by D:** an energy coefficient (the Casimir fixes a shape, not a scale), and which nuclide takes which (S,T) beyond Z, N.

## Result 2: the Standard Model 32 (negative for the Dirac-of-g/h route)

* The 32 states Λ(V⊕W\*) are the spin module of the **vector** Clifford algebra Cl(C⁵⊕C⁵\*), i.e. Spin(10)'s 16⊕16̄ (also Baez–Huerta, library `arxiv-0904.1556v2`). That is S for the Clifford module of C¹⁰, not S of g/h, so Kostant does not produce it; it is an input.
* The Kostant spinor of su(5) ⊃ s(u(2)×u(3)) is the 64-dimensional Fock space of the 12 broken roots. Its 10 h-types carry hypercharge 5/6·(k−3) ∈ {±5/2, ±5/3, ±5/6, 0}, SU(2) dimensions up to 4 and SU(3) dimensions up to 8. Only four have SU(2)≤2 and SU(3)∈{1,3,3̄} by dimension, and those carry Y = ±5/2, ±5/3, outside the |Q|≤1 window of the character table. None is a matter multiplet. This is the same content as anomaly A1a of `2026-12-05-character-completeness-table.md` (the 12 broken roots), now with its h-type decomposition.

## Result 3: generation label (negative)

A Dirac-induced label is a coset in W¹. Three values arise only for su(3) ⊃ u(2) (CP²), with h-types of dimension 1, 2, 1 distinguished by U(1) charge. Nothing in the corpus ties that su(3) to a family index, and choosing it is selection of the pair (g,h) by the target. The corpus's own generation datum is Bring's S₅ and the 3+1 split (`BringThreeGenerationsAndTauSatellite`), which Kostant does not touch. Spectral side: N12 already showed the Dirac eigenspaces on SU_q(2) are linear in k and do not separate carriers. Not tested: harmonic spinors on Bring's curve for an S₅-invariant theta characteristic (h⁰ of a square root of K); that would be the Atiyah–Bott-type route to a generation count and is the one concrete lead left (needs a literature check first, then a Lean/exact computation).

## Does the corpus already have the ingredients?

Lie algebras: yes (`Su3StructureConstants`, `Su2Generators`, `Sl5BrokenRoots`, `CharacterCompletenessTable`). A Lean cubic Dirac operator or Clifford module of p: no; `CliffordTraces` and the N12 note are the nearest. Valued actions: not located in this pass.

## Options (Conditional only, behind a compiled Lean class)

1. **Do nothing.** Costs nothing; the Wigner content stays as already tabulated.
2. **Lean the s-shell identity** S(S+1)+T(T+1)+(k−2)²/2 = 2 (finite, `decide`). Small, derived, no empirical input. Commits to nothing physical.
3. **Theta-characteristic / harmonic-spinor probe on Bring's curve** for a generation count. Larger; may be negative; needs the literature check first.
My recommendation (judgement): 2, then 3 as a separate thread.
