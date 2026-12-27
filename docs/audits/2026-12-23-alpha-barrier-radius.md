# The α-decay barrier radius: what it follows from, and what it does not

Date: 2026-12-23. Bean `qou-pw9z`. Asked by the owner: "Can we close any deivation gaps in the
mass/binding/beta/alpha/balmer/lamb shift work?" and "Do we need to use one of the allowed
calibrations and get a length scale?" All Lean below is sorry-free. No measured value enters a proof.

## Answer

The radius is not derivable from charge, mass and decay energy, and this is now proved. One density
fixes the shape of the touching pair, and one length then fixes the radius. So α decay needs one
length. The present barrier takes it from the charged pion (CAL-3), through the FCC spacing `2d = 3ℓ`.
No half-life was used to choose anything.

## Proved

| Statement | Lean |
|---|---|
| Barrier integral: `D(bθ − w) = −√(b/r − 1)`, an arc minus a chord of the circle `w² = r(b − r)`, in a commutative ring with a derivation | `Nuclear.CoulombBarrierArc.primitive` |
| Over ℝ: `∫_R^b √(b/r − 1) dr = b·arccos √(R/b) − √(R(b − R))` for `0 ≤ R ≤ b`; in energy form with `b = κ/Q` | `CoulombBarrierReal.integral_eq_barrier`, `energy_integral` |
| At a fixed turning point, different radii give different barriers. Charge, mass and `Q` leave the radius open | `radius_determined` |
| One density gives `x³ : y³ = m : n` for the two fragments, and the touching distance is a root of an explicit integer polynomial in `ℓ³` (with `N = 32π√2`) | `TouchingRadius.ratio_cube`, `touching_of_cell` |
| The density equations fix no scale; the volume per nucleon fixes the radius uniquely | `rescale`, `scale_free`, `scale_from_length` |
| The touching distance is strictly larger than the parent radius | `parent_lt_touching` |
| Where the barrier is thick, a half-life calculated too long needs a larger radius, for every preformation `S ≤ 1` | `needed_radius_gt` |
| Among shapes of equal volume the ball has the smallest average transmission | `transmission_le_average` |
| A larger decay energy lowers the barrier at a given radius | `energy_strictAnti` |

The ring results hold over any commutative ring, with `4π` or `2w` not a zero divisor where that is
needed. `parent_lt_touching`, `scale_free` and `scale_from_length` need an ordered commutative ring.

## Still a choice

* That the barrier starts where two sharp balls touch. This is a reading.
* The FCC spacing `2d = 3ℓ` and the value of `ℓ` (CAL-3).
* The semiclassical exponent, and the assault time `2R/v`.
* In `transmission_le_average`: transmission is averaged over directions as a probability, and the
  barrier in each direction is the point-charge barrier starting at `ρ + a`. The deformation itself is
  not derived here; `conj:prolate-fcc-quadrupole-wkb` proposes one.

## Comparison with measurement (outside the proofs)

`log₁₀(T_calculated / T_measured)` at `S = 1`, from the stored output of the preregistered probe
`computations/probes/alpha_decay_n126_and_derived_qalpha/`. An independent recalculation agrees to
0.006.

| Nuclide | Atomic `Q` | Nuclear `Q` (electron binding restored) |
|---|---:|---:|
| ²¹²Po | −0.350 | −0.425 |
| ²¹⁴Po | −0.139 | −0.233 |
| ²²²Rn | +0.144 | −0.027 |
| ²²⁶Ra | +0.189 | −0.035 |
| ²³⁸U | +0.405 | +0.099 |
| ²¹⁰Po | −1.257 | −1.427 |

A positive entry cannot be repaired by a preformation `S ≤ 1`.

**Part of the miss was bookkeeping.** The tabulated `Q` is a difference of atomic masses, and the
barrier is that of bare nuclei. The nuclear `Q` is larger by the electron binding energy that is lost,
`B_e(Z) − B_e(Z − 2) − B_e(2)`, about 32 to 36 keV here. By `energy_strictAnti` this always shortens
the half-life. With it, ²²²Rn and ²²⁶Ra no longer miss on the barrier side. ²³⁸U still does, by 0.10,
which corresponds to a radius 0.6 % too small. The probe had computed these numbers; the bean and the
gap note used only the first column.

The size of the shift is the empirical formula `65.3 Z^{7/5} − 80 Z^{2/5}` eV already in the probe.
Two other formulas for total electron binding (a power-law fit to atomic data, and the
Thomas–Fermi–Scott–Schwinger series, which uses only `α` and `m_e`) were tried after seeing the
result. They give +0.06 and +0.11 for ²³⁸U and leave ²²²Rn and ²²⁶Ra negative.

