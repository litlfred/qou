# The EM exponent `a` is forced by the braid parameters (F8 and N30 are one choice), 2026-12-19

Owner, 2026-12-19 13:54Z: *"Dec 12-13 ruling doesn't mean don't derive."* / *"Close further"*.

## Literature
Jimbo 1986 (Hecke-normalised `gl(n)` R-matrix, diagonal factor `q^{Σ E_ii⊗E_ii}`). The freedom of the
hypercharge normalisation for a non-simple gauge group, fixed in the literature only by a simple-group
embedding (Georgi–Glashow 1974; Georgi–Quinn–Weinberg 1974, `sin²θ_W = 3/8`).

## Result (Lean, sorry-free: `QOU/StandardModel/EmExponentFromBraidParameters.lean`)
The 2026-12-13 audit left one premise: which trace form splits the Cartan factor. That premise is not
free. The braiding's diagonal factor is `q^C` with `C = Σ c_i E_ii ⊗ E_ii`, `q_b = q^{c_b}` per block.
An orthogonal splitting of `C` along `Q` needs the form whose canonical element is `C`,
`B = Σ x_i y_i / c_i`; the `Q⊗Q` coefficient is then exactly `1/B(Q,Q)`
(`charge_component_of_canonical`). So the form follows from the braid parameters.

On `5 = V ⊕ W*` with exponent 1 on `V` and `s` on `W*` (s = colour/weak exponent ratio, N30):

| statement | Lean |
|---|---|
| `a(3s+1) = 3s` | `a_of_ratio` |
| `s = 1` gives `a = 3/4` | `a_equal_parameters` |
| `3s(1−a) = a`: `a` fixes `s` | `ratio_of_a` |
| `a = 1` at no `s` | `a_ne_one` |

Examples: colour `q = t³`, weak `t^m`, `s = 3/m`. `m = 3` (equal parameters) gives `3/4`; `m = 1` gives
`s = 3`, `a = 9/10`.

## What this changes
F8 (the EM trace form) and N30 (the weak braid parameter) are one choice, not two. The owner's
2026-12-13 reading `a = 3/4` is the same statement as "the weak and colour strands are braided with the
same parameter". The value of `s` stays open (N30). Scope (a) on the derivation of `s`; nothing numeric
moves, no row reads `a`.

Caveat: this takes the EM factor to be the `Q`-line component of `C` in the `B`-orthogonal splitting, as
the 2026-12-13 audit does. It assumes each block uses its own Hecke-normalised Jimbo R-matrix.
