# Audit Note: Vol 2 (`meqou-geometry-and-mass`) & Vol 3 (`meqou-standard-model`) Flagship Dec 30 Results Integration

- **Date:** 2026-12-30
- **Branch:** `antigravity/w7-vol23-flagship-results-integration-2026-12-30`
- **Scope:** Direct, non-destructive publication prose integration across **10 strictly disjoint `.md`/`.ts` block pairs** (20 folio files + this audit note; `0` edits to `ACCURACY.md`, `scripts/generate-accuracy-scorecard.py`, `QOU.lean`, or any `.jsonld` sidecar).
- **Disjointness Guarantee:** Every edited path is verified strictly disjoint from all concurrent open folio PRs (`#21863` Vol 2/3 Koszul & confinement consolidation, `#21875` General QOU calibration-count theorem, `#21882` Vol 1 Option C Anick–Koszul & `supertime` terminology audit), enabling conflict-free merging in any order.
- **Provenance & Epistemic Hygiene:** All Lean `v4.35.0` module names, witness JSON paths, and PR citations are stored exclusively in `.ts` `authorNotes` (zero `.jsonld`-stored fields modified). Zero voice leaks (`L1`–`L5`), zero `"supertime"`/`"super time"`, Volume 2 prose kept strictly particle-free, and all honest open boundaries preserved (`fake_retirements = 0`).

---

## 1. Integrated Flagship Dec 30 Results Ledger

