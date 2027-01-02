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

## 2. Answer

**Candidate (2) gives 1/([N][N+1]) exactly, as the share of one coset (§8), not of one pair, with the book's symmetrising trace τ(σ_w) = δ_{w,1} (a choice: the photon is heard through the Markov trace, which gives a different number, §8), and with the factor q^−(2N−1).**
Candidates (1) and (3) give nothing. No charge enters.

## 3. Candidate (2): conditional expectation of the symmetriser

- **The trace is one of the book's two traces, chosen here.** The symmetrising trace τ(σ_w) = δ_{w,1}, with Schur elements
  c_triv = q³[3]! and c_sign = [3]!/q³ at n = 3 (`f-bor-borromean-observable-normaliser`).
- **The process.** The τ-preserving conditional expectation E: H_{N+1} → H_{N−1} keeps σ_w when w fixes
  the last two strands and sends it to 0 otherwise. Let x_n = Σ_{w∈S_n} q^{ℓ(w)} σ_w. Then σ_i x_n = q x_n
  for every i, and x_n² = c_n x_n with c_n = Σ q^{2ℓ(w)} = q^{n(n−1)/2}[n]!, the Schur element of the
  trivial character. Write e_n = x_n/c_n for the projection onto the symmetric state. Then E(x_{N+1}) =
  x_{N−1}, so

  > **E(e_{N+1}) = (c_{N−1}/c_{N+1}) e_{N−1} = q^−(2N−1) / ([N][N+1]) · e_{N−1}.**

  The exponent is N(N+1)/2 − (N−1)(N−2)/2 = 2N − 1.
- **Computed exactly for N = 2, 3, 4** (script `scripts/share_of_one_pair_check.py`, sympy, exact).
  The script checks x² = c x, the value of the ratio, that E preserves τ on a sample, and σ_i e = q e.
  The general N is the one-line computation above, from the Poincaré polynomial of S_n.
- **Reading.** The symmetric state of N + 1 strands, restricted to N − 1 strands, is the symmetric
  state of N − 1 strands with weight 1/(index of S_{N−1} in S_{N+1}), counted with q. So 1/index is a
  conditional probability of the symmetrising trace: the share of one coset (§8), not of one ordered pair. It is not a response to a probe.
- **The factor (P2).** It comes with q^−(2N−1), not with q or 1/q. With the sign block instead of the
  symmetric one, it would be q^+(2N−1) (c_sign = [n]!/q^{n(n−1)/2}). No linear character gives exactly
  1/([N][N+1]) with no power of q. Which block counts is a choice. For the book's photon pair, where a
  full meeting in the symmetric pair is q, the symmetric block gives q^−(2N−1).

## 4. Candidate (1): response of the symmetric state to a photon probe

Zero for every N. Each probe in W₁ = span{σ_i, σ_{i+1}, σ_iσ_{i+1}^{−1}} acts on e_{N+1} by a scalar from
both sides, because σ_i e = e σ_i = q e. So [w, e] = 0, and conjugation e^w e e^{−w} = e to every order.
A closed symmetric state does not see the photon probe at all.

## 5. Candidate (3): average of the probe over positions

The trace of the symmetric pair projection (σ_i + q^{−1})/[2] is the same at every position i, under τ
and under E. So the average gives each position weight 1/N. That is not the share of a pair.

## 6. Charges (P3)

No charge enters. E and τ are built from the Hecke algebra alone, and the photon probe plays no part in
candidate (2). So Q₁Q₂ does not appear, as a factor or as a shift. If a coupling were to carry Q₁Q₂ in
front, it would have to come from somewhere else.

## 7. Summary

| Candidate | Value | Factor | Charges |
|---|---|---|---|
| (1) probe response of the symmetric state | 0 for every N | — | — |
| (2) E(e_{N+1}) / e_{N−1} | 1/([N][N+1]) | q^−(2N−1) (sign block: q^+(2N−1)) | none |
| (3) weight of one position | 1/N | — | none |

So a process gives the share of one coset (§8) for the symmetrising trace: its conditional expectation from
N + 1 to N − 1 strands, on the symmetric state. Through the Markov trace, by which the photon is heard, the
same process gives [N + 2]/([N][2]²) instead. It comes with q^−(2N−1) and no charge. Whether that power of q can
be removed or matched, and where Q₁Q₂ could enter, is open.

## 8. Correction from the checker (2027-01-02): which trace

- **The trace is a choice.** The book has two traces. The share comes from the *symmetrising* trace
  τ(σ_w) = δ_{w,1}, the one whose Schur elements are on `f-bor-borromean-observable-normaliser`. The photon
  is heard through the **Markov trace** (`prop:photons-cannot-hear-tl-kernel`: t(1) = 1,
  t(σ_i) = q²/[2]). With the conditional expectation of the Markov trace, the same projection gives
  [N + 2]/([N][2]²), not the share (checker, exact for N = 2, 3, 4; not re-checked by me). So §2's
  "with the book's own trace" should read "with the book's symmetrising trace". What one hears through
  the photon's own trace is a different number. This weakens "a process gives the share".
- **The reading.** 1/index is the probability that all N + 1 strands are symmetric, given that the first
  N − 1 are. That is the share of one coset of S_{N−1} in S_{N+1}, not the share of one ordered pair among
  the strands. The counts agree; the meanings differ.
- **Candidate (1).** "Does not see the photon probe" holds for conjugation, the book's action of a probe.
