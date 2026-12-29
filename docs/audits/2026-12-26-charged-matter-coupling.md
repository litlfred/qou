# Does the paper's own matter fix the gravitational coupling? (2026-12-26)

Follows `2026-12-26-vacuum-coupling-drops-out.md`. Contact dimension 3, action κ⁻¹∫R_θ + ∫(1 + c|f|)f² plus a matter term, all of A, θ and ψ varied. In this
dimension the equation of A gives f (2 + 3c|f|) = ρ, with ρ the charge density along the Reeb field ξ. Measured G is not used.

## Answer

**No.** The paper offers two matter terms.

1. **The state coupling of the action** (`prop:qou-canonical-action`) allows no charged state, and κ drops out as it does without matter.
2. **The Schrödinger equation of `rem:schrodinger-jet-coaction`** does bring κ back, but a solution exists for every κ > 0. So κ stays free.

Lean for the algebra: `QOU/Gravity/ChargedMatterCoupling.lean`.

## 1. The state coupling

`prop:variational-equations` gives D_∇ψ = 0 with D_∇ = q⁻¹∇ + ħ_q ι_ξ∇. Read it in one-forms, as `ex:q-connection` does: q⁻¹∇ψ + ħ_q (∇_ξψ) θ = 0. Along ξ this
says ∇_ξψ = 0, since q⁻¹ + ħ_q = 1, and then ∇ψ = 0. Applying ∇ again gives F_A ψ = 0, so f|ψ|² = 0. Read the coupling so that its
charge density is real and non-zero: ρ is then a non-zero multiple of |ψ|². Where ψ ≠ 0 we have f = 0, so ρ = 0, a contradiction. Hence ψ = 0 (`state_vanishes`).
If only the real part of ψ*∇ψ is kept, ρ = 0 and f = 0. A parallel ψ is then allowed, and κ still drops out.

## 2. The Schrödinger equation

Main gives this equation, not an action for it. The action used here is the usual one: its density is ħ Re⟨ψ, −i∇_ξψ⟩ − (ħ/2)|∇_Hψ|², up to an overall sign, with V = 0. The norm of ∇_Hψ uses the
metric on H with area form dθ (with dθ(X, JX) = 2|X|² instead, T below is 2 or 0). With J = i the paper's sign is +i∇_ξ, which is the same up to ψ ↦ ψ̄, A ↦ −A.
Its charge density along ξ is ħ|ψ|², up to that sign, so f ≠ 0 is allowed.

**Solutions on S³.** Take θ = lη with η the standard form (Reeb circle 2πl, R = 2/l), A = tη and the doublet ψ = a(z₁, z₂) or its conjugate. Up to a phase this family is all that is invariant under SU(2),
acting also on the doublet, and the circle, acting on it with weight ±1. So critical points inside the family are critical points of the action. Write T = |t| > 0, so |f| = T/l.

- The equation of ψ fixes T: T = 3/2 for one sign of the matter term, T = 1/2 for the other.
- The equation of A fixes the amplitude: ħa²l² = 2Tl + 3cT².
- The trace equation is R = κc|f|³, that is κcT³ = 2l². The matter action vanishes on these solutions and adds nothing, also under θ ↦ uθ with u not constant: the density of the
  matter term and the horizontal current of the doublet both vanish.

(`uniform_solution_iff`.) For every κ > 0 there is exactly one l, namely l² = κcT³/2. The charge moves with it.

**Does the norm of ψ fix it?** Only if the norm is prescribed. Let N be the integral of |ψ|² over the base sphere. Then Nħ = 2π(2T + 3cT²/l), and the paper gives
ħ = 1 − 1/q with q = 1 + c|f|, so ħ = cT/(l + cT). Hence N c l = 2π (2l² + 5cTl + 3c²T²) (`charge_relation`). For T = 1/2 and x = 2√(c/κ) this is

    N = π (5 + 2/x + 3x).

So N determines κ/c up to two values, and N is at least π(5 + 2√6), about 31.1 (`charge_lower_bound`). A state of norm 1 is therefore impossible. For any ħ < 1 it is also excluded over the base
(`one_lt_of_unit_charge_base`) and, when c = 1, over all of S³ (`one_lt_of_unit_charge_total`). Main does not prescribe N.

## What this leaves

κ/c is open after three attempts: topology, the equation of A, and the paper's matter. On these solutions a value would need a new premise that prescribes N, and a choice between two roots. None is
proposed or adopted.

## Limits

- ħ_q(p) = 1 − 1/q(p) depends on the fields. Varying it changes the equations, but the solutions above remain solutions, because the matter
  density that multiplies δħ vanishes at every point. There may be others.
- The doublet is a choice. `rem:schrodinger-jet-coaction` has one section; a single section with |ψ| not constant is not treated.
- Only S³ is solved, and only for this family. Other bundles could allow other T, but the statement "κ is not fixed" needs only one example.
- V = 0. A non-zero V adds a free function.
- Contact dimension 5 is not treated.

**Not in Lean:** the reduction of D_∇ψ = 0 to ∇ψ = 0, the charge densities, the equation of ψ and its values of T, the symmetry argument, the vanishing of the matter action, the values R = 2/l and |f| = T/l, the formula for
ħ and the bound ħ < 1, that N is P l a², and that l exists and is unique for each κ.
The values of T, a² and l were also obtained by computer algebra from the reduced action. An independent review checked the note and led to corrections, which are included; the
formula for N comes from that review and was checked again by hand.
