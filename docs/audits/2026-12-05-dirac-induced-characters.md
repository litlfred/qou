# Can the Dirac operator induce representations whose characters fill the missing character content? (2026-12-05)

Probe: `computations/probes/dirac_induced_characters/dirac_induced_characters.py` (exact `Fraction`, output in `out.txt`, exit 0).
No measured value enters. Nothing is wired. Classification: **scope (a) negative for a generation label; positive restatement for nucleon (S,T) content.**

## Literature first

* Kostant, *A cubic Dirac operator and the emergence of Euler number multiplets of representations for equal rank subgroups*, Duke Math. J. 100 (1999): for g ⊃ h reductive with spin module S of p = g/h, D² = Cas_g(diag) − Cas_h(diag) + (|ρ_h|² − |ρ_g|²). For equal rank and V a finite-dimensional g-module of highest weight Λ, V ⊗ S = ⊕_{w∈W¹} E_{w(Λ+ρ_g)−ρ_h}, W¹ = W_g/W_h, and D vanishes on all of it.
* Parthasarathy, Ann. Math. 96 (1972) (D² = Casimir difference, discrete series); Atiyah–Schmid, Invent. Math. 42 (1977).
* Huang–Pandžić, *Dirac cohomology, unitary representations and a proof of a conjecture of Vogan*, JAMS 15 (2002) and the book *Dirac Operators in Representation Theory* (2006): an h-type in the Dirac cohomology of X forces the infinitesimal character of X to equal that of the h-type shifted by ρ_h (see also [Dirac cohomology for the cubic Dirac operator](https://arxiv.org/abs/math/0208048)).
* Connes / Chamseddine–Connes–Marcolli (library `arxiv-hep-th-0610241v1`): the Dirac operator on a finite spectral triple is a *choice* constrained by the order-one condition; it does not select the representation content.
* Quantum case (already in the corpus, N12 audit): Dąbrowski–Landi–Sitarz–van Suijlekom–Várilly, [math/0411609](https://arxiv.org/pdf/math/0411609), **read in full 2026-12-05 (verified)**: it builds a 3⁺-summable spectral triple on the quantum group SU_q(2), equivariant for a left and a right U_q(su(2)) action, with D isospectral to the classical Dirac operator on the round S³ (eigenvalues 2j+3/2 with multiplicity (2j+1)(2j+2), and −(2j+1/2) with multiplicity 2j(2j+1)); the real structure forces the first-order and commutant axioms to hold only modulo infinitesimals. It is a Dirac operator on the quantum group itself, **not** a Kostant cubic operator for a pair (g, h), and it deforms no spectrum: q enters only through the algebra and the U_q-action. So it supplies no new character content beyond the classical one. I still found no quantum cubic Dirac operator for a pair.
* Not read: Kirillov–Kostant orbit method and Drinfeld–Sokolov (named only; no claim made; see the correction section at the end).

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

A Dirac-induced label is a coset in W¹. Among the pairs tabulated here, three values arise only for su(3) ⊃ u(2) (CP²), with h-types of dimension 1, 2, 1 distinguished by U(1) charge. (Kostant 0208048 Remark 5.3 adds f₄ ⊃ so(9), d = 3, the Ramond–Pengpan triplets, verified in the text; this audit did not tabulate it and did not enumerate all pairs with Euler number 3.) Nothing in the corpus ties that su(3) to a family index, and choosing it is selection of the pair (g,h) by the target. The corpus's own generation datum is Bring's S₅ and the 3+1 split (`BringThreeGenerationsAndTauSatellite`), which Kostant does not touch. Spectral side: N12 already showed the Dirac eigenspaces on SU_q(2) are linear in k and do not separate carriers. Not tested: harmonic spinors on Bring's curve for an S₅-invariant theta characteristic (h⁰ of a square root of K); that would be the Atiyah–Bott-type route to a generation count and is the one concrete lead left (needs a literature check first, then a Lean/exact computation).

## Does the corpus already have the ingredients?

Lie algebras: yes (`Su3StructureConstants`, `Su2Generators`, `Sl5BrokenRoots`, `CharacterCompletenessTable`). A Lean cubic Dirac operator or Clifford module of p: no; `CliffordTraces` and the N12 note are the nearest. Valued actions: not located in this pass.

## Options (Conditional only, behind a compiled Lean class)

1. **Do nothing.** Costs nothing; the Wigner content stays as already tabulated.
2. **Lean the s-shell identity** S(S+1)+T(T+1)+(k−2)²/2 = 2 (finite, `decide`). Small, derived, no empirical input. Commits to nothing physical.
3. **Theta-characteristic / harmonic-spinor probe on Bring's curve** for a generation count. Larger; may be negative; needs the literature check first.
My recommendation (judgement): 2, then 3 as a separate thread.

## Follow-up (same day): Lean identity, Bring theta characteristic, orbit method

**Lean (done).** `QOU/Nuclear/SShellDiracCasimirShell.lean`: core Lean, `decide`, no `sorry`, no axioms; `lean -DautoImplicit=false` exit 0 (v4.24.0, standalone, no Mathlib import). Theorems `all_on_one_shell` (the six s-shell types satisfy 4·(S(S+1)+T(T+1)+(k−2)²/2) = 8), `dims_sum` (= 16) and `dims_by_k` (1,4,6,4,1). Not run through the library-wide sweep; no content block cites it yet.

**Bring theta characteristic (literature, negative for zero modes).** Source: *Bring's curve: Old and New*, [arXiv 2208.13692](https://arxiv.org/abs/2208.13692) (first 100,000 of 120,000 characters read via a summarising fetch, so quotations are second-hand): Bring's curve has a unique even theta characteristic invariant under the full automorphism group S₅ (§1, Cor. 5.7 gives the odd orbits 120 = 20+20+20+60); its canonical image lies on the quadric v₁v₂+v₃v₄ = 0 of full rank, i.e. smooth ≅ P¹×P¹ (Lemma 2.8, Prop. 2.9). By the standard genus-4 fact (a canonical genus-4 curve lies on a singular quadric iff it has a vanishing theta-null; not re-derived here) the smooth quadric means every even theta characteristic has h⁰ = 0. So **the Dirac operator on the S₅-invariant spin structure has no harmonic spinors**, hence no zero-mode count to read as generations. The 4-dim H⁰(K) already carries the S₅ standard representation; the corpus' route (Prym / Riemann–Roch, `BringPrymRiemannRochGenerations`) is a different datum and is untouched. Not tested: Dirac operator twisted by flat bundles from S₅ representations (index is then fixed by Riemann–Roch and equals 0 for degree 0, so only the kernel dimension could move; unexplored).

**Kirillov–Kostant and Drinfeld–Sokolov (Alekseev–Meinrenken now read in full; orbit method and Drinfeld–Sokolov still not read).** Alekseev–Meinrenken, [Lie theory and the Chern–Weil homomorphism, math/0308135](https://arxiv.org/abs/math/0308135), recasts Kostant's cubic Dirac operator inside the noncommutative Weil algebra and ties it to the Duflo isomorphism; [Correction 2026-12-05: the orbit-method sentence and the Drinfeld–Sokolov sentence that stood here are not supported by Alekseev–Meinrenken, which mentions neither; they were unverified recollection. See the verification table at the end.] Consequence for QOU: these supply a *source of characters* for a chosen g and orbit, again with the choice (g, h, orbit) as input; I found nothing in them that selects a generation label. Treat the orbit-method and DS statements as unverified pointers until read properly.

## Literature verification (2026-12-05, from the uploaded PDFs read in full)

Sources read in full: Kostant, *Dirac cohomology for the cubic Dirac operator* (math/0208048v1);
Alekseev–Meinrenken (math/0308135v1); Dąbrowski et al. (math/0411609v2); Braden–Disney-Hogg
(2208.13692v1). Not available: Kostant's Duke 1999 paper [K1], Huang–Pandžić, Parthasarathy,
Atiyah–Schmid, GKRS, Kirillov, Drinfeld–Sokolov, Connes et al. (statements from them stay as
labelled in the first section).

| Statement in this audit | Status | Basis |
|---|---|---|
| Equal rank: Z_{τ•λ} (τ•λ = τ(λ+ρ)−ρ_r, τ ∈ W¹ right-coset representatives) occurs with multiplicity one in V_λ⊗S; d = \|W¹\| = Euler number of G/R | **verified** | 0208048 Thm 5.1, §5.1 |
| Dirac cohomology H_D(V_λ⊗S) = ⊕_{τ∈W¹} Z_{τ•λ} and Ker D = Ker D² | **verified** | 0208048 Thm 5.1, (5.1), (5.3), (5.5) |
| D² = Cas_g⊗1 − ζ(Cas_r) + constant | **verified up to the constant** | 0208048 (A.1) (convention differs from Huang–Pandžić by a factor i); AM Prop 6.3b gives ½Cas_g − ½χ(Cas_k) + (1/48)(tr_g Cas_g − tr_k Cas_k) in their normalisation. The form (\|ρ_h\|² − \|ρ_g\|²) written in the first section is the standard value; **not read in either source** |
| "D vanishes on all of V⊗S" (all of V⊗S is the sum of the h-types) | **partly verified** | Thm 5.1 says the Dirac cohomology is that sum and Ker D = Ker D²; that the sum exhausts V⊗S is [K1]/GKRS, **not read**. For V trivial the probe checks Σ dim = 2^{ab} exactly, so for the s-shell table and the SU(5) table the statement is **verified by computation** |
| An h-type in the Dirac cohomology forces the infinitesimal character (γ∘η = χ) | **verified** | 0208048 abstract, (A), Thm 0.2, (4.4) |
| Kostant's cubic operator sits in the non-commutative Weil algebra and relates to Duflo | **verified** | AM abstract, §6 Prop 6.3, Thm D (restriction map under Duflo isomorphisms), §7 ρ-shift |
| "The Dirac index of a coadjoint orbit reproduces characters (Kirillov's formula with the Â-shift by ρ)" | **NOT supported by AM**: the paper never mentions Kirillov, coadjoint orbits or the orbit method. Treat as an **unverified recollection**; retract as an attribution to AM | text search of math/0308135 |
| "Drinfeld–Sokolov / quantum Hamiltonian reduction is a BRST complex of the same type" | **unverified**; AM cites only Kalkman and Kostant–Sternberg (BRS) in its bibliography and thanks Drinfeld; it states nothing about Drinfeld–Sokolov | text search |
| Three values arise only for su(3) ⊃ u(2) | **corrected** to the pairs tabulated; f₄ ⊃ so(9) also has d = 3 | 0208048 Remark 5.3 |
| Quantum Dirac: none found | **replaced** by what math/0411609 actually constructs | see the first section |
| Bring: invariant even theta characteristic Δ, quadric P¹×P¹, orbits 120 = 20+20+20+60 | **verified** in the full paper | Lemma 2.8, Prop 2.9, Cor 5.7; even orbits 136 = 1+5+5+5+10+10+10+30+30+30 (Thm 5.9) |
| Smooth quadric ⇒ every even theta characteristic has h⁰ = 0 | still **not re-derived** here (standard genus-4 fact); the paper says only that a generic even characteristic has no sections (§5.3) | |

### New independent check of the A₅ kernel result

Braden–Disney-Hogg Prop 5.12: with the two g¹₃ divisors L, L′ one has Δ ∼ 3(L′−L) + L, K_B ∼ L + L′
and 0 ∼ 5(L′−L). Then O(L) − Δ = 2(L′−L) and O(L′) − Δ = −2(L′−L): both are 5-torsion classes
**nonzero, at ±2 times the generator L′−L**, and both give h⁰(Δ⊗·) = 2 (the two g¹₃). This reproduces the
probe's result (θ vanishes exactly at ±2 of the five A₅-invariant classes, multiplicity 2) from the
paper's divisors, with no numerics. The probe's identification of its ℤ/5 labelling with the
paper's generator is up to the choice of generator, which the probe does not fix.
