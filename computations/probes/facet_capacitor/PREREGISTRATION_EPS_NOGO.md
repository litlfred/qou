# Preregistration: epsilon is not derivable from corpus objects (scope-(b) scale no-go, bean qou-fcep)

Committed before the Lean file is written. Builds on the facet-capacitor audit, Addenda 3 (S1: transfer depends on eps/g only),
4 (g is the circumcentre separation under premise D) and 6 (E1: eps_eff/eps = 1 exactly, eps only converts charge to potential).

## Claim
In the facet-capacitor model every energy-valued quantity (stored energy U = Q^2/(2C) with C = eps A/g, the fixed-charge facet
force F = Q^2/(2 eps A) and the transfer of Addendum 6) is a function of Q^2/eps, A and g. So the map
(eps, Q^2) -> (s eps, s Q^2), s a unit, preserves every energy-valued quantity, while it moves eps. Hence no set of
energy-valued corpus identities (all corpus binding and transfer statements are in E0 units) can single out eps: eps is fixed
only together with a named charge unit, which is a premise (Reading), not a derivation.

## Lean (to be compiled by the Lean lane)
`QOU.Core.FacetCapacitorScale`: division-free relations 2 eps A U = Q2 g and 2 eps A F = Q2 over a commutative ring, and the
theorems that (s eps, s Q2) satisfies both with the same U, F; and that two values eps != eps' are both compatible with the same
(U, F, A, g) whenever s is a unit with s eps = eps' (non-identifiability).

## Bar
The claim is exact. If any corpus energy identity is found that is not a function of Q^2/eps (for instance one that uses the
potential V = Q/C in energy units without a charge unit), the no-go is restricted to the energy-valued quantities and the
audit says so. Scope (b) for "eps fixed by energy-valued corpus identities"; does not touch a named charge-unit premise.
