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
