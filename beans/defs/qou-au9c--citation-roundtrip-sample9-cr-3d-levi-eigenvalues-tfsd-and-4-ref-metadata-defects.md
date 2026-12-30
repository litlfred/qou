---
# qou-au9c
$schema: bean/1.0.0
title: 'Citation round-trip Sample 9 ([900:1020]): fix CR 3-manifold two-Levi-eigenvalue contradiction in cr-structure-lorentzian-lift, TFSD companion cite, and 4 ref metadata defects'
status: in-progress
type: bug
priority: normal
tags:
    - citations
    - stabilization
created_at: 2026-12-30T11:32:00Z
updated_at: 2026-12-30T11:55:00Z
parent: qou-5vkl
---

Cold round-trip citation verification Sample 9 (`[900:1020]` of `4,706` external `\cite` occurrences across `folio/meqou-*` and `folio/speculative-open-problems/` on `origin/main` @ `1416b836a58edb38e00fac849ad1028ba4913e71`, audited under `qou-au9r` Item 1 with canonical `folio/meqou-<vol>/<rest> -> folio/quantum-observable-universe/<rest>` hash-key normalization preserving bit-for-bit continuity with Samples 1–8: `[899] = 3213a25cd4ed341c`, `[900] = 3218f47ced195c1d` .. `[1019] = 388594d53018f28d`, `0` overlap) verified **`118 / 120` (`98.3%`)** sampled occurrences as supported and uncovered **2** in-slice defects (`1` mathematical/CR-dimension misattribution + `1` companion `TFSD` attribution) plus **4** `folio/references/*.json` metadata cleanups:

## 1. `[909]` `fefferman1976` (and companion `\cite{lee1986}` on line 17) — `folio/meqou-standard-model/gravity-spacetime/cr-structure-lorentzian-lift.md:12-32` & `folio/quantum-observable-universe/lean/QOU/Core/FeffermanLorentzianHorizonEntropy.lean:23-24` — Asserts Two Principal Levi Eigenvalues $\ell_1, \ell_2 > 0$ on a CR 3-Manifold $(M^3, H, J, \theta)$ (`misattributed / CR-rank-1-Levi-eigenvalue-contradiction`)

- **Current text (`cr-structure-lorentzian-lift.md:12-20, 28-32`):**
  > *"On any strictly pseudoconvex contact CR three-manifold $(M^3, H, J, \theta)$ with contact distribution $H = \ker\theta$, complex structure $J$ on $H$, positive-definite Levi form $L_\theta$ of principal eigenvalues $\ell_1, \ell_2 > 0$, and Reeb vector field $R_\theta$, Charles L. Fefferman's canonical conformal circle-bundle construction \cite{fefferman1976} — in John M. Lee's intrinsic pseudohermitian contact-form formulation \cite{lee1986} on the canonical circle bundle $\pi \colon C(M^3) \to M^3$ ... Its Gram determinant $\det G_{\mathrm{Feff}} = -\ell_1 \ell_2 < 0$ is independent of the Reeb connection shift $\omega_0(R_\theta)$, and an explicit unimodular congruence diagonalises $g_\theta$ to $\mathrm{diag}(-1, 1, \ell_1, \ell_2)$"*
- **Mathematical & primary-source defect:**
  1. On any $3$-dimensional CR manifold ($2n + 1 = 3 \implies n = 1$), $H = \ker\theta$ has **real dimension $2$** (**complex dimension $1$**), and the real pseudohermitian Levi metric $G_\theta(X, Y) := d\theta(X, JY)$ ($J^2 = -\mathrm{Id}_H$) is $J$-invariant: $G_\theta(JX, JY) = d\theta(JX, -X) = d\theta(X, JX) = G_\theta(X, X)$ and $G_\theta(X, JX) = d\theta(X, -X) = 0$. Consequently, in every $J$-adapted real basis $\{e_1, J e_1\}$ of $H$, $G_\theta$ is isotropic $\mathrm{diag}(\ell, \ell)$ with **a single principal Levi eigenvalue $\ell > 0$** ($\ell_1 = \ell_2 = \ell$, $\det G_{\mathrm{Feff}} = -\ell^2 < 0$).
  2. Volume I's own `folio/meqou-geometry-and-mass/brings-surface/core-levi-form.md:46` states this exact theorem explicitly: *"The Levi datum of $\ker\varTheta$ is this one scalar: there is no pair of Levi eigenvalues and no Levi condition number in dimension $3$."* Two independent principal Levi eigenvalues $\ell_1, \ell_2 > 0$ exist in Fefferman (1976) and Lee (1986, §2) only for $n = 2$ (a $5$-dimensional CR manifold $M^5$, whose canonical circle bundle $C(M^5)$ is $6$-dimensional of Lorentzian signature $(5, 1)$).
- **Fix:** State accurately in `cr-structure-lorentzian-lift.md:12-32` (and the docstring of `FeffermanLorentzianHorizonEntropy.lean:23-24`, with owner card if prose scope changes) that the $4 \times 4$ `SL_4` congruence holds algebraically for any positive-definite symmetric screen form $\mathrm{diag}(\ell_1, \ell_2)$ ($\ell_1, \ell_2 > 0$) on a real rank-$2$ distribution $H$, and specialises on a CR $3$-manifold $(M^3, H, J, \theta)$ to the $J$-invariant Fefferman–Lee Levi metric with $\ell_1 = \ell_2 = \ell > 0$.

