# Turaev–Viro weight of an octahedral cell (bean qou-h1e0, issue #11848, route 2 of 3)

Scope (a) negative on the target "about 4 tetrahedron weights". Nothing is wired; no AME value is used.
Probe `computations/probes/octahedral_tv_weight/` (preregistration committed before the first run),
witness `octahedral-tv.witness.json`. Follows `2026-12-05-octahedral-cavities-strong-deficit.md`
and `2026-12-05-strong-volume-deficit-map.md` §5 item 2.

## Literature (first)
- Turaev–Viro (1992): the state sum on a triangulation, interior edge weight d_k, tetrahedron
  weight the symmetric 6j symbol, invariant under Pachner moves (the 4–4 flip of an octahedron
  between its three diagonals is the Biedenharn–Elliott / orthogonality identity).
- Kirillov–Reshetikhin (1989): closed formula for the q-6j symbol. The `[n]_q!` sum used here.
- Corpus: `tv-rt-string-net-root-of-unity-only` says the fusion-category state sum does not exist at
  real q > 1, but the pre-fusion layer (6j symbols, pentagon) does. With the boundary labels fixed the
  diagonal sum is finite (0 ≤ k ≤ 2 j), so no convergence question arises here.

## Object
SU_q(2) at the proton pin q0 = 1.10997858275138…, d_j = [2j+1]_q. Octahedron split into 4 tetrahedra
about a diagonal of label k: Z_oct = Σ_k d_k ∏ᵢ {k aᵢ bᵢ; eᵢ bᵢ₊₁ aᵢ₊₁}. "Opposite corners of the same
colour" is read as the diagonal carrying the trivial label k = 0 (same coset, identified endpoints);
Z_same is that single term. Reference tetrahedron W_tet(j) = {j j j; j j j}. Since weights multiply,
n_eff = ln Z_oct / ln |W_tet| counts the tetrahedron weights the cell is worth in energy.

## Results (60 dps)
| check | result |
|---|---|
| orthogonality Σ_f d_f {…f…}² d_e = 1 | 1 − 3.1e-61 (convention check passes) |
| P1 diagonal independence (generic labels) | **modulus** equal to 25 digits across the three diagonals; **sign** differs for one diagonal (phase convention of my relabelling, not the state sum) |
| P2 Z_same = d_j⁻⁴ | holds exactly (j = 1: 0.0116517) |
| P3 n_eff within 10 % of 4 | **fails to be 4**: n_eff(full) = 2.26, 1.71, 2.63 for j = 1, 2, 3; n_eff(same colour) = 2.49, 1.93, 2.95 |
| P4 bound n_eff ≤ 3.65 at ²⁰⁸Pb (from T_eff ≤ A) | respected for every j |
| P5 production weight as a 6j | no match: ρ² = [2][3]/[4] = 1.489 exceeds 1 so it is no unitary 6j; hinge [2]²/([3]²[4]) = 0.1062 matches no {jjj;jjj} (0.1678, −0.0326, −0.0634) |

## Reading
1. The octahedron does have a definite Turaev–Viro weight and it is invariant under the choice of
   diagonal (in modulus), so O-b's average over three diagonals was unnecessary.
2. It is worth 1.7–3.0 tetrahedron weights, depends on the boundary label j non-monotonically, and
   is never 4. The volume reading O-c (4 tetrahedra) is therefore not what the state sum gives, and
   the same-colour term (the only one the Wigner colouring allows) is not zero but d_j⁻⁴.
3. Caveats that keep this scope (a): the boundary labels j are not tied to the nucleon colours
   (vertex cosets vs edge labels is an unproved bridge); the energy reading −ln Z is assumed; the
   production tetrahedron weight b_pair ρ² is not a 6j, so n_eff is in units of a different tetrahedron.
   Neither the deficit nor the 0.33 b_pair per contact target is scored here.
4. Not done: a Lean class. None is needed because no Conditional row is proposed.

Next derivable step: state which edge labels a nucleon pair carries (the vertex-coset to edge-label
bridge); until then route 2 supplies no weight.
