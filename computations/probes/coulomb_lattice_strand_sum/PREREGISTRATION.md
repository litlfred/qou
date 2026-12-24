# Preregistration: Coulomb energy as a sum over smeared nucleon sites on the packed FCC cluster

Date 2026-12-05, written and pushed before any code for this probe. Beans `qou-922d` (Coulomb error attack),
`qou-usft` (Coulomb radius), `qou-mbfv` (energy-to-length map). Follows the 2026-12-03 Coulomb-error audit
(E9: "no spacing d forced"; E15: "main's heavy-pair drift −21 to −24 % is the real open problem") and the 2026-12-04
one-radius audit (Part R: the coefficient the mirror pairs need falls 1.24 → 0.94 from A = 3 to 39; addendum 2:
"one skin term on one sharp radius cannot serve both … points back to the shape").

## Literature first (comparison, not inputs)

* Bethe–Weizsäcker counts Coulomb pairs as Z(Z−1), not Z²: a nucleon does not repel itself.
* Coulomb exchange (Slater/Bethe–Bacher) and the Nolen–Schiffer anomaly (Nolen & Schiffer 1969; Auerbach 1983,
  Phys. Rep. 98, 273): a uniform-ball direct term with Z² counting over-estimates light mirror displacements; the
  correction is relatively largest at small A.
* Finite nucleon charge size: folded densities (Friar–Negele 1975); Davies–Nix (1976) Yukawa-folded Coulomb energy,
  which falls below the sharp-sphere value by a term in (a/R)².
* Charge radius systematics r₀ ≈ 1.2 fm falling from ≈ 1.5–1.7 fm at A ≤ 4 (Angeli–Marinova 2013).

The point of this probe: the discrete version of the first two items is automatic if charge sits on the packed
sites. A sum over distinct site pairs has no self-term, so the A-dependence Part R measured may come from
discreteness, not from a radius law c(A).

## Model (fixed now)

* Sites: the site-centred FCC ball (same sequence as `PREREGISTRATION-c-of-A.md`: FCC points sorted by squared
  distance then lexicographically, first A), nearest-neighbour spacing d.
* Each nucleon carries its charge smeared by the strand bond profile. Under the owner-ruled
  `CrossingStrandBondRangeHypothesis` (PR #11342) a two-strand bond has range a = λ̄_π/2 (`strands_compose`).
  A normalised Yukawa density of range a has form factor 1/(1 + k²a²), and two such charges at distance r repel by
  V(r) = (α ħc / r)·[1 − e^{−r/a}(1 + r/(2a))] (closed form, derived in the probe).
* Placement: isospin average, every site equally likely to hold a proton. Then
  E_C(Z) = Z(Z−1)/(A(A−1))·S(A), S(A) = Σ_{i<j} V(r_ij), and the mirror displacement is
  ΔE_C = 2·Z_lo·S(A)/(A(A−1)).
* α from the corpus Form-B solver at the proton pin; λ̄_π = ħc/m_π±. No nuclear number enters the model.

## Arms (all labelled; none adopted by this probe)

* Spacing d: **D1** d = λ̄_π; **D2** d = (3/2)λ̄_π (the corpus ℓ_bond of `alpha-decay-gamow-tunneling`, which also
  gives r₀^FCC = 1.172 fm); **D3** d = q₀²λ̄_π (unsigned two-step cell).
* Smearing: **a = λ̄_π/2** (ruled two-strand range, main arm); a = 0 (point charges); a = λ̄_π (one strand).
* Reported for every pair: the d each pair needs (comparison only, not adopted).

Comparison: the 8 mirror pairs of `mirror_nuclei_coulomb_systematics.PAIRS` against `split_ame`; main's production
(c = 1) and the Conditional c = q₀² row as references.

## Predictions

Disclosure: before writing this I worked out ³H/³He by hand for D2, a = λ̄_π/2 (one triangle, S = 3V(d), ΔE_C = V(d)
≈ 0.595 MeV against 0.764, about −22 %). Nothing else was computed.

* **S1 (drift, the main claim):** with a = λ̄_π/2, the needed spacing d_need(A) varies by less than 10 % over the five
  pairs A = 11..39, against the 1.24 → 0.94 (−24 %) fall of the needed sharp-ball coefficient. I.e. the site sum
  removes most of the heavy drift.
* **S2:** D2 puts the three heavy pairs (A = 23, 27, 39) within ±10 %.
* **S3:** ³H/³He under D2, a = λ̄_π/2 is −22 % ± 3 % (hand value above).
* **S4:** the a = λ̄_π/2 smearing moves the heavy pairs by less than 5 % relative to point charges, and the A = 3 pair
  by more than 10 %.
* **S5:** the equivalent sharp-ball coefficient c_eq(A) of the D2 site sum (the c for which production's ΔE_C
  equals it) falls monotonically from A = 11 to A = 39.

If S1 fails, the drift is not discreteness, and that is a scope-(a) negative for this mechanism.
