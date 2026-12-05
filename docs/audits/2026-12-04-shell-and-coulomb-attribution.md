# Shell and Coulomb attribution of the production binding residual (2026-12-04)

Bean `qou-jn4w`, issue #11258. Diagnostic plus two derivation tests. Nothing is wired.
Probe: `computations/probes/shell_coulomb_attribution/` (preregistered in its
`PREREGISTRATION.md`, committed before the first run). AME2020 binding enters only as the
comparison boundary; it enters no derived term. 2542 measured nuclides, 2484 with A ≥ 16.

## Literature

- Magic numbers from a spin-orbit coupled oscillator: M. G. Mayer, Phys. Rev. 75 (1949) 1969;
  O. Haxel, J. H. D. Jensen, H. E. Suess, Phys. Rev. 75 (1949) 1766.
- Shell correction: V. M. Strutinsky, "Shell effects in nuclear masses and deformation
  energies", Nucl. Phys. A95 (1967) 420; smoothing width and plateau: M. Brack et al.,
  "Funny hills", Rev. Mod. Phys. 44 (1972) 320.
- Coulomb exchange of a uniform proton gas: H. A. Bethe, R. F. Bacher, Rev. Mod. Phys. 8 (1936) 82;
  droplet-model Coulomb terms: W. D. Myers, W. J. Swiatecki, "Nuclear masses and
  deformations", Nucl. Phys. 81 (1966) 1.
- Oscillator frequency from the radius: Bohr–Mottelson, Nuclear Structure vol. I, §2-4.

None of these is held in `library/` (INDEX grep 2026-12-04); citations verified by title.

## D1. Where the residual sits (diagnostic, passes P1)

After removing the smooth shapes {A, A^(2/3), (N−Z)²/A, Z(Z−1)/A^(1/3)} (a measurement of what is
missing, not a term), the residual RMS drops from 388 MeV to 10.3 MeV. The remainder is mean
detrended residual r̃ = B_pred − B_AME (MeV) by distance to the nearest magic number:

| distance | by Z (count, mean) | by N (count, mean) |
|---|---|---|
| 0 | 127, −3.48 | 95, −6.30 |
| 1 | 244, −1.46 | 180, −4.35 |
| 2 | 250, −2.26 | 185, −5.81 |
| 3 | 238, −1.06 | 180, −3.97 |
| ≥ 4 | 1625, +0.83 | 1844, +1.57 |

Production has no shell term, so nuclei near magic numbers are underbound against their
neighbours, by about 3.5 MeV at magic Z and 6.3 MeV at magic N. The neutron signature is about
twice the proton one. That shell signal is a few MeV against a 10 MeV detrended RMS, so shell is
real but not most of what remains after detrending; the 29.7 % mean error itself is the strong
deficit (`qou-h1e0`), not shell.

The smooth fit puts +0.096 on Z(Z−1)/A^(1/3): the table would like about 0.096 MeV more Coulomb
coefficient than production's 0.611 (that is, ≈ 0.707). This is the same as production radius
r₀ = λ̄_π = 1.414 fm being about 16 % larger than a radius that gives the textbook a_C. It is
confounded with the strong-deficit fit and is a diagnostic, not a value.

## D2. Coulomb exchange (derived, P2 failed as written)

Hartree–Fock exchange of a uniform proton gas in a sphere: E_ex = −(3/4)(3/(2π))^(2/3) Z^(4/3) e²/R,
coefficient 0.458165 (identity checked in sympy). Direct plus exchange,
(3/5)Z² e²/R − 0.4582 Z^(4/3) e²/R, against production (3/5)Z(Z−1) e²/R at the same R:

- ²⁰⁸Pb Coulomb changes by −19.6 MeV (more binding).
- Mean |error| over all nuclides: 29.73 % → 28.60 % (−1.13 points).

