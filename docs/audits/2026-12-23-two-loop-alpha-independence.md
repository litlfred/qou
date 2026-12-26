# The two-loop form of 1/α: what is proved, what is independent, what is missing (2026-12-23, extended 2026-12-24)

Conjecture: `conj:alpha-em-two-loop-bloch-schwinger`. Beans `qou-3l2l`, `qou-l4t2`, `qou-amvo`.
No measured value enters any statement or proof.

## What is given and what is assumed (2026-12-24, corrected the same day; read this first)

An earlier version of this section measured the formula against the three definitions of a quantum universe only. The
paper has more inputs: its named choices, its three calibrations and the owner's rulings. They count as given. This is
the corrected list.

| Item | Status against the paper |
|---|---|
| The value of `q` | **Given**: the second calibration fixes it. The three definitions alone leave it open (Lean, thread on the Coulomb potential and α, not merged) |
| Tree term `q[9][10]` | **Given** by `prop:em-coupling-projection`, where α is defined as a normalised trace. `conj:em-coupling-bring-zero-mode` still lists the coefficient `[10]` as an assumption |
| Zero mode `2/(3π)` | **Conjectured.** The ratio `b₁/Area` is proved. That it is added to `1/α` is an assumption the paper states |
| One-loop factor `[2]/(8π)` | **Assumed**, as the paper says |
| Its correction `h²` | The form is a hypothesis of `prop:em-coupling-fixed-point`. Within it, `h²` rather than `(1 − q⁻¹)²` is what the paper uses; the 2026-12-18 and 2026-12-19 rulings do the same for the electroweak law |
| Two-loop term | **Conjectured**; row F7 of the table of free factors, status Open |
| The connection | **Given**: the twisted Dirac operator from the frame coaction (ruling of 2026-12-21, for the bound electron; applied to the chain on 2026-12-24) |
| An action for the photon field | **Listed, conditional.** Row 1 of the Standard-Model table (`intro-sm-26-parameters`) is the abelian term `−¼ B²` in four dimensions, with canonical normalisation, status conditional. N64 takes the actions of rows 2, 3 and 33 as long-wavelength effective actions of the lattice; it does not name row 1. The term is not produced by the canonical action, which has no term quadratic in the curvature (`prop:qou-canonical-action`) |
| The strength of row 1 | Rows 16–20 carry it as `g₁`, with one parameter, `α`, taken from the fixed-point equation for `1/α`. So row 1 gives no value of `α` of its own |
| The Coulomb term between charges | **Given by ruling** (2026-11-22): the quark-charge term `S = QPair · hol` enters the Lagrangian as `−α S` and the energy as `+α S`, with `α = q⁻¹/([9][10])`. The form and the strength are ruled, not derived. A second ruling of that day says the charge coupling is to come from the paper's `α` and must not be fitted |

So no rule is missing that gives the interaction of charges or its strength: the ruling gives both, with the tree value of `α`.
What is missing is

* a derivation of the ruled term, and its dependence on distance;
* a derivation of the corrections to the tree value: the zero mode, the one-loop factor and the two-loop term. The ruling uses
  the tree value and does not mention them.

**Three assumptions of this note do not match the paper.**

1. **The carrier (premise B).** This note puts the photon field on a plane and the Reeb direction, three directions in all. The paper
   does neither of the things that would support this. For the lattice it chooses the four-dimensional `A₄*` (N64), where a massless
   gauge field has two transverse modes; row 1 is four-dimensional too. For the zero mode it uses the surface alone, and
   `photon-ir-zero-mode-bring-mechanism` rejects the product with a circle.
2. **The continuum (premise C).** N64 says there is no limit of zero spacing, and gives the continuum action an error of order
   `(a/ξ)²`. The exact `Li₃` needs the continuum plane. So at best the conjecture's `Δ` is a long-wavelength value.
3. **The photon.** In the paper a photon is the conjugacy class of `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` on three strands. The gauge
   field and the amplitude used here are other objects, and no statement links them to it.

The theorems of this note stay true: they say what follows from these assumptions. What changes is that items 7 and 8 of the summary, and
the mode count, do not support the two-loop conjecture as a statement of this paper.

**Two passages of the paper disagree.** `photon-ir-zero-mode-bring-mechanism` speaks of the Maxwell sector of the categorical Lagrangian;
`prop:qou-canonical-action` says that no such term occurs in it. This note does not change either.

