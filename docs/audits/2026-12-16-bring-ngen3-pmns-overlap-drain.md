# Standard Model / Eightfold Way Derivation-Gap Drain: Bring $S_3 \subset S_4 \subset S_5$ Löwdin Fibre Overlap, $W(A_2)$ Hexagon No-Go, and `QuadSixI` $\mathrm{TM}_1$ vs $\mathrm{TM}_2$ PMNS Algebra (`qou-gen3`, `qou-y0mq`)

- **Date:** 2026-12-16
- **Branch:** `claude/sm-eightfold-ngen3-pmns-overlap-2026-12-16`
- **Intake Issue:** `#15192`
- **Epics & Beans:** Epics `qou-8lxd` (*Eightfold Way / SM derived from QOU*) and `qou-4iop` (*Standard Model closure*); Beans `qou-gen3` (*`Q-Gap-7`: $N_{\mathrm{gen}}=3$ Bring Zero-Mode Count, $S_3 \subset S_5$ CKM/PMNS Overlap Textures, & Satellite Tau Carrier*) and `qou-y0mq` (*GAP: PMNS sector (4) — flavour basis + three-generation structure*)
- **Calibration & Anti-Fit Status:** `NO FITTING, EXCEPT CAL-1/2/3` (`fitted_parameters = 0`, `selected = "none"`). Across the framework the deformation parameter $q(x) > 1$ varies locally across patches; $q_0 = \mathrm{q\_at}(95)$ enters only in the companion compute witness as our local proton-pinned patch benchmark (`q0Anchor = "proton"`), and zero empirical numbers enter the Stage-`T2` Lean formalization.

---

## 1. Deliverables & Stage-`T2` Functor-Boundary Footprint

| Artifact | Stage / Precision | Key Invariants |
|---|---|---|
| `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringThreeGenAndPmnsOverlapBridge.lean` | Stage `T2` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`) | `0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` post-transcription `Module`/`LinearMap`/`Submodule`/`TensorProduct`, `0` `[Field]`, `0` `Classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical literals |
| `computations/eightfold_way/bring_ngen3_pmns_overlap_probe.py` | `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1` | `12/12` independent assertions passing, closed-form radical Cayley parameterization (`0` numerical root-finders/scans), in-tree `qou_substrate.codata` table reads (`0` pasted reference literals) |
| `computations/eightfold_way/bring-ngen3-pmns-overlap.witness.json` | `85`-dps serialized `mpmath` (`q0Anchor = "proton"`, `selected = "none"`) | 2-commit producer-first `scriptCommitSha` stamp (`0` `SELF-stale`) |

---

## 2. Non-Duplicative Stage-`T2` Algebraic Bridges & `85-dps` Local Benchmark Evaluation

Existing `StandardModel/` modules (`BringGenerationSplitAndCKMTexture.lean`, `BringThreeGenerationsAndTauSatellite.lean`, `BringPrymRiemannRochGenerations.lean`, `BringA4SeesawPMNS.lean`) formalized $S_5 \downarrow S_4 \downarrow S_3$ character branching over `[Field F]` / `Matrix`, `1/4`-requiring projectors, and the column-2-preserving $\mathrm{TM}_2$ perturbation (which pushes $\sin^2\theta_{12}$ *above* $1/3$). This drain formalizes four genuinely missing Stage-`T2` ring-level bridges over generic `[CommRing R]`:

### 2.1 Tetrahedral $S_3 \subset S_4 \subset S_5$ Fibre-Ray Overlap Gram & Rational Löwdin Basis (`qou-gen3` §§1–2)
1. **Division-Free $4 = 3 \oplus 1$ Canonical Split (`projGen3Cleared4_projSing1Cleared4_algebra`):**
   On $V_{\mathrm{std}} = \{x \in R^5 \mid \sum_{i=0}^4 x_i = 0\}$, the $4\times$-cleared projectors $P_1^{(4)}(x) = -x_4 \cdot (1, 1, 1, 1, -4)$ and $P_3^{(4)}(x) = 4 x - P_1^{(4)}(x)$ satisfy $P_3^{(4)} + P_1^{(4)} = 4\,\mathrm{id}$, $(P_k^{(4)})^2 = 4 P_k^{(4)}$, and $P_1^{(4)} P_3^{(4)} = P_3^{(4)} P_1^{(4)} = 0$ over *every* `[CommRing R]` (requiring neither `[Field]` nor `IsUnit 4`).
