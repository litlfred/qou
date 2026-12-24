# The three neutron beta corrections: what is refuted, derived and missing (2026-12-23)

Beans `qou-lpih` (radiative dressing), `qou-6g8w` (charge insertion), `qou-k41e` (one-sided weight). The first two conjectures are retired to the Recycle Bin (`fsh-guts/retired-blocks/observations/`), with the comparison row "Neutron m_n with EM insertion"; the third is reworded to first order in `α` (owner card, 2026-12-23). No other scored row moves. No probe was run; every number below is read from an existing witness or is one subtraction of such numbers.

Lean, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` only:
`QOU/Nuclear/ScoredSplitExcludesCorrections.lean`, `QOU/Nuclear/NeutronRadiativeSplitFreedom.lean`, and `QOU/Transcendental/StandardModel/NeutronOuterDressingEndpoint.lean` with the six modules under it.

| Conjecture | Result | Lean |
|---|---|---|
| Charge insertion adds to `Q_β` | **Refuted under C3**, the rule it depends on, for `1 < q`, `q² ≤ 2`, `m_e ≠ 0`. **Undetermined without C3** | `em_insertion_excluded`, `em_insertion_undetermined` |
| One-sided weight on `Q_β` | **Refuted under C3** for every vertex count `k > 0`, for `1 < q`, `Q ≠ 0`. **Undetermined without C3** | `one_sided_exponent_zero`, `two_vertex_excluded`, `one_sided_undetermined` |
| Outer radiative dressing | **Refuted as an identity at every energy** if the dressed rate is non-negative. It can hold to first order in `α`. One term is derived, the rest is not | `no_nonneg_dressing`, `emission_integral` |

## Charge insertion and one-sided weight

C3 in the adopted reading R2 says `m_n − m_p = |ε|·Λ`, so `Q_β = |ε|·Λ − m_e` is the whole decay energy (`total_eq_scored`). Both conjectures say that the whole decay energy is something else. The step is short, and it is the point: both blocks listed C3 in their `uses`, so each contradicts its own premise. They were written under the earlier reading R1, before the owner's ruling of 2026-12-07 (17:10Z).

If C3 is dropped, nothing else in these statements mentions the total. For the same `q`, `m_e` and scored value there is a total that satisfies each class and one that does not. This is independence from the scored data, not from every statement of the paper.

Earlier work already excluded the one-sided weight as a factor on `ε` under premise R (`premiseR_forces_exponent_zero`). The new proof needs only C3. Its use as a factor on the decay **rate** is a different statement, which no block makes, and is not touched here.

Three facts about the insertion itself, without C3:

- **The charge operator sees no braid.** The summed pair charge is `0` on the proton and `−1/3` on the neutron, a scalar (`pairSum_proton`, `pairSum_neutron`), so in any homogeneous functional it contributes that scalar times the functional (`insertion_expectation`). A normalised expectation is `−1/3`, with no power of `q`.
- **It has the wrong symmetry.** Under `q ↦ q⁻¹` the raw insertion is multiplied by `q²` (`raw_shift_bar`), while the amplitude it is added to changes sign. It could change sign only by being zero (`raw_shift_not_bar_odd`).
- **It carries no coupling.** At `q = 1` it is `−m_e/8` (`raw_shift_at_one`). An electrostatic energy is proportional to `α` and to an inverse length; neither appears.

**Exactly what is missing for a charge term:** a coupling `α ħc / r` for the quark pairs, with `r` derived, and a statement that `|ε|·Λ` is only the strong part of the split. The second would replace C3.

## Radiative dressing

1. **The Lean class fixes nothing about the model.** Its dressing is a free function, so the class holds as soon as the dressing is defined to be the formula (`class_inhabited`).
2. **The formula fails near the endpoint.** `g(E, E_m) → −∞` as `E → E_m` (`sirlinG_tendsto_atBot`), so for every `α > 0` the factor `1 + (α/2π) g` is negative at some energy (`dressed_rate_negative`). A rate cannot be. This is a known limit of the first-order formula, not an error in it. The block said "at every electron energy", which was too strong; it now says to first order in `α`, at each fixed energy below the endpoint.
3. **The endpoint logarithm comes from emitted photons.** Its coefficient `4(artanh β/β − 1)` equals `∫₋₁¹ β²(1−c²)/(1−βc)² dc`, the angular integral of the classical radiation of a charge that starts to move at speed `β` (`emission_integral`). No virtual photon is used. That the model's emission is this classical radiation is still an input.
4. **Emission alone gives no finite answer.** Its integral over photon energies is unbounded as the cutoff goes to `0` (`emission_unbounded`). In the textbook a virtual photon loop cancels this. The ruling of 2026-11-16 excludes virtual photons, so the model needs its own reason for the cancellation. The natural one is that the probabilities of emitting `0, 1, 2, …` photons sum to one. That is not proved here.
5. **The exponentiated factor is positive** and has the same logarithm at first order (`softFactor_pos_and_hasDerivAt`). It is a consistent candidate for that one term, not a derivation of the whole dressing.
6. **The constant is a convention.** A constant can be moved between the outer and inner factors without changing the rate (`outer_inner_split_free`), so `3 ln M − 3/4` cannot be derived from the rate alone.

**Exactly what is missing:** the emission law of the model for the decay electron, the rule that makes the no-emission probability finite, and the terms of `g` that are not the endpoint logarithm.

## The photon factor of g_A

g_A and V_ud are compared without photon effects (owner, 2026-12-23), so the lifetime needs both photon factors. The scored lifetime rows with the inner factor include the one for V_ud and leave out the one for g_A, although clause 2 of `conj:inner-gamma-w-radiative-box-beta-shift` states it. The witness `inner-gamma-w-radiative-box-beta-probe` already has both columns:

| Axial coupling | Scored, without the g_A factor | With it | Measured |
|---|---|---|---|
| 5/3 form | 895.33 s (+1.93 %) | 890.80 s (+1.41 %) | 878.4 ± 0.5 s |
| shared-G form | 878.58 s (+0.02 %) | 874.20 s (−0.48 %) | 878.4 ± 0.5 s |

So the +0.02 % agreement of the shared-G row depends on the omission. The factor itself is not derived: only the product `g_A(1 + δ)` enters the rate (`axial_photon_factor_absorbed`), and its value rests on Born constants taken over from the literature.

## Stale text removed

The footnote of the "with EM insertion" neutron row in `ACCURACY.md`, removed with the row, said `Q` moves from 0.437345 to 0.380839 MeV. Those are values in the earlier energy unit. The scored `Q_β` is 0.765090 MeV, below the comparison value 0.782334 MeV, so the negative insertion moves it away: 0.765090 − 0.0565 = 0.7086 MeV. The one-sided factor also lowers `Q_β`. Neither is used in any proof above.

## Literature

- A. Sirlin, Phys. Rev. 164 (1967) 1767: the function `g`. Formula as already recorded in `NeutronOuterRadiativeCorrection.lean`.
- S. Gardner, V. Bernard, U.-G. Meißner, [hep-ph/0407077](https://arxiv.org/pdf/hep-ph/0407077), read through a summary tool: `g` has a logarithmic divergence at the endpoint; summing soft photons to all orders removes it, citing Repko and Wu, [Phys. Rev. C 28 (1983) 2433](https://doi.org/10.1103/PhysRevC.28.2433), not read; only the sum of virtual and emitted photons is infrared finite.
- The radiation of a suddenly moving charge is textbook electrodynamics (Jackson, *Classical Electrodynamics*, ch. 15), quoted from memory.
