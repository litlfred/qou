# Yukawa-folded edge well and depth needed for the 126 level, closure test (frozen before the run)

Follow-up of PRs 12343, 12360, 12362. Scope (a), nothing wired, nothing Derived.

## Literature first
Bohr-Mottelson vol. 1 ch. 2 (a diffuse edge acts like the l^2 term of the modified oscillator, Nilsson); Woods-Saxon/folded-Yukawa wells (Moeller-Nix, Strutinsky) as the standard realistic shape; corpus production term computations/nuclear_shell_term.py (uniform ball folded with a normalised Yukawa of range lambda_bar_pi/2, closed-form shape `fold_shape`). Corpus audits of PRs 12343 (closure window C/D 2.18 to 22.7), 12360 (Dirichlet ball at most 3 hits; C is the l.s coefficient, (q0-1)/2 = kappa), 12362 (Neumann ball 0 hits; finite sharp well with depth E_F reaches 28, 50, 82 only).

## Fixed method
1. Potential V(r) = -V0 F(r)/F(0), F the closed-form folded-Yukawa shape of the production term (range 1/2 in units of lambda_bar_pi, radius R = A^(1/3) lambda_bar_pi). V0 = E_F = (1/2)(9 pi/8)^(2/3) in units hbar^2/(m lambda_bar_pi^2) (rho = 3/(4 pi lambda_bar_pi^3)); no binding term, nothing measured.
2. Radial equation by a second-order finite-difference matrix (grid step h, outer box R + 6 lambda_bar_pi), eigenvalues by mpmath eigsy at mpf precision; only E < 0 states are kept as bound. Discretisation error is O(h^2), not exact; robustness check: hit counts at h = 1/10 and h = 1/20 for A = 40, 100 must agree, else the case is reported as unresolved.
3. Energies in hbar omega (corpus hbar omega = (5/4)(3/2)^(1/3) A^(-1/3) in the same units), add C (l.s) with C in {0, -(q0-1), -(q0-1)/2}. Closure criterion of PR 12343 (7 largest gaps with cumulative filling <= 184, hits against 2,8,20,28,50,82,126). A in {40, 100, 208}.
4. Depth for 126: for A = 208 and C = -(q0-1), the smallest depth in the grid V0 = f E_F, f in {1.0, 1.1, 1.2, 1.3, 1.5, 2.0}, at which the well binds at least 184 states, and the hits at each f. This is a sensitivity table, labelled exploratory: the depth source is not derived, and the production depth E_F + B_pre/A uses a binding term, so is not used here.

## Predictions
P1 With depth E_F the folded edge does not bind the 126 level at A = 208 (fewer than 126 + the next gap's states) and scores <= 5 hits. P2 The folded edge does not change the verdict of PR 12362 that full C >= half C in hits at every A. P3 Deepening to f = 1.3 binds the 126 level at A = 208 but does not reach 6 hits for lack of the 126 gap being among the 7 largest. Decision: any case with >= 6 hits is reported as a coincidence with its depth, not a derivation of D; any resolved miss is reported as scope (a).
