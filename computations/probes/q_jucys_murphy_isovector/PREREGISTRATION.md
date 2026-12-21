# q-deformed Jucys–Murphy exchange on FCC cells: a derived many-body isovector term?

Preregistered 2026-12-19, before any code in this directory exists. Owner card 13:10Z
("Yes: Lean first, then probe"), following the owner's question 13:07Z: derive via non-abelian Stokes ->
categorical action -> Wedderburn decomposition -> Young diagrams -> vertex operators.

## Background (computed in chat before this file, at q = 1)

The sum of Jucys–Murphy elements acts on a Young vector by its content sum. For the nuclear ground-state
spin-isospin diagram (n, n, z, z) the content sum gives 4·(2c) = A² + D² - 16A + 8D (Lean
`QOU.Nuclear.QJucysMurphyContent.content_nnzz`, sorry-free), so a saturated contact force projected on the
six antisymmetric spin-isospin channels gives E_sym = (a_vol/3)·D(D+8)/A, about 4.3 MeV per D²/A. At q = 1 the
expectation of the content sum in any state with fixed isospin labels is a sum of pair terms, so it is the
edge term only. Readout context (PR 15710, Addenda 9–13): after the Pauli and chiral-OPE tensor terms a
stiffness of about +5.21 MeV per (N-Z)²/A is still missing on the G arm, and 92 % of the readout's cell
stiffness is in mixed-only cells (faces, tetrahedra).

## Hypothesis

At q0 the Hecke central element Σ_k L'_k (additive Jucys–Murphy elements, eigenvalue q^c [c]_q on a box of
content c; T has eigenvalues q and -q⁻¹) is not a sum of pair terms. Its connected (non-pairwise) part on
3- and 4-nucleon FCC cells is a candidate derived many-body isovector cell.

## Method (fixed now)

1. For k = 2, 3, 4 nucleons with p protons and uniform spins, Pr(λ | p) is the share of shape λ in the
   GL4 weight spaces with p protons: Σ over spin splits of f^λ·K_{λ,wt}, divided by C(k,p)·2^k (Kostka by
   SSYT enumeration). Labels: p↑, p↓, n↑, n↓.
2. ⟨Z_k⟩_p = Σ_λ Pr(λ|p)·Σ_boxes q^c [c]_q, at q0 from `qou_substrate.constants.q_at()` (proton pin), mpmath
   at the substrate COMPUTE_DPS.
3. Connected part κ_k(p) = ⟨Z_k⟩_p - Σ over the C(k,2) pairs of the pair value (like or unlike) for that
   composition, averaged over the arrangements of p protons (all pairs of a cell are FCC contacts).
4. Energy: E = -K·(C(k,2) - ⟨Z⟩)/2, so the many-body part is ΔE_k(p) = +K·κ_k(p)/2, with
   K = b_pair/(1 - h/2), h = q - q⁻¹, fixed by matching the unlike edge to b_pair/2. b_pair from
   `computations/mass-table-comprehensive.witness.json` data.summary.ame2020_2542_3d_simplicial.b_pair_me_q0_MeV.
5. FCC random mixing at proton fraction x: per nucleon 8 triangles and 2 tetrahedra,
   E/A(x) = 8·Σ_p B(3,p;x)ΔE_3(p) + 2·Σ_p B(4,p;x)ΔE_4(p). Coefficients from δ = 1 - 2x:
   a_vol_mb = -E/A(1/2) (binding sign), a_sym_mb = (1/8)·d²(E/A)/dx² at x = 1/2.

## Checks and verdict

- P1 (must hold or the probe stops): κ_k(p) = 0 for all k, p at q = 1, to 1e-50.
- P2: k = 2 reproduces the Lean values 2⟨Z⟩ = q - q⁻¹ (unlike) and 4⟨Z⟩ = 3q - q⁻¹ (like).
- Primary (additive arm, the q-exchange is a different construction from the readout's braid-weight cells):
  CLOSES if |a_sym_mb - 5.21| ≤ 2 MeV; PARTLY CLOSES if a_sym_mb ≥ 1 MeV; NO GAIN otherwise (including a
  negative value).
- Secondary, reported but not scored: replacement arm, comparing a_sym_mb with the readout's face +
  tetrahedron stiffness plus the gap, 4.870 + 3.799 + 5.21 = 13.88 MeV (cell-isovector-split, PR 15710).
- Reported: a_vol_mb (level effect) and the same numbers with the bar-symmetric eigenvalue [c]_q instead of
  q^c[c]_q, as a convention diagnostic (not scored).

Expected before running: the connected part is O(h²) per cell, so a_sym_mb is probably well under 1 MeV
(NO GAIN). Scope (a): one normalisation of one central element; a fail does not exclude other q-central
elements. Nothing is wired.
