# Results: Claim S for odd-L channels (bean qou-w1dk, route 1, step 1)

Preregistration `PREREGISTRATION_w1dk_route1_odd_L_channels.md` (4704961044). Probe `w1dk_route1_odd_L_claim_s_probe.py`; output `w1dk-route1-odd-L-claim-s.result.json`. `selected = "none"`. Matrices have integer entries in float64 (all below 2^53); the final test snaps the least-squares coefficients to half-integers and checks the identity with exact-zero residual (least-squares residuals alone were about 1e-14).

**Claim S holds for n = 2, 3, 4 nucleons (all 4 channels, exact residual 0).** The pair sum over all pairs of 16·P_ST equals c₀·1 + c_S·S² + c_T·T² + c_G·G², with S² = 4S(S+1), T² = 4T(T+1), G² the SU(4) Casimir operator Σ_ab(Σσ_aτ_b)². The coefficients of S², T², G² are the same for every n tested:

| channel (S,T) | parity of L | c_S | c_T | c_G |
|---|---|---|---|---|
| (1,0) | even | +1/2 | −3/2 | −1/2 |
| (0,1) | even | −3/2 | +1/2 | −1/2 |
| (0,0) | odd | −1/2 | −1/2 | +1/2 |
| (1,1) | odd | +3/2 | +3/2 | +1/2 |

(The identity coefficient c₀ depends on n, e.g. for (0,1): 18, 31.5, 48 at n = 2, 3, 4.)

**Consequence.** Odd-L weights w₀₀, w₁₁ add to the same three operators; no new shape appears, as the Wigner supermultiplet literature says. The odd-L channels enter the T² coefficient with weights −1/2 and +3/2, so for weights (w₀₀, w₀₁, w₁₀, w₁₁) the total T² coefficient is (−w₀₀ + 3w₁₁ + w₀₁ − 3w₁₀)/32 × 4 (unit: 16·P normalisation). Whether T(T+1) or the C₄-driven T(T+4) shape dominates in the lowest supermultiplet is a ratio of these linear combinations, not a derived number.

**Not done / limits (scope a).** Checked on 2 to 4 nucleons in spin-isospin space only; the spatial antisymmetry of odd-L pairs and the many-body Pauli constraint on the lowest supermultiplet are not enforced. The odd-L weights w₀₀, w₁₁ are not derived anywhere in the corpus; the stop rule applies: deriving them is the open item, and nothing is chosen here.

**For qou-w1dk.** Route 1 cannot select D(D+4) by structure alone. It reduces to one question: derive w₀₀ and w₁₁ (range and exchange of the corpus pair weight) without data. That is a new, separate derivation; I have not started it.
