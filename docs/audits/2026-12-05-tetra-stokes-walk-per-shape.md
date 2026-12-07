# Per-shape walk of Borromean cell words through the ruled pairing (2026-12-05)

Issue 12112, PR 12113. Preregistration committed first: `computations/probes/tetra_stokes_walk/PREREGISTRATION.md`.
Probe and output: `computations/probes/tetra_stokes_walk/` (exact Fractions, proton-pin rational q, no float64; floats only in printed output).

## Literature
No new literature needed: Hoefsmit seminormal form and Ocneanu trace are the corpus's own conventions (`markov_weights_symbolic.py`).
The existing 77-shape `chi_lambda_he4_full_partition_table` witness has no stated pin and no bonds, so it is cross-referenced only.

## Result (4 words, 36 characters, all asserted validation passed)
| word | strands | tr_M at z_D (<=2-row shapes) | D3/N |
|---|---|---|---|
| W1 beta_Bor (1-3) | 3 | 0.998562163837 | 0.16699 |
| W2 beta_Bor x beta_Bor, no bond | 6 | 0.997126395046 | 0.81663 |
| W3 = W2 + sigma_3 | 6 | 0.610927413768 | 0.62043 |
| W4 = W2 + sigma_3^-1 | 6 | 0.402467871682 | 0.78932 |

D3/N = share of the word's regular-representation size, sum f|chi|, carried by shapes with >= 3 rows, which the ruled pairing at z_D gives weight 0.

* P1 passed (Hecke relation, braid and far-commutation relations, sum f y = 1, tr_M(sigma_i) = z at z_D, all exact).
* P2 passed exactly: tr_M(W2) = tr_M(W1)^2 (scope b, an identity check; connected-sum multiplicativity).
* P3 passed: one interface letter moves tr_M from 0.99713 to 0.61093 (sigma_3) or 0.40247 (sigma_3^-1). Their difference equals (q - 1/q) tr_M(W2) as the Hecke relation requires.
* P4 passed: D3/N is nonzero for every word, and grows from 0.167 (one Borromean) to 0.817 (two). Scope (a): this measures what the ruled pairing cannot see in the word's content. It is not a weight to restore, and D3/N is dimension-weighted, not Markov-weighted, so it is not comparable to a binding deficit.

## What this does not show
* No link to the ~21% under-binding, Q_beta excess or g. 4 comparisons were declared, none against a deficit.
* Only A = 2 (6 strands) is exact here. The 12-strand cell (77 shapes) needs the native engine and is not done.
* Q_beta and g channels are not done. Nothing is wired.
