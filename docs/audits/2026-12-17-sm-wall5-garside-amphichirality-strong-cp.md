# Tier-1 Standard Model Wall 5 Audit — `B_3` Garside-Conjugation Amphichirality of $(\sigma_0 \sigma_1^{-1})^k$ & Tree-Level Strong-CP Vanishing ($\theta_{\mathrm{QCD}}^{\mathrm{tree}} = 0$)

- **Tracking Issue:** `#15319` (extends `#15273` `Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.lean`)
- **Date:** `2026-12-17`
- **Anti-Fit & Local-Patch Discipline (`NO FITTING, EXCEPT CAL-1/2/3`):** `fitted_parameters = 0`, `selected = "none"`. Across the framework, the quantum parameter $q(x) > 1$ varies locally across spacetime patches; $q_0 = \text{q\_at}(95) \approx 1.10997858046890297546$ (`q0Anchor = "proton"`) is evaluated strictly as our local ambient patch benchmark.
- **Deliverables (`4` net-new files, `0` edits to existing tracked files):**
  1. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/GarsideAmphichiralityAndTreeLevelStrongCpVanishing.lean` (Stage-`T2` over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorryAx`, `0` custom axioms, `0 Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`, `0 Classical`, `0 noncomputable`, `0 [Field]`, `0 ℝ/ℂ`).
  2. `computations/eightfold_way/sm_wall5_garside_amphichirality_strong_cp_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`).
  3. `computations/eightfold_way/sm-wall5-garside-amphichirality-strong-cp.witness.json` (2-commit stamped, `stale = False`).
  4. `docs/audits/2026-12-17-sm-wall5-garside-amphichirality-strong-cp.md` (this audit report).

---

## 1. Executive Summary & Algebraic Resolution of Wall 5 (Route 5A)

In `#15273` (`Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.lean`), evaluating a *single chiral* `2`-strand torus braid $T(2, 9) = \sigma_0^9$ gave writhe $w = +9 \ne 0$ and strictly bar-asymmetric framing $q^{-9} < 1 < q^9$ under the CP / bar involution $q \leftrightarrow q^{-1}$, leaving `ColorSectorCPEvenPremise` completely open.

Here we analyse the framework's `3`-strand zero-writhe gluon-unit carrier $g = \sigma_0 \sigma_1^{-1} \in B_3$ ($w(g) = +1 - 1 = 0$, whose cube $g^3 = (\sigma_0 \sigma_1^{-1})^3$ is the `6`-crossing Borromean baryon core) and prove unconditionally over every `[CommRing R]` that **every integer power $g^k = (\sigma_0 \sigma_1^{-1})^k$ ($k \in \mathbb{Z}$) is amphichiral by explicit inner conjugation in the Artin braid group $B_3$**:

1. **Exact $B_3$ Garside + Cyclic Conjugacy for All $k \in \mathbb{Z}$:**
   Under homomorphic CP / mirror reversal ($\mathrm{mirror}(\sigma_i^{\pm 1}) = \sigma_i^{\mp 1}$), $g = \sigma_0 \sigma_1^{-1} \mapsto \bar{g} = \sigma_0^{-1} \sigma_1$.
   - Conjugating $\bar{g}$ by $\sigma_0$ gives $\sigma_0 (\sigma_0^{-1} \sigma_1) \sigma_0^{-1} = \sigma_1 \sigma_0^{-1}$;
   - Conjugating $\sigma_1 \sigma_0^{-1}$ by the `3`-strand Garside fundamental half-twist $\Delta_3 = \sigma_0 \sigma_1 \sigma_0$ (using the braid intertwining identities $\Delta_3 \sigma_1 = \sigma_0 \Delta_3$ and $\Delta_3 \sigma_0^{-1} = \sigma_1^{-1} \Delta_3$) gives
     $$\Delta_3 (\sigma_1 \sigma_0^{-1}) \Delta_3^{-1} = \sigma_0 \Delta_3 \sigma_0^{-1} \Delta_3^{-1} = \sigma_0 \sigma_1^{-1} \Delta_3 \Delta_3^{-1} = \sigma_0 \sigma_1^{-1} = g.$$
   Therefore, with $W = \Delta_3 \sigma_0 = \sigma_0 \sigma_1 \sigma_0^2 \in B_3$ ($W^{-1} = \sigma_0^{-1} \Delta_3^{-1}$),
   $$W \, \mathrm{mirror}(g^k) \, W^{-1} = g^k \qquad \forall k \in \mathbb{Z}$$
   literally in the infinite `3`-strand Artin braid group $B_3$ (`braid3Eq_amphichiral_gluonWordZPow`) and in every `[Monoid A]` presentation (`ArtinBraid3Presentation.amphichiralConjW_mirrorHom_and_anti_zpow`), while $\Delta_3$ itself conjugates the order-reversing adjoint mirror $\mathrm{mirror}_{\mathrm{anti}}(g^k) = (\sigma_1 \sigma_0^{-1})^k$ to $g^k$ for all $k \in \mathbb{Z}$.