| Upstream PR | Lean Module & Witness | Target Folio Block Pair (`.md` + `.ts`) | Integrated Scientific Content & Honest Open Boundary |
| :--- | :--- | :--- | :--- |
| **`#21836`** | `QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge` (`a4star-fluid-isotropy-and-ensemble-ns-viscosity-bridge.witness.json`) | `folio/meqou-geometry-and-mass/fluid-dynamics/madelung-acoustic-geodesic-intro.{md,ts}` | Exact $A_4^*$ `D4Q31` ($3 S_1 + S_2$, $c_s^2 = 1/6$) and 3D `D3Q19` ($c_s^2 = 1/3$) 4th-rank isotropy, standing-wave zero modes $\ker\mathcal{C}_q$ ($T^* f = f$), conformal bulk-viscosity split ($\zeta = 0 \iff d c_s^2 = 1$), and 3-regime $q \to 1^+$ viscosity separation resolving the $\nu_q \to 0$ Euler collapse. **Open:** classical 3D Navier–Stokes global smoothness. (Strictly particle-free.) |
| **`#21862`** | `QOU.StandardModel.AetherFluidSolitonsBreathersAndKelvinModesBridge` (`aether-fluid-solitons-breathers-and-kelvin-modes.witness.json`) | `folio/meqou-geometry-and-mass/fluid-dynamics/madelung-acoustic-geodesic-intro.{md,ts}` & `vortex-spectrum-intro.{md,ts}` | Madelung–GP dark/gray solitons ($\operatorname{sech}^2$/$\tanh$, $\Delta\phi = \pi$ at $v = 0$), rational Peregrine breather ($3\times$ amplitude / $9\times$ density crest), Hirota elastic two-soliton phase shift ($\Delta\phi_{12} = \ln(1/A_{12}) > 0$), $q$-independent healing ratio $\xi_{\mathrm{GP}}/a_0 = \sqrt{6}$ (`D4Q31`) / $\sqrt{3}$ (`D3Q19`), quantized vortex Kelvin harmonics ($\Gamma_n = 2\pi n \hbar_q/m$, $\omega_K(-n) = -\omega_K(n)$, $p_1^2 \omega_2 = p_2^2 \omega_1$), Stokes scale separation $Q_{\mathrm{ac}}(k/2) = 2 Q_{\mathrm{ac}}(k)$, and four-family wave vocabulary. (Strictly particle-free.) |
| **`#21835`** | `QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge` (`core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json`) | `folio/meqou-standard-model/molecular-construction/vsepr-kutzelnigg-pauling-ice-intro.{md,ts}` | Coupled core–valence Koszul Kutzelnigg hybridization $\kappa_p(n, q) = (n - 2)[3]_q$ achieving $0.215^\circ$ MAE across all 8 Row 2–5 bent/pyramidal hydrides with 0 fitted parameters, Schur $l = 1 \perp l = 2$ refutation of $3d$-core $[5]_q$ by $7.17\times$ on $\mathrm{H}_2\mathrm{Se}$, and $4.76\times$ water $L_{\mathrm{vap}}$ $K_4$ network cooperativity via $[2]_q - 1$. **Open:** liquid-water thermal enthalpy residual beyond the static lattice ceiling. |
| **`#21837`** | `QOU.StandardModel.LambRydbergNucleonMomentsAndDiscreteHvpBridge` (`lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json`) | `folio/meqou-standard-model/sm-qed/sm-qed-example.{md,ts}` & `folio/meqou-standard-model/eightfold-way/baryon-magnetic-moments-annular-nonet-intro.{md,ts}` | Full hydrogen $2S_{1/2}\text{--}2P_{1/2}$ Lamb shift $1057.83262\;\mathrm{MHz}$ ($+0.88\sigma$ Bezginov / $+0.53\sigma$ VMD), hydrogen $1S\text{--}2S$ Rydberg $+0.453\;\mathrm{ppt}$ ($+0.41\sigma$ CODATA-22, $72.2\times$ tightening), muonic deuterium $2S\text{--}2P$ ($202.461 / 202.762\;\mathrm{meV}$), discrete Regge HVP $705.76 \times 10^{-10}$ ($-0.32\sigma$ lattice QCD), and individual $\mu_p$ ($+0.36\%$) / $\mu_n$ ($-0.035\%$) from exact $J_z = S_z + L_z = 1/2 \implies Q_M = 1 - \tfrac{2}{3}P_L = (1 + Q_A)/2$. **Open:** dynamical $\rho$–$\gamma$ coupling $g_{\rho\gamma}$ (`qou-d0g7` / `F47`). |
| **`#21851`** | `QOU.StandardModel.BringSectorChartTransitionAndKoideIsogenyBridge` (`bring-sector-chart-transition-and-koide-isogeny-bridge.witness.json`) | `folio/meqou-standard-model/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope.{md,ts}` & `folio/meqou-standard-model/mass-archimedean-realisation/koide-fibre-generation-weight-comparison.{md,ts}` | Bring $(V \to W)$ chart-transition Jacobian cutting 13-observable CKM $\chi^2$ by $170.4\times$ ($452.40 \to 2.66$, $\max|z| = 1.03\sigma$; pure rank-3 volume $103.6\times$ to $1.11\sigma$; exact $(1 - q^{-1})(J_V^{-2} - v_0) = \ln q - (v_0 - v_0^{-1})$ to $-0.0453\%$) with 0 fitted parameters; honest Klein octahedral rational/CM isogeny obstruction on Koide `F33` ($\operatorname{Im}\tau_K = 1.83743$, $j(a_K) = 103995.14$ transcendental via Lindemann–Weierstrass; $p/q \le 12$ misses $\ge 2173.2\;\mathrm{ppm}$; CM $D \le 163$ misses $\ge 169.1\;\mathrm{ppm}$). **Open:** dynamical origin of the Koide phase. |
| **`#21849`** | `QOU.StandardModel.DoubleBetaFourthPowerQuenchingAnd0nuDiscoveryBridge` (`double-beta-fourth-power-quenching-and-0nu-discovery.witness.json`) | `folio/meqou-standard-model/nuclear-interactions/gamow-teller-typeb-radiative-splits-intro.{md,ts}` & `folio/meqou-standard-model/sm-weak-force/sm-wk-intro.{md,ts}` | Fourth-power Gamow–Teller quenching hierarchy $81/256 < Q_1^4 < q_{\mathrm{surf}}^4 < 1$ ($q_{\mathrm{surf}}^4 = 0.5898$ / $1.695\times$; $Q_1^4 = 0.3210$ / $3.115\times$; $Q_1^8 = 0.1030$ / $9.705\times$), exact cross-isotope $0\nu\beta\beta$ and $2\nu/0\nu$ cancellations, and zero-fit normal-ordering $0\nu\beta\beta$ discovery windows (LEGEND-1000, nEXO, CUPID, CUORE) clearing current $90\%$ CL exclusion bounds by $44.7\times\text{--}14\,522\times$. **Open:** `qou-d0g1`–`qou-d0g4` continuum phase-space / NME separation. |
| **`#21852`** | `QOU.Nuclear.AlphaDecayPauliSwitchAndMacroMicroQAlphaBridge` (`alpha-decay-pauli-switch-and-macro-micro-qalpha.witness.json`) | `folio/meqou-standard-model/nuclear-interactions/frobenius-positivity-seniority-qalpha-intro.{md,ts}` | Pauli-switch singlet-cup parity $P_{\mathrm{PS1}}(Z, N)$ combined with BCS pair-condensation $S_\alpha^{\mathrm{BCS}}$ retiring the phenomenological $1/20$ preformation factor: $0.4152\;\mathrm{dex}$ across all 507 WKB emitters ($0.4155\;\mathrm{dex}$ with native `#21816` $C_{\mathrm{SO}}^{\mathrm{native}} = 0.071101$), $0.2237\;\mathrm{dex}$ on Canon-6 prolate rotors, $4.396\times$ ${}^{212}\mathrm{Po}/{}^{210}\mathrm{Po}$ $N = 126$ jump, and $11.70\%$ bare $Q_\alpha$ across $1\,051$ emitters. **Open:** static $Y_{30}$ octupole deformation in the Ra–Rn island. |

