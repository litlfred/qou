# Trace: what the CODATA-2022 Q_β(n) target does to the c₃ corpus (diagnostic, nothing edited)

Scope (a): a trace and a measurement. No number, pin, witness, Lean constant or prose figure is changed.
Probe: `computations/probes/c3_codata_edition_trace/c3_codata_edition_trace_probe.py` (output beside it, `probe.out.txt`).

## 1. The premise needs one correction: the mismatch is AME-2020 → CODATA-2022, not CODATA 2018 → 2022

| input to the c₃ extraction | edition in the committed corpus | edition the live code reads now |
|---|---|---|
| `m_e` (CAL-1) | CODATA 2022 | CODATA 2022 |
| `q₀` proton (`m_p/m_e`) | CODATA 2022 | CODATA 2022 |
| `q₀` muon pin | CODATA 2022 (`fca08de7d2`) | CODATA 2022 |
| **`Q_β(n)` target** | **AME-2020 direct `0.78233341(61)`** (`qbeta-ck-cache.witness.json`, `data.Q_codata`, computed 2026-08-26) | **CODATA 2022, `(m_n−m_p)−m_e = 0.78233355931(38)`** (`cal-3-q-beta.witness.json`, owner ruling 2026-11-20, PR 7205) |
| scored rows (`ACCURACY.md`, dashboard `codata_MeV`) | already CODATA 2022 for Q, Δm_np, m_n | same |
| nuclear masses / binding | AME2020 | AME2020 |

CODATA 2018 is not an input anywhere in this chain today. It survives only in prose/docstrings (the muon `c₃ = −2.0202` is the 2018-era quote; the live pin gives `−2.0199`). The Q target moved by `+1.4931e-7 MeV = +190.852 ppb` (0.2σ of the AME value). Everything else in the table is unchanged between the old and new c₃.

## 2. Old vs new c₃ (convention C, 50 dps, probe)

| anchor | Q target | c₃ | σ(c₃) from σ(Q) alone |
|---|---|---|---|
| proton | AME2020 (committed) | −2.06934257712 | **±1.262** |
| proton | CODATA2022 (live) | **−1.76045485833** | **±0.786** |
| muon | AME2020 | −2.01986031187 | ±1.262 |
| muon | CODATA2022 | −1.71097277973 | ±0.786 |

`c₃ = (Q/Q_N2 − 1)/u³` has `dc₃/dQ = 2.0688e6 MeV⁻¹` (`1/u³ = 1.6e6`). The edition shift is 0.39σ of the CODATA σ(Q). Both c₃ values are statistically the same number; the 30-digit `−2.06934257711516783787971951725` carries a ±1 uncertainty that no corpus table states. Both anchors shift by the same +0.30889, so the proton−muon swing is unchanged (−0.049482).

## 3. Downstream readings that move (all unscored)

| reading | old (AME) | new (CODATA 2022) | scored? |
|---|---|---|---|
| gap of proton c₃ to −2 = J_Hopf(q=1) | 3.467 % | 11.977 % | no |
| gap of muon c₃ to −2 | 0.993 % | 14.451 % | no |
| S_leak = c₃ + Vol(4₁), proton / muon | −0.03946 / +0.01002 (sign flip between anchors) | +0.26943 / +0.31891 (**no sign flip**) | no |
| q* = root of S_leak | 1.10997859303, inside [q_p, q_μ] (+9.26 ppb above proton) | 1.10997851256, **outside** (−63.24 ppb below proton) | no |
| cross-anchor swing, relative | 2.450 % (to muon) | 2.892 % | no |

So the "near-match to −2", the "sign flip across anchors" (the `SLeakZeroCrossing`, `epistemic-status-of-calibrations` and `q-beta-c3-continuum-geometry` readings) and the existence of q* between the anchors all depend on which Q dataset was used, by amounts far inside σ(c₃). Under the CODATA-2022 target none of the three holds.

## 4. Artifact inventory (old → new, scored or not)

Measured with grep on `main` `849001e03`; counts are files, not distinct claims.

