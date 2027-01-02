# Confinement (S6): the area law on an explicit range of couplings

Date: 2026-12-26. Lean: `MathlibExt/PeelingAreaBound.lean`, `MathlibExt/CentreSelectionAreaBound.lean`, `QOU/StandardModel/CubicalAreaLawVolumeUniform.lean`; for SU(3), `MathlibExt/LinkHolonomy.lean`, `QOU/StandardModel/CubicalPlaquetteWords.lean`, `QOU/Transcendental/Confinement/CompactGaugeHaarModel.lean`, `QOU/Transcendental/Confinement/SU3TraceBound.lean`, `QOU/Transcendental/Confinement/SU3WilsonAreaLaw.lean`, `QOU/Transcendental/Confinement/SU3WilsonAreaLawExplicit.lean`, `MathlibExt/CircleTraceBound.lean`; for infinite volume, `MathlibExt/InfluenceComparison.lean`, `QOU/StandardModel/CubicalNeighbourhoods.lean`, `QOU/Transcendental/Confinement/{HeatBathStep,HeatBathState,HeatBathDecay,HeatBathLimit,HeatBathClustering,HeatBathGibbs,HeatBathGibbsExists,SU3GibbsState,SU3InfiniteVolume,SU3InfiniteVolumeAreaLaw,SU3Clustering}.lean`; for the range β < 1/5, `MathlibExt/{SingleLinkHolonomy,UnitarySumNorm}.lean`, `QOU/Transcendental/Confinement/{ExpQuadraticBounds,ExponentialTilt,SU3TraceMoments,SU3OneNeighbour,SU3OneLink,SU3Coupling}.lean`. No `sorry`, standard axioms only.

The earlier files give the leading strong-coupling term. These bound the whole sum, on any finite piece of the lattice, with constants that do not depend on its size.

## Statement

Every plaquette carries a flux in ℤ/3, with weight 1 for flux 0 and x otherwise. Flux is conserved at every edge. Z is the sum over closed configurations and Z_W the sum over those bounded by the Rt × Rx rectangle. If x = ρ x₀ with 0 ≤ ρ ≤ 1, then (`cubical_area_law`)

    Z_W ≤ κ^{2(Rt+Rx)} · ρ^{Rt·Rx} · Z.

| Dimension | x₀ | κ | Lean |
|---|---|---|---|
| 2 | 1 (every coupling) | 3 | `local_dim_two` |
| 3 | 1/4 | 2 | `local_dim_three` |
| 4 | 7/50 | 2 | `local_dim_four`, `area_law_four_dim` |

In dimension d the condition is (1 + 2x₀)^{2d−3} ≤ 3 + (1 − x₀)^{2d−3}. The flux group may be any finite commutative ring A, with 3 replaced by #A and 2x₀ by (#A − 1)x₀.

## Why it holds

Take an edge where the boundary still to be made is nonzero. Some plaquette there must carry flux. Fix the flux on all plaquettes at that edge and remove them. What is left is the same problem on fewer plaquettes, and its cycle sum is at most Z because all weights are nonnegative. The fluxes that make the right boundary at one edge with m free plaquettes have total weight exactly ((1 + 2x)^m − (1 − x)^m)/3 (`card_mul_slice`). An edge reached from an earlier plaquette has at most 2d − 3 free ones, so its factor is at most 1 when x ≤ x₀. Edges of the loop itself have one more and cost κ. The factor ρ is collected once for each plaquette used, and at least Rt·Rx are used (`CubicalMinimalSurface.flat_le_card`).

Positivity of the weights replaces the cluster expansion that `2026-12-25-confinement-vacuum-bubbles.md` listed as still needed for uniformity in the volume. The bound holds for every finite volume. For SU(3) at strong coupling the infinite-volume limit is constructed below.

## Non-abelian gauge groups

`centre_area_law_four_dim` gives the same bound for any lattice gauge theory in which
* the plaquette weight is a + r with 0 ≤ r ≤ x a, for a constant a > 0;
* the link integral is positive and invariant under multiplying links by central elements of order 3;
* the loop observable has nonzero triality.

A term of the expansion of ∏(a + r) survives the integral only if the plaquettes where r was chosen carry a ℤ/3 surface bounded by the loop (`term_eq_zero`). `CentreModel.abelian` shows that the hypotheses can be met, for gauge group ℤ/3 and every positive weight.

