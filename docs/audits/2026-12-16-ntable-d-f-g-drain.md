# Milestone `qou-nt00` Wave-5 Audit: Stage-`T2` Hadron/Bond Word Selection (`N4, N9, N11`), Mass-Tower Premise Bridges (`N16, N17, N19, N21, N23, N25`), and Gravity `D²` / MacDowell–Mansouri Soldering (`N28`)

- **Date:** 2026-12-16
- **Branch:** `claude/ntable-d-f-g-hadron-tower-gravity-2026-12-16`
- **Intake Issue:** `#15207`
- **Milestone & Epics:** Milestone `qou-nt00` (*N-table to zero — strangle the named-choice register*); Epics `qou-nt04` (*N-table D: Quark and hadron words `N4, N9, N11`*), `qou-nt06` (*N-table F: Mass tower `N16–N21, N23–N25`*), and `qou-nt07` (*N-table G: Gravity `N28` and the $D^2$ split*, covering tasks `qou-cm42`, `qou-nt08`, `qou-nt09`)
- **Calibration & Anti-Fit Status:** `NO FITTING, EXCEPT CAL-1/2/3` (`fitted_parameters = 0`, `selected = "none"`). Across the framework the deformation parameter $q(x) > 1$ varies locally across spacetime patches; $q_0 = \mathrm{q\_at}(95)$ enters only in the companion compute witness as our local proton-pinned ambient patch benchmark (`q0Anchor = "proton"`), and zero empirical literals enter the Stage-`T2` Lean formalization.

---

## 1. Deliverables & Stage-`T2` Pre-Transcription Footprint

