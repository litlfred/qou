# N12, N15, N13 against the spectral-duality and Kron-reduction results (2026-12-05)

Scope: a transfer check of the results in PR 11988 (weighted K4 spectrum, Laplacian
moves) onto three named choices. Nothing numerical is measured; no empirical input
enters any statement.

## Literature (read first, from memory of the standard sources, not re-fetched this session)
- Kron reduction: Kron (1939); Dörfler and Bullo, "Kron reduction of graphs with
  applications to electrical networks" (2013): the Schur complement of a weighted
  graph Laplacian is again a weighted graph Laplacian.
- Response matrix / Dirichlet-to-Neumann map of planar networks, with Y-Delta
  moves: Curtis, Ingerman and Morrow.
- Matrix-tree theorem: the tree count equals any cofactor of the Laplacian.
These were not opened during this check. Treat the citations as pointers.

## N12 (W, Z, H as T(2,2k), k = 2, 3, 4): negative, scope (a)
Assertion tested: some Laplacian invariant of the Tait graph of T(2,2k) singles out
k in {2,3,4}. The Tait graph is the 2k-cycle (dual: 2k parallel edges). The
Laplacian spectrum is 2 - 2cos(pi j/k), the spanning-tree count is 2k (the link
determinant), and the cycle/parallel-edge duality is an involution relating the two
graphs. All are smooth in k and none has a cut at k = 2, 3, 4. Same outcome as the
Dirac test (PR 11980). This constrains this construction alone, not the ingredient;
N12 stays a Reading. The 4-vertex weighted K4 spectrum does not fit a genus 1, 2, 3
family.

## N15 (scale of the electroweak trace): negative, scope (a)
The open question is the trace layer (classical Tr/2 against quantum trace) on V_1.
Interlacing, series, Y-Delta and Kron moves are exact on any weights and preserve
whatever weights are supplied, so they cannot decide a layer.

## N13 via Kron/Schur: consistent, but does not test the forcing
Strand removal in the Hecke/TL tower corresponds to eliminating an interior vertex,
and the Schur complement is its network analogue.
- A2 (closure): a Schur complement of a Laplacian is a Laplacian (zero row sums
  survive), for all positive conductances. So closure holds with no condition.
- A1 (locality): the complement depends only on the eliminated vertex and its
  neighbours. So locality holds.
- Why nothing is forced: the all-ones vector is harmonic for every weighting, so the
  commutative setting has trivial pivotal element. This is the q = 1 point, where
  `classical_trace_scalar_iff` (s^4 = 1) is already satisfied. The forcing A ~ q^(-2m)
  in `StrandRemovalForcesQuantumTrace` comes from the noncommutative singlet; the
  network model has no analogue of it.
Conclusion: Kron/Schur reproduces A1 and A2 in the classical limit and is silent
beyond it. It is a consistency check at q = 1, not a second derivation. N13 status
is unchanged (Conditional on A1 and A2).

## Where the electrical-network results could still help
A Kron-type reduction on a graph with matrix (non-commutative) conductances, i.e.
a block Laplacian over End(V), would be the real analogue. Not attempted.
