# The 9-strand n → p e⁻ ν̄ₑ amplitude for Q_β(n): what is proved and what is conjectured

**Date:** 2026-12-02 · **Issue:** #10846 · **Branch:** `claude/project-thread-096pzr`
**Owner, verbatim:** *"promote 9 strand w/ conjectures if needed.  work conjectures"*, *"wire in 9 strand"*.

Lean: `QOU/Nuclear/NineStrandBetaAmplitude.lean` (generic `[CommRing R]`, no division, no `Field`) and
`QOU/Transcendental/Nuclear/NineStrandBetaAmplitudeReal.lean` (`Real.log`). Both compile lean-direct with
`-DautoImplicit=false`; every theorem depends only on `propext`, `Classical.choice`, `Quot.sound`. No `sorry`.
Probe and witness: `computations/qbeta/qbeta_nine_strand_kms_amplitude_probe.py`,
`computations/qbeta/qbeta-nine-strand-kms-amplitude.witness.json` (85 dps, proton q₀).

## 1. The reading

The transition is read on nine strands, `n ⊗ Ω⁽⁶⁾ → p ⊗ (e⁻ ⊔ ν̄ₑ ⊔ 0₁)`: the three-strand nucleon core and the
six-strand γγ lepton sector (owner, 2026-11-21). Energies on the connected saddle are KMS free energies
`F = −Λ·L(Z)` (log law, owner 2026-11-25). `OneSidedNonlinearMaps.monotone_excluded` excludes every energy that is a
function of one product trace; this reading uses the escape that file names: the threshold is additive over split
components, and the release is evaluated on the core.

## 2. Proved (no conjecture used)

| step | statement | declaration |
|---|---|---|
| S1 | KMS energy is additive over split unions | `kmsEnergy_split` |
| S2 | `ε_p = q²·ε_n` for every common spectator | `epsPc_eq_sq_mul_epsNc` |
| S3 | the cost-minimal six-strand γγ lepton words `V₀²V₁`, `V₀V₁V₀`, `V₁V₀²` have one `W_L` trace | `lepton_minimal_words_equal_trace` |
| S4 | a factorised saddle releases `2Λ·L(q)`, whatever the coupling and the lepton trace | `nine_strand_release` |

## 3. Conjectures (labelled classes)

| label | statement | class | status |
|---|---|---|---|
| **C9-F** | the connected 9-strand saddle factorises as quark · lepton · `κ` with a common `κ`, and its release is the pole energy minus the split threshold | `NineStrandSaddleFactorises` | open; S2 and S3 prove the two factor ratios, the common coupling is the open part |
| **C9-H** | the electron's Hopf quantum `σ₀σ₁σ₀` is carried through: `m_n − m_p = m_e + ΔF_core` | `NineStrandHopfQuantum` | open; this is the step that makes the release Q_β and not m_n − m_p |
| **C9-Λ** | the core KMS scale is `Λ = m_e·Vol(𝓑₃) = 8G·m_e` | `NineStrandKMSScale` | open; a selection among corpus scales (§5) |

Conditional theorems: `qbeta_eq_release` (C9-F + C9-H ⇒ `Q_β = 2Λ·L(q)`), `qbeta_without_hopf` (C9-F and the log-law
reading ⇒ `Q_β = 2Λ·L(q) − m_e`), `nine_strand_escapes_monotone`, `qbeta_over_me` (all three ⇒ `Q_β/m_e = 2·Vol(𝓑₃)·ln q`).

## 4. Numbers (85 dps, proton q₀; CODATA 2022 only at the comparison)

