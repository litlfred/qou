# Preregistration: does pairing over higher shells raise the α formation factor of ²¹²Po?

Bean `qou-o6v0`. Committed before the code. **Not blind:** the result with shells 5 and 6 (0.0061) and the
needed value (0.118) were known.

## Rule

* ²¹²Po and ²¹⁴Po on a ²⁰⁸Pb daughter with filled oscillator shells: protons may use shells `a ≥ 5`,
  neutrons `b ≥ 6`, both up to a cutoff `M`.
* Every orbit `(n, l, j)` of a shell has the energy `(1, C_K, D)` of the production arm, by the same
  centroid formula, also above its 30 subshells. This is an extrapolation of that formula.
* Constant gap `(3/2) w_tet/√A`, BCS occupations over all orbits up to `M`.
* At `N = 2(a + b)` quanta the α state is one state, so shell pairs with equal `N` add **as amplitudes**:
  `T_N = Σ_{2a+2b=N} √(m(a,b) · share(2a, 2b)) · f_a · g_b`, with `m(a,b) = N!/(a!² b!² 4^N)` and
  `f_a = F_a/√P_a` as before, all signs taken equal (the most favourable case).
* `S = Σ_N T_N² / w(N)`, `w(N)` the proved weight `AlphaPauliWeight.weight` with the same shells
  allowed and no cutoff.

## Predictions

* H1: with `M = 6` the ²¹²Po value agrees with the `(5, 6)` part of the earlier probe to within 10 %.
* H2: from `M = 6` to `M = 12` the ²¹²Po value rises by less than a factor 2.
* H3: it stays more than a factor 5 below 0.118.

If H2 and H3 hold, a constant gap over higher shells is not the missing part.
