# One nucleus, one density, one length (bean qou-djv9, gaps 3 and 6)

**Date:** 2026-12-07 · **Bean:** qou-djv9 (milestone qou-mfx1) · **Scope:** (b) for the Lean, (a) for the comparison. Nothing is wired; no production number, content block, N-table row or scorecard row changes.
**Lean:** [`QOU/Nuclear/OneDensityOneLength.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/OneDensityOneLength.lean), ring-first, no measured value, `π` and `√2` named constants.
**Probe:** [`computations/probes/one_density_one_length/`](../../computations/probes/one_density_one_length/), preregistration committed alone first (`01b82bd543`), then `probe.py`, `probe.out.txt`, witness `one-density-one-length.witness.json`. AME2020 is the comparison side only. **Not blind** (see the preregistration for what was known).

## Literature checked

- **FCC packing.** Hales (Kepler conjecture; `library/arxiv-0902.0350v1`, held): the FCC packing fraction is η = π/√18 = π/(3√2). Conway–Sloane (`conway-sloane1997`, referenced): FCC cell volume d³/√2 at nearest-neighbour distance d. Used as stated; the identities below are re-proved in Lean because they are one line each.
- **One density, several radii.** Helm 1956; Friedrich–Voegler 1982; Myers 1973 (one diffuse density has several radii; the Coulomb radius is an rms-equivalent moment). Corpus form: [`2026-12-07-one-density-three-radii.md`](2026-12-07-one-density-three-radii.md) (main), [`2026-12-05-one-radius-law-two-moments.md`](2026-12-05-one-radius-law-two-moments.md).
- **The pion length.** Yukawa 1935; Gell-Mann–Oakes–Renner. No held paper gives m_π/m_e or m_N/m_π from a deformation parameter. Corpus: `meson-scale-independence-calibration`, `pion-mass-hyperbolic-threshold` (Vol(Hopf) = 0, so the volume route cannot set m_π; m_π is the CAL-3 proxy, `calibration-and-fitting` table).
- `scripts/library-question-scan.py "FCC packing fraction Wigner-Seitz radius nuclear density pion Compton length"`: top hits Hales 0902.0350 (on point, cited), arXiv 1906.12122 (nuclear EFT, context only), contact graphs 1210.5756 (not on point). Nothing in the library ties the three radius conventions together.

## What was already done (not new here)

- Units report F1–F3 (`/mnt/project-files/units-analysis-2026-12-07/report.md`): three densities 0.045 / 0.085 / 0.148 fm⁻³; c_fcc² ≠ 11/16 by Lindemann; asymmetry split across two unit sectors.
- `OneDensityThreeReadings.lean` (main): 1/R and 1/R² scaling, class `OneDensity` (no instance), algebraic half of c_fcc² ≠ 11/16.
- [`2026-12-07-one-density-three-radii.md`](2026-12-07-one-density-three-radii.md) (main): V0–V5 on the **production** strong part. One density (V5, site-sum Coulomb) costs 10 points of binding mean and fixes the mirror pairs (23 % → 1.8 %).
- [`2026-12-07-nuclear-length-from-q0.md`](2026-12-07-nuclear-length-from-q0.md) and `NuclearLengthReduction.lean` (main, thread "Give the nuclear model its own length"): one ruled length, 3a = d; no ruled-tower word has a nuclear Compton length (≥ 14.4 fm at the pin); Planck-step reading `PlanckStepNuclearLength` (conjecture, no instance, selection hazard, fails exactness and look-elsewhere).
- `CoulombSiteSum.lean`, class `SitePackedCharge` (spacing 2d = 3ℓ); the Coulomb thread's site sum with flat weights within about 1 %.
- PR #13141 (branch `claude/project-thread-f2d3zf`, open): the C\* strong arm (F1 + F2) and K2.

## What is new here

1. **The exact relations among the three readings on the one spacing d (Lean, §1).** The cell coefficient is c_fcc = (3/4)·η^{−1/3}, with 3/4 = (d/2)/ℓ the touching-ball radius; π enters only through η. Every reading c ≥ 1, so c = 1 and c = q² for q > 1, is provably **not** the FCC cell reading (needs only 3 < π). The Coulomb factor between q² and the cell has cube 32√2π q⁶/81.
2. **Which density the premises force (§2)**, as a conjecture class `OneSiteDensity` with the consequences proved, and the effective Coulomb coefficient of the site sum as a function of A.
3. **The first score of the three-density convention on the C\* strong part (§3).** On C\*, one density does not lose accuracy: it gains 3.3 points of mean against the three-density convention. The production-strong result (one density costs 10 points) is reproduced.
4. **The named-length option for m_π, written as a class with its consequences (§4).**

## 1. Why the three readings differ (proved)

Write a reading as R = c·ℓ·A^{1/3}, ℓ = λ̄_π, so one nucleon occupies a ball of volume (4π/3)c³ℓ³ and the density is n_c = 3/(4π c³ ℓ³). The ruled spacing is 2d = 3ℓ.

| reading | c | what it is | n / n_site | Coulomb ×, vs cell | kinetic ×, vs cell |
|---|---|---|---|---|---|
| touching balls | 3/4 | radius d/2 of the packed ball, no cell | 1/η = 1.3505 | 1.105 | 1.222 |
| **cell (site)** | **c_fcc = 0.829004** | **FCC Wigner–Seitz cell: one nucleon per site** | **1** | 1 | 1 |
| shell term | 1 | ball of radius ℓ = (2/3)d (the pion length) | c_fcc³ = 27/(64η) = 0.5697 | 0.829 | 0.687 |
| Coulomb | q₀² = 1.2321 | two meridian steps (`CellFibreSteps`, no instance) | 27/(64η q₀⁶) = 0.3046 | 0.673 | 0.453 |

n_site = √2/d³ = 0.14827 fm⁻³ (ℓ = 1.41382 fm). The 0.045 / 0.085 / 0.148 of F1 are the last three rows.

Lean (all proved, axioms `propext`, `Classical.choice`, `Quot.sound` only; `site_density` without `Classical.choice`):

| theorem | ring | statement |
|---|---|---|
| `cell_reading` | comm. ring | 2d = 3ℓ, v·√2 = d³, 4π R³ = 3Av ⇒ 32π√2·R³ = 81·A·ℓ³ (c = c_fcc) |
| `fcc_packing_fraction` | domain | 6ηv = π d³, v√2 = d³, d ≠ 0 ⇒ 6η = π√2 |
| `cell_coeff_of_packing` | domain | any lattice with spacing d = (3/2)ℓ: 64·η·c³ = 27, i.e. c_cell = (3/4)η^{−1/3} |
| `density_mul_cube` | domain | n·c³ is the same for every reading of one length |
| `site_density` | comm. ring | n·v = 1, v√2 = d³ ⇒ n·d³ = √2 |
| `coulomb_ratio_cube` | comm. ring | E_cell·c_fcc = κ = E_q·q² ⇒ 81·E_cell³ = 32π√2·q⁶·E_q³ |
| `not_cell_of_one_le` | ordered comm. ring | 3 < π, √2: c ≥ 1 ⇒ 32π√2c³ ≠ 81 |
| `cfcc_lt_one`, `three_lt_four_mul_cfcc` | ordered comm. ring | 3/4 < c_fcc < 1 (the second uses π < 4) |

**Verdict on the cause.**

- **Shell (c = 1) against ladder (c_fcc): a convention mismatch, cell against ball.** Both read the one length; c = 1 is the ball of radius ℓ, c_fcc the cell. Their density ratio 27/(64η) and kinetic ratio c_fcc² carry π only through the packing fraction η = π/(3√2). No premise of the corpus asserts c = 1: it is production's well-radius convention. By `not_cell_of_one_le` it is not the cell of the FCC lattice, nor (by `cell_coeff_of_packing`) of any lattice whose packing fraction exceeds 27/64.
- **Coulomb (q₀²) against the other two: not a packing convention, and a real structural difference.** No lattice cell gives c = q₀² unless its packing fraction is 27/(64q₀⁶) = 0.2256, and the FCC one is not (`not_cell_of_one_le`). The premise-forced Coulomb is the site sum (`SitePackedCharge`), whose effective coefficient c_eff(A) = q₀²·E_C(q₀²)/E_C(site) is not a constant: 1.140 at A = 16, 0.966 at 40, 0.935 at 56, 0.898 at 120, 0.877 at 208 (probe). That is discreteness plus smearing (an rms-type moment), so no single c equals it, and q₀² matches it only at the light end. The q₀² reading entered from a comparison (`CellFibreSteps` docstring: "a comparison had already pointed at c ≈ q₀^{2.07}"), and the main-branch probe showed it compensates a strong-part shortfall.
- **Where π comes from.** Only from η (the ball-to-cell volume). No q-identity yields c_fcc or c_fcc² (`FccPackingNotElevenSixteenths` and F2), and none yields the q₀²-to-cell Coulomb factor either (its cube is 32√2πq⁶/81).

## 2. The density the premises force

The corpus asserts a density in two places, and they agree: the FCC site lattice of spacing d = (3/2)λ̄_π (`SitePackedCharge.spacing`; the ladder's ruled Fermi density at c_fcc; `one_length_ruled`). Neither c = 1 nor c = q₀² comes with a density premise. So the one density is the **site density n = √2/d³ = 0.14827 fm⁻³**, smeared at the strand-pair range ℓ/2 (`CrossingStrandBondRangeHypothesis`, owner-ruled). This is an inventory of premises, not a derivation of the spacing: d = (3/2)λ̄_π itself stays asserted (the bond-length audits record its selection hazard).

Lean: class `OneSiteDensity` (**no instance**): spacing, cell volume, and each of the three terms reads A cells. Proved under it: `OneSiteDensity.coeffs` (each term's coefficient is c_fcc) and `OneSiteDensity.shared_radius_cube` (the three radii agree). It sharpens `OneDensityThreeReadings.OneDensity` by naming the core: the core is the site cell, so `OneDensity`'s open part (the core coefficient) becomes the spacing premise.

What each reading becomes under it: Coulomb, the site sum at d (c_eff from 1.14 to 0.88 across the chart, above); shell term, c_fcc (Fermi depth ×1/c_fcc² = 1.455, ħω likewise); ladder, unchanged in c, with the local-density factor g_Y(A) of the folded profile.

## 3. Score: B on one density (2,542 nuclides, preregistered)

C\* = PR #13141's B0 + F1 + F2 (Markov like/p–n ratio 0.934654, appended word, TF edges at bulk share 1/2), read from that branch at `fc2d364905` with `git show` (raw counts sha256 checked). Checked: in C\* every radius-reading term is already on the one density (`lad` = ladder_shift(ε_F(c_fcc))·g_Y to 4·10⁻¹⁷; shell at c_fcc; site-sum Coulomb). PR #13141's `rest` column (production row minus its shell, Coulomb and strong S0) is below 10⁻³ MeV for 2,435 nuclides; for 107 proton-rich nuclides with A ≤ 75 it is up to 55 MeV. I did not trace that piece. It is identical in every C\* arm below, so it does not affect the comparison between conventions, but it is part of every C\* number.

| arm | strong | Coulomb | shell | ladder | mean | median | A 2–16 | 17–56 | 57–150 | ≥ 151 |
|---|---|---|---|---|---:|---:|---:|---:|---:|---:|
| A1 production | prod | q₀² ball | 1 | none | 5.84 | 5.41 | −1.4 | −8.7 | −6.7 | −3.1 |
| A2 prod, one density | prod | site | c_fcc | none | 15.92 | 16.44 | +0.2 | −10.1 | −15.4 | −17.5 |
| **A3 C\*, one density** | C\* | site | c_fcc | c_fcc·g_Y | **3.94** | **3.67** | −3.8 | +1.1 | −2.9 | −4.2 |
| **A4 C\*, three densities** | C\* | q₀² ball | 1 | c_fcc | **7.20** | **6.91** | −30.5 | +0.0 | +5.0 | +9.4 |
| D1 only Coulomb → q₀² | C\* | q₀² ball | c_fcc | c_fcc·g_Y | 7.82 | 7.66 | −3.5 | +4.7 | +5.8 | +10.2 |
| D2 only shell → 1 | C\* | site | 1 | c_fcc·g_Y | 3.70 | 3.62 | −5.9 | −1.6 | −2.9 | −4.1 |
| D3 only ladder, no g_Y | C\* | site | c_fcc | c_fcc | 4.99 | 4.53 | −28.7 | −0.9 | −3.6 | −5.0 |
| D4 one c = 1 (ball) | C\* | ball at 1 | 1 | ε_F(1) | 2.57 | 1.97 | −17.8 | −1.2 | +0.6 | +2.6 |
| D5 one c = q₀² (ball) | C\* | q₀² ball | q₀² | ε_F(q₀²) | 8.96 | 9.04 | −4.9 | +2.7 | +7.0 | +12.2 |
| D6 C\* + K2, one density | C\*+K2 | site | c_fcc | c_fcc·g_Y | 1.85 | 0.90 | −1.9 | +3.6 | +0.6 | +0.3 |

(Signed band columns in %.)

Preregistered predictions:

| prediction | outcome |
|---|---|
| P1 sanity: A2 within 0.05 of 16.16, A3 within 0.02 of 3.94 | **failed** on A2 (15.92). A3 reproduced (3.9416). Cause: the production row has moved since the main-branch audit (A1 is now 5.84 %, it was 6.11 %); the A2 − A1 gap is 10.07 points against 10.05 then, so the one-density cost on the production strong part is unchanged. |
| P2: A4 at least 3 points above A3 | held (+3.25) |
| P3: A4 heavy band above +5 % | held (+9.4 %) |
| P4: D1 alone carries ≥ 70 % of A3 → A4 | held (D1 alone moves the mean by +3.88, more than the whole +3.25) |
| P5: D4 and D5 both worse than A3 | **failed**: D4 (one c = 1 everywhere) scores 2.57 / 1.97, better than A3 |
| P6: A3 below A1 | held (3.94 < 5.84) |

**Does accuracy fall under one density? No, by the preregistered bar,** once the strong part is C\*: A3 (3.94 %) beats both the three-density convention on the same strong part (A4, 7.20 %) and production (A1, 5.84 %). On the production strong part it does fall (A2, 15.92 %), as main already showed. The q₀² Coulomb was hiding a strong-part shortfall that C\* now supplies; with C\*, the q₀² Coulomb overbinds the heavy band by about 10 % (D1).

**Two things the score says that the premises do not want.**
- D4, the un-premised "one c = 1 everywhere", scores better than the premise-forced density (2.57 against 3.94), at the price of a −17.8 % light band. D2 (only the shell term at c = 1) is also slightly better (3.70). The ranking rule applies: c = 1 has no premise, and `not_cell_of_one_le` proves it is not the site cell, so its score is a diagnostic, not a reason to choose it. It says the shell-term depth or the ladder at the cell density is somewhat too strong, which is the shell-scale follow-up the owner already ruled on (2026-12-07 16:06Z).
- The light band at one density relies on g_Y (D3: without the folded-profile factor the light band is −28.7 %).
- D6 (1.85 / 0.90) carries PR #13141's unresolved edge-share tension (F3) and is listed only for completeness.

## 4. m_π: the "declared named length" option, precisely

Lean: class `NamedNuclearLength K ħc ℓ d a m_π` with `ℓ·m_π = ħc`, `2d = 3ℓ`, `2a = ℓ`. Proved:

- `NamedNuclearLength.exists_for_any_ratio` (comm. ring): for every m_e, every μ with μ·m_e a unit and 2 a unit, an instance exists with m_π = μ·m_e. **The option asserts no relation between m_π/m_e and q.**
- `NamedNuclearLength.term_grading` (domain): a term with k powers of 1/ℓ, E·ℓᵏ·m_eᵏ = X·m_e·ħcᵏ, equals X·m_e·μᵏ. Every nuclear term is m_e × (pure number in q, π, √2) × μᵏ, k ∈ {0, 1, 2} (units report §2), so **exactly one dimensionless datum, μ = m_π/m_e, enters the nuclear model**.

What the option costs: no new calibration. The length's proxy is m_π, which is already the CAL-3 proxy (pion decay width 𝔇_π, `calibration-and-fitting` table). Declaring the nuclear length to be λ̄_π names the CAL-3 length; it adds no fourth constant and fits nothing. What it gives up: deriving m_π/m_e from (m_e, q₀), which the corpus cannot do today (no tower nuclear length, `tower_compton_lower_bound`; the Planck-step reading fails exactness and look-elsewhere).

The alternative ("derive") is `NuclearLengthReduction.PlanckStepNuclearLength` (no instance), which would fix μ = (3/2)ħ_q·I(q₀). The two are exclusive as readings of the status of μ: under the named-length option μ is a datum; under the Planck step it is a function of q₀.

## 5. Status against the bean's "done when"

- **One density derived and shared by Coulomb, shell and ladder:** not derived. What is established: the only density any premise asserts is the site density √2/d³ (§2), its consequences for the three terms are proved under `OneSiteDensity` (no instance), and the three-reading mismatch is fully explained (§1, proved). The spacing d = (3/2)λ̄_π remains an asserted premise. Wiring needs the owner's decision.
- **m_π derived or declared:** the declared option is written precisely (§4, proved consequences); the decision is the owner's. The derive option stays the conjecture `PlanckStepNuclearLength`.

## 6. Reproduce

    OPENBLAS_NUM_THREADS=1 PYTHONPATH=computations:tools/qou-substrate/python \
      nice -n 15 python3 -u computations/probes/one_density_one_length/probe.py      # ~35 min, single thread

Lean: `scripts/verify-lean-direct.sh folio/quantum-observable-universe/lean/QOU/Nuclear/OneDensityOneLength.lean` against a restored cache.