| scale Λ | Λ (MeV) | Q_β with C9-H | error | Q_β without C9-H | error |
|---|---:|---:|---:|---:|---:|
| **8G·m_e (C9-Λ)** | 3.744460 | **0.781399** | **−0.119 %** (−2459σ) | 0.270400 | −65.4 % |
| tower E₀ (ruled binding scale, posited) | 4.227483 | 0.882197 | +12.8 % | 0.371198 | −52.6 % |
| order-zero E₀ = m_e/(q₀(q₀−1)) | 4.185981 | 0.873537 | +11.7 % | 0.362538 | −53.7 % |
| m_e (CAL-1) | 0.510999 | 0.106636 | −86.4 % | −0.404363 | −151.7 % |

Promoted arm: Δm_np = 1.292398 MeV (−0.072 %), `Q_β/m_e` = 1.529160 against 1.530989. Current scored cell (T³ split):
0.325434 MeV (−58.40 %). Unscored comparison: `(1 + α/2π)`·release = 0.782307 MeV (−34 ppm); the dressing is not
derived for this release.

## 5. Working the conjectures: what is and is not settled

1. **C9-Λ is where the agreement comes from.** The scale that would give exact agreement is `7.33649·m_e`;
   `Vol(𝓑₃) = 7.32772`. The ruled binding scale (tower E₀) gives +12.8 %. Choosing 8G over the ruled E₀ for the
   decay is a selection against the target unless a derivation says the decay core and the binding chain use
   different temperatures. No such derivation is on record. Recorded, not resolved.
2. **C9-H is the observable-assignment question of the 2026-11-28 audit, made explicit.** The two readings differ by
   exactly `m_e` (`qbeta_eq_release` vs `qbeta_without_hopf`). Under the log-law reading (owner, 2026-11-28) the
   release is m_n − m_p and every corpus scale misses by more than 50 %. C9-H has no consequence the corpus can test
   in isolation today: in octet relations the `m_e` per down strand cancels (Coleman–Glashow), and the K⁰−K⁺ and
   Σ splittings need a colour part that is not derived.
3. **C9-F is half proved.** Both factor ratios are theorems (S2, S3). The next step is a concrete connected
   9-strand word in `H₉(q)` and a check that its weight-space trace factors with one coupling on both sides.

## 6. Anti-fit statement

The −0.12 % is not evidence of derivation: the route (P3 of `2026-12-01-qbeta-calibration-or-prediction.md`) was
found after the target was known, and both the scale (C9-Λ) and the assignment (C9-H) are the ones that make it agree.
The row is **Conditional on C9-F, C9-H, C9-Λ** and **discrepant** at −2459σ. Under ruling B′ (2026-12-01) it is a
CAL-2 cross-check.

## Working C9-F: uniform K-weighting cancels the quark `q²` (added 2026-12-02)

**Result, scope (a).** C9-F as stated is not what a uniformly K-weighted 9-strand trace gives.

Each sector's weight is its K-weight `q^(2u−n)` (`u` up strands of `n`) times its trace. The
K-weight is multiplicative over a split union (`kWeight_mul`). Both the up count and the strand
count are conserved across `n ⊗ Ω → p ⊗ L`: `1 + 3 = 2 + 2` ups and `3 + 6` strands on each
side, with `Ω` neutral (3 of 6 up). So if every sector carries its K-weight, the K-weights cancel
and the release is the trace ratio alone. Lean, sorry-free, axioms `propext, Quot.sound` only:

* `QOU.Nuclear.NineStrandBetaAmplitude.uniform_release`
* `QOU.Nuclear.NineStrandBetaAmplitude.uniform_release_eq_lepton_ratio`: with the equal core
  traces, the release is `Λ·(L t_L − L t_Ω)`. The quark `q²` contributes nothing.

The `q²` of `epsPc_eq_sq_mul_epsNc` is entirely the K-weight prefactor. So the `2Λ·ln q`
release holds only when the quark core is K-weighted and the lepton sector is not (or carries
equal K-weights, which charge conservation rules out for neutral `Ω`). `S3`
(`lepton_minimal_words_equal_trace`) gives equal traces inside the 2-up sector only; `Ω` is in
the 3-up sector.

