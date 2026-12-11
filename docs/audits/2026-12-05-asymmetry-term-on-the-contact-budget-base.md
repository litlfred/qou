# The asymmetry term on the contact-budget base (bean qou-o16c)

Scope (a), diagnostic. Nothing wired. Preregistration: `computations/probes/asymmetry_on_contact_base/PREREGISTRATION.md`
(committed before the first residual). Probe and witness in the same directory; mpmath at 30 dps, no float64 arithmetic.
Base = production strong part (radial placement, bond share 1/2, PR 12115) minus corpus Coulomb, **shell term excluded**
(float64 module, not an exact quantity), 2484 AME2020 nuclei with A >= 16, 242 isobar chains (A with >= 4 members).

## Literature first
Weizsäcker–Bethe–Bacher symmetry energy a_A (N−Z)²/A; Wigner 1937 supermultiplet (SU(4) Casimir, cusp ∝ |T|, T(T+1)
with equal weights on the quadratic and the linear-in-|T| part); Franzini–Radicati 1963; Šatuła et al. 1997 (Wigner
energy, pn pairing); Jensen–Hansen–Jonson 1984 and Danielewicz–Lee 2009 (a_A has a surface part, so it grows with A).
Context only; no literature number enters a computation.

## What was measured (strong part: AME + C_corpus against S)
Isobar fits in T_z = (N−Z)/2, odd A only (no pairing). Sign: negative curvature = lowers B.

| quantity (median over chains) | A 16–40 | 41–90 | 91–150 | 151–250 |
|---|---|---|---|---|
| AME strong curvature, c2·A (free linear term) | −75.2 | −78.8 | −86.6 | −102.7 |
| model curvature, c2·A | −44.2 | −30.3 | −13.2 | −16.1 |
| missing curvature, c2·A | −25.8 | −56.2 | −71.2 | −69.6 |

* AME curvature −75…−103 corresponds to a_A ≈ 19–26 MeV (c2·A/4), rising with A as the surface-symmetry literature says.
* The model supplies 59 %, 38 %, 15 %, 16 % of it; **its asymmetry falls with A while AME's rises**. The missing part
  saturates near −70 (a_miss ≈ 17 MeV) for A >= 91. Overall median fraction captured 0.28.
* Where the model's curvature comes from: cells (face, tetrahedron, hinge) −21.5 of −25.6; bond edges −2.0.
  The edge weights b_pair against b_like contribute almost no quadratic asymmetry.

**Straddling chains (A 17–75, 30 odd-A chains with both signs of T_z), basis [1, T_z, T_z², |T_z|]:**

| | T_z² coefficient | |T_z| (Wigner cusp) coefficient |
|---|---|---|
| AME strong | −1.52 | −1.78 |
| model | −0.13 | −11.4 |

* AME has c2 ≈ cusp, which is the T(T+1) form of the SU(4)/isospin Casimir (T = |T_z| on an odd-A ground state).
* The model has almost no quadratic term and a cusp about **6× AME's**. Its isospin dependence is a cusp, not a Casimir.

## Answer to the question
1. **Missing part:** the bulk quadratic T_z² term (a_miss ≈ 17 MeV at A >= 91, smaller at light A), together with a
   cusp that is about 10 MeV per unit |T_z| too large. Not edge weights.
2. **Does the SU(4)/Wigner Casimir supply it?** Structurally yes for the shape: a single coupling on T(T+1) gives
   c2 = cusp, as AME shows (−1.52 against −1.78) and the model violates (−0.13 against −11.4). It would have to
   REPLACE the present cusp rather than add to it, or the model's cusp would have to be removed first.
3. **Scale:** not derived. Ratios only: missing c2·A / b_pair(q0) = −26.6 (all-A median), −31.4 at A >= 91 using the
   table above; against the two-coupling value mu/kappa = −0.786 the ratio is 77, not a corpus ratio. No corpus
   constant selected; choosing one by closeness would be fitting.

## Caveats (read before quoting)
* **Collinearity trap.** Heavy chains are one-sided (N−Z never reaches 0), so T_z and T_z² are nearly collinear. A fit without
  a linear term turns the Coulomb slope into fake curvature: corpus C alone returns c2·A = −66.9 (wrong sign for Z²). The
  "preregistered" no-linear numbers (model captures 71 %, missing −17) are contaminated by this and are in the witness
  for the record; the free-linear and straddling rows are the readable ones. Both fits were run; the free-linear and
  straddling variants are post hoc extensions, not preregistered.
* Free linear term also absorbs any Coulomb-scale error, which has the same T_z structure; the odd part of the residual
  (c1·A/A^{2/3} ≈ 0.3) is therefore a Coulomb or placement charge-asymmetry, not part of the strong asymmetry.
* Shell term excluded; odd-even pairing removed by using odd A only; pairing is a separate open end.
* 5 preregistered trials plus 3 post hoc variants; T2 (|T_z| shape on all chains) is ill-conditioned and superseded by
  the straddling-chain variant; T5 (decomposition) reported as edges versus cells.

## Next
Candidate repair, not wired: replace the model's isospin cusp by a single Casimir term a(A)·T(T+1)/A with a(A) taking
the surface-corrected form. Its scale is the new open datum (bean qou-o16c); needs a Lean class and an owner go before
any Conditional row.
