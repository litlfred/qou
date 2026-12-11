# The inner `γW` box of neutron decay: scope audit (qou-serz)

Bean `qou-serz` (lead from `qou-j0m5`; related `qou-jbnv`, `qou-j0m5`). Lean:
`folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/NeutronInnerGammaWBox.lean`.

## Literature

- Marciano and Sirlin, PRL 96 (2006) 032002: the universal inner correction
  `Δ_R^V = (α/2π)[3 ln(M_Z/m_p) + ln(M_Z/M_A) + 2 C_Born + A_g] + …`, with the
  hadronic `γW` box as the dominant uncertainty.
- Seng, Gorchtein, Patel, Ramsey-Musolf, PRL 121 (2018) 241804, arXiv:1807.10197:
  the dispersive form `□^{VA}_{γW} = (3α/2π) ∫ dQ²/Q² · M₃⁽⁰⁾(1,Q²)/(1+Q²/M_W²)`,
  with the first Nachtmann moment of the isoscalar parity-odd structure function
  `F₃⁽⁰⁾`; result `Δ_R^V = 0.02467(22)` (later `(27)`).
- Cirigliano et al., PRL 129 (2022) 121801, arXiv:2202.10439: the axial correction
  `δ_RC^λ` to `g_A`, in an EFT with low-energy constants.
- Hayen, PRD 103 (2021) 113001: the same split for `g_A`, with the Born part made explicit.

## Corpus grep

`γW`, `F_3`, `Δ_R`, `inner radiative`, `box` over `folio/`, `docs/`:

- `observations/neutron-lifetime-weak-bridge.md`: `(1+Δ_R^V)` is an input of the
  rate law, not of the model (owner card 2026-12-04).
- `observations/neutron-outer-radiative-dressing.md`: "The inner correction
  `Δ_R^V` is not included."
- No `.lean`, `.ts` or probe produces a structure function, a `γW` interference,
  or a photon line attached to the `B₃(ℂ)` weak vertex. Other hits are unrelated
  (photon-word selection, gap campaigns).

## Result: scope-(a) negative

The corpus has no object producing `F₃⁽⁰⁾(x, Q²)` or photon exchange at the weak
vertex, so the box cannot be derived from the model at present. Importing
`Δ_R^V = 0.02467(27)` would be fitting (`qou-jbnv`) and is not done.

What is formalised (no instance, no measured value):

- `gammaWBox`, `nachtmannM3`: the dispersive formulas for a given `F₃`.
- `nachtmannWeight_one`: the weight is `3/4` at `r = 1` (Bjorken limit).
- `gammaWBox_add`, `box_split`: additivity in `F₃` (Born plus inelastic).
- `InnerGammaWBoxClass`: the identification `box = gammaWBox α m_N M_W F3` for a
  model `F3`. The class has no instance.

`δ_RC^λ` is open with no class: its EFT form carries low-energy constants with no
corpus counterpart.

## What would close it

A model `F₃⁽⁰⁾` from the `B₃(ℂ)` weak vertex (an isoscalar vector current times
the axial weak current, both from the model), integrable in the sense of
`gammaWBox_add`'s hypotheses. Then an instance of `InnerGammaWBoxClass`, and a
probe that evaluates `gammaWBox` as an exact cut.
