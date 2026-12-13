# Flavour texture parameters: preregistration (2026-12-13)

Written and committed **before** any of the computations below were run.
Thread "Derive CKM and PMNS texture parameters". Ledger: PR #14055 §3b
(G-flavour group: `ComplexSkewCayleyJarlskogClass`, `BringA4SeesawPMNSClass`,
`HeavyQuarkGeorgiJarlskogBridgeClass`).

## Question

For each free parameter of the three flavour classes, is it fixed by the
Bring-curve structure, or does it need a named premise?

## Literature first

Held as bibliography keys only (no section text in `library/`; arxiv.org is
blocked here, so nothing was ingested): `harrison2002` (tri-bimaximal),
`altarelli-feruglio2006` (A₄ with residual Z₃ / Z₂), `georgi-jarlskog1979`.
Known results used, cited not re-derived:

- Residual-symmetry method: if the charged-lepton mass matrix is invariant
  under a subgroup G_e and the neutrino mass matrix under G_ν ≅ Z₂×Z₂ of one
  finite group G acting on three generations, the PMNS moduli are fixed up to
  permutations by the pair (G_e, G_ν) (Lam 2008; de Adelhart Toorop,
  Feruglio, Hagedorn 2011).
- S₄ is the smallest group containing the full TBM residual symmetry (Lam 2008);
  A₄ yields TBM only with an accidental extra Z₂ from vacuum alignment
  (Altarelli–Feruglio).
- A₅ (icosahedral) gives golden-ratio mixing (Everett–Stuart 2009), not TBM.
- Georgi–Jarlskog: the 45 Higgs on the 22 entry gives the B−L Clebsch −3;
  m_μ = 3 m_s and m_d = 3 m_e hold at leading order in the 1–2 texture.
  Exact content of a 2×2 texture [[0,A],[A,B]] is trace and determinant only.

## Tests (no measured value enters any step; comparisons at the end only)

**T1. Which group acts on three generations.** Compute the character of
Aut(Bring) = S₅ on H⁰(Σ₄, K) with the Eichler trace formula (fixed points of
each conjugacy class found exactly on Σx = Σx² = Σx³ = 0). Decompose; then
restrict to A₅, S₄ (point stabiliser) and A₄.
*Prediction recorded now:* H⁰(K) is a 4-dim irrep of S₅; no 3-dim irrep of A₅
occurs; a 3-dim summand appears only after restricting to a point stabiliser S₄.
*Reading:* if right, "Bring-A₄" requires a named premise (choice of a fifth
point / stabiliser), and golden-ratio mixing is not available on this route.

**T2. Residual-symmetry mixing patterns.** For the 3-dim summand(s) found in
T1, enumerate every pair (G_e cyclic with three distinct eigenvalues,
G_ν Klein four-group) in the group, compute |U_ij|² exactly, and list the
distinct patterns up to row/column permutation.
*Decision rule fixed now:* TBM counts as **derived** only if it is the unique
pattern. If several patterns exist, the choice of G_e is a **named premise**
(new N-table row), whatever the comparison says. θ₁₃ = 0 in every pattern
would make (t₁, t₂) irreducibly free on this route.

**T3. CKM from residual symmetry in the same group.** Enumerate pairs
(G_u, G_d) of cyclic subgroups with nondegenerate eigenvalues; list the
distinct |V|² patterns. *Decision rule:* if no pattern has all off-diagonal
moduli below 1/2 except the identity, the CKM steps (a_u, a_d, c_d, w₂₃) are
not reachable from residual symmetry: scope (a) negative for this route only.

**T4. Georgi–Jarlskog exactness.** Symbolically, for M_d = [[0,A],[A,B]],
M_e = [[0,A],[A,−3B]]: check which of the class fields
(y_μ = 3 y_s, y_d = 3 y_e) are exact and which hold only at leading order;
give the exact correction. Check whether `down_three_electron_eq` follows from
`muon_three_strange_eq` plus determinant reciprocity (then the class can drop
a field).

**T5. Arm reporting audit.** Read the CKM witness: does the scorecard row
take each observable from a different arm?

## Out of scope this round

Values of a_u, a_d, c_d, w₂₃, m_{D,i}, c₁₀ from q-numbers: proposing a
q-formula and comparing it is selection against the target unless the formula
is fixed first by structure. Not attempted unless T1–T3 supply one.
