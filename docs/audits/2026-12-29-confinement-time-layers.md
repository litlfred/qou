# Confinement (S6): the area law for SU(3) up to β = 3/10, from the time links alone

Date: 2026-12-29. Lean: `QOU/StandardModel/CubicalTimeLayers.lean`, `QOU/Transcendental/Confinement/{LayerAverage,LayerDecay,LayersBound,TimeLayerAreaLaw,SU3TiltRange,SU3TimeLayerAreaLaw}.lean`, and more general versions of `ExpQuadraticBounds`, `ExponentialTilt`, `SU3OneNeighbour`, `SU3OneLink` and `SU3Coupling`. No `sorry`, standard axioms only.

It follows `2026-12-26-confinement-volume-uniform-area-law.md`, which has the area law for β ≤ 1/12.

## Statement

The lattice is ℤ² × T with T any countable abelian group and two nonzero shifts, for example ℤ⁴. The gauge group is SU(3) with Wilson weight exp((β/3) Re tr U). Let 0 ≤ β ≤ 3/10 and Rx ≥ 1. On every finite set Λ of plaquettes (`su3_time_layer_area_law`),

    |⟨Re tr U_C⟩| ≤ 3 · ( 2 (3β)^{Rx−1} / (1 − 3β) )^{Rt}

for the Rt × Rx rectangle C. The constants do not depend on Λ. For fixed β the loop decays like exp(−σ Rt Rx) with σ = −log(3β) > 0, up to a factor exponential in the perimeter.

For β ≤ 1/5 the same proof gives 5β/3 in place of 3β.

The general form (`time_layer_area_law`) is for any compact gauge group with a central ℤ/p, in any dimension d. If the heat bath of one link depends on each neighbouring plaquette with strength at most c, the condition is 2(d − 1)c < 1.

## Why it holds

Call the direction of the side Rt of the loop time. Fix all spatial links and look at the time links between the times i and i + 1. This is a layer.

1. **A layer is a spin model with few neighbours.** A plaquette contains either no time link, or two time links of the same layer (`time_links`). So a time link has at most 2(d − 1) = 6 neighbours in its layer. In the full lattice it has 18. The influence of the layer on one of its links is then at most α = 6c, instead of 18c.
2. **Different layers do not see each other.** No plaquette meets two layers (`one_layer`). Once the spatial links are fixed, the layers are independent.
3. **The loop has one link on each side of each layer.** Multiply every link of layer i by a central element z, except the links on the far side of the loop. A plaquette at distance less than Rx − 1 from the near side does not notice (`pair_twist_plaquette`). The loop is multiplied by z (`pair_twist_loop`).
4. **So the average over one layer is small.** The average of the loop over the twists is zero, because 1 + z + z² = 0. The twist changes the weight only at distance Rx − 1 or more. By Dobrushin's comparison the mean over the layer changes by at most 2α^{Rx−1}/(1 − α) times the size of the loop (`layer_decay`). This holds whatever the spatial links are.
5. **The layers multiply.** Average over the layers one after the other. Each of the Rt layers gives one factor (`layers_bound`), and |Re tr| ≤ 3.

**The strength of one plaquette.** The first note has c = 5β/18 for β ≤ 1/5. The proof compares exp with a quadratic polynomial from above and below on the range [−3β, 12β] of the exponents (`exp_quadratic_bounds`, now for any coefficients). For β ≤ 3/10 one can take the coefficients 3/8 and 247/100, which gives c = β/2 (`tiltRange`). Then α = 3β ≤ 9/10. Slightly above 3/10, at about 0.31, these estimates give α ≥ 1 and the proof stops.

## Literature

* B. Durhuus and J. Fröhlich, *A connection between ν-dimensional Yang–Mills theory and (ν−1)-dimensional, non-linear σ-models*, Comm. Math. Phys. 75 (1980) 103. Steps 1, 2 and 5 are their idea: the layers are σ-models, and decay in a σ-model that is uniform in the background gives the area law.
* S. Cao, R. Nissim and S. Sheffield, *Expanded regimes of area law for lattice Yang–Mills theories*, arXiv:2505.16585. They extend the range of couplings for large N by other means.
* S. Chatterjee, *A probabilistic mechanism for quark confinement*, arXiv:2006.16229. Decay under a centre symmetry gives confinement. Step 3 uses the centre in the same way.
* J. Fröhlich, B. Simon and T. Spencer, *Infrared bounds, phase transitions and continuous symmetry breaking*, Comm. Math. Phys. 50 (1976) 79. Used below.

The mathematical idea is not new. What is added is the explicit range β ≤ 3/10 with explicit constants for SU(3) in four dimensions, and the formal proof.

## What blocks weak coupling

This section is an explanation and is not formalised.

Step 4 asks for decay in a layer that is **uniform in the spatial links**. In four dimensions this fails at large β, so no improvement of the constants can carry this proof to every coupling.

* Set every spatial link to 1. The plaquette with time links g and h then has weight exp((β/3) Re tr(g h⁻¹)). The layer is the principal chiral model on ℤ³.
* In three dimensions a model of this kind orders at large β. The spins are unit vectors, up to a scale, in the real space of 3 × 3 complex arrays, and the interaction is the nearest-neighbour inner product. The infrared bound of Fröhlich, Simon and Spencer applies to such spins, and the lattice Green function is finite at the origin in three dimensions. So the correlation of two far spins does not go to zero.
* For these spatial links the mean of the near link, with the far side fixed, therefore does not decay with Rx.

So there is a threshold beyond which the worst spatial background orders its layer. The method can work only below it. The range between 3/10 and this threshold needs better estimates of the same kind. Beyond it one needs an input of a different kind: that the **typical** spatial background at large β is disordered enough to make the layer decay, although the flat background is not. That is a statement about the four-dimensional gauge measure itself. It is the open problem, and nothing here bears on it.

The two routes compare as follows.

| Result | Range of β | Lattice | Decay rate |
|---|---|---|---|
| `su3_wilson_area_law` | up to 1/12 | all of ℤ⁴ | does not depend on the size |
| `su3_time_layer_area_law` (this note) | up to 3/10 | all of ℤ⁴ | does not depend on the size |
| `su3_slab_area_law` (PR 21481) | every β | fixed width | goes to 0 as the width grows |

Open: weak coupling on ℤ⁴, and the continuum limit.
