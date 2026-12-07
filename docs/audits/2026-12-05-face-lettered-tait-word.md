# Face-lettered Tait word and the edge-share exponent (A <= 8)

Scope (a). Preregistered first: `computations/probes/edge_share_triangle_count/PREREGISTRATION_FACE_WORD.md` (committed before any trace). Probe `face_word_probe.py`, witness `face-word.witness.json`. mpf only (30 dps). Nothing wired.

## Literature first
Corpus only (corpus-search CLI unavailable): nuclear operator dictionary, Potts star-triangle audit, PR 12245 (no per-face letters exist in the corpus word), PR 12242 (exponent n_t/n_e assumed, not derived). Disclosed limitation.

## What was built
Temperley-Lieb TL_A(delta), delta = q + 1/q, sigma = q - e (Hecke relation holds), Markov trace tau(diagram) = delta^(loops - A), so tau(sigma) = z_D (checked: error 1.2e-31). One-crossing bridging letter C(i,k) = conjugate of sigma_i. Word W_e: one letter per edge; W_ef: the same plus one letter per triangle bridging its outer vertices, so crossings = n_e + n_t by construction. The letter shape and order are declared design choices, not derived.

## Result
| A | n_e | n_t | R fwd | R rev | c1 = (n_e+n_t)/n_e | rho fwd = t_ef/t_e | z_D^n_t |
|---|---|---|---|---|---|---|---|
| 3 | 3 | 1 | -0.65 | -0.38 | 1.33 | 1.84 | 0.613 |
| 4 | 6 | 4 | 0.52 | 0.28 | 1.67 | 1.41 | 0.141 |
| 5 | 8 | 5 | 0.19 | 0.12 | 1.63 | 3.00 | 0.0863 |
| 6 | 11 | 8 | 0.44 | 0.27 | 1.73 | 2.46 | 0.0199 |
| 7 | 14 | 10 | 0.22 | 0.27 | 1.71 | 2.74 | 0.00745 |
| 8 | 18 | 14 | 0.068 | 0.13 | 1.78 | 5.51 | 0.00105 |

R = ln|t_ef| / ln|t_e|. P1 held. P2, P3, P4 all held (as predicted):
- R is nowhere near the letter-count ratio c1 (R is below 0.55 for A >= 4, c1 about 1.7). Adding the face letters raises the trace (rho > 1 at every A), where a Markov step per face would lower it by z_D each.
- The result changes by more than 10% under reversing the letter order at A = 3..8 (R fwd vs rev differ by 40 to 100%), so no exponent can be read off this construction as canonical.

## Meaning
One Markov step per face does not come out of this word. The reason is visible in the construction: the Markov property tau(x sigma) = z tau(x) holds for a letter on a fresh strand, and these letters share strands, so a per-letter factor z_D never appears. Scope (a): this excludes only this letter choice (conjugated single crossing bridging outer vertices, edge order by larger endpoint), not every face-lettered word. An honest next construction would take the face letter from the Y-Delta move of the star-triangle audit, where a triangle becomes a star with a fresh vertex (a fresh strand), which is where the Markov step could act; not built here.