## 2. `[1011]` `thomas1927-tf` (`folio/meqou-standard-model/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md:4`) — Direct In-Slice Companion of `qou-au2c` Item 2 & `qou-au7c` Item 4 (`narrow`)

- Attaches `\cite{thomas1927-tf}` alone to the three-term variational `TFSD` atomic electron-binding formula $B_e^{\mathrm{TFSD}}(Z) = m_e \alpha_{\mathrm{EM}}(q_0)^2\bigl(\tfrac{1225}{144(12\pi)^{2/3}} Z^{7/3} - \tfrac{1}{2} Z^2 + \tfrac{22}{9\pi^2}(4/3)^{1/3} Z^{5/3}\bigr)$, omitting `\cite{scott1952}` for $-\tfrac{1}{2}Z^2$, `\cite{schwinger1981}` (or `schwinger1980`) for $+\tfrac{22}{9\pi^2}(4/3)^{1/3} Z^{5/3}$, and R. E. Roberts (*Phys. Rev.* **170**, 8–11, 1968, DOI `10.1103/PhysRev.170.8`) for the rational variational constant $\tfrac{1225}{144(12\pi)^{2/3}}$ (contrast `[958]` `folio/meqou-empirics/observations/coupled-qou-beyond-sm-predictive-system-comparison.md:7`, which already cites `\cite{thomas1927-tf, scott1952, schwinger1981}` on the same expression).

## 3. `folio/references/*.json` Metadata Cleanups Surfaced in `[900:1020]`

1. **`folio/references/susskind-thorlacius1993.json` (`[927]`):** Missing `"issued"` year (`arXiv:hep-th/9308100v1`, Aug 1993, held at `library/arxiv-hep-th-9308100v1/`; published as L. Susskind and L. Thorlacius, *Phys. Rev. D* **49**(2) (1994), 966–974, DOI `10.1103/PhysRevD.49.966` — verify against Crossref before promoting).
2. **`folio/references/feray-meliot2012.json` (`[1014]`):** Garbled mid-word splice in `"note"` (`"Central limit theorem for the q-Plancherel measure on Young PDF library/arxiv-1001.2180v2/ — ... diagrams, with convergence rate..."`, where a library-join note was pasted inside `"Young diagrams"`), plus missing volume/issue/page (`Probab. Theory Relat. Fields` **152**(3–4) (2012), 589–624).
3. **`folio/references/andersen-hansen2006.json` (`[910, 995]`):** Missing space before `"PDF library/arxiv-math-0506456v1/"` in `"note"` and missing volume/issue/page (`J. Knot Theory Ramifications` **15**(4) (2006), 479–502, DOI `10.1142/S0218216506004555`).
4. **`folio/references/pachner1991.json` (`[953]`), `birman-lubotzky-mccarthy1983.json` (`[908]`), and `bohr1913.json` (`[996]`):** Unverified/missing volume & page fields noted from earlier egress-blocked sessions (`pachner1991`: *Eur. J. Combin.* **12**(2) (1991), 129–145, DOI `10.1016/S0195-6698(13)80080-7`; `birman-lubotzky-mccarthy1983`: *Duke Math. J.* **50**(4) (1983), 1107–1120; `bohr1913`: *Phil. Mag.* (6) **26**(151) (1913), 1–25 — verify each against Crossref).

## Done when
- `cr-structure-lorentzian-lift.md:12-32` and `FeffermanLorentzianHorizonEntropy.lean:23-24` distinguish general rank-$2$ screen eigenvalues $(\ell_1, \ell_2)$ from the $J$-invariant CR $3$-manifold case $\ell_1 = \ell_2 = \ell > 0$ (consistent with `core-levi-form.md:46` and Fefferman 1976 / Lee 1986);
- `lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md:4` cites Scott (1952), Schwinger (1980/1981), and Roberts (1968) alongside `thomas1927-tf` (tracked with `qou-au2c` Item 2);
- `susskind-thorlacius1993.json`, `feray-meliot2012.json`, `andersen-hansen2006.json`, `pachner1991.json`, `birman-lubotzky-mccarthy1983.json`, and `bohr1913.json` metadata cleanups are applied after Crossref verification.

## Progress (`2026-12-30T11:55Z` — Item 3 CSL-JSON Metadata Cleanups Packaged in Ready PR `#21730`)
- All 6 bibliography JSON metadata cleanups in §3 (`susskind-thorlacius1993.json`, `feray-meliot2012.json`, `andersen-hansen2006.json`, `pachner1991.json`, `birman-lubotzky-mccarthy1983.json`, `bohr1913.json`) are verified against publisher records and packaged in Ready PR **[`#21730`](https://github.com/litlfred/qou/pull/21730)** (`Closes #21729`, `claude/bibliography-csl-hygiene-batch2-2026-12-30` @ `b219828f7c4741d4baa469f82642607de61838e7`, **`9/9 PASS`** on `merge-guard.ts`).
- Items 1 (`cr-structure-lorentzian-lift.md` / `FeffermanLorentzianHorizonEntropy.lean`) and 2 (`lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md`) remain open pending math/content card.
