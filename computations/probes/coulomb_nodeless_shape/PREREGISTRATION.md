# Coulomb shape above A = 16: nodeless q-Bessel shells (bean qou-jn4w, brief "Coulomb shape A ≥ 5")

Written 2026-12-04 before any number in this folder was computed.

## Literature first

- The production Coulomb shape is derived for A ≤ 16 only: the q-Hankel 0s density (f = 0.520011,
  PR #9665) and the p-shell f(Z) for 3 ≤ Z ≤ 8 (`coulomb_pshell_shape_probe.py`, wired 2026-12-03).
  Above that the uniform ball f = (3/5)^{3/2} is imported.
- Classical shell-model charge densities (Elton 1961; de Vries, de Jager, de Vries 1987 tables)
  show that the oscillator shells beyond 0p fill 1s0d, 1p0f, ..., i.e. orbitals with radial
  nodes. Hofstadter's charge distributions are close to a Fermi shape with surface thickness
  about 2.3 fm, for which f differs from the ball by a surface correction of order (a/R)².
- The corpus construction (ν = l + ½, Hahn–Exton J_ν on the 1/q₀ Jackson lattice at n = 0) has
  no radial quantum number: it gives only nodeless orbitals 0s, 0p, 0d, 0f, 0g, ...

## Test D10 (no constant chosen)

Same construction as the p-shell probe, extended: protons fill the nodeless orbitals in order of
l, 2(2l + 1) per l (0s 2, 0p 6, 0d 10, 0f 14, 0g 18, 0h 22), each at n = 0, ν = l + ½. Density
= occupation-weighted mean of the normalised orbital densities; f := E·r_rms (unit charge), as
in CoulombShellShapeFactor.lean. Computed for Z = 3..50. Comparison only: AME2020 mirror
displacement energies for sd and pf mirrors (¹⁷O/¹⁷F, ²⁹Si/²⁹P, ³⁹K/³⁹Ca, ⁴¹Ca/⁴¹Sc) with the
production radius, as in the p-shell probe.

Predictions:
- P12: for every Z in 9..50, f(Z) lies strictly between the ball 0.4648 and the thin-shell
  limit 0.5, and f(Z) is not monotone toward the ball (it rises inside each l-shell as charge
  moves outward, then falls when a new l opens... reported as measured).
- P13: the nodeless filling does not improve the mirror displacement energies against the
  ball (same direction as the p-shell result, where every split got worse).
- P14 (scope): since the nodeless filling disagrees with the oscillator order past Z = 8 (1s
  enters at N = 2), any wiring needs a radial-node rule the corpus does not have. Recorded as
  a Reading; nothing is wired.
