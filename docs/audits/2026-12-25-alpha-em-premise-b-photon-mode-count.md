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

## The identification B′ is a definition, and the paper's trace does not support it

Asked next: can "the two-loop line is the winding between the photon's polarisation lines" be proved?
Within the paper's own trace, it cannot. The paper's trace makes it false.

1. **Where `q⁻²` comes from.** `OneHandedVertex.markov_weight_ratio` and `ModularSlotWeight` put the
   density `D = diag(a, b)` on the two weight lines `e₁, e₂` of the fundamental module `V` of `U_q(sl₂)`.
   The Markov (pivotal) condition on the partial trace of `Ř` forces `b = q⁻² a`.
2. **Where the photon acts.** The photon element lies in `H₃(q)`. By quantum Schur–Weyl duality,
   `V^{⊗3} = V_{3/2} ⊗ S^{(3)} ⊕ V_{1/2} ⊗ S^{(2,1)}`. The photon's two polarisation lines lie in the
   two-dimensional Hecke multiplicity space `S^{(2,1)}`. The density `D` acts on the other factor,
   `V_{1/2}`. The two commute, and they are different two-dimensional spaces.
3. **The Markov trace on the photon's block is scalar.** Ocneanu's trace is `tr = Σ_λ w_λ χ_λ`, a weighted
   sum of the irreducible characters (Jones, *Ann. of Math.* 126 (1987) 335–388). So on the `(2,1)` block
   it is `w_{(2,1)}` times the matrix trace, and its density there is a scalar.
   `scalar_density_no_winding` then gives modular eigenvalue `1` for every operator on the block. The
   winding between the polarisation lines carries no `q⁻²`, so it has no thermal weight under the
   paper's trace.

So B′ holds only for a different state, a Gibbs density that is a function of the photon with ratio
`q⁻²`. The paper defines no such state, and nothing in it fixes that ratio on the Hecke side. Adopting
it would be a **definition**: a new state on `H₃(q)`. It could not be derived from the Markov trace,
and it changes the paper's state, so it is the owner's call. The one-mode count above stays true for
any such state. What fails is the claim that the paper's own trace supplies it.

The `q⁻²` winding that main does derive is the one between the weight lines of `V`
(`ModularSlotRealisation`, `DiracZeroModeLine`). That is a spin-½ line, not the photon's polarisation.
So, reading main as it stands, the two-loop line is a `U_q` weight-line winding, not a photon
polarisation mode. This agrees with the 2026-11-16 ruling that the term is not read as a virtual photon.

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

Net effect on the 2026-12-23 list. The one-mode count is proved for any density on the photon's block with ratio `q⁻²`. Under the paper's own (Markov) trace no such density exists, so B′ would be a new definition, not a result. D merges into Φ. A and C stay.

## Premises A and C against the paper's own definitions (2026-12-25)

Asked: can A or C be derived, refuted or shown to be a definition, with no new state adopted?
Both turn out to be definitions. Neither can be derived from what the paper now states.

**A (the α² term is a thermal free energy).** A free energy of a gauge field needs an action that is
quadratic in its curvature. The paper's canonical action is `tr(𝒟_∇²)`, and the remark in
`quantum-observable-universes/dirac-power-expansion-action-terms` states that curvature enters it only
linearly (`q⁻² tr(∇²)`). The first quadratic term, `q⁻⁴ tr(∇²∇²)`, lies in `tr(𝒟_∇⁴)`, outside the
action. The same remark lists a Yang–Mills-type term as lying outside `tr(𝒟_∇²)`. In a spectral
action `tr f(𝒟)` the weight of the fourth-order term is a moment of `f`, a free choice
(Chamseddine–Connes 1997). So the postulates give the connection no quadratic action, and they do not
fix its strength. A therefore needs either a new term in the action or a functional outside it, and
both are definitions. This is the same gap as question 1 of issue #18808. Nothing here picks the term.
The paper also states the opposite in one place: `photon-ir-zero-mode-bring-mechanism` speaks of a
"Maxwell sector of the categorical Lagrangian", which the canonical action does not have, as the
2026-12-23 audit already notes.

**C (the continuum plane).** `Li₃` comes from `∫ d²k e^{−n|k|} = 2π/n²` for every winding `n`. With a
fixed spacing (N64 keeps it and gives the continuum action an error of order `(a/ξ)²`), the winding
integral over the Brillouin zone is no longer `2π/n²` at small `n`, so the sum is not `Li₃`. Only the
large-`n` tail, which small `|k|` dominates, keeps the continuum form. So under N64, C holds only as a
long-wavelength reading, and as an exact statement it is a definition (take the continuum value).
This is a hand argument; no Lean was written for the lattice integral.

Net: A, B′ and C are all definitions relative to the paper as it stands, and D is Φ. None can be derived
without adding something to the paper, and adding any of them is the owner's choice.

## Gates

- lean-direct on the new file: 0 errors; `#print axioms`: standard only.
- No content block, KG node, number or producer changes.
