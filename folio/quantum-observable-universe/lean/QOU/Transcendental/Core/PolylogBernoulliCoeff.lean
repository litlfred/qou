import QOU.Core.PolylogZetaNeg
import QOU.Transcendental.Realisation.FactorialDividedPowerRealisation

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Bernoulli coefficients `ζ(−m)` and the terms of the Bernoulli tail

Re-exports `QOU.Core.PolylogZetaNeg` (`zetaNeg`, `zetaNeg_even_eq_zero`, `abs_zetaNeg`) and the
factorial-division reading (`tailTerm`, `tailTerm_succ_zero`, `tailTerm_zero_odd`) in
`QOU.Transcendental.Realisation.FactorialDividedPowerRealisation` (namespace `Polylog.BernoulliJet`
preserved).
-/
