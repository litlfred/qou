# Preregistration: q⁻² as the framing of the emitted antineutrino (pass 10)

Written 2026-12-07, before any computation for this pass. The owner chose "derive the
handedness from the decay direction". Pass 9B showed that q⁻² cannot come from V's spectrum
and needs one handedness bit.

## Corpus facts read before writing (no computation)

F1. `def:beta-decay-skein`: β⁻ emits e⁻ = σ₀σ₁σ₀ and the antineutrino K_{0_1}^σ. β⁺ is the mirror
    (q ↔ q⁻¹) and emits e⁺ and K_{0_1}.
F2. `knot-notation-convention`: the left-handed neutrino ν_L and the right-handed antineutrino
    ν_R^σ are distinguished by framing, not knot type. The framing values are not stated.
F3. `def:mass-identity`, convention D: a framing of writhe w contributes a^w = q^{−2w}.
F4. Owner ruling 2026-12-05: the β⁻ lepton–quark exchange is a positive crossing.
    Owner ruling 2026-12-03: reversing every crossing is the antiparticle map.

## Rule, fixed now

R1. The static factor q⁻² is the framing factor of the emitted antineutrino: a^{f(ν̄)}.
R2. f(ν̄) = +1. Right-handed means one positive (right-handed) curl, the standard blackboard
    convention. ν_L then has f = −1, the mirror image, consistent with F4's antiparticle map.
R3. β⁺ emits ν_L, so its factor is a^{−1} = q², the bar image of β⁻'s. Required for
    decay-reversal consistency (pass 1).

## Checks

C1. Mirror consistency: the β⁻ and β⁺ factors multiply to 1, and the bar involution swaps them.
C2. Framing scan f ∈ {−3..3}, times ([2]/2)³: predict only f = +1 lands within 0.01 % (known
    from pass 2; listed here for completeness, not as evidence).
C3. Alternative writhe counts available in the skein (10 for T_{3,5}, 3 for e⁻, 7 for the residue)
    used as the framing exponent: predict all miss by more than 1 %.

## What stays assumed

A1. |f(ν̄)| = 1, the minimal framing that distinguishes ν from ν^σ (F2 does not state it).
A2. The framing factor of the emitted antineutrino multiplies the released energy (placement).
