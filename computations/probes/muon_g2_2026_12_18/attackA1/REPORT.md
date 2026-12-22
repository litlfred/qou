# Attack A1 report: a ring definition of lepton g, and the Dirac and Schwinger tests

2026-12-18. Preregistration: `PREREGISTRATION.md` (19:15Z, written before any trace was computed;
its disclosure lists the two facts I had worked out by hand). Probe: `g_factor_probe.py`, with
output in `g_factor_probe_output.txt`. Post-hoc explanations: `posthoc_diagnostics.py`, with output
in `posthoc_diagnostics_output.txt`. Lean: `QOU/StandardModel/LeptonGFactorTree.lean` (lean-verify exit 0, sorry-free, 2026-12-18).
The numeric orientation block for α (mpmath) stays in the project working folder only.
Exact `sympy` arithmetic over `ℚ(q)`; `q₀` is the exact rational `1.1099785827513808076`.

## 1. The definition, and the status of each part

| item | content | status |
|---|---|---|
| D1 magnetic response | `M(ℓ) = ∂_{φ₀₁} m(ℓ·γ(φ))` at `φ = 0`, which equals `m(ℓV)`, with `V = σ₀σ₁⁻¹` and `m(w) = [2]³q^{−2wr(w)}τ(w)` (the corpus mass) | **definition** |
| charge | `Q` is a module scalar that commutes with `H₃` (`lepton-word-gauge-ledger`), so it cancels from every ratio. No word-trace is used as a "charge channel" | corpus fact, used |
| D2 reduced response | `ρ(ℓ) = m(ℓV)/m(ℓ)` ("charge over mass" normalisation) | **definition** |
| D3 g-factor | `g(ℓ) = 2ρ(ℓ)`. The 2 is a **normalisation convention**: the model does not fix the scale of `φ₀₁` against a physical field `B` | **definition + convention** |
| D4 one-photon dressing | `½[Ψ,[Ψ,V]]` with `Ψ = ψ₀σ₀ + ψ₁σ₁ + ψ₀₁V`, contracted as `ψₐψ_b → αλδ_ab`. This gives `c(ℓ) = ½Σ_X m(ℓ[X,[X,V]])/m(ℓV)` and `g = 2ρ(1 + αλc)`. The mass is undressed, because conjugation leaves every trace unchanged (Ward-type) | **definition** (one of several possible; preregistered as primary) |
| T1 `ρ(e) = 1` | `σ₁⁻¹(eV)σ₁ = e`, from the braid relation alone, so `tr(eV) = tr(e)` for **every** trace and every `q` | **theorem** (Lean, core-checked; also exact with the generic trace `aχ₍₃₎ + bχ₍₂,₁₎ + cχ₍₁³₎`) |
| T2 `ρ(μ) ≠ 1` | `ρ(μ) − 1 = (q⁶−1)(q¹⁰+1) / (q²(q²+1)(q⁸+q⁴−q²+1))` | **theorem** (exact computation in `ℚ(q)`) |
| T3 `c(e) = 0` | for **every** trace on `H₃` | **theorem** (exact, generic trace; `H₃` is semisimple, so the three characters span all traces) |
| T4 `c(ℓ)` at `q = 1` is 0 for two-component leptons | at `q = 1`, `m = 2^{#cycles}` (checked for every word of length ≤ 4), and every term of `ℓ[X,[X,V]]` has the cycle type of `ℓV` | **theorem** (argument in §3; the computation confirms it for `e` and `μ`) |
| "D4 is the vertex correction of QED" | — | **conjecture**, not supported (§3) |

## 2. Tree level (preregistered P1 and P2)

- **P1 held.** `ρ(e) = 1` exactly, so `g_e = 2` at tree level for all `q`, under D3.
  Reason: the magnetic vertex maps the electron's class to itself (`eV` is conjugate to `e`).
- **P2 held, so the tree-level Dirac claim fails for the muon.**
  `ρ(μ) = (q⁴+1)(q¹⁰−q⁸+q⁶−q⁴+2q²−1) / (q²(q⁸+q⁴−q²+1))`. This is 1 at `q = 1` and
  **1.33836…** at `q₀`, so `g_μ = 2.677` at tree level.
  Reason: the closure of `μV` has linking number 1, while the closure of `μ` has linking number 2.
  The magnetic vertex changes the muon's link type, so the lepton–vertex pair is not
  generation-blind.
