# Is a generation label an invariant of the joint SU(2) / Bring structure? (2026-12-05)

Owner message (voice-dictated, 2026-12-05): generations are missing; probably a symmetry or
invariant that acts neither on SU(2) alone nor on Bring's surface alone, but on the two together,
where a deformation / rotation between them already exists. Reading used: look for a
generation-carrying invariant on the pair (SU(2) or U_q(sl2) on one side, Bring's S5-curve on the
other). Feeds N5 (even ladder T(2,2g) versus odd windings); nothing here assumes either.

## Short answer

1. The deformation / rotation between the two already exists and is recorded in
   [`2026-12-04-bring-su2-weyl-deformation-duality.md`](2026-12-04-bring-su2-weyl-deformation-duality.md)
   (R9, R10): the cone `Σxᵢ² = 0` carrying Bring deforms to `Σxᵢ² = ε`, i.e. `det M = 1`,
   `SL(2)` / `S³ = SU(2)`. S5 acts through `SO(4) = (SU(2)×SU(2))/±1`; even elements act as
   `M ↦ gMh⁻¹` (A5 via `2 ⊗ 2'`), odd elements swap the two SU(2) factors.
2. **New, exact (probe below):** `V = std(S5)` restricts to the irreducible `4` of A5, and
   `Λ²V = so(4) = su(2)_L ⊕ su(2)_R` restricts to `3 ⊕ 3'`, one triplet per SU(2) factor, Galois
   conjugate over ℚ(√5), swapped by odd elements. So the pair carries **two triplets exchanged by
   parity**: the L/R (chirality) structure (gap G9) and the dimension 3 per factor.
3. Inside one triplet, a generation label is **not an invariant**, it is a choice. An order-3
   element acts with eigenvalues `{1, ω, ω²}` (χ₃(g) = 0); an involution with `(1, −1, −1)`, so
   `V4 ⊂ A5` gives three distinct nontrivial characters. A label needs a chosen `Z3` (or `V4`).
   All 10 Z3's are conjugate; `N_A5(Z3) = S3` (order 6) has 3 elements inverting `ω ↔ ω²`. So
   what is canonical is the split **1 + {ω, ω²}** (singlet plus doublet), not three distinct
   labels. This is the corpus `S3 ⊂ S5` branching `3 → 2 ⊕ 1`, seen inside one SU(2) factor.
4. The other candidate is the Prym sector label (`10 = 4+3+3`, `BringPrymRiemannRochGenerations`):
   each nonzero `L ∈ Pic⁰[3]` gives a 3-dimensional sector. That is a torsion / monodromy class,
   but again a **choice of L**; S5 permutes the nonzero classes. It gives the *count 3* (a
   dimension from standard Riemann–Roch), not three labelled generations.
5. **Deformation obstruction (R11):** for `0 < |q| < 1` the only finite subgroups of `SU_q(2)` are
   cyclic (Podleś), so `2I ⊃ A5` is not a quantum subgroup at `q₀ ≈ 1.11`. Items 2–3 hold at
   `q = 1`, `q = −1`, or in the module-category sense at `q = e^{πi/30}` (Kirillov–Ostrik, E8).
   **At the substrate `q₀` no A5 generation label survives**; only `U_q(su2)×U_q(su2)` and the
   antipode parity do.

## Verdict on the three questions

* **Can a generation label be built as an invariant of the joint structure?** Not as stated.
  The joint invariants are `3 ⊕ 3'`, the parity swap (chirality), and the split 1 + {ω, ω²}
  under a chosen Z3. A three-way label needs breaking to a subgroup (Z3 or V4), i.e. a choice.
* **Does it avoid the Froggatt–Nielsen risk?** Partly. Nothing is fitted and no continuous
  parameter enters. But choosing Z3 / V4 / L to get three labels is the same structural move as
  a flavour-symmetry breaking pattern: class (b) risk (choice of object) unless something forces
  the subgroup. Status: **Reading**, not derived.
* **Open:** (a) what would force a Z3 or V4 (a stabiliser of a canonical vector, such as the
  pentad or the electron word, is the natural candidate and is untested); (b) the q-deformed
  replacement of item 3 at generic `q`; (c) whether the Prym sector L is canonical (an orbit
  or monodromy class) rather than chosen.

## Literature (checked first; cited from memory, not re-read this session)

* Modular flavour symmetry: Feruglio, *Are neutrino masses modular forms?* (2017,
  arXiv:1706.08749); Novichkov, Penedones, Petcov, Titov, *Modular A5 symmetry for flavour model
  building* (2018, arXiv:1812.02158): `A5 ≅ Γ5/±1`, generations as a 3 of A5, labels fixed by
  the modulus `τ` (a continuous input; nothing like it is used here).
* A4 / A5 flavour models: Ma–Rajasekaran (2001), Altarelli–Feruglio (2005), Everett–Stuart
  (2009): triplet generations with breaking `A4 → Z3` or `V4` by a vev direction, chosen by hand.
* Froggatt–Nielsen (1979): labels by charges with fitted spurion powers.
* Klein, *Vorlesungen über das Ikosaeder* (1884); Brieskorn–Slodowy for the ADE deformation behind
  the corpus link (cited in the duality audit).
* Podleś (finite subgroups of `SU_q(2)`), Kirillov–Ostrik (E8 at level 28): as in R11.
* No paper linking Bring's curve, the Chevalley slice and `SU(2)` was found (duality audit);
  absence in a search is not proof.

## Evidence

`computations/probes/su2_bring_generation_label/probe.py` (exact ℚ(√5) arithmetic, no floats, no
empirical input), output in `probe.out.txt`: `V|A5 = 4`; `Λ²V|A5 = 3 ⊕ 3'` (multiplicity 1 each,
nothing else); `|N_A5(Z3)| = 6`, 3 inverting elements.

## What this does not do

No Lean class, no scorecard row, no claim that the corpus generations are these triplets. Any
wiring needs a compiled Lean class forcing the subgroup first. N5 is untouched.

## Addendum: does a point-stabiliser force the Z3 or V4? (negative, same day)

Test of the natural forcing idea: choose the subgroup as the stabiliser of a canonical point of
Bring (the pentad or the 4-cycle point), so no choice is made by hand.

* Bring's S5-quotient has signature `(0; 2, 4, 5)` (duality audit, P4; `BringOrbifoldSignatures`),
  so the only point isotropy orders on Σ₄ are 2, 4, 5 with orbit sizes `120/2, 120/4, 120/5 =
  60, 30, 24`. **No point has isotropy of order 3, 6 or a Klein four-group.** Order-3 elements
  act freely (corpus, `EvenLadderMonodromyFixedPoints`), and the order-4 isotropy is cyclic Z4,
  not V4.
* So a point-stabiliser can force Z5 (the pentad `(1,ζ,…,ζ⁴)`, normaliser F20), Z4 or Z2, but
  **never Z3 or V4**.
* Z5 in the triplet `T₁`: `χ(5-cycle) = (1+√5)/2 = 1 + ζ + ζ⁻¹`, so the eigenvalues are
  `{1, ζ, ζ⁻¹}`. This is again `1 + {doublet}`, with the doublet swapped by inversion in F20.
  Same pattern as Z3: a canonical singlet plus a conjugate pair, not three labels.

Verdict: the stabiliser idea does not rescue a three-way label; it reproduces 1 + 2 with Z5 in
place of Z3. Scope (a): this shows point-stabilisers of Σ₄ do not give it, not that no canonical
structure can (the stabiliser of a vector in the triplet, or of a Prym class L, is untested).
