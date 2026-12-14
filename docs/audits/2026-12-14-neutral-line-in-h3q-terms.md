# Is the neutral line of V a statement about H₃(q)? (2026-12-14)

Thread "Choose an attack to close the open tables". Owner question 14:20Z: "I don't understand what you mean by leaving the photon unbroken? It's an element of H₃(q)." Owner 14:21Z: "Y" (preregister a test). Analysis only; no math PR without an owner card.

## Preregistration (written before the arguments are checked)

Scope (a): a failed claim constrains the route and excludes nothing.

### Literature first

- Jimbo 1986 (quantum Schur–Weyl duality for `U_q(gl_N)` and `H_n(q)`); the centre of `gl(V)` acts on `V^{⊗n}` by scalars and commutes with `H_n(q)`.
- Geng–Marshak 1989, Minahan–Ramond–Warner 1990: anomaly freedom fixes hypercharge ratios only.
- Corpus: `TwoPhotonExchange.lean` (N1 neutrality), `HyperchargeScaleNotAnomalyFixed.lean` (N42 as the least faithful ℤ/6 glue), `QuarkHyperchargeFromDeterminant.lean` (line charges on `V ⊕ W*`).

### The question

N12 (absorbing former N42) fixes the hypercharge scale by "a neutral line of V", stated through the SM picture of an unbroken photon at a doublet vacuum. The test: does the charge that N1 uses on words come from a charge on strand labels in which one of V's two labels is neutral? If yes, the premise is an H₃(q) statement. If no, it is not, and the register's wording borrows SM language.

### Claims

| # | Claim | Expected |
|---|---|---|
| T1 | N1's "neutral" is the exponent sum of a `B₃` word: among the eleven words of degree at most two, the neutral ones are `1` and the four words `σᵢ^±σⱼ^∓` (exponent sum 0); `exchange_forces_neutral` kills exactly the exponent-sum-1 terms `σ₀`, `σ₁` of the photon. | holds |
| T2 | The exponent sum is not a grading of `H₃(q)`: if `σ` is homogeneous of degree `d` in a `ℤ`- or `ℤ/n`-grading and `h = q − q⁻¹` is a non-zero-divisor, `σ² = hσ + 1` forces `d = 0`. So N1's neutrality is a property of braid words, not of elements of `H₃(q)`. | holds |
| T3 | No additive charge on strand labels induces the exponent sum: such a charge is constant along the action of `B₃` on a labelled triple of strands, while the exponent sum is not constant on `B₃`. | holds |
| T4 | Where the line charges do live (`gl(V)` acting on `V`, commuting with `H_n(q)` by Jimbo): write the charge on the two lines of `V` as `(a, b)` with `a − b = ±1` (`T₃ = ±1/2`). Then a line is neutral iff `ab = 0`, iff the charge on `V` is `±` a rank-one idempotent of `End(V)`. This is the scalar `y_V = (a + b)/2` of the centre of `gl(V)`, which `H_n(q)` cannot see. | holds |

### What each outcome means

- T1 to T4 hold: the neutral line has no counterpart in `H₃(q)`. N1's charge is a crossing charge on words (it is `T₃` up to normalisation); the neutral line is a choice of the central scalar of `gl(V)`, invisible to `H_n(q)` by Schur–Weyl. Its only corpus-internal form is `HyperchargeScaleNotAnomalyFixed.neutral_iff_least` (least faithful ℤ/6 glue), which is about the global form of the gauge group, not about `H₃(q)`. The register's N12 wording should then say so, on an owner card.
- T2 fails: there is a grading of `H₃(q)` that carries charge; report it, and the premise may move inside `H₃(q)`.
- T3 fails: report the label charge that induces the exponent sum.

No measured value enters.

## Results

(Filled in after the arguments are checked.)
