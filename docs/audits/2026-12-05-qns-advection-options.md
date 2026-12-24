# q-NS Part A: which advection feeds the energy cascade?

Date: 2026-12-05. Beans `qou-q3dc`, `qou-pa7n`. Part A of `conj:regularity-breakdown`
stays open. This is a comparison only: **no definition is changed or added.** Changing
`def:q-navier-stokes` is a core-definition change and needs Carl's own tap.

## Why this question

On the Cartan block `K[ζ]`, the coupling `Γ` is net dissipative on every triad
(`gamma_roles_sum_nonpos`, `q_ns_gamma_sign_law`). Torus transport fixes every
ζ-polynomial (`torus_zeta`). So an energy-conserving cascade cannot come from the block
alone; it has to come from the advection on all of `O_q(SU(2))`.

## Correction to my earlier message

I said the corpus "doesn't define" the advection. That was wrong. `def:q-navier-stokes`
defines it, as `B(v) = μ ∘ (v ⊗ ∇_q v)`, and `p1-nonlinear-uniqueness` bounds it.
What is missing is a proof that this `B` conserves energy at generic `q`:

* `q_ns_triad_derivation` proves Kraichnan conservation, assuming `∇_q` is an
  **untwisted** derivation.
* `q_ns_twisted_transport` shows that the corpus vector fields on Woronowicz's 3D
  calculus are **twisted** (`X(fg) = Xf·θg + f·Xg`). For a one-sided q-difference the
  energy budget is `−c·φ(Du·Du)`, so it is not energy-conserving.

So the two corpus readings of `∇_q` disagree on conservation. The question is which
reading Part A should use.

## Literature first

* Woronowicz (1987), the 3D left-covariant calculus on `SU_q(2)`. Its vector fields are
  twisted derivations.
* Hadfield–Krähmer, the twisted cyclic cocycle of that calculus. It supplies the twist
  `θ`, which is `theta3D` in the corpus.
* Temam, *Navier–Stokes Equations* (1977), §II.1: Galerkin schemes use the
  skew-symmetrised trilinear form `b̃(u,v,w) = ½(b(u,v,w) − b(u,w,v))`. It conserves
  energy exactly whenever `b` is the true form on div-free fields.
* Kraichnan (1959) and Waleffe (1992): detailed triad conservation drives the cascade
  and decides its direction.

## The candidates

| | Advection | Energy | Status in corpus | Cost |
|---|---|---|---|---|
| A | untwisted `∇_q` (`q_ns_triad_derivation`) | conserving, proved | contradicts the twist found in `q_ns_twisted_transport` at generic `q` | none, but rests on a false premise at `q ≠ 1` |
| B | one-sided twisted `(θ − 1)/c` | dissipates `−c·φ(Du·Du)`, proved | matches Woronowicz calculus literally | no cascade: same defect as `Γ` |
| C | balanced twisted `(θ − θ⁻¹)/c` | conserving for a single automorphism (`qCen_energy_conserving`) | not yet shown for `u`-dependent transport `Σ uᵢ Dᵢ` | needs a twisted Leibniz rule for the balanced operator |
| D | skew-symmetrised corpus form `b̃` (Temam) | conserving **by construction**, for every `q` | new; agrees with A when `∇_q` is untwisted | triad coefficients follow from the existing matrix elements |

## Recommendation: D

* It conserves energy at every `q` with no new hypothesis. `b̃(u,v,v) = 0` is one line
  of algebra.
* It changes nothing when the corpus transport is already skew. At `q = 1` it equals
  the classical advection on div-free fields, so the classical limit is kept.
* Its difference from the literal twisted `B` is exactly the dissipative part, which is
  what makes B fail. That part can be kept as a separate term, so nothing is discarded.
* Its triad coefficients are computable from matrix elements the corpus already has.

**Risk:** if the twisted dissipation is physical, D moves it out of the advection and
into a separate term. The total equation is unchanged only if that term is kept. So
adopting D means writing the q-NS equation as `∂ₜv + B̃(v) + (B − B̃)(v) = ν_q Δ_q v`
and studying the cascade of `B̃`. The core definition itself stays as it is.

## Not established

* That any of A–D drives a non-infinitesimal energy flux into the window. Part A stays
  open.