**The rest has the right sign for deformation.** The ²³⁴Th daughter of ²³⁸U is deformed, and
`transmission_le_average` says the ball gives the longest half-life among shapes of equal volume. The
size of that effect is not derived here. The thickness hypothesis was checked numerically for all six
emitters, for surface radii from 0.05 to 3.3 times the ball radius.

## The rest of the ²³⁸U miss: the assault time (added later the same day)

The assault time `2R/v` was taken with `½μv² = Q`, as if the α had no potential energy inside the
nucleus. The Pauli principle does not allow that slow a motion.

| Statement | Lean |
|---|---|
| If a daughter fills all oscillator shells below `n`, each added nucleon carries at least `n` quanta. For an α on 82 or more protons and 112 or more neutrons in filled lowest shells: at least 22 | `Nuclear.PauliRelativeQuanta.added_quanta_ge`, `alpha_quanta_ge` |
| In a flat well, `m` interior nodes and a decaying wave outside force `KR > (m + ½)π` | `AlphaAssaultReal.phase_gt_of_nodes` |
| For a given interior phase the flat well has the shortest crossing time | `AlphaAssaultReal.flat_well_fastest` |
| A potential lower everywhere in the barrier gives a smaller exponent, a higher one a larger exponent | `AlphaAssaultReal.exponent_mono` |

With `ℓ = 0` and no internal quanta, 22 quanta are 11 nodes. Preregistered probe:
`computations/probes/alpha_assault_speed/`. `log₁₀(T_calculated / T_measured)` at `S = 1`, nuclear `Q`:

| Nuclide | Before | Flat well | Oscillator spacing | `S` needed (flat well) |
|---|---:|---:|---:|---:|
| ²¹²Po | −0.425 | −0.930 | −0.883 | 0.118 |
| ²¹⁴Po | −0.233 | −0.766 | −0.720 | 0.172 |
| ²²²Rn | −0.027 | −0.628 | −0.586 | 0.235 |
| ²²⁶Ra | −0.035 | −0.664 | −0.623 | 0.217 |
| ²³⁸U | +0.099 | −0.552 | −0.516 | 0.280 |
| ²¹⁰Po | −1.427 | −2.042 | −1.994 | 0.0091 |

All four preregistered predictions held (they were not blind). No emitter now needs `S > 1`, and no
larger radius is needed.

**What this costs.** The `1/20` rule for ²¹⁰Po agreed to 0.044 with the old prefactor and the atomic
`Q`. With both corrections it is 0.74 too short. That earlier agreement relied on two compensating
omissions.

**What this does not do.** It does not predict a half-life: the preformation `S`, now 0.12 to 0.28 for
the five open-shell emitters, is not derived. The oscillator shells, the undisturbed daughter and the
flat interior are model assumptions. By `flat_well_fastest` another well with the same interior phase
gives a smaller correction. With the spin-orbit order the two neutrons taken from ²¹⁰Po lie in the
`N = 5` shell, which gives 20 quanta instead of 22 there; the preregistered rule used 22 throughout.

**Which assumptions cannot shorten the half-life:** preformation `S ≤ 1` (`AlphaPreformationBound`),
and any added repulsion such as an angular-momentum barrier (`exponent_mono`). **Which can:** the
interior speed, an outer nuclear attraction, and deformation (`transmission_le_average`).

**Deformation.** `conj:prolate-fcc-quadrupole-wkb` does supply a shape for ²³⁴Th without a half-life or
a measured quadrupole moment. What it assumes instead is that the 26 nucleons outside ²⁰⁸Pb sit at the
poles. Its published factor for ²³⁸U is 5.83, so it was not run again. That alone would also remove the
miss (+0.099 becomes −0.67). With the interior speed it would leave `S` near 0.05. So the ²³⁸U
half-life does not decide whether the conjecture holds.

## Error found in the paper

`rem:alpha-decay-gamow-tunneling` printed four rows that disagree with its own stored output: ²¹²Po
(+0.139, should be −0.350), ²¹⁴Po (+0.272, −0.139), ²²²Rn (+0.256, +0.144) and ²²⁶Ra (+0.338,
+0.189). The calculated half-lives and `S` values in those rows were wrong as well. ²³⁸U and ²¹⁰Po
were right. The range 0.14 to 0.40 quoted in the text is unaffected.

## Literature

Gamow, Z. Phys. 51 (1928) 204 (the integral). Fröman, Mat. Fys. Skr. Dan. Vid. Selsk. 1 no. 3 (1957)
(deformed barriers). Perlman and Rasmussen, Handbuch der Physik 42 (1957) (electron correction). These
are cited from memory and were not re-read. No source was found for the equal-volume inequality in the
form proved here; the search was short, so no novelty is claimed.
The node count is the Wildermuth–Tang rule, and its effect on the assault frequency is studied in
arXiv:2607.14540, which was consulted for the rule and also uses 22 for ²¹²Po and ²¹⁴Po, 20 for ²¹⁰Po.
