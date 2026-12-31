---
# qou-au2c
$schema: bean/1.0.0
title: 'Citation round-trip QA (qou-au9r Sample 2): 5 attribution/scope defects (Orlov adjoint hypothesis, Thomas-Fermi variational/TFSD attribution, Walton-Wang n>=2, SDP muon-q0 prose, Mayer belt placement)'
status: completed
type: bug
priority: normal
tags:
    - citations
    - qa-drain
    - stabilization
created_at: 2026-12-30T01:49:00Z
updated_at: 2026-12-31T15:43:55Z
parent: qou-5vkl
---

Uncovered during cold round-trip citation verification Sample 2 (`[60:180]`, `120` external `\cite{...}` uses across QOU and Speculations in deterministic `sha256(f"{rel}:{occ_idx}:{key}")` order on `origin/main` @ `6e5cfaac6633`; `115 / 120` supported, `1` false-without-hypothesis, `4` narrow/attribution-drift; filed without `folio/` edits while PR `#21664` is open; see `qou-au9r`).

### 1. `[75]` `orlov1997` — missing field & adjoint hypotheses + `unique up to isomorphism` (knock-on of Q126)
- **Files:**
  - `folio/quantum-observable-universe/notation/glossary-fourier-mukai-transform.md:1`
  - `folio/references/orlov1997.json` (`note` field)
- **Current text (`glossary-fourier-mukai-transform.md:1`):**
  > `For smooth projective varieties $X$, $Y$ and an object $K$ of $D^{b}(X \times Y)$, the functor $\Phi_{K} \colon D^{b}(X) \to D^{b}(Y)$, $E \mapsto Rp_{Y*}\bigl(p_{X}^{*}E \otimes^{L} K\bigr)$... By Orlov's theorem \cite{orlov1997} every fully faithful exact functor between such categories is a Fourier–Mukai transform with a unique kernel.`
- **Defect:** Orlov (1997, Thm. 2.2) proves representability for smooth projective varieties **over a field** only for fully faithful exact functors $D^b(X) \to D^b(Y)$ **admitting right and left adjoints** (in particular exact equivalences; over a field of characteristic $0$ one adjoint suffices by Bondal–Van den Bergh 2003), with kernel $K$ unique **up to isomorphism**. Without the adjoint hypothesis the statement is false (Canonaco–Stellari 2007). Note `folio/quantum-observable-universe/brings-surface/fourier-mukai-and-orlov.md:3` was already fixed under Q126 to state `admitting a right adjoint` and `unique up to isomorphism`, leaving the glossary entry and `orlov1997.json`'s `note` out of sync.

### 2. `[60]` & `[95]` `thomas1927-tf` — variational constant vs Thomas (1927) & `TFSD` missing Scott / Dirac–Schwinger citations (knock-on of Q82)
- **Files:**
  - `folio/quantum-observable-universe/observations/isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md:3`
  - `folio/quantum-observable-universe/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md:4`
  - `folio/quantum-observable-universe/nuclear-interactions/isobaric-qbeta-wigner-tfs-conjecture.md:3` (`B_e^{\mathrm{TFS}}(Z)` with `-\tfrac{1}{2}Z^2` Scott term citing only `thomas1927-tf`, missing `scott1952`; found in Sample 3 `[189]`)
- **Current text:**
  - `isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md:3`: `c_{\mathrm{TF}}^{\mathrm{var}} = \frac{1225}{144(12\pi)^{2/3}} = 0.756635 (a variational Thomas--Fermi constant \cite{thomas1927-tf})`
  - `lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md:4`: `Combining the variational Thomas--Fermi--Dirac--Schwinger neutral-atom electron binding $B_e^{\mathrm{TFSD}}(Z) = m_e \alpha_{\mathrm{EM}}(q_0)^2\bigl(\tfrac{1225}{144(12\pi)^{2/3}} Z^{7/3} - \tfrac{1}{2} Z^2 + \tfrac{22}{9\pi^2}(4/3)^{1/3} Z^{5/3}\bigr)$ \cite{thomas1927-tf}`