2. **Radical-Free Gram Square Root & Integer-Cleared Löwdin Basis (`tetrahedral_s3_rays_gram_and_zero_sum`, `s3_overlap_gram_square_root_and_inverse`, `lowdin_three_gen_basis_orthonormal_cleared36`):**
   The four conjugate $S_3 \subset S_4 = \mathrm{Stab}_{S_5}(4)$ fibre-invariant rays $v_0, v_1, v_2, v_3 \in V_{(3,1)}$ ($v_0 = (3,-1,-1,-1,0)$, etc.) sum to $0$ and form the anisotropic 3-generation overlap Gram operator
   $$G = [\langle v_a, v_b \rangle]_{a,b<3} = 16 I_3 - 4 J_3, \qquad \mathrm{tr}(G) = 36, \quad \det(G) = 1024.$$
   Because *both* $S_3$-irreducible eigenvalues of $G$ are exact integer squares ($16 = 4^2$ on the 2D $(2,1)$ doublet and $4 = 2^2$ on the democratic singlet), $3 G^{1/2} = 12 I_3 - 2 J_3$ and $12 G^{-1/2} = 3 I_3 + J_3$ live over $\mathbb{Z}$ (`(3 G^{1/2})^2 = 9 G`, `(12 G^{-1/2})(3 G^{1/2}) = 36 I_3`). Applying $12 G^{-1/2}$ produces the **rational Löwdin basis**
   $$e_0 = (5, -1, -1, -3, 0), \qquad e_1 = (-1, 5, -1, -3, 0), \qquad e_2 = (-1, -1, 5, -3, 0),$$
   satisfying $2 e_a = 3 v_a + (v_0 + v_1 + v_2)$, $e_a \in V_{(3,1)}$, and $\langle e_a, e_b \rangle = 36\,\delta_{ab}$ over every `[CommRing R]`.