2. **Universal Level-$N$ ($N \in \mathbb{N}$) Schur–Weyl / Ocneanu Markov Bar-Equivariance & $\theta_{\mathrm{QCD}}^{\mathrm{tree}} = 0$:**
   Although the level-$N$ Schur–Weyl Markov parameter $z_N(q) = q^N / [N]_q$ is not itself symmetric under $q \leftrightarrow q^{-1}$, its bar difference equals the Hecke skein step for **every** $N \ge 1$:
   $$z_N(q) - z_N(q^{-1}) = \frac{q^N - q^{-N}}{[N]_q} = q - q^{-1}.$$
   Consequently, in the explicit `6`-dimensional free $R$-algebra `H3Elem R` (`{1, T_0, T_1, T_0 T_1, T_1 T_0, T_0 T_1 T_0}`), the $[N]_q^2$-cleared Ocneanu Markov trace satisfies exact bar-equivariance under the $R$-algebra mirror isomorphism $\Phi_{q - q^{-1}} : H_3(R, q^{-1}) \xrightarrow{\sim} H_3(R, q)$ (`ocneanuTraceCleared_mirrorIso`) together with cyclic conjugation invariance (`ocneanuTraceCleared_conj`). Combining both with $W$-amphichirality yields (`ocneanuTraceLevelNCleared_gluonZPow_bar_even`, `level2_and_level3_gluonZPow_bar_odd_zero`):
   $$\mathrm{tr}_M^{(N),\mathrm{cleared}}\!\big(q, q^{-1}; g(q)^k\big) - \mathrm{tr}_M^{(N),\mathrm{cleared}}\!\big(q^{-1}, q; g(q^{-1})^k\big) = 0 \qquad \forall N \in \mathbb{N},\; \forall k \in \mathbb{Z}.$$
   In addition, we prove the exact cubic annihilator $(g - 1)(g^2 - (1 - q^2 - q^{-2}) g + 1) = 0$ in `H3Elem R` and establish by `3`-step Chebyshev induction (`level2_and_level3_gluonZPow_chebyshev_closed_form`) the manifestly $(q, q^{-1})$-symmetric closed forms for all $k \in \mathbb{Z}$:
   $$[2]_q^2 \, \mathrm{tr}_M^{(2)}(g^k) = (q^2 + q^{-2}) + c_{|k|}(1 - q^2 - q^{-2}),$$
   $$[3]_q^3 \, \mathrm{tr}_M^{(3)}(g^k) = (q^2 + q^{-2})[5]_q + [2]_q [4]_q \, c_{|k|}(1 - q^2 - q^{-2}) + 1,$$
   where $c_0(u) = 2$, $c_1(u) = u$, $c_{n+2}(u) = u c_{n+1}(u) - c_n(u)$, recovering `#15273`'s `level3_ocneanu_z3_and_borromean_trace_exact` at $k = 3$.

