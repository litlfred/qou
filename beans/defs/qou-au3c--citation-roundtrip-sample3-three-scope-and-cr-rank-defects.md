---
# qou-au3c
$schema: bean/1.0.0
title: 'Citation round-trip QA (qou-au9r Sample 3): 3 attribution/scope defects (CR rank-4 vs rank-2 & U(2) vs SU(2), Cartan-Eilenberg dual coordinate-ring HKR clash, BQP Jones plat-closure scope)'
status: completed
type: bug
priority: normal
tags:
    - citations
    - qa-drain
    - stabilization
created_at: 2026-12-30T02:02:00Z
updated_at: 2026-12-31T17:50:06Z
parent: qou-5vkl
---

Uncovered during cold round-trip citation verification Sample 3 (`[180:300]`, `120` external `\cite{...}` uses across QOU and Speculations in deterministic `sha256(f"{rel}:{occ_idx}:{key}")` order on `origin/main` @ `6e5cfaac6633`; `117 / 120` [`97.5%`] supported, `1` CR-rank/structure-group error, `2` scope-narrow defects; filed without `folio/` edits while PR `#21664` is open; see `qou-au9r` and Wave-6 sibling `qou-au2c`).

### 1. `[276]` `webster1978,dragomir-tomassini2006` — CR contact distribution rank $4$ vs rank $2$ and $\mathrm{U}(2)$ vs $\mathrm{SU}(2)$ (knock-on of Q23)
- **File:** `folio/quantum-observable-universe/quantum-observable-universes/archimedean-realisations.md:3`
- **Current text:**
  > `1. **Volume constraint:** The Levi form $L_\varTheta = -id\varTheta|_{H \times H}$ is non-degenerate on the rank-$4$ distribution $H = \ker\varTheta$ \cite{webster1978,dragomir-tomassini2006}, realising the categorical volume form $\epsilon \colon \Lambda^2 V \to \emptystrand$. The induced Hodge star forces the structure group to be $\mathrm{SU}(2)$.`
- **Defect:**
  1. Every archimedean CR QOU model referenced via `ex:c-quantum-observable-universe` (`q-geometry/brings-qou-4tuple.md:13`, `models-of-qous/ale.md:3`, `models-of-qous/calabi-yau.md:3`) is a **$3$-dimensional** strictly pseudoconvex CR manifold ($2n + 1 = 3, n = 1$), whose contact distribution $H = \ker\varTheta$ has **real rank $2$** (complex rank $1$), **not rank $4$** (the same rank-4 vs rank-2 defect fixed by Q23 on `q-geometry/brings-qou-axiom-map.md`, missed here; the rank-2 complex fibre $V$ lives in the principal $\mathrm{SU}(2)$-bundle $P \to M$ / associated state bundle, not in $H = \ker\varTheta$).
  2. Even on a $5$-dimensional strictly pseudoconvex CR manifold ($n = 2$, real rank $4$), non-degeneracy and positivity of the Levi form in Webster (1978) and Dragomir–Tomassini (2006) reduce the horizontal frame group only to $\mathrm{U}(2)$, not $\mathrm{SU}(2)$ (reducing $\mathrm{U}(2) \to \mathrm{SU}(2)$ requires a nowhere-vanishing complex volume $(2,0)$-form $\epsilon$, not a Hodge star).

### 2. `[204]` `cartan1956` — parenthetical `(or its dual, the coordinate ring of the group)` is false for algebra Hochschild cohomology
- **File:** `folio/quantum-observable-universe/mechanics-of-the-aether/classical-shadow-of-the-substrate.md:3`
- **Current text:**
  > `For $q = 1$ the aether algebra is the universal enveloping algebra $\mathcal{U}(\mathfrak{g})$ of the semisimple Lie algebra $\mathfrak{g}$ (or its dual, the coordinate ring of the group). Its Hochschild cohomology with coefficients in a bimodule $M$ is the Lie algebra cohomology of $\mathfrak{g}$ with coefficients in $M$ made into a $\mathfrak{g}$-module by the adjoint action, $HH^{n}(\mathcal{U}(\mathfrak{g}), M) \cong H^{n}(\mathfrak{g}, M^{\mathrm{ad}})$ \cite{cartan1956}.`