- **The result depends on the photon representative** (secondary, reported only). With the
  conjugate vertices `σ₀Vσ₀⁻¹` or `σ₁Vσ₁⁻¹` in place of `V`, `ρ(e) ≠ 1`; for example
  `(q²+1)(q⁶+q²−1)/(q⁴(q⁴+1))`. Three of the five conjugates give `ρ(e) = 1`. None gives
  `ρ(μ) = 1`. So `tr(ℓγ)` depends on how the standard words for `ℓ` and `γ` sit relative to each
  other, not only on the two B₃ classes. The 2026-12-15 class ruling makes this a real gap in
  the definition (§5).

## 3. One photon (preregistered P3)

- **c(e) = 0 identically.** The `σ₀` and `σ₁` directions contribute `∓ b·h[3]_q/2` each, for
  every trace (here `b` is the `(2,1)` weight), and they cancel. The `V` direction contributes
  nothing for any lepton, since `[V,[V,V]] = 0`. **So the electron gets no Schwinger term: `a_e = 0`
  to this order.**
- **c(μ) ≠ 0, but it is a pure q-effect.** `c(μ) = −(q⁶−1)(3q⁴+q²+3) / (2q²(q⁴+1)(q¹⁰−q⁸+q⁶−q⁴+2q²−1))`,
  which is 0 at `q = 1` and −0.5241 at `q₀`.
- **P3a (`c(e) = c(μ)`): fails.**
- **P3b (`c = 4/[2]_q`, so that `λc = 1/(2π)` with the corpus loop measure `λ = [2]_q/(8π)`): fails.**
  The weak form `c(1) = 2` also fails, since `c(1) = 0` for both leptons.
  T4 argument: at `q = 1` the words become permutations, and `m` counts cycles. For a
  transposition `X`, `ℓXXV` and `ℓVXX` have the permutation of `ℓV`, and `ℓXVX` is a
  transposition times a 3-cycle, so it again has two cycles. The coefficients `1 − 2 + 1` sum to 0.
  Structurally, `c ∈ ℚ(q)`, so a `1/π` can only enter through `λ`. Moreover, T4 forces `c(1) = 0`
  for every two-component lepton. A Schwinger coefficient, which is a nonzero constant at leading
  order, therefore cannot arise from D4 for **any** choice of `λ`.
- α: the decisive statements hold for symbolic `α` and symbolic `λ`. For orientation only, the
  conditional qou fixed point `1/α = q[9][10] + 2/(3π) + α[2]/(8π)(1−h²α)` at `q₀` gives
  137.035999127. That value enters no criterion.

## 4. Verdict: **negative** (with one derived positive piece)

- **Derived:** `g_e = 2` at tree level, exactly, for every `q` and every trace. This is
  conditional on the D3 normalisation convention and on pairing the standard representatives
  of `e` and `γ`.
- **Negative:**
  - The same definition gives a q-dependent tree-level `g_μ ≠ 2`. The deviation is 34 % at `q₀`
    and vanishes only at `q = 1`.
  - At one-photon order, D4 gives no Schwinger term at all: exactly 0 for the electron, and 0 at
    `q = 1` for both leptons.
- **Scope:** this concerns D1–D4. It is not a statement about magnetic moments in qou in general.

No alternative was selected by its distance to experiment, and no measured value enters any
statement. The muon's 34 % tree defect is reported as the preregistered structural failure
(lepton universality), not as a fit miss.

## 5. What would change the verdict (needs the owner)

1. **A class-level response.** Make `tr(ℓγ)` a function of the two B₃ classes, for example by
   averaging over relative positions. This needs a measure on the double cosets, which qou
   lacks. Picking the representative that gives 2 would be selection.
2. **A photon propagator.** A derived photon propagator `G_ab` would replace `δ_ab` in D4. The
   Schwinger term needs a contribution that survives at `q = 1`, so it must come from a
   non-commutative structure that the `S₃` limit of the Markov trace does not flatten (T4). One
   example is the loop measure as a period, which would connect to attack A2.
3. **Absolute normalisation.** Fixing the scale of `φ₀₁` against `B` would turn D3's convention
   into a derivation.