| Deliverable | Stage / Precision | Key Invariants |
|---|---|---|
| `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronBondMassTowerAndDiracSquareBridges.lean` | Stage `T2` (`stage = 2, t4_hits = 0, t3_hits = 0`) | `[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` & pre-fibre `[Ring E]`; `0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `Module`/`LinearMap`/`Algebra`, `0` `[Field]`, `0` `Classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ` |
| `computations/standard_model/ntable_hadron_tower_gravity_probe.py` | `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1` | `12/12` independent assertions passing, closed-form trigonometric Viète root for the Borromean cubic (`0` numerical root-finders), `0` float64 literals, `0` pasted CODATA literals |
| `computations/standard_model/ntable-hadron-tower-gravity.witness.json` | `85`-dps serialized `mpmath` (`q0Anchor = "proton"`, `selected = "none"`) | 2-commit producer-first `scriptCommitSha` stamp (`stale = False`) |

---

## 2. Theorem-by-Theorem Summary & `85-dps` Local Patch Benchmark Verification

### 2.1 Epic `qou-nt04` — Quark & Hadron Words (`N4, N9`) and Two-Nucleon `H₂(q)` Cup–Cap Bond (`N11`)
1. **`W ⊗ V ⊂ Λ²(W ⊕ V)` Strand-Weight & Hadron Charge Characterization (`n9_n4_strand_weight_from_det5_and_neutral_lepton`, `borromean_strand_deletion_zero_pairwise_linking`, `n4_baryon_meson_and_diquark_charge_characterization`):**
   - Over `[CommRing R]`, `det(W ⊕ V) = 1` (`3 y_W + 2 y_V = 0`) combined with one neutral lepton in `V* ⊂ 5̄` (`y_V = 1`, `6 Q_e = -6`) forces `3 y_W = -2`, additive quark-doublet hypercharge $3 Y(W \otimes V) = 3 y_W + 3 y_V = +1$ ($Y_Q = +1/3$), and $6 Q_u = +4$ ($+2/3$), $6 Q_d = -2$ ($-1/3$).
   - The 3-strand Borromean baryon core $V^3 = (\sigma_0 \sigma_1^{-1})^3$ induces the identity strand permutation `(0, 1, 2)` with zero pairwise linking `(0, 0, 0)` across all three 2-strand sublinks (`N9` unknot constituents), whereas the pure Hopf meson word $\sigma_0^2$ has doubled linking `(2, 0, 0)` ($\mathrm{lk} = +1$).
   - On 3-strand colour singlets ($n_u + n_d = 3$), $Q_B = +1$ uniquely forces $(n_u, n_d) = (2, 1)$ (`uud`) and $Q_B = 0$ uniquely forces $(1, 2)$ (`udd`), $q\bar{q}$ mesons span $\{-1, 0, +1\}$, and every two-quark $qq$ pair ($W \otimes W$) has $(6 Q_{qq}) \bmod 6 \ne 0$ ($\{-4, +2, +8\}/6$), matching $\mathrm{Hom}(W \otimes W, \mathbf{1}) = 0$.
2. **Unconditional Stage-`T2` Fermi-Channel Uniqueness & Reading-3 Selection of the Cup–Cap Bond (`n11_cupcap_unique_fermi_eigenword`, `n11_four_bond_candidates_reading3_discrimination`):**
   - Hoists `BondWordFermiChannel` (`[Algebra R A]`) and `BondWordOptions` (`noncomputable` / `Field`) into the Stage-`T2` two-strand Hecke ring `H2Elem R`: over *every* `[CommRing R]` with $q \cdot q^{-1} = 1$, $\sigma \cdot w = (-q^{-1}) \cdot w \iff w = (-w_{c_\sigma}) \cdot e$ ($e = q - \sigma$), requiring **zero** regularity or division hypotheses.
   - Over `[IsStrictOrderedRing R]` for $1 < q$, cleared Convention-D traces $[2]_q^2 \tau_D(w)$ separate the four two-strand bond candidates at local benchmark $q_0 = 1.10997858275\dots$ ($[2]_{q_0} = 2.01089686671\dots$):
     * $\tau_D(1) = 1.000000000000$ (split unbonded baseline);
     * $\tau_D(\sigma) = q_0^2 / [2]_{q_0} = 0.612688037146$ (odd crossing parity, merges constituent strands);
     * $\tau_D(T_z = \sigma^2) = 1 + (q_0 - q_0^{-1}) q_0^2 / [2]_{q_0} = 1.128088744114 > 1$ (violates Reading-3 boundedness for every $1 < q$);
     * $\tau_D(e) = 1/[2]_{q_0} = 0.497290545605$ and $\tau_D(e / [2]_{q_0}) = 1/[2]_{q_0}^2 = 0.247297886748 \in (0, 1/4) \subset (0, 1)$.

### 2.2 Epic `qou-nt06` — Stage-`T2` Mass-Tower Premise Bridges (`N16, N17, N19, N21, N23, N25`)
1. **`N16` (`n16_wenzl_chebyshev_and_level_shift_mismatch`):** Proves rank-2 Clebsch–Gordan branching $[2]_q [k+1]_q = [k+2]_q + [k]_q$, strict monotonicity $0 < [k+1]_q < [k+2]_q$ for $2 < d$, and strict level-shift mismatch $[k+1]_q < [k+1]_q \cdot d^{2j}$ ($d^{2j} \ge 4$ for $j \ge 1$; at $q_0$, $d_0^2 = 4.043706208533 > 4$), fixing the one-row level $n = k$ where the $k$-cable idempotent $P_k$ is evaluated.
2. **`N17` & `N19` (`n17_polynomial_jet_log_uniqueness`, `n17_hazewinkel_factorial_cleared_induction`, `n19_cluster_from_n18_canonical_pieces`):** `PowerSeries`-free Stage-`T2` proof that formal-group additivity $F(s + t + s t) = F(s) + F(t)$ forces $(k + 1)!\,c_{k+1} = (-1)^k k!\,c_1$ for all $k \in \mathbb{N}$ ($12 F(t) = c_1(12 t - 6 t^2 + 4 t^3 - 3 t^4)$ through degree 4), and canonical `(split, then prime)` piece-list proof deriving $M(\mathrm{unknot}) = 0$ and $M(A \sqcup B) = M(A) + M(B)$ from `N18`.
3. **`N21` (`n21_energy_unit_factorizations_and_ratio_invariance`):** Hoists `NucleonScaleEnergyAndRatioInvariance` from `ℝ` to `[CommRing R]` / `[IsDomain R]` and proves $q(q-1) = q^2 \hbar_q$, $q^2(q^2-1) = q(q-1)\cdot q(q+1)$ ($E_0 / U = u_U = 0.930132851786$ at $q_0$, with $U / m_e = 8.807087241852$, $E_0 / m_e = 8.191761172195$, and $(1 - \hbar_{q_0}^2)$-dressed $U_{\mathrm{eff}} / m_e = 8.894405276855$), plus exact binding-ratio cancellation.
4. **`N23` & `N25` (`n23_matrix_free_block_averaging_uniqueness`, `n25_four_cell_totality_unique_survivor`):** `Matrix`-free proof on `BlockEnd d R` that traciality forces $d \cdot \varphi(A) = \varphi(1)\,\mathrm{tr}(A)$, and strict ordered-ring $2 \times 2$ `(orientation × statistic)` cell proof showing channel fidelity $x = \omega^2 / E \in [0, 1]$ ($x_1(q_0) = 0.999997881365$, $x_1(q_{\mathrm{zero}}) = 0$ at closed-form Viète root $q_{\mathrm{zero}} = 1.658753978837$ where $E(q_{\mathrm{zero}}) = 1.557453770738 > 0$) avoids both the Borromean Markov zero and the interior bosonic pole $\hat{R}\cdot p = 1$.

### 2.3 Epic `qou-nt07` — Gravity `N28`, the $D^2$ Split (`qou-nt08`/`nt09`), & MacDowell–Mansouri Cartan Soldering (`qou-cm42`)
1. **Bare $D_\nabla^2$ Frobenius Independence (`d2_split_bare_dirac_frob_independence_and_linearity`, `qou-nt08`):** Over pre-fibre `[Ring E]`, $(a X + b Y)^2 = a^2 X^2 + a b(X Y + Y X) + b^2 Y^2$ is strictly linear in $X^2$, and $(D(\nabla, \xi, q))^k$ is completely invariant across distinct Frobenius functionals $\int_1 \ne \int_2$ while $R_{\int_1} \ne R_{\int_2}$.
2. **Quillen–Bismut $\Gamma$-Even Bivector Curvature Superconnection Square (`quillen_bismut_bivector_even_curvature_supertrace`, `qou-nt09`):** Because $\mathrm{Cl}_4$ bivector curvature $F = \frac{1}{2} R^{cd} \gamma_c \gamma_d$ ($c \ne d$) is **$\Gamma$-even** ($F \Gamma = \Gamma F$) while $D$ is $\Gamma$-odd ($D \Gamma + \Gamma D = 0$) and $\Gamma^2 = 1$, their anticommutator $C = D F + F D$ is strictly $\Gamma$-odd ($2 \tau(\Gamma(a C)) = 0$), and the chiral supertrace $\mathrm{str}_\tau(\mathbb{A}_q^2) := \tau(\Gamma(a D + \mu \Gamma + F)^2)$ evaluates to
   $$\mathrm{str}_\tau(\mathbb{A}_q^2) = \tau(\Gamma a^2 D^2) + \tau(\Gamma \mu^2) + 2 \tau(\mu F) + \tau(\Gamma F^2),$$
   simultaneously generating linear curvature $2 \tau(\mu F)$ and chiral quadratic curvature $\tau(\Gamma F^2)$ at order two (verified on explicit $4 \times 4$ Euclidean $\mathrm{Cl}_4$ matrices at $q_0$ with residual `0.0`).
3. **MacDowell–Mansouri Chiral Quadratic Expansion & Cartan Soldering Irreducibility (`macdowell_mansouri_quadratic_palatini_and_cartan_solder_equivalence`, `CartanCoframeSolderingSpec`, `qou-cm42`):**
   - $\binom{5}{2} = \binom{4}{2} + 4$ ($10 = 6 + 4$) splits an $\mathfrak{so}(5)$ / $\mathfrak{so}(1,4)$ Cartan connection into $6$ Lorentz bivectors and $4$ translational coframe 1-forms $e^a$.
   - Over every `[CommRing R]`, $\sum \varepsilon_{abcd}(e^a \wedge e^b) \wedge (e^c \wedge e^d) = 24 \det(e)$ and for $F_{\mathrm{MM}}^{ab} = R^{ab} - \lambda e^a \wedge e^b$:
     $$\sum \varepsilon_{abcd} F_{\mathrm{MM}}^{ab} \wedge F_{\mathrm{MM}}^{cd} = \underbrace{\sum \varepsilon_{abcd} R^{ab} \wedge R^{cd}}_{\text{Euler (frame-independent)}} - 2\lambda \underbrace{\sum \varepsilon_{abcd} e^a \wedge e^b \wedge R^{cd}}_{\text{Palatini 4-form}} + 24\lambda^2 \det(e).$$
   - At zero Cartan translation ($e = 0$, $\det(e) = 0$), the Palatini and cosmological terms vanish identically, leaving only the topological Euler class (`palatini = 0`, zero frame variation); on `solderedUnitTetradWitness` ($e = I_4$, $\det(e) = 1$), `palatini = 24`. Thus MacDowell–Mansouri shifts `N28` into non-degeneracy $\det(e) \ne 0$ of the 4 translational Cartan components without removing the single soldering premise (`CartanCoframeSolderingSpec`, zero global instances).

---

## 3. Literature Checked

1. **V. F. R. Jones (1987),** *"Hecke algebra representations of braid groups and link polynomials,"* Ann. of Math. **126**, 335–388 — Ocneanu–Jones Markov trace on the Hecke/Temperley–Lieb tower (`N11`, `N16`).
2. **H. Wenzl (1987),** *"On sequences of projections,"* C. R. Math. Rep. Acad. Sci. Canada **9**, 5–9 — Jones–Wenzl idempotents $P_k$ and trace weights $[k+1]_q / [2]_q^k$ (`N16`).
3. **M. Hazewinkel (1978),** *Formal Groups and Applications*, Academic Press, §1.6 — formal-group morphisms $\widehat{\mathbb{G}}_m \to \widehat{\mathbb{G}}_a$ and factorial-cleared logarithm uniqueness (`N17`).
4. **H. Schubert (1949),** *"Die eindeutige Zerlegbarkeit eines Knotens in Primknoten,"* S.-B. Heidelberger Akad. Wiss., 3. Abh.; and **Y. Hashizume (1958),** *"On the uniqueness of the decomposition of a link,"* Osaka Math. J. **10**, 283–300 — unique split-then-prime link decomposition underlying `N19 <= N18`.
5. **F. Goodman, P. de la Harpe & V. F. R. Jones (1989),** *Coxeter Graphs and Towers of Algebras*, MSRI Publ. 14, Springer, Ch. 2 — trace-preserving conditional expectations onto finite block centres (`N23`).
6. **D. Quillen (1985),** *"Superconnections and the Chern character,"* Topology **24**, 89–95; and **J.-M. Bismut (1986),** *"The Atiyah–Singer index theorem for families of Dirac operators: two heat equation proofs,"* Invent. Math. **83**, 91–151 — $\mathbb{Z}_2$-graded superconnection curvature $\mathbb{A}^2$ and chiral supertraces (`qou-nt09`, `N28`).
7. **S. W. MacDowell & F. Mansouri (1977),** *"Unified Geometric Theory of Gravity and Supergravity,"* Phys. Rev. Lett. **38**, 739–742; and **D. K. Wise (2010),** *"MacDowell–Mansouri gravity and Cartan geometry,"* Class. Quantum Grav. **27**, 155010 — quadratic chiral curvature expansion into Euler, Palatini, and cosmological 4-forms and equivalence to Cartan coframe soldering (`qou-cm42`, `N28`).

---

## 4. Framed Owner Decision (`N28` Cartan Soldering Formulation in `intro-named-choices.md`)

**Decision:** Choose between keeping active row `N28` in `folio/quantum-observable-universe/introduction/intro-named-choices.md` stated in its direct Palatini coframe-soldering form (while linking `HadronBondMassTowerAndDiracSquareBridges.lean`), or adding the equivalent MacDowell–Mansouri $\mathfrak{so}(1,4)$ translational non-degeneracy characterization ($\det(e) \ne 0$ in $10 = 6 + 4$) as an explicit equivalent form in row `N28` during a follow-up prose sync.

### Option 1 (Recommended — Judgement): Keep `N28` in its current Palatini soldering wording and link `HadronBondMassTowerAndDiracSquareBridges.lean` in a follow-up umbrella sync
- **What it means:** Leaves `intro-named-choices.md` untouched on this branch (active named-choice count stays `19`, with `N4, N9, N11, N16, N17, N19, N21, N23, N25` already retired and now backed by pure Stage-`T2` `[CommRing R]` proofs) and wires the umbrella import/citation after sibling N-table PRs merge.
- **What it costs:** Zero edits to existing files on this branch; a 2-line import + citation in a follow-up sync (~5 minutes).
- **What it risks:** None; zero numerical observables, witnesses, or `ACCURACY.md` entries move.
- **What it commits to:** Keeps `N28` open as one irreducible geometric premise (`CartanCoframeSolderingSpec`, zero global instances).

### Option 2: Append the MacDowell–Mansouri $10 = 6 + 4$ translational non-degeneracy equivalence to `N28` in `intro-named-choices.md`
- **What it means:** Adds one sentence in a follow-up prose PR noting that under the $\Gamma$-even bivector Quillen–Bismut / MacDowell–Mansouri square (`macdowell_mansouri_quadratic_palatini_and_cartan_solder_equivalence`), `N28` is equivalent to non-degeneracy $\det(e) \ne 0$ of the four translational Cartan components.
- **What it costs:** ~6 lines of prose in `intro-named-choices.md` plus `KG-UPDATE` sidecar refresh (~10 minutes).
- **What it risks:** Very low (purely expository equivalence, active choice count unchanged at `19`).
- **What it commits to:** Records both the direct Palatini soldering and the quadratic MacDowell–Mansouri Cartan route side by side in the register.

- **Default (no action):** `intro-named-choices.md` and `QOU.lean` remain untouched; merging this branch lands only the four net-new Stage-`T2` Lean, `85-dps` probe/witness, and audit files.
- **Blast radius:** Zero consumers in `ACCURACY.md`, `accuracy-dashboard.md`, or chapter `.md` blocks read these four net-new files until explicitly imported.