| artifact class | carrying the old c₃ `−2.0693…` | carrying AME Q `0.78233341` | scored? | stale vs live? |
|---|---|---|---|---|
| `computations/**/*.witness.json` | 65 | ~66 json | no | `qbeta-ck-cache.witness.json` (source of `Q_codata`) is the root; the others copy it. `c3_proton_extracted()` recomputes live and now returns −1.7605, so it already disagrees with the committed cache. |
| `computations/**/*.py` probes/producers | 49 | 81 | no | docstrings and typed literals |
| docs/audits, docs/coordination, scope | ~60 `.md` | 44 | no | dated records |
| content `.md`/`.ts` (mass-theory, mass-endomorphism, observations) | 8 | ~10 | no | live reader-facing prose (`conj-qbeta-c-k-closed-forms`, `epistemic-status-of-calibrations`, `q-beta-c3-continuum-geometry`) |
| Lean (`SLeakZeroCrossing`, `FaddeevModularDouble`, `ThetaLipschitzObstruction`, `LadderUniformBound`, `LadderFactorBound`, `QBetaHabiroGeneratorRigidity`) | 6 files | 4 | no | docstrings/tables only; no proof term uses the number (owner rule: no measured values in proofs) |
| `ACCURACY.md`, `per-observable-100x-status` | **0** | **0** | yes | already CODATA 2022 for Q (`0.78233355931`), Δm_np `1.29333251`, m_n `939.56542194`; no c₃ enters any scored row (the ruled Q_β base has zero c_k rungs, bean `qou-cds1`) |
| `cal-3-q-beta.witness.json`, `codata_constants.Q_BETA_MEV` | — | — | feeds scored targets | live, CODATA 2022 |

**No scored number depends on c₃.** The c₃ corpus is unscored analysis; the edition change leaves ACCURACY.md and the dashboard untouched.

## 5. The neutron-mass thread's finding (PR 12419): confirmed, and the edition does not move it

From the `ACCURACY.md` rows: Δm_np model `1.459343130` vs target `1.293332510` → offset `0.16601062 MeV`; m_n model `939.73143256` vs `939.56542194` → offset `0.16601062 MeV`. The two offsets are equal because `m_p` round-trips (`+0.0029 ppb`) and `m_e` is the input, so the whole m_n offset is the Q offset. The model Q does not read the Q target (E₀ is the U-1 reading, `derived_masses.py` labels the target "cross-check only"). Switching the target from AME to CODATA-2022 changes the offset from `0.16601077` to `0.16601062 MeV`, i.e. by 1.5e-7 MeV (9e-7 relative). The 0.166 MeV is not an edition effect.

## 6. Options

All three need the owner's choice (AGENTS.md: ask before changing). None is applied here.

| option | what it means | cost | counts as fitting? |
|---|---|---|---|
| **A. Re-derive c₃ on CODATA 2022** | regenerate `qbeta-ck-cache` from the live `Q_BETA_MEV`; propagate through the ~65 witnesses and fix the 8 content files and 6 Lean docstrings | large mechanical sweep; the near-match, sign-flip and q*-between-anchors statements become false and must be rescoped | No. The dataset was set by the 2026-11-20 ruling, and the direction of the move is an outcome. |
| **B. Pin AME-2020 for c₃ with a recorded reason** | keep `−2.0693`, record that c₃ uses the AME direct Q while CAL uses CODATA 2022 | smallest edit | **Risk of yes.** It mixes datasets against the 2026-11-20 ruling and the only visible benefit is keeping the 3.47 % near-match to −2 and the sign flip. That is selection of an edition because of its agreement with a target. It would need a reason that is not the outcome. |
| **C. Keep both, add σ(c₃)** | quote c₃ with its propagated σ (±0.79 on CODATA 2022), state that the near-match, sign flip and q* between anchors are within 0.4σ of absent | small; changes prose and the cache witness's `data` | No. |

Recommendation (my judgement, not a finding): A and C together. Re-derive on the dataset the ruling selected and attach σ(c₃), which shows the corpus's precise c₃ was never determined to better than ±1. Do not do B.

If you do nothing: the committed c₃ corpus keeps `−2.0693`, live recomputation gives `−1.7605`, and tests/probes that call `c3_proton_extracted()` and compare to the typed witness will keep disagreeing.
