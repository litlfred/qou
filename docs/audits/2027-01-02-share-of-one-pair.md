# Is there a process whose value is the share of one pair, 1/([N][N+1])?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.

Frame (swarm manager #2): [N][N+1] is the index of H_{N−1} in H_{N+1} (`q-parabolic-pair-family`), the
q-count of ordered pairs among N + 1 strands. The photon probe of Volume 0 (`rem:observation-photon-probe`)
acts on a pair of neighbouring strands.

## 1. Rules, fixed before the checks

- **P1.** A candidate counts only if it is a process built from the book's objects (Hecke algebra H_n
  with generators σ_i, σ_i² = (q − q⁻¹)σ_i + 1, the photon probe, a trace of the book). Its value is
  computed exactly for N = 2, 3, 4, and then proved for every N if the pattern holds.
- **P2.** State the factor that comes with 1/([N][N+1]) in the book's normalisation (σ has the
  eigenvalue q on the symmetric pair). Report it as it is, whether q, 1/q, 1 or another power. It is not
  chosen afterwards.
- **P3.** State whether charges enter, and whether they enter as a factor Q₁Q₂ in front or as a shift.
- **P4.** N = 9 plays no part. No comparison with a measured value.
- **P5.** If no candidate gives the share, say so.

Candidates: (1) the second-order response of a closed symmetric state of N + 1 strands to a photon probe
on one pair; (2) the conditional expectation from H_{N+1} to H_{N−1} applied to the symmetriser, or to
the projection on a pair; (3) the probe averaged over positions, and the weight of one position.

Known before this commit: the identity Σ_{w∈S_n} q^{2ℓ(w)} = q^{n(n−1)/2}[n]! (Poincaré polynomial).
