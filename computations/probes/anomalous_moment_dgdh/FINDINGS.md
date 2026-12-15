# Findings: the electron anomalous moment from real-photon Compton scattering

2026-12-15. Preregistration: `PREREGISTRATION.md` (committed before any code). All four
predictions (P1 to P4) hold. No measured value is used anywhere.

## What was shown

| prediction | result | where |
|---|---|---|
| P1: I = ∫₀^∞ g(x)/x² dx = 1 exactly | holds: antiderivative F found, F' − g/x² ≡ 0, F(0⁺) = −1, F(∞) = 0 | `dgdh_stage1_probe.py`; Lean `AnomalousMomentIntegral.improper_integral_eq_one` |
| P2: g/x² → 4 at 0⁺, g ~ −2 ln x at ∞ | holds | `dgdh_stage1_probe.out.txt` |
| P3: Lamb constant C_a = 3π a/(4α) = 3/8 at a = α/(2π) | holds | stage 1; Lean `lamb_constant_of_kappa` |
| P4: the tree Compton helicity difference, differentiated in the bare Pauli coupling, equals PHV Eq. 12 | holds identically in x (sympy difference 0, lab frame, density matrices, no square roots, 4 s); independently, the CM-frame spinor version agrees exactly at 7 rational energies x ∈ {11/50, 5/8, 3/2, 20/9, 4, 12, 40} | `dgdh_stage2_symbolic.py` (+ `.out.txt`); `dgdh_stage2_exact.py` (+ `.out.txt`) |

So, given the derivative GDH sum rule (Pascalutsa, Holstein and Vanderhaeghen 2004, Eq. 10),
the tree Compton graphs alone give κ = α/(2π): Schwinger's value, with real photons only.

Implementation notes. Stage 1's 50-digit quadrature cross-check (in the preregistration) ran
once (|I − 1| below 1e-49 once the near-zero cancellation was given guard digits) and was then
removed, so the probe is exact sympy.

Stage 2 first ran in the centre-of-mass frame with explicit spinors. With √s symbolic the
energies carry nested square roots (√(E+1)) through 4×4 products in four symbols, and that run
did not finish in 10 minutes, so it is used only at 7 rational values of √s. The symbolic run
works in the lab frame with the initial electron as the density matrix (p̸ + 1)(1 + γ⁵S̸)/2 and
ω' = x/(1 + x(1 − c)), so every quantity is rational in x, cos θ and sin θ, and it proves P4
identically in x as preregistered. A first, numerical version (30-digit spinors, finite
difference in κ₀) matched to 1e-19 at 7 energies; it is kept outside the repository because it is
non-exact compute.

## Lean (sorry-free, standard axioms only)

- `QOU/StandardModel/AnomalousMomentSumRule.lean` (ring-first, no fractions):
  `cleared_antiderivative` (the antiderivative identity for any derivation D with D x = 1 and
  (1+2x)·D L = 2), `kappa_of_sum_rule` (4πακ = 2α²I, I = 1 ⇒ 2πκ = α), and
  `lamb_constant_of_kappa` (4αC = 3πκ, 2πκ = α ⇒ 8C = 3).
- `QOU/Transcendental/StandardModel/AnomalousMomentIntegral.lean` and its chain
  `AnomalousMomentIntegral/{Deriv,FTC,LogAtTop,FAtTop,LogRemainder,FAtZero}.lean`, one
  archimedean statement per module: ∫_ε^T g/x² → 1 as ε → 0⁺, T → ∞.

## What is not shown (the named inputs)

1. The derivative GDH sum rule itself. It rests on two assumptions: the low-energy theorem
   (Low; Gell-Mann and Goldberger) that identifies the forward Compton spin-flip amplitude at
   zero energy with κ², and an unsubtracted dispersion relation in the photon energy (the
   high-energy behaviour). Cited: Gerasimov 1966; Drell and Hearn 1966; Pascalutsa, Holstein and
   Vanderhaeghen 2004. Every state in it is on shell: the sum rule integrates real
   photoabsorption cross sections.
2. That QOU's photon vertex is the tree Compton vertex with charge e and Dirac moment g = 2
   (κ₀ = 0 baseline). The vertex weight 1 (`LambVertexWeight`, `LambTwoVertex`) and the twisted
   Dirac square (g = 2, PR #14740) are the corpus pieces; the identification is a named
   hypothesis here.
3. The Pauli contact shift ΔE = a (Zα)⁴ m / n³ of an S level, used for P3. Cited: Eides, Grotch and Shelyuto,
   Phys. Rep. 342 (2001).

## Why this route

By the optical theorem Δσ₁ is the absorptive part of the forward Compton amplitude at one
loop, so the sum rule is dispersively equivalent to the loop calculation. What changes is the
input: every quantity in it is an on-shell cross section of real photons, and no off-shell
photon propagator is used.

The Schwinger one-loop vertex is a virtual-photon loop, and the owner ruling "virtual photons do
not exist in QOU" (2026-11-16, re-confirmed 2026-11-21) excludes it as a derivation. The
derivative GDH sum rule needs only real photons and tree graphs.
