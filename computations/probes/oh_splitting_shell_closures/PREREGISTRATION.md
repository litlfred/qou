# Dossier 2B: does O_h splitting fragment the 28, 82, 126 closures? (frozen before any run)

Written 2026-12-14, before `oh_splitting_probe.py` exists. Scope (a): diagnostic only. Nothing
wired, nothing Derived, no paper block changed, no measured value enters any proof, nothing fitted.

## Question

The structural-gaps dossier (Option 2B, "crucial risk") proposes the finite-cluster FCC
tight-binding spectrum as a lattice-native shell model and warns that on a cubic lattice the
SO(3) multiplets split into O_h (double-group O_h^D) irreps: j = 7/2 → E1/2 + E5/2 + G3/2
(2 + 2 + 4), and j = 11/2, 13/2 split further. The question is whether that splitting is large
enough to fragment the 28, 82 and 126 closures.

## What is already known (read before writing)

- The spin-free hopping operator has no spin-orbit term, so it cannot produce 28, 82 or 126 at
  all; those closures come from the spin-orbit term of the production well (corpus
  C = −(q₀ − 1), `computations/nuclear_shell_term.py`). So the question splits in two: (i) how
  large is the lattice's cubic splitting of an orbital l-multiplet, and (ii) is it smaller than
  the gaps that isolate 28, 82, 126 in the production well.
- PR 14440 (`computations/probes/shell_well_depth_gap2/`, G2a) scores the production well at
  V₀ = E_F + B_pre/A, range λ̄_π/2: 7 of 7 closures at A = 208, closures 2, 8, 14, 20, 28, 40, 50
  at A = 100, and only 20 bound states at A = 40 (no 28 closure in the well at A = 40).
- Corpus cluster rule: `fcc_ball(A)` in `computations/probes/coulomb_lattice_strand_sum/` (the
  first A sites of the site-centred FCC ball, ties broken lexicographically), reused by the
  site-sum Coulomb probes.
- c_fcc (`QOU/Nuclear/OneDensityOneLength.lean`): c_fcc³ = 81/(32π√2), equivalently FCC
  nearest-neighbour distance d = (3/2) λ̄_π at the nuclear density 3/(4π c³ λ̄_π³). At c = 1,
  d = (4π√2/3)^(1/3) λ̄_π ≈ 1.81 λ̄_π.
- Shell counts (computed before writing, as orientation only): no O_h-invariant FCC cluster has
  exactly 40, 100 or 208 sites. Complete distance shells give site-centred 19, 43, 55, 79, 87,
  135, 141, 177, 201, 225, 249 and octahedral-hole-centred 6, 14, 38, 68, 92, 116, 164, 188, 236.
  So `fcc_ball(40)`, `fcc_ball(100)`, `fcc_ball(208)` each cut one shell part way
  (21 of 24, 13 of 48, 7 of 24 sites) and are not O_h-invariant.

## Literature

Bethe, Ann. Phys. 3 (1929) 133 (splitting of l and j multiplets under the cubic groups);
Von der Lage and Bethe, Phys. Rev. 71 (1947) 612 (cubic harmonics); Koster, Dimmock, Wheeler and
Statz, *Properties of the Thirty-Two Point Groups* (1963) (O_h and double-group characters);
Lea, Leask and Wolf, J. Phys. Chem. Solids 23 (1962) 1381 (cubic crystal-field splitting of j
multiplets); de Heer, Rev. Mod. Phys. 65 (1993) 611 and Nishioka, Hansen and Mottelson,
Phys. Rev. B 42 (1990) 9377 (shell closures of finite clusters, jellium versus lattice).
Bohr and Mottelson vol. 1 §2-4 for the spherical-well ordering.

## Fixed method

Lattice: integer points with even coordinate sum (nearest-neighbour vectors (±1, ±1, 0) and
permutations, 12 of them). Operator on a finite cluster C: the Dirichlet hopping operator
H = 12·I − Adj_C (each site keeps the full coordination 12 on the diagonal, missing neighbours
act as a zero boundary), t_hop = 1. Exact symmetric eigendecomposition (float64, LAPACK); levels
within 1e-9 are one eigenspace.

Clusters:
- **S (O_h-invariant brackets).** For each target A the complete-shell clusters bracketing it
  from each O_h centre: A = 40: site 19 and 43, octa 38 and 68; A = 100: site 87 and 135,
  octa 92 and 116; A = 208: site 201 and 225, octa 188 and 236. All 12 are reported; none is
  chosen after the run.
