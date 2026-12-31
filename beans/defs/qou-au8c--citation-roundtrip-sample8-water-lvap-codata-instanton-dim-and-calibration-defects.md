---
# qou-au8c
$schema: bean/1.0.0
title: 'Citation round-trip Sample 8 ([780:900]): fix water-vaporization CODATA misattribution, instanton dim(H)=4 hypothesis, recomputed-low-isotope CAL-2 mp wording, and 2 missing inline cites'
status: todo
type: bug
priority: normal
tags:
    - citations
    - stabilization
created_at: 2026-12-30T04:55:00Z
updated_at: 2026-12-31T23:41:47Z
parent: qou-5vkl
---

Cold round-trip citation verification Sample 8 (`[780:900]` of `4,706` external `\cite` occurrences across `folio/meqou-*` and `folio/speculative-open-problems/` on `origin/main` @ `1416b836a58edb38e00fac849ad1028ba4913e71`, audited under `qou-au9r` Item 1 with canonical `folio/meqou-<vol>/<rest> -> folio/quantum-observable-universe/<rest>` hash-key normalization preserving continuity with Samples 1–7: `[779] = 2ad0f242512645ea`, `[780] = 2ad3f5541dd7bbbf` .. `[899] = 3213a25cd4ed341c`, `0` overlap) verified **`118 / 120` (`98.3%`)** sampled occurrences as supported and uncovered **2** in-slice scope/calibration defects plus **3** context-window citation defects (led by a genuine dataset misattribution on `accuracy-dashboard.md:32`):

## 1. Context of `[791]` (`folio/meqou-foundations/introduction/accuracy-dashboard.md:32` & `scripts/generate-accuracy-scorecard.py`, plus `triton-axial-mec-and-zerofit-h2o-lvap-comparison.md:17` and `kutzelnigg-hybridization-and-zero-fit-lvap-comparison.md:6`) — Water Enthalpy of Vaporization $40.66\;\mathrm{kJ/mol}$ Falsely Cited to `\cite{codata2022}` (`misattributed-experimental-dataset`)

- **Current text (`folio/meqou-foundations/introduction/accuracy-dashboard.md:32`):**
  > `| Water vaporization enthalpy, polar-covalent $\mathrm{O\text{-}H}$ ($\mathrm{kJ/mol}$) | $40.10$ | $40.66$ \cite{codata2022} | $-1.36\%$ ($27.7\sigma$) | :refterm[conditional]{#meqou-annexes:estimate-status-conditional} on [triton-axial-mec-and-zerofit-h2o-lvap-hypothesis](#meqou-standard-model:conj:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis) | :refterm[discrepant]{#meqou-annexes:estimate-status-discrepant} |`
- **Defect:** `codata2022` (Mohr, Newell, Taylor & Tiesinga, *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. **97**, 025002, 2025; held at `library/revmodphys97025002pdf/`) tabulates fundamental physical constants ($c, h, e, m_e, m_p, \alpha, R, N_A, \dots$), **not** the normal-boiling-point ($373.15\;\mathrm{K}$, $101.325\;\mathrm{kPa}$) molar enthalpy of vaporization of liquid water $\Delta_{\mathrm{vap}} H_{\mathrm{m}}(\mathrm{H_2O}, 373.15\;\mathrm{K}) = 40.657\;\mathrm{kJ/mol} \approx 40.66\;\mathrm{kJ/mol}$ (nor $43.990\;\mathrm{kJ/mol}$ at $298.15\;\mathrm{K}$ or $D(\mathrm{HO\text{--}H}) = 458.9\;\mathrm{kJ/mol}$, which are also uncited in `folio/meqou-empirics/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md:17` and `folio/meqou-empirics/observations/kutzelnigg-hybridization-and-zero-fit-lvap-comparison.md:6`).
- **Fix:** Register and cite the authoritative thermodynamic steam formulation (IAPWS-95: W. Wagner and A. Pruß, *"The IAPWS Formulation 1995 for the Thermodynamic Properties of Ordinary Water Substance for General and Scientific Use"*, J. Phys. Chem. Ref. Data **31**(2) (2002), 387–535, DOI `10.1063/1.1461829`, or K. N. Marsh, *Recommended Reference Materials for the Realization of Physicochemical Properties*, IUPAC / Blackwell, 1987: $\Delta_{\mathrm{vap}} H_{\mathrm{m}}(373.15\;\mathrm{K}) = 40.657 \pm 0.020\;\mathrm{kJ/mol}$) in `scripts/generate-accuracy-scorecard.py`, `accuracy-dashboard.md:32`, and the two comparison blocks.

