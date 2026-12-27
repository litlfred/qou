# An integer topological charge on the lattice

Date: 2026-12-26. Follows `2026-12-26-lattice-topological-susceptibility.md` (S6, `qou-f2xg`). Status: **the charge is defined and its susceptibility is bounded uniformly in the volume at strong coupling, in Lean** (no `sorry`, standard axioms only). No measured values enter.

## Answer

The plaquette charge is not an integer, and at β = 0 its susceptibility is pure contact term. The index of the overlap Dirac operator replaces it. For links u in SU(3) on the periodic lattice of side L, let H(u) be the Hermitian Wilson operator (the chirality g₅ times the Wilson lattice Dirac operator of mass −m) and

    Q(u) = ½ (number of negative eigenvalues of H(u)) − ½ (number of positive ones) = −½ tr sign H(u).

| Statement | Range | In Lean |
|---|---|---|
| Q(u) is an integer | every u for which H(u) has no zero eigenvalue | `TorusWilsonKernel.charge_int` |
| tr (g₅ + sign H)^(2k+1) = −2·4^k Q | every k ≥ 0, same u | `SpectralAsymmetry.asym_sign_eq_trace` |
| One link changes Q by at most 6 | every u, every L and m | `TorusWilsonKernel.abs_charge_sub_le` |
| ⟨Q²⟩ − ⟨Q⟩² ≤ 144 L⁴/(1 − 27β/2) | 0 ≤ β < 2/27, every L ≥ 1 and m | `SU3WilsonAreaLaw.overlap_susceptibility_upper_bound` |
| Some SU(3) field has Q(u) ≤ −2 | L = 2, m = 3/2 | `SU3WilsonAreaLaw.exists_overlapCharge_le` |
| ⟨Q⟩ = 0 | every real β, every L ≥ 1 and m | `SU3WilsonAreaLaw.overlap_mean_zero` |
| ⟨Q²⟩ > 0 | every real β, L = 2, m = 3/2 | `SU3WilsonAreaLaw.overlap_second_moment_pos` |

**This does not give the size of ε.** That needs χ_YM/f_π² in the continuum, and these are bounds at strong coupling on a finite lattice. See "What is open".

## Why the number of insertions does not matter

Let γ² = ε² = 1 in any ring, with a trace t in which 2 can be cancelled. Put S = γ + ε and T = γ − ε. Then ST = −TS and S² + T² = 4. So t(S^(2k−1) T²) = t(T S^(2k−1) T) = −t(S^(2k−1) T²), which is therefore 0, and

    t(S^(2k+1)) = 4 t(S^(2k−1)) = … = 4^k (t(γ) + t(ε)).

This is the index of a pair of projections of Avron, Seiler and Simon (1994), whose odd trace powers are all equal. With D = 1 + γε, which satisfies the Ginsparg–Wilson relation (`QOU.Units.OverlapWeylKinetic`), S² = D*D, so γ(D*D)^k gives the same charge for every k ≥ 1. Lüscher (hep-th/0404034) uses the freedom to choose the number of insertions to write the susceptibility without short-distance singularities. The identity above is the algebraic part of that and is a theorem. The absence of singularities is a power-counting argument in his paper, and is not proved here or there.

The proof uses only the trace property, so it applies to any tracial functional on any ring in the framework, not only to matrices.

## Why one link moves the charge by at most 6

A link enters H through B + B* with B = X u Y*, where Y* reads off the two spin components that hop along the link. The quadratic form of H does not see the link on vectors with Y*x = 0, a subspace of codimension at most 2 · 3 = 6. By Weyl's inequality for such a perturbation the i-th eigenvalue of one operator is at least the (i + 6)-th of the other, so the number of eigenvalues above any threshold changes by at most 6. No admissibility condition on the plaquettes and no locality of sign H is needed.

## The susceptibility

`HeatBath.heatBath_variance` bounds the variance of a continuous observable with bounded dependence on each link. Q is not continuous. Replace the sign by the piecewise linear function that equals it outside |x| < 1/n. The resulting charge is continuous, has the same one-link bound because the function is monotone with values in [−1, 1], and converges to Q everywhere as n → ∞. Dominated convergence gives the bound for Q (`HeatBath.heatBath_variance_limit`). There are 4L⁴ links, and 4 · 6² = 144.

