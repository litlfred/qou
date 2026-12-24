# Completeness of the hydrogen spectrum

Date: 2026-12-23. Asked by the owner in the work on issue #18302: explicit, symbolic states;
"\int dP(lamda)=1 .... Can we get that in from observabiliy assumptions directly?"; "For s states, do
we need a 1dim formal group law../length scale factors?". This note closes two items listed as inputs
in `2026-12-23-coulomb-derivation-gaps.md`: that the explicit states are all the bound states, and
that the dipole sum rule is a sum over all states. No measured value enters.

## What is proved

Notation: `ν = ℓ + 1`, `b` the Coulomb coupling, `H = −d² + ν(ν − 1)/r² − 2b/r` on `(0, ∞)`.

| Statement | Lean | Over |
|---|---|---|
| The Laguerre states of one scale `p` have a three-term recurrence; `H − E` is tridiagonal on them, and diagonal at `E = −p²` | `CoulombSturmianMatrix`: `lagA_recurrence`, `hamiltonian_apply`, `hamiltonian_ne`, `mass_far` | any commutative ring |
| For finitely many levels with unit differences, `Σ P_i = 1`, and `⟨x, f(s) x⟩ = Σ f(v_i) ⟨P_i x, P_i x⟩` | `SpectralResolution`: `sum_proj`, `pairing_eq_sum` | any commutative ring |
| `H + c` on polynomials: diagonal on the Laguerre states, onto when the coupling is zero; the level scales are ordered and distinct | `CoulombFormAlgebra`: `hamPoly_lag`, `hamPoly_surjective`, `lag_induction`, `ladder_injective` | commutative rings with the needed units; ordered commutative rings |
| The Laguerre states of any one scale are dense in the energy norm | `CoulombFormDomain.core_dense` | `ℝ`, `ℂ` |
| There is no bound state at energy `≥ 0` | `CoulombLevels.no_level` | `ℝ`, `ℂ` |
| Below `0` the spectrum is the ladder `−(b/(n + ν))²`, and each eigenspace is spanned by the explicit state | `CoulombLevels.eigen_eq_smul`, `CoulombSpectrum.ae_level` | `ℝ`, `ℂ` |
| **Completeness.** `∫ g dμ = Σ_n g(E_n) abs⟨S_n, x⟩²/‖S_n‖² + ∫_{[0,∞)} g dμ`, where `μ` has total mass `‖x‖²`, and no single energy `≥ 0` has weight | `CoulombSpectrum.integral_eq`, `atom_nonneg` | `ℝ`, `ℂ` |
| The 1s dipole: the sum over the P levels and the continuum of (excitation energy × weight) is `1/p` | `DipoleStates.sum_rule` | `ℝ`, `ℂ` |
| The Bethe logarithm of 1s is the sum over all P states, equal to the explicit series, with no hypothesis on the states | `DipoleStates.bethe_log_states` | `ℝ`, `ℂ` |

The last line uses the explicit resolvent of `CoulombDipoleResolvent`. That the logarithmic moment is
finite is also proved from that resolvent (`LogMomentIntegrable.integrable_mul_log`).

## Why it holds

Below zero, take the Laguerre states of scale `q`. On them `H + q²` is diagonal with entries
`2(q(n + ν) − b)`, up to positive weights. If no entry is zero, their absolute values are bounded below
relative to `2q(n + ν)`, so `H + q²` has a bounded inverse, and `−q²` is not in the spectrum. If one
entry is zero, `−q²` is a level.

At energy `Λ ≥ 0`, the Laplace transform `F(z)` of a solution satisfies
`(z² + Λ) F′ = −(2νz − 2b) F`. Its solutions grow at the edge `Re z = 0` too fast for a
square-integrable function.

## Does completeness follow from the observability assumptions?

Only in part.

* **The Frobenius pairing and the volume forms.** The non-degenerate Haar pairing makes each finite
  truncation `A_{≤J}` of the vacuum algebra self-dual. That gives the finite statement `Σ P_i = 1`
  when, in addition, the operator is annihilated by a polynomial whose roots have unit differences.
  The unit condition is needed: over `ℤ × ℤ` with levels `0, 2` it fails.
* **The observability axiom** says that the adjoint representation has no invariant. It does not speak
  about functions of the radius.
* **The volume constraint** `Λ²V ≅ 1` fixes the pairing on the fundamental representation. It also does
  not reach the radial space.

What is missing is that the finite levels separate the vectors of the completed space. That is a
density statement. It is proved here (`core_dense`) and not assumed.

## Do S states need a length scale or a formal group law?

* A state of level `n` has its own scale `b/(n + ν)`. One scale `p` suffices for completeness:
  `core_dense` holds for every `p > 0`.
* In the chart `t = (p − κ)/(p + κ)` a change of scale is the group law `(s + t)/(1 + st)`. It is used
  in the explicit resolvent and is not an extra assumption.
* The gradient of an S state starts one power of `r` lower than the P states. That extra generator
  makes a finite sum exact, but completeness does not need it: `r^{ν−1} e^{−pr}` is already in the
  form space (`gradient_mem`), so it is a limit of the P-state functions in the energy norm.

## Limits

* The form space is defined by the weak equation against `r^ν e^{−qr} · polynomial`. It is not
  identified here with a Sobolev space.
* The continuum enters through its measure. Its density in terms of Coulomb wave functions is not
  computed.

## Literature

The results are classical; the contribution is the Lean proof.

* H. A. Yamani, W. P. Reinhardt, "L² discretizations of the continuum: Radial kinetic energy and
  Coulomb Hamiltonian", Phys. Rev. A 11 (1975) 1144: the tridiagonal form on Laguerre functions.
* N. Mukunda, "Completeness of the Coulomb wave functions in quantum mechanics", Am. J. Phys. 46
  (1978) 910: completeness from the explicit wave functions.
* [arXiv:nucl-th/0602006](https://arxiv.org/abs/nucl-th/0602006), "Completeness of the Coulomb
  scattering wave functions".

The first two were found by title and not read in full; no step of the proof relies on them.