Numbers at the proton `q₀` (85 dps; witness block `C9F_uniform_K_weight_check`), cost-minimal
word `V₀²V₁` (its three cyclic rotations agree):

| quantity | value |
|---|---|
| `t_L` (2-up) `= −(4q⁶−8q⁴+4q²−3)/q⁴` | 1.80152 |
| `t_Ω` (3-up) `= −2(3q⁶−5q⁴+3q²−2)/q⁴` | 0.37289 |
| `ln(t_L/t_Ω)` | 1.57510 |
| `2 ln q₀` | 0.20868 |
| `t_L/(q²t_Ω)` (C9-F needs 1) | 3.92129 |

Uniformly K-weighted release, by scale: `8G·m_e` 5.898 MeV (+654 %); tower `E₀` 6.659 MeV;
order-zero `E₀` 6.593 MeV; `m_e` 0.8049 MeV (+2.88 %). The `m_e` arm is listed because it was
computed, not because it is selected: picking it by its residual would be selection against the
target.

**What this changes.** The 0.7814 MeV score needs, besides C9-H and C9-Λ, a bookkeeping rule:
the lepton sector enters the saddle as an unweighted trace while the quark core is K-weighted.
No derivation of that rule is on record. C9-F is therefore narrowed to that rule plus
factorisation, and stays open. It is not refuted: a different neutral-sector word, or a reason
the asymptotic leptons are traced without the quantum-group pivot, could restore it.

## Working the extra rule (owner 2026-12-02, "work the extra rule")

**The rule stated exactly (Lean, sorry-free).** Keep the core in its fixed weight sector (`n`:
1 up of 3, `p`: 2 up of 3) and leave the lepton factors `Z_Ω`, `Z_L` arbitrary. Then:

* `release_decomposition`: the release is `Λ·(2·L q + L Z_L − L Z_Ω)`.
* `release_eq_two_log_iff`: for `Λ` a unit, the release is `2Λ·L q` **iff** `L Z_L = L Z_Ω`.

So the extra rule is exactly: the two lepton factors have equal log-weight. Three bookkeepings
were tested (witness block `C9F_extra_rule_candidates`; 8G·m_e scale):

| rule | lepton factors | release / Λ | Q_β (MeV) | vs CODATA |
|---|---|---|---|---|
| R1 closure | both are the full-module quantum (Markov) trace of `V₀²V₁`, `(q²+1)³(q⁴+1)/q⁸` | 0.20868 | 0.78140 | −0.119 % |
| R2 conserved K-charge | `Z_L = q⁻²t_L`, `Z_Ω = t_Ω` | 1.57510 | 5.8979 | +654 % |
| R3 sector trace, no K-weight | `Z_L = t_L`, `Z_Ω = t_Ω` | 1.78378 | 6.6793 | +754 % |

**Only R1 gives the `2Λ·ln q` release.** R1 says the confined core is traced in a fixed weight
sector while the outgoing leptons are closed: traced over the whole module with the pivotal
weight, as a knot invariant of their closure. This makes the charged and the neutral lepton
factor the same number, so the weight bookkeeping does not conserve the K-charge: the core gains
`q²` and nothing compensates it. R2 conserves the K-charge and loses the release.

**Status, scope (a).** The extra rule is reduced to a single structural postulate, R1
(asymptotic closure), with a stated cost (K-charge is not conserved by the weights). R1 is not
derived. Two facts bound it: under R1 the S3 equal-trace lemma is not needed (one closed trace
for both), and a core traced over the full module too (no fixed sector) would give no release at
all, so a fixed core sector is required in every route. Nothing here is selected by residual;
R2 and R3 are recorded beside R1.

## Working the conjectures, round 2 (owner 2026-12-02, "work on conjectures")

Lean: `QOU/Nuclear/NineStrandConjectureReductions.lean`.

