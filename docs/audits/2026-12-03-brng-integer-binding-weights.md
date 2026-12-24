# Why the classical binding count is an integer, and the mass weights give none (qou-brng ii)

Date 2026-12-03. Bean `qou-brng`, residual (ii), in the form the owner selected on
2026-11-20 (option B, provenance): why does the mass multiplier `lw` come from the Wedderburn
spectrum while the binding multiplier is a topological count?

Preregistration (written before the probe ran):
`/mnt/project-files/brng-integer-binding/preregistration.md`, reproduced in §5.

## 1. Result

Both multipliers are weightings of one Wedderburn sum `∑_λ y_λ χ_λ` on `Sₙ`. They differ in
the weights, and the weights decide whether a log count exists.

| | binding (ruled log law) | mass (`lw`) |
|---|---|---|
| weights `y_λ` at `q = 1` | `s_λ(1²)` (Schur–Weyl for `GL₂`; zero on three-row `λ`) | `1` for every `λ` |
| value at `π` | `2^{c(π)}`, `c` = closure components | number of square roots of `π` |
| functional applied | `log` of a ratio | linear, at the identity |
| classical number | `ln 2 ×` component merges | `I(4)/4 = 10/4` |

Three facts, all with no empirical input:

1. **The integer is forced by the weights (H1, probe; Frobenius formula).** For `n = 2..7`,
   `∑_λ s_λ(1^t) χ_λ(μ) = t^{ℓ(μ)}` as polynomials in `t`, and the character table is
   invertible. So `s_λ(1^t)` are the only block weights that make the trace proportional to
   `t^{c(π)}`. With them, `log(tr_free/tr_atom) = (c_free − c_atom) log t`
   (`logRatio_pow`). Convention D at `q = 1` is `z = 1/2`, i.e. `t = 2`, which gives the
   `ln 2` per merge of `ClassicalLogBindingCycleCount`. At `t = 2` the weights vanish exactly
   on partitions with three or more rows (H1b), which is the convention-D truncation.
2. **The mass weights admit no log count, for any `t` and any invariant (H2, Lean).**
   With unit weights the sum is the Gelfand character, `#{σ : σ² = π}`. No permutation
   squares to a transposition, because `sign(σ²) = 1` (`no_square_root_of_swap`). So the
   character is zero on a single bond transposition (`sqrtCount_swap_eq_zero`), and it is not
   `A · t^{c(π)}` with `A, t ≠ 0` for any function `c` on permutations
   (`sqrtCount_not_exponential`). The only natural reading is linear at the identity, which
   is the involution number `I(4) = 10` (`InvolutionNumbers`), and its `q`-deformation is
   `∑ dim_q`.
3. **The integer is a `q² = 1` phenomenon (H3, Lean).** On the weight deformation
   `K = diag(1, q²)` (`WeightedPermutationCharacter`: one factor `1 + x^ℓ` per orbit of size
   `ℓ`, `x = q²`), merging two orbits of sizes `a, b` multiplies the trace by
   `r(a,b) = (1 + x^{a+b}) / ((1 + x^a)(1 + x^b))`. At `x = 1` this is `1/2` for every
   `(a, b)` (`mergeFactor_one`). Otherwise it depends on the sizes:
   `r(1,1) = r(1,2) ⟺ x (x − 1)² = 0 ⟺ x ∈ {0, 1}` (`mergeFactor_11_eq_12_iff'`). So a merge
   has no fixed cost once `q² ≠ 1`, and the log binding stops being a count.

## 2. What this does to residual (ii)

The 2026-11-20 restatement asked why the mass multiplier is representation-theoretic while
the binding multiplier is topological. The answer here is partial and is about the weights.
The binding weights are the Schur–Weyl weights of a permutation module, which is why their
character is `t^{components}` and its log is a count. The mass weights are the unit weights of
the Gelfand model, whose character is not exponential in any invariant. That is why `lw` can
only be read as a dimension sum.

**Still open:** why the mass channel uses unit weights at all. That is how
`m = m_e Vol lw / ħ_q²` is defined, and nothing on main derives it. Also untouched: the Hecke
braiding deformation (only the weight deformation is treated), the `ħ_q²` saturation value in
the bean's title (numerology-suspect), and every number at `q₀`. The bean stays open.

## 3. Artifacts

