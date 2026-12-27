# Results (2026-12-19), against PREREGISTRATION.md

| test | prediction | result |
|---|---|---|
| T1 contact weight = singlet Wenzl weight `y₍₁,₁₎ = 1/[2]² = d₀/d_{1/2}²`; `τ(σ) = z₂ = s₀`, `τ(e) = 1/[2] = s₄`, `τ(e/[2]) = 1/[2]²`, label weights sum to 1 | holds as ring identities | **held** (Lean, generic commutative ring, no division) |
| T2a lead-10 reading `κ = 1/[2]²` for the N44 split | excluded for every `q > 1` | **held** (Lean `contact_split_excluded`): it forces `O ≥ 1`, so an octahedron would not lower the share |
| T2b class K at `q₀`: only `κ ≡ 1` inside the window | only `κ ≡ 1` | **failed**: 75 distinct ratios, 7 inside `(q₀⁻², q₀²) = (0.8117, 1.2321)`; besides `κ ≡ 1` (e.g. `y₍₁,₁₎/y₍₂,₁₎`) six non-trivial ones, three reciprocal pairs |

Method change from the preregistration: the preregistration said to evaluate at `q₀` with mpmath
(70 dps). The non-exact compute gate flags that, so the probe now works exactly. Each ratio is
classified on the whole range `q > 1` by the exact real roots of the two window inequalities, and
`q₀` enters only as the rational bracket `11099/10000 < q₀ < 11100/10000`; the probe asserts that no
crossing root lies in the bracket. The verdict did not change: the same 7 ratios are inside at `q₀`.
On `q > 1` as a whole: 5 ratios are always inside (`κ ≡ 1` and the four below marked yes),
36 always outside, 34 cross the boundary at an algebraic `q > 1`.

Inside the window at `q₀` (from `split-window.json`; decimals are the exact forms evaluated for display):

| κ | as traces | value at q₀ | inside for every q > 1? |
|---|---|---|---|
| `[2]²/[4] = q(q²+1)/(q⁴+1)` | `τ(e)/y₍₃₎` | 0.98395 | yes (Lean `second_trace_ratio_in_window`) |
| `[4]/[2]²` | `y₍₃₎/τ(e)` | 1.01632 | yes (reciprocal) |
| `q²[2]²/[4]` | `τ(σ)/y₍₃₎` | 1.21227 | yes (it is `q²κ₁`, and `κ₁ < 1` because `(q−1)(q³−1) > 0`) |
| `[4]/(q²[2]²)` | `y₍₃₎/τ(σ)` | 0.82490 | yes (reciprocal) |
| `[3](q²+1)/(q³[2]²)` | `y₍₂₎/τ(σ)` | 1.22852 | no: crosses at q ≈ 1.10915, just below q₀ |
| reciprocal | `τ(σ)/y₍₂₎` | 0.81398 | no (reciprocal) |

Nearest outside: `q⁻²` and `q²` themselves (the boundary, where one factor equals 1).

Reading: trace weights do not single out the split. The monotonicity window excludes the lead-10
contact reading but admits link-locality (`κ = 1`) and at least the two families `[2]²/[4]`,
`q²[2]²/[4]` (and reciprocals) for every `q > 1`. N44 stays a choice; this is evidence for the
independence direction of ranking lead 3, not a proof of it. No energy, AME value or error was used.

## T3 (preregistered addendum): can T and O both be trace weights?

| test | prediction | result |
|---|---|---|
| T3 admissible pairs `(T, O)` in K with `q·T·O ≡ 1` and `0 < T, O < 1` on `q > 1` | not exactly one pair (empty, or two or more) | **held: empty.** 32 of the 75 ratios lie in `(0, 1)` for every `q > 1`, and no pair of them satisfies `q·T·O = 1` (`cell-factor-pairs.json`) |

The emptiness is structural, not an accident of the class size. Under the bar involution
`q ↦ q⁻¹` every Wenzl weight `[m]/[2]ⁿ` is fixed and `τ(σ^{±1}) = q^{±2}/[2]` picks up `q^{∓4}`, so
every ratio `x` in K satisfies `x(q⁻¹) = q^{4k} x(q)` (grades `−8, −4, 0, 4, 8`, checked for all 75).
Barring `q·T·O = 1` then gives `q^{4m+2} = q^{4n}`, which fails for `q > 1`. Lean:
`cell_factors_force_odd_power` (ring form) and `cell_factors_not_bar_graded` (for `q > 1`), with
`barGraded_tau_cupcap` and `barGraded_tau_sigma` for the generators.

Reading: the factor `q` in the N44 normalisation has bar-grade 2, which no product of two bar-graded
trace weights supplies. Link-locality `T = O = q^{-1/2}` needs a half power for the same reason. So
the N44 cell factors are not trace weights of this class at all; if they come from a trace, it is a
trace that carries a half power of `q` (for example the Markov parameter of convention C, which the
owner retired, or a framing factor). This is scope (a) for the class and a proved invariant (scope
(b)) for every bar-graded class. Nothing is wired; no measured value is used.

