# Spin-orbit strength C and orbit-orbit coefficient D from the ribbon twist (2026-12-04)

Bean `qou-jn4w` (shell follow-up "Next 1–2" of
[`2026-12-04-shell-and-coulomb-attribution.md`](2026-12-04-shell-and-coulomb-attribution.md),
PR #11271), related `qou-frso`. Campaign epic `qou-2tzh`. Probe:
`computations/probes/spin_orbit_from_twist/`, preregistered in its `PREREGISTRATION.md`
(commit `919a5ad20`, before the first run). Nothing is wired. AME2020 enters only through the
detrended residual, as a comparison boundary.

Convention (units of ħω): e = n + 3/2 + D l(l+1) + C (l·s).

## Literature (read first)

- Mayer, Phys. Rev. 75 (1949) 1969; Haxel, Jensen, Suess, Phys. Rev. 75 (1949) 1766: l·s is
  added to the oscillator by hand; its strength is fitted.
- Nilsson modified oscillator (MHO): V = ½ħωρ² − ħω k {μ(L² − ⟨L²⟩_N) + 2 L·S},
  ⟨L²⟩_N = N(N+3)/2. In our convention C = −2k, D = −kμ. Values for the ²⁰⁸Pb region quoted
  by Raychev et al.: k = 0.07, kμ = 0.024 (N ≥ 4), so C = −0.14, D = −0.024, C/D = 5.83.
- Raychev, Roussev, Lo Iudice, Terziev, J. Phys. G 24 (1998) 1931 (nucl-th/9709034): the
  u_q(3) ⊃ so_q(3) oscillator, E = ħω{[n]q^(n+1) − q(q−q⁻¹)/[2]·[l][l+1]}, expands as
  ħω{n + τ(n(n+1) − l(l+1)) + O(τ²)}, q = e^τ. The l² term comes from the deformation; the
  spin-orbit κ is a free constant. Their τ, fitted to the MHO: 0.021948.
- Relativistic mean field: the l·s strength comes from the Dirac scalar and vector potentials
  (e.g. Sulaksono, Mart, Bahri, nucl-th/0502014, which derives κ, μ from RMF potentials).
- Strutinsky (1967), Brack et al. (1972): smoothing as in the sibling probe.

None of these is in `library/`; the two arXiv papers were read online on 2026-12-04.

## The derivation attempted (Reading R-J)

Two corpus facts and one identification.

1. Ribbon twist on spin j: θ_j = q^(j(j+1)) (`def:strand-twist-datum`, JW scalar
   (−1)ⁿA^(n(n+2)), A = q^(1/4)).
2. Test A (sympy, passes): the q-oscillator rotational term −q(q−q⁻¹)/[2]·[l][l+1] has
   O(τ⁰) coefficient 0 and O(τ) coefficient −l(l+1). So at leading order it is −ln θ_l: the
   orbit-orbit term of the q-oscillator is the log ribbon twist of the orbital spin.
3. Reading R-J: the spin strand rides the same ribbon, so the rotational term sees the total
   J = L + S. Replace [l][l+1] by [j][j+1] − [½][3/2]. Since j(j+1) − 3/4 = l(l+1) + 2 l·s,
   test A also gives C = −2τ, D = −τ at O(τ), **ratio C/D = 2 exactly**, with τ = ln q₀ =
   0.104341 and no free number.

This is not the excluded route of the 2026-07-06 audit (l·s from a scalar oscillator): spin is
an added strand; only the coupling rule (twist on J) is new.

## Results

| scheme | 7 largest gaps (cum ≤ 184) | hits / FP | δE at 28, 50, 82, 126 (ħω) | heavy RMS 10.31 → |
|---|---|---|---|---|
| R-J exact q-forms, q = q₀ | 2, 14, 28, 70, 76, 106, 148 | 2 / 5 | −0.69, −0.54, +1.60, +2.42 | 19.08 |
| R-Jsub (Nilsson form, C = −2τ, D = −τ) | 2, 6, 8, 14, 28, 44, 56 | 3 / 4 | −2.00, −2.67, +3.82, +8.00 | 42.52 |
| MHO ²⁰⁸Pb literature (comparison only, fitted) | 2, 8, 20, 28, 50, 82, 126 | 7 / 0 | −0.09, −0.62, −1.11, −0.99 | 10.02 |

Preregistered predictions: A pass (held), B fail (held), C fail (held).

- **Scale.** C_RJ / C_MHO = 1.49, D_RJ / D_MHO = 4.35, ln q₀ / τ_Raychev = 4.75. The
  orbit-orbit term is far too strong at τ = ln q₀; it drops high-l levels across whole shells.
- **Ratio, the stronger result (diagnostic E).** With C/D locked at 2, no strength works: a
  scan of τ′ = 0.0001…0.15 reaches at most 5 of 7 (best at τ′ = 0.0198, closures
  2, 8, 20, 40, 70, 82, 126; 28 and 50 missing). In the MHO family, ≥ 6/7 with ≤ 1 false
  positive needs μ between 0.10 and 0.85; μ = 1 (which is C/D = 2) never works. So R-J fails at
  every scale, not only at ln q₀. Scope (a): this is under the crude gap criterion
  (`framing_spin_orbit_magic_probe.py`), not a proved exclusion.
- **Machinery check.** The fitted MHO point reproduces 7/7 and lowers the heavy RMS slightly
  (10.31 → 10.02), so the scoring can see a correct shell term. That point is a literature fit
  and is not proposed.

## What this means

The ribbon twist fixes the **shape** of both terms (2l+1 for l·s, l(l+1) for orbit-orbit) and,
under R-J, their **ratio**. The ratio comes out μ = 1; nuclei need μ ≈ 0.3–0.4 (MHO) and the gap
test needs μ ≤ 0.85. Equivalently, real nuclei have l·s about three times stronger, relative
to l², than one ribbon can give. In the literature that extra strength is relativistic: it comes
from the Dirac scalar-plus-vector potentials, not from the orbital deformation. So the open
derivation is now sharper:

1. **C needs a second source.** A spin-orbit strength independent of the orbit-orbit
   deformation, e.g. the categorical Dirac cross term (`framing_spin_orbit_dirac_scale_probe.py`
   lists candidate scales, none derived; its 7/7 point `D = −(q−1)/4` is a selection, not a
   derivation).
2. **D from τ is too large.** If D is the q-oscillator term at q = q₀ it is 4.35× the MHO value;
   if the oscillator's deformation is not q₀, what fixes it is open.
3. A bookkeeping slip, recorded: the first run reported test A as failed because the checker
   substituted j² symbolically and produced a spurious square root. The checker was fixed (it now
   compares the O(τ) coefficient with −(j(j+1) − 3/4) directly); the prediction was not edited.

## Next

- Look for a corpus source of l·s strength that is independent of the oscillator deformation
  (Dirac cross term, tensor letter of `g5-exchange-sign-tensor`), and test it against the μ
  window first; any candidate with μ outside 0.10–0.85 is excluded before scoring residuals.
- Do not adopt any τ′ or μ from the windows above; they are selection against the target.
