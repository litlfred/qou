# SPECULATIVE: frequency-dependent response from QOU structure, and compute uses

Status: speculation, no theorem, nothing wired. Written 2026-12-05 for issue #11987. Labelled so it cannot be
mistaken for a corpus result.

## Question
Can the t-dependent response Λ(t) of a q-weighted cell be written from QOU axioms and then used?

## What can be said without new axioms
Λ(t) is rational in t with poles at the Dirichlet eigenvalues of the interior and residues given by the squared
overlaps w_k = ⟨b,v_k⟩². It is a Stieltjes-type function (positive residues for positive weights). So it is
determined by a finite positive measure Σ w_k δ_{λ_k}. QOU already carries positive measures of this kind: Markov-trace
weights y_λ on Wedderburn blocks. Whether w_k can be identified with such weights is **open**; it would need the Tait-edge
weight dictionary (a chosen dictionary in `QTetFoldRibbon`) to be forced first.

## Candidate routes (each unverified)
1. t as a Baxterization spectral parameter: Ř(x) from σ (survey PR #11237 lists "spectral YBE Baxterisation"). Then
   Λ(t) at conductances (q^{±1}) would be a transfer-matrix response. Not derived.
2. t as the q-heat/dispersion parameter of PR #11039. Not read this session; needs a check that the heat operator is the
   same Laplacian.
3. Hecke relation (σ−q)(σ+q⁻¹)=0 gives two conductance values q, −q⁻¹ per crossing; the response of a crossing cell is then a
   2-term rational function. Sign of the −q⁻¹ weight breaks positivity, so the Stieltjes picture would fail: a point to test first.

## Compute uses (engineering, no physics)
- Gluing law makes each cell's response a cacheable object; glued spectra cost a |B|×|B| determinant instead of an N×N
  diagonalisation. This is a plausible speedup for chain/tower sweeps; unmeasured here.
- The rank-one formula updates all poles after one edge-weight change in O(N) per root, instead of re-diagonalising.
- No claim about which standard-model constants or N-table entries these would give. That needs a named target
  quantity from the owner or the N-table thread.