Scope of T3. The class is ratios of traces of the basis elements with no scalar coefficients. A
trace with a Laurent coefficient, such as `τ(q·e) = q/[2]`, has bar-grade 2, and the grading argument
does not apply to it. N44's own balanced share `s₁₁ = q/[2]` (fixed by cell gluing) is exactly such
a trace. So the result says the cell factors are not ratios of coefficient-free trace weights; it
does not exclude traces of elements with odd powers of `q` as coefficients. That wider class is not
tested here.

## T4 (preregistered addendum): trace weights with a q-power coefficient

| test | prediction | result |
|---|---|---|
| T4 admissible pairs in `K′ = {q^k r : r ∈ K, |k| ≤ 2}` (291 elements) | more than one pair up to swapping, so no selection | **failed: exactly one pair up to swapping** (`coefficient-pairs.json`) |

The pair is `{[2]²/[4], [4]/(q[2]²)} = {q(q²+1)/(q⁴+1), (q⁴+1)/(q²(q²+1))}`, about `{0.984, 0.916}`
at `q₀`. In Turaev–Viro terms the first is `d_{1/2}²/d_{3/2}` and the second is
`d_{3/2}/(q d_{1/2}²)`. As traces: `q⁻²·τ(σ)/y₍₃₎` and `q·y₍₃₎/τ(σ)`. Lean:
`coefficient_pair_product` (`q·T·O = 1`) and `coefficient_pair_below_one` (both below 1 for every
`q > 1`). Equal factors stay impossible.

Robustness (NOT preregistered, run after the result): the same single pair, and no other, for up
to 5 and 6 strands and for `|k| ≤ 4` (`coefficient-pairs-n6-k4.json`: 1283 elements, 469 in `(0,1)`
on all `q > 1`).

What it does and does not settle. Inside this class the cell factors are forced up to one binary
choice: which factor is the tetrahedron's. The two orientations give the splits
`κ = (q⁴+1)²/(q³(q²+1)²)` or its reciprocal (about 0.932 or 1.073 at `q₀`). Link-locality `κ = 1`
is not among them. This is a selection within a class chosen in advance, not a derivation: why the
cell factors should be single trace weights of this form is not shown, and the orientation is still
a choice. No energy, AME value or error was used, and no spin was matched to a number.

## T5 (preregistered addendum): does `q → 1` orient the pair?

| test | prediction | result |
|---|---|---|
| T5 order of vanishing of `1 − T`, `1 − O` at `q = 1` | one factor second order, the other first order; the classical premise fails in both orientations | **held**: `1 − [2]²/[4] = (q−1)²(q²+q+1)/(q⁴+1)` (order 2), `1 − [4]/(q[2]²) = (q−1)(q+1)/(q²(q²+1))` (order 1) (`classical-limit.json`; Lean `pair_first_numerator`, `pair_second_numerator`) |

Reading: the limit does not decide the orientation. It says that under the T4 pair one cell type
does not lower the share at first order in `q − 1`, so a classical rule in which both cell types do
(dihedral-angle weights, for instance) is incompatible with the pair either way round. Whether that
is a defect of the class or a property of N44 is not settled here.

## Still open after T1–T5
1. Which factor is the tetrahedron's. Neither the window nor the classical limit decides it.
2. Why the cell factors should be single trace weights at all (the class of T3/T4 is an assumption).
3. The energy reading: why binding should be proportional to a trace weight.

## T6 (2026-12-27): bar invariance orients the pair, conditionally

Preregistered in Addendum T6 before computing. Prediction held.

- `[2]²/[4] = (q³+q)/(q⁴+1)` is fixed by `q ↦ q⁻¹`.
- `[4]/(q[2]²) = (q⁴+1)/(q⁴+q²)` is not: its bar image is `q²` times itself.
- Report only: no symmetric quantum 6j symbol with spins ≤ 3/2 (181 nonzero), nor its square,
  equals either member up to sign.
- Lean (`ContactWeightWenzlTrace.lean`, section BarOrientation, sorry-free): `tetraCandidate_bar`,
  `octaCandidate_bar_denom`, `octaCandidate_not_bar_invariant`.

Reading: Turaev–Viro local weights are bar-invariant (literature premise), so only `[2]²/[4]` can be
one. If the tetrahedron's factor is a Turaev–Viro weight, it is `[2]²/[4]`, and the other cell takes
`q⁻¹·[4]/[2]²`, a braiding-type factor. Open item 1 is now conditional on open item 2 rather than
open on its own. The factor is not a single 6j symbol, so how `[2]²/[4]` arises inside a state sum
is still to be shown.

## T7 (2026-12-27): S-matrix reading, preregistered (Addendum T7)
- P7a holds: [2]^2/[4] = S_{0,1/2}^2/(S_{00} S_{1/2,1/2}), so it is <unknot>^2/<Hopf> for spin 1/2, exactly.
- P7b holds: [4]/(q[2]^2) is q^-1 times the inverse ratio. q^-1 is not an integer power of the spin-1/2 twist q^{3/2} (in the q^{1/2} normalisation used here), so no single framing change produces it.
- Scope: an identification, not a derivation. Nothing here shows why N44's tetrahedron carries the inverse spin-1/2 linking factor. Witness: smatrix-reading.json.