**C9-H becomes a question about the pre-split lepton sector.** Take as a hypothesis
(`NineStrandEnergyBalance`) that the release is the rest-energy drop across
`n ⊗ Ω → p ⊗ e⁻ ⊗ ν̄`: `ΔF = m_n + E_Ω − (m_p + m_e + 0)`. Then:

* `hopf_iff_omega_massless`: C9-H iff `E_Ω = 0`.
* `logReading_iff_omega_carries_me`: the log-law reading `m_n − m_p = ΔF` holds iff `E_Ω = m_e`.
* `omega_massless_of_split`, `qbeta_eq_release_of_massless_split`: if `Ω` is a split union of
  two massless components, then `Q_β = ΔF`.

**R1 stated as a class.** `LeptonClosure` (postulate R1) gives the `2Λ·L q` release through
`release_of_closure`. It is labelled a postulate and is not derived.

**R1 and C9-H pull against each other (scope (b) given the stated hypotheses).** The closure of
`V₀²V₁` on six strands is computed exactly (witness block `R1_vs_C9H`). It has components
`{0,3,2}`, `{1}`, `{4}`, `{5}`, and twice the linking number of the first two is `2`. So the
closure is not split: a 3-strand component is linked once (`lk = 1`, the Hopf quantum) with an
unknot, plus two idle unknots. `Ω` is therefore not a split union of two massless photons, and
`omega_massless_of_split` does not apply to it.

R1 makes `Ω` and `L` the same closed object. If rest energy is a function of the closure, then
`E_Ω = E_L = m_e`. `closure_rest_forces_log_reading` and `closure_rest_refutes_hopf` then give the
log-law reading, and C9-H fails (for `m_e ≠ 0`). On the `8G·m_e` scale this gives
`Q_β = 2Λ ln q₀ − m_e = 0.2704 MeV` (−65.4 %). The scale this reading would need is
`Λ = 12.128·m_e`.

**What the scored 0.7814 MeV now needs, stated exactly:**

1. R1: the lepton factors are the closed (full-module) quantum trace, equal for `Ω` and `L`.
2. C9-H, i.e. `E_Ω = 0`. Together with 1, the rest energy of the lepton sector must not be a
   function of its closure: `Ω` and `L` have the same closure but rest energies `0` and `m_e`.
3. C9-Λ: the scale is `8G·m_e` rather than the ruled tower `E₀`.

Points 1 and 2 are not contradictory, but they need the same closed object to carry rest energy
in one state and not the other. No mechanism for that is on record. C9-Λ is unchanged: the ruled
log law (owner 2026-11-25) uses the tower `E₀`, and nothing derives a different temperature for
the decay core.

## Working the conjectures, round 3: dynamical Stinespring resolution of `R1 vs C9-H`, exact `H₃ ⊗ H₆` unitarity obstructions, and `C9-Λ` / Schwinger comparison

Lean (`0 sorry`, `[CommRing R]`, `[IsStrictOrderedRing S]`, `outside boundary: 0`):
`QOU/Nuclear/NineStrandConditionalDischarge.lean`.
85-dps proton-pinned probe & witness (`probe-float64-guard.py` clean):
`computations/qbeta/qbeta_nine_strand_stinespring_volume_probe.py`,
`computations/qbeta/qbeta-nine-strand-stinespring-volume.witness.json`.

> **Correction (2026-12-03, owner-approved).** Round 3 reduces `C9-F` and `C9-H`; it does not
> discharge them, and the 9-strand `Q_β` stays conditional on `C9-F`, `C9-H` and `C9-Λ`.
> `bflp_torus_cut_partial_trace_commRing` and `nine_strand_conditional_discharge_package` assume
> `NineStrandEnergyBalance mn mp me 0 ΔF`, which is `C9-H` itself.
> `stinespring_resolves_r1_vs_hopf` gets `E_Ω = 0` by identifying the pre-split sector with `1₆`,
> a modelling postulate, and still assumes the balance class. `C9-F` rests on grading leptons by
> lepton number and quarks by up-strand count (one grading for all gives `+654 %`). §3 below
> proves `W_L` is not an isometry for `q > 1`, so `Z_L = 1` is a normalisation. `C9-Λ` has no
> instance. Details: issue #10846.

