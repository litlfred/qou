# Preregistration: does the corpus word order make β⁻ "vertex-first"? (pass 14)

Written 2026-12-07, before any computation for this pass.

## Facts read (no computation)

- `PivotVertexCommutation.lean` (PR #12833): tr(K F X) = q⁻² tr(K X F) (`lower_kms`). "Vertex
  before the state" carries q⁻² relative to "vertex after the state".
- `def:beta-decay-skein`: β⁻ inserts T_{3,5} at the converting quark of N(Z, N) and then
  re-reduces. `beta-decay-braid-visualizer`: time runs left to right, parent → T_{3,5} → daughter.
- Braid words are built from the Jimbo Ř, which commutes with the pivot K^{⊗n}
  (U_q-equivariance).

## Prediction made before computing

W1. For any braid word X on three strands, X commutes with K₃ = K⊗K⊗K, while F₁ = F⊗1⊗1 lowers
    the weight. Then tr(K₃ X F₁) = tr(K₃ F₁ X) = 0, so the KMS relation reads 0 = q⁻²·0. The
    closed-trace ordering question is empty for the corpus words, and word order cannot fix it.
W2. The content survives in matrix elements. ⟨out|K₃ F₁|in⟩ / ⟨out|F₁ K₃|in⟩ = K(out)/K(in) = q⁻²
    for every weight basis pair linked by F₁. So "vertex-first" means the pivot is read on the
    OUTGOING state.
W3. Under the 2026-12-05 label (d on K = q), n → p takes the converting strand from K = q to
    K = q⁻¹, so K(out)/K(in) = q⁻²: same value, now as an outgoing-over-incoming ratio.

## Verdict rule

If W1 holds, the premise is not "word order" but "the decay energy is read with the pivot on
the outgoing state". That is tied to the forward-time convention (N29, ruling 2026-12-03) and is
recorded as such, not as derived.
