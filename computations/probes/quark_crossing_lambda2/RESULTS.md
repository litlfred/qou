# Results: is the degenerate quark crossing the gl₅ Λ² braiding?

Ran after `PREREGISTRATION.md`, with no changes. Exact sympy arithmetic at `q = 2` and `q = 3/2`. Witness: `quark-crossing-lambda2.witness.json`.

| Test | Prediction | Result |
|---|---|---|
| T4 control: roots of `R_W ⊗ R_V` at `w = u = q` | `q², −1, q⁻²` | `q², −1, q⁻²` (`4, −1, 1/4`; `9/4, −1, 4/9`). Pass, so the convention is right |
| T1: roots of `B` on `Λ²5 ⊗ Λ²5`, pooled | three, `∝ q², −1, q⁻²` | three: **`q², −1, q⁻⁴`** (`4, −1, 1/16`; `9/4, −1, 16/81`) |
| T2: is `QQ = (W∧V) ⊗ (W∧V)` invariant under `B` | no | **no** in the generic sector `e1+e2+e4+e5` (dim S = 6, dim QQ = 4). It is invariant in the three degenerate sectors |
| T3: compression | diagnostic | not computed, because T2 already fails |

## Verdict

**The lead does not hold. The gap stays open. Scope (a).**

- The gl₅ `Λ²` braiding is cubic, as expected. Its third root is `q⁻⁴` (four crossings on the antisymmetric channel), whereas the Deligne crossing's third root is `q⁻²`. No overall scalar maps one set to the other unless `q² = 1` (Lean `QuarkCrossingVsLambdaTwo.no_rescaling`; lean-direct exit 0).
- The quark block is not a sub-object of `Λ²5 ⊗ Λ²5` under that braiding: it mixes with `(W∧W) ⊗ (V∧V)`.

So "N37 plus one Hecke parameter on `5`" does not explain the degenerate quark crossing. This rules out only that one mechanism. The question of why the crossing is cubic remains open.

## Addendum 1: all 70 weight sectors (all five strands)
Ran `all_sectors.py` after the addendum preregistration. Witness:
`quark-crossing-lambda2-all-sectors.witness.json`.
- Over all 70 sectors the pooled roots of `B` on `Λ²5 ⊗ Λ²5` are still exactly three: `q², −1, q⁻⁴`
  (`4, −1, 1/16` at `q = 2`; `9/4, −1, 16/81` at `q = 3/2`). `Λ²5 ⊗ Λ²5` is invariant in every sector.
- The quark block is nonzero in 18 sectors. It is not invariant in 3 of them: the fully generic
  sectors `e_i+e_j+e₄+e₅` with `i < j` in `{1,2,3}`. These are the three colour pairs, so the
  failure is the same for every colour choice, not an artefact of picking `e₁+e₂`.

The verdict is unchanged: the lead fails, scope (a).