P2 predicted −10 to −3 MeV and under 0.5 points; both are wrong. The prediction carried an
arithmetic slip (0.458·82^(4/3) is 163, not 82), recorded here rather than edited into the
preregistration. The −1.13 points is a cancellation against the underbound strong part, not
evidence: the exchange term lowers the Coulomb, while D1's smooth fit would like slightly more.
After detrending, the residual's coefficient on the exchange shape is 5e−5, i.e. the shape is
degenerate with the smooth basis and the table cannot see it. Status: derived given the uniform
sphere (a Reading), sign and size known, no measurable signal at this resolution.

## D3. Pure oscillator shell correction (derived, P3 failed)

ħω = (5/4)(3/2)^(1/3) ħ²/(m r₀²) A^(−1/3) with r₀ = λ̄_π gives 11.8 MeV at A = 16 and 5.0 MeV at
A = 208. Strutinsky smoothing (M = 2) is on its plateau: δE changes by under 0.6 % for
γ = 1.0–1.4 ħω. Closed-shell δE (units ħω): −0.36 (8), −0.65 (20), −1.03 (40), −1.49 (70),
−2.03 (112), and positive at 28, 50, 82, 126. As expected the oscillator closes at the wrong
numbers above 20. Added at coefficient 1 it makes both bands worse (RMS 9.57 → 15.1 for
16 ≤ A ≤ 40, 10.3 → 25.2 above), correlation −0.12. P3 expected the light band to improve; it did
not, because the 40 closure lands inside the band. Scope-(a) negative: the pure oscillator shell
energy is the wrong shell energy for A ≥ 16.

## D4. Oscillator plus framing spin-orbit (Reading, P4 failed)

Levels N + 3/2 + D l(l+1) + C·(l·s). The 2l+1 shape of l·s is derived (framing probe, ribbon
twist on Casimirs); C and D are not. Every preregistered band point (heavy band A > 40, RMS before
10.31):

| C | D | δE at 28, 50, 82, 126 (ħω) | heavy RMS after | corr |
|---|---|---|---|---|
| −0.06 | 0 | +0.97, +1.18, +1.26, +1.25 | 14.98 | −0.18 |
| −0.06 | −0.02 | +0.44, +0.09, −0.46, −0.82 | 10.61 | +0.06 |
| −ln q₀ | 0 | +0.59, +0.63, +0.60, +0.58 | 11.99 | −0.21 |
| −ln q₀ | −0.02 | +0.09, −0.38, −0.91, −1.01 | **9.92** | +0.28 |
| −0.15 | 0 | +0.28, +0.25, +0.28, +0.55 | 11.37 | −0.04 |
| −0.15 | −0.02 | −0.17, −0.63, −0.89, −0.30 | 10.43 | +0.19 |
| −0.195 | 0 | +0.06, +0.05, +0.32, +1.16 | 11.68 | +0.08 |
| −0.195 | −0.02 | −0.34, −0.65, −0.41, +1.29 | 11.82 | −0.14 |

One band point of eight improves the heavy residual. Without the orbit-orbit term (D = 0) no point
makes 50, 82, 126 bound closures at all. P4 fails: the shell energy above 20 depends on two
strengths the corpus does not fix. The best point (C = −ln q₀, D = −0.02) is not adopted: D = −0.02
was itself a scan value in the framing probe, and choosing it here because it lowers the RMS would
be selection against the target.

## Answer: what the strand picture does above A = 16

- **Coulomb.** The derived shell-filled Coulomb shapes stop at A = 16 (p-shell f(Z)); above that
  production uses a uniform ball. Shape is not where the error is (cluster-shape work: under 1 % of
  binding; D2 here: exchange is invisible after detrending). The Coulomb scale question is the
  radius r₀ = λ̄_π, about 16 % too large against what the table would like.
- **Strong part.** The strand budget (3 strand pairs per nucleon, port cap 3) is saturated above
  A ≈ 16 and gives a smooth binding with no shell structure, which is why magic nuclei come out
  underbound by 3.5 MeV (Z) and 6.3 MeV (N).
