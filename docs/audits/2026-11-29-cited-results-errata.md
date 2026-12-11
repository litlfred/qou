# Errata for the cited results formalised on `claude/cited-results-foundations-2026-11-29`

Owner ruling, 2026-11-29: every entry below is an **unconfirmed reading** until the source PDF
is checked. Each Lean file carries the same entries in its own `## Errata` section, a
`## Provenance` section naming the text it was formalised from, and a `-- Erratum (x)` comment
at each declaration that uses an entry. This follows the editorial notes and provenance note of
the UGB paper (`folio/unital-groebner-bases/unital-groebner-bases-chapter/generator-choice-lemma-proof.*`).

| Item | Source | Entry | Printed | Used | Lean use site |
|---|---|---|---|---|---|
| 23 | Andersen–Mistegård, arXiv:1811.05376v4, Thm 2 (TeX source) | (a) eq. (4) constant | `iκ/(4π)` | `κ/(4πi)`, from the paper's definition of `Z₀` | `QOU/MassTheory/AndersenMistegardBorel.lean`, `BorelClause` |
| 45 | Garoufalidis–Wheeler, *Modular q-holonomic modules*, Thm 1.7 (extracted text) | (a) eq. (204) coefficient | `2ξ B(q^{1/2}ξ)` | `2q^{1/2}ξ B(q^{1/2}ξ)` | `QCalculus/GaroufalidisWheelerFigureEight.lean`, `Bfuel` |
| 45 | same | (b) eq. (201) sign | `(−1)^k` | `(−1)^{k+1}`, as in (200) | same file, `fMinus1` |
| 45 | same | (c) weights in (29)/(32) | `κ = (1, 0)` | `κ = (0, 1)`, as in §5.2 | same file, `kappa` (printed value kept as `kappaSource`) |
| 33 | Butruille, arXiv:math/0612655v1, Thm 1 (extracted text) | (a) Def. 1.2 | nearly Kähler (Kähler allowed) | strict nearly Kähler | `BraidKnotOctonion/ButruilleHomogeneousNearlyKahler.lean`, `NKStructure.strict` |
| 33 | same | (b), (c) readings | "homogeneous", "up to homothety" | NK automorphisms; `g' = cg`, `J' = ±J` | same file, `ButruilleThm1` |
| 26 | McSpirit–Rolen, arXiv:2505.00799v2, Cor. 1.6 (TeX source) | (a) (c) "recovers" | median resummation recovers `g` | `g` = singular part + `S_med(φ₀)` | `QOU/MassTheory/McSpiritRolenModularResurgence.lean`, `McSpiritRolenCor16c` |
| 26 | same | (b) (b) on `SL₂(ℤ)` | as printed | as printed; vacuous | same file, `McSpiritRolenCor16b` |
| 26 | same | (c) weight range | Cor. 1.2 vs Thm 1.5 | Thm 1.5 | same file, `HalfIntegralCuspForm` |
| 39 | Khesin, Moscow Math. J. 3 (2003), Thm 2.2 (extracted text) | (a) Def. 2.1 primitive independence | assumed in general | hypothesis `WellPosed` | `MathlibExt/KhesinHelicityInvariance.lean`, `WellPosed` |

The numerical checks behind item 45, and behind item 43's equations (11) and (18), are in
`computations/audits/gw_modular_qholonomic_checks.py` (mpmath, 60 digits, no floating point).
They compare the paper's equations with each other and are not proofs.

To confirm an entry: check it against the PDF, then change its status line in the Lean file and
this table to "confirmed" or "withdrawn".