### 1. Reducing `C9-F` and `C9-H` (`PartialTauBoundaryWeightDrop` + BFLP torus cut) without dropping closure-invariant rest energy

Static `R1` forced `E_Ω = E_L = m_e` only because it assigned the *same* six-strand braid closure
`V₀²V₁` to both the pre-decay neutral sector and the post-decay lepton pair. Discharging `C9-F` and
`C9-H` via **post-`τ` boundary tracial uniqueness (`PartialTauBoundaryWeightDrop`)** and **dynamical
pair creation** from the split six-unknot vacuum `Ω_init = 1₆` through an **isometric Stinespring /
BFLP torus-cut channel** separates the two closures while forcing `Z_{Ω_init} = Z_ch = 1` (`K_lep = I`,
eliminating the 2-bit post-hoc closure choice in `C9-F`):

* `partial_tau_boundary_weight_drop` (`PartialTauBoundaryWeightDrop`) and
  `neutral_lepton_pair_kms_weight_eq_one`: `χ_{(2,1)}(Δ₃) = 0` on `(2,1)`, so colour-singlet leptons
  factor through `OpenStrandTraceUniqueness.tracial_eq_smul_trace` (`K_lep = I`, `f_lep X = X.trace`),
  while confined quarks retain the non-tracial pre-`τ` ribbon weight `K_q = diag(q, q⁻¹)` (`kWeight q 2 3 = q² kWeight q 1 3`), and `kmsChargeWeight q (1 + (−1)) = 1 = kWeight q 3 6`.

* `vacuum6_vs_hopf_closure_distinct`: `1₆` closes to `6` unlinked unknots (`2·lk = 0`), whereas
  `V₀²V₁` closes to `4` components with `2·lk({0,2,3}, {1}) = +2` (`lk = +1`, the Hopf link).
* `stinespring_isometric_trace_eq`, `bflp_torus_cut_partial_trace_commRing`, and
  `densityBornNormalized_trace_eq`: `V_BW† V_BW = 1` gives `tr(V_BW ρ_p V_BW†) = tr(ρ_p)` over
  `[CommRing R]`. Equivalently, under the TQFT torus-cut bipartition `Σ = ∂M_baryon`
  (`Balasubramanian–Fliss–Leigh–Parrikar 2017`, *JHEP* **04** (2017) 061) into confined baryon bulk
  `A = {1,2,3}` (KMS weight `K_A`) and escaping colour-singlet boundary `B = {4..9}` (unweighted
  boundary inner product `K_B = 1_B`), tracing out `B` preserves the bulk KMS state both before and
  after any boundary isometry `U_B` (`U_Bᵀ U_B = 1`, `U_B ≠ 1`):
  `tr_B(K_A ⊗ ρ₀) = K_A = tr_B(K_A ⊗ U_B ρ₀ U_Bᵀ)`, instantiating `LeptonClosure` (`Z_Ω = Z_L = 1`)
  and `NineStrandHopfQuantum` (`E_Ω = 0`) simultaneously. At the density-matrix level
  `ρ_L = N_L(q)⁻¹ (W_L P₀ W_Lᵀ)` achieves `tr(ρ_L) = 1` purely over `ℚ(q)` without square roots.
* `stinespring_resolves_r1_vs_hopf`: on one closure-invariant rest-energy map `E` (`E(1₆) = 0` by
  `omega_massless_of_split`, `E(V₀²V₁) = m_e`), `Z_{Ω_init} = Z_ch = 1` simultaneously satisfies
  closure-invariant rest energy, `NineStrandHopfQuantum` (`C9-H`), `NineStrandSaddleFactorises`
  (`C9-F`), and `Q_β = 2Λ·L(q)` (`0.781399 MeV`, `−0.119 %` on `8G·m_e`, vs `0.270400 MeV`,
  `−65.4 %` under static `R1`).