- **Magic numbers.** 2, 8, 20 come from any oscillator. 28, 50, 82, 126 need spin-orbit, and the
  framing twist gives its 2l+1 shape but not its strength; D4 also shows an orbit-orbit (l²) term
  is needed for 50, 82, 126 to close. The open derivation is the pair (C, D) in units of ħω from
  the strand structure. Equatorial belt folding (the 28, 50, 82, 126 belts in the tetrahedral
  complex) locks ²⁰⁸Pb but is a selection of closures, not an energy; it does not supply (C, D).

## Next

1. Derive C (spin-orbit strength over ħω) from the framing twist energy scale, not from a window.
2. Derive the l² coefficient D; the scalar q-oscillator gives an l² term (2026-07-06 audit), so
   its coefficient may be computable from q₀.
3. Revisit r₀ = λ̄_π against the pressure-radius growth law (`coulomb-pshell-wired` arc).

## D5. The corpus Dirac spin-orbit point (follow-up "Derive", preregistered addendum)

The corpus already fixes one point as a §3b-cond class,
`QOU.MassTheory.RadialSpinOrbitReductionHypothesis` (`FramingSpinOrbitDiracScale.lean`):
C = −(q₀ − 1) = −0.1100 from the Dirac cross term and D = −(q₀ − 1)/4 = −0.0275 (premise:
Woods–Saxon flatness, Nilsson μ = 1/2). That class proves 7/7 gap dominance. Probe
`dirac_point_probe.py`, heavy band A > 40, detrended RMS before 10.31 MeV:

| point | δE at 28, 50, 82, 126 (ħω) | heavy RMS after | light RMS after | ²⁰⁸Pb δB |
|---|---|---|---|---|
| class (C, D) = (−(q₀−1), −(q₀−1)/4) | −0.08, −0.58, −0.84, **+0.04** | 11.15 | 10.46 | +4.0 MeV |
| bare Dirac D = −(q₀−1)² | +0.23, −0.12, −0.62, −1.06 | 9.84 | 10.64 | +8.4 MeV |

P5 failed: at the class point the Strutinsky shell energy does not bind 126 (gap dominance and a
negative shell energy are different criteria), and adding it at coefficient 1 makes both bands
worse. P6 failed: the bare-Dirac point lowers the heavy RMS, but the same Lean file proves it
fails 28 against 40, and choosing it by the residual would be selection against the target. Not
adopted. Scope (a): neither corpus point supplies a shell energy that the binding table supports.

## D6. The l² coefficient cannot come from the q-centrifugal term (Lean, sorry-free)

`QOU/Nuclear/QCentrifugalSign.lean` (generic ordered field, no ℝ, axioms
propext / Classical.choice / Quot.sound only; lean-direct exit 0): with s = q + q⁻¹ ≥ 2 the
balanced q-integers satisfy [n+1] − [n] ≥ 1, so n ≤ [n] and l(l+1) ≤ [l][l+1]
(`casimir_le_qcasimir`), and `qn_eq_balanced` ties the recurrence to [n](q − q⁻¹) = qⁿ − q⁻ⁿ.
So replacing l(l+1) by the symmetric q-Casimir in the centrifugal term, at any real q, only
raises high-l levels. The Nilsson l² term needs D < 0 (lowers them). Scope (b), invariant
q + q⁻¹ ≥ 2: the q₀-deformed centrifugal term cannot supply D. The q-HO cluster ladder in the
literature gets its sign from a separate fitted constant, not from q.

Remaining routes for D: a radial (surface-flatness) mechanism, as in the corpus class premise
D = −(q₀ − 1)/4, which D5 shows does not yield a shell energy the table supports.

## D7–D8. A sharp-surface nucleus supplies the l² term, but still not 126 (preregistered addendum)

