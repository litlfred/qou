# Preregistration: is the wrong exchange sign forced for every junction word that is the identity at q = 1?

**Date:** 2026-12-04 · **Gap A** of `docs/audits/2026-12-03-binding-gap-map-and-bond-exchange-sign.md` ·
owner, verbatim (thread "Test p-shell exchange sign on 14C", 06:18–06:21Z): *"can you derive? work gap A"*,
*"lean prove what you can. work theorem"*. Committed before the probe.

## Why this question

The bond-letter search (`docs/audits/2026-12-03-bond-letter-comparison.md` §7–9) found that, up to 10
junction vertices, every word that passes reading 3 on the whole interval (1, q₀] is the identity at
q = 1, and that V(2)³, the ruled letter, then carries its interface exchange only at order h³ and with
the wrong sign. If **every** identity-at-q=1 junction word has the wrong (or zero) sign at its leading
order, then gap A is not a search problem: inside the current rules (junction alphabet, reading 3 on
the whole interval) the wrong sign is forced, and closing it needs a rule change.

## Literature (checked first)

- Kohno, *Monodromy representations of braid groups and Yang–Baxter equations*, Ann. Inst. Fourier 37
  (1987) (held: `library/kohno1987-aif`); Drinfeld–Kohno theorem (review held:
  `library/arxiv-math-0205185v1`): the R-matrix representation of the braid group at q = e^{ħ/2} is
  the monodromy of the KZ connection. For a **pure** braid (identity permutation) the expansion in ħ
  starts at the order of its lower-central-series degree, with leading term a Lie polynomial in the
  infinitesimal pure-braid generators t_ij (Kohno 1985). So the leading order k ≥ 1 is a property of
  the pure braid, and the leading coefficient is a nested commutator when k ≥ 2.
- No corpus result on the sign of that leading term in the interface isospin channels (grep of
  docs/audits, computations/probes).

## Method

Reuses the operators of `edge_isospin_channels` (Jimbo Ř, convention-D quantum trace, U_q Casimir
projectors) exactly as `bond_letter_classical_exchange` does: r_T(X) = tr_q(G_T X)/tr_q(G_T) with
G_T = Π_T P_A P_B F, F = V(0)³V(3)³. All junction words w ∈ {V(1), V(2)}^L, L = 1..10, whose q = 1
permutation is the identity. Evaluate 1 − r_T at h = 10⁻⁶ and h = 10⁻⁸ (mpmath 80 dps); leading order
k from the ratio; leading coefficients a_T = (1 − r_T)/h^k.

## Predictions

- **T1.** Every identity word has leading order k ≥ 3 (k an integer to 10⁻³).
- **T2 (the theorem target).** Every identity word has a₁ ≥ a₀ at its leading order (r₁ ≤ r₀: wrong
  or zero sign, never the physical sign). Expected to hold; a single physical-sign word refutes the
  forced reading, and then gap A has an identity-word candidate to test against reading 3.
- **T3.** Every identity word's leading vector (a₀, a₁) is a non-negative multiple of (1/3, 5/9),
  the q = 1 swap ratios (to 10⁻⁴ relative).

If T2 holds, the next step is a proof: the leading term is −c·(interface exchange) with c ≥ 0.
