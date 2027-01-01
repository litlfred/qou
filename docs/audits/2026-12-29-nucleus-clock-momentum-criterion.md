# The clock momentum of a nucleus: what would count as a derivation (criterion, before any comparison)

Date 2026-12-29. Bean qou-cojh. Follows `2026-12-28-ladder-spacing-derivation-criterion.md` (route B) and
`2026-12-26-two-nucleon-hamiltonian-levels.md` §5. Committed before anything is compared.

`def:categorical-hamiltonian` gives one canonical Hamiltonian, evaluated at a clock momentum Π. The value of Π for
a nucleus is not stated. A derivation of it must satisfy all of:

- **C1 Source.** Π follows from axioms, definitions or proved results on main (or a named choice already in the
  N/F tables), with no new constant and no measured value.
- **C2 Object.** It fixes the momentum conjugate to the clock of the canonical Hamiltonian, for a bound nucleus as a
  whole, not for one strand or a free particle.
- **C3 Mechanism.** It names the principle that fixes Π (a symmetry, a stationarity or normalisation condition, a
  constraint from the definition of a state) and proves that the principle selects that value.
- **C4 Uniqueness.** Some other value of Π violates the premises.
- **C5 No selection by outcome.** The known level order of two nucleons (isospin 0 below isospin 1) and every score
  are not used to choose.

If no statement on main meets C1–C4, the answer is that the axioms leave Π free. That is shown by two models that
satisfy every axiom used and differ in Π, or by an equally clear argument, and then the work stops.

"Which pairs count" is settled by the same work only if the principle that fixes Π also fixes the set of pairs that
the energy sums over. Otherwise it is recorded as separate.

## Result (written after the criterion was committed, ff1359660b)

**The axioms leave Π free.** The conditions of `def:quantum-observable-universe` do not mention a Hamiltonian, a clock
rate or a momentum. Π enters only as the argument of H_can, and the definition then evaluates at Π = 2a₂ ("unit
canonical clock momentum") as a chart convention. Two consistent models: the same universe, with energies read at
Π = 2a₂ or at Π = 2a₂ + a₁. Every axiom holds in both, since none refers to Π, and `TwoNucleonHamiltonianLevels`
shows that the two readings give different isospin level orders. So Π is not fixed by the axioms (C4 fails for every
value).

Symmetries already on main, checked against C3:

- **Thermal circle (KMS).** It does not reach the clock. `def:reeb-thermal-circle` says the modular step is a second
  circle, after transcription, and that the clock (the twist, `def:categorical-time`) "carries no temperature".
- **The integer clock.** The clock is the homomorphism ℤ → Aut(id), n ↦ θⁿ. Its iterates are steps, φ_uᵏ = φ_{uᵏ}.
  But the rate ω of H_can scales the derivation linearly, and ξ_{uᵏ} ≠ kξ_u. So an integer turn count is not a value of ω.
- **Rescaling ω.** No symmetry of L_clock(ω) = a₂ω² + a₁ω + a₀ fixes ω unless a₁ = 0. Clock reversal ω ↦ −ω would
  need a₁ = 0, and the reflection τ ↦ −τ on main belongs to the thermal circle, not the clock.

**What would fix it: one premise, built from main's definitions** (`QOU/Nuclear/ClockRateReebStep.lean`, compiles):

> P (on-shell rate): the clock rate of a physical state is one at which the scaled Reeb contraction is still the
> derivation of a Reeb step.

`scaled_is_step_iff`: if u ≠ 1 and weights 1 and 2 occur, ωξ_u is the derivation of a step exactly when ω = 0 (the
trivial clock) or ω = 1. So P fixes ω = 1, that is Π = 2a₂ + a₁, and the energy is the velocity form L₂ − L₀
(`rate_one_is_velocity_form`). `unit_momentum_rate_off_step`: the unit momentum Π = 2a₂ is on-shell only if a₁ = 0
or a₁ = 2a₂, so under P the definition's own evaluation point is off-shell whenever the gyroscopic term is present.

P is not on main. Owner card 2026-12-29 08:23Z: "Keep it open, record the premise". P stays a recorded candidate.

**Consequence under P, reported and not used to choose (C5).** By `2026-12-26-two-nucleon-hamiltonian-levels.md`,
at L₂ − L₀ an isospin-1 pair lies below an isospin-0 pair on both levels. That audit's other open items (which level a
nucleus occupies, the norm of its state, spin independent of isospin) are still open, so this is not yet a prediction
of the deuteron.

**Which pairs count.** P concerns only the clock. It says nothing about which pairs the energy sums over, so that
item stays open and separate (`BondEnergyPerContact`).