### SU(3)

This case is now in Lean. `CompactGaugeHaarModel.haarModel` puts product Haar measure on the links of any compact gauge group with a central ℤ/p. `SU3WilsonAreaLaw.su3_wilson_area_law` applies it to SU(3), the determinant-one unitaries of a 3-dimensional complex inner product space, with Wilson weight exp((β/3) Re tr U). For 0 ≤ β ≤ 1/12, on every finite set of plaquettes in four dimensions,

    |⟨Re tr U_C⟩| ≤ 3 · 2^{2(Rt+Rx)} · ((50/7)(e^{3β/2} − 1))^{Rt·Rx}.

Three facts about SU(3) are needed.
* **It is compact**, so Haar measure is a probability measure.
* **Re tr U lies in [−3/2, 3].** If x, y and (xy)⁻¹ are the eigenvalues, then 2 Re tr U + 3 = |1 + x + y⁻¹|² ≥ 0 (`SU3TraceBound.re_trace_bounds`; the identity itself holds over any commutative ring, `CircleTraceBound.two_mul_re_trace_add_three`). So the weight is a + r with a = e^{−β/2} and 0 ≤ r ≤ (e^{3β/2} − 1) a.
* **The cube roots of unity are central**, and Re tr averages to 0 over them (`SU3WilsonAreaLaw.centre`). This is where the loop's triality enters.

The condition is e^{3β/2} ≤ 57/50 (`su3_wilson_area_law_exp`), which is β ≤ (2/3) log(57/50), about 0.087. The value 1/12 is a rational number below it, since (57/50)⁸ > e. For β strictly below the limit the base of the area power is less than 1.

This is a strong-coupling result. Osterwalder and Seiler proved an area law there in 1978. What is added is the explicit range and constants, and the formal proof.

## SU(3) in infinite volume

For 0 ≤ β < 1/5 the finite volume can be removed. The lattice is ℤ² × T with T any countable abelian group, for example ℤ², with nonzero shifts in the two directions of T, and each finite set Λ of plaquettes carries the Wilson weight.

* **The limit exists** (`su3_infinite_volume`). The mean of a continuous observable F that depends on a finite set S₀ of links converges as Λ grows to the whole lattice, along all finite sets ordered by inclusion. If Λ contains every plaquette within n steps of S₀, the error is at most 2 #S₀ ‖F‖ αⁿ/(1 − α), with α = 5β < 1.
* **The area law holds in the limit** (`su3_infinite_volume_area_law`) for β ≤ 1/12, with the constants and the range of the finite-volume bound.
* **Correlations decay exponentially** (`su3_clustering`). If K ignores every link within n steps of S₀, then |⟨F K⟩ − ⟨F⟩⟨K⟩| ≤ 6 #S₀ ‖F‖ (‖K‖ + 1) αⁿ/(1 − α), uniformly in Λ. This is a mass gap in lattice units at strong coupling.

**Why.** Average F over one link l with the weight of Λ (the heat bath). This does not change ⟨F⟩. Now multiply the weight by a positive factor H. If H ignores l, the average does not change the new mean either, because H comes out of the integral over l. So the two means can differ only through links that H sees. Each average passes the dependence of F on l to the links that share a plaquette with l, with total weight at most α: a link lies in at most 6 plaquettes, each with 3 other links, and each contributes at most 5β/18 (see below). If H is n steps away from S₀, the dependence shrinks by α at each step before it reaches H (`InfluenceComparison.gap_le`, `HeatBath.state_decay`, `HeatBath.tilt_decay`). Taking H to be the weight of extra plaquettes gives the limit. Taking H = K + 2(‖K‖ + 1) gives the decay of correlations.

The general statements (`HeatBath.tilt_decay`, `infinite_volume_limit`, `clustering`) hold for any compact gauge group, any lattice with bounded degrees and any plaquette weights that form a `Coupling` with a small constant, in particular positive weights that vary little (`Coupling.ofRatio`). This is Dobrushin's uniqueness method. The conclusions at strong coupling are classical (Osterwalder and Seiler 1978); Shen, Zhu and Zhu obtain them for SU(3) up to β < 3/16 by the Bakry–Émery criterion. (Their weight is exp(Nβ' Re tr), with β' < 1/(16(d − 1)). For N = 3 and d = 4 this is β = 9β' < 3/16.) What is added is explicit constants, the range up to 1/5, and the formal proof.

