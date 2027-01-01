---
# qou-au5c
$schema: bean/1.0.0
title: 'Citation round-trip Sample 5 ([420:540]): fix CR rank-2/rank-4 Levi & 5D contact Yang-Mills attributions, Nijmegen np scattering-length source, and 3 reference metadata records'
status: in-progress
type: bug
priority: normal
tags:
  - citations
  - stabilization
created_at: 2026-12-30T03:05:00Z
updated_at: 2027-01-01T03:02:56Z
parent: qou-5vkl
---

Cold round-trip citation verification Sample 5 (`[420:540]` of `4,709` external `\cite` occurrences across QOU and Speculations in deterministic `sha256` order, audited under `qou-au9r` Item 1 on `origin/main` @ `6e5cfaac6633ef78351df2c6806714e3587112ec`; zero `folio/` prose edits while PR `#21664` is open) verified **`116 / 120` (`96.7%`)** occurrences as supported and uncovered **4** citation-support / mathematical-attribution defects (`3` new + `1` second-key occurrence of `qou-au3c` Item 1), **1** adjacent retired-muon prose currency defect, and **3** `folio/references/*.json` metadata defects:

## 1. `[539]` `dragomir-tomassini2006` (`folio/quantum-observable-universe/q-geometry/brings-qou-axiom-map.md:10`) — Real Rank-2 CR Distribution ($H_{1,0} \cong \mathbb{C}^1$) vs Complex Rank-2 State Bundle ($\mathcal{S}_p \cong \mathbb{C}^2$) & Real $d\varTheta|_H$ vs Hermitian Levi Form (`misattributed`)

- **Current text (`brings-qou-axiom-map.md:10`):**
  > *"The non-degenerate epimorphism $\epsilon \colon \Lambda^2 V \to \emptystrand$ is instantiated by the Levi form $L_\varTheta = -id\varTheta|_{H \times H}$ ([archimedean realisations](#rem:archimedean-realisations)). Because $L_\varTheta$ is alternating and non-degenerate on the rank-$2$ real distribution $H = \ker\varTheta$ `\cite{dragomir-tomassini2006}`, it furnishes the symplectic pairing that makes $V$ self-dual. This forces $\det(g_V) = 1$, selecting $\mathrm{SU}(2)$ over $\mathrm{GL}(2)$."*
