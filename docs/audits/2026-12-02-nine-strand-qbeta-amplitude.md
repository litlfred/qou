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
