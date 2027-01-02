# Three electromagnetic conjectures: readings and choices, not open statements (2027-01-02)

Blocks: `conj:photon-ir-zero-mode-bring`, `conj:em-coupling-bring-zero-mode`
(both `folio/meqou-empirics/predicted-spectra/`), `conj:alpha-em-two-loop-bloch-schwinger`
(`folio/meqou-empirics/observations/`). Beans `qou-u977`, `qou-rfj2`, `qou-3l2l`.
Lean: [`QOU/Electromagnetism/ZeroModeReadingFree.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/ZeroModeReadingFree.lean).

Research note only. No page, number or label changes here. No measured value enters any
statement or proof, nothing is fitted, and no reading is chosen by its miss.

## Verdict

| Block | Class | What the block would become |
|---|---|---|
| `conj:photon-ir-zero-mode-bring` | a reading, not a conjecture | a remark marked as a reading. The proved arithmetic is already `prop:hyperbolic-surface-harmonic-area-ratio`. The Lean here shows that the reading is not forced |
| `conj:em-coupling-bring-zero-mode` | a choice, not a conjecture. It reduces to the reading above plus premises that are already named | a definition: the leading order of Form B (`def:em-coupling-form-b-additive`), or a clause of it |
| `conj:alpha-em-two-loop-bloch-schwinger` | a choice. Its independence was already proved on main | a definition (Form C: the value of `c₂`, with the window `Tα ≤ 1`), plus a proposition for the proved facts (independence, existence and uniqueness in the window) |

The sibling thread's first reading holds for all three. No statement of the three can be proved
or refuted from what the paper defines. Each one adds an identification or a value.

## 1. `conj:photon-ir-zero-mode-bring`

**Current statement.** "Let `M_g` be a closed orientable genus-`g` hyperbolic surface of constant
curvature −1. The photon infrared zero-mode contribution to `1/α_EM` at zero external momentum is
the harmonic 1-form sector `H¹(M_g)` normalized by the surface area:
`δ(1/α_EM)_IR = dim H¹(M_g)/Area(M_g) = b₁/(4π(g−1)) = 2g/(4π(g−1))`. At `g = 4` this is
`2/(3π)`."

**Why this is a reading.** The paper defines no quantity `δ(1/α)_IR`. Its `α` is a normalised trace
(`prop:em-coupling-projection`), and that definition gives the tree term only. The right-hand side
is a classical computation, already proved as `prop:hyperbolic-surface-harmonic-area-ratio` (the
note of 2026-12-27 moved it there). So the statement has no truth value in the paper. It names a
correction. The 2026-12-18 triage of the sketch (bean `qou-skf0`) reached the same verdict.

**Lean: the reading is not forced** (`ZeroModeReadingFree.lean`, ring-first, `π` a ring element `p`,
a density `z` of count `n` over area `A` written as `z·A = n`):

| Theorem | Statement |
|---|---|
| `count_at_four`, `count_injective` | The closed surface has six canonical zero-mode counts: none (0), harmonic functions `b₀ = 1`, harmonic 1-forms `b₁ = 2g`, holomorphic differentials `g`, all degrees `2g+2`, and the supertrace `χ = 2−2g`. For `g ≥ 2` they are pairwise different. At `g = 4` they are `0, 1, 8, 4, 10, −6` |
| `density_existsUnique` | When the area is a unit, each reading has exactly one density |
| `densities_differ` | In characteristic 0, two different readings give two different densities |
| `euler_density_iff` | The supertrace density satisfies `2pz = −1` for every genus (McKean–Singer with Gauss–Bonnet): the genus drops out. So genus 4 enters `2/(3π)` only through the choice of the 1-form sector |
| `surface_product_agree` | The surface reading (`z·12p = 8`) and the 1-form reading on `Σ₄ × S¹` (`z·24p² = 9`) agree only if `16p = 9` |

**How the reading was reached.** It was reached by comparing with the target. The block's own
author note says that the `Σ₄ × S¹` reading gave `9/(24π²) ≈ 0.038`, "5.6× smaller than the
required 2/(3π)", and that this was replaced by the surface reading. `CarrierSurfaceZeroMode.lean`
says of the rule that extends it to the electroweak constant: "The rule was found with both
constants known." Under `calibration-and-fitting` this is selection against the target. The reading
can be defended as canonical: the kernel of the Hodge Laplacian on 1-forms is the Maxwell zero-mode
space of the surface, and dividing by the area gives a density. But the Lean shows that other
canonical readings exist and give other numbers. So it is a choice, and the page should say how it
was found.

**Would become:** `rem:photon-ir-zero-mode-bring`, marked as a reading. It would state the
identification, cite the proposition for the arithmetic, and cite `zero_mode_reading_free` for the
fact that it is a choice. The Lean could optionally become its own proposition.

## 2. `conj:em-coupling-bring-zero-mode`

**Current statement.** "Let `g = 4` denote the genus of Bring's surface … Assume that the zero-mode
density of Bring's surface enters `1/α_EM` additively alongside the tree term, and that the tree
coefficient of `T_{3,5}` is `[10]_q`. Then `1/α_EM = q·[9]_q·[10]_q + 2g/(4π(g−1)) + O(α) =
q[9]_q[10]_q + 2/(3π) + O(α)`."

**Reduction.** Given its two assumptions, the display holds by construction: the left side is
defined by the right side. What the block adds is the assumptions:

- (i) the additive postulate. This is the reading of §1.
- (ii) the `[10]_q` coefficient. This holds exactly for the character weights `(1, 0, −1)`
  (`t35_weighted_trace_eq_binomial_iff`, bean `qou-15sj`, closed), so it is a choice of weights.
- N76 (the pair `(9, 10)`), which is now named and proved free (`index_reading_free`).
- The numerator `q⁻¹`, which PR #22766 restates as an assumption.

**Lean: the additive constant is free.**

| Theorem | Statement |
|---|---|
| `constant_of_coupling`, `coupling_of_constant` | In `α(T + z) = 1`, over any commutative ring, the coupling determines the constant and the constant determines the coupling |
| `coupling_existsUnique` | Every constant `z` with `T + z` a unit has exactly one coupling. So nothing in the tree term fixes `z` |
| `zero_mode_reading_free` | In characteristic 0, two different zero-mode readings give two different couplings. Taking `none` as one of them shows that the additive term changes the tree coupling. So the term is added to the tree formula; it does not follow from it |

`bring_zero_mode_additive_form` on main takes `BringZeroModeBlochClass`, which has no instance and
is documented as expected false. It restates a class field and is not a proof of the block.

**Would become:** a definition, the leading order of Form B. `def:em-coupling-form-b-additive`
already writes `1/α = q[9][10] + b₁/Area + c₀α + c₁α²` and calls the additive assembly part of its
choice. So the cleanest outcome is to fold this block into that definition as its order-`α⁰`
statement, or to relabel it `def:em-coupling-bring-zero-mode` with a `uses` link to it. The sketch
`prf:em-coupling-bring-zero-mode-sketch` stops being a proof and goes to the Recycle Bin, or
becomes the explanation inside the definition. The `lean.ref` should move from
`bring_zero_mode_additive_form` to `zero_mode_reading_free`.

## 3. `conj:alpha-em-two-loop-bloch-schwinger`

**Current statement.** "At `q > 1` the electromagnetic coupling `α > 0` with `Tα ≤ 1`, where
`T = q[9]_q[10]_q + 2g/Area`, satisfies the two-loop Bring–Schwinger fixed-point equation
`1/α = q[9]_q[10]_q + 2g/Area + αH_q(1 − h²α) + c₂α²`, `c₂ = (q+q⁻¹)Δ_{B₃}(q)/(64π²)`, on the Bring
surface of genus `g = 4`, with `h = q − q⁻¹`, `H_q` the Habiro norm, and
`Δ_{B₃}(q) = ζ(3) − Li₃(q⁻²) ≥ 0` the weight-three Bloch defect."

**Already proved free on main.** `QOU.Archimedean.FormCTwoLoopIndependence.independent`
(real-variable, with the window) shows this: at every `q > 1`, the tree term, the zero mode, the
one-loop factor and `c ≥ 0` admit one solution that satisfies the conjecture and one that does not.
`formCInWindow_existsUnique` shows that the statement names one coupling. The 2026-12-25 audit
(`2026-12-25-alpha-em-premise-b-photon-mode-count.md`) shows that the four premises that would
derive `c₂` are definitions relative to the paper: A (the slot is a thermal free energy), B′ (the
carrier), C (the continuum plane). The fourth, D (`r = 1/4`), is the old Φ premise, the per-loop
period share, which the owner ruled unproved on 2026-07-19 and which is itself part of Form B's
choice. The 2026-12-31 audit leaves the Bring-surface period integral that would give `c₂` as a
hypothesis.

**Lean added: the ring-first core.**

| Theorem | Statement |
|---|---|
| `twoLoop_coeff_unique` | In `α(T + αH(1 − h²α) + cα²) = 1`, over any commutative ring, a unit coupling fixes `c` |
| `twoLoop_coeff_existsUnique` | Every unit coupling solves the relation for exactly one `c`. So without a value of `c` the relation does not constrain `α`. The whole content of the conjecture is the value `c = HΔ/(8π)` |

**Would become:** `def:alpha-em-two-loop-bloch-schwinger` (Form C), a choice of the value of `c₂`
with the window `Tα ≤ 1`, plus a proposition (for example `prop:two-loop-coefficient-free`) whose
Lean is `independent`, `formCInWindow_existsUnique` and the two theorems above. The Form B
definition's `uses` link would follow the label. Deriving `c₂` from a functional (the proposal of
2026-12-24) stays a programme in bean `qou-3l2l` / `qou-l4t2`, not an open statement of the paper.

## Selected choices and accuracy rows

- The `1/α` rows are already **Selected**, through N76 (`ACCURACY.md` line for "Fine-structure
  α⁻¹ (2-loop Bloch-B₃ Form C)"). None of the three relabellings changes a row label or a number.
- **New named choices.** Two choices the α rows rest on are not in the named-choice register:
  the zero-mode reading (harmonic 1-forms on Bring's surface, added to `1/α`) and the two-loop value
  `c₂`. The `[10]_q` character weights `(1, 0, −1)` are a third, unnamed premise, probably covered by
  N76's wording. They can be folded in as clauses of the Form B and Form C definitions, so the
  register count is unchanged (as N12 took a clause on 2027-01-01), or added as new register rows.

## Literature checked

- Held library (`library/`, 1117 entries), searched by directory name and `sections/` for heat
  kernel, McKean–Singer, Hodge, Gauss–Bonnet, Bring, Schwinger and spectral action:
  `the-period-matrix-of-bring-s-curve-*` (Bring's curve has genus 4 with 4 holomorphic differentials;
  this confirms the `holomorphic` count `g = 4`, and nothing in it is about `1/α`);
  `mcmullen-braids-hodge-2013` (Hodge theory for braids, not on point); `connes1999-trace-formula`,
  `bost-connes1995` (not on point). No held source identifies a zero-mode density of a surface with a
  correction to a gauge coupling.
- Classical facts used as integers, cited and not re-derived: Hodge's theorem
  (`dim ker Δ₁ = b₁ = 2g`; Warner, *Foundations of Differentiable Manifolds and Lie Groups*, Ch. 6);
  holomorphic differentials (`g`; Farkas–Kra 1992, already cited by the ratio proposition);
  Gauss–Bonnet (`Area = 4π(g−1)`; Ratcliffe Thm 3.5.5, Beardon, already cited); McKean–Singer
  (J. Diff. Geom. 1 (1967) 43–69): the supertrace of the heat kernel is `χ` for every `t`, which is
  the `euler` reading. These are cited from memory; they are not ingested.
- QED: in standard QED the infrared behaviour of the coupling comes from vacuum polarisation. No
  standard source adds a topological zero-mode density to `1/α`. The two-loop coefficient of
  standard QED is a Feynman-diagram coefficient, not a Bloch defect. So no literature supplies either
  identification, and both stay the paper's own choices.

## Checks

- Toolchain **Lean v4.35.0** (`~/.elan/toolchains/leanprover--lean4---v4.35.0`), lean-direct with
  `-DautoImplicit=false -DwarningAsError=true`: 0 errors, 0 warnings. Mathlib `56a0058` oleans and IR
  were restored from the `lake-cache/mathlib-v4-35-0` orphan branch, only for the import closure.
  Batteries, Aesop, Qq, Plausible, ProofWidgets, ImportGraph and LeanSearchClient were compiled
  lean-direct in dependency order. MathlibContrib is not used.
- `#print axioms`: `propext`, `Quot.sound`, and `Classical.choice` only through `IsUnit.unit`. No
  `sorry`, no new axiom, no `Matrix`, no `LinearMap`, no `classical`, no fractions (inverses are
  units).
- Registered in `QOU.lean`. The full QOU build was not run.