**Matched, not derived.** In the section on the first coupling, `u` was matched to the known factor `[2]/(8π)`. That was a
search for a term that gives a known number. It stays only as a record, and nothing should be built on it.

## Summary

The conjecture is **not proved and not refuted**. Write, for `q > 1`,

`1/α = T + α H (1 − h² α) + c α²`, with `T = q[9][10] + 2/(3π)`, `H = [2]/(8π)`, `h = q − q⁻¹`.

The conjecture says `c = H Δ/(8π)`, where `Δ = ζ(3) − Li₃(q⁻²)`. Its rival (Form B) says `c = 0`.

1. **Independence.** For every `q > 1` and every `c ≥ 0` the equation has exactly one solution with
   `0 < α` and `T α ≤ 1`, and different `c` give different `α`. So the tree term, the zero mode, the
   one-loop factor and `c ≥ 0` do not decide `c`: at each `q` there is a solution that satisfies the
   conjecture and one that does not. This is independence from *these* statements. The quantum-universe axioms do not
   mention `α`. The paper's definition of `α` as a trace gives the tree term only, so it does not fix `c` either.
2. **The statement needs one more condition.** With `α > 0` alone it does not name one number. When
   `π < 48 h` (this holds for every `q ≥ 1.04`) there is a second positive solution, with `T α > 1`.
   The condition `T α ≤ 1` is now part of the conjecture (owner card, 2026-12-23). The solution then exists and is unique for every `q > 1`
   (before: existence only, for `q ≤ 2`).
3. **The two-loop term breaks the q ↔ q⁻¹ symmetry of the one-loop term.** `[2](1 − h² α)` is a
   Laurent polynomial invariant under `q ↦ q⁻¹`. Neither `Δ` nor `c` agrees near `q = 1`, `q > 1`, with
   any function of `log q` that is even and differentiable at `0`. An invariant extension exists only with a corner at
   `q = 1`, that is, in `|log q|`.
4. **What restores the symmetry.** For `0 < ħ = log q < π`, `Δ = (π²/3)ħ − (2/3)ħ³ + E(ħ)` with `E`
   even and differentiable at `0`. The odd bracket is the polynomial that backup B1 of the
   2026-12-13 audit (the genus-zero Chern–Simons free energy) subtracts, so `E` is B1.
5. **Exactly one Bose mode.** A thermal line with log-trace weights `cₙ` gives `Σ cₙ(1 − q^{−2n})/n³`.
   One Bose mode gives `Δ`. The quantum plane gives `2Δ`, and one Fermi mode gives less than `Δ`; for
   `q > 1` both contradict the conjecture.
6. **The mode content is forced (2026-12-24).** At any one `q > 1`, a line with `b` Bose and `f` Fermi
   modes has slot `b Δ(q) + f (Δ(q) − Δ(q²)/4)`. This equals `Δ(q)` only for `b = 1`, `f = 0`.
   *Why:* `0 < Δ(q²) < 2 Δ(q)`, so a Fermi mode counts more than a half and less than a whole.
7. **A gauge field on the contact space has one mode (2026-12-24).** The line lives on a plane and the
   Reeb direction, three directions in all. The Lorenz condition removes one and gauge removes one, so
   a massless gauge field keeps `3 − 2 = 1`. If it is Bose, its slot is `Δ` exactly.
8. **The second factor `1/(8π)` is a count of plane modes times `1/4` (2026-12-24).** Let `F` be the
   change of the free energy per unit area of that Bose mode, with the usual count `d²k/(2π)²`, when
   the weight `q⁻²` per quantum is removed. Then `F = Δ/(2π)` and `c = (H/4) F`. Outside `H` no further `π` is needed.

## What exactly is missing

To derive `c = H Δ/(8π)` one now needs these four statements. None follows from the statements listed in
item 1.

| Missing statement | Status |
|---|---|
| **A. Slot.** The α² term is a thermal free energy at all, in the form `c = r H F` | premise. The equation for `α` is not yet derived from a functional. A proposal for one is below; it turns A into a condition on one coupling |
| **B. Carrier.** The field is a Bose gauge field on the three-dimensional contact space | premise. It replaces three earlier ones: one mode, Bose statistics in place of the quantum plane, one species. It does not match the paper (see the first section) |
| **C. Continuum.** The plane of momenta is the continuum plane | premise. On a lattice the sum is not `Li₃` at any fixed spacing, and N64 keeps the spacing |
| **D. The number `r = 1/4`.** | premise. It is `1/g` for genus `g = 4` when the 8 is read as `b₁ = 2g` |

