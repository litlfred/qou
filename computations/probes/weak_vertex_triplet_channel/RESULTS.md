# Results: weak vertex on the triplet channel

## Lean (sorry-free)
`QOU/Nuclear/WeakVertexOnTripletChannel.lean`, generic `CommRing` algebra, division-free,
lean-direct exit 0 with `-DautoImplicit=false -s 65536`; axioms propext, Classical.choice,
Quot.sound only.
- `sigma_mul_sym`: the Hecke relation makes `σ + qi` (unnormalised symmetriser, the triplet / W
  channel) a `q`-eigenvector of `σ`; `sigma_mul_antisym`: `σ − q` is the `−qi` (singlet) one.
- `sigmaInv_on_eigen`: on a `q`-eigenvector, `σ⁻¹` acts by `qi` (needs only `σ⁻¹σ = 1`).
- `one_vertex_ratio`: for any linear functional and any surrounding words,
  `2q·τ(X ⋈ P Y) = (q+qi)·τ(X σ P Y)` when `σP = qP`, with `2⋈ = σ + σ⁻¹`. Ratio exactly `1/(1+o)`.
- `one_vertex_ratio_singlet`: on the singlet channel the ratio is `(q+qi)/(2qi)`, the left twin.
- `twoVertexOneSided_of_triplet`: two such vertices give an instance of `TwoVertexOneSided`
  (Q_total = averaged, Q_scored = chiral). No instance is asserted for the actual Q_β cell.

So the class `OneSidedVertexNormalised 2` follows from two named premises: (i) the scored value
evaluates each of the two weak vertices as the chiral crossing on the triplet channel, and (ii)
the physical vertex is the averaged interface. Neither premise is derived here.

Direction note: the class equation `Q_total·(2q)^k = Q_scored·(q+qi)^k` means
`Q_total = Q_scored·(avg/q)^k`, so the scored side carries the chiral weight `q` and the total
the average. The docstring of `OneSidedVertexNormalisation.lean` words it the other way round
("the scored Q carries the symmetric average"); the equation and the 12-06 audit rule
("a handed vertex contributes avg/W_R") agree with the reading here. Docstring not edited.

## Probe (preregistered, exact sympy, no data)
Calibration (Addendum 1): the weight-split functional reproduces `ε_flavour(V³)` exactly (ratio 1).
The plain Markov trace does not (first run stopped as the rule says).

Replacing letters of `V³ = (σ₀σ₁⁻¹)³` by the averaged interface, ratio to `ε` at the proton q₀:

| replaced | ratio | target |
|---|---|---|
| one positive letter (any of 3) | 0.97682 | 1/(1+o) = 0.90583 |
| two positive letters (any pair) | 0.95246 | (1+o)⁻² = 0.82053 |
| one negative letter | 1.04702 | diagnostic |
| two negative letters | 1.09440 | diagnostic |

Verdict: **NOT REALISED.** No exact match; the ratios are rational functions in `q` with the
palindromic `P(q)` in the denominator, not `(1+o)^-k`. Inside the trace a letter of the word is
not on a single eigenline, so averaging it mixes the triplet and singlet channels. Scope (a):
the factor `(1+o)⁻²`, if it is right, is not carried by letters of the scored nucleon word. Its
source, if any, is a vertex outside that word (the reading left open: the lepton-current vertex,
and the W itself, which do sit on the triplet channel by `sigma_mul_sym`).
