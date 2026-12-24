# Route 3 preregistration (written 2026-12-18, before any computation and before any data comparison)

Route 3: a quark mass operator M on W ⊗ V (W = generation space, V = fundamental U_q(sl2) fibre, basis v₊, v₋)
whose generation and weight parts do not factorise. Route 1 (diagonal, generation-dependent Cartan exponent
q^{2T₃ f(k)}) is dropped; reductions to it are flagged and not pursued.

## Fixed conventions (from the corpus, not chosen here)
- Fibre: K = diag(q, q⁻¹), E v₋ = v₊, F v₊ = v₋ (`QuarkTopRowFromWeightSymmetry.lean`). Up = v₊.
  (Flag: `up-quark.md` puts the up strand on the K = q⁻¹ pivotal line. That is q ↔ q⁻¹; reported as a check only.)
- Coproduct Δ(E) = E⊗K + 1⊗E, Δ(F) = F⊗1 + K⁻¹⊗F, Δ(K) = K⊗K (`nucleon-q-tensor-element.md`,
  `IsospinRaisingRoundTrip.lean`). Tensor order W ⊗ V (generation first).
- q-tensor Z = ad_E(F) = diag(q⁻¹, −q) on V (`nucleon-q-tensor-element.md`).
- Casimir normalised to vanish on the trivial module: C₀ = FE + (qK + q⁻¹K⁻¹ − q − q⁻¹)/(q − q⁻¹)², eigenvalue
  [j][j+1] on spin j. This is the only additive normalisation used. No other constant is introduced.
- Word masses m_k stay open (corpus). Every candidate array X(k, w) may be dressed as m_k·X(k, w). Hence only the
  generation-blind invariants are tested: r_k = X(k,+)/X(k,−), h₁₂ = r₂/r₁, h₂₃ = r₃/r₂ (h ≠ 1 ⇔ rank 2).
- Mass = |singular value|. For non-diagonal blocks, masses are singular values of M_u, M_d and CKM = U_uᴴ U_d.
- q₀ = 1.1099785827513808 (corpus proton-pinned value), and the band 1 < q ≤ 6/5 (corpus N5 orientation band).

## Candidates

Class K (charge conserving, [M, 1⊗K] = 0, so M = M_u ⊗ P₊ + M_d ⊗ P₋):
- K0  A ⊗ p(K) single term (includes A⊗1, A⊗K, A⊗Z, A⊗q^{cH}). Predicted: collapse for every A, p.
- K1  A ⊗ 1 + B ⊗ H (same class as A⊗K + B⊗K⁻¹, A⊗1 + B⊗Z, A⊗EF + B⊗FE). General minor formula.
  - K1a A = 1, B = N = diag(1,2,3) or label L = diag(3,5,7): relative coefficient λ not fixed by the corpus.
  - K1b A = word masses D, B = generation shift S + Sᵀ (lepton-ladder connector σ₀²): λ free.
  - K1c A, B in the S₃ commutant span{1, J} (Bring S₃ ⊂ S₅ democratic data): λ free.
Class X (weight changing):
- X1  E ⊗ S + F ⊗ T (off-diagonal E/F mixing between generations). Charge violating as a mass term; its square is
  K-conserving with M_u² = ST, M_d² = TS.
- X2  a·1 + (E⊗S + F⊗T)² (second-order / seesaw reading).
Class Δ (W a U_q(sl2) module; operator built from Δ(U_q); masses read from its K-conserving pinch Σ_w P_w M P_w):
- G1 (W = V₃, spin 1; generation g ↔ weight m = g − 2. Primary. Mirror m = 2 − g reported as secondary.)
  - G1-C0 pinch of Δ(C₀); G1-X pinch of Δ(C₀) − C₀⊗1 − 1⊗C₀; G1-R pinch of the monodromy Ř² = R₂₁R;
    G1-P pinch of the projector P_{3/2}.
- G2 (generation g ↔ the whole irrep V_{2g+1}, the corpus labels 3, 5, 7; quark (g, w) = |g, g⟩ ⊗ v_w.
  Primary: highest weight. Secondary: lowest weight |g, −g⟩.)
  - G2-C0, G2-X, G2-R, G2-P (P_{g+½}) as above, read on that vector.
  - G2-qtr partial quantum trace over V_{2g+1} of any Δ-equivariant operator. Predicted: scalar on V (collapse).
  - G2-tr ordinary partial trace over V_{2g+1} of P_{g+½}.

## Kill criteria (applied in this order; a candidate is reported at the first one it fails)
- KC1 free parameter: needs a continuous coefficient (or a function) not fixed by the corpus. Killed before computing.
- KC2 charge: the mass reading is not K-conserving. Killed.
- KC3 collapse: h₁₂ = h₂₃ = 1 identically in q. Killed.
- KC4 route 1: the array equals m_k · q^{2T₃ f(k)} with f a bare Cartan weight of the generation. Flagged, dropped.
- KC5 qualitative ordering, for all q in (1, 6/5] and at q₀: r₁ < 1 (u < d), r₂ > 1 (c > s), r₃ > 1 (t > b).
- KC6 (reported, not a kill): CKM ≠ 1. A survivor with CKM = 1 is labelled "incomplete".

## Data comparison (final block only, only for candidates that pass KC1–KC5)
Quantities at q₀: r₁ = m_u/m_d, r₂ = m_c/m_s, r₃ = m_t/m_b, h₁₂, h₂₃.
Reference values (MS-bar, quark-mass ratios at a common scale; PDG 2024 for r₁, r₂; r₃ at M_Z from
Xing–Zhang–Zhou arXiv:1112.3112): r₁ = 0.462, r₂ = 11.76, r₃ = m_t(M_Z)/m_b(M_Z) = 172.1/2.86.
Pass: every one of the five within a factor 1.25 of the reference. Otherwise fail. No candidate is changed,
re-weighted or selected after this block is run. If no candidate reaches this block, it is not run.