- Lean: `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BindingIntegerWeights.lean`
  (7 theorems, imports Mathlib only). Verification is recorded in the PR.
- Probe: `computations/probes/brng_integer_binding/brng_integer_binding_probe.py`, 7/7, exact
  sympy, output in `brng_integer_binding_probe.out.txt`. H1 uniqueness is probe-checked and
  cited (Macdonald 1995, Ch. I §7), not re-proved in Lean (Mathlib has no `Sₙ` irreducible
  characters).

## 4. Outcomes against the preregistration

| hypothesis | prediction | outcome |
|---|---|---|
| H1 | only `s_λ(1^t)` weights give `t^{c}` | held, `n = 2..7` (probe) |
| H2 | unit weights vanish on a transposition, so no `t` works | held, proved for every `n` (Lean, by sign) |
| H3 | `r(1,1) = r(1,2) ⟺ x(x−1)² = 0` | held (Lean, generic field) |

No hypothesis failed.

## 5. Preregistration (verbatim copy)

See `/mnt/project-files/brng-integer-binding/preregistration.md`.
# Preregistration: why the binding count is an integer (qou-brng residual ii)

Written 2026-12-03 before any new computation. Bean `qou-brng`, residual (ii), as restated
by the owner on 2026-11-20 (option B, "provenance"): why does the mass multiplier `lw` come
from the Wedderburn spectrum (a q-dimension sum) while the binding multiplier is a
topological count?

## Already on main (not redone)

- `ClassicalLogBindingCycleCount.lean`: at q = 1, B = E0 ln2 (c_free − c_atom). Classical
  log binding is ln2 times a component-merge count.
- `TensorTraceCharacter`, `OrbitQuotientCount`: the trace of σ on (C^t)^{⊗n} is t^{c(σ)}.
- `WeightedPermutationCharacter`: with K = diag(1, q²) the trace is ∏_orbits (1 + q^{2|O|}).
  Weight deformation only, not the Hecke braiding.
- `LinkingWeightWedderburn`, `InvolutionNumbers`: lw = (1/4) Σ_{λ⊢4} dim_q V_λ, and
  Σ_λ f^λ = number of involutions (10 at n = 4).

## Hypotheses (each can fail)

H1. Uniqueness. A class function f = Σ_λ y_λ χ_λ on S_n has f(π) = a·t^{c(π)} for all π
    exactly when y_λ ∝ s_λ(1^t) (Frobenius: p_μ(1^t) = t^{ℓ(μ)}). Convention D at q = 1 is
    z = 1/2, i.e. t = 2. So "integer merges × ln(1/z)" is forced by the binding block weights
    being Schur–Weyl weights. Check: exact sympy, n = 2..6, both directions.
    Fails if some other weight vector is also exponential in c(π).

H2. The mass weights are not of that kind. lw uses unit weights y_λ = 1 (the Gelfand
    character Σ_λ χ_λ, whose value at π counts square roots of π). Prediction: it vanishes on
    a single transposition in S_4, so no log-count exists for it, for any t.
    Fails if Σ_λ χ_λ is exponential in c(π) for some t.

H3. Away from q = 1 the integer is lost, already on the weight deformation. The per-merge
    factor r(a,b) = (1+x^{a+b}) / ((1+x^a)(1+x^b)), x = q², is independent of the orbit sizes
    (a,b) only if x(x−1)² = 0. Prediction: r(1,1) = r(1,2) iff x(x − 1)² = 0 over any field
    where the denominators are nonzero.

## What would count as a negative

If H1 fails, integrality is not explained by the block weights. If H2 fails, the asymmetry is
not in the weights. If H3 fails, integrality would survive deformation. Each is reported as
measured.

## What this will NOT claim

It does not derive why the mass channel uses unit (Gelfand) weights; that is a modelling
choice in `m = m_e Vol lw / ħ_q²`, and stays open. It does not touch the Hecke braiding
deformation, the ħ_q² saturation value (numerology-suspect), or any number at q0. No
empirical input anywhere.

## Artifacts planned

- Probe `computations/probes/brng_integer_binding/` (sympy exact; H1, H2, H3).
- Lean, generic field, sorry-free: H3 (`r(1,1) = r(1,2) ↔ x(x−1)² = 0`), H2 at n = 4 by
  `decide` (no square root of a transposition), and the t^{c} → integer-log statement for
  general t.
