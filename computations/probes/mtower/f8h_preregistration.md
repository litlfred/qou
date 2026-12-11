# F8h pre-registration: bar covariance of the v_weak fixed point

Written 2026-12-01, before computing. The lead assigned F8h after the owner said "Assign siblings"
(owner-rulings row 2026-12-01, "Assign siblings to the open dashboard rows"). ACCURACY.md Category 4
lists v_weak at −29.37 ppb (−0.11σ), Conditional. The open dashboard item is the "v_weak
bar-covariance check".

Corpus: the formula is in
`knots-particles-confinement/electroweak-higgs-torus-link-triplet.md` item 1, and the probe is
`computations/probes/electroweak_bring_schwinger_bridge_probe.py`:

    1/α_v = T_EW(q) − α_v·H·(1 − ħ_q²·α_v),
    T_EW = q·([2]/2)·[4][6][8] + 1/π,   H = [2]/(8π),   ħ_q = 1 − q⁻¹,

where [k] = (q^k − q^{−k})/(q − q^{−1}) is the balanced integer. The block's scope note lists four
choices that are not derived: the tree prefactor q·[2]/2, the 1/π counting rule, the loop sign, and
α_v = m_p/v.

Bar involution: q ↦ q⁻¹ (BarCovariance.lean, O1).

Fixed now:
- Ingredients, checked symbolically: [k], [2]/2, H and 1/π are bar-invariant. The prefactor q goes
  to q⁻¹, and ħ_q = 1 − q⁻¹ goes to 1 − q.
- Variants, all evaluated at the proton-pinned q₀ with the same cubic root (the positive root near
  1/T_EW):
  - V0: the formula as written. It must reproduce −29.37 ppb.
  - Vbar: the bar image (tree prefactor q⁻¹, ħ → 1 − q).
  - Vsym-tree: prefactor q → [2]/2 (the bar-even dressing), loop unchanged.
  - Vsym-loop: ħ_q² → h² (h = q − q⁻¹; the block's skein-contraction term), tree unchanged.
  - Vsym: both bar-even replacements together.
- Report N_v and ppb vs v_exp/m_p (G_F, PDG 2024, as in the corpus probe), and σ_{G_F}.

Decision rule:
- If every ingredient is bar-invariant: "bar-covariant", DERIVED.
- Otherwise: "not bar-covariant". The bar-breaking pieces are named. The V0 − Vbar gap is reported
  as the size of the breaking.
- The bar-even variants (Vsym*) are reported, not selected. Choosing one because it is closer to
  experiment would be fitting. Which condition keeps v_weak Conditional is answered from the
  ingredients, not from the numbers.
- Lean: prove the ingredient bar identities over a field (sorry-free), so the verdict does not rest
  on the probe.
