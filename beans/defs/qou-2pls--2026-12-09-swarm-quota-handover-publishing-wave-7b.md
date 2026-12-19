---
# qou-2pls
$schema: bean/1.0.0
title: '2026-12-09 Swarm Quota Handover: Publishing, Wave-7B Accuracy Closures, Draft PRs #13318-#13324, Paper Detangle, & Chemistry Toolbox'
status: completed
type: task
priority: high
created_at: 2026-12-09T16:38:56Z
updated_at: 2026-12-19T05:00:00Z
parent: qou-5vkl
---

## Context & Quota Pause (2026-12-09)

Weekly quota reached the `<= 5%` reserve threshold after landing **80 merged PRs** across Waves 1–7 and the Paper PDF LaTeX hotfix onto `origin/main`. All subagents and background cron timers were cleanly terminated (`0` lost work), and all 7 in-flight worktree branches were committed, pushed to `origin`, and opened as Draft PRs (`#13318`–`#13324`).

---

## 1. Publishing & Corpus State at Handover (`origin/main`)

- **`ACCURACY.md` & `folio/quantum-observable-universe/introduction/accuracy-dashboard.{md,ts}`:** Refreshed and audited across `82` upstream witnesses (`0` hygiene leaks) in `#13316` (`337cb591c052`), including `[Derived]` promotion of Type-B boundary-pole muon mass (`-1.0250 ppb`, `0.047σ`) and the 27-term Standard Model Lagrangian + 26-parameter derivation ledger (`intro-sm-26-parameters.{md,ts}`, `sm-params-intro.{md,ts}`).
  - *5-minute follow-up once `qou-w7a5` lands:* Wire the new `#13312` (`nilsson-deformed-shell-and-oddodd-pairing.witness.json`) keys (`11.15%` `1,009`-transition $Q_{\beta^-}$ median and `${}^{210}\mathrm{Po}$ `+3.413 dex` derived-$Q_\alpha$ cliff closure) directly into `scripts/generate-accuracy-scorecard.py` so top-level `ACCURACY.md` displays the post-`#13312` nuclear figures alongside the older 3D simplicial rows.
- **`Paper PDF` (`paper-pdf.yml`) & `Site publish` (`site-publish.yml`):**
  - Root cause of `48305996029` / `48328336081` (`errors=80`) diagnosed and fixed on `origin/main`: `w6s6_s1_dm31_ev2` and `w6s6_s1_dm21_ev2` in `folio/values/registry.ts` had `units: "eV^2"`, causing `render-value.ts` to emit `\text{eV^2}` (`4` occurrences $\times$ `4` `\mathchoice` branches $\times$ `5` error lines = `80` `Missing $ inserted` errors), plus ``[`|Err|`]`` unparsed table header pipe in `fujita-miyazawa-3n-bbn-qvalues-comparison.md` and pandoc `[@...]` citations in 5 Wave-7 blocks. Both `paper-pdf.yml` and `site-publish.yml` re-dispatched on `origin/main`.

### Key Wave 6–7 Milestones Landed on `origin/main` (`#13305`–`#13317` + PDF hotfix)
- **`#13305` / `#13309` (`qou-w6s5`, `qou-w7a3`):** Stage-`T2` heavy-quark Pendleton–Ross / Georgi–Jarlskog identities (`m_t = 172.514 GeV` `-0.033%`, `m_c = 1.2757 GeV` `+0.21%`, `m_b = 4.097 GeV` `-2.07%`), 1-loop dim-5 Weinberg-operator RG, chiral Kaplan–Manohar $m_u/m_d = 0.4779$ (`+0.070σ`), Bring-$\mathbb{Z}_5$ CKM $\alpha = 83.85^\circ\text{–}84.60^\circ$ (`-0.13σ`), $\bar\theta_{\mathrm{tree}} = 0$.
- **`#13306` (`qou-w6s6`):** Stage-`T2` `BringA4SeesawPMNS.lean` — Weinberg-locked Type-I seesaw ($\Delta m_{31}^2 = 2.554 \times 10^{-3}\;\mathrm{eV}^2$ `+1.61%`, $\Delta m_{21}^2/\Delta m_{31}^2 = 16 h_0^4 = 0.03056$, $\sum m_\nu = 0.0594\;\mathrm{eV}$) & radical-free $6\times$-cleared Bring-$A_4$ + Georgi–Jarlskog PMNS ($\theta_{13} = 8.483^\circ$ `-0.36σ`).
- **`#13307` / `#13312` (`qou-w6n4`, `qou-w7a2`):** Stage-`T2` Davies–Nix $1/r$ Coulomb + $\kappa_{SS}(q_0) = \tfrac{9}{4}q_0^{-1}$ droplet stiffening (`159.4% -> 14.3%` heavy-$A$ slope; `1,051`-emitter $Q_\alpha$ median `13.68%`) + `NilssonDeformedShellAndOddOddPairing.lean` (`1,009`-transition composite $Q_{\beta^-}$ median `24.43% -> 10.84%–11.32%`, `1,004/1,009` exothermic, odd-odd `29.48% -> 9.73%`; ${}^{210}\mathrm{Po}$ $N=126$ cliff `+21.07 -> +3.413 dex`; ${}^{238}\mathrm{U}$ `+0.0029%` / `+0.0158 dex`).
- **`#13308` (`qou-w7a1`):** Stage-`T2` `FujitaMiyazawaThreeBodyAndBbnQValues.lean` (${}^4\mathrm{He}$ `-4.355% -> +0.0733%`, 12 primordial BBN $Q$-values `34.3% -> 1.071%` median, `d+d` mirror split `+33.84% -> -0.7833%`).
- **`#13310`–`#13311`, `#13313`–`#13315`, `#13317`:** Stage-`T2` `FibreRankTwoAndE0Closure.lean` (`qou-ihvf + qou-b7w0`), `NonKoszulLengthFiltrationStabilization.lean` (`qou-533j`), `NamedChoiceWave2Closures.lean` (`qou-nt00`, counted Named Choices `19 -> 11`), `FeynmanHistoryVsSpectralCollapse.lean` + 9-classical/7-new *For mathematicians* highlights (`#13317`), and strangler baseline drains (`local-classical` `-37`, `coev-routing` `-11`, `pre-transcription` `-27`, `base-ring` `-26`, `transcendental-per-theorem` `-54`).

---

## 2. Checkpointed Draft PRs Ready to Finish & Merge First (`#13318`–`#13324`)

Resume in order of highest immediate impact / completion percentage:

1. **PR `#13318` (~98% complete — Notation & Categorical Bra-Ket):**
   - Branch: `claude/categorical-bra-ket-definition-and-notation-20261209` (`4f1537f8fd4b`, worktree `ws15-p3-p5-p6`).
   - Scope: Stage-`T1` `QOU/Foundations/CategoricalBraKet.lean`, `glossary-categorical-bra-ket`, `categorical-bra-ket-complements`, asymmetric math-default / physics-exception directive in `notation-collisions.md`, and `intro-physics-notation-translation` in §0.4 *For physicists*.
   - Remaining: Rebase onto `origin/main`, run single-module Lean + `check-references-bib.ts` + pre-merge gate, mark ready, merge.
2. **PR `#13321` (~90% complete — Predictive Nuclear/Chemistry Accuracy Closure):**
   - Branch: `claude/wave7-triton-axial-mec-and-zerofit-h2o-lvap-20261209` (`c718bd54ce4a`, worktree `ws5-nov19-rebase`).
   - Scope: `QOU/Nuclear/TritonAxialMecAndRow2BondEnergy.lean` + 85-dps witness `triton-axial-mec-and-zerofit-h2o-lvap.witness.json` + 6 CrossRef bib entries (closes triton $\beta$-decay $t_{1/2}({}^3\mathrm{H})$ two-body axial MEC gap and zero-fit $\mathrm{H_2O}$ latent heat $L_{\mathrm{vap}}$).
   - Remaining: Add `.ts/.md` folio comparison blocks, run `check-references-bib.ts --write` (ensuring `ORDER` in `folio/schema/references.ts` includes the 6 new `.json` stems!), rebase, merge.
3. **PR `#13319` (~95% complete — Spectral Duality, Cima–Clark Resolvent & Exact Saddles):**
   - Branch: `claude/spectral-duality-clark-resolvent-and-exact-saddles-20261209` (`d27a11793b36`, worktree `ws2-bridge-hecke`).
   - Scope: Stage-`T2` `QOU/Foundations/SpectralDualityAndClarkResolvent.lean` + Ch. 3 `spectral-duality-clark-limit-diagram` (`qou-0pkv`, `qou-sdx0`).
   - Remaining: Incorporate `SRS v4 M5.1` Horner–Hankel `B_P` vs `2n-1` Toeplitz persymmetry distinction (`BUG-02`), rebase, verify Lean gate, merge.
4. **PR `#13320` (Lean complete — Shaped $q$-Tetrahedra, $q$-SC & Non-Abelian Stokes):**
   - Branch: `claude/shaped-qtetrahedra-sc-nonabelian-stokes-20261209` (`0e8bdb7d21ab`, worktree `ws4-mathlib-infra`).
   - Scope: Stage-`T1/T2` `QOU/BraidsAndKnots/ShapedTetrahedraScAndNonAbelianStokes.lean` (`597` lines).
   - Remaining: Wire expository `.ts/.md` blocks in `braids-and-knots` (and optionally extend with `SRS v4 M1–M3`: division-free `u_0(2-r)` Newton–Hensel smoothness, $\Delta^4$ crossed-module 2-Bianchi, and `U_4Tuple R`), rebase, merge.
5. **PR `#13322` (Lean complete — Bring's Surface Hurwitz Dart-Walk & Chevalley–Weil $A_5$):**
   - Branch: `claude/brings-hurwitz-embedding-and-chevalley-weil-a5-20261209` (`5fda37532da7`, worktree `ws12-pr9180`).
   - Scope: `QOU/BringsSurface/HurwitzDartWalkAndChevalleyWeilA5.lean` (`qou-pzsi`, `qou-w8es` — Wootton–Broughton–Paulhus finite group-character proof of $H^1(M_0) = 2W$ and voltage-dart embedding).
   - Remaining: Add `brings-surface` `.ts/.md` blocks + CrossRef bib entries, rebase, merge.
6. **PRs `#13323` & `#13324` (Strangler Stability Milestones):**
   - `#13323` (`claude/strangler-result-completeness-structural-batch1-20261209`, `344c7abb9076`, `ws1-precision`): `result-completeness` + `qou-165j` (`UnitModulusEigenvalue.lean`).
   - `#13324` (`claude/strangler-exact-forms-saddle-and-lean-float-20261209`, `9e1b23005a31`, `ws16-stalled-prs`): `32` Lean files refactored for `qou-sdx0` (`saddle-exactness`) and `qou-sdx11` (Lean `Float -> 0`); run baseline `--update` scripts and single-pass Lean check.

---

## 3. Prioritized Next-Wave Queue: Predictive Accuracy, Derivation Gaps & Salvaged Specs

### Priority A — Predictive Accuracy & Conditional-to-Derived Gap Closures
1. **Sub-`5–8%` Composite Nuclear $Q_{\beta^-}$ Isobaric Perturbation (`qou-w7a5`, clean branch ready in `ws17-oa-exp-tangent`):**
   - Formulate $\Delta B_{\mathrm{isobar}}$ directly as a pre-Archimedean shared-$A$-core isobaric difference operator ($\Delta Z = +1, \Delta N = -1$, canceling bulk/smooth core terms identically before evaluation), add unit-exact Cottingham free-neutron anchor $Q_n(q_0) = 0.78237\;\mathrm{MeV}$ (`+0.0046%` vs legacy `0.836 MeV`), Wigner $\mathrm{SU}(4)$ $T = |N - Z|/2$ kink (`|N-Z|+4`), Lipkin–Nogami pairing stabilization across deformed $N=98,104,152$ subshells, and zero-fit categorical Hartree–Thomas–Fermi–Scott atomic electron-shell rearrangement $\Delta B_e(Z)$ (`~15–20 keV` at high $Z$, `CAL-1` $m_e$ + derived $\alpha_{\mathrm{EM}}(q_0)$, zero new parameters).
2. **Trans-Lead $N=126$ (${}^{210,212}\mathrm{Po}$) Valence Quartet Pocket & Discrete 4-Nucleon $Q_\alpha$:**
   - Add seniority-0 valence $\alpha$-clustering / $K_4$ quartet pocket above ${}^{208}\mathrm{Pb}$ ($1h_{9/2}^2 \otimes 2g_{9/2}^2$) to close the remaining `-231 keV` (`-2.58%`) ${}^{212}\mathrm{Po}$ $Q_\alpha$ residual and pull canonical 6-emitter derived-$Q_\alpha$ WKB median below `< 0.5 dex`.
3. **Discharge `[Conditional] -> [Derived]` Bridges in Lean (`Stage T1–T2`):**
   - `conj:alpha-em-two-loop-bloch-schwinger` (`-0.024 ppb` Form C $\alpha_{\mathrm{EM}}^{-1}$): couple the $U_4(R)$ / weight-3 Bloch $\Delta_{B_3}(q_0) = \zeta(3) - \mathrm{Li}_3(q_0^{-2})$ lift (from Lichtenbaum–Schlessinger nilpotent jet tower + `SRS v4 M1/M3/M4`) to discharge the two-loop measure gap.
   - `StrongChargeSymmetryK3` ($K_3$ equilateral graph automorphism invariant under $p \leftrightarrow n$), 4-loop QCD + NLO $\chi\mathrm{PT}$ $m_s(2\;\mathrm{GeV})$ running, and 3-eigenvalue Weinberg-operator RG.

### Priority B — Salvaged Pre-Archimedean Extensions (`SRS v4 M1–M9`, `/tmp/colors.md`) & Organic Chemistry Toolbox (`/tmp/chem.md`, `OC-1..OC-6`)
- **High-Value Stage-`T1..T4` Lean Modules (Approved with Zone-Boundary Guards):**
  - `M1–M3` (`ClearedThurstonSmoothness`, `CrossedModule2Bianchi`, `UnipotentStokesTuple`): division-free `u_0(2 - r)` square-zero Newton–Hensel smoothness (`T^1 = T^2 = 0` without `1/2`, $\mathbb{F}_4$ witness), 5-tetrahedron $\Delta^4$ 2-Bianchi (`ff012..ff234` explicit fake-flatness fields), and matrix-free 6-scalar `U_4Tuple R` (`⁅E12 x, ⁅E23 y, E34 z⁆⁆ = E14 (x*y*z)`).
  - `M4` (`KontsevichCathelineauJets`): `DualNumber R` Thurston tangent lift (Stage `T2`) + `(hp2 : p ≠ 2)` Wilson-cleared Kontsevich 1.5-logarithm 4-term cocycle (**must live in `QOU/Core/` Stage `T4`**, not `QOU/Algebra/`, because `[Field F]` is forbidden in `T0–T3` by `pre-transcription-audit.py`!).
  - `M5–M6.1` & `M9.1–M9.3` (`PersymmetricSylvesterQuotient`, `DiscreteTRKAndParitySelection`, `TetrahedralFoldingFormalGroup`): Horner–Hankel Frobenius self-duality `B_P` (all monic `P`, fixing `BUG-02` counterexample `z^3 + cz^2 + cz + 1`; **place `Ideal.Quotient`/`LinearMap` modules in Stage `T3`**), `[CommRing R]` Laporte selection `(1 + ε_0 ε_k) * c_k = 0` + TRK `μ_0`/`μ_1` sum rules, 4-scalar `SL_2PolyTuple R` (`0 Matrix`), cleared hyperbolic formal group Cayley isomorphism, and subtraction-free `q`-Chebyshev Cassini identity `U(N+2)X * U N X - U(N+1)X^2 = -1` (zero fitted Kuhn $V_0$).
  - `OC-1..OC-5` (`QOU/Chemistry/`): 14-word Lee GS `TL_4` algebra via `Module.End R (LinkState4 -> R)` (`< 12k` heartbeats, `0 Matrix`), cleared Jones–Wenzl `F_2`/`F_3`, Gram `sp^3/sp^2/sp` balance `k*(L + (k-1)*c) = 0`, `GB-L1` `O(1)` Markov alkyl subtree folding (`tr(W_core ⋈ T_alkyl)`) restricted strictly to `b = 1` single-bond cut-edges (`OC-BUG-06`), pre-Archimedean isodesmic `1s^2` core cancellation (`OC-BUG-01`), edge-based staggered gauche count `g_min(k_u, k_v)` (`neopentane > isopentane > n-pentane`), exact $\mathbb{Z}^3$ chair cyclohexane zero-strain witness, Jordan–Wigner `(-1)^{N-1}` Hückel `4m+2` vs `4m` parity (`OC-BUG-10`), and `P_bisect` Woodward–Hoffmann `[4+2]` vs `[2+2]` parity (`by omega`).
- **Mandatory Anti-Fit & Repo-Layout Guards on `M6.2–M8` & `OC-6`:**
  1. **Zero hidden scale fitting (`🟥 NO FITTING, EXCEPT CAL-1/2/3`):** Neither `κ_geom` (`SRS v4 M6.2`) nor `J_rad(Z_A, Z_B; q_0)` / `E_σ` / `t_π` (`OC-1..OC-6`) may introduce empirical bond-energy literals or per-family fitted scale multipliers. All eV / `kJ/mol` predictions must descend strictly from `E_h(q_0) = m_e c^2 \alpha_{\mathrm{EM}}(q_0)^2` and Ch. 16/18/19 sub-Hopf radial integrals, preregistered with `selected = none` where multiple zero-fit candidate arms exist.
  2. **Preregistered 85/95-dps Python Witness First (`computations/chemistry/`), Repo Layout Respected:** Land and benchmark `computations/chemistry/organic_toolbox_95dps.py` + `polyene_gas_phase_color_probe.py` against NIST gas-phase tracks `B1–B8` (`H_2`, `C_2H_6/C_2H_4/C_2H_2`, `C_4/C_5` isodesmic branching, `C_3/C_4/C_6` ring strain, `N=1..11` gas-phase polyenes, `C=O` / amide barrier) **before** building any `folio-visualizer` UI (`M8`, which belongs in `folio/visualizer/`, not a nonexistent top-level `ts/visualizer/` directory).

---

## 4. Paper Detangling, 5-Step / `T0..T5` Narrative Reorganization & Unwired-Lean Audit

- **Measured State (`8b27130bdf72`, 2026-12-09):**
  - `mass-theory` (`Ch. 12`) has grown to **`1,074` blocks** (`266` thm/prop, `296` remarks, `113` conjectures); `quantum-observable-universes` (`Ch. 2`) has `391` blocks (`115` remarks); `predicted-spectra` (`333`), `observations` (`321`), and `nuclear-interactions` (`309`) carry overlapping post-wall comparison notes while `gravity-spacetime` (`13` blocks) and `organic-chemistry` (`29` blocks, `0` thms) remain thin scaffolds.
  - Across `6,565` `QOU/*.lean` library modules (`5,027` touched in the last 10 days), `405` carry direct `.ts` `lean.ref` pointers and `6,160` (`4,759` recent) lack a direct `.ts` `lean.ref` (a mix of internal strangler helper splits and substantive un-exposited theorems).
- **Skills to Execute Upon Owner Selection:** `detangler-integration-watcher.md`, `content-graph.md`, `chapter-complexity-review.md`, `remark-audit.md` (`Spine -> Задачи -> Compléments`), `fsh-guts-recycle-bin.md` (retire construction-history notes per owner 2026-12-07 ruling), and `exposition-swarm-drain.md` (Milnor `H1–H8`, strict `DO-NOT-TOUCH-DERIVATIONS`).

## 5. Salvaged Local-$q(x)$ / Gabriel's-Horn Hyperbolic Cusp & JWST Little Red Dots (`qou-lr2s` Bridge)

- Pairs directly with existing open bean **`qou-lr2s`** (*Supra-Planck causal-cone rebound cores and JWST Little Red Dots*, `folio/speculative-open-problems/`) and `tilting-module-rigidity-context` (`predicted-spectra`).
- **Valid Stage-`T2` / `T5` Salvage:**
  1. Exact `DualNumber R` logarithmic sensitivity operator $\kappa_O(q) := \frac{d \ln O(q)}{d \ln q}$ comparing single-strand Rydberg scaling $E_{\mathrm{Ryd}}(q) \propto m_e \alpha_{\mathrm{EM}}(q)^2$ against multi-strand Hecke skein dispersion $\frac{d\ln(q - q^{-1})}{d\ln q} = \frac{q + q^{-1}}{q - q^{-1}} \approx 9.6188$ at $q_0$ (a $9.62\times$ differential multiplet amplification!).
  2. `M9.2` cleared hyperbolic formal-group redshift composition $F_{\mathrm{hyp}}(X_1, X_2) = (X_1 + X_2)/(1 + X_1 X_2)$ along a `ThurstonShape` hyperbolic pseudosphere / Gabriel's-horn cusp ($ds^2 = d\rho^2 + e^{-2\rho}d\theta^2$: finite 3D volume / Markov mass budget, infinite throat optical depth), yielding non-Gaussian $q$-exponential Balmer wings and waveguide cutoff above the $n=2$ (`364.6 nm`) Balmer cliff without hot dust (`matthee2024`, `greene2024`).
- **Strict Guards:** Keep `CAL-1` ($m_e$) as the local observer ruler (never vary dimensionful $m_e(q)$ independently of dimensionless ratios $m_p/m_e(q)$ and $\alpha_{\mathrm{EM}}(q)$!), respect fine-structure $|\Delta\alpha/\alpha| \lesssim 10^{-5}\text{–}10^{-6}$ bounds in narrow outer-rim `[O III]` lines (restricting steep $\delta q$ strictly to the optically thick inner cusp throat $r \ll 1\;\mathrm{pc}$, *not* cosmic-wide ambient gas that would falsify quasar absorption doublets!), and house the astrophysical LRD model in `qou-lr2s` (`folio/speculative-open-problems/` or `observations` `[Conditional]`, `0` fitted parameters).

- **Owner-Approved Stability Detangle & Exposition Epic (`qou-aajn`, parent `qou-5vkl`):**
  - `Created qou-r8nu qou-r8nu--q1-rec-5-step-arc-archimedean-wall-chapter-split-d.md`
  - `Created qou-trt3 qou-trt3--q2-rec-1-triage-wire-2008-unreached-qoulean-module.md`
  - `Created qou-ylm8 qou-ylm8--q2-rec-2-retire-construction-history-lab-log-remar.md`
  - `Created qou-6dtd qou-6dtd--q2-rec-3-draft-lecturer-cadence-story-leads-for-14.md`


### Priority C — Deferred Corpus-Wide Knuth Mathematical Writing QA & Voice Sweep (`qou-8gjf`, DO NOT RUN TODAY)
- **Queued Epic Bean:** `qou-8gjf` (*Corpus-Wide Knuth Mathematical Writing QA, Voice Overlay, and Authoring Audit Sweep (post folio-assistant-sci#294)*).
- **Upstream PR:** `litlfred/folio-assistant-sci#294` (`claude/knuth-mathematical-writing-voice-methodology-qa-20261209`, SHA `5f6cbb9`) — ingests Knuth–Larrabee–Roberts `STAN-CS-88-1193` (`109` JSON-LD KG nodes), `methodologies/knuth-mathematical-writing.{md,prov.jsonld}`, `skills/voices/knuth/` (`16` cited rules `K1`–`K16`), `pipeline/qa-checkers-knuth.ts` (`4` automated checkers), and `5` `authoring-math` skills + W3C PROV logs.
- **Execution trigger (next quota window, NOT today):** After `folio-assistant-sci#294` merges and `qou` re-pins `folio-assistant-sci`, run `bun run folio-assistant-sci/pipeline/qa-checkers-knuth.ts folio/` and shard the chapter-by-chapter `voice-knuth` + Lamport structured-proof + subscript-economy audit across all existing `qou` content blocks.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Handover record (2026-12-09); kept as a record. Not drained in the round-3 sweep, thread "Drain figure and chore backlogs".

## 2026-12-19 drain

Closed 2026-12-19 (drain thread, qou-5vkl): draft PRs #13318-#13324 are all closed and merged; this was a handover record and nothing is left to do.
