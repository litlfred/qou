# Preregistration: a radial-node rule for the q-Bessel shells, tested on sd/pf mirrors and σ

Written 2026-12-11, before any code for this test exists or runs. Owner card tap 20:53Z
("Radial-node rule for q-Bessel"); see `docs/coordination/owner-rulings.md`. Beans qou-usft, qou-fcct,
qou-jn4w. Exploratory: nothing is wired.

## The rule (fixed now)

The corpus orbital for angular momentum l is the Hahn–Exton function J_ν(p^k; p²), ν = l + ½,
on the Jackson lattice r_k = p^k, p = 1/q₀, with weights p^{2k} J_ν(p^k)² (PR 11336 D10, "n = 0").
q-Hankel orthogonality (Koornwinder–Swarttouw 1992),
Σ_k p^{2k} J_ν(p^{k+n}) J_ν(p^{k+m}) = p^{−2n} δ_{nm}, makes the dilates J_ν(p^{k+n}), n ∈ ℤ, an
orthogonal family at fixed l. **Rule:** the radial state (n_r, l) is the dilate with n = n_r
(weights ∝ p^{2k} J_ν(p^{k+n_r})², normalised to 1). So n_r = 1 is larger than n_r = 0 by
the factor q₀ in every radius. This is the `n_shift` already present in
`coulomb_nodeless_shape_probe.orbital`. The sign (n = +n_r, outward) is fixed here, before
any run, because radially excited states are the more extended ones. The other sign is not
computed.

Filling: Mayer–Jensen order 0s½, 0p3/2, 0p½, 0d5/2, 1s½, 0d3/2, 0f7/2 (orbital labels
only; densities depend on (n_r, l)). Density = occupation-weighted mean of normalised orbital
densities, f = E·r_rms (unit charge), as in D10.

## Checks

- **N0 (sanity):** Σ_k p^{2k} J_{1/2}(p^k) J_{1/2}(p^{k+1}) vanishes to the working precision.
- **N1 (mirrors):** for ¹⁷O/¹⁷F, ²⁹Si/²⁹P, ³⁹K/³⁹Ca and ⁴¹Ca/⁴¹Sc (AME2020, comparison
  only; production radius cell), the mean |error| of the mirror displacement with the node
  rule is below the uniform ball's.
- **N2 (σ):** for the Z = 20 closed density (0s² 0p⁶ 0d¹⁰ 1s²), take κ₄ = ⟨r⁴⟩/⟨r²⟩².
  For a Helm density with s = σ²/R₀², ⟨r²⟩ = R₀²(3/5 + 3s) and ⟨r⁴⟩ = R₀⁴(3/7 + 6s + 15s²).
  So s solves a quadratic in closed form, and κ₄ must lie in [25/21, 5/3] for a solution to
  exist. With R₀ = c_fcc·λ̄_π·40^{1/3} (law H's half-density core), σ = √s·R₀. σ counts as
  derived if it is within 15 % of law H's anchored σ = 0.5879 λ̄_π. If κ₄ is outside the
  Helm range, N2 fails structurally.

No constant is tuned after the run. Negatives are scope-(a).