What B replaces, and why:

- *One mode.* This was a separate premise on 2026-12-23. It now follows from B by item 7.
- *One species.* The naive first-order lattice symbol has four zeros on the plane, hence four species.
  The Laplacian, which is the symbol of a Bose field, has one zero (`laplacian_one_zero`,
  `naive_four_zeros`). So a Bose field needs no Wilson term.
- *Statistics.* `BoseFromQSymmetric` takes the quantum plane, which has two modes and gives `2Δ`. That
  route is excluded. The q-symmetric algebra of the rank-one transverse line is a polynomial ring in
  one variable, which is one Bose mode (`bose_mode`). The sign of the braiding on that line is not
  derived: it is part of B.

**B is in tension with the Lamb shift.** The Lamb inputs take the photon as a massless gauge field in
`3 + 1` dimensions, with two polarisations. That is a modelling choice there, as B is here, so two choices
clash and not two theorems. The Lamb constants use `d = 3` and cannot simply move to a plane. There a thermal sum runs over three momentum
directions and has order `Li₄`, not `Li₃`. Two polarisations over plane momenta would give `2Δ`, which
item 6 excludes. That is also what dimensional reduction gives: a gauge field in three dimensions plus a
scalar. So the line of the two-loop term is not the photon of the Lamb shift taken over unchanged. Either
something removes the component normal to the contact space, or the line is another field. Neither is
derived.

The photon polarization of PR #18640 (the pair of eigenlines of the photon element on the two-dimensional
block) does not decide this: it has no momentum and no space dimension, so it counts no transverse modes.

Items 3 and 4 give a choice to the owner. The 2026-12-18 electroweak ruling chose `h²` over `(1 − q⁻¹)²`
because the law is invariant under `q ↦ q⁻¹`. If the same requirement, with smoothness at `q = 1`, is
put on the two-loop term, the conjecture's `c` fails it and the odd polynomial must be subtracted. The thermal
line gives no such polynomial, so the two principles disagree. The tree term `q[9][10]` is not
invariant either, so the symmetry is not a property of the whole equation, and items 3 and 4 do not
refute the conjecture.

The two-loop term is not read here as the exchange of a virtual photon (ruling of 2026-11-16). The
line is a thermal line; which physical object carries it is missing statement B.

## A definition of `α` with a computable second order (proposal, 2026-12-24)

**Status: proposal. It is not in the paper, and it does not prove the conjecture.** It addresses the
status line of premise A: until now there was no functional whose second order could be compared with `F`.

The paper already defines `α` as a normalised trace, which gives the tree term only. This is a second definition, and its
agreement with the first at tree level is put in by hand, through `T`.

**Definition.** Let `A` be the amplitude of the photon's zero mode, with `N` real components and weight
`e^{−S(A)}`, where

`S(A) = ½ T |A|² + ¼ u |A|⁴ + ⅙ v |A|⁶ + …`.

Set `α = ⟨|A|²⟩ / N`, the variance of one component. So `1/α` is the inverse of the full two-point function,
and `T` is its value without interaction.

**What it gives.** Integration by parts gives a recursion for the moments, and from it

`1/α = T + (N+2) u α + (N+2)(N+4) v α² − 2 (N+2) u² α³ + …`.

1. **The additive form is a theorem.** The Dyson-chain audit of 2026-11-29 had it as two premises (P1, P2).
   Given the definition, it follows, and the series `α` determines the first two coefficients.
2. **The conjecture becomes two equations**, up to third order:
   `(N+2) u = H` and `(N+2)(N+4) v = c − h² H = H (Δ/(8π) − h²)`.
   The one-loop correction `−h² H` and the two-loop term `c` enter at the same order, so only their sum has a
   meaning here. Form B (`c = 0`) is the case `(N+2)(N+4) v = −h² H`.
3. **The window follows.** For one real mode with `T > 0` and `u, v ≥ 0`, `0 < α` and `T α ≤ 1` are proved. On 2026-12-23 the
   window had to be added to the conjecture by hand.