- **L (corpus clusters).** `fcc_ball(A)` for A = 40, 100, 208 exactly (not O_h-invariant).
- **N (check).** The graph Laplacian D − Adj_C (free boundary) on the S clusters.

Measurements:
1. **Irreps.** On S clusters, the O_h character of every eigenspace from the 48 signed
   permutations about the centre, reduced to A1g … T2u. Every eigenspace must reduce to whole
   irreps (integer multiplicities); a non-integer reduction is a bug, not a result.
2. **l-labels.** Each eigenvector is projected onto V_l = span{ r^(2k) h_lm : 0 ≤ k ≤ 2 }, h_lm the
   real solid harmonics of degree l, restricted to the cluster and orthonormalised there. Its
   label is the l (0 ≤ l ≤ 8) with the largest projected weight among the l whose O_h
   subduction contains the eigenspace's irrep. The weight and the runner-up are reported, and a
   label with top weight < 0.5 is reported as ambiguous. (n, l) is the order of appearance of
   that l. A multiplet (n, l) is the set of eigenspaces carrying that label; it is complete when
   its dimensions sum to 2l + 1.
3. **Cubic spread.** For each complete multiplet, W_nl = (max − min) of its levels, in t_hop, and
   whether a level with another label lies strictly inside [min, max] (interleaving).
4. **Spin-free closures.** Filling 2 per spatial level, the 7 largest gaps with cumulative
   filling ≤ min(2|C|, 184) (the PR 12343 criterion), on S, L and N.
5. **Conversion to ħω.** t_hop = ħ²/(4 m d²) (the small-k limit ε(k) → 4|k|²t of the FCC band
   matches ħ²k²/2m with lattice unit d/√2), in the model units ħ²/(m λ̄_π²) = 1 of PR 14440, and
   ħω(A) = (5/4)(3/2)^(1/3) A^(−1/3) of the same probe, with A = |C|. Both d = (3/2) λ̄_π (c_fcc) and
   d = 1.81 λ̄_π (c = 1) are reported; neither is chosen.
6. **Comparator.** The production well of PR 14440 G2a (its `build`, h = 1/10, range λ̄_π/2,
   C = −(q₀ − 1), V₀ from the doubly magic nucleus) at A = 100 and A = 208: the gap g_N (in ħω)
   at N = 28, 50 (A = 100) and N = 28, 82, 126 (A = 208), and the orbital (n, l) of the last
   filled and first empty j-shells at each N, read off that level list.

Criterion (a bound, stated before the run). Under a cubic perturbation that is small against the
spin-orbit splitting, the levels of a j-multiplet are eigenvalues of the compression of the
orbital perturbation to that multiplet, so they lie inside the orbital spread: W_j ≤ W_nl. Hence,
with W_lo, W_hi the orbital spreads of the (n, l) below and above closure N (from the bracket
cluster with the larger spread, the conservative choice, fixed now):
- **survives (sufficient):** W_lo + W_hi < g_N;
- **fragmentation likely:** max(W_lo, W_hi) ≥ g_N;
- otherwise **unresolved** by this bound.
l = 0 and l = 1 multiplets are single irreps (A1g, T1u) and have W = 0 exactly.

## Predictions

- P1 (spin-free closures, S and L): 28, 82 and 126 are not among the 7 largest gaps of any
  cluster (no spin-orbit term).
- P2 (irreps): every S eigenspace reduces to whole O_h irreps; on L clusters most degeneracies
  above 1 are lifted.
- P3 (spread grows with l): W_1f < W_1h < W_1i on the A ≈ 208 brackets, in t_hop.
- P4 (28): survives at A = 100 and A = 208 at both c readings.
- P5 (82, 126): fragmentation likely at A = 208 at c_fcc (k_F times the lattice unit is about
  1.95, independent of c, deep in the band where the FCC dispersion is strongly anisotropic).
- P6 (check N): the free-boundary operator gives different spin-free closures from the
  Dirichlet one on at least one S cluster.

Decision rule. If P5 holds, the record is: the lattice-native shell model of Option 2B needs an
O_h-restoring step (orientation averaging or an isotropic stencil) before it can carry 82 and
126; if P4 and P5 both fail in the survive direction, the record is that cubic splitting is not
the risk the dossier names. No operator, cluster, conversion or criterion is changed after the
run.
