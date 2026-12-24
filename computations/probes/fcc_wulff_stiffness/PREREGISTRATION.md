# Preregistration: large-A missing-bond stiffness of the FCC lattice (gap 1)

Written 2026-12-15 before any check below is run. Diagnostic only: no measured value, nothing fitted, nothing wired.

## Claim under test (derived by hand first)

Shape (the one PR 14459 selects with): r(x) = R(1 + a0 + α P2(u·x)), a0 = −α²/5 (volume kept to O(α²)).
Functional: F(Ω) = Σ over the 6 FCC nearest-neighbour axes d of P(Ω, d), P the area of the shadow of Ω on d⊥.
(Offset-averaged missing-bond count = n Σ_e vol(Ω \ (Ω − e)) = n Σ_e |e| P(Ω, ê) + O(R^0)·... , so κ_raw → κ_F.)

Prediction: κ(u) := F''(0)/F(0) = 4/5 + (39/64)(u_x⁴ + u_y⁴ + u_z⁴ − 3/5), i.e.
<100> 167/160 = 1.04375, <110> 473/640 = 0.7390625, <111> 51/80 = 0.6375; any orientation average exact to degree 4
(Lebedev-26 included) = 4/5. For a volume-preserving spheroid instead: κ = 4/5 + (3/16)(Σu⁴ − 3/5).

## Checks and pass rules

C1 (continuum, independent route). Compute F(α) for the Legendre shape by direct numerical integration of each shadow
area (polar boundary of the projected body, 2000+ angles, convex hull of the projected surface mesh not used; support
function maximised numerically on a fine mesh) at α = ±0.01, ±0.02; Richardson second difference. Pass: |κ_num − κ_pred| < 2e-3 on all three axes.
Same for the spheroid. Pass: same tolerance.

C2 (lattice, fixed shape, not rank-selected). FCC lattice D3 (integer points, even coordinate sum), NN vectors
(±1,±1,0) perms. Missing count M(Ω) = Σ_x∈Ω Σ_e 1[x+e ∉ Ω], averaged over offsets on a K³ grid of [0,2)³.
Radii R (lattice units) 8, 12, 16, 24; α = ±0.1, 0. κ = (M(α)+M(−α)−2M(0))/(α² M(0)).
Pass: the κ for each axis moves toward the prediction as R grows, and at R = 24 lies within 0.05 of it;
ordering κ<100> > κ<110> > κ<111> at R ≥ 16.
Fail of C2 with pass of C1 is read as: the lattice limit differs from the shadow-area functional (the identity
above wrong) or converges slower than R^-1; recorded, not tuned.

## Amendment 1 (before the runs it governs)

C1 passed (|κ_num − κ_pred| ≤ 2e-5, both shapes). C2 on a 4³ offset grid at R = 8–24 is dominated by cubature noise
(κ swings by ±1 between R). That grid is not the uniform offset average the identity needs. Added runs: K = 8 and
K = 12 offset grids at R = 16, 24, 32, same pass rule, compared with the continuum κ at the same finite α = 0.1
(1.0028 / 0.7283 / 0.6261). Read: if the K = 12 error at R = 24 is ≤ 0.05 the C2 pass stands; if errors fall with K
but not with R, the residual is cubature, not the limit.
