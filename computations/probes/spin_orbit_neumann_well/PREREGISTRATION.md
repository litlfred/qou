# l-resolved derived surface: Neumann ball and finite-depth well, closure test (frozen before the run)

Follow-up of PRs 12343 and 12360 (issues 12342, 12359). Scope (a), nothing wired, nothing Derived.

## Literature first
Bohr-Mottelson vol. 1 ch. 2 (flat-bottomed well, l^2 term imitates it); Mayer / Haxel-Jensen-Suess; Nilsson modified oscillator. Corpus: PR 12323 audit (the cell complex gives the Neumann sign; Weyl law l-blind); PR 12360 audit (Dirichlet ball at most 3 hits; convention: C is the l.s coefficient, C = -2 kappa, so (q0-1)/2 = kappa is half the corpus C, hence N43's factor 2 is Nilsson's kappa = -C/2 and not an underived halving); PR 12343 audit (closure window C/D 2.18 to 22.7).

## Questions and fixed method
1. Neumann ball (derived sign): levels E = x^2 hbar^2/(2 m R^2), x = n-th positive zero of j_l'(x) (for l = 0 the first zero beyond x = 0 of j_0' = -j_1). Zeros isolated by sign changes of j_l' on a fine grid, each interval refined by halving to width < 1e-25, evaluated at 60 and 80 digits with equal signs required; completeness certified by interlacing with the zeros of j_l (exactly one Neumann zero between consecutive Dirichlet zeros). Honest status: sign-change isolation certifies one zero per interval, not that an interval holds only one; the interlacing count closes that.
2. Finite-depth sharp spherical well, depth V0 = corpus E_F(rho = 3 / (4 pi lambda_bar_pi^3)) only (no binding term, nothing measured), radius R = lambda_bar_pi A^(1/3): bound levels from the matching condition u J_{l-1/2}(u) K_{l+1/2}(w) + w K_{l-1/2}(w) J_{l+1/2}(u) = 0, w = sqrt(U^2 - u^2), U^2 = (9 pi/8)^(2/3) A^(2/3), same isolation. (Folded-Yukawa shape not used: scope.)
3. Energies in hbar omega with corpus hbar omega = (5/4)(3/2)^(1/3) hbar^2/(m lambda_bar_pi^2 A^(1/3)); add C (l.s) with C in {0, -(q0-1), -(q0-1)/2}. Closure criterion of PR 12343 (7 largest gaps with cumulative filling <= 184, hits against 2,8,20,28,50,82,126), A in {40, 100, 208}. The closure test is the D/C-window test: >= 6 hits is the window.

## Predictions
P1 Neumann ball with C = 0 gives <= 3 hits. P2 the Neumann ball reaches >= 6 hits for C = -(q0-1) at A = 208 only if its implied D/C lies in 2.2 to 22; I predict it does NOT reach 6 at any A, C. P3 the finite-depth well reaches >= 6 hits at no A with the corpus C. P4 for both, the full C = -(q0-1) scores at least as many hits as the half C at every A (the 1/2 is not favoured).
Decision: if any case reaches >= 6, report it as a coincidence with the surface sign status (Neumann derived, finite depth uses a corpus depth only), not as a derivation of D.