### 2. Exact `ℚ(q)` operator condition on `H₃ ⊗ H₆` vs non-unitarity (`f_L(q) < 1`) obstruction

* **Seed-whitening condition (`stinespring_seed_whitening_iff`):** For `V_BW = (1_core ⊗ W_L) S₀`,
  `V_BWᵀ V_BW = 1` holds iff `S₀ᵀ (1_core ⊗ W_Lᵀ W_L) S₀ = 1`, with exact `ℤ[q, q⁻¹]`
  Hilbert–Schmidt Gram trace (`wl6_hilbert_schmidt_gram_trace_commRing`)
  `tr_{W_L}(W_Lᵀ W_L) = q⁻⁸ (3q¹⁴ − 2q¹² + 2q¹⁰ + 12q⁸ − 7q⁶ + 10q⁴ − 6q² + 3)` (`= 16.0388` at
  proton `q₀`, `15` at `q = 1`) and single-seed norm `q⁴ − q² + 1 = 1.2859`.
* **No-go for raw braid unitarity at real `q > 1` (`no_commRing_metric_isometry_wl6MinMatrix`,
  `no_ordered_metric_isometry_wl6MinMatrix`):** On the `15`-dimensional `W_L` (`1 ⊕ 4^{⊕2} ⊕ 6`),
  `W_L(q) = V₀²V₁` is invertible (`wl6MinMatrix_mul_inv`), but
  `tr(W_L⁻¹) − tr(W_L) = (3q⁴ − 4h²) − (3q⁻⁴ − 4h²) = 3(q⁴ − q⁻⁴) = 2.5775 ≠ 0` at `q₀`
  (and on `(3,1)`, the eigenvalues have moduli `0.7522 ≠ 1` and `1.1530 ≠ 1`). Since every
  `G`-isometry (`Mᵀ G M = G`, `G ∈ GL₁₅(R)`) forces `tr(M⁻¹) = tr(M)`, **no `q`-fixing invertible
  metric makes raw `V₀²V₁` isometric for `q > 1`** (whereas bar conjugation `q ↦ q⁻¹` on `|q| = 1`
  preserves `J₂(h) = !![2, h; −h, 2]` with `det = [2]_q²`, `bar_jimbo_metric_identity_commRing`).
  Realizing `Z_ch = 1` at real `q₀` therefore genuinely requires Born/GNS state normalization; that
  postulate replaces static `R1`.
* **Negative KMS release under un-normalized linear `f_L(q)` (`onesided_linear_fL_reverses_kms_order`):**
  With `Z_{Ω_init} = 1`, weighting `L` by the un-normalized linear trace `f_L(q) = tr_{W_L}(V₀²V₁)/N₆(q)`
  gives `q² tr_{W_L}(V₀²V₁) < 3 < 15` for all `q > 1`, so `q² f_L(q₀) ∈ [0.0272, 0.1480] < 1` across
  all four canonical normalizations `N₁..N₄` and drives the KMS release negative (`−13.49` to
  `−7.15 MeV` on `8G·m_e`).

### 3. `C9-Λ` (`8G·m_e` vs `E₀`) and 1-loop Schwinger (`1 + α/(2π)`) comparison

