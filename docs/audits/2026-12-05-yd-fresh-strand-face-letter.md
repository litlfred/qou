# Y-Delta face letter on a fresh strand and the edge-share exponent (A = 3, 4, 5)

Scope (a). Preregistered first: `computations/probes/edge_share_triangle_count/PREREGISTRATION_YD_FRESH.md`. Probe `yd_fresh_probe.py` (TL core `tl_core.py`, from PR 12251), witness `yd-fresh.witness.json`. mpf only (30 dps). Nothing wired.

## Literature first
Corpus only (corpus-search CLI unavailable): Potts star-triangle audit, PR 12251, PR 12242. Disclosed limitation.

## Not tested
A = 6, 7, 8. One fresh strand per triangle gives 14, 17, 22 strands; dense Temperley-Lieb (Catalan(n) states) is infeasible there in this implementation. The request asked for A up to 8; only A <= 5 is covered.

## Result (rho = tau(word with face letters) / tau(edge word); e = ln|rho| / (n_t ln z_D))
| A | n_t | strands | V0 control e | V1 one-letter e | V2 star e | V2 reversed e |
|---|---|---|---|---|---|---|
| 3 | 1 | 4 | 1 (err 0) | 1 (err 2e-31) | 0.702 | 0.702 |
| 4 | 4 | 8 | 1 (err 1e-30) | 1 (err 3e-30) | 0.510 | 0.653 |
| 5 | 5 | 10 | 1 (err 5e-30) | 1 (err 2e-29) | 0.480 | 0.398 |

Preregistered predictions: P1 (control) held. **P2 was wrong**: I predicted the one-letter face does not give e = 1, and it does, to 1e-29. P3 held (the three-crossing star has e = 0.48 to 0.70, not 1). P4 held (reversing the face order moves e_V2 by 28% at A = 4 and 17% at A = 5).

## Reading
- A face that is a single crossing on a fresh strand contributes exactly z_D, whichever strand it bridges: this is the Markov stabilisation property tau(x sigma_n) = z_D tau(x) (the conjugating letters do not change it). So the per-face factor z_D and the exponent n_t come out exactly, but only because the face was built as one stabilisation. That is the one-step-per-triangle assumption of PR 12242 restated, now shown to be a consistent construction; it is not a derivation that a triangle IS one stabilisation.
- The Y-Delta star has three crossings on the fresh strand, so it is not one Markov step: e = 0.48 to 0.70 and order dependent. The star-triangle move does not supply the per-face z_D.
- So the exponent n_t/n_e stays assumed. What would settle it is a reason from the geometry why a face is one crossing on a fresh strand (V1) rather than three (V2); the edge dictionary of PR 12245 (a face carries no crossing of its own) points the other way.