**The state is unique** (`su3_gibbs_state`). A Gibbs state is a normalised positive functional on all continuous observables that is in equilibrium at every link: averaging over a link with the weight of the plaquettes around it changes nothing. These equations do not mention a boundary. One exists at every coupling, by compactness (`HeatBath.exists_gibbs`). For 0 ≤ β < 1/5, every one of them equals the limit above on observables that depend on finitely many links (`HeatBath.gibbs_unique`). The proof is the same comparison: the averages near F keep both means, so only links n steps away can tell them apart. So the area law and the decay of correlations hold in this state, whatever the boundary conditions.

### Why the range is 1/5

Dobrushin's method needs a number c that bounds how far the mean over one link can move, for a function that varies by at most 1, when one link of a neighbouring plaquette changes. A link has at most 18 such neighbours, so the condition is 18c < 1.

* **From the largest variation of the weight.** One plaquette weight varies by at most the factor exp(3β/2), which gives c = tanh(3β/4) and the range β < 2/27. As a bound for the exponent this is attained, by central elements.
* **From its mean square.** As a function of the link g, the change of the exponent is h(g) = (β/3) Re tr(g(b − a)), with a and b in SU(3). Its Haar mean is 0 and its mean square is (β²/9)‖b − a‖²/6 ≤ β²/6, because ‖b − a‖² = 6 − 2 Re tr(a*b) ≤ 9 (`trace_moments`, `hs_sub`). The mean of a function u moves along the segment from a to b at the rate of the covariance of u and h. By Cauchy's inequality this is at most (1/2)(β/√6)R, where R = ∫e^{2S}/(∫e^S)² and S is the exponent of the link weight (`tilt_mean_le`). S has Haar mean 0 and mean square at most 2β², so R ≤ 34/25 for β ≤ 1/5. Hence c ≤ 5β/18 (`su3_one_neighbour`), and 18c ≤ 5β.

**What blocks more.** Even with R = 1 this estimate gives 18c = 18β/(2√6), so it cannot pass β = √6/9 ≈ 0.27. To go further one has to measure the change of a link by a distance on SU(3) and not only by whether it changed, or to average over blocks of links. Neither reaches weak coupling: there the 18 neighbours together determine a link almost completely, and the influence of one neighbour does not become small.

The area law keeps its own range β ≤ 1/12. It comes from the peeling bound, which uses the largest variation of the weight.

Not proved: uniqueness for larger β, and anything at weak coupling.

## What blocks a bound at all couplings