- **Defects:**
  1. **Real alternating $d\varTheta|_H$ vs Hermitian Levi form $L_\varTheta$:** In Dragomir and Tomassini (`dragomir-tomassini2006`, Ch. 1, §1.1), the exterior derivative $d\varTheta|_{H \times H}$ (without $-i$) is a *real* alternating $2$-form on the real contact distribution $H$, whereas $L_\varTheta(Z, W) := -i\,d\varTheta(Z, \overline{W})$ is the **Hermitian** Levi form on $H_{1,0} \times H_{1,0}$ (whose real part on $H \times H$ is the *symmetric* bilinear form $G_\varTheta(X, Y) := d\varTheta(X, JY)$). Writing $L_\varTheta = -i\,d\varTheta|_{H \times H}$ and calling it alternating on the real distribution $H$ conflates the real symplectic $2$-form $d\varTheta|_H$ with the Hermitian Levi form.
  2. **Complex rank $1$ vs complex rank $2$ (companion to `qou-au3c` Item 1 & `[444]`):** When $H = \ker\varTheta$ has **real rank $2$** ($\dim_{\mathbb{R}} H = 2$, as on a $3$-dimensional contact/CR circle bundle over Bring's surface), the CR complex structure $J \colon H \to H$ gives $(H, J)$ **complex rank $1$** ($H_{1,0} \cong \mathbb{C}^1$, structure group $\mathrm{U}(1)$). An alternating real $2$-form on $H \cong \mathbb{R}^2$ cannot furnish a complex skew-symmetric pairing $\Lambda^2_{\mathbb{C}} \mathcal{S}_p \to \mathbb{C}$ selecting $\mathrm{SU}(2) \subset \mathrm{GL}(2, \mathbb{C})$ on the rank-$2$ complex state bundle $\mathcal{S}_p \cong \mathbb{C}^2$: the $\mathrm{SL}(2, \mathbb{C})$ determinant form $\epsilon \colon \Lambda^2_{\mathbb{C}} \mathcal{S}_p \to \mathbb{C}$ lives on the extrinsic rank-$2$ complex spinor/state bundle $\mathcal{S}$, not on the complex-rank-$1$ horizontal tangent line $H$.
- **Cross-reference (`[444]`):** Occurrence `[444]` (`quantum-observable-universes/archimedean-realisations.md:3`, second key `dragomir-tomassini2006` of `\cite{webster1978,dragomir-tomassini2006}`) is the companion site already tracked in **`qou-au3c` Item 1**; reconcile `archimedean-realisations.md:3` and `brings-qou-axiom-map.md:10` together after `#21664` lands.

## 2. `[490]` `dragomir-tomassini2006` (`folio/quantum-observable-universe/models-of-qous/self-dual-curvature.md:3`) — 5D Contact Yang–Mills Attribution & Invalid 5D Bogomolny "$c_2(P)$ Floor" Claim (`narrow / mathematically invalid`)

- **Current text (`self-dual-curvature.md:3-5`):**
  > *"In an archimedean quantum observable universe with $\dim_{\mathbb{R}} H = 4$, categorical self-duality specialises: every instanton connection $A$ on $P$ satisfies $F_A|_H = {*_H}F_A|_H$, where $*_H$ denotes the Hodge star on the four-dimensional space $H$. Under the same specialisation, the categorical Yang–Mills functional $\int_A(\star_q(F_\nabla) \cdot F_\nabla)$ becomes the ordinary Yang–Mills energy $\int_M \lVert F_A|_H \rVert^2\varTheta \wedge (d\varTheta)^2$ of the restricted curvature $F_A|_H$ on the base $M$ with respect to the contact volume form $\varTheta \wedge (d\varTheta)^2$ `\cite{blair2010,dragomir-tomassini2006}`.*
  > *The Bogomolny trick decomposes $\lVert F_A|_H \rVert^2 = \lVert F_A^+ \rVert^2 + \lVert F_A^- \rVert^2$ into its self-dual and anti-self-dual pieces. The self-dual part $\int \lVert F_A^+ \rVert^2$ is a topological invariant (the second Chern number $c_2(P)$) and cannot be lowered."*
- **Defects:**
  1. **Citation scope:** Blair (`blair2010`) and Dragomir–Tomassini (`dragomir-tomassini2006`) define the contact volume form $\varTheta \wedge (d\varTheta)^2$ on a $5$-dimensional contact/CR manifold ($\dim_{\mathbb{R}} H = 4$), not the horizontal Yang–Mills functional or $5$-dimensional contact instantons (treated in R. Wang, *"On $K$-contact instantons"*, arXiv:1212.5222; D. Baraglia and P. Hekmati, *Adv. Theor. Math. Phys.* **19** (2015), 613–644).
  2. **Invalid Bogomolny / $c_2(P)$ statement on line 5 (not backed by Lean `QOU.self_dual_curvature` at `QOU/Core/Propositions.lean:38`, which only projects `inst.self_dual hn`):**
     - Even on a $4$-manifold, $\int \lVert F_A^+ \rVert^2$ is **not** a topological invariant — what is topological is the *difference* $\int (\lVert F_A^+ \rVert^2 - \lVert F_A^- \rVert^2) = 8\pi^2 k$, yielding $\int \lVert F_A \rVert^2 = 8\pi^2 k + 2\int \lVert F_A^- \rVert^2$ (for $k \ge 0$).
     - On a $5$-dimensional contact manifold $(M^5, \varTheta)$, $c_2(P) \in H^4(M^5; \mathbb{Z})$ is a $4$-cohomology class rather than a scalar Chern number, and $d\bigl(\mathrm{tr}(F_A \wedge F_A) \wedge \varTheta\bigr) = \mathrm{tr}(F_A \wedge F_A) \wedge d\varTheta \neq 0$, so $\int_{M^5} \mathrm{tr}(F_A \wedge F_A) \wedge \varTheta$ is topological/stationary only on basic connections satisfying the transverse contact-instanton condition ($\iota_\xi F_A = 0$, $F_A \wedge d\varTheta = 0$ on $H^-$).

## 3. `[520]` `pdg2024` (`folio/quantum-observable-universe/introduction/accuracy-dashboard.md:37`) — Partial-Coverage Misattribution of Nijmegen Low-Energy $np$ Scattering Lengths $(a_t, a_s) = (+5.419, -23.740)\;\mathrm{fm}$ (`narrow / misattributed`)

- **Current text (`accuracy-dashboard.md:37`, Experimental Reference column):**
  `| Pion-Compton NN scattering lengths (a_t, a_s) & proton polarizabilities (α_E^(p), β_M^(p)) | +5.4171 / -23.698 fm; 10.79 / 2.41 | +5.419 / -23.740 fm; 11.2 / 2.5 \cite{pdg2024} | ...`
- **Defect:** `pdg2024` (Navas et al., Phys. Rev. D **110**, 030001 (2024)) tabulates the proton electric and magnetic polarizabilities $(\alpha_E^{(p)}, \beta_M^{(p)}) = (11.2 \pm 0.4, 2.5 \pm 0.4) \times 10^{-4}\;\mathrm{fm}^3$, **not** the low-energy $np$ S-wave triplet and singlet scattering lengths $(a_t, a_s) = (+5.419 \pm 0.007, -23.740 \pm 0.020)\;\mathrm{fm}$. As the upstream producer `computations/standard_model/miyazawa_mu_twostage_mb_and_cat6_scales_probe.py:78-81` explicitly labels (`"nijmegen_a_t_np_fm": "5.419"`, `"nijmegen_a_s_np_fm": "-23.740"`), those scattering lengths come from the empirical nucleon-nucleon scattering evaluation (Dumbrajs et al., Nucl. Phys. B **216** (1983), 277; Klarsfeld, Martorell & Sprung, J. Phys. G **10** (1984), 165; Machleidt, Phys. Rev. C **63** (2001), 024001, Table II).
- **Companion site:** `folio/quantum-observable-universe/observations/miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison.md:7` quotes $+5.419 \pm 0.007\;\mathrm{fm}$ and $-23.740 \pm 0.020\;\mathrm{fm}$ with no citation key.

## 4. Adjacent Stale Retired-Muon Prose & `folio/references/*.json` Metadata Defects Surfaced in `[420:540]`

- **Stale retired muon-anchor prose (`[536]` `folio/quantum-observable-universe/mass-archimedean-realisation/rho-k-graded-expansion-accuracy.md:15`):** `\cite{codata2022}` itself is supported (*"No CODATA `\cite{codata2022}` nucleon masses enter"*), but the immediately preceding sentence still reads *"The leading-order constituents $Z m_{\mathfrak{p}} + N m_{\mathfrak{n}} + Z m_e$ are the muon-anchored nucleon and electron masses"* (sibling to `qou-au2c` Item 4).
- **Missing `issued` / `container-title` & raw PDF ALL-CAPS in `folio/references/*.json`:**
  1. `folio/references/murakami2004a.json` (`[454]`): add `"issued": {"date-parts": [[2004]]}`, `"container-title": "International Journal of Mathematics"` (vol. 15, no. 6, pp. 543–552, DOI `10.1142/S0129167X04002454`), and normalize ALL-CAPS `"MURAKAMI"` / `"HITOSHI"` and title.
  2. `folio/references/morita2011.json` (`[458]`): add `"issued": {"date-parts": [[2011]]}` and `"container-title": "Symmetry, Integrability and Geometry: Methods and Applications"` (`SIGMA` **7** (2011), 115, DOI `10.3842/SIGMA.2011.115`).
  3. `folio/references/morita2012.json` (`[482]`): add `"issued": {"date-parts": [[2012]]}` (`arXiv:1203.3404`) and normalize ALL-CAPS `"family": "MORITA"` -> `"Morita"`.

## Done when
- `brings-qou-axiom-map.md:10` and `archimedean-realisations.md:3` (`qou-au3c` Item 1) distinguish the real alternating $2$-form $d\varTheta|_H$ / Hermitian Levi form $L_\varTheta$ on the complex-rank-$1$ CR distribution $H$ from the $\mathrm{SL}(2, \mathbb{C})$ symplectic form on the rank-$2$ complex state bundle $\mathcal{S}$;
- `self-dual-curvature.md:3-5` states the Bogomolny identity accurately ($\int (\lVert F_A^+ \rVert^2 - \lVert F_A^- \rVert^2)$, plus the $5\mathrm{D}$ basic/transverse contact-instanton hypothesis and literature citation);
- `accuracy-dashboard.md:37` and `miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison.md:7` cite the empirical $np$ scattering-length source alongside `\cite{pdg2024}` for proton polarizabilities;
- `rho-k-graded-expansion-accuracy.md:15` clarifies legacy muon-anchored table wording vs `CAL-1/2/3`, and `murakami2004a.json`, `morita2011.json`, `morita2012.json` carry `"issued"` and normalized casing (**`murakami2004a.json`, `morita2011.json`, and `morita2012.json` queued with Crossref publisher metadata in Ready PR [`litlfred/qou#21711`](https://github.com/litlfred/qou/pull/21711) @ `bd4543ac254b`**).

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Re-check, not claimed 2026-12-31T15:46:50Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Every item re-read on `origin/main` @ `8238b4b1a4` (paths under `folio/`; the paper now lives in the five `meqou-*` folders). External DOIs and page numbers were not re-verified.
- Item 1 (CR rank-2 Levi form, SU(2) over GL(2)): OPEN, `meqou-geometry-and-mass/q-geometry/brings-qou-axiom-map.md:10`.
- Item 2 (5D contact Yang–Mills attribution; 'self-dual part is c_2'): OPEN, `meqou-foundations/models-of-qous/self-dual-curvature.md:3,5`.
- Item 3 (np scattering lengths): PARTLY; dashboard `accuracy-dashboard.md:37` still cites `pdg2024`; the comparison block now cites `ericson-weise1988, dumbrajs1983` (`791d13e82c`).
- Item 4 prose ('muon-anchored nucleon and electron masses'): OPEN, `meqou-standard-model/mass-archimedean-realisation/rho-k-graded-expansion-accuracy.md:15`. Item 4 reference records: fixed (murakami2004a pages read 547-555 against this bean's 543–552; not re-verified externally).

## Update 2026-12-31T22:41:12Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Claimed. All four open items change what the paper states (item 1 SU(2) over GL(2) wording, item 2 5D contact Yang–Mills attribution and the c_2 sentence, item 3 dashboard np-scattering source, item 4 'muon-anchored' prose); exact before/after wording goes to the swarm manager for an owner card before any PR.

## Finding 2026-12-31T22:43:19Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
Item 4 prose (`rho-k-graded-expansion-accuracy.md:15`, "muon-anchored nucleon and electron masses"): the sentence is TRUE of the numbers it describes. `computations/rho-k-graded-atomic-mass.witness.json` records `q0Anchor: muon`, `q0Value: 1.10997859564…`, reason "reads LO proton and neutron masses from canonical_mass facade (muon-anchored)"; the producer `computations/rho_k_graded_atomic_mass.py` reads the same facade. Rewording it to the proton pin would make the prose false. The open question is whether to recompute the table at the proton pin (a compute task), not a citation fix. Items 1, 2 and 3 are with the swarm manager as before/after wording for an owner card.

## Finding 2026-12-31T23:03:44Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
PROSE vs WITNESS mismatch, not fixed: `rho-k-graded-expansion-accuracy.md:15` says "0.19% mean error and 0.30% maximum error across the published Z = 1..10 table"; the declared witness `computations/rho-k-graded-atomic-mass.witness.json` has `mean_abs_err_pct = 0.4939`, `max_abs_err_pct = 0.6201` over 10 rows (`q0Anchor: muon`). Reported to the swarm manager for the compute lane. Items 1 and 2 are parked by owner card ("B Settle dimension first"); item 3 waits on the dashboard-source card.

## Update 2026-12-31T23:41:47Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
Owner card 2026-12-31 ~23:30Z (relayed by the swarm manager). Draft PR #22314 (@ `bfc4fff0c35b`): the block's error figures now come from the witness through the value template (0.49 % mean, 0.62 % max, Z = 1..10; '60 decimal places'). Draft PR #22318 (@ `7a62f5470145`): item 3, the dashboard cites `ericson-weise1988`, `dumbrajs1983` for the np scattering lengths. Items 1 and 2 stay parked (dimension research first).

## Update 2027-01-01T03:02:56Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
PR #22314 merged as `71ab6d7d1d` (error figures from the witness; line 11 says the residual is open) and PR #22318 as `76f8466a9e` (item 3: dashboard np scattering lengths cite `ericson-weise1988`, `dumbrajs1983`). Item 4 is settled (prose accurate; recompute question noted above). STILL OPEN, parked by owner card "B Settle dimension first": items 1 and 2. A wording proposal for "receives full coverage" (same block, line 11) is with the swarm manager. This bean stays in-progress for items 1 and 2 only.
