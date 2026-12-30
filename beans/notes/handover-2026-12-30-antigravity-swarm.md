---
# qou-hd30
title: 'Handover: QOU swarm state 2026-12-30 (10-worker alpha/beta/binding/mass/charge accuracy & derivation swarm)'
status: in-progress
type: task
priority: high
tags:
    - handover
    - swarm
    - accuracy
    - lean
created_at: 2026-12-30T11:47:55Z
updated_at: 2026-12-30T12:08:28Z
parent: qou-s028
related: [qou-hd24]
---

# QOU Swarm — Living Handover Document (Dec 30, 2026)

**Last Synced:** `2026-12-30T12:07:30Z` (`04:07 PST`)  
**Remote Living Handover Bean (`origin/cat/cat-harness/beans`):** [`qou-hd30`](https://github.com/litlfred/qou/blob/cat/cat-harness/beans/beans/defs/qou-hd30--handover-qou-swarm-state-2026-12-30.md) (parent `qou-s028`, supersedes `qou-hd24`; mirrored at [`beans/notes/handover-2026-12-30-antigravity-swarm.md`](https://github.com/litlfred/qou/blob/cat/cat-harness/beans/beans/notes/handover-2026-12-30-antigravity-swarm.md))  
**GitHub Handover Work Item:** [#18883 — Living Swarm Handover & Recovery Ledger](https://github.com/litlfred/qou/issues/18883)  
**Primary Repository:** [`litlfred/qou`](https://github.com/litlfred/qou) (`origin/main` @ `1416b836a58edb38e00fac849ad1028ba4913e71` — post-`#21664` 5-paper `meqou-*` split, Lean `v4.35.0`, `MathlibContrib`)  
**Secondary Repository:** [`litlfred/quantum-topology`](https://github.com/litlfred/quantum-topology) (PRs `#1`–`#15` all merged on Dec 25, live GitHub Pages at `https://litlfred.github.io/quantum-topology/`)

---

## 1. Active User Directives & Non-Negotiable Rules
1. **NON-MERGE-MANAGER MODE (`11:50 UTC` Owner Directive — STRICT):** Another author/agent is the Merge Manager. **NEVER call `gh pr merge` on ANY PR!** Verify CI/KG/audits cleanly, **mark completed PRs Ready for Merge (`gh pr ready`)**, and leave a crisp readiness summary comment for the external Merge Manager.
2. **Dec 30 Priority Directive:** **Prioritize fixing compute accuracy for `alpha`, `beta`, `binding`, `mass`, and `charge`, and close derivation gaps.**
3. **Remote Bean Handover Mandate:** ALWAYS sync this handover document remotely as bean **`qou-hd30`** on `origin/cat/cat-harness/beans` (via GitHub Contents API `gh api -X PUT`) on every 20-minute report so any picking-up agent immediately sees full live state.
4. **Plain-English Descriptions Everywhere:** NEVER cite bare PR numbers or bean IDs — ALWAYS include plain-English descriptions.
5. **Handover Links in Every Update:** Link ALL THREE: Bean `qou-hd30`, GitHub Issue `#18883`, and local `swarm_handover.md`.
6. **Dec 30 Repo Architecture Rules:**
   - 5-paper split (`#21664`): `folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}`, root `ACCURACY.md`, active N-table at `folio/meqou-foundations/introduction/intro-named-choices.md` (**`12` active counted choices**: `N71, N5, N69, N18, N20, N64, N73, N28, N47, N43, N44, N48`).
   - Lean toolchain on `main`: **`leanprover/lean4:v4.35.0`** (`1,000+` general modules in `MathlibContrib`).
   - NEVER force-push on `claude/*`, NEVER touch `deploy/*` or `.github/CODEOWNERS`, shrink-only `*baseline*.json`, `KG-UPDATE: PASS`, `Paper preflight` green, `0` unexpected deletions, strict 2-step witnesses (`0` raw float64, `selected = "none"`), single-branch `--depth=1` fetch only, `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 RAYON_NUM_THREADS=1 nice -n 15`, clean temporary worktrees after pushing, NEVER call the `swarm` tool.

---

## 2. Live Telemetry Snapshot (`2026-12-30T12:07Z`)
- **`origin/main` Head:** `1416b836a58e` (`#21664` *Split MEQOU into five papers*)
- **Live Workflows:** `paper-pdf.yml` (`52743456122`, `11:47 UTC`) **SUCCESS** · `site-publish.yml` (`52738707197`, `11:16 UTC`) **SUCCESS**!
- **Open PR Queue (`litlfred/qou`):** `100` open (`89` Ready, `11` Drafts; `0` merges by us — strict non-merge-manager compliance).
  - **Already Verified `MERGEABLE` & Ready for External Merge Manager (by Worker 3):** `#21707` (*`SL2ClebschGordan` case collision*), `#21705` (*Target 5 step 11: cell over-counting at heavy $A$*), `#21651` & `#21656` (*spin-1/2 `1/α` bounds — `#21656` stacks 4 commits atop `#21651`*), `#21647` (*SM axioms cold QA*), `#21723`, `#21721`, `#21713`.
  - **Conflicting `claude/*` domain PRs audited by Worker 3:** `#21513` (*surface constants of `1/α` & EW*), `#21511` (*4D $SU(3)$ area law*), `#21499` (*slot exterior cube*), `#21486` (*charged strand constant term*), `#21440` (*photon pair loop*).
- **VM Health:** Disk **`9.5 GB` free (`90%` used)** on `/` (watch closely — old Dec 24 Lean `v4.24.0` `/tmp/qou-lean-oleans` `9.0 GB` can be purged safely if disk drops below `8 GB` since `main` is now `v4.35.0`!), RAM **`13 GB` available / `15 GB` total**, **`10/10` Dec 30 workers actively running (`0` idle, `0` errors)**.

---

## 3. Active 10-Worker Dec 30 Roster (`alpha`, `beta`, `binding`, `mass`, `charge` + Derivation Gaps)
| # | Role | `conversationId` | Pillar(s) | Live Progress (`12:07 UTC`) |
|---|---|---|---|---|
| **1** | `Binding & Target 5 Heavy-A Accuracy` | `5fc76d77770747e65e86581979ff4f59` | Binding, $\beta$, $\alpha$ | Running — synthesizing `#21705` (*heavy-$A$ cell over-counting*), `#21677` (*`~29 MeV` Coulomb exchange*), `#21604` (*Pauli switch pairing*), & Canted-AFM (`w1-qbeta-bugs`) |
| **2** | `Alpha 1/α Accuracy & Derivation Closer` | `6b72fb065f27ef629086f90bb521bba4` | Alpha (`1/α`) | Running — closing `1/α` Form B bar-odd loop sign, Form C Bloch-$B_3(\mathbb{C})$, `F36` torus-knot factorizability, & `qou-afb0` follow-ons |
| **3** | `PR Readiness & Unblocking Steward` | `3554156d0dd874702222292d98660d36` | Readiness (NO merges) | Running — auditing open domain PRs (`#21707`, `#21705`, `#21651`/`#21656`, `#21513`, `#21486`, `#21440`, `#21499`, `#21511`) & verifying incoming `antigravity/*` PRs |
| **4** | `Beta Decay Accuracy & Derivation Closer` | `5b3139117e8ccc23d76bebfe9eb78601` | Beta ($\tau_n, Q_\beta, g_A, \Delta m_{np}$) | Running — integrating `#18902`/`#18905`/`#18907`/`#18908` with `#21587` (*beta EM inventory*) & `#21595` (*atomic electron binding*) into `meqou-*` & `ACCURACY.md` |
| **5** | `Charge, μ_p/μ_n, sin²θ_W & v_weak Closer` | `8aacc2bdd020e39a3f53c240ea2b3a48` | Charge, EM | **Committing closure PR now!** Zero-fit Cloudy-Bag chiral pion-cloud isovector exchange at $R_{\mathrm{Bor}}$ for `-96,165σ` $\mu_p/\mu_n$ + `v_weak` / $\sin^2\theta_W$ |
| **6** | `Mass: Proton/Muon/Tau Seam F31/F33 Closer` | `4c89fb40ecd6ded81cfe30be7e24fe2d` | Mass ($m_p, m_\mu, m_\tau$) | Running — linking `#21636`/`#21637` (`2` covering ratio & `12` Guéritaud tetrahedra) to QOU axioms & attacking `+211 ppb` muon tension |
| **7** | `Mass & Mixing: Quarks, Hadrons & CKM |V_us|` | `26250b6c92a6f2bd745916e3aa4511fc` | Mass, Beta Mixing | Running — closing last `4.5%` CKM `√q_0` / $m_d/m_s$ wall (retiring Selected `N40`) & heavy-quark/GMO accuracy |
| **8** | `Alpha-Decay Q_α & WKB T_1/2 Accuracy` | `91532b4db7b107ec9a7c86a9a8c5434e` | Alpha Decay | Running — deriving zero-fit $S_\alpha$ preformation & `<15%` $Q_\alpha$ across 1,051 emitters using `arm_levels_probe.py` + `#21604` + `#21677`/`#21705` |
| **9** | `Reopened N43/N48 & Nuclear Spin-Orbit Derivation` | `27bffbf30e8633865df1e4b962665dfb` | Binding, Shells | **Checking `QOU.lean` registration now!** Closing reopened `N43` (`7/7` magic numbers) using ONLY QOU objects (zero external Walecka QHD-I field) |
| **10** | `Foundations & Active N/F-Table Derivation Closer` | `4c2c4d9d607acda22c272daa75b18d9c` | Mass, Charge, SM | Running — attacking active N/F choices (`N73` Higgs Reeb sign, `F39`, `F40`, Adelic Least Action `qou-0fgy`) |

---

## 4. Falsified / Excluded Routes (DO NOT REPEAT)
- Neumann–Zagier Dehn-filling cusp-cutoff on $4_1(p,q)$ (`0/12` zero-fit scales within `1σ`).
- Single-scale R2 $T^3$ second-order $\Delta m_{np}$ shifts (`#18900` Lean-proved 5 obstructions).
- One-body Dirac cavity / light-cone Melosh recoil for $\mu_p/\mu_n$ (`#18908` Lean-proved strictly drives $\mu_p/\mu_n$ more negative).
- All $q$-deformed substitutes for integer `12` in `F31` (`38×–6,800×` worse).
- Raw central `TL_4`/`TL_6` traces (`#18898` Lean-proved isospin inversion).
- External Walecka QHD-I vector field for `N43` (honestly reopened Dec 29).
- Discrete $s$-channel Regge towers for low-$Q^2$ $F_3^{(0)}$ (superseded by `#18905`/`#18907`).
- Adelic least action with $q^2 + 1$ as a test (`#21652` proved empty feasible set).