---

## 2. Disjointness & Governance Verification

- **Strict file disjointness against open folio PRs:** Checked programmatically against `gh pr list --state open --json number,files`:
  - `#21863` touches `fluid-dynamics-chapter-thread`, `regularity-breakdown`, `molecular-construction-chapter-thread`, `sm-qed-this-paper`, `sm-wk-this-paper`, `eightfold-way-chapter-thread`, `mass-theory-chapter-thread`, `nuclear-interactions-chapter-thread`, and `knots-particles-confinement/*` — **0 overlapping files**.
  - `#21875` touches `three-calibration-inputs-context`, `cohomological-embedding-hodge`, `calibration-cohomology-alignment`, `equivariant-hodge-moduli-calibration-reading` — **0 overlapping files**.
  - `#21882` touches `folio/meqou-foundations/*` and `supertime` prose blocks — **0 overlapping files**.
- **`.jsonld` invariance:** Only `authorNotes` entries were appended in `.ts` files; `label`, `title`, `uses`, `cites`, `tags`, `defines`, `interprets`, and `lean` were untouched (`0` removed `.ts` lines except single-line object expansion in `vortex-spectrum-intro.ts` preserving `label` verbatim).
- **Automated gates:**
  - `python3 scripts/check-ts-string-escapes.py --base origin/main` — `PASS`
  - `python3 scripts/literature-first-check.py --staged` — `PASS`
  - Python voice-leak & particle-free diff audit (`L1`–`L5`, `supertime`/`super time`, backticks, first/second person, Vol 2 particle names) — `0` violations across all 10 `.md` files.

---

## Literature

- Barabash, A. S. (2020). Precise half-life values for two-neutrino double-$\beta$ decay: 2020 review. *Universe*, 6(10), 159.
- Bezginov, N., Valdez, T., Horbatsch, M., Marsman, A., Vutha, A. C., & Hessels, E. A. (2019). A measurement of the atomic hydrogen Lamb shift and the proton charge radius. *Science*, 365(6457), 1007–1012.
- Borsanyi, S., et al. (BMW Collaboration) (2021). Leading hadronic contribution to the muon magnetic moment from lattice QCD. *Nature*, 593, 51–55.
- Butler, P. A., & Nazarewicz, W. (1996). Intrinsic reflection asymmetry in atomic nuclei. *Reviews of Modern Physics*, 68(2), 349–421.
- Fröman, P. O. (1957). Alpha decay of deformed nuclei. *Mat. Fys. Skr. Dan. Vid. Selsk.*, 1(3), 1–76.
- Frisch, U., Hasslacher, B., & Pomeau, Y. (1986). Lattice-gas automata for the Navier–Stokes equation. *Physical Review Letters*, 56(14), 1505–1508.
- Hirota, R. (1971). Exact solution of the Korteweg–de Vries equation for multiple collisions of solitons. *Physical Review Letters*, 27(18), 1192–1194.
- Klein, F. (1879). Über die Transformation siebenter Ordnung der elliptischen Functionen. *Mathematische Annalen*, 14, 428–471.
- Koide, Y. (1983). New view of quark and lepton mass hierarchy. *Physical Review D*, 28(1), 252–254.
- Kotila, J., & Iachello, F. (2012). Phase-space factors for double-$\beta$ decay. *Physical Review C*, 85(3), 034316.
- Kutzelnigg, W. (1984). Chemical bonding in higher main group elements. *Angewandte Chemie International Edition*, 23(4), 272–295.
- Madelung, E. (1927). Quantentheorie in hydrodynamischer Form. *Zeitschrift für Physik*, 40(3–4), 322–326.
- Pauling, L. (1931). The nature of the chemical bond. *Journal of the American Chemical Society*, 53(4), 1367–1400.
- Peregrine, D. H. (1983). Water waves, nonlinear Schrödinger equations and their solutions. *Journal of the Australian Mathematical Society Series B*, 25(1), 16–43.
- Riera, G., & Rodríguez, R. E. (1992). The period matrices of Bring's curve. *Pacific Journal of Mathematics*, 154(1), 179–200.
- Suhonen, J. (2017). Value of the axial-vector coupling strength in $\beta$ and $\beta\beta$ decays: A review. *Frontiers in Physics*, 5, 55.
- Thomson, W. (Lord Kelvin) (1880). Vibrations of a columnar vortex. *Philosophical Magazine*, 10(61), 155–168.
- Tiesinga, E., Mohr, P. J., Newell, D. B., & Taylor, B. N. (2024). CODATA recommended values of the fundamental physical constants: 2022. *Reviews of Modern Physics*, 97, 025002.
- Wang, M., Huang, W. J., Kondev, F. G., Audi, G., & Naimi, S. (2021). The AME 2020 atomic mass evaluation. *Chinese Physics C*, 45(3), 030003.
