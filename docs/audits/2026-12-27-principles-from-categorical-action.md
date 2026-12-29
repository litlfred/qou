# Principles that follow from the categorical action, tested on three open gaps (2026-12-27)

Thread "Derive missing principles from categorical action". Owner, 2026-12-27 02:42Z, verbatim:
*"Explore new principles that you can drive from qouu and things like minimizing the categorical
action"*. The coordinator named three gaps that earlier threads closed with "a new principle is
needed": the n–p split (second-order integer `m`, bean `qou-np2o`, audit
`2026-12-26-mass-rows-gap-map.md` §6), the heavy-nuclei cell weights and surface cost (PR 19850),
and the N28 constant `κ₃ → 0.288` (bean `qou-g0n2`, PR 20036).

Scope: one Lean file, sorry-free; everything else is structural argument. No scored row moves, no
content block changes, nothing is wired, no measured value enters a proof.

## 0. What the categorical action is, and what "minimise it" already gives

The categorical action is the closure `𝔖_Φ = ev ∘ swap ∘ (Φ ⊗ id) ∘ coev`
(`def:categorical-action`). On the Hecke tower it is the Markov trace, in convention D with
`z_D = q³/(q² + 1)`; its unknot (loop) value is `[2] = q + q⁻¹`, since `(z − h)/z = q⁻⁴` and the
closure of one strand then weighs `1/(q⁻²·z_D) = [2]`.

Principles the corpus already derives from it (corpus search: `git grep "categorical action"`,
`docs/audits`, beans):

| Principle | Where | Status |
|---|---|---|
| Least action at `q`-degree = minimum crossing count on positive words | `prop:least-action-principle`, `def:dequantised-action` | proved for the listed selection rules |
| Stationarity gives transport `D_∇ψ = 0` and discrete Ampère | `prop:variational-equations` | proved |
| Independence of the dual (uniqueness) | `prop:categorical-action-unique` | proved |
| Bar symmetry kills the first order of a bar-even term | `NPSecondOrderClassification.even_second_order` | proved |
| Markov (stabilisation) invariance fixes `z` to `z_D` or `q` | `ConventionDAdmissibleRoots` | proved |
| Gibbs weights `q^{−S}` (partition function) | `information-theory/hydrogen-partition-function` | in use |

Literature first: the variational reading of a trace closure is standard (Turaev, *Quantum
invariants*, ch. I–II; the Plancherel limit shape as the minimiser of the hook functional is
Vershik–Kerov 1977 / Logan–Shepp 1977; the √n correction is Bufetov, arXiv:1001.4275; Schur
measures are Okounkov, arXiv:math/9907127). Nothing below claims more than those sources plus the
corpus.

## 1. Gap (1), the n–p split: the action's own ring is not the ring of the integer-gap theorem

**Principle.** Read a quantity in the ring where the categorical action takes its values.

The integer classification of `m` (`NPSecondOrderClassification`) and the integer-gap theorem
(`NPSecondOrderObstructions.integer_m_forbidden_open_interval`) both assume an augmentation
`ε : R → ℤ` at `q = 1` (`BarAug`). The convention-D action contains `z_D = q²·[2]⁻¹`, so its ring
contains `e = [2]⁻¹`, and `ε(e)` would have to be `1/2`.

**Proved** (`QOU/Nuclear/NPLoopValueRing.lean`, generic `[CommRing R]`, `q·qi = 1`,
`e·(q + qi) = 1`; lean-direct exit 0, `#print axioms` shows only `propext`, `Classical.choice`,
`Quot.sound`):

1. `no_int_augmentation`: no ring map `R → ℤ` sends `q ↦ 1`. So `BarAug` fails on the action's ring,
   and the integer-gap theorem does not apply to it.
2. `zD_mul`: `(q² + 1)·(q²e) = q³`, so `q²e` is `z_D`.
3. `four_e_second_order`: `4e − 2 + u² = e·q⁻¹·u³·(q + 1)`, `u = q − 1`. So `2e = 1 − u²/2 + O(u³)`.
4. `dyadic_level`: `u³ ∣ 2ᵏ·eᵏ·([2] − 2) − u²` for every `k`. The bar-even, `q = 1`-vanishing
   element `eᵏ([2] − 2)` has second-order coefficient `2⁻ᵏ`.

**Consequence, scope (a).** In the action's ring, `m` ranges over the dyadic rationals `ℤ[½]`, not
over `ℤ`. The integer-gap obstruction ("`m_eff` lies strictly between 1 and 2") is a property of the
`ℤ`-augmented ring chosen for the cell, not of the categorical action. This removes the obstruction
but **does not fix `m`**: it makes `m` less determined, not more. A derivation now needs two things,
both still open: the power of `[2]⁻¹` the one-nucleon cell carries (one per Markov peel is the
natural candidate; a 3-strand closure has two peels), and the carrier of the added term, which sets
the third order.

**What is not done, deliberately.** The dyadic `3/2` sits inside the window, and it is tempting.
Choosing it because it lands there is selection against the target. It is not proposed and is not
scored. Any test of a peel-count principle must be preregistered with its carrier before it is run.

