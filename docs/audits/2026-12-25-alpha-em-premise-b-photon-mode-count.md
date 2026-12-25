# α_EM two-loop term, premise B: one thermal mode from the photon's two polarisation lines

Date: 2026-12-25. Bean `qou-l4t2` (follow-up; the bean is claimed elsewhere, this note only reports).
Audit it extends: `docs/audits/2026-12-23-two-loop-alpha-independence.md` (premises A–D).
Lean: `folio/quantum-observable-universe/lean/QOU/Core/PhotonPolarisationModularMode.lean`.

Status: `c₂` stays **Conditional**. No content block, number or producer changes. No measured value enters.

## The question

Premise B of the 2026-12-23 audit: "the field is a Bose gauge field on the three-dimensional contact
space". It supplies one mode. It does not match the paper, which uses a four-dimensional lattice and
defines the photon as the conjugacy class of `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` in `B₃`. A gauge field in
3 + 1 dimensions has two polarisations, and two modes over the plane would give `2Δ`, which
`mode_content_unique` excludes.

## Literature first

The count used below is the standard one for KMS states on a matrix algebra: for a faithful state
`ω = tr(D ·)` on `M_n`, the modular group acts on the matrix units by `E_ij ↦ (d_i/d_j)^{it} E_ij`, so the
off-diagonal units are the modular eigenvectors and pair up under the adjoint (Takesaki, *Theory of
Operator Algebras II*, Ch. VIII; Bratteli–Robinson, *Operator Algebras and Quantum Statistical
Mechanics 2*, §5.3). Up to the adjoint there are `n(n−1)/2` of them, the positive roots of `sl_n`. Nothing
new is claimed for the count itself. What is new here is applying it to the photon's block.

## What is proved (ring-first, over a domain)

Work in the basis of the photon's two polarisation lines (`prop:photon-polarization`,
`PhotonPolarization.eigenlines`, which needs `disc γ = r²` with `2r ≠ 0`).

| statement | theorem |
|---|---|
| With distinct eigenvalues on the two lines, an operator commutes with the photon iff it is diagonal. So a Gibbs density that is a function of the photon is `D = diag(a, b)` | `commute_diagonal_iff` |
| With `b = λa`, `a ≠ 0`, `λ ≠ 0`, `λ² ≠ 1`: `D x = λ x D` iff `x = c E₂₁`. The modular eigenspace has rank one | `modular_eigen_iff` |
| The eigenvalue `λ⁻¹` (written `λ D x = x D`) gives exactly `c E₁₂`, the adjoint of that winding | `modular_eigen_inv_iff` |
| The eigenvalue `1` gives the diagonal operators: occupation numbers, no winding | `modular_eigen_one_iff` |

`QOU/Core/ModularSlotWeight.lean` already forces `λ = q⁻²` from the Markov condition, and for `q > 1`
we have `λ² ≠ 1`. Checks: lean-direct, standard axioms (`propext, Classical.choice, Quot.sound`), no sorry.

## What it means for premise B

Two polarisation lines give **one** oscillator: the winding from one line to the other, with its adjoint.
So the one-mode count needs no plane, no time direction, no gauge condition and no contact space. Each
polarisation is not a separate oscillator here. The mode is the transition between them.

This splits B into:

- **B′ (premise).** The two-loop line is the modular winding between the photon's two polarisation
  lines, for a Gibbs density that is a function of the photon with weight ratio `q⁻²`. The Markov
  condition fixes the ratio. That the density is a function of the photon, and not of `σ₀` alone, is
  assumed.
- **The count (proved).** Given B′, there is exactly one mode.
- **Statistics.** The q-symmetric algebra of a rank-one line is one Bose mode (`bose_mode`), as in the
  2026-12-23 audit. The sign of the braiding on that line is still not derived.

The four-dimensional lattice and the Lamb shift's two polarisations no longer conflict with the count.
In the Lamb shift each polarisation is its own oscillator in 3 + 1 dimensions. Here the oscillator is the
winding between the two. These are two different objects, and the note says which one the two-loop term
uses. Whether they are the same physical photon is a reading, not a theorem.

## What it does not give

- **The momentum plane (premise C).** The winding has no momentum. The `Li₃` needs this mode to
  disperse as `E = |p|` over a continuum plane. `FormCMasslessBoseLine` derives `E = w|k|` given
  `DiracZeroModeLine`. That the winding is that line is the remaining half of B′.
- **Premises A and D** are untouched.
- A block of dimension `n` would give `n(n−1)/2` modes. The photon's block has `n = 2`, which gives one.
  The trivial and sign blocks of `H₃` have `n = 1` and give none.

## Premise D (the number `r = 1/4`) is the old Φ premise

The 2026-12-23 audit writes `c = (H/4) F` with `F = Δ/(2π)`, and reads `r = 1/4` as `1/g`. Compare it with
the per-loop form `c = H μ₁ Δ`. The two agree exactly when `r = 2π μ₁`. Main already reduces `μ₁`:

- `EmPerLoopMeasureConditional.perLoop_eq_half_heatKernel`: `μ₁ = a₀ / 2`, given the class
  `GermPeriodShare` (Φ: the per-loop measure summed over the channels is the heat-kernel coefficient `a₀`).
- `channelCount_eq_two`: the 2 is derived (Clause B, the reality involution).
- `a₀ = 1/(4π)` is the flat heat-kernel coefficient, a theorem (Clause A).

So `r = 2π · a₀ / 2 = 1/4`, and **D is not a new premise. It is Φ.** The owner ruled on 2026-07-19 that Φ is
not proved, and `2026-08-02-moc-gauss-manin-not-derivable` shows that it does not follow from the `E⁴`
model. Reading `r` as `1/g` and reading it as `2π a₀ / 2` agree at `g = 4` only. The second reading is
the one main already carries. It does not depend on the genus, and its 2 is the same number as the
photon's two polarisation lines above. Nothing here chooses between the readings.

Net effect on the 2026-12-23 list: B shrinks to B′ (the count is proved), D merges into Φ, and A and C stay.

## Gates

- lean-direct on the new file: 0 errors; `#print axioms`: standard only.
- No content block, KG node, number or producer changes.
