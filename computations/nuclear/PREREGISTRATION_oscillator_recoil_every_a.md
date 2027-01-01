# Preregistration: oscillator recoil derived for every A (target 5, step 2)

Written and pushed before the probe `oscillator_recoil_every_a_probe.py` exists.
Owner choice 2026-12-29 (card in the target-5 thread): "Derive a recoil term for every A".
Issue #21591, PR #21598.

## Derivation (model only, no measured input)

The producer's recoil is `-(3/4) ħω(A)` with `ħω = hw_bm_pref · A^{-1/3}`,
`hw_bm_pref = (5/4)(ħc)²/(m r0²)(3/2)^{1/3}`. That is the large-A limit of the
oscillator virial relation `ħω · A · ⟨r²⟩ = (ħ²/m) · S(A)`, with `S(A)` the summed
oscillator quanta `N + 3/2` of A nucleons in filled shells and `⟨r²⟩ = (3/5) r0² A^{2/3}`.
For closed shells `2 S(K) = K (K+1)² (K+2)` and `3 A(K) = 2 K (K+1)(K+2)`,
proved sorry-free in `QOU/Nuclear/OscillatorRecoilShellSum.lean`; the large-A limit
gives back `hw_bm_pref` exactly. Two finite-A readings, both stated in that file's
class `OscillatorRecoil` (no instance):

- **lab**: `ħω = (ħ²/m) S(A) / (A ⟨r²⟩)` (radius includes the centre-of-mass spread);
- **intrinsic**: `ħω = (ħ²/m) (S(A) − 3/2) / (A ⟨r²⟩)` (radius measured from the centre of mass).

Ratio to the producer's ħω, computed from S(A) alone before any scoring:
A=2: 1.387 / 0.693; A=4: 1.101 / 0.826; A=5: 1.158 / 0.954; A=8: 1.165 / 1.056;
A=16: 1.040 / 0.997; A=56: 1.044 / 1.036; A=208: 1.013 / 1.012.

## Arms (one rule at every A ≥ 2, the exact A ≤ 4 rows included; shell term unchanged)

| arm | recoil ħω | projection |
|---|---|---|
| R0 | none (= L1 of the first run) | producer |
| R1 | lab, every A | producer |
| R2 | intrinsic, every A | producer |
| R3 | intrinsic, every A | three-term over all closures (L3) |

## Predictions

- Q1: R1 light band (A 2–16 median) ≥ 28 %.
- Q2: R2 light band ≥ 25 %. The intrinsic recoil is within 0.95–1.06 of the producer's at A 5–16, so deriving it for every A does not shrink it where it hurts.
- Q3: R2 heavy band within ±0.02 pt of L0 (0.0762 %).
- Q4: no R arm meets target 5 (light ≤ 10 %, heavy ≤ 0.12 %, all ≤ 0.20 %).
- Q5: R1 and R2 leave 2H unbound (model B(2H) < 0): an oscillator recoil of ≈ 13–26 MeV against a 2.65 MeV bond.

If Q2, Q4 and Q5 hold, the derived oscillator recoil is not a term a bond model with
correct small-A rows can carry, and the recoil question becomes whether the model has
a mean-field kinetic energy for the recoil to be subtracted from at all.
