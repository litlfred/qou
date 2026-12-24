# Preregistration: how much does a soft edge of the well lower the needed α formation factor?

Bean `qou-o6v0`. Committed before the code. **Not blind** to the half-lives or to the sharp-edge values
(0.0091, 0.118, 0.172, 0.235, 0.217, 0.280). No soft-edge value was computed before this file; a rough
estimate by hand gave about two powers of ten at the pion length below.

## Rule

* Attraction `−V₀/(1 + exp((r − R)/a))`, `R` the touching radius of the sharp rule, unchanged. Coulomb
  energy of a uniform ball of radius `R` inside, `2Z_d αħc/r` outside. Nuclear `Q`.
* `V₀` is fixed by the Pauli node count: 22 quanta, 11 interior nodes, so the phase from the centre to the
  first turning point is `(11 + 3/4)π`. Nothing is adjusted to a half-life.
* Half-life from the same semiclassical formula: crossing time over transmission.
* `a` runs over 0.1, 0.2, …, 0.8 fm. **`a` is not derived.** One value is singled out beforehand: half the
  pion length, `ħ/(2 m_π c) = 0.707 fm`, the range of two-pion exchange.

## Predictions

* F1: as `a` falls to 0.1 fm the needed `S` comes within 0.3 dex of the sharp-edge value.
* F2: the needed `S` falls as `a` grows, for all six emitters.
* F3: at half the pion length it is 1 to 3 powers of ten below the sharp-edge value.
* F4: the fall differs by less than 0.4 dex between emitters, so the ratio of ²¹²Po to ²¹⁰Po keeps its size.

If F3 holds, the edge of the well matters as much as the pairing does, and the shortfall found for ²¹²Po
cannot be read without it.
