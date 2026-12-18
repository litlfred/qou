# Casimir ε-vacuum conjecture: what is wrong with the mode count, and what is proved

Owner, 2026-12-14, verbatim: *"Keep exploring mode count. What is the issue
exactly? Give more detail"*; then card tap *"Do all three below"* (audit
note, Lean proof of the exact lattice sum, restated conjecture for approval).
Earlier work: `docs/audits/2026-05-30-casimir-epsilon-vacuum-investigation.md`
(six prefactor probe sweeps, all template fitting; Hoefsmit additivity on
disjoint unknots). This note does not repeat them.

## Literature (read first)

| Source | What matters here |
|---|---|
| Casimir 1948 | Plate modes k = nπ/d; energy per area −π²ħc/(720 d³) after regularising Σ n³. |
| Euler–Maclaurin / Ramanujan summation (Hardy, *Divergent Series*, ch. 13) | For a smooth cutoff, Σ n³ f(n/Λ) = Λ⁴∫x³f + ζ(−3) + o(1), with ζ(−3) = −B₄/4 = 1/120. A sharp cutoff gives Faulhaber's N²(N+1)²/4, whose constant term is 0. |
| Lattice Casimir effect (1+1 dimensions) | On a chain of L sites with Dirichlet ends the energy is bulk + surface − π/(24L) + O(L⁻³), from ζ(−1) = −1/12. |
| Rep U_q(sl₂) at q = e^{iπ/L} (Kirillov–Reshetikhin truncation) | The fusion graph of V₁ is the Dynkin path A_{L−1}; quantum dimensions [k]_q = sin(kπ/L)/sin(π/L) are its Perron vector. |

## The four problems with the stated conjecture (text before 2026-12-14)

The old text is in the Recycle Bin: `fsh-guts/retired-blocks/appendix-surreals/casimir-epsilon-vacuum.md` (branch `cat/cat-harness/fsh-guts`, commit 1134b1f645).

1. **N_○ is not defined.** No object is "the unknot components of the vacuum
   between plates". Under the normalised Markov trace, an unlink of k components
   has the trace of the vacuum, so k is invisible. Since the 2026-12-07 ruling the
   vacuum is not counted in N at all.
2. **Units.** The left side, N_in − N_out, is a count. The right side,
   −(π²/720)(A/d³) ħ_q² ħc ε⁻¹, has the units of energy (ħc·A/d³). ħ_q = 1 − q⁻¹ has no units, so it
   cannot "ensure dimensional consistency".
3. **No plates.** A Casimir term needs a boundary condition that selects the
   modes, i.e. an operator with spectrum nπ/d. The categorical model had none.
4. **The regulator decides the value, and a surreal sharp cutoff gives 0.**
   Σ_{n≤ω} n³ = ω⁴/4 + ω³/2 + ω²/4 has standard-part-relevant constant term
   0, not 1/120. "Infinite count × infinitesimal" does not by itself produce
   π²/720; the conjecture must name its regulator. (The 2026-05-30 audit's
   ε-scaling question is a fifth, separate issue, about ε⁻¹ against ε⁻².)

New relative to the 2026-05-30 audit: points 1 (after the vacuum ruling), 2
(physical units rather than ε-rank), 3 and 4.

## What is proved (this change, sorry-free, no measured values)

| Statement | Lean |
|---|---|
| 2 sin(θ/2) Σ_{k=1}^{L−1} sin(kθ) = cos(θ/2) − sin(θ/2), θ = π/(2L); i.e. E(L) = ½(cot(π/4L) − 1) for the Dirichlet chain A_{L−1} | `QOU.Observations.DirichletChain.vacuum_sum_closed_form` (`QOU/Transcendental/Observations/DirichletChainVacuum.lean`, one archimedean theorem) |
| 4 Σ_{n≤N} n³ = N²(N+1)²; hence N² divides it (no constant term) | `QOU.Observations.CasimirSharpCutoff.four_mul_sum_cubes`, `sq_dvd_four_mul_sum_cubes` (over ℕ) |
| ζ(−3) = 1/120; π²/720 = ζ(2)ζ(−3) (numerical identity) | `QOU.Observations.CasimirZeta.casimir_prefactor_zeta` (PR #14292) |

Numerical check of the closed form (mpmath, 40 digits): E(L) − ½(cot(π/4L) − 1) =
0 to 40 digits for L = 5, 10, 50, 200; L·(E − 2L/π + ½) → −π/24 (−0.13090 at
L = 200 against −0.1308997).

The expansion E(L) = 2L/π − ½ − π/(24L) + O(L⁻³) is the cotangent Laurent
series and is not formalised here.

## Inference (not in the corpus before this change)

Plates at distance L are modelled by truncating at q = e^{iπ/L}. The corpus
keeps the aether parameter q₀ real and not a root of unity
(`conj:root-of-unity-truncation`, `rem:tv-rt-string-net-root-of-unity-only`), so
this is the second regime, not q₀. The passage to q₀ is open.

## Restated conjecture

See `conj:casimir-epsilon-vacuum` on this branch. It states plates, modes and
the proved 1+1 result. It cites the smooth-regulator 3+1 result as textbook,
records the sharp-cutoff no-go, and leaves one conjecture: a surreal weight on
modes, fixed by the ε-vacuum axiom, whose standard part reproduces the
smooth-regulator finite part. The text change needs the owner's approval
before merge.
