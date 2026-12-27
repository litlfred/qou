# Nucleon motion from the lattice of N64 (2026-12-27)

**Beans:** `qou-v0gn`, `qou-cojh` (both stay open). **Issue:** #20379. **Scope:** Lean and this note. No paper text, number, scorecard row or named choice changes. Measured values appear only in
section 5, as a comparison.

**Lean:** `MathlibExt/HistoryLattice.lean`, `MathlibExt/CompositeBoost.lean`. No `sorry`; axioms at most `propext`, `Classical.choice`, `Quot.sound`.

## Verdict

**Conditional on the two assumptions below**, the hop of one strand between neighbouring places is fixed, and a nucleon that moves slowly has energy E0 + p^2/(2M), with M its rest energy over c^2.
Neither assumption is derived.

## What is assumed

1. **N64**, a named choice of the paper: one strand is a field on the lattice A4* in four dimensions, and the field equation is "Laplacian = mass term".
2. **The reading (litlfred, card tap 03:02:13Z, for nucleon motion):** "In the lattice of N64, one of the five coordinates is time, and the other four give space." N64 does not name a time direction, and no theorem identifies
   its space with spacetime. Reason for the choice: the symmetry group S4 of a coordinate direction acts irreducibly on the three directions left over, so motion is the same in every direction of space (by hand).
   With time across a root wall instead, the energy of motion depends on direction, by a relative amount of about (ln q)^2/2 (by hand, agrees with a numerical check).

**Relation to the ruling of 04:22Z the same day ("One coordinate for all four").** That ruling makes the x5 of N64, the coordinate the proton match singles out, and two others one coordinate, and assigns the proton's three strands and
its axis to the other four. It also says that N64 as written does not call this coordinate time. If the time coordinate here is taken to be that same x5, the four links of section 1 are the three strands and the axis. That
identification has not been ruled on, and nothing below uses it.

## 1. Space and time on this lattice: histories on four links

A point of A4* is five whole numbers, up to adding the same number to all. Set the fifth to zero. Then **every point is exactly one count of how often each of four links was used** (`exists_unique_history`).
- The clock is the total count: using one of the four links is one tick (`clock_link`, `clock_history`).
- Two points are at the same time exactly when their difference is a loop current on the four links, with sum zero (`same_time_iff`).

So the places at one time are the face-centred lattice of N47, and one tick moves along one of the four links. The fifth link is four ticks at the same place (`clock_fifth`).


## 2. The rule for a hop, for one strand

Let z be the factor per tick, and s_i the phase of link i, with product 1. The field equation is

    z^4 + z^-4 + sum_i ( z^-1 s_i + z s_i^-1 ) = 10 + 2 (q + 1/q - 2)

The sum over i is the hop: each of the four links with the same weight (`symbol_split`). Nothing is free in it. The mass term is the one of N64, in the units where the layer equation has pole q.

**So the hop between neighbouring places for one strand is fixed, given the two assumptions.**

This is not excluded by the earlier no-go for one number per link: that was for an equation of first order in time. This one also has the z^4 term and both signs of the tick.

## 3. The boost relation for one strand

For small phases the hop part is a multiple of the sum of a_i^2, the same in every direction (`hop_quadratic`). So E^2 = (rest)^2 + p^2 at long wavelength, with corrections of second order in the spacing, as N64 says.
Checked numerically at ln q = 0.1: the inertia equals the rest energy to 0.2 percent, and the rest energy per tick is ln q / sqrt 10 to 0.01 percent, which is the ratio of the two layer spacings.
Across the walls of a root the hop shifts the pole exactly by (z - q)(1 - 1/(q z)) = hop term (`pole_shift`).

**So for one strand the boost relation is derived from N64 at long wavelength.** It is no longer a separate assumption there.

## 4. A nucleon, or any bound state

**The binding force is not needed for the boost relation** (`composite_boost`). Take any operator of the lattice theory that is unchanged by the lattice symmetry S5: one strand, or a word of three. Its
inverse two-point function has a value at zero momentum and second-order coefficients c_ij. A particle is a zero of it. Split the momentum into a space part a (four entries, sum zero) and a time part w. If the particle at rest is at w0,
then at second order

    sum_i a_i^2 = 20 (w0^2 - w^2)      (`composite_boost`)

With w = iE this is E^2 = E0^2 + p^2/20, where 1/20 is the squared length of one tick. The proof uses the symmetry only (Schur's lemma, as in `thm:bring-s5-isotropy-and-lattice-greens-pole`). No detail of the force enters.

What it rests on:
- N64 and the choice of time (above), and that the force has the symmetry of the lattice.
- **Second order.** The first term that can break the relation is of fourth order, sum of k_i^4, because the cubic term changes sign under k to -k. Terms in powers of sum k_i^2 do not break it (by hand). So it is a long-wavelength statement, as N64 is.
- That the three-strand word has such a pole, that is, that a nucleon exists in the theory. Its rest energy E0 is taken as given, and is not computed here.

**So for slow motion the energy of a nucleon is E0 + p^2/(2 E0/c^2). The size K left open before is fixed by the rest energy.** Momentum needs no extra statement: p is the phase per place.

Still not derived: the shape of the motion at distances near the spacing of N64, which does depend on the force.

## 5. A consequence for the spacing (comparison with measured masses)

Suppose the nucleon spacing d is a multiple of the layer spacing a of N64, d = 2 m a. If nucleons sit on neighbouring places of the slice above, m = 1. With d = 3/2 pion lengths (N47), the inertia divided by the rest energy, which must be 1, is:

| m | nucleon as one field | as three free strands with equal shares |
|---|---|---|
| 1 | 15.2 | 1.56 |
| 2 | 2.5 | 1.13 |
| 5 | 1.18 | 1.019 |
| 10 | 1.04 | 1.005 |
| 20 | 1.01 | 1.001 |

So with m = 1 a nucleon would not have the boost relation, in either case. **The lattice of N64 must be finer than the lattice of nucleons, or the two are not the same lattice at all.** Then neighbouring nucleons are not one hop apart,
and motion between them is close to the long-wavelength form p^2/(2M). The value of m is not derived. The table is a comparison and must not be used to choose m.

## Literature

A crystal as the space of currents of a finite graph is standard (Kotani and Sunada; Baez, *Topological Crystals*, arXiv 1607.07748). That a lattice action with enough point symmetry recovers rotation and boost symmetry at long
wavelength is standard in lattice field theory; A4* is used there for its S5 symmetry (Catterall, Kaplan and Unsal on lattice supersymmetry). Cited from memory and not reread for this note. Nothing here is claimed as new mathematics.
In this repository: `thm:bring-s5-isotropy-and-lattice-greens-pole` proves the isotropy that section 4 uses.
