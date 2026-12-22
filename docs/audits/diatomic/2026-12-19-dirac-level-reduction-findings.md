# zf1b: the Dirac level formula as a reduction to the Coulomb ladder (Conditional, scope a)

Requested by the owner ("Try derivations", 2026-12-19). Bean qou-zf1b stays open.

## Literature first
Dirac (1928) and Darwin / Gordon (1928) solved the Dirac-Coulomb problem exactly; Sommerfeld (1916) gave the same level formula from the old quantum theory. The standard modern route squares the radial equation to a Coulomb form with `l(l+1)` replaced by `nu(nu-1)`, `nu = sqrt(kappa^2 - alpha^2)` (for example Bethe-Salpeter, sec. 14; Sakurai, Advanced QM, ch. 3). The corpus has no j-dependent level formula (zfm0 narrowing note: "Dirac fine structure", 0 hits).

## What is proved
`QOU/Core/DiracCoulombLevelReduction.lean` (commutative ring, division-free, no sorry, standard axioms): given
- (H1) the squared radial equation has the Coulomb form with `nu^2 = kappa^2 - alpha^2`, `kappa = +-(j + 1/2)` (imported from Dirac);
- (H2) the Coulomb ladder `E alpha = p N`, `p^2 = 1 - E^2`, `N = n_r + nu`, the same degree -2 against degree -1 balance as `prop:rydberg-scale-balance` with `n` shifted to `N`,

then `E^2 (N^2 + alpha^2) = N^2`, i.e. `E = (1 + alpha^2/N^2)^(-1/2)`; and `(kappa - nu)(kappa + nu) = alpha^2`, so `N = n - delta` with `delta = kappa - nu`.

## What is not
H1 is imported, not derived: the corpus has no radial Dirac-Coulomb equation, no spin-orbit operator and no origin for `kappa = +-(j + 1/2)` on the self-square. H2 is the existing balance law with a non-integer index, which is also an input. So this reduces the fine-structure formula to those two named inputs and derives nothing about them. The numerical check of the resulting formula is PR 15868 (P1, P2 pass); the +0.23 % NIST residual is untouched. Conditional only, never Derived.

## Addendum: H2 reduced to a Casimir value (same day)
The balance law (`prop:rydberg-scale-balance`) gives the level `-c^2/(4K)` for degree -2 coefficient `K = tau (4C + 1)`, in the identity `(2K - c s)^2 = 4K(K - c s) + (c s)^2` (`balance_square`). In hydrogen units (`2 K = N^2`, coupling `c = E alpha`, level `-p^2/2`) it gives `(pN)^2 = (E alpha)^2` (`ladder_from_balance`), which with `E^2 + p^2 = 1` gives the Dirac level formula (`dirac_level_of_sq`). So H2 is no longer a separate ladder assumption: it follows from the balance law once the Casimir takes the value `4 C_eff + 1 = (n_r + nu)^2` (H2'). The `n^2 = 4C + 1` of the corpus holds for any real `C`, so a non-integer `N` is allowed; but that `C_eff` takes this value is the same open input as `kappa = +-(j + 1/2)` on the self-square, which the zero-fit benchmarks thread is working on (spin-orbit sign). Still Conditional.

## Addendum 2: pulled back to the vacuum odd Dirac operator (owner: "pull back that statement to vacuum and derive there")
The corpus odd Dirac operator (`D o D = Delta_0 + Delta_1`, dynamics-of-the-vacuum) restricted to the radial pair `x_+ = d + a`, `x_- = -d + a` over a ring with a derivation (`minus_plus`, `plus_minus`, lean-direct exit 0) has Laplacian blocks `-d^2 + (a^2 -+ d a)`. With the Coulomb superpotential `a = kappa t - beta` (`t = 1/r`, `d t = -t^2`) the inverse-square coefficients are exactly `kappa(kappa+1)` and `kappa(kappa-1)` (`channel_upper`, `channel_lower`). So the two orbital channels `l = kappa` and `l = kappa - 1` of one `j`, with `kappa = +-(j + 1/2)`, come out of the vacuum operator pair: the j-dependence is the superpotential coefficient, not a separate spin-orbit input at `alpha = 0`.
Still open, and not claimed: (i) the coupling term. The squared Dirac-Coulomb system has coefficient `kappa^2 - alpha^2 +- kappa`, not `nu (nu +- 1)`; passing to `nu` needs the constant (Johnson-Lippmann) rotation of the pair, not done here. (ii) Why the vacuum pair carries a Coulomb superpotential with integer-or-half-integer `kappa` fixed by `j`, rather than any real `kappa`. Conditional only.

## Addendum 3: the coupling term (Johnson-Lippmann step), entry identities
The first-order radial pair is `d y = (t N + C) y`, `N = [[-kappa, alpha], [-alpha, kappa]]`, `C = [[0, E+1], [-(E-1), 0]]`. Proved (entrywise, ring level): `N^2 = nu^2 I` for `nu^2 = kappa^2 - alpha^2`, and `(X - nu(nu-1))(X - nu(nu+1)) = 0` for `X = nu^2 I - N`, so the `t^2` coefficient of the squared system has eigenvalues `nu(nu-1)`, `nu(nu+1)`. This replaces H1's imported "Coulomb form with nu(nu-1)" by the first-order Dirac system. Not formalised: the differentiation step giving the `t^2` coefficient `N^2 - N`, and the diagonalising rotation. The first-order system itself (N and C) is still imported; so H1 shrinks to "the radial pair is `d y = (tN + C) y`", with `kappa = +-(j+1/2)` from the vacuum pair (Addendum 2). Conditional only.

## Addendum 4 (2026-12-22): the differentiation step, formalised
`QOU/Core/DiracCoulombLevelReduction.lean`, section `Squared` (sorry-free; axioms propext, Classical.choice, Quot.sound). Over any commutative ring with a derivation `d` and `d t = -t^2`, with constant pencils `N`, `C` of any size: if `d y = (t N + C) y` then `d (d y) = (t^2 (N^2 - N) + t (N C + C N) + C^2) y` (`squared_system`). For the Dirac-Coulomb pencil `N C + C N = -2 alpha E` and `C^2 = 1 - E^2` are scalars (`pencil_cross`, `pencil_const`), so the squared system is `d (d y) = (t^2 (N^2 - N) - 2 alpha E t + (1 - E^2)) y` (`dirac_coulomb_squared`): a Coulomb equation whose only matrix coefficient is the inverse-square one, with eigenvalues `nu (nu -+ 1)` by Addendum 3. So H1 now reads only "the radial pair is `d y = (t N + C) y`". Still open: the diagonalising (Johnson-Lippmann) rotation as a Lean statement, and why the vacuum pair carries this pencil (Addendum 2, item ii). Conditional only.