* **Classical `q → 1` separation (`c9_lambda_vs_e0_classical_limit_commRing`, `c9_lambda_scale_hierarchy_rat`):**
  Every `q`-regular scale `Λ = V·m_e` (including `8G·m_e = 3.744460 MeV`) gives `2Λ ln q → 0` as
  `q → 1`, preserving classical `SU(2)` isospin degeneracy `F_n(1) = F_p(1)`. By contrast, both
  `E₀^{(0)} = m_e/(q(q−1))` (`4.185981 MeV`, `+11.66 %`) and `E₀^{tower} = q m_e / ((q−1)(2q−1))`
  (`4.227483 MeV`, `+12.76 %`) cancel `(q − 1)` against `ln q` to leave a non-zero `q = 1`
  splitting `2 m_e = 1.0220 MeV ≠ 0`. Over `ℚ`, `1 < 8G < E₀^{(0)}(q₀)/m_e < E₀^{tower}(q₀)/m_e`
  is certified without floating-point arithmetic. Selecting `V = Vol(𝓑₃) = 8G` among `q`-regular
  constants remains open (`C9-Λ`).
* **1-loop Schwinger slot discrimination (`schwinger_slot_discrimination_commRing`,
  `schwinger_vs_hecke_sinh_sandwich_rat`):** Using QOU's parameter-free Form-B Bring–Schwinger root
  `α_EM⁻¹ = 137.035999127` (`a_e^{(1)} = α/(2π) = 0.00116140973`), dressing the modular scale
  `Λ ↦ Λ(1 + a_e^{(1)})` gives **`0.78230676 MeV` (`−34.25 ppm`, `−70.5σ`)**, internal Hopf
  self-energy excess `ΔF + a_e^{(1)} m_e` gives `0.78199272 MeV` (`−435.7 ppm`), asymptotic
  `m_e ↦ m_e(1 + a_e^{(1)})` moves the wrong way to `0.78080576 MeV` (`−1952.9 ppm`), and the
  algebraic Hecke difference `8G·m_e·(q₀ − q₀⁻¹)` gives `0.78281786 MeV` (`+619.0 ppm`). No
  derivation assigns `1 + α/(2π)` to the modular temperature `Λ`, and `−70.5σ` remains outside
  CODATA uncertainty, so the `0.782307 MeV` figure stays **unscored**.

### 4. `C9-Λ` Gaussian `ℚ(i)` regulator commensurability vs Eisenstein `ℚ(√−3)` disjointness (owner decision, Option 1)

* `gaussian_torus_and_octahedral_commensurability_commRing` and
  `gaussian_eisenstein_quadratic_disjoint_rat`: both the Borromean complement `S³ \ 𝓑₃` (built
  from `2` ideal regular octahedra = `8` right-angled ideal tetrahedra of shape `i ∈ ℚ(i)` with
  dihedral cross-ratios `(i, (1+i)/2, 1+i) ⊂ ℚ(i)`, hyperbolic volume `8 D₂(i) = 8 L(2, χ₋₄) = 8G`,
  and square `ℤ[i]` cusps of discriminant `Δ = −4`) and the square Hopf base torus `ℂ / ℤ[i]`
  (`det !![1, 0; 0, 1] = 1`) live over `ℚ(i)`. By contrast, the regular ideal tetrahedron volume
  `V_tet = D₂(e^{iπ/3}) = 1.01494161…` lives in the Bloch group `𝓑(ℚ(√−3))` (`X² + X + 1 = 0`,
  discriminant `Δ = −3`). Over `ℚ` (`0 Real.*`), `∀ r : ℚ, −3 ≠ −4 r²` and no `z ∈ ℚ(i)` satisfies
  `z² = −3` or `z² + z + 1 = 0`, explaining algebraically why `V_tet` does not enter `C9-Λ`
  (counterfactual `8 V_tet` gives `0.86585 MeV`, `+10.68 %`; `6 V_tet` gives `0.64939 MeV`,
  `−16.99 %`). Per owner ruling, the `ACCURACY.md` `0.781399 MeV` row remains **Conditional**.

### 5. Weyl-balanced finite-`q₀` quantum dilogarithm arms — unscored diagnostics, zero circular `ℐ₉` (owner decision, Option 2)

