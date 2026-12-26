# Topological susceptibility of the SU(3) lattice weight: what holds at strong coupling

Date: 2026-12-26. Follows `2026-12-26-confinement-volume-uniform-area-law.md` (S6, `qou-f2xg`). Status: **the lower bound is in Lean** (`SU3WilsonAreaLaw.su3_susceptibility_lower_bound`, no `sorry`, standard axioms only). The exact value at β = 0 and the upper bound are proved on paper only, and the upper bound uses a published inequality. No measured values enter.

## Answer

With the charge fixed below, on the periodic lattice of even side L ≥ 4 with V = L⁴ sites and Wilson weight exp((β/3) Re tr U), let χ = ⟨Q²⟩/V in lattice units.

| Statement | Range | Uniform in V | Lean |
|---|---|---|---|
| χ = 1/(24π⁴) exactly | β = 0 | yes | no |
| χ ≥ e^{−18β}/(144π⁴) > 0 | every β ≥ 0 | yes | yes |
| χ ≤ 54/(π⁴(3 − 16β)) | 0 ≤ β < 3/16, which contains [0, 1/12] | yes | no |

**This does not give the number that ε needs.** The positivity comes from the contact term: at β = 0, where nothing propagates, all of χ is ⟨q_x²⟩. See "What does not carry over".

## The charge

Let P_{μν}(x) be the plaquette holonomy based at x, and F_{μν}(x) the traceless part of (P − P†)/2i. It is Hermitian. The charge density is

    q_x = (1/4π²) [tr F₁₂F₃₄ − tr F₁₃F₂₄ + tr F₁₄F₂₃](x),    Q = Σ_x q_x.

This is the plaquette charge of Di Vecchia, Fabricius, Rossi and Veneziano (1981), in the version with one plaquette per plane. For smooth fields it tends to the second Chern density (1/32π²) ε tr FF. It is gauge invariant, because both loops are based at x. **It is not an integer**, and it is not the only choice. Lüscher's geometric charge is an integer, but it is unique only when all plaquettes are near 1, which fails at strong coupling.

⟨Q⟩ = 0. Swapping axes 1 and 2 preserves the lattice, the weight and Haar measure, and it sends q to −q. So χ is Var(Q)/V.

## Two facts about SU(3)

For a 3 × 3 matrix M and Haar-distributed U:
1. ∫ (Re tr UM)² dU = ‖M‖²/6, with ‖·‖ the Hilbert–Schmidt norm. Indeed ∫ |tr UM|² = ‖M‖²/3, and ∫ (tr UM)² = 0 because the cube roots of unity are central.
2. If P = aUb with a, b fixed and F is the traceless part of (P − P†)/2i, then ∫ F = 0 and ∫ ‖F‖² = 4/3. The full (P − P†)/2i has mean square 3/2, since ∫ tr P² = 0, and the trace removes (1/3)·(1/2).

## β = 0, exactly

Each product tr F₁₂F₃₄ has mean square (1/6)(4/3) = 2/9: apply fact 1 to a link of the first plaquette, then fact 2 to the second.

Different products are orthogonal. A nonzero expectation needs the plaquettes, counted with sign mod 3, to form a closed ℤ/3 surface. At most four plaquettes are involved. A nonempty closed surface has at least five: each of the four edges of one plaquette needs another plaquette, and two plaquettes share at most one edge. So everything must cancel, and the two products are equal. Three products per site give

    χ = 3 · (2/9) / (16π⁴) = 1/(24π⁴),    ⟨q_x q_y⟩ = 0 for x ≠ y.

## Lower bound, for every β

**Sparse links.** Let S be the links (x, 1) in direction 1 with x₂ + x₃ + x₄ even. There are V/2 of them. No plaquette contains two. So once the other links are fixed, the links of S are independent. Each product in Q contains exactly one plaquette with an edge in direction 1, so Q is a sum of terms with at most one link of S each. Hence

    Var(Q) ≥ E[Var(Q | links outside S)] = Σ_{e ∈ S} E[Var_e(Q)].

**One link.** Q is real-linear in U_e, Q = (1/4π²) Re tr(U_e M_e) + const. The conditional density of U_e against Haar measure involves 6 plaquettes. Each exponent varies by at most (β/3)(9/2), because −3/2 ≤ Re tr ≤ 3 (`SU3TraceBound.re_trace_bounds`). So the density is at least e^{−9β}, and since the variance is the minimum over c of the mean of (Q − c)²,

    Var_e(Q) ≥ e^{−9β} ‖M_e‖² / (6 · 16π⁴).

**M_e is not small on average.** Take e = (x, 1) and the link f = (x + 3̂, 4). Among the terms of M_e, only the one containing F₃₄(x) involves f. By the same density bound, and fact 2,

    E‖M_e‖² ≥ E[Var_f(M_e)] ≥ e^{−9β} · 4/3.

Together χ ≥ (1/2) · e^{−18β} · (4/3)/6 /(16π⁴) = e^{−18β}/(144π⁴). ∎

### In Lean

The formal statement is about the second moment around any constant c, which gives the variance: for L even, L > 2, β ≥ 0,

    e^{−18β} (L⁴/9) ⟨1⟩ ≤ ⟨(Q′ + c)²⟩,    Q′ = 4π² Q.

Directions are numbered 0 to 3 there, and ⟨·⟩ is the unnormalised integral with the Wilson weight. The formal proof replaces the two conditional Haar integrals by finite averages. The 27 elements of SU(3) made from the cyclic shift, the diagonal cube roots of unity and the centre have the same first and second trace moments as Haar measure (`exists_design`). Haar measure enters only through positivity and invariance under multiplying links, so the averages can be taken at each configuration.