3. **Chiral $T(2, 9)$ Dichotomy vs Balanced Singlet Cancellation & Premise Narrowing:**
   Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with $1 < q$ (`single_chiral_t29_bar_odd_positive_vs_balanced_singlet_zero`):
   - A single uncompensated chiral `2`-strand torus braid $T(2, 9) = T_0^9$ has **strictly positive** bar-odd Markov asymmetry at both level `2` and level `3`:
     $$[2]_q^2 \Delta_{\mathrm{bar}} \mathrm{tr}_M^{(2)}(T_0^9) = (q^{11} - q^{-11}) + 2(q^9 - q^{-9}) + (q^7 - q^{-7}) > 0,$$
     $$[3]_q^2 \Delta_{\mathrm{bar}} \mathrm{tr}_M^{(3)}(T_0^9) = (q^{13} - q^{-13}) + 2(q^{11} - q^{-11}) + 3(q^9 - q^{-9}) + 2(q^7 - q^{-7}) + (q^5 - q^{-5}) > 0.$$
   - By contrast, the balanced chiral/anti-chiral singlet combination $T_0^9 \oplus \mathrm{mirror}(T_0^9)$ and every `3 × 3` balanced colour-singlet flux-tube configuration cancel the bar-odd Markov asymmetry and writhe framing identically to `0` at every level $N \in \mathbb{N}$.
   - Thus tree-level strong-CP vanishing ($\theta_{\mathrm{QCD}}^{\mathrm{tree}} = 0$) reduces solely to the narrowed zero-instance subspace premise `AmphichiralGluonSingletVacuumPremise R` (`selected = "none"`), while the radiative electroweak quark-mass determinant phase $\arg \det M_q$ (whose Standard Model CKM radiative loop floor is $|\Delta\theta_{\mathrm{EW}}| \sim 10^{-16} \ll 1.8 \times 10^{-10}$ once $\theta_{\mathrm{QCD}}^{\mathrm{tree}} = 0$) remains cleanly isolated in `ElectroweakLoopThetaBarResidualPremise R` (`selected = "none"`).

---

## 2. Stage-`T2` Lean Theorem & 85-dps Witness Verification Map

| Theorem / Witness Assertion | Carrier / Ring Constraints | Verified Result (`95` work dps / `85` out dps at proton benchmark $q_0$) |
| --- | --- | --- |
| `ArtinBraid3Presentation.amphichiralConjW_mirrorHom_and_anti_zpow` | `[Monoid A]` (`0` axioms) | $W \cdot \mathrm{mirror}(g^k) \cdot W^{-1} = g^k$ and $\Delta_3 \cdot \mathrm{mirror}_{\mathrm{anti}}(g^k) \cdot \Delta_3^{-1} = g^k$ for all $k \in \mathbb{Z}$; max `H_3(q_0)` operator norm residual across $k \in [-6, +6]$ is `< 10^{-80}`. |
| `braid3Eq_amphichiral_gluonWordZPow` | Inductive `Braid3Eq` on `List Int` (`0` axioms) | Literal free Artin braid group $B_3$ word equivalence `[1,2,1,1] ++ mirror(g^k) ++ [-1,-1,-2,-1] ≡ g^k` for all $k \in \mathbb{Z}$. |
| `bar_equivariant_trace_gluonZPow_cp_even` | `[CommRing R]`, `bar : R →+* R` | $\overline{\tau(g^k)} = \tau(g^k)$ and $\tau(g^k) - \overline{\tau(g^k)} = 0$ for every conjugation-invariant Kazhdan–Lusztig bar-equivariant trace $\tau$. |
| `ocneanuTraceLevelNCleared_gluonZPow_bar_even` & `level2_and_level3_gluonZPow_bar_odd_zero` | `[CommRing R]`, `q * qi = 1` | Cleared bar-odd trace vanishes identically for all $N \in \mathbb{N}$ and $k \in \mathbb{Z}$; max numerical bar-odd residual across $N \in \{2, 3, 4\}$, $k \in [-6, +6]$ is `< 10^{-80}`. |
| `level2_and_level3_gluonZPow_chebyshev_closed_form` | `[CommRing R]`, `q * qi = 1` | Exact $(q, q^{-1})$-symmetric Chebyshev closed forms for level `2` (`z_D`) and level `3` (`z_3`); max Chebyshev discrepancy `< 10^{-80}`. |
| `single_chiral_t29_bar_odd_positive_vs_balanced_singlet_zero` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `1 < q` | Single chiral $T(2,9) = T_0^9$ has strictly positive bar-odd trace ($\Delta_{\mathrm{bar}}\mathrm{tr}_M^{(2)} > 1$, $\Delta_{\mathrm{bar}}\mathrm{tr}_M^{(3)} > 1$ at $q_0$), whereas $T_0^9 + \mathrm{mirror}(T_0^9)$ cancels to `< 10^{-80}`. |

