# Results, stage X: the α-step shell term with the trace's own exact smooth part

Preregistration: `PREREGISTRATION-stage-x.md` (pushed 9361d8b1a7f before X0–X3 ran; addendum X4
pushed 514856a88d8 before X4 ran). Producer and scoring as stages S1, S2 (main `2da3d7240`, arm_4,
1,051 emitters, AME2020). Diagnostic only: nothing fitted, wired or adopted; no measured value in
any proof. Numbers printed by `stage_x.py` → `stage-x.json` and `stage_x4.py` → `stage-x4.json`.

## 1. Short answer

1. **The spectrum's energy zero cannot be tied to the trace by PR 14440's depth rule.** With
   V₀ = E_F + B/A, the oscillator's own Fermi level ħω λ̃(A/2) is 1.42 E_F (E_F = 35.05 MeV on the
   producer's r₀ and m), about 14.7 MeV per nucleon too high at every A from 148 to 268. The
   exact limit is (5/2)(4/(3π))^{2/3} = 1.4119, reached already at A = 268 (1.4184). Read
   literally (row X3) that tie gives a median Q_α error of 1,276 %. The only zero consistent with
   both the spectrum and the trace is V₀ = ħω λ̃ + μ; with it, "removed orbitals minus the trace's
   chemical potential" is row X2.
2. **An exact smooth part with no width, order or fit exists, and it reproduces the plateau
   Strutinsky one.** Every coefficient is in ℚ[C_K(q₀), 11/500]; the chemical potential is the
   root of one polynomial (Cardano for the bare oscillator). Shell energies at 28, 50, 82, 126
   (units ħω): exact X4 −0.05, −0.56, −1.11, −1.22; S2 plateau −0.04, −0.53, −1.03, −1.31.
3. **It does not beat arm_4.** X4 median 34.1 % (arm_4 18.44 %, S2 35.2 %). So S2's failure was
   not its smoothing: once the smooth part is exact, the shell step is still too large.
4. **The closure jumps do not depend on the smooth part at all.** Z82 jump 5.27–5.29 MeV in every
   row X1–X4 (AME 2.40); N126 4.00–4.03 (shell step). The jump is the spectrum's sharp gap
   (0.53 ħω after 82, 0.36 ħω after 126); a smooth function of M cannot move it. Bringing the
   closure jump down needs the occupations to change across the gap (pairing) or a different gap.

## 2. X0: the energy-zero tie (A ≡ 0 mod 4, 148–268)

| A | ħω λ̃(A/2) / E_F | mismatch (MeV per nucleon) |
|---|---|---|
| 148 | 1.4215 | 14.77 |
| 208 | 1.4196 | 14.70 |
| 268 | 1.4184 | 14.66 |

Reason: λ̃ ~ (3M)^{1/3} and ħω = (5/4)(3/2)^{1/3} ħ²/(m r₀²) A^{−1/3} give ħω λ̃ → (5/4)(3/2)^{2/3}
ħ²/(m r₀²), while E_F = ½(9π/8)^{2/3} ħ²/(m r₀²); the ratio is (5/2)(4/(3π))^{2/3}. The oscillator
Fermi level counts the potential energy at the surface, which a Fermi gas at the same density
does not.

## 3. The exact smooth part

- Every shell's centroid is exactly N (the ℓ² and ℓ·s parts are traceless on a shell); checked to
  10⁻³⁵, and the formula reproduces all 196 producer levels to 10⁻⁴⁰.
- Bare oscillator (X1, X2): Ñ(E) = E³/3 − E/4, Ẽ(E) = E⁴/4 − E²/8 − 17/960 (Euler–Maclaurin,
  constants exact in ℚ, checked). Pure-oscillator shell energies are negative at 2, …, 112
  as they must be.
