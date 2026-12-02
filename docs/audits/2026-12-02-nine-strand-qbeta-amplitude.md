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
