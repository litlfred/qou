# Does main relate the contact form's unit to a mass? (2026-12-26)

Follows `prop:gravitational-coupling-scale`: Newton's constant needs a value of κ/c and the unit of θ in terms of a mass. This note takes the
second. The tests were written down before the audit and the Lean. No measured mass and no measured G is used.

## Answer

**No. The unit of the contact form is free of every mass on main.** Lean: `QOU/Gravity/ContactUnitAndMassUnit.lean`.
It is also a different missing premise from the scale s of the muon law m_μ = s V/ħ².

## What main says

100 blocks mention both the contact side (contact form, Reeb, Webster, Fefferman) and a mass; 29 do so in one sentence. They were found by
a text search of the paper's Markdown, without the introduction and the notation chapters, so a relation worded differently could be missed. The 29 passages
were read, and the matching lines of 21 of the other blocks, chosen by title. The ones that could join the two units:

| Block | What it says | Verdict |
|---|---|---|
| `def:mass-identity` | the mass is an element of R | no contact form, no metric |
| `prop:no-free-scale` | with ħ and c fixed one unit remains; Cal_e fixes it | says nothing about θ |
| `conj:braid-boost-inertial-equivalence` | inertia of a braid class = its ring mass | would join them; a conjecture, and its Reeb-clock route fails (below) |
| `rem:madelung-fluid` | chart in which one Reeb step has length ħ_q and the rest energy is 1 | "the mass is fixed by the chart" |
| `rem:meridian-exceptional-divisor-note` | one knot operation takes ħ/(m_e c²) | takes m_e as the calibration; not derived |
| neutron–proton (Cottingham) blocks with a Reeb radius | a length ħ/m_p times a function of q | "Reeb" names a q-factor there, not the contact form |

## The counterexample

Multiply the contact form by μ and keep every mass. The trace equation still holds, with μ²κ for κ, and m²ℓ becomes μ m²ℓ, where ℓ is the
contact unit, a length squared (`ratio_moves`). So the relations do not determine m²ℓ.

## Same premise as the muon's s?

No. The two scalings act separately: with the contact side fixed, the masses can be multiplied by any ν, and with the masses fixed the contact
form by any μ (`contact_unit_free_of_mass_unit`). Setting s = m_e fixes the first and leaves the second free, and conversely.

One premise would settle both: every mass is its ring value times one common unit. **It contradicts the muon law.** The ring values of
T(2,2) and T(2,4) are 1 + p² + p⁴ + p⁶ and p² + p⁴ + p⁶ + p¹² up to a common factor, with p = 1/q, in the orientation used by
`def:mass-identity`. For q > 1 their ratio gives m_μ ≤ m_e, while V/ħ² > 1 because V > 1 (`one_unit_excludes_volume_law`).

## Rules that could fix the contact unit

1. **Reeb clock, kinetic coefficient.** Rescaling θ multiplies it by one constant for all states. The conjecture block records that its ratio to the ring
   mass depends on the state, so no choice of unit repairs it (`no_common_scale`).
2. **Contact form as a time.** With ħ and c fixed a time has weight 1 and the Fefferman metric, a length squared, has weight 2. θ cannot be
   both without a further constant (`clock_and_metric`).
3. **Reeb step = Compton time.** In the chart of `rem:madelung-fluid` action is ħ_q, a Reeb step is ħ_q and the rest energy is 1, so a Reeb step is
   the Compton time of whatever has rest energy 1. If that is read as "a state with ring mass 𝔪 has rest energy 𝔪", then

       one Reeb step = 𝔪(e) · ħ/(m_e c²),   𝔪(e) = (q⁴ + 1) / (q⁴ (q² + 1)).

   This is hand algebra, not Lean, and it is a premise: it is the braid-boost conjecture for the electron in that chart, plus ħ_q = ħ. If a knot operation is taken to be a Reeb
   step, it disagrees with the meridian remark, which has 1 in place of 𝔪(e): the two agree only for q⁶ = 1. It must be assumed for the electron alone, by the previous section.

None of these is adopted. Even with the contact unit fixed, κ/c is still open, so rule 3 would not give Newton's constant.

## What would change this

A definition of a boost, or of any mass, on the contact side that does not mention the ring mass, together with a proof that the two agree on the
electron.