## 2. `[780]` `tanaka1975` (`folio/meqou-foundations/models-of-qous/instanton.md:1`, `\cite{tanaka1975,webster1978,dragomir-tomassini2006}`) — Unstated $\dim_{\mathbb{R}} H = 4$ ($5\mathrm{D}$ Contact/CR) Requirement for Horizontal Self-Duality $F_A|_H = *_H F_A|_H$ (`narrow / companion to qou-au3c Item 1, qou-au4c Item 2, qou-au5c Item 3`)

- **Current text (`instanton.md:1`):**
  > *"This is a connection $A$ whose curvature $F_A$, restricted to $H = \ker\varTheta$, is self-dual: $F_A|_H = {*_H}F_A|_H$. The $q$-Hodge star $\star_q$ specialises to the Tanaka–Webster Hodge star $*_H$ on $\Lambda^2 H^*$ \cite{tanaka1975,webster1978,dragomir-tomassini2006}. Consequently, $\star_q$-self-duality recovers classical $*_H$-self-duality."*
- **Defect:** On a $(2n+1)$-dimensional contact / non-degenerate CR manifold, $H = \ker\varTheta$ has real rank $2n$, so the horizontal Hodge star maps $*_H \colon \Lambda^2 H^* \to \Lambda^{2n-2} H^*$. Thus $*_H$ acts as an endomorphism of $\Lambda^2 H^*$ (making $F_A|_H = *_H F_A|_H$ type-valid) **if and only if $2n = 4$** (a $5$-dimensional contact/CR manifold), whereas every explicit CR model of `ex:c-quantum-observable-universe` in the paper (`brings-qou-4tuple.md:13`, `ale.md:3`, `calabi-yau.md:3`) is $3$-dimensional ($2n = 2$), on which $*_H \colon \Lambda^2 H^* \to \Lambda^0 H^*$. State explicitly in `instanton.md:1` that horizontal $2$-form self-duality requires $\dim_{\mathbb{R}} H = 4$ ($\dim M = 5$).

## 3. `[837]` `codata2022` (`folio/meqou-empirics/observations/recomputed-low-isotope-mass-table.md:22`) — Calls Both $m_p$ and $m_n$ "Extraneous Calibration Constants" Under `CAL-1/2/3` (`narrow / calibration-discipline-wording`)

- **Current text (`recomputed-low-isotope-mass-table.md:22`):**
  > *"One presents the calibrated form, where $\rho_K^{\mathrm{LO}}$ consumes CODATA \cite{codata2022} $m_p$ and $m_n$ as upstream inputs. This violates the [three-calibration discipline](../../meqou-standard-model/mass-theory/three-calibration-inputs.md) by injecting $m_p$ and $m_n$ as extraneous calibration constants. The proton and neutron rows are tautological by construction."*
- **Defect:** Under active `CAL-1/2/3` (`three-calibration-inputs.md:23-24`, and line `30` of `recomputed-low-isotope-mass-table.md` itself: `m_e (\mathrm{Cal}_e)` and `q_0 (\mathrm{Cal}_q)`), $q_0$ is pinned directly from $m_{\mathfrak{p}} / m_e$ (so $m_p$ is already consumed by $\mathrm{Cal}_q$ alongside $\mathrm{Cal}_e = m_e$). What violates `CAL-1/2/3` in $\rho_K^{\mathrm{LO}} = (Z m_p + N m_n)/(m_e |\mathrm{tr}_M|)$ is **injecting $m_n$ as a fourth measured input** (making the neutron row and $m_n - m_p$ tautological instead of predicted) and **cancelling $|\mathrm{tr}_M|$ by hand in $\rho_K^{\mathrm{LO}}$** rather than deriving $m_p / m_e$ from the Borromean trace pin. Clarify the wording so $m_p$ is not misdescribed as foreign to `CAL-1/2/3`.

## 4. Missing / Un-Keyed Inline Citations Surfaced in Sample-8 Context Windows

1. **Context of `[881]` (`folio/meqou-foundations/introduction/intro-model-and-measurement.md:6-7`):**
   Writes `"the CODATA \cite{codata2022} fundamental constants, the Particle Data Group tables, the AME2020 \cite{ame2020} atomic-mass evaluation"` — add `\cite{pdg2024}` after `"the Particle Data Group tables"` (`pdg2024` is already registered in `folio/references/pdg2024.json`).
