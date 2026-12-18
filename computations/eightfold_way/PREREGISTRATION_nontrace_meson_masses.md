# Preregistration: non-trace mass candidates for m_K²/m_π² (explore, adopt nothing)

Date: 2026-12-11. Owner tap "Explore it, adopt nothing" (coordinator card
cmsg_01CLiYvjTLE97k3bqmy2GDQMU1JbaA3KGxusDYuHz1QhZE). Bean qou-mk34. No core definition changes:
`def:mass-identity` stays the trace; these are tests only.

## Words
Clasp words β(n₁,n₂) = σ₁^{n₁}σ₂^{−n₂}σ₁σ₂⁻¹ in B₃: π = (3,3), K = (3,5) (owner tap 2026-12-05).

## Candidates (all parameter-free functionals of the word, none a Markov trace)
1. **Monodromy trace** τ = tr of the B₃ → SL₂(ℤ) image (`claspSL2`); ratio τ_K/τ_π and its square.
2. **Dilatation** λ (larger eigenvalue of the SL₂ image, pseudo-Anosov stretch factor); λ_K/λ_π and its square.
3. **Link determinant** |Δ(−1)| = |det(I − M)| of the closure; ratio.
4. **Alexander polynomial** Δ(t) of the closure (reduced Burau); ratio as a rational function, compared
   with [3][4] under t = q^m for any m, up to units ±t^k.
5. **Burau determinant** det B(β) = (−t)^{writhe}; ratio.

## Pass criterion
The ratio equals [3]_q[4]_q identically, or for integer-valued candidates equals 12 = [3][4]|_{q=1}.
Every candidate is compared with the same target; none is tuned; nothing is adopted here.

## Disclosure
During scouting, before this file was written, the values of candidates 1, 3 and 4 were seen
(τ = 2n₁n₂ + n₁ + n₂ + 3 is already on main in `claspSL2_det_and_trace`; |Δ(−1)| = 25, 39;
Δ(1) = 1 for both). The candidate list and the pass criterion are not chosen from them: the
criterion is the fixed target [3][4], and no candidate has a free parameter.
