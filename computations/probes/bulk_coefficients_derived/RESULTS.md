# Results: derived volume and surface coefficients of arm_4's cell count

Preregistration: `PREREGISTRATION.md` (01272f37d, pushed before any number). Scripts: `derive.py` (→ `derive.json`)
and `score.py ARM` (→ `score-ARM.json`). mpmath at the producer's working precision. AME2020 appears only in the
scores.

## 1. The derived numbers

* **a_vol∞ = 15.37877 MeV** (production weights) and 16.03652 MeV (O1 octahedral weight). This is the per-site cell
  energy of the infinite ordered lattice, read at the central sites of clusters with A = 1000 and A = 2000.
  * All central sites agree to 10⁻⁹⁵ and the two clusters agree exactly. **P1 held.**
  * Check: the direct cell sum on the eight shells, refitted with production's two-term regression, reproduces
    production's a_vol = 14.76005 and a_surf = 15.92659. Every shell has exactly A/2 p_pref sites, so the direct sum
    is production's state at Z = A/2.
* **The regression under-reads the bulk by 0.619 MeV** (14.760 against 15.379). **P2 held** (within 1 MeV). The
  regression gives back the difference through a_surf: 15.93 against the 19.62 that V1 reads with a_vol fixed.
* The surface energy S(A) = a_vol∞A − E(A) on the shells is **not** a clean A^(2/3) law.
  * V1 (one coefficient): a_surf = 19.616, with shell-to-shell scatter up to 9.0 %.
  * V2: a_surf = 21.63 ± 1.93 and a_curv = −12.06 ± 11.45. The curvature term is not significant, and the fit rms is
    24 MeV.
  * **P3 failed on both clauses.** The faceted FCC shells carry shell-level surface fluctuations of about 10 %, larger
    than any curvature term the eight shells can resolve.

## 2. Scores in the producer (base: production arm_4 as is)

| Arm | a_vol | a_surf | a_curv | Binding | Q_α | Q_β 1009 | Signed median dB: A 57–150 / A ≥ 151 | Three-term residual (vol, surf, asym); rms |
|---|---|---|---|---|---|---|---|---|
| P (production) | 14.760 | 15.927 | 0 | 0.56 % | 18.4 % | 9.59 % | +1.9 / **+22.8** | +0.57, −2.56, −0.55; 2.98 |
| V1 | 15.379 | 19.616 | 0 | 1.67 % | 32.2 % | 9.59 % | −14.9 / +19.2 | +1.18, −6.18, −0.55; 2.95 |
| V2 | 15.379 | 21.627 | −12.06 | 0.68 % | 22.5 % | 9.59 % | −2.1 / +21.7 | +0.73, −3.51, −0.46; 3.64 |

Q_β does not change, as expected: volume, surface and curvature cancel at fixed A.

The secondary O1 column (w_oct = n_eff(1)·w_tet on production's ball Coulomb) overbinds by about 95–100 MeV for A ≥ 151
in every variant. O1 was built for the site-sum Coulomb base (PR #14430) and does not transfer to this base. Witnesses
are `score-O1*.json`.

* **Neither V1 nor V2 passes.** The heavy band moves by 3.6 MeV (V1) and 1.1 MeV (V2) toward zero, not by half. The
  middle band overshoots (V1 −14.9), and Q_α worsens. **P4 held:** the heavy overbinding of about 22 MeV is **not** a
  regression artefact of a_vol and a_surf.

## 3. What this settles

* **a_vol is derivable exactly from the cell count:** 15.379 MeV, with no regression. That is a result in its own right
  (scope b, a property of the model). Production's regression value is 0.62 MeV low.
* **a_surf is not well defined on eight faceted shells.** The surface energy fluctuates by about 10 % from shell to
  shell. A derived a_surf needs a smooth-surface object, such as facet energies and a Wulff shape, or the exposed-area
  law of `2026-12-05-weyl-surface-size-from-complex.md`, not a fit over shells.
* With production's other terms, which were tuned around the regression pair, swapping in the derived pair makes
  binding and Q_α worse. The 22 MeV heavy excess has to come from another term: Coulomb (PR #14430: the site-sum
  Coulomb and exchange change the heavy band most), shell or deformation.
* **Cusp (qou-ymc9).** PR #14430 arms S1 and S3 are the test on this footing. The ordered p_pref placement gives a
  cell cost linear in |N−Z| (c_W ≈ 2.63 MeV per unit, about 5.3 MeV per conversion pair, the size of the
  audit's +3 to +6). The delocalized reading removes it (c_W = 0.005). The cusp is a placement property, not a
  physical Wigner term. arm_4's bulk does not carry it, because it evaluates the cells only at Z = A/2.

## 4. Next derivable step (plan)

A facet-resolved surface energy: (111), (100) and (110) broken-cell energies per unit area from the same cell weights,
with a Wulff or exposed-area shape. That would give a_surf without any regression. It needs its own preregistration
and is not started.

## 5. D1: what grows in the heavy excess (addendum 1)

Per-term medians for bulk nuclei, MeV (from `score-P.json` and `score-V1.json`, key `D1`):

| Band | Volume | Surface | Symmetry | Coulomb | Deformation | Shell | dB (P) | dB (V1) |
|---|---|---|---|---|---|---|---|---|
| 57–150 | 1579 | −359 | −47 | −261 | +1.4 | 0 | +1.9 | −14.9 |
| 151–208 | 2613 | −502 | −98 | −594 | +1.0 | 0 | +16.2 | +9.9 |
| > 208 | 3365 | −594 | −202 | −808 | +0.5 | −3.2 | +30.1 | +33.8 |

Pairing, octupole and Pauli blocking have medians near 0 in every band.

Single-term scale diagnostic: dB ≈ (1 − s)·T. This is diagnostic only. No scale is used anywhere.

| Term (base P) | s that removes most growth | band-median rms 19.75 → |
|---|---|---|
| **Coulomb** | **1.030** | **5.11** |
| **Symmetry** | **1.119** | 5.28 |
| Volume | 0.994 | 6.90 |
| Surface | 1.031 | 8.57 |
| Shell, deformation, octupole, pairing, Pauli | (unphysical scales) | ≥ 15.5 |

On V1 the same two terms lead: symmetry 1.087 (22.1 → 15.0) and Coulomb 1.021 (→ 15.2). With all terms fitted jointly
(diagnostic), both bases give the same pair: **Coulomb ≈ 1.14 and symmetry ≈ 1.11.** The other scales are unphysical
(Pauli 3.0, deformation −2), which marks them as noise carriers.

* **The prediction held.** No single term removes the growth. The best single term is Coulomb, at a scale within 3 %
  of 1. The excess is a smooth Coulomb-plus-symmetry mismatch, not one broken term. Shell, deformation and pairing do
  not carry it.
* **Cross-check with PR #14430.** The symmetry term wants to be about 11 % stiffer here. That is the same 11 % (about
  1.4 MeV of 13.1) that the site-sum work found missing in the bulk potential half (sections 15–21 there: x₀ ≈ 0.06 or
  m*/m ≈ 0.90). Two independent bases ask for the same symmetry stiffening.
* So the heavy excess has two named sources: Coulomb too weak by 3–14 % (the site-sum Coulomb of PR #14430 is the
  derived candidate) and symmetry too soft by about 11 % (open; needs an O(h⁰) SU(4)-breaking derivation). The volume
  and surface coefficients are not the main carriers.
