# Preregistration: a temperature-weighted mixture of bond placements (bean qou-6ldx)

Written and committed before `probe.py` exists.

## Question
PR 20743 weighted all lowest-energy bond placements equally. That mixture does not split a
nucleon's bonds evenly: surface bonds are used more. Does any other natural weighting
give the even split? The natural one is a temperature (Boltzmann) mixture over every
placement with at most three bonds per nucleon, each weighted x^(number of bonds) with
x = e^(β·ε) and equal bond energy ε.
- x → ∞ is the PR 20743 mixture (3-factors only).
- x = 1 counts every placement equally.

## Literature checked first
- Heilmann and Lieb, *Theory of monomer-dimer systems* (1972): the matching polynomial
  has only real roots, so occupation varies smoothly with x and there is no phase
  transition on a finite graph.
- The b-matching generalisations are in Schrijver (2003), ch. 31–33.
- Neither source says anything about an even split on a given graph; that is what this
  run measures.

## Method
- An exact edge-ordered dynamic programme computes the placement polynomial P(x) with
  integer coefficients, and for each bond e the polynomial P_e(x) of placements that
  use e.
- The occupation of e is P_e(x)/P(x), evaluated exactly as a Fraction at
  x ∈ {1, 2, 4, 16, 256}.
- The PR 20743 3-factor fractions are the x → ∞ limit.
- The even split for nucleon v of degree d is the same occupation on all d of its bonds.
  The probe reports, for each x, the largest spread (max − min occupation over one
  nucleon's bonds) over all nucleons.

Nuclei: ⁸Be, ¹²C, ¹⁶O. ⁴He is K4, where every bond is equivalent and the split is even
trivially.

## Predictions
- **T1.** At no tested x is the spread zero in ¹²C or ¹⁶O: no temperature gives the even split.
- **T2.** The spread grows with x (colder means more uneven), from x = 1 to the x → ∞ limit.
- **T3.** Surface bonds (between low-degree nucleons) stay the most occupied at every x.

A failed prediction is reported as failed. Scope (a): equal bond energies, production
cluster. Nothing wired.
