# A charge phase on the links, and what a photon pair then says about 1/α

28 December 2026. Issue #18438. This continues [the note on what can shift 1/α](2026-12-26-what-can-shift-alpha.md), which lists three missing statements.
Lean: [`PhotonInField.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/PhotonInField.lean), over any commutative ring, no `sorry`. No measured value is used.

## The assumption

litlfred, 2026-12-28 (card, option "Yes, as a labelled assumption"): *At each time step, each pair of neighbouring strands carries a phase u.
Changing the charge phase of strand i by tᵢ changes u between strands i and i+1 by tᵢ₊₁/tᵢ.* It is not derived from the axioms.

Three sources do not supply it. Others are not excluded.

- The photon's weights, for generic weights (`PhotonLocalPhase.no_local_phase`).
- The photon as an operator that commutes with every process, isospin rotations included (draft PR 21378). A photon with unequal phases does not commute with them.
- The connection of the frame coaction, which has no curvature ([emission note](2026-12-26-photon-emission-law.md), by hand).

## What follows

Setting of the Lean proofs: one proton among neutrons on three strands, `p = q⁻¹`.

1. **The phase enters the photon in exactly one way** (`dressing_exists`, `dressing_unique`). *Why:* on a line of strands every choice of link phases comes
   from the trivial one by phases on the strands, and a phase equal on all strands does nothing to the photon because charge is conserved.
2. **The value of a pair loop.** For photons with weights `(a, b, c)` and `(a', b', c')` in place of `(φ₀, φ₁, φ₀₁)`, and strand phases that change by `t` between them, the trace of the
   closed loop changes by (`loop_in_field`)

   `a(a' + pc')(t₁/t₀ − 1) + (a + pc)a'(t₀/t₁ − 1) + b(b' + qc')(t₂/t₁ − 1) + (b + qc)b'(t₁/t₂ − 1)`.

   A phase equal on all strands is not seen (`loop_uniform`). That a pair, made and removed, has the trace as its value is `prop:pair-absorption` (draft PR 21365).
3. **The loop depends on how the photon is written** (`step_conj`, `loop_sees_representative`). `1 + aσ₀` and `1 + aσ₁` are conjugate by `σ₀σ₁`, so they represent one photon. In a field their loops differ by
   `aa'(r + r⁻¹ − 2)`, with `r` the change of phase on the first strand. *Why:* conjugation moves the crossing to another link, and the field is not the same on every link.

By computer algebra, not in Lean: for small phases the second-order part is a sum over the links 01 and 12 of a coefficient times the square of the change of the phase difference, with no term for strands 0 and 2.
With two protons and one neutron the form is the same and the coefficients differ. Adding the coefficients of all pairs of strands does not remove the dependence of item 3, except at `q = 1`.
By hand: the first-order part changes sign when the two photons are exchanged, so it cancels when both orders have equal weight.

## Is this a shift of 1/α?

A shift of `1/α` is a response equal to a constant times the field energy (`CouplingShift.shift_iff`). In a static field the square of the change of the phase difference on a link is the electric energy on that link,
so the loop has the right shape. By hand: on a long line, with the same two photons on every three neighbouring strands, each link is once a link 01 and once a link 12. The coefficients then add up to the same constant for every link.

The constant is quadratic in the photon weights, which are free. So nothing here gives `2/(3π)`, and nothing excludes it.

## What is still missing

1. **Which form of the photon meets the field.** The ruling of 2026-12-15 takes the standard representative for threading a photon through a hadron. It does not cover this case. The formula of item 2 uses the standard representative.
2. **The photon weights, and the sum over places and orders of the pairs.**
3. **That the photon field fluctuates.** The terms `αH(1 − h²α)` and `cα²` need it.
