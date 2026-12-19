# Wave-6 Standard Model & Eightfold Way Audit: Graded `G_SM` Molien–Weyl Hilbert Series (`d ≤ 6`), Strange `(3, 4)` Meson Equivalence, and Dimension-`≥ 6` `(q - 1)`-Order Filtration

**Date:** `2026-12-16`  
**Epics:** `qou-4iop` (*SM closure*), `qou-8lxd` (*Eightfold Way*)  
**Beans addressed:**
- `qou-esvm` (*SM gap (`L1`): graded Molien/Hilbert series with Weyl integration for $\mathrm{SU}(2)$, $\mathrm{SU}(3)$ up to $d \le 6$*)
- `qou-mk34` (*Eightfold Way gap: structural premise characterization and honest scope-(a) equivalence for $(3, 4)$ in $m_K^2 / m_\pi^2 = [3]_q [4]_q$, `N40`*)
- `qou-6vh3` (*SM gap: $(q - 1)$-order of dimension-$6$ and higher operators vs the 36-row QOU catalog and Warsaw SMEFT basis*)  
**Tracking issue:** `#15212`  
**Deliverables (net-new files only; zero edits to existing files):**
- `folio/quantum-observable-universe/lean/QOU/StandardModel/MolienWeylSeriesKaonChannelAndDim6QOrder.lean` (Stage `T2` over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorryAx`, `0` custom axioms, `0 Matrix`, `0 classical`, `0 [Field]`, `0` real/complex imports)
- `computations/standard_model/sm_molien_kaon34_d6order_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`, `0` float64 literals)
- `computations/standard_model/sm-molien-kaon34-d6order.witness.json` (`5/5` assertions passed, `scriptCommitSha = 55ec30639dbfff8736bdc33ba1ba9f539886c35d`, `0` `SELF-stale`)

---

## 1. Executive Summary

1. **`qou-esvm` (`L1` — First-Principles 1-Generation SMEFT Molien–Weyl Hilbert Series Through $d = 6$):**
   Prior staging modules `WeylSU2.lean` and `WeylSU3.lean` formalised character orthonormality on $\mathrm{SU}(2)$ and weight-list checks on `Sym^n(8)` ($n \le 4$) and `Sym^n(H \oplus H^\dagger)` ($n \le 6$) separately, without the joint $G_{\mathrm{SM}} \times \mathrm{SL}(2, \mathbb{C})_{\mathrm{Lorentz}}$ plethystic exponential, free equations-of-motion (EOM) subtractions, or integration-by-parts (IBP) total-derivative quotient. `MolienWeylSeriesKaonChannelAndDim6QOrder.lean` constructs the full $18$-block one-generation Standard Model Hilbert series from first principles using sorted linear-key sparse Laurent polynomials and Newton–Girard / Adams plethystic symmetries (`Sym^k` for bosons, $\Lambda^k$ for fermions), certifying by kernel decision (`sm1Gen_molien_weyl_hilbert_d5_eq_two`, `sm1Gen_molien_weyl_hilbert_d6_warsaw_84`) that the EOM+IBP-reduced scalar invariant counts are **`2`** at $d = 5$ (`(L H)^2` + h.c.) and **`84`** at $d = 6$ (`76` $\Delta B = 0$ + `8` $|\Delta B| = 1$, matching Henning–Lu–Melia–Murayama `arXiv:1512.03433` Table 1).
2. **`qou-mk34` (Eightfold Way Strange `(3, 4)` Meson Equivalence — Honest Scope (a)):**
   Strictly enforcing `NO FITTING, EXCEPT CAL-1/2/3`, we prove over `[CommRing R]` (`mk34_gmor_octet_gmo_equivalence`) that on the CPT-even first-order $\mathrm{SU}(3)_F$-breaking pseudoscalar octet $\mathbf{8}$ (satisfying Gell-Mann–Okubo $4 M_K^2 = 3 M_{\eta_8}^2 + M_\pi^2$ identically), the ratio $M_K^2 / M_\pi^2 = [3]_q [4]_q$ is algebraically equivalent to the octet breaking constraint $a([3]_q[4]_q - 1) = 2c(1 - 4[3]_q[4]_q)$ and under Gell-Mann–Oakes–Renner (GMOR) to $m_s / \hat{m} = 2[3]_q[4]_q - 1$ ($24.0173317402\dots$ at our local ambient patch benchmark $q_0 = 1.10997858275\dots$, while $q(x) > 1$ varies locally; $23$ at $q = 1$). We further prove (`mk34_no_self_normalised_power_ratio_eq_p34`) that for **every** natural exponent $r \in \mathbb{N}$, no self-normalised single-meson power ratio $([4]_q / [3]_q)^r$ equals $[3]_q [4]_q$. Because $m_s / \hat{m}$ (equivalently an unnormalised cross-meson mass normalisation) is not yet derived independently, `N40` remains honestly classified as **Selected** via the zero-instance structure `StrangeLightBreakingPremise`.
3. **`qou-6vh3` (Exact $(q - 1)$-Order Filtration of $d \ge 6$ Operators & Warsaw-to-QOU Catalog Mapping):**
   Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`q * qi = 1`, $1 < q \le 8/7$), we prove exact $(q - 1)^m$ factorisations and the strict hierarchy $0 < u^{14} < u^4 < q^{-1}(q - 1)^2 < 1 - q^{-1} < 1$ ($u = q^2 - 1$), mapping all `84` one-generation $d = 6$ Warsaw operators onto QOU's 36-row catalog and recording three structural mismatches against generic unconstrained SMEFT.

---

## 2. Detailed Mathematical & 85-dps Witness Results

### 2.1 `qou-esvm`: First-Principles $N_f = 1$ SMEFT Molien–Weyl Census ($d \le 6$)

Evaluating `partitionSingletCount36At` across all gauge-compatible field partitions of the $18$ irreducible SM multiplets (`H, H^\dagger`, `B_{L,R}, W_{L,R}, G_{L,R}`, `Q, u^c, d^c, L, e^c` + conjugates):
- **By mass dimension ($d = 1\dots 6$, EOM + IBP reduced):**
  $d = 1 \mapsto 0$, $d = 2 \mapsto 1$ ($H^\dagger H$), $d = 3 \mapsto 0$, $d = 4 \mapsto 9$ (EOM-reduced interaction invariants), **$d = 5 \mapsto 2$** (`(L H)^2` + h.c.), **$d = 6 \mapsto 84$**.
- **Exact $d = 6$ Warsaw $9$-bucket decomposition (`sm1Gen_molien_weyl_hilbert_d6_warsaw_84`):**

| Warsaw Bucket | Field Content (`\|3B\|`) | $N_f = 1$ Real Operators (`Molien–Weyl`) | General-$N_f$ Warsaw Classes | QOU Catalog Status & Leading $(q - 1)$-Order $m_q$ |
| --- | --- | ---: | ---: | --- |
| $X^3$ | $X^3$ (`0`) | `4` | `4` ($\mathcal{O}_G, \mathcal{O}_{\widetilde G}, \mathcal{O}_W, \mathcal{O}_{\widetilde W}$) | Loop-only (`2` CP-even loop; `2` CP-odd vanish at tree level by $\bar\theta_{\mathrm{tree}} = 0$) |
| $H^6$ | $H^3 (H^\dagger)^3$ (`0`) | `1` | `1` ($\mathcal{O}_H$) | Heavy-$H_2$ Row 28/29 matching ($m_q = 4$, $u^4$) |
| $H^4 D^2$ | $H^2 (H^\dagger)^2 D^2$ (`0`) | `2` | `2` ($\mathcal{O}_{H\Box}, \mathcal{O}_{HD}$) | Heavy-$H_2$ Row 28/29 matching ($m_q = 4$, $u^4$) |
| $X^2 H^2$ | $H H^\dagger X^2$ (`0`) | `8` | `8` ($\mathcal{O}_{HG\dots H\widetilde{W}B}$) | Heavy-$H_2$ / chiral-loop matching ($m_q \ge 4$) |
| $\psi^2 H^3$ | $\psi^2 H^3$ + h.c. (`0`) | `6` | `3` complex | Heavy-$H_2$ Row 28/29 Yukawa matching ($m_q = 4$, $u^4$) |
| $\psi^2 X H$ | $\psi^2 X H$ + h.c. (`0`) | `16` | `8` complex dipoles | Loop dipole matching ($m_q \ge 4$) |
| $\psi^2 H^2 D$ | $\psi^2 H^2 D$ (`0`) | `9` | `8` (`7` Herm. + `1` complex $\mathcal{O}_{Hud}$) | Heavy-$H_2$ / threshold current matching ($m_q \ge 4$) |
| $\psi^4_{\Delta B = 0}$ | $\psi^2 \bar\psi^2$ (`0`) | `30` | `20` ($N_f=1$; `25` general $N_f$) | `2` direct **Row 31** Pati–Salam ($m_q = 14$, $u^{14}$) + `28` Row 28/29 / gauge matching ($m_q \ge 4$) |
| $\psi^4_{\|\Delta B\| = 1}$ | $Q^3 L, Q^2 u^c d^c\dots$ (`3`) | `8` | `4` complex ($\mathcal{O}_{duql, qque, qqql, duue}$) | **EXACT ZERO ($m_q = \infty$)**: forbidden to all orders by $\Delta(3B) = 0$ on $\mathbf{5} = W \oplus V$ |
| **Total** | | **`84`** (`76 + 8`) | **`58`** ($N_f=1$) / **`63`** (`59 + 4`) | |

### 2.2 `qou-mk34`: Strange `(3, 4)` Meson Channel Equivalence & Scope-(a) Status

At our local ambient patch benchmark $q_0 = 1.10997858275\dots$:
- $[3]_{q_0} = 3.04370620853252198940\dots$, $[4]_{q_0} = 4.10968241120794116176\dots$,
- $P_{34}(q_0) = [3]_{q_0}[4]_{q_0} = 12.50866587009051554638\dots$ (compared strictly at the isolated comparison boundary against PDG 2024 $(m_{K^\pm}/m_{\pi^\pm})^2 = 12.5112068511\dots$).
- Under GMOR (`mk34_gmor_octet_gmo_equivalence`), $M_K^2 / M_\pi^2 = P_{34}(q_0)$ is equivalent to $m_s / \hat{m} = 2 P_{34}(q_0) - 1 = 24.01733174018103109275\dots$ ($23$ at $q = 1$; FLAG 2024 $\overline{\mathrm{MS}}(2\;\mathrm{GeV})$ comparison value $27.42(12)$) and Gell-Mann–Okubo $M_{\eta_8}^2 / M_\pi^2 = (4 P_{34}(q_0) - 1)/3 = 16.34488782678735406184\dots$.
- Meanwhile, self-normalised single-meson power ratios $([4]_{q_0}/[3]_{q_0})^r$ evaluate to $1.3502230930\dots$ ($r = 1$) and $1.8231024010\dots$ ($r = 2$), and `mk34_no_self_normalised_power_ratio_eq_p34` refutes $([4]_q/[3]_q)^r = [3]_q[4]_q$ for every $r \in \mathbb{N}$ via $4^r \equiv 1 \not\equiv 0 \equiv 3^r \cdot 12 \pmod{3}$.

### 2.3 `qou-6vh3`: Exact $(q - 1)$-Order Rung Values at Local Patch Benchmark $q_0$

With $\varepsilon_0 = q_0 - 1 = 0.109978582751\dots$ and Sweedler step $u_0 = q_0^2 - 1 = (q_0 + 1)\varepsilon_0 = 0.232052454167\dots$:
- **$m_q = 1$ (Row 35 KMS dissipation $\hbar_{q_0} = 1 - q_0^{-1}$):** `0.0990817160442585078392`
- **$m_q = 2$ (Rows 33–34 quantum pressure $|Q_{\mathrm{bulk}}(q_0)| = \varepsilon_0^2 / q_0$):** `0.0108968667071222997525` (with `N64`/`N65` $B_4$-hypercubic Symanzik coefficient $(\ln q_0)^2 / 12 = 9.0724882640 \times 10^{-4}$ — **non-Warsaw** because it is $B_4$-hypercubic rather than Lorentz-invariant!)
- **$m_q = 4$ (Rows 28–29 heavy Type-B doublet $H_2$ $d = 6$ matching $u_0^4 = (M_Z / M_{H_2}^{(2)})^2$):** `0.0028996438806655792870` ($M_{H_2}^{(2)} \approx 1.6934\;\mathrm{TeV}$ from $M_Z$)
- **$m_q = 14$ (Row 30 $d = 5$ Weinberg $M_Z / M_R^{(14)}$ & Row 31 $d = 6$ Pati–Salam $u_0^{14} = (M_Z / M_{4C}^{(7)})^2$):** `1.31282343841555879435e-9` ($M_{4C}^{(7)} \approx 2.5167 \times 10^6\;\mathrm{GeV}$, $M_R^{(14)} \approx 6.9459 \times 10^{10}\;\mathrm{GeV}$)
- **$m_q = \infty$ ($|\Delta B| = 1$ Warsaw $d = 6$ operators):** exact `0` (`diagramDelta3B_zero_of_all_zero`).

---

## 3. Literature Checked

1. **Henning, B., Lu, X., Melia, T. & Murayama, H. (2017).** *2, 84, 30, 993, 560, 15456, 11962, 261485, ...: Higher dimension operators in the SM EFT*, JHEP **08** (2017) 016 (`arXiv:1512.03433`) — plethystic / Weyl-integration Hilbert series of the $1$-generation SMEFT ($d = 5 \mapsto 2$, $d = 6 \mapsto 84$ real operators) with EOM and conformal IBP quotients.
2. **Grzadkowski, B., Iskrzyński, M., Misiak, M. & Rosiek, J. (2010).** *Dimension-six terms in the Standard Model Lagrangian*, JHEP **10** (2010) 085 (`arXiv:1008.4884`) — the Warsaw basis of $59$ $\Delta B = 0$ and $4$ $\Delta B \neq 0$ dimension-6 operator classes ($76 + 8 = 84$ real parameters at $N_f = 1$).
3. **Weyl, H. (1925/1926).** *Theorie der Darstellung kontinuierlicher halb-einfacher Gruppen durch lineare Transformationen I–III*, Mathematische Zeitschrift **23**, 271–309; **24**, 328–395 — Weyl character and Haar integration formula $\int_G f = \mathrm{CT}[f \cdot \Delta_-]$.
4. **Gell-Mann, M. (1962)**, *Symmetries of baryons and mesons*, Phys. Rev. **125**, 1067; **Okubo, S. (1962)**, *Note on unitary symmetry in strong interactions*, Prog. Theor. Phys. **27**, 949 — first-order $\mathrm{SU}(3)_F$ octet mass relation $4 M_K^2 = 3 M_{\eta_8}^2 + M_\pi^2$.
5. **Gell-Mann, M., Oakes, R. J. & Renner, B. (1968).** *Behavior of current divergences under $\mathrm{SU}_3 \times \mathrm{SU}_3$*, Phys. Rev. **175**, 2195 — chiral relation $M_K^2 / M_\pi^2 = (m_s + \hat{m})/(2\hat{m})$.
6. **Symanzik, K. (1983).** *Continuum limit and improved action in lattice theories I*, Nucl. Phys. B **226**, 187–204 — $O(a^2)$ hypercubic $d = 6$ effective operators on a discrete lattice.

---

## 4. Framed Owner Decision (Bean Disposition Across `qou-esvm`, `qou-6vh3`, and `qou-mk34`)

**Decision:** Whether to record `qou-esvm` (1-generation Molien–Weyl Hilbert series through $d = 6$) and `qou-6vh3` ($d \ge 6$ $(q - 1)$-order filtration & Warsaw-to-QOU catalog comparison) as discharged by `MolienWeylSeriesKaonChannelAndDim6QOrder.lean` while keeping `qou-mk34` (`N40` strange `(3, 4)` meson ratio) **open and labelled `Selected`**, or to also promote `StrangeLightBreakingPremise` into a new counted Named-Choice row replacing `N40`'s `Selected` tag.

### Option 1 (Recommended — Judgement): Close `qou-esvm` (1-gen $d \le 6$ scope) and `qou-6vh3` on merge, and keep `qou-mk34` open with `N40` labelled `Selected`
- **What it means:** Uses `sm1Gen_molien_weyl_hilbert_d5_eq_two`, `sm1Gen_molien_weyl_hilbert_d6_warsaw_84`, `dim6_sweedler_and_pressure_q_minus_one_filtration`, and `warsaw_84_to_qou_catalog_mapping_and_baryon_superselection` to close the $N_f = 1$, $d \le 6$ Molien–Weyl and $d \ge 6$ $q$-order audit items, while leaving `qou-mk34` open (per `AGENTS.md` rule 13a and `NO FITTING, EXCEPT CAL-1/2/3`) with `N40` marked **Selected** until $m_s / \hat{m}$ is derived independently.
- **What it costs:** Zero edits to `ACCURACY.md`, `intro-named-choices.md`, or existing Lean files on this branch.
- **What it risks:** None; preserves strict anti-fit accounting on `N40` and zero sibling merge conflicts.
- **What it commits to:** Keeps $m_K^2 / m_\pi^2 = [3]_q [4]_q$ transparently flagged as **Selected** rather than counting a post-hoc premise row.

### Option 2: Reclassify `N40` from a retired `Selected` row back into an active counted Named-Choice premise (`StrangeLightBreakingPremise`)
- **What it means:** Edits `intro-named-choices.md` and `ACCURACY.md` in a follow-up PR to promote `StrangeLightBreakingPremise` ($m_s / \hat{m} = 2[3]_q[4]_q - 1$) as an active counted choice (`19 -> 20` active choices) instead of a **Selected** row.
- **What it costs:** Edits `intro-named-choices.md` + `ACCURACY.md` scorecard templates (~15 minutes).
- **What it risks:** Runs against the owner's earlier anti-fit reclassification of `N40` as **Selected** (because `[3]_q[4]_q` was originally noticed via a pair scan against PDG, and relabelling a scan-selected formula as an axiom obscures its empirical selection history).
- **What it commits to:** Increases the active Named-Choices count by `+1`.

- **Default (no action):** Existing files, `ACCURACY.md`, and `intro-named-choices.md` remain untouched; merging this branch adds only the four net-new Stage-`T2` Lean, 85-dps probe/witness, and audit files.
- **Blast radius:** Zero consumers in `ACCURACY.md`, `accuracy-dashboard.md`, or chapter `.md` blocks read these four net-new files until explicitly imported.
- **Recommendation (Judgement):** **Option 1** — land the four net-new Wave-6 files, treat `qou-esvm` ($N_f = 1, d \le 6$) and `qou-6vh3` as discharged, and keep `qou-mk34` open with `N40` honestly labelled **Selected**.