- With the shell moments (X4): m_r(N) = Σ mult · εʳ is a quasi-polynomial of degree 2r + 2;
  its even and odd polynomials come from exact interpolation (checked on two extra points to
  10⁻⁵⁹), and their average is the smooth part (the (−1)^N part is pure oscillation).
  ρ̃(E) = E² − ¼ + Σ_{r=2}^{R} (−1)^r/r! p_r^{(r)}(E − 3/2). R = 2 and R = 4 change any step by at
  most 0.02 ħω.

## 4. Rows

| row | median | A < 150 | 150–209 | A ≥ 210 | Z, N ≤ 150 | N126 jump (AME 2.36) | Z82 jump (AME 2.40) |
|---|---|---|---|---|---|---|---|
| arm_4 | 18.44 % | 30.2 % | 24.2 % | 8.2 % | — | 3.11 | 4.21 |
| S2 order 6 (plateau, diagnostic) | 35.2 % | 68.8 % | 37.0 % | 22.7 % | 38.0 % | 3.28 | 5.52 |
| X1 bare oscillator, exact | 51.0 % | 86.0 % | 66.8 % | 32.0 % | 53.3 % | 3.23 | 5.50 |
| X2 removed minus λ̃ at midpoint | 51.0 % | 86.1 % | 66.8 % | 32.0 % | 53.4 % | 3.23 | 5.50 |
| X3 PR 14440 depth tie | 1,276 % | 3,567 % | 1,390 % | 873 % | 1,349 % | 3.15 | 5.34 |
| **X4 with shell moments, R = 4** | **34.1 %** | 67.4 % | 36.2 % | 22.5 % | 37.0 % | 3.26 | 5.57 |
| X4, R = 2 | 34.3 % | 65.1 % | 37.9 % | 21.2 % | 36.6 % | 3.25 | 5.56 |
| X4, no deformation step | 36.9 % | 81.5 % | 38.4 % | 23.2 % | 40.2 % | 3.48 | 6.00 |

Median shell step in 150–209: arm_4 −0.44, X1 −2.19, X4 −0.26 MeV. X1's extra −1.9 MeV is the
smooth drift that the shell-moment terms remove.

## 5. Deviations from the preregistration

- X1's expectation (within 2 points of S2) failed: 51.0 % against 35.2 %. Diagnosed before X4 and
  written into addendum X4: the bare degeneracy ignores the spread of levels inside a shell,
  about ħω/2 at N = 5, 6.
- X4's bisection for λ̃ is used for M ≥ 8 only (below that the moment polynomial's count is not
  monotone near E = 3/2; no emitter needs it).
- The spectrum check needed the two N = 7 subshells (1j15/2, 2h11/2) that the producer includes.

## 6. Reading

The construction the owner asked for exists in exact form: shell step = removed orbitals minus
the difference of an exact polynomial smooth energy, with the chemical potential the root of an
exact polynomial whose coefficients lie in ℚ[C_K(q₀), 11/500]. It agrees with plateau
Strutinsky, so it is the same physics without the width. The α step it gives is worse than
arm_4's interpolated shell table, and the misfit is the closure jump, set by the spectrum's sharp
gaps. Nothing is adopted.

## Exact rewrite (owner card 2026-12-15, "Rewrite with exact intervals")

`stage_x.py` and `stage_x4.py` now compute every quantity of the stage exactly (`exact_iv.py`). The
producer's values are read as the exact rationals they denote. The shell moments, their interpolating
polynomials, the smooth density and every sum are exact rationals. The smooth chemical potential, the
cube roots `A^{1/3}` and π are closed rational intervals proved to contain them (exact bisection of an
increasing function whose monotonicity is checked, Machin's series with its alternating remainder).
Medians are taken as intervals (the median is monotone in each argument). The widest interval used is
below 10⁻⁵⁴ (`max_enclosure_width` in both JSON files).

Every number reported above is unchanged: all 222 numeric fields of `stage-x.json` and all 59 of
`stage-x4.json` agree with the earlier run to 10⁻⁹ relative (the earlier run's own display rounding).
The interpolation and step identities, previously checked to 10⁻³⁰, now hold exactly or on the intervals.
