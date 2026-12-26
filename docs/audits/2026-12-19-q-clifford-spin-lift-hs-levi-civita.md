# The q-Clifford spin lift of the Heckenberger–Schmüdgen Levi-Civita connection on SU_q(2)

Date: 2026-12-19. Owner card D3, option "Build the q-Clifford spin lift first"
(tap 2026-12-19 18:11:51Z, thread "Audit Dirac operator usage across compute and
Lean"). Register entry: N43(a), the multiplier `m` of the spinor lift of `ι_ξ`.
Follows [`2026-12-07-spinor-module-categorical-dirac.md`](2026-12-07-spinor-module-categorical-dirac.md)
§9 open items 1–3 and the N28 ruling
([`2026-12-18-n28-n44-sibling-narrowing.md`](2026-12-18-n28-n44-sibling-narrowing.md)).

## 1. Result in one paragraph

On the ruled calculus (Woronowicz's bicovariant 4D₊ calculus Γ on `O(SL_q(2))`),
with Heckenberger's quantum Clifford algebra `Cl(Γ, σ, g)` and its minimal-left-ideal
spinor module `S₀ = S₀⁺ ⊕ S₀⁻`, the Heckenberger–Schmüdgen Levi-Civita connection
has **exactly one** left-covariant Clifford-compatible spinor connection, the
**inner one** `∇^S ψ = θ ⊗ ψ`, for all but finitely many `q`. Its `sl₂` (Ad-3)
part is zero, so the multiplier is **`m = 1`, the orbital value**. Its only
non-orbital piece is central and proportional to `1/(q − q⁻¹)`, which has no
classical limit. **No spin lift with the classical value `m = ½` exists in this
framework.** The `m = 1/(1 + q²)` reading of §9 (L4) was obtained on the 3D
calculus of Beggs–Majid and does not transfer to the ruled 4D calculus.

Status: **computed, exact, not formalised.** It is a rank computation over `ℚ`;
see §5 for why one rational specialisation decides generic `q`, and §6 for the
scope.

## 2. Literature first

| Source | What it gives here |
|---|---|
| Heckenberger, *Spin geometry on quantum groups via covariant differential calculi*, Adv. Math. 175 (2003), math/0006226 | Defines `Cl(Γ,σ,g) = T(Γ)/⟨ρ₂ − g(ρ₂) : ρ₂ ∈ ker(1 − σ)⟩` for a bicovariant calculus with metric; for `Γ₊` on `SL_q(2)` the left-invariant part is simple and 16-dimensional, with a 4-dimensional minimal left ideal `S₀`. Gives the Clifford action table, the spinor-connection ansatz (Lemma "l-innzushg") `∇^S ψ = θ⊗ψ − τ(ψ⊗θ) + V(ψ)`, and the Clifford-compatibility condition (Prop. "s-modcompconn"). Finds 8 Clifford-compatible Γ-connections (`σ̃ = ±R₂₃R₁₂^{±1}R₃₄^{±1}R₂₃⁻¹`), **none torsion-free**, each with a one-parameter spinor family. |
| Heckenberger–Schmüdgen, *Levi-Civita connections on the quantum groups SL_q(N), O_q(N) and Sp_q(N)* | The unique Levi-Civita connection on the 4D calculus (it is not bicovariant; N28). |
| Beggs–Majid, *Spectral triples from bimodule connections and Chern connections*, 1508.04808 | Spin lifts on `S²_q`, `M₂`, the quantum disk. **No** `SU_q(2)` Clifford-compatibility computation. |
| Beggs–Majid 0904.0539 §6; Majid math/0307351 | The 3D-calculus route behind §9's L1–L4. Different calculus from the ruled one. |

So the object the owner asked for, a q-Clifford action intertwining a form
connection with a spinor connection, **already exists in the literature for the
ruled calculus** (Heckenberger). What the literature does not do is test the
Heckenberger–Schmüdgen Levi-Civita connection against it. That is the new
computation.

## 3. Setup (conventions rebuilt and checked)

All of Heckenberger's structure was rebuilt from his formulas and checked exactly
at `q = s²`, `s = 3/2`:

- `Γ` basis `ω₁₁, ω₁₂, ω₂₁, ω₂₂`; right multiplication by matrix entries from the
  `R̂`-matrix; braiding `σ = R₂₃R₁₂R₃₄⁻¹R₂₃⁻¹` on `Γ ⊗ Γ`.
- Inner form `θ = (ω₁₂ − q ω₂₁)/(q − q⁻¹)`, `da = θa − aθ`.
- Central bi-invariant metric `g` (unique up to scale; N28's `β = −q⁴α`).
- Clifford action `M : Γ ⊗ S₀ → S₀` (Heckenberger's table, `c₁ = 1`).

Checks that passed: `M`, `σ`, `g` are bimodule maps; `dim ker(1 − σ) = 10`;
the Clifford relations hold on `S₀`; `σ(ρ ⊗ θ) = θ ⊗ ρ`.

The candidate form connections are N28's family
`σ_∇ = x P₁₁ + y P₃₃ + c_a P_a + c_b P_b`, with `P` the projectors onto the
Yetter–Drinfeld blocks of `Γ ⊗ Γ` (ranks 1, 9, 3, 3, confirmed). The
Heckenberger–Schmüdgen point is `c_a = c_b = −1`,
`y = (q⁴+1)/(2q²)`, `x = (−q⁸+q⁶+2q⁴+q²−1)/(2q⁴)` (Lean `hs_lc_point`,
`QOU/PreTranscription/T2NoBicovariantQLC.lean`).

## 4. The reduction

For an inner calculus, write any left-covariant spinor connection as
`∇^S ψ₀ = θ ⊗ ψ₀ − K ψ₀` on left-invariant spinors, with `K : S₀ → Γ ⊗ S₀`
a constant 16×4 matrix.

**Lemma (θ cancels).** For every inner-form Γ-connection, `K = 0` (that is,
`∇^S = θ ⊗ ·`) is Clifford-compatible: the two θ-terms in Heckenberger's
compatibility condition cancel identically, using `σ(ρ⊗θ) = θ⊗ρ`.

Clifford compatibility on left-invariant `ρ, ψ` then reduces to the homogeneous
linear equation

  `K ∘ M = (I₄ ⊗ M)(σ_∇ ⊗ I₄)(I₄ ⊗ K)`,

whose solution space `W` contains every left-covariant compatible lift (it is a
necessary condition; it may be larger than the set of genuine lifts).

## 5. Computation

`dim W`, exact rank over `ℚ` (python-flint `fmpq_mat`), at `s ∈ {3/2, 2, 5/3, 7/2}`:

| `σ_∇` | `dim W` | reading |
|---|---|---|
| `σ` (Heckenberger's connection) | 4 | contains his one-parameter γ family; consistency check |
| **Heckenberger–Schmüdgen Levi-Civita** | **0** | only `K = 0`, the inner lift |
| flip (`x = y = 1`, `c_a = c_b = −1`) | 0 | |
| `σ_∇ = 0` | 0 | |

Same answer at all four values. Each block (`P₁₁, P₃₃, P_a, P_b`) of the linear
map has full rank 64 at `s = 3/2`.

**Why one value decides generic `q`.** The coefficients are rational functions
of `s`. The rank over `ℚ(s)` is at least the rank at any rational specialisation
where the coefficients are defined, so full rank at one `s` gives `W = 0` over
`ℚ(s)`, hence for all `q` outside the finite zero set of a nonzero minor. The four
values are a consistency check, not the argument.

## 6. The multiplier

The unique lift is `∇^S = θ ⊗ ·`. Contracted with the vector fields of the
calculus:

- with the `sl₂` (Ad-3) generators, including the Cartan
  `Y = X₁₂ + q⁻¹X₂₁`: **zero**. So the spinor lift of `ι_ξ` is the orbital lift
  alone, **`m = 1`** in the register's normalisation
  `m = 1 − c_ξ/κ_ξ` (orbital 1, classical Levi-Civita ½, Kosmann 0);
- with `X₁₂ = (K⁻² − ε)/(q − q⁻¹)`: the scalar `1/(q − q⁻¹)` times the identity,
  central and singular at `q = 1`.

**Consequence for N43(a).** On the ruled calculus with Heckenberger's Clifford
algebra, the readings resolve as follows.

| reading of `m` | status here |
|---|---|
| `1` (orbital) | **Derived**: the unique compatible lift |
| `½` (classical Levi-Civita) | **excluded** in this framework: no compatible lift exists with that limit |
| `1/(1 + q²)` (§9 L4, q-LC on the 3D calculus) | **not supported** on the ruled calculus; it came from a different calculus |

This is a scope-(a) negative for the spin lift of the HS connection, and the
positive statement is that the only compatible spinor connection is the inner
one. It does **not** exclude a spin lift built on a different Clifford algebra
(see §7).

## 7. Scope: what this does not settle

1. **The Clifford algebra.** Heckenberger's `Cl(Γ,σ,g)` quotients by `ker(1 − σ)`
   using the bicovariant braiding `σ`. Building it instead from the HS connection's
   own braiding `σ_∇` was tested (2026-12-26) and does **not** give a new algebra.
   `σ_∇ = x P₁₁ + y P₃₃ − Pₐ − P_b`, and at the HS point
   `2q²(y − 1) = (q² − 1)²` and `2q⁴(x − 1) = −(q² − 1)²(q⁴ + q² + 1)`, so for
   `q² ≠ 1` (and `q⁴ + q² + 1 ≠ 0`) none of its eigenvalues is `1`. Then
   `ker(1 − σ_∇) = 0`, and `T(Γ)/⟨ρ − g(ρ) : ρ ∈ ker(1 − σ_∇)⟩` has no quadratic
   relations: it is the tensor algebra, not a Clifford algebra. Reading the
   symmetric part as the blocks `P₁₁ + P₃₃` instead gives back `ker(1 − σ)`, so
   the quotient is Heckenberger's `Cl(Γ,σ,g)`, already tested in §5. Lean,
   sorry-free, ring-first:
   `QOU/PreTranscription/T2HsBraidingNoUnitEigenvalue.lean`
   (`hs_y_sub_one`, `hs_x_sub_one`, `hs_no_unit_eigenvalue`).
2. **The spinor module.** Only `S₀` (one minimal left ideal) was used. Other
   minimal left ideals are isomorphic as left modules, but compatibility was not
   re-checked on them.
3. **Left-covariant connections only.** A non-left-covariant spinor connection
   is outside the ansatz.
4. **Compatibility in Heckenberger's sense** (Prop. s-modcompconn). Other
   notions (Beggs–Majid's bimodule compatibility) were not tested.
5. **Exceptional `q`.** A finite set of `q` where `W` may jump. The locus of
   torsion-free `(x, y)` with `W ≠ 0` was started (determinant polynomials of
   degree 30 in `x` and in `y`) and not finished; whether any torsion-free point
   other than Heckenberger's admits a lift is **open**.

## 8. Reproduction

Scripts (exact arithmetic: `sympy` rationals and `python-flint`, no floats):
project folder `q-clifford-spin-lift-2026-12-19/scripts/`
(`setup.py` builds the structure, `check.py` the convention checks,
`lift.py` the projectors and the linear system, `scan.py` the `dim W` table).
Computed, not formalised. Measured values do not enter any step.

## 9. Next step

The route in §7 item 1 is closed: the HS braiding has no eigenvalue `1` off
`q = 1`, so it defines no Clifford quotient of its own, and the block reading
returns Heckenberger's algebra. On the ruled calculus, every left-covariant
construction tested gives only the inner lift, so `m = 1`. What remains open is
§7 items 2–5 (other spinor modules, non-left-covariant connections, Beggs–Majid
bimodule compatibility, the exceptional `q`).