- **Defect:** Thomas (1927) formulates the Thomas–Fermi functional and differential equation (exact neutral-atom constant $\approx 0.768745$), not the rational trial-density variational constant $\frac{1225}{144(12\pi)^{2/3}} = 0.756635$ (reword to `a variational constant for the Thomas--Fermi functional \cite{thomas1927-tf}`); and in `lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md:4`, citing `\cite{thomas1927-tf}` alone for the full `TFSD` polynomial attributes Scott's $-\tfrac{1}{2}Z^2$ inner-shell shift (`\cite{scott1952}`, already in `folio/references/`) and the Dirac–Schwinger $+\tfrac{22}{9\pi^2}(4/3)^{1/3}Z^{5/3}$ term to Thomas (1927).

### 3. `[143]` `walton-wang2016` / `zhang1998` — missing $n \ge 2$ hypothesis and AS-regular vs non-Noetherian global-dimension-2 distinction
- **Files:**
  - `folio/quantum-observable-universe/introduction/intro-named-choices.md:163`
  - `folio/quantum-observable-universe/quantum-observable-universes/qou-axioms-notes.md:7` (`n \ge 2` is stated here, but calls all $n \ge 2$ cases "Artin–Schelter regular algebras of global dimension two")
- **Current text (`intro-named-choices.md:163`):**
  > `The quadratic algebras $k\langle x_1, \dots, x_n\rangle/(\sum E_{ij} x_i x_j)$ with $E$ invertible are the Artin–Schelter regular algebras of global dimension two, Noetherian exactly when $n = 2$ \cite{zhang1998}; the universal quantum groups coacting on them are Noetherian of finite Gelfand–Kirillov dimension in the same case \cite{walton-wang2016}.`
- **Defect:** (i) **$n \ge 2$ is required**: at $n = 1$, $k[x_1]/(e_{11} x_1^2) \cong k[x]/(x^2)$ is Noetherian and has *infinite* global dimension, falsifying both "of global dimension two" and "Noetherian exactly when $n = 2$"; (ii) Artin–Schelter regularity (Artin–Schelter 1987) includes finite Gelfand–Kirillov dimension (polynomial growth), which holds only at $n = 2$ — for $n \ge 3$ these algebras have exponential growth and are Zhang's (1998) and Walton–Wang's (2016, Thms. 0.2–0.3, over an algebraically closed field $k$) *non-Noetherian global-dimension-two regular algebras*.

### 4. `[177]` `codata2022` in `sdp-regime-switch-interpretation.md:15` — retired muon-anchor `$m_\mu/m_e$` attribution for `$q_0$`
- **Files:**
  - `folio/quantum-observable-universe/observations/sdp-regime-switch-interpretation.md:15`
  - `folio/quantum-observable-universe/information-theory/swampland-island-of-consistency.md:14` (`"Calibration against the muon-to-electron mass ratio fixes q_0, not the S_5 selection."`; found in Sample 3 `[259]`)
- **Current text:**
  > `- As $q$ is held fixed at $q_0$ (the :refterm[aether deformation parameter]{#aether-parameter} from SnapPy $\mathrm{Vol}(4_1)$ and CODATA \cite{codata2022} $m_\mu/m_e$), the $(Z, N)$ scan functions as a categorical probe of the Standard Model's discrete nuclear-structure hierarchy.`
- **Defect:** Identical to the retired muon-anchor prose class: `#def:aether-parameter` $q_0$ is pinned in the current framework from the proton Borromean relation (`m_p/m_e`, row F35 of `intro-named-choices.md`), not from `Vol(4_1)` and `m_\mu/m_e` (or, if `tbl:sdp-regime-switch-table-data` was evaluated at the legacy muon-anchored $q_0 \approx 1.11$, the prose must state that historical evaluation point rather than equating it with `#aether-parameter`).

### 5. `[179]` `mayer1949,haxel-jensen-suess1949` — citation placed after torus-knot heavy belt carriers
- **File:** `folio/quantum-observable-universe/q-geometry/huygens-q-geodesic-caustic-and-belt-folding.md:36`
- **Current text:**
  > `reproducing $[2, 8, 20, 28, 50, 82, 126]$ on $K = 0, \dots, 6$ with heavy belt carriers $(T_{2,9}, T_{3,4})$ at $82$ and $(T_{2,9}, T_{3,5})$ at $126$ \cite{mayer1949,haxel-jensen-suess1949}.`
- **Defect:** Placing `\cite{mayer1949,haxel-jensen-suess1949}` at the end of the `with heavy belt carriers ...` clause visually attributes the model's torus-knot belt carriers $(T_{2,9}, T_{3,4})$ and $(T_{2,9}, T_{3,5})$ to Mayer (1949) and Haxel–Jensen–Suess (1949). Move the citation immediately after `$[2, 8, 20, 28, 50, 82, 126]$`.

