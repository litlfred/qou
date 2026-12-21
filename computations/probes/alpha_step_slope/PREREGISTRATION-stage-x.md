# Preregistration, stage X: the α-step shell term with the trace's own exact smooth part

Thread "Derive the α-step shell term from the trace", 2026-12-15. Written and pushed before
`stage_x.py` runs. Sibling of addenda 2–5 of `PREREGISTRATION.md` (same producer, same scoring,
same emitter set); kept in its own file so the K₄ thread's addenda do not conflict. Diagnostic
only: nothing fitted, wired or adopted; no paper block or Lean file changes; no measured value in
any proof. Scores against AME2020 are reported, never fed back.

Owner ruling 2026-12-15 (verbatim): *"I don't want a standard fixed unless we can drive it from
qou."* and *"… I think we want some kind of exact algebraic or combinatorial formula."* So: no
smoothing width, no curvature order, no plateau condition, no pairing constant.

## Literature

- Strutinsky (1967), Brack et al. Rev. Mod. Phys. 44 (1972) 320 §III: δE = Σ_occ e_k − Ẽ, with
  dẼ/dM = λ̃. For a spectrum whose shell degeneracy is a polynomial, the Strutinsky smooth density
  with any curvature order ≥ 2 equals the Weyl (Euler–Maclaurin) density of that polynomial;
  Brack and Bhaduri, *Semiclassical Physics* §3.2: for the 3D harmonic oscillator with spin,
  g̃(E) = E² − 1/4 in units ħω (E counted with the zero-point 3/2).
- Bohr–Mottelson vol. I §2-1: Fermi level one separation energy below zero, V₀ = E_F + B/A
  (the depth rule of PR 14440).

## Object

The producer's spherical Nilsson centroids e_k (`unit_doublets_98`, the `(1, C_K(q₀), 11/500)`
spectrum, chamber order, Kramers doublets), in units ħω(Ā) = `hw_bm_pref` · Ā^{−1/3},
Ā = A − 2. The centroid formula is e = N − D(ℓ(ℓ+1) − N(N+3)/2) + (spin–orbit), and both the ℓ²
and the ℓ·s parts are traceless on each oscillator shell N, so **every shell's centroid is exactly
N**. The shell N holds (N+1)(N+2) states. With E = e + 3/2 the smooth part is therefore fixed by
that degeneracy polynomial alone (Euler–Maclaurin, lower-end constants included, all exact in ℚ):

- Ñ(E) = E³/3 − E/4  (smooth count; the constant is 0),
- Ẽ(E) = E⁴/4 − E²/8 − 17/960  (smooth energy; the constant cancels in every step).

The smooth chemical potential λ̃(M) is the real root of λ³ − (3/4)λ − 3M = 0 (Cardano; one real
root for M ≥ 1): an algebraic number of degree ≤ 3 over ℚ(M). No width, order or fit enters.
Stated approximation: the ℓ² and ℓ·s terms shift the smooth density only at second order in
(C_K, D); that shift is not included.

## Check X0: can the spectrum's energy zero be tied to the trace? (statement and numbers)

The trace's chemical potential is μ(A) = S_reg(A)/4, with S_reg = 4 a_vol − a_surf(A^{2/3} −
(A−4)^{2/3}) arm_4's bulk α step (`stage-t1.json`). PR 14440's tie puts the well bottom at
−V₀, V₀ = E_F + B/A, with E_F = (ħc)²(9π/8)^{2/3}/(2 m r₀²) the Fermi energy of the uniform
sphere of the same radius r₀A^{1/3} that fixes ħω (r₀ = `r0_fcc_fm`, m = `m_p_pred`), and
B/A = a_vol − a_surf A^{−1/3} the same bulk trace. The tie holds when the oscillator's own Fermi
level, ħω λ̃(A/2) above the bottom, equals E_F. Exact limit, written now:
ħω λ̃(A/2) / E_F → (5/2)(4/(3π))^{2/3} ≈ 1.412 as A → ∞ (λ̃ ~ (3M)^{1/3}). Report the ratio
for A ≡ 0 mod 4, 148 ≤ A ≤ 268, and the mismatch in MeV per removed nucleon.
**Expectation: the tie fails by about 41 % of E_F** (the oscillator's Fermi level carries
potential energy at the surface that a Fermi gas does not). If so, E_F + B/A is not the depth of
this spectrum, and the only zero consistent with both the spectrum and the trace is
V₀ = ħω λ̃ + μ.

## Rows (per species τ, α removes the top two states, M → M − 2)

c_shell^row = ħω(Ā) (Δ_p + Δ_n) replaces arm_4's shell step c_shell, every other term held; each
row also with arm_4's deformation step removed.

