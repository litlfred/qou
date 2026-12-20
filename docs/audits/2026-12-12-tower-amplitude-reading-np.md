# Tower amplitude reading and the n–p remainder (bean qou-y3bm), 2026-12-12

Scope (a), preregistered (`computations/probes/tower_amplitude/PREREGISTRATION.md`, committed before any number). Nothing wired, nothing Derived, no scored row moves. Measured values (CODATA `m_n − m_p`) enter only as the comparison target `F_need = 1.013512`.

## Literature and corpus first
- Corpus: `prop:brane-tower-q-laplacian-decay` (tower `Σ ħ_q^{2n} Δ^{(n)}`), `prop:delta-max-uniform-bound` (`|Δ^{(n)}| ≤ Δ_max`), `TowerGeometricSum.lean`. The bound is an inequality: it gives the series `1/(1−ħ²)` only if every level is populated with unit weight, which is the reading the bean flags.
- Audit `2026-12-08-np-second-order-remainder.md` already scored the length `L_q`, its placement (H0, settled as a reading), the shunts, the nucleon trace, EM, vertex and associator. The amplitude weights were the piece it named as left.
- External: none held that fixes level weights of this tower (the Habiro-ring picture terminates at M = 8, which is not geometric; unreconciled, per the bean).

## Result (26 readings, `result.json`)
| reading | F vs wired | off target |
|---|---|---|
| wired, w_n = 1 | 1 | −1.333 % |
| w_n = n+1, [n+1], 2^n (all have w_1 ≈ 2) | 1.00991 – 1.01002 | −0.345 % to −0.355 % |
| [n+1]² | 1.0304 | +1.665 % |
| decaying (1/[n]!, 1/n!, q^{-n}) | ≤ 1 | wrong way |
| q^n, q^{2n}, [n], n, Catalan | 1.0001 – 1.0023 | −1.1 % to −1.3 % |

Hits within 0.1 %: **0 of 26** (decoy rate 0.008). P1 and P2 held. The odd-only variants move nothing useful.

## What this says
1. Only the first-level weight matters (the tower is `1 + w_1 x + O(x²)`, `x = 0.00982`). Reaching the target needs `w_1 ≈ 2.4`. The readings with `w_1 = 2` (the classical count, `[2]`, `2^n`) raise the tower from `1/(1−ħ²)` toward `1/(1−2ħ²)`, and the cell from −1.33 % to about −0.35 % (Q about −0.57 %). That is the closest reading, still about 3000 times `σ_exp/100`.
2. A `w_1 = 2` reading is not derived: nothing in the corpus says the level-1 jet carries the count 2 (it would be `[2]` or the classical 2, which differ by 0.5 %, and they land on the same side). Adopting it because it lands near the target would be selection against the target. Recorded as an unscored diagnostic.
3. The tower is therefore not exhausted as a place for the remainder, but nothing derives a non-unit weight. The decisive input is a derivation of `Δ^{(1)}` relative to `Δ_max` (equality at level 1), not another scan.

## Next step that would be a derivation
Compute the actual level-1 jet `Δ^{(1)}` of the proton and neutron sector masses on the braided tower (the per-braid tower in PR #13570's Arb balls) and compare with `Δ^{(0)}`: a measured ratio replaces the unit-weight assumption. Not done here; it needs the certified tower modules.

## Addendum: what the one existing measurement of the jet levels says (same day)

The only measured level amplitudes in the corpus are `computations/jet-tower-delta-max.witness.json` (`conj:jet-tower-uniform-delta-max`, atoms D, T, ³He, levels 1–7, **binding** differences `Δ^(n) = 𝔪^(n)(free) − 𝔪^(n)(atom)`). Read from the committed witness, no re-run:

* `|Δ^(n+1)|/|Δ^(n)|` for D starts at 0.509 and falls to 0.59 → 0.60 (n = 1…6: 0.509, 0.520, 0.541, 0.561, 0.578, 0.590); the measured geometric ratio of `ħ_q^{2n}Δ^(n)` is 0.0050 to 0.0058, i.e. **0.51 to 0.59 of the predicted `ħ_q² = 0.00982`**. The unit-weight reading (`w_n = 1`) is therefore not what the level amplitudes show in this object: they decay.
* Direction: a decaying weight (`w_1/w_0 ≈ 0.5`) lowers the tower factor from `1.00992` to about `1.0049`, which moves the n–p cell the **wrong** way (prediction P2 above). It does not help close the remainder.
* Caveats. (i) The object is the binding functional of atoms, not the nucleon-sector mass difference the n–p cell uses; the corpus defines no jet levels `Δ^(n)` of a single nucleon sector, and I did not invent one. (ii) The witness values are float64 (16 digits): the ratio 0.5 is a coarse fact and is safe at that precision, but nothing finer should be read from it (precision rule). (iii) `conj:jet-tower-uniform-delta-max` is a conjecture; the bound holds, equality does not.

So the "level-1 jet of the proton and neutron" is not computable from existing modules: it needs a definition of the sector jet functional (a new reading, owner call), not a run of the certified tower.

## Part 2: nucleon-sector jet Reading J (owner relay 2026-12-12, "define it as a stated Reading, Lean class first")

Preregistration `computations/probes/nucleon_sector_jet/PREREGISTRATION.md` (commit before any number); probe `probe.py`, `result.json`. Scope (a), Conditional, nothing wired.

**Reading J (not derived).** Level k of the n–p functional is the difference of the level-k increments of the colour-fidelity tower between the neutron and the proton words (`mtower-colour-fidelity` witness, `M_by_K`, K = 20), jet level n identified with colour level k = n + 1. The identification is the Reading; no corpus block states it. The Lean class is `computations/probes/nucleon_sector_jet/NucleonSectorJetReading.lean.draft` (`UnitWeightJet`, `cell_unit`): **not compiled** (no Lean toolchain or Mathlib cache in this container) and one lemma carries a cited `sorry`, so it sits beside the probe and is not in `QOU`. It must be lean-direct checked before it moves into the library.

| reading | w₁ | w₂ | tower T | T / wired |
|---|---|---|---|---|
| J: k = n + 1 | −0.936 | −1.777 | 0.99064 | 0.9809 |
| backup: k = n + 2 | +1.899 | −1.860 | 1.01846 | 1.0085 |
| backup: k = 2n + 1 | −1.777 | +1.351 | 0.98268 | 0.9730 |

Level increments `ε_k` (k = 1…8): −0.0285, +0.0266, +0.0506, −0.0496, −0.0384, −0.0232, −0.0132, −0.0071.

P1–P3 held: |w₁| < 1 for J, the tower falls below the wired one (wrong direction), no reading has w₁ ≈ 2.4. The increments change sign and are not geometric, so there is no level-independent weight: the wired unit-weight tower is not a feature of the colour tower. The k = n + 2 backup has w₁ = 1.90 and reaches only +0.85 % on the tower against the +1.35 % needed; with three identifications tried, a hit would have been selection and it is not one. Not derived, not wired.

**Standing.** The jet functional of a nucleon sector is still undefined in the corpus; Reading J is one candidate and does not close the 1.023. Combined with the decaying atom amplitudes (addendum above), no measured or sector-defined level weight supports `w_n = 1`, and none supplies `w₁ ≈ 2.4`.