1. **No fixed rate (proved).** (1 − #Λ(1 − x)) Z ≤ Z_W (`cubical_no_decay`). At x = 1 the weight does not see the surface, the sum is topological, and Z_W = Z for every loop. So constants κ and ρ < 1 that work for all x < 1 do not exist (`no_uniform_bound`, then take large squares). Any area law valid up to the topological point must have a tension that goes to 0 there.
2. **The centre alone is not enough in 4D (cited, not proved here).** For lattice gauge theory on ℤ⁴ with a finite gauge group with at least three elements and a faithful irreducible representation, which includes ℤ/3, Cao (2020, Theorem 1.2.1) shows that at large β the Wilson loop of length ℓ is a sum of terms exp(−c(β) ℓ) up to a small error. Decay is governed by the length and not the area, for loops up to length of order 1/c(β); longer loops fall below the error term. The physics literature calls this phase deconfined. An argument that uses only triality and positivity applies to that theory too, so it cannot be expected to prove confinement for SU(3) at weak coupling. Something specific to the non-abelian group has to enter.
3. **SU(3) at weak coupling is open.** Nothing here addresses β above the ranges stated for SU(3), or the continuum limit.

The Crane–Yetter / Turaev–Viro sums are the topological point of item 1. An area law for the 4D state sum therefore needs a plaquette weight that departs from the topological one, such as the twist weight of `ColourPlaquetteWeightBridge`.

## Premises that remain

* The plaquette weight (named premise 4 of `2026-12-25-confinement-inputs-after-19416.md`), here only required to be positive.
* That physical colour carries the ℤ/3 grading. In the flavoured universe the colour weights now supply the centre (next section), but Λ³W ≅ 𝟙 is a clause of its definition. It is equivalent to the determinant being transparent, and the scalars of W alone do not force it (`ColourCondensationEquivalence`, PR 19837).
* For quantum group weights at q ≠ 1 the observables do not commute, and `CentreModel` asks for a commutative algebra. A version without commutativity, for smaller couplings, is in `2026-12-27-confinement-noncommuting-observables.md`. The ℤ/3 state sum has no such restriction.

## The colour weights supply the centre

`CentreModel` asks for a central ℤ/3 over which the loop observable averages to zero. The weights of the flavoured universe provide one. `ColourCondensation.triality` is an additive map from weights to ℤ/3, equal to 1 on each colour weight of W and 0 on V and on Λ³W. Let 𝕋 be the torus whose characters are the weights. Triality defines a copy of ℤ/3 in 𝕋, and its element v multiplies the character of a weight x by ω^{v·triality(x)}. If triality(x) ≠ 0, these three factors are 1, ω, ω² in some order and add up to 0. So the average vanishes, and the area law follows as before.

In Lean, `ColourWeightAreaLaw.weight_area_law`: for finitely many weights of nonzero triality, any continuous plaquette factor f on 𝕋 with a ≤ f ≤ (1 + (7/50)ρ)a and 0 ≤ ρ ≤ 1, on any finite piece of the 4D lattice,

    |⟨Re Σ_i char(w_i)⟩| ≤ (number of weights) · 2^{2(R_t+R_x)} · ρ^{R_t R_x}.

`W` satisfies the hypothesis (`triality_wtW`). For V and Λ³W the triality is 0, the central ℤ/3 fixes the observable, and the argument says nothing.

The gauge group in this statement is the abelian torus of weights. It is not SU(3), whose own centre is used in `SU3WilsonAreaLaw`, and it is not the quantum group. It shows that the grading of the model has exactly the property the area law uses. It adds no information at weak coupling.

## Literature

* K. Osterwalder and E. Seiler, "Gauge field theories on a lattice", Ann. Phys. 110 (1978) 440. Area law at small β for compact groups, by a convergent cluster expansion.
* R. L. Dobrushin, "Prescribing a system of random variables by conditional distributions", Theory Probab. Appl. 15 (1970) 458. The uniqueness condition and the comparison of two measures.
* H. Föllmer, "A covariance estimate for Gibbs measures", J. Funct. Anal. 46 (1982) 387. Decay of correlations under that condition.
* H. Shen, R. Zhu and X. Zhu, arXiv:2204.12737. Uniqueness and mass gap for lattice Yang–Mills at strong coupling, by Bakry–Émery.
* J. Fröhlich, "Confinement in Z_n lattice gauge theories implies confinement in SU(n) lattice Higgs theories", Phys. Lett. B 83 (1979) 195. SU(n) loops are bounded by ℤ/n loops at a rescaled coupling. The selection rule used here is in the same spirit.
* G. Mack and V. B. Petkova, Ann. Phys. 123 (1979) 442. The related comparison for SU(2).
* M. Aizenman, J. T. Chayes, L. Chayes, J. Fröhlich and L. Russo, "On a sharp transition from area law to perimeter law in a system of random surfaces", Commun. Math. Phys. 92 (1983) 19, doi:10.1007/BF01206313. The plaquette-percolation form.
* P. Duncan and B. Schweinhart, arXiv:2207.08339 and arXiv:2308.07534. Plaquette random-cluster model and Potts lattice gauge theory.
* S. Chatterjee, "Wilson loops in Ising lattice gauge theory", arXiv:1811.09770. The ℤ/2 case in four dimensions at weak coupling.
* S. Cao, "Wilson loop expectations in lattice gauge theories with finite gauge groups", arXiv:2001.05627. Four dimensions, weak coupling, to first order.
* S. Cao, R. Nissim and S. Sheffield, "Expanded regimes of area law for lattice Yang–Mills theories", arXiv:2505.16585. Area law for β ≤ β₀(d), uniformly in N.

**Novelty.** The area law at small coupling is classical, and so is the ℤ/n comparison. What this adds is a short proof with explicit constants over any ordered commutative ring, checked in Lean. This search found no earlier formal proof and no source for the exact edge weight used as the condition; it was not exhaustive.