---

## 3. Literature Checked

1. **F. A. Garside (1969),** *"The braid group and other groups,"* Quart. J. Math. Oxford Ser. (2) **20**, 235–254 — fundamental half-twist $\Delta_n$ in the Artin braid group $B_n$ and generator-flip conjugation $\Delta_3 \sigma_1 = \sigma_0 \Delta_3$, $\Delta_3 \sigma_0 = \sigma_1 \Delta_3$.
2. **D. Kazhdan & G. Lusztig (1979),** *"Representations of Coxeter groups and Hecke algebras,"* Invent. Math. **53**, 165–184 (§1.1) — semilinear bar involution $\overline{T_i} = T_i^{-1}$, $\bar{q} = q^{-1}$ on Iwahori–Hecke algebras $H_n(q)$.
3. **V. F. R. Jones (1987),** *"Hecke algebra representations of braid groups and link polynomials,"* Ann. of Math. (2) **126**, 335–388 (reporting A. Ocneanu's Markov trace theorem) — uniqueness and Schur–Weyl level-$N$ parameter $z_N(q) = q^N / [N]_q$ on $H_n(q)$, whose bar-step identity $z_N(q) - z_N(q^{-1}) = q - q^{-1}$ guarantees exact bar-equivariance of every level-$N$ Ocneanu Markov trace.
4. **J. Ellis & M. K. Gaillard (1979),** *"Strong and weak CP violation,"* Nucl. Phys. B **150**, 141–162, and **I. B. Khriplovich & M. E. Pospelov (1991),** *"CP odd interaction of light quarks and the neutron electric dipole moment,"* Sov. J. Nucl. Phys. **53**, 638–641 — once tree-level $\theta_{\mathrm{QCD}}^{\mathrm{tree}} = 0$ is enforced by symmetry, Standard Model CKM electroweak radiative corrections induce only $|\Delta\theta_{\mathrm{EW}}| \sim 10^{-16}$ (divergent renormalization entering only at seven loops, finite contributions at three/four loops).
5. **C. Abel et al. (nEDM Collaboration, 2020),** *"Measurement of the permanent electric dipole moment of the neutron,"* Phys. Rev. Lett. **124**, 081803 — current experimental neutron electric dipole moment bound $|d_n| < 1.8 \times 10^{-26}\,e\cdot\mathrm{cm}$ (90% C.L.), corresponding to $|\bar{\theta}_{\mathrm{QCD}}| < 1.8 \times 10^{-10}$.

---

## 4. Framed Owner Decision (`AGENTS.md` Six-Part Decision Frame)

**Decision required:** Now that $W = \Delta_3 \sigma_0 \in B_3$ is proved at Stage `T2` over `[CommRing R]` to conjugate the CP mirror of every integer power $g^k = (\sigma_0 \sigma_1^{-1})^k$ of the `3`-strand gluon unit back to $g^k$ — forcing the bar-odd CP-violating part of every level-$N$ Ocneanu Markov trace on $g^k$ to vanish identically ($\theta_{\mathrm{QCD}}^{\mathrm{tree}} = 0$ on the gluon-unit / Borromean subalgebra) — how should the paper's Standard Model strong-CP block (`folio/quantum-observable-universe/appendix-standard-model/`, companion to `#15273`) record the remaining strong-CP scope?

### Option 1 — Keep `AmphichiralGluonSingletVacuumPremise` and `ElectroweakLoopThetaBarResidualPremise` uninstantiated as explicit zero-instance premise classes (`selected = "none"`, Default / Recommended)
- **What it means:** Land the unconditional `[CommRing R]` theorems (`W`-amphichirality of $g^k$ for all $k \in \mathbb{Z}$ and exact level-$N$ Markov bar-odd vanishing) in the `QOU/EightfoldWay/` Lean library and witness suite while keeping both zero-instance premise classes (`AmphichiralGluonSingletVacuumPremise`, `ElectroweakLoopThetaBarResidualPremise`) uninstantiated until the physical colour-singlet vacuum projection and the CKM Yukawa mass-matrix phase $\arg \det M_q$ are both derived from first principles.
- **What it costs:** Zero additional edits (`0` `.md`/`.ts` paper block changes, `0` re-attestations); already complete in this Draft PR.
- **What it risks:** Paper prose in `appendix-standard-model` continues to treat strong-CP closure as an explicit conditional frontier rather than claiming full $\bar{\theta}_{\mathrm{QCD}} = 0$ closure ahead of the Yukawa determinant phase proof; `0` risk of premise laundering.
- **What it commits to:** Preserves strict anti-laundering separation between tree-level colour-braid parity ($\theta_{\mathrm{QCD}}^{\mathrm{tree}} = 0$ on $W$-amphichiral gluon powers) and the electroweak quark-mass determinant phase $\arg \det M_q$.

### Option 2 — Update `appendix-standard-model` prose in a dedicated paper-wiring PR to claim tree-level colour-sector $\theta_{\mathrm{QCD}}^{\mathrm{tree}} = 0$ via $W$-amphichirality while keeping $\arg \det M_q$ open
- **What it means:** Wire `GarsideAmphichiralityAndTreeLevelStrongCpVanishing.lean` and its 85-dps witness into the `appendix-standard-model` strong-CP content block so readers see that tree-level colour-braid framing parity is algebraically discharged on the $(\sigma_0 \sigma_1^{-1})^k$ subalgebra, leaving only the electroweak Yukawa phase $\arg \det M_q$.
- **What it costs:** `1` content-triple update (`.md` + `.ts` + `.lean` attestation refresh) in a follow-up paper-wiring PR (~20 minutes, zero long compute).
- **What it risks:** Requires careful wording so reviewers do not conflate tree-level gluon-subalgebra amphichirality ($\theta_{\mathrm{QCD}}^{\mathrm{tree}} = 0$) with full $\bar{\theta}_{\mathrm{QCD}} = \theta_{\mathrm{QCD}}^{\mathrm{tree}} + \arg \det M_q$ vanishing before Wall 7 (Yukawa matrix structure) closes $\arg \det M_q$.
- **What it commits to:** Commits the physical QCD vacuum topological sector in the model to the $W$-amphichiral `3`-strand gluon-unit / balanced-singlet subspace rather than uncompensated chiral `2`-strand $T(2, 9)$ tubes.

### Option 3 — Couple Route 5A directly to a Wall-7 Yukawa determinant reality theorem ($\arg \det M_q = 0$ at tree level) before touching paper prose
- **What it means:** Hold paper-prose updates until Wall 7 proves whether the model's tree-level quark Yukawa matrix $M_q$ has real positive determinant ($\arg \det M_q = 0$ at tree level, as in Nelson–Barr / bar-Hermitian Hecke overlap textures), which together with Route 5A would discharge full tree-level $\bar{\theta}_{\mathrm{QCD}}^{\mathrm{tree}} = 0$.
- **What it costs:** One follow-up Stage-`T2` Lean + 85-dps probe tranche joining Wall 5 (`GarsideAmphichiralityAndTreeLevelStrongCpVanishing.lean`) with Wall 7 (`BringThreeGenAndPmnsOverlapBridge.lean` / Yukawa dipole overlap modules).
- **What it risks:** If the model's CKM CP-violating phase enters $M_q$ with a non-zero tree-level determinant argument, that probe will refute $\arg \det M_q = 0$ — an informative zero-fit test rather than a defect.
- **What it commits to:** Treating $\bar{\theta}_{\mathrm{QCD}}$ honestly as a joint colour-topology + flavour-Yukawa invariant.

- **Default (if owner says nothing):** **Option 1** stays in effect — the `4` net-new Stage-`T2` Lean / witness / audit files stand ready in this Draft PR with `selected = "none"` and zero paper `.md`/`.ts` files are altered.
- **Blast radius:** Zero existing Lean modules, witnesses, or content blocks read or depend on these `4` net-new files yet; downstream consumers once wired are `Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.lean` (`#15273`) and the `ACCURACY.md` / `appendix-standard-model` strong-CP scorecard row.
- **Recommendation (agent judgement):** **Option 1 now, followed by Option 3** once Wall 7's Yukawa overlap matrix lands — this banks the exact `[CommRing R]` $B_3$ Garside amphichirality theorem immediately with zero premise laundering and sets up a decisive zero-fit test of $\arg \det M_q$.
