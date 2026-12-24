# The pion-cloud part of the photon correction to the axial coupling

**Date:** 2026-12-24. **Pre-registration and probe:**
[`computations/probes/beta_axial_pion_cloud/`](../../computations/probes/beta_axial_pion_cloud/PREREGISTRATION.md).
Nothing is adopted. No scored value and no paper text changes.

## Result

The conjecture `conj:inner-gamma-w-radiative-box-beta-shift` keeps only the elastic part of the photon correction to
g_A, 0.31 %. The published calculation has a larger part, from pion loops that see the mass difference of the charged and
the neutral pion. The model has no term for it. At next-to-leading order, and with two cited approximations, that term
needs one quantity the model does not derive: **the mass difference of the charged and neutral pion.**

## Literature

- Cirigliano, de Vries, Hayen, Mereghetti, Walker-Loud, PRL 129 (2022) 121801,
  [arXiv:2202.10439](https://arxiv.org/abs/2202.10439), equations 7, 8, 13, 27: total 1.4 to 2.6 %, with an unknown
  counterterm set to zero.
- Tomalak, Yang, [arXiv:2603.08596](https://arxiv.org/abs/2603.08596): a later evaluation, total 3.5(2.1) %, or 5.6(0.7) %
  without the lattice input. The spread comes from the pion-nucleon constants c3 and c4.

## The reduction

Write D for m²(π±) − m²(π⁰), and Δ for m_Δ − m_p. The published term is
`(α/2π) · Z_π · 4π m_π · [c4 − c3 + 3/(8m) + 9 g_A²/(16m)]`, with `D = 2e²F²Z_π`.

1. The fine-structure constant cancels: the prefactor is `m_π D / (4π F²)`.
2. With the corpus relation `4πF = m_p g_A`, the constant F cancels too.
3. With the Δ resonance alone and SU(4) coupling (cited approximation), `c4 − c3 = 3 g_A²/(4Δ)`.

What is left is

`δ = (4π m_π D / m_p²) · [ 3/(4Δ) + 9/(16 m_p) + 3/(8 m_p g_A²) ]`.

It is positive exactly when the charged pion is the heavier one, so it can only shorten the lifetime. It hardly depends
on g_A.

## Values

| Pion mass difference used | δ, 5/3 coupling | δ, shared-G coupling | Lifetime change |
|---|---|---|---|
| measured (comparison only) | 0.858 % | 0.857 % | −1.40 %, −1.41 % |
| typed crossing (16.5 % of the measured one) | 0.142 % | 0.142 % | −0.23 % |

| sum rule with the corpus vector scale (added after the first run) | 0.965 % | 0.963 % | not stated: see below |

With the measured difference the two inner-box lifetimes, after the elastic factor, would move from 890.8 s to about
878 s and from 874.2 s to about 862 s. That puts the first near the measured 878.4 s and the second further away. This is **not evidence for the
5/3 coupling**: the leading-order term below is left out, and its size is of the same order.

## A second route to the pion mass difference (added after the first run, so not pre-registered)

The photon loop on a charged pion is a classical sum rule (Das, Guralnik, Mathur, Low, Young, PRL 18 (1967) 759; form as in
[hep-ph/9806385](https://arxiv.org/abs/hep-ph/9806385), equations 3.14 to 3.17):
`D = (3α/4π) · (F_ρ²/F²) · m_ρ² · log(m_a²/m_ρ²)`. Two premises finish it:

- `F_ρ² = 2F²` (the KSRF relation, cited). With the two Weinberg sum rules this forces `m_a² = 2 m_ρ²`.
- `m_ρ² = (2/3) m_p²`. This is written as a constituent scale in
  `computations/eightfold_way/cottingham_and_type_b_np_split_probe.py`. No theorem or conjecture was found for it.

Then **`D = (α/π) · log 2 · m_p²` = 1417 MeV²**, against 1261 MeV² measured (12 % high). The measured value was known when this
was worked out. It is a lead, not a derivation, because both premises are assumed.

## What is still not derived

| Input | Status |
|---|---|
| D, the pion mass difference | Not derived. The [typed-crossing audit](2026-12-01-pion-splitting-typed-crossing.md) gives 16.5 % of it, under a rule for antiquarks that no definition states. The sum-rule route above rests on two premises. A derivation inside the model needs a photon coupling to a charged two-strand word, which the model does not define. |
| Leading-order term | Its logarithm is 0.26 to 0.62 % for a scale of 0.5 to 1 GeV, and its counterterm is unknown in the literature as well. |
| Δ-resonance values of c3 and c4 | A cited approximation. It gives c4 − c3 = 4.0 to 4.1 per GeV; fits to pion-nucleon scattering give larger values. |
| `4πF = m_p g_A` | A corpus relation used as a premise here, not proved here. |

Whether the elastic part and the unknown counterterm overlap is also open, so the two parts must not be added
in a scored row.

## Checks

- The code reproduces the published range 2.4 to 5.7 of equation 7. The paper does not state its pion mass. The average
  over the three pions reproduces both ends; the charged mass alone gives 2.36 and 5.64. The pre-registration did not
  fix this choice, which was made after the first run stopped at the check.
- The form without α and F agrees with the published form to 50 digits.

## Next step

The same missing object blocks this term and the photon addend of the kaon-to-pion mass ratio: a photon vertex on a
charged two-strand word. Deriving it would serve both.