Probe `square_well_probe.py`. Infinite spherical square well at the production radius
R = λ̄_π A^{1/3}, levels ħ² x_{nl}² / (2 m R²) with x_{nl} the zeros of j_l; Strutinsky as in D3
(γ = 1.2 ħω(A), M = 2), level list recomputed per A. No D and no fitted constant: the flat bottom
of the well is the l² term. Heavy band A > 40, detrended RMS before 10.31 MeV.

| case | δE at 28, 50, 82, 126 (ħω, A = 208) | heavy RMS after | light RMS after | ²⁰⁸Pb δB |
|---|---|---|---|---|
| D7 square well, no l·s | +0.92, +1.21, +1.97, +1.68 | 18.70 | 17.25 | −18.3 MeV |
| D8 square well + corpus C = −(q₀−1) | −0.13, −0.46, −0.30, **+0.70** | 11.05 | 13.12 | −2.0 MeV |

P7 holds: without l·s the well closes at 2, 8, 18, 20, 34, 40, 58, 92, 132, 138 and makes both bands
worse (scope a). P8 fails. With the corpus spin-orbit strength the surface shape does what D could
only do by hand in D4: 28, 50 and 82 become shell minima with no orbit-orbit constant. But 126 is
still not bound, the heavy RMS rises (10.31 → 11.05), and ²⁰⁸Pb gets 2 MeV *less* binding. This is
the same failure as the class point in D5, reached from a different D.

It is not the size of C. A diagnostic scan of the square well at A = 208 (no point chosen) gives
δE(126) = +0.81, +0.70, +0.62, +0.81, +1.16, +1.74 ħω for C = −0.06, −0.11, −0.15, −0.20, −0.25,
−0.30: 126 is unbound at every strength. The harmonic oscillator (D4/D5) and the sharp surface
(D8) are the two ends of the radial shape. At the corpus C, the HO end with the class D (D5) and
the sharp end (D8) both leave 126 unbound; only the scanned HO value D = −0.02 (D4, not adopted)
binds it. Scope (a): this
points to the radial profile between them (a finite surface thickness, as in a Woods–Saxon well),
which the corpus does not yet fix; it does not exclude spin-orbit or the l² term.
Not adopted; nothing wired.

## D9. Surface thickness from folding (preregistered addendum)

Probe `folded_surface_probe.py`. The production uniform ball R = λ̄_π A^{1/3} folded with a Yukawa
of range λ̄_π (closed form); the edge is read as the Woods–Saxon diffuseness
a = (r₁₀ − r₉₀)/(4 ln 3), exact for that shape. No fitted constant.

| A | 16 | 40 | 90 | 208 |
|---|---|---|---|---|
| a (fm), range λ̄_π | 0.78 | 0.90 | 1.00 | 1.06 |

Literature (comparison only): potential a ≈ 0.65 fm, density ≈ 0.55 fm. P9 held: the pion-range
fold is about 1.6× too soft at ²⁰⁸Pb. Diagnostic range scan at A = 208 (no value chosen):
a = 1.06, 0.53, 0.35 fm for range λ̄_π, λ̄_π/2, λ̄_π/3.

**Why half the range may be structural.** Every γγ-produced bond word has even length
(`gammaGamma_length_even`, sorry-free), so a nucleon–nucleon bond carries at least two crossing
strands, never one. `QOU/Nuclear/BondStrandDecay.lean` (sorry-free; axioms propext,
Classical.choice, Quot.sound) shows that **if** a bond's amplitude is E^(crossing count) (class
`StrandDecayMultiplies`, no instance), every γγ bond is a power of E² and a nonempty one is at
most E²; read archimedeanly with E = e^{−r/λ̄_π}, the leading range is λ̄_π/2. Literature
agrees: one-pion exchange averages out of a closed-shell mean field and the scalar two-pion part
survives (Ericson & Weise, *Pions and Nuclei*, 1988). Status: Conditional on that class. The
shell test on the λ̄_π/2 edge (D10) is not yet run. Nothing wired.
