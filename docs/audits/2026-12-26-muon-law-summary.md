# The muon law: what is proved and what is assumed (2026-12-26)

The law m_μ/m_e = Vol(4₁)/ħ², with ħ = 1 − 1/q, follows exactly from three assumptions and two readings of what a mass is. The paper does not
force any of the three assumptions, so the law is conditional and not derived. Here 4₁ is the figure-eight knot, whose complement comes from the
connector between the muon word and the electron word. The vacuum ring is the ring on two letters u, v with uv = q·vu.

## What is proved in Lean

| Result | Where |
|---|---|
| A state dressed freely by the vacuum ring has 1/ħ² times its undressed mass, if the mass is additive and each letter weighs 1/q | `MuonPoleFromVacuumRing.lean` |
| A symmetric dressing of a singlet is free or cut off at one level | `MathlibExt/QuantumPlaneIrreducible.lean` (`singlet_free_or_cutoff`) |
| If a letter can always be added to a state, there is no cut-off | same file (`singlet_free`) |
| If the mass is additive over geometric pieces and never falls when the volume grows, it is a constant s times the volume | `MuonVolumeFromAdditivity.lean` (`mass_proportional_volume`) |

Together they give m_μ = s · Vol(4₁)/ħ². That the undressed muon is a singlet is a short written argument from `def:mass-identity`, not Lean.

## What is assumed

| Assumption | Why the paper does not force it |
|---|---|
| A vacuum letter can always be added | a cut-off at every level is consistent with the other conditions (`exists_cutoff`) |
| The mass is additive over geometric pieces and never falls when the volume grows | additivity (N18) stops at prime knots, and 4₁ is prime (`exists_extensive_mass`) |
| s = m_e, so the electron is the unit | every other condition still holds when s changes (`scale_is_free`), and the electron's own connector has volume 0 |

The two readings are that the mass is additive over the parts of a state, and that each letter weighs 1/q.

The second and third assumptions can only be tested together. With s free, any muon mass is a multiple of one volume. A second particle with a
hyperbolic connector and the same s would test the second assumption alone. No such law is known.

## The gap

The 211 ppb gap cannot be used to fix s. Changing s by that amount would remove the gap by construction and explain nothing. Under the three
assumptions the law is exact, so it leaves no room for a small correction. An explanation needs a rule that fixes s without the measured muon mass,
a reason for a cut-off at one particular level, or a change on the proton side, which sets q.

## What is ruled out

- `def:mass-identity` as the source of the volume: its ratio for the muon word is at most 1 for q ≥ 1 (`ringRatio_le_one`).
- One rule for all pairs of leptons: it would give the electron a ratio of 0 to itself (`no_rule_for_all_pairs`).
- Five non-perturbative corrections of 4₁, each too small or too large by a factor of 1,900 or more (PR 19748).
- The ten level cut-offs already in the theory (PR 19768).

## Notes behind this summary

`2026-12-26-muon-premise-from-resolution.md`, `-muon-volume-as-residue.md`, `-muon-residue-forced-by-gluing.md`,
`-muon-free-dressing-from-symmetry.md`, `-muon-electron-as-unit.md`, `-muon-sum-over-tetrahedra.md`, `-muon-nonperturbative-sectors.md`. The
literature is listed in each.

**Later the same day:** the remaining leads were tested in `2026-12-26-muon-remaining-leads.md`. The tau connector is a second hyperbolic state, and the law with the same s fails
for it.
