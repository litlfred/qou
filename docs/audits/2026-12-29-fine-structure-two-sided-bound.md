# Fine-structure response: a two-sided bound centred on the dressed one-loop value

Bean `qou-afb6`, parent `qou-afb0`. Builds on PR 21611
(`ChargedLoopBound.lean`, `ChargedLoopShift.lean`, `2026-12-29-fine-structure-remainder-bound.md`).
Result: **positive in structure, negative on usefulness at q₀ for the lower side.**

## Setting

One spinless charged strand on a finite lattice. Vacuum weight `exp W(A)`,
`W = Σ_i w_i cos ℓ_i(A)`, `w_i ≥ 0`; Gaussian photon `μ` with covariance `tC`, `t = 4πα`;
background shift `s·β_i`. `Z(s)` the vacuum, `cost(s) = log Z(0) − log Z(s)`, response
`P = cost''(0)`. PR 21611 proves `0 ≤ P ≤ X`, `X = Σ w_i β_i²`. The author's
Brascamp–Lieb lower side is too weak to use at q₀.

New quantity: the **dressed weights** `ρ_i = ⟨cos ℓ_i⟩_ν`, where `ν ∝ e^{W(A)} μ` is the full
measure, and the dressed one-loop value `X_ν = Σ w_i β_i² ρ_i`. `ρ_i` is an observed
(interacting) quantity, so the gap and the coupling are held fixed in it.

## What is proved in Lean

`QOU/Transcendental/StandardModel/ChargedLoopTwoSided.lean`, lean-direct exit 0 on v4.35.0,
no `sorry`, `#print axioms` gives only `propext, Classical.choice, Quot.sound`.

| Lean name | Statement |
|---|---|
| `log_integral_exp_ge` | Jensen: `⟨g⟩_f ≤ log ∫e^{f+g} − log ∫e^f` |
| `dressed_ceiling` | `cost(s) ≤ Σ w_i (1 − cos sβ_i) ρ_i`, under a measure-preserving reflection `ℓ ↦ −ℓ`. Gives `P ≤ X_ν ≤ X`. No sign condition on `w`, but `Σ|w_i|` must converge; for spin ½ at q₀ it does not (spin-½ thread, A₄* rate 6.61 > 5.17), so this does not settle spin ½ at q₀. |
| `screening_lower` | from the identity `Σ c a² = X + Σ c a G`, `c ≥ 0`: `X ≤ P + √(Σ c G²) √P` |
| `sqrt_lower` | `X ≤ P + r√P ⇒ X − r√X ≤ P` and `√P ≥ (√(r²+4X) − r)/2` |
| `bilin_shift` | the completing-the-square identity for a symmetric bilinear form, over a generic commutative ring |

## What is by hand (not yet in Lean)

1. **Exact identity.** By the Mecke formula for the Poisson loop soup (Mecke 1967; Le Jan 2011;
   Lawler–Werner), `P = E_c[a²] = X_ν + E_c[a G]`, with `c` the soup weights times
   `e^{−tQ(J)/2} ≥ 0` and `G(J) = −Σ_i w_i e^{−tQ_i/2} β_i sinh(t⟨J_i, C J⟩)`. Equivalently
   `P = X_ν − Var_ν(Σ w_iβ_i sin ℓ_i)`.
2. **The remainder bound.** Completing the square gives `E_c[cosh 2t y_i] = e^{2tQ_i} ρ_ν(2J_i)`,
   so by Minkowski `r ≤ R_ν = Σ_i |w_iβ_i| e^{tQ_i/2} √((ρ_ν(2J_i) − e^{−2tQ_i})/2)`.
3. **Ginibre's inequality** (Ginibre 1970) for the Gaussian measure: `ρ_i ≥ e^{−tQ_i/2}`,
   `Cov_ν(A) ≤ tC`. Used for the sanity checks, not in the bound.

## Two-sided bound

```
X_ν − R_ν √X_ν  ≤  P  ≤  X_ν
```

Both sides are built from dressed quantities; no measured number enters any statement.

## Check on the exact 3×3 grid

`computations/probes/fine_structure_bound/two_sided.py`: mpmath at 30 digits, flux grid
K = 16, sums over the box |J_k| ≤ 2 (the weight outside the box is printed, 2e-5 to 2e-4 of X,
and used as the tolerance). Output in `two-sided-output.txt`. All 20 cases pass. Selected rows:

| case | t | lower (R_ν) | P | X_ν | X |
|---|---|---|---|---|---|
| δ=4.2 one plaquette | 0.1 | 0.012601 | 0.012600 | 0.012618 | 0.013408 |
| δ=4.2 one plaquette | 2.0 | 0.004349 | 0.004352 | 0.004422 | 0.013408 |
| δ=4.2 uniform | 2.0 | 0.004493 | 0.004563 | 0.004640 | 0.015344 |
| δ=5.0 uniform | 2.0 | 0.001804 | 0.001815 | 0.001827 | 0.005631 |

So `X_ν` is within 1.6 % of `P` where the bare ceiling `X` is 3× too high, and the lower
side closes to 0.1–1.5 %.

## Scope at q₀ (honest negative)

`R_ν` carries `e^{tQ_i/2}`. On the grid it is harmless (short loops); at larger `t` it
already drives the lower bound to 0. At q₀ the relevant loops have `tQ_i` of order 2 and
length ~120 links, so this lower side is **not shown useful at q₀**. `X_ν` and `R_ν` at q₀
are interacting quantities and were not computed. The upper side `P ≤ X_ν` holds without
any such condition.

Observed but **not proved** (conjecture, recorded in the bean): `P ≥ X̂ − t⟨K̂, C K̂⟩` with
`X̂ = Σ w_iβ_i² e^{−tQ_i/2}`, `K̂ = Σ w_iβ_i e^{−tQ_i/2} J_i`; it held in every grid case and
has no `e^{+tQ/2}` factor. (`P ≤ X̂` fails slightly at large `t`.)

## Literature

- J. Ginibre, *General formulation of Griffiths' inequalities*, Comm. Math. Phys. 16 (1970) 310;
  graphical proof arXiv:2406.08944.
- J. Mecke, *Stationäre zufällige Maße auf lokalkompakten Abelschen Gruppen*, Z. Wahrsch. 9 (1967) 36.
- Y. Le Jan, *Markov paths, loops and fields*, LNM 2026 (2011); G. Lawler, W. Werner, *The Brownian loop soup* (2004).
- D. Brydges, J. Fröhlich, E. Seiler, *On the construction of quantized gauge fields*, Ann. Phys. 121 (1979).
- D. Brydges, J. Fröhlich, T. Spencer, *The random walk representation of classical spin systems*, CMP 83 (1982).
- F. Dyson (1952), W. Furry (1937), as cited in the remainder-bound note.