**Correction to the gap map §6.** The map gives `m_eff ≈ 1.39`–`1.55`. Linear interpolation of its
own table gives three carriers, not two: `u²` → 1.40, `[2] − 2` → 1.55, `(1 − q⁻¹)²` → 1.72
(`1 + 0.558/0.776`). The window is `[1.39, 1.72]`. The integer-gap conclusion is unaffected.

## 2. Gap (2), heavy binding: cell weights and surface cost are one unknown

**Principle.** An action that is a sum of local cell weights, `E = Σ_k w_k f_k` over the cell counts
`f_k` of a cell complex, is constrained by the incidence identities of the complex. In a closed bulk
only some weight combinations are observable; the rest reappear only at the boundary.

**Derivation (tetrahedral case).** For a triangulated 3-ball with `b` boundary triangles, each
tetrahedron has 4 faces, each interior face lies in 2 tetrahedra and each boundary face in 1, so
`4f₃ = 2f₂ − b`. Substituting `f₂ = 2f₃ + b/2`,

    E = w_v f₀ + w_e f₁ + (2w_f + w_t) f₃ + (w_f/2)·b.

So the bulk sees `w_f` and `w_t` only through `2w_f + w_t`, and the face weight alone sets a surface
cost `w_f/2` per boundary triangle. With the Euler relation `f₀ − f₁ + f₂ − f₃ = 1` a further
combination becomes a constant. For the FCC tetrahedron–octahedron packing the same count reads
`4f_tet + 8f_oct = 2f₂ − b`.

**Consequence for PR 19850.** T10 finds the model needs about 6.7 % more volume binding **and** about
15 % more surface cost. Under this principle those are not two independent misses: a single change
of the face weight moves the surface term, and the bulk fixes only the combination. So the cell
weights cannot be derived from bulk energetics alone, and the "missing surface cost" is the second
equation that separates them. Status: candidate, not tested. Whether production counts partial
boundary cells this way must be checked in `lipkin_nogami_shared_core_qbeta_qalpha_probe.py` before
any test; a test is a preregistered one-parameter-free check that the T10 volume and surface gaps lie
on the line this identity predicts.

**Isospin shape (no new result).** A smooth action minimised over an isospin multiplet gives a
Casimir `T(T + x)`, so the linear `|N − Z|` term is `x` times the quadratic scale, with `x` fixed by
the symmetry algebra: `x = 1` for SU(2) (production `arm_4`), `x = 4` for Wigner SU(4). T9's missing
`≈ 12·|N − Z|/A` is far below what SU(4) would add, so it is not that; the 2026-12-12 Casimir audit
already says so. Recorded only so the shape argument is not repeated.

## 3. Gap (3), the N28 constant: the third Kerov mode is the `p₃` direction of a Schur measure

**Identity (two lines, from the Frobenius formula).** Let `ω₃(λ) = |C₃|·χ^λ(3-cycle)/f^λ`, the
3-cycle central character, `= Σ_□ c(□)² − C(n, 2)`. For the Schur function at the specialisation
`p₁ = θ`, `p₃ = τ`, `p_k = 0` otherwise,

    s_λ = f^λ θⁿ/n! + τ θ^{n−3} χ^λ(3-cycle)/(3(n − 3)!) + O(τ²),

and since `|C₃| = n!/(3(n − 3)!)`,

    ∂_τ ln s_λ |_{τ=0} = θ⁻³ · ω₃(λ).

So the Schur measure `s_λ(θ, τ)²/Z` is, to first order in `τ`, the Plancherel measure tilted by
`ω₃`, and

    A(n) = −Cov_n(ln f, ω₃) = −(θ³/2)·∂_τ E_{n,τ}[ln f] |_{τ=0}.

Checked exactly at `n = 5, 6, 8`: `E[ω₃] = 0` and `Var(ω₃) = |C₃|` (20, 40, 112).

**What this gives.** The direction along which the N28 covariance differentiates `ln f` is a
deformation of the limit shape that is known in closed form (Okounkov's Schur-measure limit shapes).
Vershik–Kerov stationarity kills the order-`n` term of `ln f` along it, as PR 20036 says, so

    r∞ = −(θ³/2)·∂_τ B(Ω_τ) |_{τ=0},

where `B` is the coefficient of `√n` in `E[ln f]` for the Schur measure at `τ`. For `τ = 0`, `B` is
Bufetov's constant. Its `τ`-derivative is a one-parameter computation on Schur measures, not a
fixed-`n` depoissonisation, which is where bean `qou-g0n2` is stuck. Status: route, not done.

## 4. Summary

| Gap | Principle | Result | Status |
|---|---|---|---|
| n–p `m` | read in the action's ring (`[2]` inverted) | no `ℤ`-augmentation; `m ∈ ℤ[½]` | **proved**, removes the integer obstruction, does not fix `m` |
| heavy cell weights + surface | incidence identities of the cell complex | bulk sees `2w_f + w_t`; `w_f` sets the surface | candidate, test needs production's boundary counting |
| N28 `r∞` | 3-cycle tilt = `p₃` Schur deformation | `A(n)` = `τ`-derivative of `E[ln f]` | identity checked; `r∞` reduced to `∂_τ B` |

Owners: gap (1) the thread "Close the mass accuracy gap" (bean `qou-np2o`); gap (2) "Close the
binding-energy accuracy gap" (PR 19850); gap (3) the N28 thread (bean `qou-g0n2`).
