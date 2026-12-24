# Preregistration (part 2): joint vertex plus edge-share test (written before the run)

Scope (a). Owner chose "Lean lemma then joint test" on the decision card, 2026-12-06 17:16Z. Nothing wired.

Setting. With o = tanh(ln q), z_D = q(1+o)/2 (Lean: `QOU.Core.BoostShareIdentity.two_mul_zD`). The one-sided weak vertex multiplier is (1+o)^-k (PR 12419, F_req = 0.824947 needed on Q). The edge-share jump is z_D -> 1/2, ratio 1/(2 z_D) = 1/(q(1+o)).

J1 Jump versus vertex. Prediction: 1/(2 z_D) = 0.8161 and (1+o)^-2 = 0.8205 agree to about 0.5 %, but this is because both are 1 - 2 eta + O(eta^2) (eta = ln q = 0.104), so the agreement is first-order and not independent evidence. Test: compare against decoy forms 1 - 2 eta + c eta^2 for c in {-2..2}: if the hit rate within 1 % of F_req is similar, J1 is null.
J2 Joint form for the fitted global share. s* = 0.5296 (a fit, size only, from the binding status table) versus s = z_D (1+o)^a q^b, a, b in {-2..2} (25 forms), hit within 1 %. Null by random log-uniform targets in [0.45, 0.65]. Prediction: hits not above null; s* is a fit so a hit would be a near-match only.
J3 Shared o. If both weak vertex and bulk share depend on the same o, a single q* must fit both targets. Test: q such that (1+tanh(ln q))^-2 = F_req, compared with q0 (and q such that z_D(q)... only the first is a single-target solve). Prediction: q_req differs from q0 by about 0.3 %, 1e6 pin sigmas, so no exact joint.
Stop: report all three; wire nothing.
