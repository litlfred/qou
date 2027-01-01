---
# qou-aupc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 25 ([2820:2940]) findings: wrong-paper Besser (2000) citation for rigid cohomology and Frobenius weight-2 action"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T18:07:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg2
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 25 (`[2820:2940]` of `4,706` external `\cite` occurrences, SHA-256 slice `986a568a05b5e5de .. 9e4dd8de5ccadf43` on `origin/main @ f9e0a965ad63`)**:

- **Slice composition:** `120` occurrences (`110` QOU across `folio/meqou-*/`, `10` Speculations across `speculations/folio/`, `110` unique bibliography keys).
- **Support verdict:** **`119 / 120` (`99.17%`) supported**; **`1` wrong-paper bibliography target defect** (`[2877]`, plus its sibling `occ_idx=3` on the same line) and `1` adjacent un-keyed inline citation hygiene note documented below.
- **Cumulative coverage across Waves 6–21 (`[0:2940]` of `4,706` = `62.47%`):** **`2,913 / 2,940` (`99.08%`) supported**.
- **Disjoint CSL-JSON metadata enrichments:** Shipped in Ready PR **`#21869`** (`Closes #21868`, `01ad2d7fbf5d3016be32c757b675a93d2f8a04f1`, 36 disjoint `folio/references/*.json` records).

## Primary-Source Wrong-Paper Citation Defect (1)

1. **`[2877]` (`9a9407f9dc7e8c92`) — `folio/meqou-foundations/arithmetic/frobenius-cocenter-trace-bridge.md:19` (`occ_idx=4`, `\cite[Cor. 2.2]{besser2000}`, together with sibling `occ_idx=3`, `\cite[§2, Prop. 2.1]{besser2000}` on line 19):**
   - **Prose claim:** *"Let $X_p = \mathbb{P}^1_{\mathbb{F}_p} \setminus \{0, 1, \infty\}$ with rigid cohomology $H^\bullet_{\mathrm{rig}}(X_p / \mathbb{Q}_p)$ carrying its Frobenius endomorphism $\Phi_p$ `\cite[§2, Prop. 2.1]{besser2000}`. Because $\Phi_p$ acts on $H^1_{\mathrm{rig}}(\mathbb{G}_m) = \mathbb{Q}_p \cdot [dt/t]$ as multiplication by $p$ (pure of weight $2$, `\cite[Cor. 2.2]{besser2000}`), the Kummer torsor $\mathcal{P}_{\mathrm{rig}}(X_p)$ over $X_p$ has fiber over a Teichmüller point $[a] \in X_p(\mathbb{F}_p)$ equipped with a canonical Frobenius comparison..."*
   - **Primary-source check (`library/arxiv-math-0006051v1/` and `folio/references/besser2000.json`):** `besser2000` is Amnon Besser, *"Finite and $p$-adic polylogarithms"*, `arXiv:math/0006051v1` (8 pp., published in *Compositio Mathematica* **130**(2) (2002), 215–223). Direct inspection of all three sections (`sec-000-1-introduction.md`, `sec-001-2-the-proof.md`, `sec-002-3-another-proof-of-the-main-result.md`) confirms **zero** mention of rigid cohomology $H^\bullet_{\mathrm{rig}}$, Frobenius endomorphisms on $H^1_{\mathrm{rig}}(\mathbb{G}_m)$, or Tannakian/Kummer torsors: its §2 (`sec-001-2-the-proof.md`, pp. 2–5) proves Kontsevich's congruence reducing Coleman's $p$-adic polylogarithm $\mathrm{Li}^{(p)}_n(z) = \mathrm{Li}_n(z) - p^{-n}\mathrm{Li}_n(z^p)$ modulo $p$ to $(1-z^p)^{-1}\mathrm{li}_n(z)$ (which IS what `folio/meqou-foundations/quantum-observable-universes/q-dilog-three-contexts.md:3` legitimately cites `besser2000` for).
   - **Required fix:** Keep `besser2000` unchanged for `q-dilog-three-contexts.md`, and register/cite the intended rigid-cohomology / Coleman-Tannakian primary sources in `frobenius-cocenter-trace-bridge.md:19` (e.g. Berthelot 1986/1997 / Chiarellotto–Le Stum 1998 for $H^1_{\mathrm{rig}}(\mathbb{G}_m)$ Frobenius action by $p$, and Besser, *"Syntomic regulators and $p$-adic integration I: Rigid syntomic regulators"*, *Israel J. Math.* **120** (2000), 291–334 [`arXiv:math/9909134`] or Besser, *"Coleman integration using the Tannakian formalism"*, *Math. Ann.* **322**(1) (2002), 19–48 [`arXiv:math/0006124`] for rigid fundamental-group torsors).

## Adjacent Un-Keyed Inline Citation Note (Non-Defect on `[2897]`)

- Adjacent to supported `[2897]` (`folio/meqou-geometry-and-mass/three-dimensional-quantum-gravity/ds-ads-sign-flip-obstruction-context.md:21`, `\cite{aharony-gubser-maldacena-ooguri-oz2000}`), line 19 writes raw inline `(Strominger, JHEP 0110 (2001) 034, arXiv:hep-th/0106113)` instead of a `\cite{strominger2001}` bibliography reference.

## Done when

- [ ] `folio/meqou-foundations/arithmetic/frobenius-cocenter-trace-bridge.md:19` repointed from `besser2000` to dedicated rigid-cohomology / Frobenius-torsor bibliography entries with verified locators.
- [ ] Optional cleanup: convert raw inline `(Strominger, JHEP 0110 (2001) 034, ...)` at `ds-ads-sign-flip-obstruction-context.md:19` to a registered `\cite{...}` key.

## Wave-30 Verification (`2026-12-30`)
- Verified on `origin/main @ f07fd65a0f41` that both `frobenius-cocenter-trace-bridge.md` and `ds-ads-sign-flip-obstruction-context.md` were retired upstream (`besser2000` now appears solely in `q-dilog-three-contexts.md:3`, where `[§2, Prop. 2.1]` and `[Cor. 2.2]` on finite/$p$-adic polylogarithms are primary-source verified; `0` `.md` occurrences of raw `(Strominger, JHEP 0110 (2001) ...)` remain).