### Minor `folio/references/` metadata hygiene notes from Sample 2
- `folio/references/gavrilik2001.json` & `folio/references/habiro2000.json`: **Queued in Ready PR [`litlfred/qou#21711`](https://github.com/litlfred/qou/pull/21711)** (`bd4543ac254b`, `9/9 PASS` on `merge-guard`) — promoted `gavrilik2001.json` to `article-journal` with Crossref-verified *Nucl. Phys. B Proc. Suppl.* **102–103** (2001), 298–305 (`DOI: 10.1016/S0920-5632(01)01570-5`, `issued: 2001`), and updated `habiro2000.json`'s `note` to record the held `library/1172-3/1172-3.pdf` scan.

Done when:
- All 5 prose/citation attribution items above (plus `folio/references/orlov1997.json`'s `note` and merging Ready PR `#21711` for `gavrilik2001.json` / `habiro2000.json`) are updated (with owner card where block prose meaning/scope is narrowed, per `ask-owner-before-changing.md`).

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

### Wave 31 Remediation Update (2026-12-30T23:27Z — S2)
- Opened Ready PR **[`#22093`](https://github.com/litlfred/qou/pull/22093)** (`Closes #22079`, `claude/fix-cold-audit-citations-oa-and-attested-2026-12-30` @ `fe4cfe7690099e71682a1087a57139dad926f4b3`, `merge-guard: 9/9 PASS`, `4/4 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`, `0` open-PR overlap):
  - **`qou-au2d`:** Regenerated `authors-note-open-access.md` and `closed-access-reference-index.md` (`1,484` non-OA / `1,874` cited; `audit-open-access-bibliography.py --check` exits `0`) and repaired the post-`#21664` `#meqou-annexes:app:closed-access-index` cross-paper anchor in `scripts/audit-open-access-bibliography.py:1193`.
  - **`qou-aubc` Item 2:** Added `schwinger1981` alongside `thomas1927-tf` and `scott1952` on `coupled-qou-beyond-sm-predictive-system.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au2c` Item 5:** Moved `\cite{mayer1949,haxel-jensen-suess1949}` directly onto `[2, 8, 20, 28, 50, 82, 126]` in `huygens-q-geodesic-caustic-and-belt-folding.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 3 / `qou-auyc`:** Replaced `garoufalidis2013` with `garoufalidis-kashaev2017` in `fivetwo-stokes-connection.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 2:** Clarified single-tetrahedron $\Phi_b$ simple-pole residues vs two-tetrahedron $4_1$ double-pole residues under `\cite[§1.3, §2.1]{garoufalidis-kashaev2017}` in `state-integral-residue-holomorphic-blocks.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **Deferred due to active open-PR overlap:** `accuracy-dashboard.md` template citation placement (`scripts/generate-accuracy-scorecard.py` / `ACCURACY.md` touched by open PRs `#21758` and `#21406`).

## Closed 2026-12-31T15:43:55Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Verified item by item on `origin/main` @ `8238b4b1a4`; every defect is already fixed there, no new PR needed:
- Item 1 (Orlov): `meqou-annexes/notation/glossary-fourier-mukai-transform.md:1` now cites `\cite[Thm.~2.2]{orlov1997}` with "admitting right and left adjoints"; `folio/references/orlov1997.json` note states the field and adjoint hypotheses and "unique up to isomorphism". Merge `3477466357` (PR #22060).
- Item 2 (Thomas–Fermi): the comparison block reads "a rational trial-density variational constant for the Thomas--Fermi functional"; the TFS block cites `thomas1927-tf,scott1952`; the TFSD block cites `thomas1927-tf,scott1952,schwinger1981`.
- Item 3 (Walton–Wang): the sentence is gone from `intro-named-choices.md`; `qou-axioms-notes.md:7` separates n = 2 (Artin–Schelter regular) from n ≥ 3 (non-Noetherian, exponential growth).
- Item 4 (muon anchor): `sdp-regime-switch-interpretation.md:15` and `swampland-island-of-consistency.md:14` name the proton pin.
- Item 5 (Mayer placement): citation sits directly after `[2, 8, 20, 28, 50, 82, 126]`. Merge `77846bda6a` (PR #22093).
- Metadata: PR #21711 merged (`85452f008b`).
