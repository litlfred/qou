# Preregistration — is the degenerate quark crossing the Λ² braiding of one gl₅ tower?

Committed before the probe runs. Scope (a). Nothing is wired. Thread "Derive weak-mixing running period", owner 2026-12-19 15:20Z ("close all derivation gaps").

## Gap
`QuarkCrossingMixedChannels` (PR 15938) proves that the quark crossing `R_W ⊗ R_V` on `W ⊠ V` has a repeated eigenvalue iff the colour and weak Hecke parameters agree (`s = 1`, F8 `a = 3/4`). It does not say why the crossing should be degenerate.

## Lead
At `w = u = q` (Hecke normalisation, eigenvalues `q, −q⁻¹` per factor), the four eigenvalues of `R_W ⊗ R_V` are `q², −1, −1, q⁻²`. For `U_q(gl_N)` with `N ≥ 4`, `Λ²C^N ⊗ Λ²C^N = S_(2,2) ⊕ S_(2,1,1) ⊕ S_(1⁴)` is multiplicity-free with three summands, so the braiding there satisfies a cubic. N37 places matter in `Λ^even 5`, and the quark doublet `Q = W ⊗ V` sits inside `Λ²5` under `gl₃ × gl₂ ⊂ gl₅`. If the quark crossing is the gl₅ braiding of `Λ²5` restricted to `Q`, then `s = 1` follows from N37 plus a single Hecke parameter on `5`.

Literature: Jimbo (1986) for the gl_N R-matrix; Kirillov–Reshetikhin and Bakalov–Kirillov ch. 3 for braiding eigenvalues `±q^{c(λ)}` on multiplicity-free summands (θ ratios); Lyubashenko–Sudbery for q-exterior powers. The corpus places quarks in the Deligne product with independent braidings (`LabelledMassTrace`), and N37 is a convention.

## Method (exact arithmetic, sympy rationals, q = 2 and q = 3/2)
- Hecke check-R on `C⁵ ⊗ C⁵`: `Ř(e_i⊗e_i) = q e_i⊗e_i`; for `i < j`, `Ř(e_i⊗e_j) = e_j⊗e_i`, `Ř(e_j⊗e_i) = e_i⊗e_j + (q − q⁻¹) e_j⊗e_i`. Eigenvalues `q, −q⁻¹`. Colour indices 1, 2, 3 (W); weak indices 4, 5 (V).
- In weight sectors of `(C⁵)^{⊗4}`, take `S = ker(Ř₁₂ + q⁻¹) ∩ ker(Ř₃₄ + q⁻¹)` (`Λ² ⊗ Λ²`), and `B = Ř₂₃ Ř₁₂ Ř₃₄ Ř₂₃` (the braiding of `Λ²` past `Λ²`).
- `QQ ⊂ S`: span of `(Ř₁₂ − q)(Ř₃₄ − q)(w ⊗ v ⊗ w' ⊗ v')`, i.e. the q-wedges `w∧v ⊗ w'∧v'`.
- Sectors: weights `e1+e2+e4+e5` (distinct colours, distinct weak), `e1+e1+e4+e5` (same colour), `e1+e2+e4+e4` (same weak), `e1+e1+e4+e4`.

## Tests and predictions
- T1: the minimal polynomial of `B` on `S` (all sectors pooled) has three distinct roots. Predicted: yes, roots proportional to `q², −1, q⁻²` up to one overall Hecke scalar.
- T2: `B(QQ) ⊆ QQ` in every sector. Predicted: **no**. Weight preservation lets `B` mix `w∧v ⊗ w'∧v'` with `w∧w' ⊗ v∧v'`, both of which lie in `Λ²5 ⊗ Λ²5`.
- T3: if T2 fails, compare the spectrum of the compression `P_QQ B P_QQ` (orthogonal projection in the standard basis is not canonical, so this is reported only as a diagnostic) with `{q², −1, −1, q⁻²}`.
- T4 (control): `R_W ⊗ R_V` built from two independent Hecke Ř on `C³` and `C²` with the same `q`, acting on `(W⊗V)⊗(W⊗V)`, has minimal polynomial with roots `q², −1, q⁻²`.

## Verdict rule
- T1 and T2 pass: the degenerate crossing **is** the restricted gl₅ Λ² braiding, so `s = 1` follows from N37 plus one Hecke parameter. Record it as a Reading with that premise.
- T1 passes and T2 fails: the spectra agree but the quark block is not an invariant sub-object. That is evidence, not a derivation, and the gap stays open.
- T1 fails: the lead is wrong.

## Stop rule
If T4 does not give `{q², −1, q⁻²}`, the Ř convention is wrong. Stop, fix it, and add an addendum before reading T1–T3.

## Addendum 1 (2026-12-19, before running it): all weight sectors
The owner asked whether the test used all strands. The first run used four weight sectors that
each contain two W-indices and two V-indices. This addendum repeats T1 and T2 on **every** weight
sector of `5^{⊗4}` (all 70 multisets of four indices from `{1,…,5}`), with the same operators, at
the same `q = 2` and `3/2`. Script `all_sectors.py`. Same verdict rule: the lead holds only if the
pooled roots of `B` on `Λ²5 ⊗ Λ²5` are `∝ {q², −1, q⁻²}` and the quark block is invariant in every
sector where it is nonzero.