## The charge is not identically zero

**In Lean, on the 2⁴ lattice with m = 3/2.** Take one unit of U(1) flux through the plane (1, 2) and one through (3, 4), embedded in SU(3) as diag(z, z̄, 1) with z a power of i. Every entry of 2H is then a Gaussian integer. For a symmetric operator T and vectors w₁, …, w_N, if the matrix ⟨w_a, T w_b⟩ is strictly diagonally dominant with positive diagonal, then T has at least N positive eigenvalues (`SpectralAsymmetry.card_le_card_pos`). `FluxFieldCertificate` lists 33 + 33 + 32 = 98 such integer vectors, one block for each colour, and Lean's kernel checks the dominance. The space has dimension 192, so Q ≤ 96 − 98 = −2 (`FluxFieldCharge.charge_le`, `SU3WilsonAreaLaw.exists_overlapCharge_le`). The vectors were found numerically, but the proof does not depend on how. That Q equals −2 exactly, and that H has no zero eigenvalue there, is seen numerically and is not in Lean.

**Numerically, on a 3⁴ lattice**, with flux n₁ and n₂ through the two planes:

| m | (n₁, n₂) | Q | smallest absolute eigenvalue |
|---|---|---|---|
| 1.0 | (1, 1) | −2 | 0.35 |
| 1.0 | (1, −1) | 2 | 0.35 |
| 1.5 | (1, 1) | −2 | 0.61 |
| 1.5 | (1, −1) | 2 | 0.61 |

This is −2 n₁ n₂, one unit from each charged colour. In 60 successive random link replacements on a 2⁴ lattice, starting from flux (1, 1) with m = 1.5, Q never moved by more than 1, so the bound 6 is not sharp there. Random links on 1⁴ to 2⁴ lattices gave Q = 0 in every sample, so the strong-coupling susceptibility may be much smaller than the bound.

## The mean is zero and the spread is not

Exchange the axes 0 and 1, on sites and on link directions. With ρ(s) = 3 − s, the spin map ψ ↦ c_s ψ(x with axes exchanged, ρ(s)) for c = (1 + i, 1 − i, −1 − i, −1 + i) is an isometry up to the factor 2. It exchanges the first two gamma matrices and anticommutes with g₅. So H of the exchanged links is conjugate to −H of the original ones, and Q changes sign (`WilsonAxisExchange.charge_relabel`). The Wilson weight does not change, because the exchange permutes the plaquettes and reverses those in the plane (0, 1), and Re tr U⁻¹ = Re tr U. Product Haar measure does not change under a permutation of the links. Hence ⟨Q⟩ = 0, and ⟨Q²⟩ is the variance.

For ⟨Q²⟩ > 0, the 98 inequalities of the certificate are strict and continuous in the links. They hold on an open set of fields around the flux field, where Q ≤ −2. Haar measure is positive on open sets and the weight is positive (`HeatBath.expect_sq_pos`). No size is given for the lower bound.

## What is open

- **The mass m.** One fermion species needs 0 < m < 2. Every statement here holds for each m, and nothing selects a value. The independence of the continuum limit from m is not proved.
- **A lower bound uniform in the volume.** ⟨Q²⟩ > 0 is proved only for L = 2 and m = 3/2, with no size. ⟨Q²⟩ ≥ c L⁴ with c > 0 independent of L is not proved.
- **Weak coupling and the continuum limit.** Nothing here applies to β ≥ 2/27. Equality with the continuum charge for smooth fields is in the literature (Adams, hep-lat/0001014, announced with a sketch; Aoki et al., arXiv:2407.17708).
- **What ε needs.** Only the ratio χ_YM/f_π² enters, in units of m_K² − m_π². It stays an open premise.
- **The fermion operator is auxiliary.** Q uses a spin space and a Wilson term that the axioms do not supply. It is a definition of the charge of a gauge field, not a statement that such fermions are present.

## Sources

- J. Avron, R. Seiler, B. Simon, *The index of a pair of projections*, J. Funct. Anal. 120 (1994) 220.
- H. Neuberger, hep-lat/9707022.
- D. H. Adams, hep-lat/0001014.
- M. Lüscher, hep-th/0404034.
- L. Giusti, G. C. Rossi, M. Testa, hep-lat/0402027.
- S. Aoki et al., arXiv:2407.17708.
