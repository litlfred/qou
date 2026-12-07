# Gravity route B: the Fefferman fibre obstruction

Date: 2026-12-07. Bean `qou-5fdx` (epic `qou-e5dy`, milestone `qou-0uga`). Thread "Derive the
Standard Model scope"; owner picked this front on a card (13:39Z). Target:
`conj:gravitational-coupling-fefferman` (`gravity-spacetime/gravitational-coupling-conjecture`).
Lean: `QOU/Core/FeffermanFibreSourceObstruction.lean`.

## Literature

- C. Fefferman, *Monge–Ampère equations, the Bergman kernel, and geometry of pseudoconvex
  domains*, Ann. of Math. 103 (1976): the circle bundle `C(M)` and its Lorentzian conformal class.
- J. M. Lee, *The Fefferman metric and pseudo-Hermitian invariants*, Trans. AMS 296 (1986): the
  metric `g_θ` in terms of a contact form; `g_{e^{2f}θ} = e^{2f} g_θ`.
- C. R. Graham, *On Sparling's characterization of Fefferman metrics*, Amer. J. Math. 109 (1987)
  853–874; A. Čap, A. R. Gover, *A holonomy characterisation of Fefferman spaces*,
  arXiv:math/0611939. A Fefferman space carries a null Killing field `K` with `Ric(K, K) > 0`, and
  this (with two curvature conditions) characterises Fefferman spaces locally.
- Corpus: `QOU/Core/FeffermanLorentzianHorizonEntropy.lean`
  (`sparling_graham_vacuum_einstein_obstruction`: `g(K, K) = 0`, `Ric(K, K) = 1/2`;
  `fefferman_einstein_rank_one_decomposition`: `G + (R_W/4) g = ½ ξ ⊗ ξ`), and
  `prop:gravity-trace-equation-dim3` (route C: pseudo-conformal variations give only the trace).

## Result: refuted as stated, for every κ

Contract `G = κ T` (or `G + Λ g = κ T`) with the null fibre generator `K = ∂_σ`. Because
`g(K, K) = 0` the metric and cosmological terms drop, leaving `G(K, K) = κ T(K, K)`. On the
Fefferman metric `G(K, K) = Ric(K, K) = 1/2` in the corpus normalisation (contact twist; in
general `Ric(K, K) > 0` by Sparling–Graham). The conjecture's source is the stress-energy of the
gauge and matter terms of `𝔖_q`, which are fields on `M³` pulled back along `π`. A stress tensor
built from covectors that annihilate `K`, plus multiples of `g`, has `T(K, K) = 0`. Hence:

**No coupling `κ` and no cosmological term `Λ` make a Fefferman metric satisfy the Einstein
equation with a pulled-back source** (`no_einstein_pulledBack`). The necessary condition is
`κ T(K, K) = 1/2` (`fibreValue_of_einstein`).

Read literally, the conjecture could still hold vacuously (an `𝓔` whose Euler–Lagrange equation
has no solutions); no reading with solutions survives.

## What survives: the narrowed statement

The corpus decomposition `G = ½ ξ ⊗ ξ − (R_W/4) g` with `ξ = σ_θ − (R_W/2) θ` shows the source
that does work: a null-radiation term along `ξ`, and `ξ(K) = 1` (`waveCovecRing_on_fibre`). So any
Einstein equation on the Fefferman space needs matter that couples to the fibre direction (uses
the connection form `σ_θ`, or depends on the fibre coordinate). Proposed narrowing of route B,
for the owner:

> There is `𝓔[θ]` and `κ ∈ ℚ(q)^×` such that the Euler–Lagrange equation of
> `𝔖_q + κ⁻¹ 𝓔` is `G(g_θ) + Λ g_θ = κ (T^{(q)} + T^{fib})`, where `T^{fib}` is the stress of a
> fibre-coupled term with `κ T^{fib}(K, K) = Ric(K, K)`.

The fibre-coupled term is new data: nothing in `𝔖_q` supplies it.

## Scope

Lean covers the adapted coframe of the corpus model (constant Webster curvature Sasakian:
`S³`, `ℍ¹`, `UT(Σ_Bring)`). That already refutes the conjecture, which quantifies over compact
strictly pseudoconvex `M³`. The general case uses Sparling–Graham `Ric(K, K) > 0` (cited). No
measured value enters; Newton's constant is not touched.

Ring-first (owner ruling 2026-12-07): the Lean is over a commutative ring. The Fefferman input
`Ric(K, K) = 1/2` enters as the hypothesis `2 · G(K, K) = 1`, proved over a field upstream in
`sparling_graham_vacuum_einstein_obstruction`.
