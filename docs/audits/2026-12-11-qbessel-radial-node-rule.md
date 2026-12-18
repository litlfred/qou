# q-Bessel radial-node rule: mirrors improve, σ comes out twice too large

**Date:** 2026-12-11 · **Owner tap:** 20:53Z, "Radial-node rule for q-Bessel" (owner-rulings row of the same date) ·
**Beans:** qou-usft, qou-fcct, qou-jn4w ·
**Preregistration:** `computations/probes/qbessel_radial_node_rule/PREREGISTRATION.md` (commit caebeba4361, before any code) ·
**Probe:** `qbessel_radial_node_rule_probe.py`, witness `qbessel-radial-node-rule.witness.json`.
Exploratory, nothing wired; AME2020 is comparison only.

## Rule

The radial state (n_r, l) is the q-Hankel dilate J_{l+½}(p^{k+n_r}; p²) of the nodeless
orbital, p = 1/q₀, and is larger by q₀ in every radius. Orthogonality of states with the same l
is already proved in Lean, with no sorry and no custom axiom:
`QOU.Transcendental.Nuclear.QHankelReal.qhankel_orthogonality_int`
(`QHankelOrthogonalityAndInversionReal.lean`). It states
Σ_k (p²)^k F(k+m) F(k+n) = 0 for m ≠ n, with t = p^ν ∈ (0, 1] for ν = l + ½. The rule's
states are exactly these shifts, with m = n_r.

## Results

- **N0 held, on the second run.** The first run summed the overlap on k ∈ [−60, 120) and
  got −1.1e-15, failing the 1e-15 gate. The norm on that window was short by the same
  amount, 1.2e-15, so the window was too narrow, not the orthogonality. On [−90, 200) the
  overlap is −1.5e-26 and the norm is 1 to 40 digits. Only the window changed.
- **N1 held**: mean |error| of the four sd/pf mirror displacements, at the production q₀² cell:

| pair | AME (MeV) | ball | nodeless (D10) | node rule |
|---|---|---|---|---|
| ¹⁷O/¹⁷F | 3.543 | −12.9 % | −6.2 % | −6.2 % |
| ²⁹Si/²⁹P | 5.725 | −21.0 % | −13.7 % | −12.7 % |
| ³⁹K/³⁹Ca | 7.307 | −23.9 % | −18.4 % | −18.3 % |
| ⁴¹Ca/⁴¹Sc | 7.278 | −20.9 % | −16.2 % | −16.1 % |
| mean | | 19.7 % | 13.6 % | **13.3 %** |

  Most of the gain over the ball comes from the q-Bessel shape itself. The node rule adds
  0.3 points, because the 1s dilate is only q₀ ≈ 1.11 times larger than 0s. Every row is
  still too small. That is the q₀² cell, which law H says is right only at A = 3.
- **N2 failed**: the Z = 20 density has κ₄ = ⟨r⁴⟩/⟨r²⟩² = 1.5177, inside the Helm range
  [25/21, 5/3]. So σ/R₀ = 0.3969 (closed-form quadratic). With R₀ = c_fcc·λ̄_π·40^{1/3}
  that is σ = 1.914 × law H's σ, about 1.59 fm. Helm fits to Ca give 0.8–1.0 fm.

## Reading

The rule is well defined and orthogonal, and it helps the mirrors slightly. But the
q-Bessel densities are too diffuse to give the nuclear surface. Their fourth moment says the
surface is twice law H's, and law H's anchored σ already matches the Helm fits. So σ is
still not derived. A surface this soft is what you get when every orbital spreads over
many lattice shells with ratio q₀. A sharper surface would need an orbital family whose
dilation step is larger than q₀, which is a different definition and is not proposed here.

## Re-check against main, 2026-12-18

- #13991 found that `mirror_displacement_mev` now defaults to the q₀² cell. This probe
  already states the q₀² cell, so its table is unchanged.
- #15305 proves the shape-factor ordering ball < Gaussian < q-Hankel < exponential
  (5√3/16) over a ring. That agrees with the shape-matching note. It also proves the
  two-error guard: a pure Coulomb displacement at an undersized radius can mimic an
  omitted charge-symmetry-breaking term. The uniform −6 to −18 % shortfall in the mirror
  table has the sign of the known Nolen–Schiffer anomaly (Nolen & Schiffer, Annu. Rev.
  Nucl. Sci. 19 (1969) 471). Part of the remaining miss is expected to be strong CSB, not
  shape, so no shape conclusion is drawn from its size.
- #14249 (three calibration lengths, no free scale) agrees with the σ verdict. The
  q-Hankel and q-Jacobi profiles carry no length, so σ needs an outside length.
