*Part 1* (`mul_inv_gen`, `inv_isHeckeGen`, `sign_sq`). $s(s - h) = s^2 - hs = 1$; $(s - h)^2 = -h(s - h) + 1$ by the same relation; $(2s - h)^2 = 4(hs + 1) - 4hs + h^2 = h^2 + 4 = [2]_q^2$.

*Part 2* (`carrier_bar_parts`, `carrier_triple_bar_odd`). Both $s$ and $s - h$ have the Hecke normal form $x^n = a_nx + b_n$ with closed-form coefficients in $q$ and $q^{-1}$ (`pow_eq_heckeCoeff`, `heckeCoeff_closed`); subtracting and adding the two normal forms at $n = 2k$ and multiplying by $[2]_q$ gives the identities. The triple product follows by multiplying three instances. The triple product follows by multiplying three instances.

*Part 3* (`four_carrier_channel_independent`). Each factor changes sign, and there are four.

*Part 4* (`two_not_isUnit_of_hom_int`). A unit maps to a unit, and $2$ is not a unit of $\mathbb Z$.

*Part 5* (`three_carrier_no_vacuum`). Clebsch–Gordan for quantum integers, checked through Chebyshev polynomials in $x = q + q^{-1}$.
