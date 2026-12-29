# Preregistration: the flattening fix for the 2-loop invariant on manifolds with several cusps (2026-12-27)

Written and committed before the probe first runs.

## Diagnosis being tested

The probe `proton_loop_invariants_l12n2208` failed its gate G2. Its 2-loop value S₂ for L12n2208 depends on the labelling of the tetrahedra, but not on which edge equations are dropped. The code passes the flattening f = 0, f'' = B⁻¹ν. That satisfies the edge and meridian conditions but not, in general, the longitude conditions. In Dimofte–Garoufalidis, *The quantum content of the gluing equations* (Geom. Topol. 17 (2013), arXiv 1202.6268), the integrand is exp(−ħ^{1/2}/2 · xᵀB⁻¹ν + ħ/8 · fᵀB⁻¹Af) ∏ψ_ħ(xᵢ, zᵢ), with ν = Af + Bf'' for a combinatorial flattening, which also satisfies the peripheral conditions. The hypothesis is that the missing longitude conditions cause the dependence on labelling.

## Method

For each labelling, solve over the integers for a flattening (f, f', f'') with f + f' + f'' = 1 in each tetrahedron. Each edge sum must be 2, and each meridian and each longitude sum must be 0, for every cusp (SnapPy `gluing_equations()` rows). Use PARI `matsolvemod`. Pass that f to the same S₂ formula (`_s2_reference.s2`, HS = −1), with no other change.

## Gates, in order (stop at the first failure)

- **F1 (known one-cusp value).** m004 gives |c| = 11/216 for S₂'s √−3 coefficient, as before.
- **F2 (invariance on known multi-cusp manifolds).** m203 (2 cusps, the letter V's manifold) and m129 (the Whitehead link complement, 2 cusps) give the same S₂ for at least 3 labellings and 2 sets of dropped edges each.
- **F3 (the proton manifold).** Only if F1 and F2 pass: L12n2208 gives the same S₂ for at least 3 labellings. Report S₂ and S₃ exactly, and compare them with 12, the integer in question, under the same readings as the original prereg (c or 6c equal to ±12).

If F2 fails, the diagnosis is wrong and L12n2208 is not run. One try. A second method change needs a new preregistration.
