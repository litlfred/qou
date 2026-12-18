# Pre-registration: the proton's normaliser [3]_q!/q³ as a colour-singlet readout

**Date:** 2026-12-15. Written and committed before the probe runs.
**Thread:** "Plan the attack on the proton mass law". Owner card tap 13:48:59Z: *"Normaliser as colour-singlet norm"*. Plan candidate E (`docs/audits/2026-12-15-proton-law-plan-of-attack.md`, PR #14717). Bean qou-694w.

## Literature and corpus first

- `ProtonQ3SchurElement.lean`: the normaliser is the Schur element `c_sign = P_{S₃}(q⁻²)`; for `q > 1`, `q^k[3]_q! = c_sign` iff `k = −3`, and `= c_triv` iff `k = 3`. Not derived there. Schur elements: Geck–Pfeiffer, *Characters of finite Coxeter groups and Iwahori–Hecke algebras* (2000), ch. 7–8.
- `ColourWeightFromTrace.lean`: `Alt₂² = symScalar(−q̄, 2)·Alt₂` (`symScalar(−q̄,2) = (1+q̄²)(1+q̄²+q̄⁴) = c_sign`), and at the `sl₃` Markov point `[3]²·tr(Alt₂) = q̄³[2]` (`tr_singlet`).
- `2026-12-05-colour-flavour-spectral-labels.md`: the colour singlet is the shape `(1³)`, with eigenvalue `σ = −q⁻¹`. N34 is the volume form and N30 the labelled colour ⊠ weak trace, whose proton colour factor is **1** (owner ruling 2026-12-04).
- The proton word `β_Bor = (σ₀σ₁⁻¹)³` acts on the singlet by `(−q⁻¹)³(−q)³ = 1`. So the colour factor does not depend on the word.

## Hypothesis

The normaliser is the colour factor of the proton. The colour factor is read as the eigenvalue of the **monic** colour singlet `x₋ = Σ_{w∈S₃} (−q)^{−ℓ(w)} σ_w` (coefficient of `1` equal to 1) acting on itself: `x₋² = λ x₋`. Then `k = −3` would be forced by three things: the colour singlet is the antisymmetric block (N34); its eigenvalue in the ruled Hecke relation `(σ − q)(σ + q⁻¹) = 0` is `−q⁻¹`; and the singlet is taken monic. The mirror eigenvalue would give `k = +3`.

## Checks and arms (exact, sympy, the regular representation of balanced H₃(q); fixed now)

Gates (if one fails, the probe is wrong):
- G1: `σ_i x₋ = −q⁻¹ x₋ = x₋ σ_i` for i = 1, 2.
- G2: the Markov traces reproduce the corpus: `[3]²·tr_{sl₃}(x₋) = q̄³[2]` at `z = q³/[3]`, and `tr_{z_D}(x₋) = 0` at `z_D = q³/(q²+1)`.

Arms: each one is a candidate colour factor `C(q)`, and the question is whether it equals `[3]_q!/q³` identically.
- A1: the self-eigenvalue `λ` of monic `x₋` (`x₋² = λ x₋`). Expected pass. **This is a reading, not a derivation.**
- A2: the self-eigenvalue of the mirror monic `x₊ = Σ q^{ℓ(w)} σ_w`. Expected `c_triv`, which fails.
- A3: N30, the normalised projector, `tr(e₋)/tr(e₋) = 1`. Fails.
- A4: the sl₃ Markov trace of monic `x₋`, `tr_{sl₃}(x₋)`.
- A5: the unnormalised sl₃ quantum trace `[3]³ tr_{sl₃}(x₋)`.
- A6: the sl₃ Markov trace of the idempotent `e₋ = x₋/λ`.
- A7: the coefficient norm `Σ_w ((−q)^{−ℓ(w)})²` of `x₋` in the basis `σ_w`. This is the q-analogue of `ε_{abc}ε^{abc} = 6`.

Pass for an arm: it equals `[3]_q!/q³` as a rational function. Everything is reported. A pass for A1 or A7 is a **reading**: it fixes `k = −3` from the colour-singlet rule plus monic normalisation. It goes on an owner card against N30's factor 1, and it is not adopted on its own. No measured value is used.
