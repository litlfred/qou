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
size of that effect is not computed here. The thickness hypothesis was checked numerically for all six
emitters, for surface radii from 0.05 to 3.3 times the ball radius.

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