**What it does not give.**

1. **The values of `u` and `v`.** They are now the open question. Nothing in the braid model fixes them yet.
2. **Convergence at the relevant sign.** `v < 0` as soon as `π < 48 h` (`formCCoeff_lt`), so for every
   `q ≥ 1.04` the action cut at `|A|⁶` has no finite integral. For Form B this happens at every `q > 1`. A positive
   vertex of higher order is then needed, and the proof of the window in item 3 above does not apply. The same
   condition `π < 48 h` produces the second positive root of the cubic.
3. **An exact cubic.** The next term is `−2 (N+2) u² α³ = −2 H² α³/(N+2)` if there is no `|A|⁸` vertex. The conjecture has
   no such term. So under this definition the conjecture is a second-order truncation, or an `|A|⁸` vertex
   cancels the term.
4. **The number `N`.** The harmonic 1-forms on Bring's surface would give `N = b₁ = 8`, with factors `10` and `120`.
   This is a choice, not a result.
5. **The integral itself.** The expansion is proved for formal power series. That it is asymptotic to the
   integral is not proved.

**A route that fails** (by hand, not in Lean). Suppose `A` acts only by shifting the thermal weight,
`Li₃(q⁻²) → Li₃(q⁻² e^{εA})`. Its Taylor coefficients in `A` are `Li₂, Li₁, Li₀, Li₋₁, …`. The coefficient of `A⁴` is a multiple of
`Li₋₁(q⁻²) = 1/h²`, and that of `A⁶` a multiple of `Li₋₃(q⁻²) = (h² + 6)/h⁴`. Both are rational in `q`, and
neither contains a term `Δ`. So `Δ` must multiply the vertex through something that scales the area or the
number of modes of the plane, not through a shift of the weight.

### The first coupling: matched to a known factor, not derived (2026-12-24; record only)

The first condition is `(N+2) u = H = [2]/(8π)`. It is **not derived**. What was tested:

1. **The factor 8 can come from the definition.** Take `N = b₁ = 8`, one component for each harmonic one-form. Then
   `(N+2) u = H` says `N (N+2) u = [2]/π`, with no mode count left (`total_coupling_iff`). *Why:* `α` is an average over
   the `N` components, and the average carries the `1/N`. For any quartic vertex `V₄`, the mean first-order coefficient is
   `Δ²V₄/(2N)`, with `Δ` the Laplacian in the amplitudes (by hand, not in Lean). So the condition reads
   `Δ²V₄ = 2 [2]/π`: a statement about the whole vertex, not about one mode. The July audits found `1/b₁` as a
   count but no reason to divide by it; here the definition divides by it.
2. **What is left is `[2]/π`.** Nothing here derives it. It is the same open `1/π` that the 2026-07-25 audit isolates. The
   vertex must also weaken like `1/(N(N+2))` as modes are added, which is a condition and not a consequence.
3. **A local vertex gives an area, not a mode count.** Take `V₄ = ¼ λ ∫ |A|⁴` over the surface, on harmonic one-forms. At each
   point the three pairings add up to `2B²`, where `B` is the sum of the squared lengths of the forms (`contact_contraction`).
   *Why:* the Hodge star preserves the harmonic forms, so they have no preferred direction at any point. The
   coefficient is `2λ ∫B² / b₁`. Since `∫B = b₁` and `(∫B)² ≤ Area · ∫B²`, it is at least `2λ b₁/Area`, that is, `2λ`
   times the zero-mode term `2/(3π)`. At genus 4 the area `12π` does supply a `1/π`, so a local vertex is not excluded there. It needs
   `λ κ = 3[2]/32`, where `κ = Area ∫B²/b₁² ≥ 1` is not known.
4. **One local coupling cannot serve every genus**, if `H` is read as `[2]/(π b₁)`. It would need `2 g λ < [2]` at every
   genus `g ≥ 2`, which fails for large `g` (`contact_not_universal`). This uses the genus as a test only; the paper needs `g = 4`.

**Which reading of `8π` the paper uses.** The paper reads it as `π b₁`: `photon-ir-zero-mode-bring-mechanism` writes
`8π = π · dim H¹`, and the Lean file `BringSchwingerNormalizationDerivation` does the same. The audit
[`2026-07-18-alpha-em-gauss-bonnet-measure.md`](2026-07-18-alpha-em-gauss-bonnet-measure.md) proposed a reading that does not depend on the genus; the paper
did not adopt it. Neither reading derives the factor.

