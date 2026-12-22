# Baryon emergence in the quantum pressure, the BAO reduction, and η

- **Date:** 2026-12-15
- **Thread:** "Explore q phase transitions for BAO and little red dots". Owner: *"qou accounts for baryonnic accoustic flucaions in CMB --- look at q phase transitions for when q-IDP / q-pressue allows baryon to emerge. related calculations for JSWT little red dots"*, *"and the sound horizon"*, *"qIDP ---> q-ILP"*, *"keep pushing on BAO"*. Card taps: "Baryon-to-photon ratio η"; "Lean + audit note, draft PR".
- **Lean:** [`QOU/MassTheory/BaryonPressureLadder.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BaryonPressureLadder.lean), sorry-free; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`.
- **Probes and preregistrations:** four rounds, each preregistered before it first ran, kept in the project files at `bao-lrd-2026-12-15/` (`PREREG*.md`, `bao_lrd_probe.py`, `bao_round2_probe.py`, `eta_count_probe.py`, `eta_ideal_gas_probe.py` and their `.out.txt`). They use mpmath root-finding and quadrature, which the non-exact-compute ratchet does not admit under `computations/`; every statement in §2 is proved in Lean and needs none of them.
- **Builds on:** [`2026-11-28-nucleon-threshold-and-pair-window.md`](2026-11-28-nucleon-threshold-and-pair-window.md) (bean qou-jocz); `GammaGammaNucleonThreshold.lean`, `GammaGammaStageLadderAlg.lean`.

Mathematics first. No measured value enters any statement in §2–§3; observations appear only in the sections marked *comparison*. No paper block changes.

## 1. Literature

- BAO and the sound horizon: Hu & Sugiyama, ApJ 471 (1996) 542; Eisenstein & Hu, ApJ 496 (1998) 605 (r_s from R and the matter–radiation ratio); Eisenstein et al., ApJ 633 (2005) 560 (first detection); Planck 2018 VI, A&A 641 (2020) A6; DESI DR2, arXiv:2503.14738.
- Little red dots: Matthee et al., ApJ 963 (2024) 129; Greene et al., ApJ 964 (2024) 39; dense-gas Balmer breaks: Naidu et al., arXiv:2503.16596; de Graaff et al., arXiv:2503.16600; arXiv:2511.21820.
- Baryon-to-photon ratio: the standard account is a frozen asymmetry, not an equilibrium abundance (Kolb & Turner, *The Early Universe*, ch. 6).

## 2. Proved (Lean)

1. **Pressure form** (`h_sq_eq_pressure`, `q_mul_pressure`). Over any commutative ring with `q·qi = 1`, with `P = q + qi − 2` (minus the quantum-pressure bulk factor `qPressureBulkL`): `(q − qi)² = P(P + 4)` and `q·P = (q − 1)²`. Every confinement edge in `x = h²` is therefore an edge in the quantum pressure:

   | edge | x = h² | P | q |
   |---|---|---|---|
   | odd powers possible | 1 | √5 − 2 = φ⁻³ | φ |
   | nucleons V³ confined | √3 − 1 | −2 + √(3 + √3) ≈ 0.175328 | q_N ≈ 1.515464 |
   | bonded pairs | (√19 − 3)/2 | −2 + √((5 + √19)/2) ≈ 0.163204 | q_D ≈ 1.493745 |
   | single-bond pairs | √5 − 2 | −2 + √(2 + √5) ≈ 0.058171 | √φ |

   The proved nucleon edge is the one-word case of the Frobenius positivity ILP of `def:stable-atom` (the owner's "q-ILP"); the full ILP over all primitives is not what is proved.
2. **Baryon-number recurrence** (`sextic_factor`, `cube_sq_eq`, `chi3_eq`). In any `R`-algebra, `M² = tM − 1` implies `(M³)² = (t³ − 3t)M³ − 1`, from `X⁶ − (t³−3t)X³ + 1 = (X² − tX + 1)(X⁴ + tX³ + (t²−1)X² + tX + 1)`. At `t = −1 − x`, `c := t³ − 3t = 2 − 3x² − x³ = −(1 + x)(x² + 2x − 2)`. No matrices: the statement is about any algebra.
3. **Elliptic exactly below φ** (`chi3_factor`, `chi3_elliptic_iff`). `2 − c = x²(x + 3)` and `c + 2 = (1 − x)(x + 2)²`, so for `x > 0`: `−2 < c < 2 ⇔ x < 1`. The nucleon word oscillates in the baryon number exactly on `1 < q < φ`, the same edge at which odd powers first become confinable.
4. **Nucleon multiples** (`nucleonMultiple_feasible_iff`). On the Hoefsmit block, reading 3 for `V^{3m}` is `0 ≤ C_m(2 − 3h⁴ − h⁶)`, by `C_{3m} = C_m ∘ C_3` (Mathlib `Chebyshev.C_mul`).

## 3. Computed (exact or mpmath; not in Lean)

- **Coherence count.** With `cos 3δ = c/2`, all nucleon multiples `V³ … V^{3m}` are confined exactly for `m ≤ ⌊L⌋`, `L = π/(6δ)`, and the first confined non-nucleon knot is the least `k ≡ 2 (mod 3)` above `L`; the pattern repeats in `m` with period `4L`. Checked against the direct sign of `C_{3m}` for `m ≤ 200`. `L(q_D) = 1.107`, `L(√φ) = 3.671`, `L(q₀) = 20.595` (20 multiples; first knot of length 23, the known break at the pin). `dδ/dx|₀ = 1/√3` (from `sin 2π/3`; noticed before preregistration, not a prediction).
- **LRD throat** (*comparison of model ranges only*). For `q_local = q₀(1 + u)`, the nearest q-ILP edge is at `u = 1.525·10⁻³` (length-20 knot onset, `N_B: 20 → 19`); the baryon edges are at `u ≈ 0.35`. The conditional three-phase throat range `u ∈ [10⁻⁴, 10⁻³]` crosses no edge.

## 4. BAO and the sound horizon: a reduction, not a QOU result

- **Epoch** (*comparison*). With `κ_α(q₀) ≈ −6.833`, `|Δα/α| ≤ 10⁻³ … 10⁻²` at recombination gives `|u| ≤ 1.5·10⁻⁴ … 1.5·10⁻³`. Under the ruled direction (bang `q → ∞`), every baryon edge is crossed long before recombination, and no q-ILP edge sits at the acoustic epoch. The BAO scale is set by plasma acoustics with the constants frozen at `q₀`.
- **Reduction** (standard physics: hydrogen Saha at `x_e = ½`, radiation + matter Friedmann, `N_eff = 3.044`; QOU's α, Form C, conditional; `m_p/m_e` the calibration). `r_s/τ_rec` and `r_s·(aH)_rec/c` depend only on η and `f_c = ω_c/ω_b`. At `η = 6·10⁻¹⁰`: `r_s/τ = 0.522` (`f_c = 0`), `0.526` (`f_c = 5`); `→ 1/√3` as `η → 0`. `∂ln(r_s/τ)/∂ln α = 0.158`, `∂ln/∂ln η = −0.074`. *Comparison:* Planck 2018 gives ≈ 0.51.
- **Open inputs:** η (open), `f_c` (no dark-matter object in the corpus), `q(t)` (absent), and `T_CMB`, `H₀` or `G` for a length.

## 5. η as a q-ILP count: negative

Words of length ℓ in the photon letters `{σ₀, σ₁, V}` (monomials of the ruled photon representative), exact rational arithmetic: at `q₀` every pure-braid word up to `ℓ = 10` passes the q-ILP test (9,842 of 9,842), so the confined-baryon fraction is the pure share, `→ 1/6`. Near `q_N` and `φ` it drops to ≈ 0.13 by `ℓ = 9`. No fixed-length count gives `~10⁻⁹`. Look-elsewhere: 10 of 960 simple powers `aⁿ` of model constants land within a factor 2 of the observed η, so coincidences such as `3⁻¹⁹` are not evidence.

**Round 4: the quantum ideal gas law (owner, 2026-12-15: *"do we get from PV=R=NT?"*).** `prop:quantum-ideal-gas-law` (`P_q V_q = N T_q`, `T_q = ħ_q`) does give a counting measure: at one temperature `N_B/N_γ = P_B/P_γ`, each species weighted by `e^{−β_q 𝔖^ex}`, plus one choice, a flat measure on the photon parameters `φ ≥ 0`. Exactly (production trace as the tensor model of `exclusion-forces-convention-d`): `tr_M(σ) = q³/(q²+1)`, `tr_M(V) = q²/(q²+1)²`, `tr_M(V³) = −(q¹² − 3q¹⁰ + 2q⁸ − 4q⁶ + 2q⁴ − 3q² + 1)/(q⁴(q²+1)²)`. The nucleon's excess action is negative (`−0.4226` at `q_N`, `−0.00144` at `q₀`), so the baryon-to-photon count is `20.7` at `q_N` and `96.8` at `q₀`; with the asymmetry `δ_CP(q_N) = 0.393` it is `8.2`. No real `q > 1` gives the observed value. An `O(1)` action at `β_q ≤ 10` cannot produce exponential suppression; reading the action as rest mass instead gives `e^{−18 500}`, the annihilation result. η is a frozen asymmetry set by out-of-equilibrium dynamics, so it needs the same missing `q(t)` as the BAO length.

## 5a. Which particle words pass, and particle/antiparticle asymmetry (round 5)

Owner: *"chec vertex operators for assymetriy... what particles are confined? any?electron?"* Exact (2,1) characters on H₃ (reading 3, convention D), preregistered:

| word | (2,1) character | passes | mirror |
|---|---|---|---|
| electron σ₀σ₁σ₀ | 0 identically | on the boundary, every q | same (positron) |
| σ₀ or σ₁ | q − q⁻¹ | every q > 1 | fails, every q > 1 |
| V = σ₀σ₁⁻¹ | −(q⁴ − q² + 1)/q² | never | same |
| V³ | −(q⁴−q²+1)(q⁸−2q⁶−2q²+1)/q⁶ | q ≤ q_N | same |
| V² (4₁) | (q⁸−2q⁶+q⁴−2q²+1)/q⁴ | q ≥ 1.37230 | same |
| (σ₀σ₁)³ | 2 | always | same |

The test does not separate nucleon from antinucleon, electron from positron, or 4₁ from its mirror. The only asymmetry is in the single crossing: `χ(σ^{±1}) = ±(q − q⁻¹)`, and `χ(σ)/[2]_q` is the corpus's CP discriminant `δ_CP = (q² − 1)/(q² + 1)`. It holds at every `q > 1`, so it marks no freeze-out.

**q(t).** The corpus has a clock, `t = ħ_q·𝒯` with `𝒯` the count of Reeb operations and Planck time `q/(q − 1)` (`time-info`, `discrete-planck-step`), but no law for `q` along it. Reading `T_q = ħ_q` as the radiation temperature would give `a ∝ q/(q − 1)`, but it is refuted: from recombination to today `T` falls ×1100, which `ħ_q < 1` cannot do. The `q`-Yang–Mills–Levi functional has `q` as a coefficient with no kinetic term, so a kinetic term for the aether field is the missing object.

## 6. What is derived and what is a reading

| statement | status |
|---|---|
| §2 items 1–4 | proved (Lean) |
| coherence count `L(q)`, LRD throat crosses no edge | computed |
| "baryons emerge when the quantum pressure falls below −2 + √(3 + √3)" | proved statement; "emerge" under the ruled time direction is a reading |
| `L(q)` as an "acoustic" scale; `1/√3` coincidence | reading |
| BAO ratio as a function of η, `f_c` | standard physics with QOU's α; not a QOU derivation |
| η | open; the word-count and equilibrium ideal-gas routes are negative; it needs a q(t) |