- **Defect:** Cartan & Eilenberg (1956, Ch. XIII, Thm. 5.1) establishes $HH^n(\mathcal{U}(\mathfrak{g}), M) \cong H^n(\mathfrak{g}, M^{\mathrm{ad}})$ for the **universal enveloping algebra** $\mathcal{U}(\mathfrak{g})$, **not** for *"its dual, the coordinate ring of the group"* $\mathcal{O}(G)$: as a smooth commutative algebra, $\mathcal{O}(G)$ has *algebra* Hochschild cohomology $HH^2(\mathcal{O}(G), \mathcal{O}(G)) \cong \Gamma(G, \bigwedge^2 TG) \cong \mathcal{O}(G) \otimes \bigwedge^2 \mathfrak{g} \neq 0$ by Hochschild–Kostant–Rosenberg (e.g. rank $3$ over $\mathcal{O}(\mathrm{SL}_2)$). On the dual coordinate Hopf algebra $\mathcal{O}(G)$, it is **coalgebra (Cartier / rational-group) cohomology** $H^n_{\mathrm{coalg}}(\mathcal{O}(G), M)$, not algebra Hochschild cohomology $HH^n(\mathcal{O}(G), M)$, that vanishes in degrees $1, 2$ for reductive $G$ in characteristic $0$.

### 3. `[269]` `freedman2003, aharonov2009` — missing plat-closure / trace-normalisation and root-of-unity order hypotheses (knock-on of Q38)
- **File:** `folio/speculative-open-problems/p-vs-np-framing/pnp-cost-model-identification.md:4`
- **Current text:**
  > `At unitary-fusion roots of unity ([Freedman--Larsen--Wang Jones--Wenzl density](#quantum-observable-universe:prop:flw-jones-wenzl-density)) this matches the Freedman--Kitaev--Larsen--Wang and Aharonov--Jones--Landau theorem that additive Jones approximation is $\mathrm{BQP}$-complete \cite{freedman2003, aharonov2009}`
- **Defect:** Knock-on of Q38 (`p-vs-np-framing/qou-p-neq-np.md`): Freedman–Kitaev–Larsen–Wang (2003) and Aharonov–Jones–Landau (2009) prove $\mathrm{BQP}$-completeness specifically for additive approximation of the Jones polynomial **of the plat closure of a braid** (to within the $d^{n/2}$ additive error scale of `aharonov2009`, or $d^n$ on trace closure) at a primitive root of unity $e^{2\pi i/k}$ with $k \ge 5, k \ne 6$, not unnormalised additive approximation on general link diagrams.

### Minor `folio/references/` metadata hygiene notes from Sample 3
- `folio/references/hikami2001.json`: missing `"issued": { "date-parts": [[2001]] }` (held PDF front matter reads `arXiv:math-ph/0105039v1 28 May 2001`).
- `folio/references/tong-sm-lectures.json`: missing `"issued"` (or `note` clarifying undated Cambridge lecture notes).
- Companion sites added to `qou-au2c` Items 2 & 4 from Sample-3 context windows: `nuclear-interactions/isobaric-qbeta-wigner-tfs-conjecture.md:3` (`B_e^{\mathrm{TFS}}(Z)` citing `thomas1927-tf` without `scott1952`) and `information-theory/swampland-island-of-consistency.md:14` (retired muon-to-electron `$q_0$` calibration prose).

Done when:
- All 3 items above (and the `hikami2001.json` `issued` field) are updated after PR `#21664` lands (with owner card where block prose scope/meaning is narrowed, per `ask-owner-before-changing.md`).

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Claimed 2026-12-31T15:46:50Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Every item re-read on `origin/main` @ `8238b4b1a4` (paths under `folio/`; the paper now lives in the five `meqou-*` folders). External DOIs and page numbers were not re-verified.
- Item 1 (CR rank-4 vs rank-2, U(2) vs SU(2)): OPEN, `meqou-foundations/quantum-observable-universes/archimedean-realisations.md:3`.
- Item 2 (Cartan–Eilenberg / HKR): fixed (`3477466357`).
- Item 3 (BQP Jones plat-closure scope): OPEN, `speculative-open-problems/p-vs-np-framing/pnp-cost-model-identification.md:4`.
- `hikami2001.json`: fixed. `tong-sm-lectures.json`: OPEN (no `issued`, note does not say undated).
- Companions (TFS cite, swampland proton pin): fixed.

## PR opened 2026-12-31T17:19:27Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
Draft PR #22240 (`claude/citation-scope-au3c-au4c-2026-12-31` @ `48cadaaf9c76`): item 1 (rank 2; U(2) to SU(2) from the volume form), item 3 (plat closure, k ≥ 5, k ≠ 6) and the `tong-sm-lectures.json` note. Owner tap relayed by the swarm manager: "A Open with all three (Recommended)". KG-UPDATE PASS. With that PR every item of this bean is addressed; close on merge.

## Closed 2026-12-31T17:50:06Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
PR #22240 merged as `0e086a0953`: items 1 and 3 and the `tong-sm-lectures.json` note are on main; item 2 and `hikami2001.json` were fixed earlier (`3477466357`, `85452f008b`). Nothing left open.