### 2.2 Cross-Sheet $S_4^{(4)}$ vs $S_4^{(3)}$ Overlap & The $W(A_2) = S_3$ Hexagon Trap No-Go (`qou-y0mq` Roast (iii))
1. **Cross-Sheet Overlap (`cross_sheet_lowdin_overlap_operator`):**
   Swapping the stabilized Bring sheet $4 \leftrightarrow 3$ yields $36\times$-cleared overlap $O_{36} = [\langle e_a^{(4)}, e_b^{(3)} \rangle] = 36 I_3 - 9 J_3$ ($\det = 11664$), preserving $100\%$ of the $(2,1)$ doublet (eigenvalue $36$, ratio $1$) while attenuating the democratic singlet to $9$ (ratio $1/4$, cross-sheet singlet leakage $1 - (1/4)^2 = 15/16$ across Bring's 5-simplex dihedral cosine $-1/4$).
2. **$W(A_2) = S_3$ Hexagon Trap No-Go (`s3_commutant_characterization`, `s3_invariant_overlap_doublet_degeneracy_no_go`):**
   An operator $M \in \mathrm{End}_3(R)$ commutes with $S_3 = \langle (0\;1), (0\;1\;2) \rangle$ **if and only if** $M = a I_3 + b J_3$. Every such operator acts as scalar $a$ on the entire 2D zero-sum doublet $\{u_0 + u_1 + u_2 = 0\}$, commutes with every other $S_3$-equivariant operator ($[M_1, M_2] = 0$), has identically zero doublet-to-singlet reactor coupling $\langle (1,1,1), M(1,-1,0) \rangle = 0$ and $\langle (2,-1,-1), M(0,-1,1) \rangle = 0$, and is symmetric ($M^\top = M$). Thus unbroken $W(A_2) = S_3$ symmetry alone cannot lift solar $1\text{--}2$ mass degeneracy, cannot open $\theta_{13} \ne 0$, and cannot generate $J_{\mathrm{CP}} \ne 0$ without distinct charged-lepton vs neutrino $S_3$-breaking subgroup embeddings.

### 2.3 `QuadSixI R` $\mathrm{TM}_1$ Rank-1 Projectors & $\mathrm{TM}_1$ vs $\mathrm{TM}_2$ Local $q(x)$-Step Discriminator (`qou-y0mq`)
1. **Full 2-Parameter $(t_1, t_2)$ $\mathrm{TM}_1$ Rank-1 Projectors Over $R[\sigma, i]/(\sigma^2 - 6, i^2 + 1)$ (`tm1_projectors_complete_hermitian_idempotent_orthogonal`, `tm1_reactor_atmospheric_octant_and_jarlskog_laws`):**
   Mixing TBM columns $2$ and $3$ via the exact skew-Cayley unitary $R_{23}(t_1 + i t_2)$ ($D = 1 + t_1^2 + t_2^2$, $S = 6 D^2$) while preserving TBM column $1$ ($c_1 = (2,-1,-1)/\sqrt{6}$, the active-triad restriction of `lowdinRay 0`) gives $6 D^2$-cleared rank-1 projectors $\Pi_1, \Pi_2, \Pi_3 \in \mathrm{End}_3(\mathrm{QuadSixI}\;R)$ satisfying $\Pi_1 + \Pi_2 + \Pi_3 = S I_3$, $\Pi_k^\dagger = \Pi_k$, $\mathrm{tr}(\Pi_k) = S$, $\Pi_k^2 = S \Pi_k$, and $\Pi_j \Pi_k = 0$ ($j \ne k$), together with:
   - **Cleared $\mathrm{TM}_1$ Solar–Reactor Sum Rule:** $3(S - (\Pi_3)_{ee})(\Pi_2)_{ee} = (S - 3(\Pi_3)_{ee})(S - (\Pi_3)_{ee})$, encoding $3(1 - s_{13}^2) s_{12}^2 = 1 - 3 s_{13}^2$;
   - **Atmospheric Octant Law:** $(\Pi_3)_{\tau\tau} - (\Pi_3)_{\mu\mu} = 8 \sigma t_1 (1 - t_1^2 - t_2^2)$ (exact maximal $\sin^2\theta_{23} = 1/2$ at $t_1 = 0$, linear octant splitting for $t_1 \ne 0$);
   - **Rephasing-Invariant Jarlskog Projector Trace:** $\mathrm{imSigmaI}((\Pi_2)_{e\mu}(\Pi_3)_{\mu e}) = 4 t_2 (1 - t_1^2 - t_2^2) D^2$ ($J_{\mathrm{CP}} = \frac{\sqrt{6}\,t_2(1 - |z|^2)}{9 D^2}$, reducing at $t_1 = 0$ to $36 J_{\mathrm{CP}}^2 = 2 s_{13}^2 (1 - 3 s_{13}^2)$).
2. **$\mathrm{TM}_1$ vs $\mathrm{TM}_2$ Solar Angle Discriminator (`tm1_vs_tm2_q_step_solar_discriminator`) & `85-dps` Local Patch Evaluation:**
   Over `[IsStrictOrderedRing R]`, under the local patch $q(x)$-step reactor relation $2 s_{13}^2 = h^2$ ($h = q - q^{-1}$, $0 < h^2$, $3 h^2 < 2$), $\mathrm{TM}_1$ strictly lowers the solar weight below $1/3$ whereas $\mathrm{TM}_2$ (`BringA4SeesawPMNS`) strictly raises it above $1/3$:

| Quantity | Zero-Fit Formula at Local Benchmark $q_0$ | `85-dps` Benchmark Value (12 digits shown) | PDG 2024 Empirical Comparison |
|---|---|---|---|
| Local patch step $h_0 = q_0 - q_0^{-1}$ | $q_0 = \mathrm{q\_at}(95)$ (`proton`) | `0.209060298796` ($h_0^2 = 0.043706208533$) | — |
| Reactor weight $\sin^2\theta_{13}(q_0)$ | $\frac{1}{2} h_0^2$ ($\sin\theta_{13} = h_0/\sqrt{2}$) | `0.021853104266` ($\sin\theta_{13} = 0.147828$) | $0.0220 \pm 0.0007$ (`-0.21σ`) |
| **$\mathrm{TM}_1$ solar weight** $\sin^2\theta_{12}^{\mathrm{TM}_1}(q_0)$ | $\frac{2 - 3 h_0^2}{3(2 - h_0^2)}$ (`< 1/3`) | **`0.318439112188`** | $0.307 \pm 0.013$ (**`+0.88σ`**) |
| $\mathrm{TM}_2$ solar weight $\sin^2\theta_{12}^{\mathrm{TM}_2}(q_0)$ | $\frac{2}{3(2 - h_0^2)}$ (`> 1/3`) | `0.340780443906` | $0.307 \pm 0.013$ (`+2.60σ`, wrong direction from $1/3$) |
| Atmospheric weight $\sin^2\theta_{23}^{\mathrm{TM}_1}(t_1 = 0)$ | $\frac{1}{2}$ ($\mu\text{--}\tau$ reflection) | `0.500000000000` (`0.544636` at $t_1/t_2 = h_0$) | $0.546 \pm 0.021$ (`-2.19σ` at $t_1=0$; octant shift linear in $t_1$) |
| Maximal-CP Jarlskog $|J_{\mathrm{CP}}^{\mathrm{TM}_1}(q_0, t_1=0)|$ | $\frac{1}{6}\sqrt{h_0^2(1 - \frac{3}{2} h_0^2)}$ | `0.033681869313` | $|J_{\mathrm{CP}}^{\max}| \approx 0.0334$ |
| $H_3(q_0)$ $2 \times 2$ Hecke perturbation $\sin\theta_{12}^{(2,1)}$ | $\tan(2\theta) = 2 h_0 / [3]_{q_0}$ | `0.068205868805` (vs bare $h_0 = 0.209060$) | $|V_{us}| = 0.2243 \pm 0.0008$ (documents $1/[3]_{q_0}$ suppression of naive $2 \times 2$ off-diagonal perturbation) |

### 2.4 Framed Lepton-Number Dichotomy & Balanced Odd-Torus $[9]_q$ Fission vs $([3]_q, [5]_q, [7]_q)$ Bézout Comaximality (`qou-gen3` §§1,3, `qou-y0mq` Roast (i),(iv))
- **Framed vs Amphichiral Lepton Number (`framed_carrier_lepton_number_dichotomy`):** Proves $2 L(0) = 0$ for every mirror-odd charge $L(-w) = -L(w)$ on unframed amphichiral $0_1$, while framed twist $w$ satisfies $w + (-w) = 0$ on Dirac pairs and $(w + w) + (-2 w) = 0$ against a $\Delta L = -2 w$ Majorana condensate.
- **Odd-Torus Bézout Comaximality vs $[9]_q$ Fission (`balanced_q_odd_torus_fission_and_coprimality`):** Over every `[CommRing R]` with $q \cdot q^{-1} = 1$ and $h = q - q^{-1}$, proves $[3]_q(h^2 + 2) - [5]_q = 1$ and $[7]_q - [3]_q(h^4 + 4 h^2 + 2) = 1$ (exact ring comaximality of the 3-generation torus windings $\{3, 5, 7\}$) versus composite factorization $[9]_q = [3]_q(h^6 + 6 h^4 + 9 h^2 + 3) = [3]_q [3]_{q^3}$ (`10.363517588145 = 3.043706208533 × 3.404900761806` at $q_0$).

---

## 3. Literature Checked

1. **P.-O. Löwdin (1950),** *"On the Non-Orthogonality Problem Connected with the Use of Atomic Wave Functions in the Theory of Molecules and Crystals,"* J. Chem. Phys. **18**, 365–375 — symmetric $G^{-1/2}$ orthonormalization preserving point-group ($S_3 \subset S_4$) equivariance; specialized in Part I to $G = 16 I_3 - 4 J_3$ where square eigenvalues $(4^2, 2^2)$ eliminate radicals over $\mathbb{Z}$.
2. **C. Jarlskog (1985),** *"Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Nonconservation,"* Phys. Rev. Lett. **55**, 1039–1042 — rephasing-invariant 4-projector trace $\mathrm{Im}\,\mathrm{Tr}(E_e \Pi_2 E_\mu \Pi_3)$ formalized over `QuadSixI R` in Part III.
3. **P. F. Harrison, D. H. Perkins & W. G. Scott (2002),** *"Tri-Bimaximal Mixing and the Neutrino Oscillation Data,"* Phys. Lett. B **530**, 167–173 — $S_3$-democratic / tribimaximal baseline $(2,-1,-1)/\sqrt{6}$, $(1,1,1)/\sqrt{3}$, $(0,-1,1)/\sqrt{2}$.
4. **W. Grimus & C. Luhn (2008),** *"A model promoting tri-bimaximal neutrino mixing,"* JHEP **09**, 024; and **C. H. Albright & W. Rodejohann (2009),** *"Comparing Trimaximal Mixing and Its Variants with Deviations from Tri-bimaximal Mixing,"* Eur. Phys. J. C **62**, 599–608 — $\mathrm{TM}_1$ ($3(1 - s_{13}^2) s_{12}^2 = 1 - 3 s_{13}^2$, lowering $s_{12}^2 < 1/3$) versus $\mathrm{TM}_2$ ($3(1 - s_{13}^2) s_{12}^2 = 1$, raising $s_{12}^2 > 1/3$) and $\mu\text{--}\tau$ reflection limit $t_1 = 0$.
5. **W. Fulton & J. Harris (1991),** *Representation Theory: A First Course*, Springer GTM 129, §2.3 — $S_5 \downarrow S_4 \downarrow S_3$ standard representation branching $V_{(4,1)} \to V_{(3,1)} \oplus \mathbf{1}$ and $S_3$ commutant algebra $\mathrm{End}_{S_3}(V_{(2,1)} \oplus \mathbf{1}) \cong R \cdot I_3 \oplus R \cdot J_3$.
6. **H. W. Braden & L. Disney-Hogg (2024),** *"Bring's curve: old and new,"* Eur. J. Math. **10**, 3 — Clebsch hyperplane pencil $\sum_{i=0}^4 z_i = 0$ and $S_5$ automorphism action on $H^0(\mathcal{B}, K_{\mathcal{B}})$.
7. **D. Rolfsen (1976),** *Knots and Links*, Publish or Perish, §8.E Theorem 2 — Seifert–Torres satellite Alexander polynomial factorization underlying the cabled figure-eight vs composite $[9]_q = [3]_q [3]_{q^3}$ structural census.
8. **S. Navas et al. (Particle Data Group, 2024),** *"Review of Particle Physics,"* Phys. Rev. D **110**, 030001 — three-flavour PMNS global fit intervals ($\sin^2\theta_{12} = 0.307 \pm 0.013$, $\sin^2\theta_{13} = 0.0220 \pm 0.0007$, $\sin^2\theta_{23} = 0.546 \pm 0.021$, normal ordering) and NIST CODATA 2022 lepton mass ratios (`m_τ / m_e = 3477.23(23)`, `m_μ / m_e = 206.7682827(46)`).

---

## 4. Honest Scope Boundaries & Remaining Open Premises (`BringPmnsFlavourAndTauClosureSpec`)

1. **Discharged at Stage `T2`:**
   - Division-free $4 = 3 \oplus 1$ split, integer square-root whitening of the tetrahedral $S_3 \subset S_4$ fibre Gram matrix $G = 16 I_3 - 4 J_3$, and the rational Löwdin basis (`dot5 e_a e_b = 36 δ_{ab}`).
   - Cross-sheet $S_4^{(4)}$ vs $S_4^{(3)}$ overlap ($36 I_3 - 9 J_3$) and the $W(A_2) = S_3$ hexagon commutant no-go theorem (`qou-y0mq` Roast (iii)).
   - Full 2-parameter `QuadSixI R` $\mathrm{TM}_1$ rank-1 projectors, atmospheric octant law, rephasing-invariant Jarlskog trace, and the strict $\mathrm{TM}_1 < 1/3 < \mathrm{TM}_2$ solar discriminator resolving $\mathrm{TM}_2$'s upward $+2.60\sigma$ tension down to $+0.88\sigma$ at $s_{13}^2(q_0) = h_0^2/2$ with zero fitted parameters (`selected = "none"`).
   - Mirror-odd unframed $2 L(0) = 0$ vs framed twist conservation and exact Bézout comaximality of $([3]_q, [5]_q, [7]_q)$ vs $[9]_q = [3]_q [3]_{q^3}$ fission.
2. **Kept explicitly open (isolated in `BringPmnsFlavourAndTauClosureSpec`, zero fitting):**
   - First-principles operator derivation of the complex $2\text{--}3$ skew-Cayley phase $t_1 / t_2$ (selecting the atmospheric octant departure from $\mu\text{--}\tau$-symmetric $t_1 = 0$) from weak $T(3,5)$ vs Bring $A_4 \subset S_5$ monodromy.
   - Absolute neutrino mass scale ($\Delta m_{21}^2, \Delta m_{31}^2$) from the Sweedler/seesaw mass operator on framed neutral carriers without ad-hoc loop exponents.
   - First-principles mass-ratio derivation closing $m_\tau / m_e = 3477.23(23)$ from the third-generation cyclic trace ($[3]_{q_0}^2 - 1 = 8.26415\dots$) / satellite companion ($[3]_{q_0^3} = 3.40490\dots$) invariants without exponent fitting.
