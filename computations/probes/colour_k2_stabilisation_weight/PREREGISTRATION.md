# Preregistration: colour k=2 stabilisation weight z_k (B2 partner item P3)
Date 2026-12-12. Written BEFORE any compute. Part of the B2 split with the bond-angle thread (their prereg: /mnt/project-files/exact-angles/b2-colour-k-cabled-markov-tower-prereg-2026-12-12.md; they take P1, P2; this thread takes P3).

Setting. Hecke algebra H_N(q), sigma eigenvalues q and -1/q, Ocneanu (Markov) trace with weights y_lambda from the sl_N parametrisation, u = q^N free, stabilisation weight z = u(q-1/q)/(u-1/u) (corpus: [N] z = q^N; convention D is N=2, z = q^3/(q^2+1)... at q^2 = u, z = q^2/[2]).
Colour projector P = (sigma + 1/q)/[2] on 2 strands (k=2). Normalised cabled trace tr_2(beta) = tr(cable_2(beta) P^{(x)n}) / tr(P)^n, beta in B_n, cable_2(sigma_i) = the four-crossing block sigma_{2i} sigma_{2i-1} sigma_{2i+1} sigma_{2i}.

Derived (not fitted) prediction. From B4 (tau_k = [k+1]/[2]^k = tr P at N=2) and the single-strand weight z, the cable weight is
  z_k = z^k q^{k(k-1)} / tau_k   (k single-strand stabilisations, k(k-1) internal self-crossings of the cable, projector dimension).
At N=2 this is z_k = q^{k(k+1)}/[k+1]; at general u it equals theta_k / dim_q(Sym^k) with theta_k = u^k q^{k(k-1)}, dim_q(Sym^2) = [N][N+1]/[2]. For the negative stabilisation the prediction is z_k^{-1} replaced by the inverse-crossing value (z_k)^{-1}-type: theta^{-1} q-dimension ratio, i.e. z_k^{-} = theta_k^{-1}... computed as the same ratio with sigma^{-1}; stated prediction: z_k^{-} = u^{-k} q^{-k(k-1)} ... times dim ratio is NOT assumed; the run reports the measured ratio and compares with the stated candidate theta_k^{-1} * (dim_q correction) as a Reading only.

Claims.
 P3a: for k=2, n in {1,2,3}, several words beta in B_n, the ratio tr_2(beta sigma_n)/tr_2(beta) is independent of beta (exact Markov-II holds with a scalar).
 P3b: that scalar equals z_2 = theta_2/dim_q(Sym^2) above, at N=2 (q^6/[3]) and at generic u.
 P3c: same for sigma_n^{-1} with a beta-independent scalar.
Exact arithmetic (Fractions over rational q, u; several values of q as a stand-in for generic q; Young seminormal irreps of H_8). Falsified if the ratio varies with beta (report the residual) or disagrees with z_2 (report both). No float64. Nothing wired, no Lean class unless all hold, and a Lean class would take hypotheses not the conclusion.
Backups if P3b fails: report the true scalar and test candidates z^2 q^2/tau_2 (no q-dim correction), z^2/tau_2, z^2 q^4/tau_2.
