# Result: on L12n2208 the √−3 part of S₂ is labelling-invariant, c = 143/648 (2026-12-27)

Preregistration: commit 7f49a274144, before the run. One try. Output: `run2.log`, `result.json`.

**Harness fix, disclosed.** The first launch (`run.log`) computed nothing. The search spent its whole budget of 3000 tries on one set of dropped edges for which B is never invertible. The per-set budget was capped at 300 tries (`flat_probe.py`, the `local` counter), and the run was repeated with no change to the formula. It is the same single try of the method.

| Dropped edges | Labellings | S₂ |
|---|---|---|
| (4, 5, 6, 9) | 3 random | −1/6, −5/24, −7/24, each **+ (143/648)√−3** |
| (3, 4, 5, 8) | 3 random | −1/8, −1/6, −1/8, each **+ (143/648)√−3** |

**Pass.** The √−3 coefficient is 143/648 = 11·13/648 for all six. The real part moves by multiples of 1/24, as on every other manifold tested, so S₂ is determined here modulo 1/24 only. The earlier mismatch (`proton_loop_invariants_l12n2208`, values 23/48 and 8681/46656) came from that probe's own path, not from the formula or the flattening.

For comparison (same code): 4₁ (m004) 11/216 = 33/648; m203 (V with its axis) 19/216 = 57/648; Borromean complement L6a4: (25/96)·i.

**Bearing on the 12 (no new claim).** Under the partition-function reading, m = −∂_ħ log Z with log Z = V/ħ + δ log ħ + b + cħ + … (`ProtonSecondFunctional.neg_deriv_expansion`), the mass constant is −c, the 2-loop term. For the proton's manifold that term is (rational, defined mod 1/24) + (143/648)√−3. It is neither real nor 12, and its real part can't fix an integer, since it is only defined modulo 1/24.