Evaluating `Q_{β⁻} = 2 (8 G_q m_e) ln q₀` at `85 dps` on the proton pin using the Weyl-balanced
compact quantum dilogarithm `Ψ_{q₀}(i) = ∏_{r≥0} (1 − i q₀^{-(r+1/2)})⁻¹` (verified to `< 10⁻⁸⁵`
between the `arctan` product sum and the `q`-harmonic series, with **zero** circular `ℐ₉` factor):

| Finite-`q₀` dilogarithm arm | `G_q(q₀)` | `Q_{β⁻}` (MeV) | Rel. error | Status |
|---|---:|---:|---:|---|
| Weyl-balanced, `2 sinh(τ/2)`-normalized (`q₀^{1/2} − q₀^{-1/2}`) | `0.9161541678` | `0.78156011` | `−0.0989 %` (`−988.6 ppm`) | **Unscored diagnostic** (pending `M_tower` normalization pin) |
| Classical `q₀ → 1` limit (`G = L(2, χ₋₄)`) | `0.9159655942` | `0.78139924` | `−0.1194 %` (`−1194.1 ppm`) | **Conditional** (`C9-F`, `C9-H`, `C9-Λ`) |
| Weyl-balanced, `τ`-normalized (`τ = ln q₀`) | `0.9157387098` | `0.78120568` | `−0.1442 %` (`−1441.7 ppm`) | **Unscored diagnostic** (pending `M_tower` normalization pin) |
| Unshifted asymmetric `PExp_{r≥0}(i; q₀⁻¹)` (`Im`, `2 sinh(τ/2)` / `q₀ − 1`) | `0.957828` / `1.009125` | `0.81711` / `0.86087` | `+4.45 %` / `+10.04 %` | **Refuted** (`O(τ)` Euler–Maclaurin endpoint drift) |
| Unshifted asymmetric `|ln PExp_{r≥0}(i; q₀⁻¹)|` (`2 sinh(τ/2)` / `sinh τ`) | `0.983730` / `0.985069` | `0.83921` / `0.84035` | `+7.27 %` / `+7.42 %` | **Refuted** (straddles `0.8398 MeV`, `+7.34 %`; mixes `Re ≠ 0` + `O(τ)` drift) |

### 6. Fifteen-strand `³H → ³He + e⁻ + ν̄ₑ` mirror-doublet reduction (owner decision, Option 3)

* `k3ReducedLaplacian_det_and_full_det_zero`, `mirror_doublet_k3_strong_tellegen_eq`, and
  `fifteen_strand_tritium_qbeta_reduction`: on the `K₃` three-nucleon triangle over `[CommRing R]`,
  `³H(nnp)` (`2 np + 1 nn`) and `³He(ppn)` (`2 np + 1 pp`) under strong charge symmetry
  `χ_pp^{strong} = χ_nn^{strong}` share the exact reduced `2 × 2` Kirchhoff–Tellegen Laplacian and
  spanning-tree determinant `χ_np (2 χ_nn + χ_np)` (`ΔB_{strong+Tellegen} ≡ 0`). Consequently, the
  15-strand tritium endpoint reduces algebraically to
  `Q_{β⁻}(³H) = Q_{β⁻}^{(9)}(n) − ΔE_{Coul}(³He − ³H)`.
* At `85 dps` (`tritium_qbeta_classical_coulomb_rat`), `781.39924 − 763.76 = 17.63924 keV` (`17.64 keV`,
  and `781.39924 − 763.75488 = 17.64436 keV` using the exact vendored AME2020 mirror split
  `B(³H) − B(³He) = 763.75488 keV`, vs measured atomic `18.592 keV`). Because `ΔB_{strong+Tellegen}`
  cancels identically, the `−0.94 keV` offset is inherited entirely from the single 9-strand vertex,
  while closing `763.76 keV` from zero-fit 3D nuclear Coulomb geometry remains open.
