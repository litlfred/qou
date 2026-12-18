# Attack A1 preregistration: a ring definition of the lepton g-factor, and two tests

Written 2026-12-18 19:15Z, before `g_factor_probe.py` was written or run.
Brief: `../brief.md`, statement (a). Corpus status: `computations/probes/magnetic_moment_definition/FINDINGS.md`
§2, §9 (no lepton `g` anywhere in qou; `LeptonPhotonResponse.lean` defines the response
coefficients only, and leaves the normalising channel open).

**Disclosure.** Two facts were worked out by hand while reading, before this file was written:
(i) `σ₁⁻¹ (eV) σ₁ = e` from the braid relation, so `eV` is conjugate to `e`; (ii) the closure of
`μV` has linking number 1, while the closure of `μ` has linking number 2, so `μV` is not conjugate
to `μ`. No trace, no `q`-value and no number was computed before this file. The definition below
was fixed on the structural grounds stated, not by looking at a value.

## 1. Objects (all from the corpus; nothing new)

- `R = ℚ(q)` for the computation; the Lean draft is over any `[CommRing R]`.
- `H₃(q)`: generators `σ₀, σ₁`, `σᵢ² = hσᵢ + 1`, `h = q − q⁻¹`, braid relation.
- Trace: the corpus two-row Markov trace `τ = y₍₃₎χ₍₃₎ + y₍₂,₁₎χ₍₂,₁₎`, `y₍₃₎ = (q⁴+1)/(q²+1)²`,
  `y₍₂,₁₎ = q²/(q²+1)²`, Markov parameter `z = q³/(q²+1)` (`mass3` in
  `QOU/MassTheory/InvariantsBeyondMassTrace.lean`).
- Mass: `m(w) = [2]³ q^{−2·wr(w)} τ(w)`, extended linearly over `R[B₃]` (writhe is defined on
  braid words, so `m` is applied term by term to products of words). `m(e) = [4]/q³`.
- Leptons: `e = σ₀σ₁σ₀`; `μ = σ₀³L = σ₀⁴σ₁⁻¹`, `L = V = σ₀σ₁⁻¹`.
- Photon (standard representative of the B₃ class, ruling 2026-12-15):
  `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`. The `σ₀σ₁` form is not used anywhere.
- Charge: a module scalar `Q` that commutes with every generator (`lepton-word-gauge-ledger`).
  It multiplies every channel of the response by the same factor and cancels from every ratio.
  Consequently **no word-trace is used as a "charge channel"**. This rules out normalising by
  `m(ℓσ₀)` or `m(ℓσ₁)`, which FINDINGS §9 flagged as a selectable choice.

## 2. Definitions (D) — fixed here

**D1 (magnetic response).** `M(ℓ) := ∂_{φ₀₁} m(ℓ·γ(φ))|_{φ=0} = m(ℓV)`.

**D2 (reduced response; "charge over mass").** `ρ(ℓ) := M(ℓ)/m(ℓ) ∈ ℚ(q)`. The charge has
cancelled (D-charge above); the mass divides the response, as in `μ = g·(Q/2m)·S`.

**D3 (g-factor).** `g(ℓ) := 2·ρ(ℓ)`. The factor 2 is a **normalisation convention**: the model
does not fix the scale of the photon amplitude `φ₀₁` against a physical field `B`, so the absolute
`g` is fixed only up to this one constant, chosen once for all leptons and all `q`, and never
adjusted. The content of the tree-level test is therefore `ρ(ℓ) = 1`: the magnetic vertex maps
the lepton's class to itself (an inner automorphism), which is the ring statement of "no structure
beyond a Dirac point charge".

**D4 (one-photon dressing).** A virtual photon `Ψ = ψ₀σ₀ + ψ₁σ₁ + ψ₀₁V` is emitted and reabsorbed
across the magnetic vertex. The symmetrised second-order term of `γ(ψ)^{±1} V γ(ψ)^{∓1}` is
`½[Ψ,[Ψ,V]]` (the first-order term is odd and drops, `LambTwoVertex.first_order_odd`). Contract
`ψₐψ_b → αλ·δ_ab` over the photon's three amplitude directions `X ∈ {σ₀, σ₁, V}`, with `α` the
coupling (symbolic) and `λ` a loop measure (symbolic). Products are kept in the written order;
nothing is commuted. Define

    c(ℓ) := ½ Σ_{X ∈ {σ₀,σ₁,V}} m(ℓ·[X,[X,V]]) / m(ℓV)      ∈ ℚ(q),
    g(ℓ) to one photon := 2ρ(ℓ)(1 + αλ·c(ℓ)),   a(ℓ) := g/2 − 1.

The mass normalisation `m(ℓ)` is not dressed: conjugation leaves every trace unchanged, so the
analogue of `F₁(0) = 1` (charge renormalisation) holds exactly. This is a Ward-type identity by
construction, stated, not assumed.

## 3. Predictions and pass/fail criteria

**P1 (tree, electron).** `ρ(e) = 1` identically in `q`. (Proof by hand, §Disclosure (i); the
probe checks it exactly.) Pass iff the exact difference is 0 in `ℚ(q)`.

**P2 (tree, muon).** `ρ(μ) ≠ 1` in `ℚ(q)`, and `ρ(μ)|_{q=1} = 1` (at `q = 1`, `m = 2^{#components}`
and both closures have two components). Expected outcome: **the tree-level Dirac test fails for the
muon at generic q**. Pass/fail for the tree-level claim "g = 2 for every lepton": pass iff
`ρ(e) = ρ(μ) = 1` exactly. I predict FAIL (muon). I also predict the muon defect at `q₀` exceeds
`10⁻³` in magnitude (much larger than α/(2π) ≈ 1.16·10⁻³ is not claimed; only `> 10⁻³`).

**P3 (one photon).** `c(ℓ) ∈ ℚ(q)` (trivially), so `a = α/(2π)` cannot follow from the ring alone:
the `1/π` must come from `λ`. With `λ` symbolic, the Schwinger test is: does a single `λ`, the same
for `e` and `μ` and fixed without the target, give `λ·c(ℓ) = 1/(2π)`? Two graded criteria:
- P3a (structural): `c(e) = c(μ)` in `ℚ(q)` (lepton universality of the one-photon coefficient,
  as the Schwinger term is mass-independent). Predict: FAIL (no reason for equality).
- P3b (conditional on the corpus loop measure `λ = [2]_q/(8π)`, the assumed normalisation (iii)
  of `prop:em-coupling-bring-zero-mode`): pass iff `c(ℓ) = 4/[2]_q` exactly, i.e. `λc = 1/(2π)`
  for every `q`; weak pass iff only `c(ℓ)|_{q=1} = 2`. Predict: FAIL (no reason for 2).

**α.** qou's α is conditional (additive Bring zero-mode postulate, `[10]_q` tree coefficient,
loop normalisation). The decisive statements are in symbolic `α`. The value of the conditional
fixed point `1/α = q[9][10] + 2/(3π) + α[2]/(8π)(1 − h²α)` at `q₀` is printed for orientation
only and enters no criterion.

## 4. Secondary quantities (reported only, never selected)

- The one-sided dressings (`γVγ⁻¹` only, `γ⁻¹Vγ` only).
- The response to the five conjugates of `V` inside the photon (the class question: the response
  of a fixed lepton word depends on the photon representative).
- `ρ` and `c` at `q₀ = 1.1099785827513808076` (exact rational), and at `q = 1`.

No measured value enters any criterion. No alternative is chosen by its distance to experiment.
`q₀` is taken as the exact rational `11099785827513808076/10¹⁹`.