2. **Context of `[807]` (`folio/meqou-annexes/appendix-standard-model/heat-step-and-reflection-form-scope.md:3`):**
   Writes `"the first formula is the one-loop calculation of \cite{gross-wilczek1973} \cite{politzer1973}; the second is the later reading of its sign through the spin of the particle in the loop, due to Nielsen and Hughes"` without bibliography keys for R. J. Hughes (*Phys. Lett. B* **97** (1980), 246–248, DOI `10.1016/0370-2693(80)90594-8`; *Nucl. Phys. B* **186** (1981), 376–396) and N. K. Nielsen (*Am. J. Phys.* **49** (1981), 1171–1178, DOI `10.1119/1.12565`).
3. **Metadata cleanup completed in Wave 12 (`[810]` `folio/references/penrose2010.json`, Ready PR [`litlfred/qou#21711`](https://github.com/litlfred/qou/pull/21711) @ `bd4543ac254bf5ad1c564579ece2e7142d72e5d5`):**
   Removed `"URL": "https://en.wikipedia.org/wiki/Cycles_of_Time"` from `folio/references/penrose2010.json` (which already carries `"ISBN": "978-0-224-08036-1"` and `"publisher": "Bodley Head"`).

## Done when
- `scripts/generate-accuracy-scorecard.py`, `accuracy-dashboard.md:32`, `triton-axial-mec-and-zerofit-h2o-lvap-comparison.md:17`, and `kutzelnigg-hybridization-and-zero-fit-lvap-comparison.md:6` cite the IAPWS-95 / IUPAC thermodynamic reference for $\Delta_{\mathrm{vap}} H_{\mathrm{m}}(\mathrm{H_2O}) = 40.657\;\mathrm{kJ/mol}$ instead of `codata2022`;
- `instanton.md:1` states the $\dim_{\mathbb{R}} H = 4$ ($5\mathrm{D}$ contact/CR) dimension hypothesis for $F_A|_H = *_H F_A|_H$ (with owner card if prose scope is narrowed, per `ask-owner-before-changing.md`);
- `recomputed-low-isotope-mass-table.md:22` distinguishes $m_n$ (fourth unpermitted input) from $\mathrm{Cal}_q$-pinned $m_p/m_e$;
- `intro-model-and-measurement.md:6` cites `\cite{pdg2024}` and `heat-step-and-reflection-form-scope.md:3` cites Hughes (1980/1981) and Nielsen (1981).

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Re-check, not claimed 2026-12-31T15:46:50Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Every item re-read on `origin/main` @ `8238b4b1a4` (paths under `folio/`; the paper now lives in the five `meqou-*` folders). External DOIs and page numbers were not re-verified.
- Item 1 (water vaporisation cited to CODATA): OPEN, `accuracy-dashboard.md:33`; two comparison blocks uncited; no IAPWS or Marsh 1987 record.
- Item 2 (instanton, dim_R H = 4 hypothesis): OPEN, `meqou-foundations/models-of-qous/instanton.md:1`.
- Item 3 (CAL-2 m_p wording): fixed (`3477466357`).
- Item 4.1: fixed (`791d13e82c`). 4.2 ('due to Nielsen and Hughes', no keys): OPEN, `meqou-annexes/appendix-standard-model/heat-step-and-reflection-form-scope.md:3`. 4.3: fixed.

## Update 2026-12-31T22:41:12Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Draft PR #22279 (@ `6d73cb15acc7`) covers item 4.2 (`nielsen1981`, `hughes1980`, `hughes1981`). CORRECTION to this bean: the DOI 10.1016/0370-2693(80)90594-8 given above for Hughes 1980 resolves on Crossref to Fröhlich–Morchio–Strocchi, Phys. Lett. B 97, 249–252; Hughes, 'Some comments on asymptotic freedom', pp. 246–248, is 10.1016/0370-2693(80)90593-6. Still open: item 1 (water vaporisation source; dashboard generator) and item 2 (instanton dim hypothesis; statement change).

## Update 2026-12-31T23:20:35Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
PR #22279 merged as `3248469d41`: item 4.2 is on main. Open: item 1 (dashboard source card) and item 2 (parked by owner card "B Settle dimension first").

## Update 2026-12-31T23:41:47Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
Item 1 (water latent-heat source) was not offered on the 23:30Z card; still open. Item 2 parked (dimension research).
