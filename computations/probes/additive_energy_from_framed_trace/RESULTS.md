# Results: crossing-additive energy from the framed Markov trace (bean qou-078y)

Preregistration: `PREREGISTRATION.md` (committed a59be637a0 before any Lean or computation).
Lean: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/AdditiveBraidEnergy.lean`, lean-direct
`-DautoImplicit=false` exit 0, no `sorry`; axioms propext, Quot.sound (+ Classical.choice for three).

| Prediction | Outcome |
|---|---|
| A1 homomorphisms are `a · writhe` | **held** — `hom_sigma_eq`, `hom_eq_writhe` |
| A2 framing factor is additive | **held** — `log_framing_additive` (needs `q ≠ 0`; the preregistration omitted this hypothesis, at `q = 0` the identity fails for `w₁ = −w₂ ≠ 0`) |
| A3 `t₀t₂ − t₁² = AB(q + q⁻¹)²` | **held** — `two_block_not_geometric` (general `x, y`) |
| A4 both D weights nonzero, discriminant nonzero at q0 | **held** — `probe.py` |

A4 exact output (sympy over Q(q), convention D, `z = q³/(q²+1)`):

* `A = (q²−q+1)(q²+q+1)/(q²+1)²`, `B = q²/(q²+1)²`. `B` has no positive real zero, `A` none either.
* `t₀t₂ − t₁² = A` exactly, because `B(q + q⁻¹)² = 1`. Not noticed before the run.
* At the proton q0: `A = 0.7527…`, `B = 0.2473…` (shown only for the sign; enters no proof).

Verdict (scope b, invariant = Artin's abelianisation `B_n^ab = ℤ`): the only crossing-additive energies on the braid
group are multiples of the writhe, and the framed trace supplies one as `−2w log q`. `log ∫ρ` is not crossing-additive
on any two-strand power family, since its second difference is `log(1 + A/t₁²)`, nonzero. What remains open is whether
a physically meaningful energy should be additive at all; that is a modelling question, not settled here.
