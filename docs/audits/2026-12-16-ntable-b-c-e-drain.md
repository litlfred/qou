# Named-Choices Wave-5 Sub-Epics B/C/E Audit: `N1–N3` Neutral Words, `N5/N8` Lepton Ladder & Neutrino Framing, and `N12/N13/N15` Electroweak Carriers & Layer Call

**Date:** `2026-12-16`  
**Milestone / Epic:** `qou-nt00` (*N-table to zero*), `qou-4iop` (*SM closure*)  
**Sub-epics addressed:**
- `qou-nt02` (*N-table B: Neutral words — photon, neutrality, Borromean selection `N1–N3`*)
- `qou-nt03` (*N-table C: Lepton words — the $T(2, 2g)$ ladder and the neutrino `N5, N8`*)
- `qou-nt05` (*N-table E: States and electroweak `N12, N13, N15`*)  
**Tracking issue:** `#15204`  
**Deliverables (net-new files only; zero edits to existing files):**
- `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutralLeptonAndElectroweakPremiseBridges.lean` (Stage `T2` over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorryAx`, `0` custom axioms, `0 Matrix`, `0` vector/module dependencies, `0 classical`, `0 [Field]`, `0` real/complex imports)
- `computations/standard_model/ntable_neutral_lepton_ew_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`, `0` float64 literals)
- `computations/standard_model/ntable-neutral-lepton-ew.witness.json` (`6/6` assertions passed, `scriptCommitSha = b0d694ef4268007a4e134d5ea77ed35735170cff`, `0` `SELF-stale`)

---

## 1. Executive Summary & Premise-Bridge Scope

Across sub-epics `qou-nt02`, `qou-nt03`, and `qou-nt05`, earlier reductions left three specific strangler and algebraic gaps:
1. **`qou-nt02` (`N1–N3`):** `TwoPhotonExponent.lean` assumed `LinearIndependent R ![(1 : A), V, V^2]` and `V^3 = 1 + t V - t V^2` via `Matrix.cons_val_*` / `Module` and noted in its docstring that the $k = 5$ exclusion ($t^2 + t = 1$) was *"computed outside Lean"*; `PhotonNeutralSelection.lean` likewise imported `![...]` and `LinearMap` / `Module.End`.
2. **`qou-nt03` (`N5, N8`):** `NeutrinoUnknotSweedlerLift.lean` sat over `[Field K]` and `Mathlib.Data.Real.Basic` (`field_simp`), while `intro-named-choices.md` row `N5` (absorbing `N8`) stated two pure-algebraic claims not yet isolated in `[CommRing R]`: that $[\sigma_0]$ and $[\sigma_0^{-1}]$ are the unique single-component non-zero-writhe $2$-strand closures of length $\le 2$, and that the $T(2, 2g)$ charged-lepton ladder carries a strict positive-vs-mirror trace orientation bit for all $q > 1$.
3. **`qou-nt05` (`N12, N13, N15`):** `intro-named-choices.md` row `N12` reduced the torus-link carrier premise to the universal classification of $2$-component torus links of Seifert genus $g \le 3$ (excluding the $1$-component force-table knot $T(3, 5)$ of genus $4$), while row `N18`/`N15` and `qou-nt05` flagged the power-mean multiplicativity vs Grothendieck direct-sum linearity argument and the $-0.54\%$ layer difference between pre-transcription Ocneanu–Jones quantum-dimension normalisation (`N13`, $1/[2]_q$) and post-transcription classical fibre-rank normalisation (`N15`, $1/2$).

`NeutralLeptonAndElectroweakPremiseBridges.lean` discharges all three sub-epic bridges in pure Stage-`T2` commutative-ring and integer arithmetic, and `ntable_neutral_lepton_ew_probe.py` verifies every invariant to `85` decimal places at our **local ambient patch benchmark** $q_0 = 1.10997858275\dots$ (proton pin, while $q(x) > 1$ varies locally across spacetime patches).

---

## 2. Theorem-by-Theorem Findings & 85-dps Witness Evidence

### 2.1 Sub-Epic `qou-nt02` (`N1–N3`): Grid-Free `6`D Coxeter `H₃(q)` Algebra, `N2` Neutral Selection, and `N3` Exclusion Through `k = 5`

- **Concrete `6`D Coxeter model (`H3Coxeter`, `h3_hecke_quadratic_and_artin`, `h3_vertex_cubic`, `h3_one_V_Vsq_basis_unique`):**
  Representing $H_3(q)$ over any `[CommRing R]` in the six-element Coxeter basis $\{1, T_0, T_1, T_0 T_1, T_1 T_0, T_0 T_1 T_0\}$ via two `3`-block $2 \times 2$ operators `mulT0` and `mulT1`, we prove $T_i^2 = h T_i + 1$, $T_1 (T_1 - h) = 1$, and $T_0 T_1 T_0 = T_1 T_0 T_1$. For the chiral photon vertex $V = T_0 (T_1 - h)$, $\{1, V, V^2\}$ is unitriangular in $(c_1, c_{01}, c_{10})$ (`h3_one_V_Vsq_basis_unique`, discharging `LinearIndependent` unconditionally over every `[CommRing R]`), and $V^3 = 1 + h^2 V - h^2 V^2$ (`h3_vertex_cubic`, residual $9.363 \times 10^{-97}$ at local patch benchmark $q_0$).
- **Grid-free `N2` four-constraint exchange neutralisation (`n2_photon_neutral_selection_coxeter`):**
  Over `[CommRing R] [IsDomain R]` with $h \neq 0$ and $h^2 + 2 \neq 0$, vanishing of the four lowest non-neutral exchange combinations ($\varphi_0 + \psi_0 + \varphi_{01}\psi_1 = 0$, $\varphi_1 + \psi_1 = 0$, $\varphi_0 \psi_{01} = 0$, $\varphi_1 \psi_{01} = 0$) on $\Gamma(\varphi)\Gamma(\psi) = V^3$ forces $\varphi_0 = \varphi_1 = \psi_0 = \psi_1 = 0$ and $\varphi_{01} + \psi_{01} = h^2$, $\varphi_{01}\psi_{01} = -h^2$, yielding the unique photon weight pair $\{q h, -q^{-1} h\} = \{+0.232052454167\dots, -0.188346245634\dots\}$ at local benchmark $q_0$.
- **Concrete `N3` two-photon bound-state exclusion through `k = 5` (`n3_two_photon_bound_state_through_k5`):**
  Proves in Lean (closing the previously external $k = 5$ note in `TwoPhotonExponent.lean`) that $(1 + x V)(1 + y V) = V^k$ fails for $k = 1, 2$, holds at $k = 3$ (Borromean $V^3$) iff $x + y = h^2 \wedge x y = -h^2$, forces $h^2 = -1$ at $k = 4$, and forces the golden-ratio skein equation $h^4 + h^2 = 1$ at $k = 5$. Whenever $2 h^2 \le 1$ (at local patch benchmark $q_0$, $t_0 = h_0^2 = 0.0437062085\dots$ and $t_0 + t_0^2 = 0.0456164412\dots$, leaving gap $1 - t_0 - t_0^2 = 0.9543835588\dots$), $k = 3$ is the unique two-photon bound-state exponent among $1 \le k \le 5$.

### 2.2 Sub-Epic `qou-nt03` (`N5, N8`): Neutrino Framed Unknot Uniqueness, Stage-`T2` Ring Hoists, and `T(2, 2g)` Orientation Asymmetry

- **Discrete `2`-strand neutrino uniqueness (`n8_neutrino_unique_two_strand_single_component_len_le_two`):**
  Across all $7$ two-strand Artin words of length $\le 2$, $[\sigma_0]$ (writhe $+1$) and $[\sigma_0^{-1}]$ (writhe $-1$) are the unique freely reduced single-component (non-pure) closures with non-zero self-writhe.
- **Stage-`T2` ring hoist of framed Markov vs Jones stabilization & Sweedler/Habiro lifts (`n8_framed_unknot_markov_asymmetry_and_jones_collapse`, `n8_sweedler_vs_habiro_and_weinberg_seesaw_commRing`):**
  Over `[CommRing R]` (`q * qi = 1`), cleared Convention-D 2-strand traces satisfy $T_{\mathrm{cl}}(\sigma_0) - T_{\mathrm{cl}}(\sigma_0^{-1}) = [2]_q(q - q^{-1})$ ($\tau_2(\sigma_0) = 0.6126880371\dots$, $\tau_2(\sigma_0^{-1}) = 0.4036277384\dots$, difference $h_0 = 0.2090602988\dots$ at local benchmark $q_0$), whereas Jones writhe-normalisation collapses both framings to $1/[2]_{q_0} = 0.4972905456\dots$. Similarly, $(q^2 - 1)^k = (1 - q^{-1})^k (q(q + 1))^k$ holds over `[CommRing R]`, explaining the exact $(q_0(q_0 + 1))^{12} = 27{,}234.0200749972\dots$ ratio between the $12$-rung Sweedler factor $(q_0^2 - 1)^{12} = 2.4380016212 \times 10^{-8}$ and Habiro factor $(1 - q_0^{-1})^{12} = 8.9520445918 \times 10^{-13}$, alongside the cleared dimension-5 Weinberg see-saw identity $v_{\mathrm{weak}}^3 ((\alpha_v^3 m_e) M_R) = (m_e m_p^3) M_R$.
- **`N5` positive-vs-mirror $T(2, 2g)$ charged-lepton trace asymmetry (`n5_lepton_ladder_positive_vs_mirror_trace_asymmetry`):**
  For every generation $g \ge 1$, twice-cleared 2-strand traces satisfy $T_2^+(g) - T_2^-(g) = (q^{2g+2} - q^{-(2g+2)}) + (q^{2g-2} - q^{-(2g-2)}) > 0$ for all $q > 1$. At local benchmark $q_0$:
  - $g = 1$ ($T(2, 2)$): $\tau_+ = 1.1280887441\dots$, $\tau_- = 0.9156174644\dots$, $\Delta\tau = +0.2124712797\dots$
  - $g = 2$ ($T(2, 4)$): $\tau_+ = 1.3054819701\dots$, $\tau_- = 0.8712530967\dots$, $\Delta\tau = +0.4342288734\dots$
  - $g = 3$ ($T(2, 6)$): $\tau_+ = 1.5399328634\dots$, $\tau_- = 0.8649678985\dots$, $\Delta\tau = +0.6749649649\dots$

### 2.3 Sub-Epic `qou-nt05` (`N12, N13, N15`): Universal Torus-Link Classification, `2 P_m` Closed Form, and `N13/N15` Layer Separation

- **Universal two-component torus-link classification (`n12_two_component_torus_links_genus_le_three_unique`, `n12_force_table_t35_one_component_genus_four`):**
  For all integers $2 \le p \le r$, $\gcd(p, r) = 2$ and $1 \le g(T(p, r)) \le 3$ holds **if and only if** $(p, r) \in \{(2, 4), (2, 6), (2, 8)\}$; meanwhile $T(3, 5)$ has $\gcd(3, 5) = 1$ ($1$ component) and Seifert genus $4$ ($2g = 8$).
- **Laurent closed form of electroweak loop polynomials (`n12_ew_loop_polynomial_closed_form`):**
  Over `[CommRing R]` (`q * qi = 1`), $[2]_q \cdot (2 P_m(h)) = q^{2m+1} + q^{-(2m+1)}$ for $m = 1, 2, 3, 4$, evaluating at local benchmark $q_0$ to $2 P_2(h_0) = 1.1330288583\dots$ ($T(2, 4)$, forced $W$ slot), $2 P_3(h_0) = 1.2718719035\dots$ ($T(2, 6)$), and $2 P_4(h_0) = 1.4663036475\dots$ ($T(2, 8)$).
- **Power-mean multiplicativity vs Grothendieck linearity & the $-0.5419\%$ `N13/N15` layer shift (`n15_power_mean_multiplicative_vs_grothendieck_linear`, `n13_vs_n15_pre_post_transcription_layer_gap`):**
  Every $p$-th power sum on $\{q, q^{-1}\}$ is multiplicative on $\{q^2, 1, 1, q^{-2}\}$ ($(q^p + q^{-p})^2 = q^{2p} + 2 + q^{-2p}$), whereas Grothendieck direct-sum linearity uniquely selects the arithmetic mean $M_1 = [2]_q / 2 = 1.0054484334\dots$ (strictly between $M_0 = 1$ and $M_2 = \sqrt{(q_0^2 + q_0^{-2})/2} = 1.0108675008\dots$ by $(q - q^{-1})^2 > 0$). Pre-transcription quantum-dimension normalisation (`N13`, $1/[2]_q \implies 1$) differs from post-transcription classical fibre-rank normalisation (`N15`, $1/2 \implies [2]_q/2$) by the exact cleared gap $q((q + q^{-1}) - 2) = (q - 1)^2 > 0$, giving relative shift $2/[2]_{q_0} - 1 = -(q_0 - 1)^2/(q_0^2 + 1) = -0.5418908790\%$.
- **Remaining genuine choices in B/C/E:** `N5` (identifying the positive $T(2, 2g)$ ladder with charged leptons stopping at $g = 3$, and the $[\sigma_0]$ framed unknot with the neutrino) and `N12` (which of the two heavier slots $T(2, 6)$ vs $T(2, 8)$ — or $1$-component $4_1$ outside the $2$-component torus rule — carries the Higgs) remain genuine model choices.

---

## 3. Literature Checked

1. **Iwahori, N. & Matsumoto, H. (1965).** *On some Bruhat decomposition and the structure of the Hecke rings of $\mathfrak{p}$-adic Chevalley groups*, Publ. Math. IHÉS **25**, 5–48 — Coxeter basis $\{T_w : w \in S_3\}$ of dimension $3! = 6$ for $H_3(q)$ over arbitrary commutative rings.
2. **Jones, V. F. R. (1987).** *Hecke algebra representations of braid groups and link polynomials*, Annals of Mathematics **126**(2), 335–388 — Ocneanu–Jones Markov trace on $\mathrm{TL}_n / H_n(q)$ vs writhe-normalised Jones polynomial on $2$-strand torus links and framed unknot stabilizations $\sigma_0^{\pm 1}$.
3. **Milnor, J. (1968).** *Singular Points of Complex Hypersurfaces*, Annals of Mathematics Studies **61**, Princeton University Press — formula $\mu = (p - 1)(r - 1) = 2g + c - 1$ for the Seifert genus $g$ and component count $c = \gcd(p, r)$ of torus links $T(p, r)$.
4. **Goldhaber, M., Grodzins, L. & Sunyar, A. W. (1958).** *Helicity of neutrinos*, Physical Review **109**(3), 1015–1017 — empirical negative-helicity binary observation cited in `intro-named-choices.md` row `N5` for the neutrino mirror-framing sign dictionary.
5. **Weinberg, S. (1979).** *Baryon- and lepton-nonconserving processes*, Physical Review Letters **43**(21), 1566–1570 — dimension-5 operator $(LH)^2 / M_R$ cleared in `n8_sweedler_vs_habiro_and_weinberg_seesaw_commRing`.
6. **Woronowicz, S. L. (1987).** *Compact matrix pseudogroups*, Communications in Mathematical Physics **111**(4), 613–665; **Hardy, G. H., Littlewood, J. E. & Pólya, G. (1934)**, *Inequalities*, Cambridge University Press — Haar state on $\mathcal{O}_q(\mathrm{SU}(2))$ and power-mean inequalities $M_0 < M_1 < M_2$.

---

## 4. Framed Owner Decision (Wiring Stage-`T2` B/C/E Premise Bridges & Closing Sub-Epics `qou-nt02` / `qou-nt05` vs Keeping `N5` & `N12` Open)

**Decision:** Whether to land `NeutralLeptonAndElectroweakPremiseBridges.lean` as the grid-free/field-free Stage-`T2` certificate for the retired/settled clauses of `qou-nt02` (`N1–N3`) and `qou-nt05` (`N13, N15`, plus `N12`'s two-component torus classification) while keeping active rows `N5` (lepton ladder stop at $g = 3$ + neutrino identification) and `N12` ($Z$ vs Higgs slot assignment among $\{T(2, 6), T(2, 8)\}$) counted in `intro-named-choices.md`, or to retire the `H3` `Matrix` / `[Field]` strangler imports in `TwoPhotonExponent.lean`, `PhotonNeutralSelection.lean`, and `NeutrinoUnknotSweedlerLift.lean` in a follow-up strangler refactor PR.

### Option 1 (Recommended — Judgement): Land `NeutralLeptonAndElectroweakPremiseBridges.lean` net-new, keep `N5` and `N12` counted as active choices, and queue a separate mechanical strangler PR to migrate old `Matrix`/`[Field]` callers
- **What it means:** Lands the four net-new Wave-5 files (`0` edits to existing files, zero sibling conflicts), leaves the active choice count in `intro-named-choices.md` unchanged (`N1, N2, N3, N8, N13, N15` already retired/cited; `N5` and `N12` remain active), and separates mechanical replacement of `Matrix`/`[Field]` in older files into a dedicated strangler tranche.
- **What it costs:** Zero edits to existing files on this branch; ~15 minutes for a follow-up mechanical strangler PR if desired.
- **What it risks:** None; zero numerical observables, witnesses, or `ACCURACY.md` figures change.
- **What it commits to:** Preserves honest accounting on `N5` and `N12` while putting `N2`, `N3` (through $k = 5$), `N8`, `N12` torus classification, and the `N13/N15` $-0.5419\%$ layer separation on a clean Stage-`T2` `[CommRing R]` footing.

### Option 2: Fold mechanical strangler replacement of `TwoPhotonExponent.lean` and `PhotonNeutralSelection.lean` directly onto this branch
- **What it means:** Edits existing files `TwoPhotonExponent.lean`, `PhotonNeutralSelection.lean`, and `docs/audits/*-baseline.json` on this branch to delete their `![...]` / `Module` imports in favour of `H3Coxeter`.
- **What it costs:** Touches 2 existing Lean files + strangler baselines (~20 minutes + downstream cone compile).
- **What it risks:** Merge conflicts with active strangler sibling branches (`claude/strangler-basering-matrix-wave3-2026-12-16`) that own `*-baseline.json`.
- **What it commits to:** Couples a math-derivation PR to contended strangler baseline files.

- **Default (no action):** Existing files remain untouched; merging this branch adds only the four net-new Wave-5 files.
- **Blast radius:** Zero consumers in `ACCURACY.md`, `accuracy-dashboard.md`, or chapter `.md` blocks read these four net-new files until explicitly imported.
- **Recommendation (Judgement):** **Option 1** — keep this math PR strictly net-new (`0` existing-file edits, `0` baseline conflicts with active strangler workers) and leave `N5` and `N12` honestly counted in `intro-named-choices.md`.
