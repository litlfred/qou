# Lamb constant from on-shell intermediate states: findings

2026-12-22. Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), commit 1200742ca2,
pushed before any computation. Script: [`lamb_onshell.py`](lamb_onshell.py). Witness:
[`lamb-onshell.witness.json`](lamb-onshell.witness.json). **Reported apart from QOU
predictions** (owner card 2026-12-22, "Yes, try it, report apart").

## Result in one paragraph

Every quantity came out as an exact rational. The cutoff K cancels exactly between the low and
high parts, and no off-shell photon was needed. But the predicted high-energy constant 5/6 does
**not** come out. The noncovariant on-shell sum gives the anomalous moment with the wrong
coefficient, and the coefficient depends on how the free self-energy is subtracted. What does
come out exactly, and the same under both subtractions, is the non-magnetic (F₁) part of the
constant, **11/24 = 5/6 − 3/8**. So this route derives the Lamb −3/8, but not the +3/8. To get
C = 5/6 (19/30 with Uehling), Schwinger's F₂(0) = α/2π has to be put in by hand. According to
the history (Milton, below), French and Weisskopf did exactly that.

## Numbers (units m = 1)

Bracket means c in (α/3π)[ln(m/2K) + c]⟨∇²V⟩/m². F₂ is in units of α/π; Schwinger's value is 1/2.

| quantity | A: whole free self-energy subtracted (mass operator) | B: δm·β counterterm, pair admixture of legs kept | prediction |
|---|---|---|---|
| ln K coefficient (×3π/α) | 1 | 1 | 1 (cancels the low part's ln K) |
| high constant c | **7/12** | **23/24** | 5/6 |
| F₂ from the Coulomb-field spin-orbit term | 1/6 | 2/3 | 1/2 |
| F₂ from a magnetic vertex (cross-check) | 1/3 | 5/6 | equal to the row above if covariant |
| F₁ part, c − (3/4)F₂ | **11/24** | **11/24** | 11/24 |
| general-form b (term in V·(p² + p′²)) | 0 | 0 | 0 |

Low part (Bethe, from the same phase space, exact): (2Δ/3) ln(1 + K/Δ) for each |p_na|². With
the dipole sum rule this is (α/3π)⟨∇²V⟩[ln K − ln Δ̄], where Δ̄ = k₀(Zα)²m/2.

### Split by class of on-shell intermediate state (variant B adds the last row)

| class | bracket share | F₂ (spin-orbit) | F₁ share |
|---|---|---|---|
| transverse photon, electron of the same sign before and after the potential, plus leg δZ | −ln 2K + 1/8 | **1/2** | −ln 2K − 1/4 |
| transverse photon, pair made or absorbed by the potential inside the loop | 3/8 | −2/3 | 7/8 |
| instantaneous Coulomb | 1/12 | 1/3 | −1/6 |
| pair admixture of the external legs (δm·β only) | 3/8 | 1/2 | 0 |

So F₁ = −1/4 + 7/8 − 1/6 = 11/24 (beside −ln 2K). The pair-admixture term changes only the
magnetic part. The transverse same-sign class, which is the positive-energy "Pauli" part, gives
F₂ = α/2π on its own. The pair and Coulomb classes add −2/3 + 1/3 = −1/3 to it, and that −1/3
is the noncovariant error.

## Checks

- **C1, K cancels: pass.** The ln K coefficient is +1 in the low part and −1 in the high part,
  under both variants. The high part comes out with ln 2K exactly, as in ln(m/2K).
- **C2, λ: not applicable.** No photon mass appears anywhere in this route, so there is no λ to
  cancel. The covariant λ ↔ K matching (the 5/6) is replaced by the direct K computation.
- **C3, Ward: pass.** For p = p′ the radiative amplitude vanishes integrand by integrand, at
  orders t⁰, t¹ and t², in both variants.
- **C4, UV: pass.** The summed integrands have finite exact integrals with no UV cutoff.
  Individual classes (T++, T−−, δZ, and the Coulomb part of the magnetic vertex) diverge
  logarithmically, and only their sum is finite.
- **C5, self-mass: pass.** The log coefficients are α/π (Coulomb) and α/2π (transverse), a
  total of 3α/2π (Weisskopf 1939).
- **C6, general form: pass.** b = 0.

## Predictions

- P1 (c = 5/6): **fail**. c = 7/12 (A) or 23/24 (B).
- P2 (F₂ = α/2π, independent of K): **fail** on the value. F₂ is independent of K, but its
  value depends on the subtraction scheme and also differs between the electric-field and
  magnetic-field vertices. The calculation is not Lorentz covariant.
- P3 (F₁ part 11/24, so the −3/8 is a separate exact term): **pass**, the same in A and B.
- P4 (C without Uehling = 5/6): **fail** unless F₂ = α/2π is supplied from outside.

## Reading

The failure is the known one. Milton's biography of Schwinger (arXiv:physics/0610054, §8) says
that in Schwinger's noncovariant scheme "the magnetic moment appeared also as part of the Lamb
shift calculation, through the coupling with the electric field", that "the noncovariant scheme
gave the wrong coefficient", and that French and Weisskopf got the right Lamb shift because
"they put in the correct value of the magnetic moment and used it all the way through." The
probe reproduces this exactly. The cause is that the on-shell sum here is integrated over
photon-momentum shells. That is a noncovariant regulator for the log-divergent pieces, and the
finite remainder of those pieces is not fixed by the on-shell rules. It lands entirely in the
spin-dependent (F₂) structure. Variants A and B differ by the leg-pair term, and that term moves
both F₂ values by the same 1/2. No leg subtraction can therefore make the electric and magnetic
F₂ agree, because their 1/6 gap is in the vertex itself.

The route is clean in two ways. No step needs an off-shell photon: transverse photons appear
only with energy |k|, and the Coulomb term is instantaneous. Every number is an exact rational.

What a covariant fix would need (not done here, not preregistered): a regulator that treats
the Coulomb and transverse pieces together, such as an on-shell Pauli–Villars mode of energy
√(k² + Λ²). It is an auxiliary negative-norm state, and whether it counts as "real" would be a
question for the owner.

## Literature used

- J. B. French, V. F. Weisskopf, Phys. Rev. 75, 1240 (1949), and N. M. Kroll, W. E. Lamb,
  Phys. Rev. 75, 388 (1949): abstracts only (APS). The full texts were not reachable, so no
  constant was taken from them.
- K. A. Milton, *Julian Schwinger: …*, arXiv:physics/0610054, §8 (the quotations above).
- U. D. Jentschura et al., arXiv:1112.0556, eqs. (19)–(27): the ε-method, with a high part of
  the form ln(m/2ε) + constant.
- M. Eides, H. Grotch, V. Shelyuto, arXiv:hep-ph/0002158, eq. (40): the F₁ term 11/72·(4α(Zα)⁴/πn³) = 11/24 in the bracket.
- H. Bethe, Phys. Rev. 72, 339 (1947), for the low part.

## Not done / limits

- The reduction "high part = renormalised on-shell scattering amplitude at first order in V"
  is taken from the literature (preregistered as such), not derived here. In variant B the
  pair admixture of the legs was added after the first run, when the first result (variant A)
  missed. It is a further set of on-shell time orderings, not a fitted term, and both variants
  are reported.
- No Lean. The probe sets no paper value and no ACCURACY row.
