# Preregistration: the forced shunt for every generator and character (2026-12-07)

Owner, 20:30Z: "It shouldn't be just one color choice. We should look at all of the representations and their characters. There's two dimensional three-dimensional."

Committed before the probe first runs.

**Claims (exact, no measured value).** Let X be a simple object of Rep U_q(g) and take its fusion graph, with κ_AB = N_AB the multiplicity of V_B in V_A ⊗ X. Let χ be any character of the fusion ring evaluated at a point z, so that Σ_B N_AB χ_B = χ_X χ_A.
1. Deep in the Weyl chamber every vertex has weighted degree dim X (classical dimension, multiplicities counted).
2. So the forced shunt is m² = χ_X(z) − dim X. For z = q^ρ (quantum dimensions) this is dim_q X − dim X.
3. Sources sit only where the degree is below dim X (near the walls), with charge (deg A − dim X)·χ_A.
4. For sl₂, X = V_k: m² = [k+1]_q − (k+1); the vertex V_n with n < k has degree n + 1 and carries the charge −(k − n)[n+1]_q.
5. Sign: for real q > 0, q ≠ 1, m² > 0; at q = 1 it is 0; for a unitary character (z on the unit circle) m² ≤ 0.

**Method.** sympy, symbolic q, exact. sl₂: X = V_k for k = 1..4, vertices V_0..V_12, Clebsch–Gordan. sl₃: X = V(1,0) (dim 3) and V(1,1) (dim 8, zero weight multiplicity 2), vertices (a,b) with a,b ≤ 5, tensor products by the weight/Brauer–Klimyk rule. Characters: quantum dims, and the Weyl character at a generic torus point θ (sl₂ only: χ_n = sin((n+1)θ)/sin θ), checked at θ = 2π/7 exactly via sympy.

**Pass:** every equality holds exactly on every vertex tested (sl₃ vertices whose tensor product leaves the tested box are skipped). **Fail:** any nonzero difference.