**Verdict.** The first coupling is not derived. With `N = b₁`, the 8 is the average in the
definition; `[2]/π` has no source. Both the definition and the target were inputs, so this is not
evidence for the formula. The question to ask is the one in the first section: what gives corrections to the tree value of `α`?

## Lean

Directory `QOU/Transcendental/MassTheory/FormCTwoLoopIndependence/`, and
`QOU/Core/TwoLoopCubicWindow.lean`, `QOU/Core/PlaneSpeciesCount.lean`, `QOU/Observations/PhotonPolarisationCount.lean` (over commutative rings). One analytic theorem per file.

| Result | Theorem |
|---|---|
| at most one root in the window | `TwoLoopCubicWindow.root_unique` |
| one solution for each `c ≥ 0`; `c` determined by `α` | `existsUnique_window`, `coeff_injective` |
| conjecture and its negation both satisfiable | `independent` |
| existence and uniqueness for the conjecture | `FormCInWindow`, `formCInWindow_existsUnique` |
| second positive solution | `formC_second_root` |
| no smooth invariant extension | `deltaB3_no_even_extension`, `formCCoeff_no_even_extension` |
| odd and even parts | `deltaB3_eq_odd_add_even`, `evenPart_neg`, `evenPart_hasDerivAt` |
| both series as located cuts, with explicit rates | `evenPart_convergesTo`, `modeSlot_convergesTo` |
| mode count | `modeSlot_bose`, `modeSlot_qplane`, `modeSlot_fermi_lt`, `formC_excludes_two_modes_and_fermi` |
| mode content forced | `deltaB3_sq_lt`, `modeSlot_mixed`, `mode_content_unique` |
| one transverse mode, one species | `PhotonPolarisationCount.contactTransverseEquiv`, `finrank_contactTransverse`, `laplacian_one_zero`, `naive_four_zeros` (over commutative rings) |
| the gauge line gives `Δ` | `gauge_line_slot` |
| the coefficient as a free energy | `formCCoeff_eq_phase_space` |
| proposal: expansion of `1/α` to second and third order | `AmplitudeVariance.second_order`, `third_order` (over commutative rings) |
| proposal: the series exists; its second order is unique | `moment_isMomentSystem`, `second_order_unique` |
| proposal: the conjecture's shape from two couplings | `two_loop_shape` |
| proposal, first coupling | `FirstCoupling.total_coupling_iff`, `contact_contraction`, `sq_sum_le_area`, `contact_not_universal` (over commutative or ordered rings) |
| proposal, one real mode: moment equations, window | `AmplitudeVarianceReal.moment_step`, `variance_window` |

## Literature and earlier audits

For the proposal: P. Millington and P. M. Saffin, *Visualising quantum effective action calculations in zero
dimensions*, arXiv:1905.09674, eq. (42), states `Ḡ⁻¹ = G⁻¹ + 2ħ ∂Γ₂/∂Δ` in zero dimensions, the relation used here.
M. Brown and I. Whittingham, *Two-particle irreducible effective actions versus resummation*,
arXiv:1503.08664, eq. (20), gives `1/m² − λ/(2m⁶) + 2λ²/(3m¹⁰) − …` for one mode with quartic coupling. The
expansion above gives the same with `N = 1`, `u = λ/6`, `v = 0`. Both were read through a text extraction, not in full. The definition
applied to the photon's zero mode was not found in either.

Kapusta–Gale, *Finite-Temperature Field Theory*, ch. 2–3 (a massless boson in `D` dimensions has a
free energy of order `Li_D`; as cited in the 2026-12-04 audit, not re-read here); DLMF §25.12 (expansion of `Li₃` near 1); Gopakumar–Vafa, hep-th/9811131, §3.1 (as cited in the
2026-12-13 audit; not re-read here). Earlier audits:
[`2026-12-13-formc-two-loop-coefficient.md`](2026-12-13-formc-two-loop-coefficient.md),
[`2026-12-22-two-loop-c2-resummation-scoping.md`](2026-12-22-two-loop-c2-resummation-scoping.md).
The second root of the analogous electroweak cubic is noted in `QOU/Nuclear/BetaDecayConjectureAudit.lean`.
