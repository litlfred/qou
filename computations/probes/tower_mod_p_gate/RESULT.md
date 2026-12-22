# Result: the mod-p tower sweep against exact rational engines

Run on 2026-12-22, after `PREREGISTRATION.md` was committed. All four tests pass, with no change to the tests or the pass rule.

| Test | Outcome |
|---|---|
| **T1** Temperley–Lieb gate | 12 of 12 programs (²H, ³H, ³He, ⁴He; chain, sequential over, sequential under). The lifted fraction, the ℚ run and the `fmpq` engine agree exactly. |
| **T2** Coloured gate | 36 of 36 traces (k = 1..4; three words each on 2, 3 and 4 strands). The ℚ value lies in the 360-bit ball of the engine, and the lifted value equals it. |
| **T3** Relations | Inverses, braid relation and far commutation hold exactly for k = 1, 2, 3 on 4 strands. |
| **T4** Laurent lift | The trace of σ₀σ₁⁻¹σ₀σ₁⁻¹ at k = 2 lifts to a Laurent polynomial with integer coefficients and takes the exact value at q = 3/2. |

## Two facts for the design note

- **No square roots.** In the scaled path basis every entry is rational in q, as §10.6 expected.
- **No fourth root of q.** §10.6 works in s = q^{1/4}. The channel labels of V_k ⊗ V_k are even, so the braiding eigenvalues are integer powers of q up to sign, and a positive curl contributes q^{k(k+2)} (checked for k = 1..4 at q = 3/2). Fewer sample points are then needed for the interpolation.

## Limits

The results are for q = 3/2 and small cells. Agreement on these cells tests the code; it is not a proof for all words. The GPU step and every timing claim remain open.

## Reproduce

    python3 computations/probes/tower_mod_p_gate/tower_mod_p_gate_probe.py --check
    cargo test -p qou-tower --release
