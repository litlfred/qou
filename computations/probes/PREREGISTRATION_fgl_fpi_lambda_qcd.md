# Preregistration: formal-group-law coordinates as f_pi/m_p, and Lambda_QCD/f_pi

Date: 2026-12-13. Bean qou-jpyb. Owner, 14:02Z: *"use formal group laws for Lambada_QCD, F_pi?"*

## Corpus input

`prop:aether-parameter-formal-group` and `def:hyperbolic-coordinate`: q0 has three
formal-group coordinates, all bar-odd or group-like and all vanishing at q = 1:
- hbar_q = 1 - 1/q (multiplicative law s + t - st),
- s = hbar_{q^2} = 1 - 1/q^2 (the same law, coordinate of Q = q^2),
- o = (q^2 - 1)/(q^2 + 1) = tanh(ln q) (hyperbolic law (x + y)/(1 + xy)).
Also listed for completeness, not group coordinates: h = q - 1/q, and ln q (the common
logarithm, rapidity).

## Reading tested (a reading, not a premise of any proof)

R-fpi: f_pi = m_p * c(q0), with c one of the coordinates above. Motivation: in chiral
perturbation theory f_pi is the scale of the coset coordinates; a group-law coordinate is
dimensionless and must be multiplied by a unit, and the corpus's hadronic unit is m_p.
The m_p unit is itself a choice (CAL-2); the m_pi unit is reported as a second arm.

## Rule (fixed before the run)

1. Compute every c(q0) at the proton pin, both units, mp.dps = 60.
2. Comparison column only: f_pi ~ 92.2 MeV (physical, 1/sqrt2 convention, PDG) and the
   chiral-limit F ~ 86 MeV (FLAG). Report percent gaps for every row. Nothing selected.
3. Lambda_QCD/f_pi: report the corpus Lambda^(3) = (q0^2 + 2) m_p/[3]^2 divided by each
   row's f_pi, beside the lattice ratio from ALPHA (Lambda^(3) about 341 MeV over f_pi),
   as a comparison only.
4. A row near data is recorded as a near-match of a reading, never Derived: the
   identification f_pi <-> coordinate has no proof and the unit is chosen.

## Honesty note

The corpus already uses f_pi = hbar_q m_p as one arm of a nuclear-force menu
(`computations/nuclear/deuteron_triton_coupled_tensor_probe.py`), and I knew before
writing this that hbar_q m_p is near 93 MeV. That is why every coordinate and both units
are reported, and why a near-match cannot promote anything.