- **X1 (primary): exact Weyl smooth part.** Δ(M) = E_{M−1} + E_M − [Ẽ(λ̃(M)) − Ẽ(λ̃(M−2))].
  Checked: δE(M) − δE(M−2) identity to 10⁻³⁰; for the pure oscillator (C = D = 0) δE is negative
  at 2, 8, 20, 40, 70, 112.
- **X2: removed orbitals minus the trace's chemical potential at the shared midpoint.**
  Δ(M) = E_{M−1} + E_M − 2 λ̃(M − 1). (X1 and X2 differ by λ̃''-terms, expected < 0.01 ħω.)
- **X3: the depth tie of PR 14440, literally.** Energies from the continuum, ε_k = ħω E_k − V₀,
  V₀ = E_F + B/A at the parent A; c_shell = Σ_removed ε_k + 4 μ(A). Run whether or not X0 passes;
  labelled as the test of that tie.

Metrics as addendum 3: 1,051 median |r|/Q_AME, band medians (A < 150, 150–209, ≥ 210), the
median for Z, N ≤ 150 (spectrum holds 196 states; emitters with Z or N > 192 keep arm_4's step),
the N126 and Z82 jumps (model, AME, shell), δE/ħω at 28, 50, 82, 126.

## Expectation

X1 ≈ X2 ≈ S2 order 6 (35 %; within 2 points), because the plateau Strutinsky smooth part of S2
should already sit near the exact Weyl one. If so, S2's failure was not the smoothing: a
spherical spectrum with sharp occupations overstates the closure step (Z82 jump ≈ 5.5 against
AME 2.4 MeV), whatever smooth part is subtracted. X3 fails by a near-constant offset of order
4 × 0.4 E_F per α step. Whether any row beats arm_4's 18.44 % is open; expected not.

Precision: mpmath 40 dps; the smooth constants are exact rationals checked in the script.

## Addendum X4: the exact smooth part with the shell moments (2026-12-15; after X0–X3 ran, before X4 runs)

**Why.** X1 came out at 51 %, not near S2's 35 % (expectation failed): δE/ħω at 28, 50, 82, 126
is −0.54, −1.81, −3.95, −7.10, against S2's −0.04, −0.53, −1.03, −1.31. The Weyl part of the bare
degeneracy (N+1)(N+2) uses only each shell's centroid. The levels spread inside a shell
(ℓ² and ℓ·s), and that spread changes the smooth part at second order; at N = 5, 6 the spread
is about ħω/2, so the correction is about 1 % of Ẽ, the size of δE itself.

**Exact construction (no width, order or fit).** Write each level as E = N + 3/2 + ε with
ε = −D(ℓ(ℓ+1) − N(N+3)/2) − ℓC (j = ℓ + ½, multiplicity 2ℓ+2) or + (ℓ+1)C (j = ℓ − ½,
multiplicity 2ℓ), C = C_K(q₀), D = 11/500, ℓ ≡ N mod 2. Taylor-expanding each delta function in
ε, the sharp density is Σ_r (−1)^r/r! dʳ/dEʳ Σ_N m_r(N) δ(E − N − 3/2), with the shell moments
m_r(N) = Σ_{ℓ, ±} mult · εʳ (m₀ = (N+1)(N+2), m₁ = 0). Each m_r is a quasi-polynomial in N of
degree ≤ 2r + 2 (one polynomial on even N, one on odd N); by Poisson summation the smooth part
of Σ_N p(N) δ(x − N) is p(x) exactly, and a (−1)^N part has no smooth part. So with p_r the
average of the even and odd polynomials (each found by exact interpolation through 2r + 3
values and checked on two more),

ρ̃(E) = E² − 1/4 + Σ_{r=2}^{R} (−1)^r/r! p_r^{(r)}(E − 3/2),
Ñ(E) = E³/3 − E/4 + Σ_{r=2}^{R} (−1)^r/r! p_r^{(r−1)}(E − 3/2)  (no new constant for r ≥ 1),

λ̃(M) the root of Ñ(λ) = M above the r = 0 root (certified bisection), and the step
Ẽ(M) − Ẽ(M−2) = ∫_{λ̃(M−2)}^{λ̃(M)} E ρ̃(E) dE by exact polynomial antiderivative. Every
coefficient lies in ℚ[C, D]; only C is evaluated (40 dps).

**Rows.** X4 (primary, R = 4) and X4-R2 (R = 2): the step of row X1 with this smooth part; each
also without arm_4's deformation step. Metrics as above, plus δE/ħω at 28, 50, 82, 126 and the
R = 2 → 4 change.

**Expectation.** δE at the closures moves to within 0.3 ħω of S2's plateau values and the median
to within 3 points of S2's 35 %; R = 2 and 4 agree to 1 point. The closure jumps do not change
(they are the sharp gaps; a smooth part cannot move a jump). Not expected to beat 18.44 %.
