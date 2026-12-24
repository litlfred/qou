# Preregistration: Markov-lens probes for E₀ and flavour C1 (2026-12-04)

Beans `qou-8pt8` (E₀) and `qou-jm0v` (C1). Survey: `/mnt/project-files/markov-integrability-lens/survey.md`.
Owner chose "Both exact probes (E0, C1)" on 2026-12-04 08:56Z. Written and committed **before** the probe runs.

## Fixed setup (no choices left to tune)

- 3 sites, local states {0 = hole, 1 = particle}. Two-site crossing σ in the ASEP gauge of
  `computations/asep_hecke_probe.py` (`SIG`); σ/q is the unique column-stochastic normalisation
  (ASEP audit R1). σ₀ acts on sites (0,1), σ₁ on (1,2).
- Measure: Bernoulli(ρ_D) product, ρ_D = q²/(1+q²) (forced by the Markov property, ASEP audit R2).
- Displacement X(η) = Σ_x x·η_x. For a word M with constant column sum c(M), the normalised
  one-step flux is J(M) = Σ_η μ(η) Σ_η' (M/c)(η',η)·(X(η') − X(η)).
- Arithmetic: sympy exact; the proton pin value printed with mpmath at 60 dps for reading only.

## Probe E (E₀, `qou-8pt8`)

Quantity: J_e = J(σ₀σ₁σ₀) (the ruled electron word). Also reported: the per-sector values.
- **Positive** iff J_e / (q(q−1)) is a constant independent of q. Then E₀ = m_e/(q(q−1)) has a
  stochastic electron weight, up to that constant (whose origin would still need deriving).
- **Negative, scope (a)** otherwise (this reading alone does not give E₀).
- Also recorded: the order of vanishing of J_e at q = 1 (the E₀ audit's necessary condition is order 1).
- Stated in advance: on a finite reflecting chain the flux under a *stationary* law of M is 0, so the
  Bernoulli law (the trace measure) is the only non-trivial choice; no other measure is tried.

## Probe C (C1, `qou-jm0v`)

Target: `epsIso` of `QOU/Nuclear/FlavourDecayIsospinCommutator.lean`; on photon pairs it is
−h·tr Γ_p/[2]³ (proton sector = one particle... see mapping below), on V = σ₀σ₁⁻¹ it is −h·tr V³/[2]³.
Sector map: W with one particle and W with two particles on 3 sites (each of dimension 3).

Three functionals, all fixed now:
- **C-a (identity check).** Bernoulli(ρ_D) average of return amplitudes ⟨η|M|η⟩, weighted by
  2T₃ = 3 − 2N and restricted to N ∈ {1, 2}. Expected: equals ±epsIso (orientation sign free,
  since |ε| is orientation-blind by `orientation_swap_photonPair`). If it fails, the gauge map is wrong
  and C-b/C-c are not interpreted.
- **C-b (susceptibility).** χ(M) = ∂/∂ln t of F_t(M) = Σ_η t^{N(η)} ⟨η|M|η⟩ / (1+t)³ at t = q², on the
  full space (all N), no sector restriction, no 2T₃ inserted by hand. This is the response of the
  grand-canonical trace to the particle (isospin) chemical potential.
- **C-c (flux).** J(M) restricted to sectors N = 1, 2 and weighted by 2T₃.

Tested on V³ and on a generic photon pair Γ = γ(φ)γ(ψ) with all six weights symbolic.
- **Positive** for C-b or C-c iff it equals k·epsIso on V³ **and** on the generic photon pair with the
  same q-independent constant k. That would give C1 a stochastic origin (for C-b: "the weak vertex is
  the linear response of the trace to the isospin chemical potential") with no hand-inserted [E,F].
- **Negative** otherwise; classified (a) unless a proved invariant forbids it.

Nothing is fitted. No gauge, measure, sector set or normalisation is changed after seeing a number.

## Round 2 (2026-12-04, before running `markov_lens_symmetry_probe.py`)

Owner asked to try all follow-ups. Probe D: is the `[E,F]` insertion of C1 the exclusion
process's own `U_q(sl₂)` symmetry (Sandow–Schütz 1994; Schütz 1997 self-duality)?

On three sites the coproduct gives `Δ³[E,F] = (K^{⊗3} − K^{−⊗3})/(q − q⁻¹)`, diagonal with
eigenvalue `[2N−3]_q` on `N` particles. Define the full-space functional
`F(M) = Tr(K^{⊗3}·Δ³[E,F]·M)/[2]³ = Σ_η μ_{ρ_D}(η)[2N(η)−3]_q M_ηη` (no sector restriction).

Checks, exact, on `V³` and the 16 photon-pair words:
- D1: `tr_{N=1} = tr_{N=2} = χ_(3) + χ_(2,1)` and `tr_{N=0} = tr_{N=3} = χ_(3)` (Schur–Weyl).
- D2 (prereg verdict): `F = k·ε_flavour` with constant `k`. Positive iff true.
- D3 (expected identity, reported either way):
  `F = −ε_flavour + (q³ − q⁻³)[3]_q·χ_(3)/[2]³`.

## Round 3 (2026-12-04, before running `transfer_matrix_doob_probe.py`)

Lead from ofri: "transfer matrix -> markov chains". Smallest case: the three 2x2 crossing
transfer matrices of `mass-theory/transfer-matrix-operator.md`,
`T = [[c·h + d, c], [c, d]]`, `h = q − q⁻¹`: p-p `(c,d) = (1,0)`, n-n `(1,−h)`, mixed
`(1,−h/2)`. Route: Doob h-transform `P = D⁻¹TD/λ` with `D = diag(v)`, `v` the Perron vector.

- T1: p-p `T` is entrywise non-negative for `q > 1`; Perron eigenvalue `q`, vector `(q,1)`;
  `P` is stochastic; stationary law `π ∝ u∘v`. Prediction recorded before the run:
  `π = (ρ_D, 1−ρ_D)`, `ρ_D = q²/(1+q²)`. Reported either way.
- T2 (structural): n-n and mixed have a negative diagonal entry for `q > 1`. Diagonal entries are
  invariant under every diagonal similarity, so no Doob transform of them is stochastic.
- T3 (E₀ verdict): spectral gap `g` of the p-p chain. Positive iff `g/(q(q−1))` is
  `q`-independent.
- T4 (ν_q verdict): positive iff `g/ν_q`, `ν_q = (q−1)/(2q)`, is `q`-independent.