| Step | Lean |
|---|---|
| Variance of a sum of independent finite variables, no division | `ProductWeightVariance.sum_sq_lower_bound` |
| The averages, for any trace and finite family with these moments | `UnitaryDesign.Design.sum_sq`, `UnitaryDesign.Design.sum_hs_ge` |
| 27 elements of SU(3) with these moments | `SU3WilsonAreaLaw.exists_design` |
| Q′ is a sum of independent terms, and the weight a product | `TorusPlaquetteCharge.charge_move`, `TorusPlaquetteCharge.weight_move` |
| The bound for any invariant mean | `TorusChargeMean.mean_charge_sq_ge` |
| SU(3) with Haar measure and the Wilson weight | `SU3WilsonAreaLaw.su3_susceptibility_lower_bound` |

## Upper bound, for β < 3/16

Shen, Zhu and Zhu (arXiv:2204.12737, Corollary 4.4 and (4.11)) prove, for SU(N) lattice Yang–Mills on every periodic lattice, Var(F) ≤ K⁻¹ Σ_e E|∇_e F|². Here K = (N + 2)/2 − 1 − 8N|b|(d − 1) > 0, the weight is exp(N b Re tr), and the metric is the Hilbert–Schmidt one. For N = 3 and d = 4 our β is 9b, so K = 3/2 − 8β.

Each link lies in 6 plaquettes, and each plaquette occurs in exactly one product of Q. Since ‖F‖ ≤ √3, the coefficient of U_e has norm at most 6√3/4π², so |∇_e Q|² ≤ 108/(16π⁴). There are 4V links:

    χ ≤ 4 · 108 / (16π⁴ (3/2 − 8β)) = 54/(π⁴(3 − 16β)).

At β = 1/12 this is 32.4/π⁴. It is far from sharp.

**Large N.** The same count gives χ ≤ 18/(π⁴(1 − 48b)) at fixed b < 1/48, with no dependence on N. So at strong coupling χ stays bounded as N → ∞ in 't Hooft scaling. The lower bound above does not survive that limit: its exponent grows like N². At b = 0 the exact value is 3(N² − 1)/(64π⁴N²), which tends to 3/(64π⁴).

## What does not carry over

1. **Positivity is not evidence of topology.** It holds at β = 0, where different sites are uncorrelated. There χ is entirely the contact term ⟨q_x²⟩. The continuum χ_YM is what is left after a contact term is subtracted. In perturbative language the lattice χ is Z(β)² a⁴ χ_YM + M(β), and nothing here separates the two.
2. **The sign is not determined by this argument.** q is odd under reflection, so reflection positivity makes the continuum correlator ⟨q(x)q(0)⟩ ≤ 0 for x ≠ 0. A positive χ_YM must come from the contact term, whose finite part is a free constant unless a lattice or chiral definition fixes it (Seiler 2001).
3. **There is no scale.** As β → 0, χ tends to 1/(24π⁴) while the area-law rate −log((50/7)(e^{3β/2} − 1)) tends to infinity. So χ divided by the square of the string tension tends to 0 and is not a constant of the theory. A ratio such as χ_YM/(f_π² δ) makes sense only on the scaling region β → ∞.
4. **The lower bound is too weak there.** With two-loop factors dropped, a⁴ behaves like e^{−(16π²/33)β}, and 16π²/33 is about 4.8. The bound e^{−18β} falls faster, so it does not exclude χ_YM = 0.
5. **The upper bound stops at β = 3/16.** Its proof needs the curvature of the group to dominate the action.
6. **The volume limit.** The bounds pass to every limit point as V → ∞. For β < 3/16 the finite-volume measures converge to a unique infinite-volume measure with exponentially decaying correlations (Shen, Zhu and Zhu). That χ itself converges should follow, but it was not checked.

For ε this means: χ_YM ≠ 0 stays a premise. The state sum at the topological point has χ = 0, and a non-topological weight has χ > 0 in lattice units, but that second fact is generic and carries no information about u = A/δ. What would be needed is a charge with the contact term fixed (Lüscher's, or the index of a Ginsparg–Wilson operator) and control at weak coupling. Both are open.

## Check of the constants

A Metropolis simulation on 4⁴ (not used in any proof) gave 16π⁴χ = 0.638 ± 0.019 at β = 0, against the exact 2/3, and 0.672 ± 0.020 and 0.681 ± 0.018 at β = 1/12, inside the bounds. The errors ignore autocorrelation.

## Literature

* P. Di Vecchia, K. Fabricius, G. C. Rossi and G. Veneziano, "Preliminary evidence for U(1)_A breaking in QCD from lattice calculations", Nucl. Phys. B 192 (1981) 392. The plaquette charge.
* M. Lüscher, "Topology of lattice gauge fields", Commun. Math. Phys. 85 (1982) 39. The geometric charge.
* B. Allés, M. D'Elia and A. Di Giacomo, "Topological susceptibility at zero and finite T in SU(3) Yang–Mills theory", arXiv:hep-lat/9605013. Multiplicative and additive renormalisation.
* E. Seiler, "Some more remarks on the Witten–Veneziano formula for the η′ mass", arXiv:hep-th/0111125. Reflection positivity and the contact term.
* H. Shen, R. Zhu and X. Zhu, "A stochastic analysis approach to lattice Yang–Mills at strong coupling", arXiv:2204.12737.
* L. Wu, "Poincaré and transportation inequalities for Gibbs measures under the Dobrushin uniqueness condition", arXiv:math/0611635. An alternative route to an upper bound.

**Novelty.** Not claimed. A volume-uniform positive lower bound from sparse links is a standard argument for local observables; this search found no source that states it for the lattice charge, and it was not exhaustive.
