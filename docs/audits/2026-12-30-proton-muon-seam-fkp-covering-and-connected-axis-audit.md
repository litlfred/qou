# Proton/Muon/Tau Seam (`F31`/`F33`): FKP Covering Uniqueness, Canonical `12` Tetrahedra, & Connected `H_4(q)` Braid-Axis Obstruction (2026-12-30)

- **Lean 4 Module:** [`QOU.MassTheory.ProtonMuonSeamFKPCoveringAndAxisBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/ProtonMuonSeamFKPCoveringAndAxisBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`, Lean `v4.35.0`, pure `[CommRing R]`, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ`/`ℂ`/`ℚ`, `0 Matrix`, `0 Classical`, `0 by_contra`, `0` global premise instances)
- **Certified Probe:** [`computations/standard_model/proton_muon_seam_fkp_covering_and_axis_probe.py`](../../computations/standard_model/proton_muon_seam_fkp_covering_and_axis_probe.py) (`120-dps flint.arb` + `115-dps mpmath` + exact 24-dim SymPy `H_4(q)` verification)
- **Witness Artifact:** [`computations/standard_model/proton-muon-seam-fkp-covering-and-axis.witness.json`](../../computations/standard_model/proton-muon-seam-fkp-covering-and-axis.witness.json) (`85-dps`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`)
- **Untouched Protected Files:** `intro-named-choices.md`, `scripts/named-choices-baseline.json`, `tools/qou-substrate/python/qou_substrate/constants.py`, `ACCURACY.md`

---

## 1. Executive Verdict on the Two Sharp `F31`/`F33` Questions

### Question (a) — How QOU's Axioms Separate Rule M (`2×`) & `12` Tetrahedra vs Rule T (and What Stays Assumed)

1. **Exact $\mathrm{SL}_2(\mathbb{F}_2)$-Invariant Subgroup Uniqueness of Rule M vs Rule T (Proved in Lean):**
   In the Futer–Kalfagianni–Purcell (2010, §2.3 & Thm 5.2) common-cover diagram for **every** pseudo-Anosov 3-braid word $w \in \{R, L\}^+$, the deck group of the 4-punctured torus $S_{1,4} = (\mathbb{R}^2/\mathbb{Z}^2) \setminus (\frac{1}{2}\mathbb{Z}^2/\mathbb{Z}^2)$ over the pillowcase orbifold $\mathcal{O}$ is $D = \mathbb{F}_2^2 \times \langle -I \rangle$ (order `8`), with $\mathrm{SL}_2(\mathbb{Z}) \twoheadrightarrow \mathrm{SL}_2(\mathbb{F}_2) \cong S_3$ acting linearly on $\mathbb{F}_2^2$ and trivially on $\langle -I \rangle$.
   - `fkp_sl2_invariant_subgroup_classification` proves that $D$ has **exactly four** $\mathrm{SL}_2(\mathbb{F}_2)$-invariant subgroups:
     - `subTriv` $= \{1\}$ (order `1`, 4-punctured torus bundle $P_w$, $4\ell(w)$ tetrahedra),
     - `subRuleM` $= \langle -I \rangle$ (order `2`, 4-punctured sphere / axis complement $M_w$, **Rule M**, $2\ell(w)$ tetrahedra),
     - `subRuleT` $= \mathbb{F}_2^2$ (order `4`, once-punctured torus bundle $T_w$, **Rule T**, $\ell(w)$ tetrahedra),
     - `subFull` $= D$ (order `8`, pillowcase orbifold $\mathcal{O}_w$).
   - `fkp_puncture_separation_and_manifold_uniqueness` proves on the quarter-lattice $(\mathbb{Z}/4\mathbb{Z})^2$ that:
     - BOTH `subRuleM` and `subRuleT` act **freely** on all `12` interior non-puncture points of $S_{1,4}$ (smooth manifold quotients), whereas **every** element of `subFull \ (subRuleM ∪ subRuleT)` fixes an interior non-puncture point (orbifold cone points).
     - On the `4` punctures (`(0,0)` = braid axis, the `3` nonzero points = colour strands $(r,g,b)$), `subRuleM` fixes **all 4 punctures pointwise** (making Rule M the **unique minimal smooth $\mathrm{SL}_2(\mathbb{Z})$-equivariant quotient that preserves the 3 colour strands and the Hopf confining axis** of `borromean-baryon.md`), while `subRuleT` acts **transitively** (collapsing all 4 punctures into **1 colourless puncture**, making Rule T the **unique smooth $\mathrm{SL}_2(\mathbb{Z})$-equivariant colourless quotient** for leptons).
   - Consequently, the FKP covering ratio between the unique colour-resolving and colourless smooth quotients is forced universally for every pseudo-Anosov 3-braid:
     $$\frac{\mathrm{Vol}(M_w)}{\mathrm{Vol}(T_w)} = \frac{\#\mathrm{tet}(M_w)}{\#\mathrm{tet}(T_w)} = \frac{|H_T|}{|H_M|} = \frac{4}{2} = \mathbf{2}.$$

2. **Exact Pure-Braid Period `3`, Canonical `12` Tetrahedra of $M_{V^3}$, & Universal Lepton Connector Oddness (`F33`):**
   - `rl_mod2_exact_order_three` proves that in $\mathrm{SL}_2(\mathbb{F}_2) \cong S_3$, the letter $V = \sigma_0 \sigma_1^{-1} \mapsto RL$ has **exact order `3`** ($V_2 \neq I, V_2^2 \neq I, V_2^3 = I$). Thus $V^3 = (RL)^3$ is the unique minimal positive pure-braid power of $V$ (fixing all 3 colour strands individually so $M_{V^3}$ has **4 distinct cusps**), forcing the canonical Guéritaud tetrahedron count:
     $$\#\mathrm{tet}(M_{V^3}) = \underbrace{2}_{|H_T|/|H_M|} \times \underbrace{2}_{\ell(RL)} \times \underbrace{3}_{\mathrm{ord}_{\mathrm{SL}_2(\mathbb{F}_2)}(RL)} = \mathbf{12},$$
     where every ideal tetrahedron spans all 4 distinct cusps $\{p_1, p_2, p_3, \infty\}$, whereas every tetrahedron of $T_w$ ($2$ for muon $4_1 = T_{RL}$, $4$ for tau $m023 = T_{R^3 L}$) has all 4 vertices collapsed to a single cusp.
   - `lepton_connector_mod2_always_three_cycle` proves that for **every** lepton generation $g \ge 2$, the connector monodromy $R^{2g-3} L$ reduces mod `2` to $V_2 \neq I$ (never a pure 3-braid), while its Rule-T volume satisfies Guéritaud–Futer's universal ceiling $m_x / m_\mu < v_8 / v_3 = 3.609924\ldots \ll 16.8170 \approx m_\tau / m_\mu$.

3. **Honest Boundary on `-12 m_e` (`fake_retirements = 0`):**
   By `ProtonConstantNoGo` (`offset_eq_zero_of_rule`), no homogeneous function of the Bloch regulator $\iota$ can generate a nonzero constant `-c m_e`. QOU's colour-vs-colourless distinction sharpens the open `F31` counterterm to a single zero-volume axiom — *each 4-distinct-cusp Rule-M canonical tetrahedron contributes `-m_e`, while each 1-cusp Rule-T tetrahedron contributes `0`* — isolated honestly in zero-instance `RuleMFourCuspVacuumPremise` (matching Kuperberg's $a \cdot \theta_{A_2}(1) = 2 \cdot (-6) = -12$).

---

### Question (b) — Connected 4-Strand $H_4(q)$ Braid-Axis Invariant vs Disconnected Type-B & the `+211.206 ppb` Muon Gap

To test whether a **connected** braid/geometric invariant on the 12-tetrahedron canonical triangulation $M_{V^3}$ closes the `+211.206 ppb` (`+9.70σ` MeV / `+9.49σ` ratio) muon tension, we replace Type-B's disconnected boundary twist $D_1 = \sigma_0^2$ (whose connected Markov covariance vanishes identically, $\kappa_M(V^3, D_1) \equiv 0$) by the **true 4-strand braid axis**
$$L_{\mathrm{axis}} := \sigma_0 \sigma_1 \sigma_2^2 \sigma_1 \sigma_0 \in P_4 \subset B_4,$$
whose closure with $V^3 = (\sigma_1 \sigma_2^{-1})^3$ is the exact 4-component link `L12n2208` $= \widehat{V^3} \cup A$ with complement $M_{V^3}$ (`12` canonical regular ideal tetrahedra).

1. **Exact Connected $H_4(q)$ Algebra (Verified in 24-dim SymPy & Proved in Lean over `[CommRing R]`):**
   - $[V^3, L_{\mathrm{axis}}] = 0$ identically in $H_4(q)$ (central over $H_3(q)$).
   - At canonical Markov weight $z = q^3 / (q^2 + 1)$, with $h = q - q^{-1}$, $[2]_q = q + q^{-1}$, $[3]_q = q^2 + 1 + q^{-2}$, $c_2 = q^2 + q^{-2} = [2]_q^2 - 2$:
     $$\mathrm{tr}_M(L_{\mathrm{axis}}^{\pm 1}) = q^{\pm 3}\left(\frac{c_2}{[2]_q}\right)^3, \qquad \kappa_M(V^3, L_{\mathrm{axis}}^{\pm 1}) := \mathrm{tr}_M(V^3 L_{\mathrm{axis}}^{\pm 1}) - \mathrm{tr}_M(V^3)\mathrm{tr}_M(L_{\mathrm{axis}}^{\pm 1}) = q^{\pm 3}\,\frac{h^6\,[3]_q^2\,c_2}{[2]_q^5}.$$
   - Dividing by $\mathrm{tr}_M(L_{\mathrm{axis}}^{\pm 1})$ yields a **chirality-invariant, bar-even perfect square**:
     $$\Delta_{\mathrm{axis}}(V^3; q) := \frac{\mathrm{tr}_M(V^3 L_{\mathrm{axis}}^{\pm 1})}{\mathrm{tr}_M(L_{\mathrm{axis}}^{\pm 1})} - \mathrm{tr}_M(V^3) = \left(\frac{h^3\,[3]_q}{[2]_q\,c_2}\right)^2 = h^4\,\Delta_{\mathrm{axis}}(V; q),$$
     whose exact $h^4$ cube scaling is proved constructively in the 2-dimensional $(2,1)$ Hecke representation (`burau_two_one_borromean_cube_h4_scaling`: $\mathrm{tr}_{(2,1)}(V^3) - 2 = h^4(\mathrm{tr}_{(2,1)}(V) - 2) = -h^4[3]_q$).
   - Constructive ordered-ring bound (`connected_axis_positivity_and_window_lower_bound`): $\Delta_{\mathrm{axis}}(V^3; q) > 1.6 \times 10^{-5}$ uniformly for all $q \in (11/10, 12/10)$ (`4.579503 × 10⁻⁵` at $q_0$), and $0 < \kappa_M(V^3, L_{\mathrm{axis}}^{-1}) < \kappa_M(V^3, L_{\mathrm{axis}})$ for all $q > 1$.

2. **85-dps 6-Arm Muon & Form-C $\alpha^{-1}$ Triangulation Table (Dual `120-dps flint.arb` + `115-dps mpmath`):**

| Pin / Model Arm (Zero Fit) | $\delta q / q_0$ (ppb) | $m_\mu/m_e$ Rel. Err (ppb) | $m_\mu/m_e$ Pull | Form-C $\alpha^{-1}$ Rel. Err (ppb) | Form-C $\alpha^{-1}$ Pull |
|---|---:|---:|---:|---:|---:|
| **Bare proton (`c = 12`)** | `0` | `+211.206` | `+9.49σ` (`+9.70σ` MeV) | **`-0.0241`** | **`-0.157σ`** |
| **Exact muon pin (`q_μ`)** | `+11.614` | `0.000` | `0.00σ` | **`+79.339`** | **`+517.7σ`** |
| **Type-B disconnected (`12 - δk_B`)** | `+11.668` | `-0.984` | `-0.044σ` (`-0.047σ` MeV) | **`+79.709`** | **`+520.1σ`** |
| **Connected `12 · Δ_axis(V³)`** | `+14.254` | `-48.007` | `-2.16σ` | **`+97.378`** | **`+635.4σ`** |
| **Connected `12 · κ_M(V³, L_axis⁻¹)`** | `+10.941` | `+12.231` | `+0.55σ` | **`+74.743`** | **`+487.7σ`** |
| **Connected `F_Bor(V³ | L_axis)`** | `+2,198.7` | `-39,771.6` | `-1,787.7σ` | **`+15,024.7`** | **`+98,044.2σ`** |

**Conclusion on Question (b):**
- **No connected (or disconnected) proton-side shift on the 12-tetrahedron triangulation $M_{V^3}$ closes the `+211.206 ppb` muon gap cleanly.** Replacing $\mathrm{tr}_M(V^3)$ by the canonical axis-conditioned trace $\mathrm{tr}_M(V^3 \mid L_{\mathrm{axis}})$ overshoots by `188×` (`-39,772 ppb`), and ANY proton-side offset shift $\delta k \sim 4.5 \times 10^{-4}$ (whether disconnected Type-B, connected `12·Δ_axis(V³)`, or connected `12·κ_M(V³, L_axis⁻¹)`) shifts $q_0 \to q_\mu$ by `+11` to `+14 ppb` and **breaks Form-C $\alpha^{-1}$ from `-0.157σ` to `+488σ`–`+635σ`**.
- Meanwhile, all extensive geometric invariants on $M_{V^3}$ vs $4_1$ obey exact rational covering ratios (`2` over $T_{V^3}$, `6` over $4_1$) with zero $O(10^{-7})$ defect.
- Holding Form-C $\alpha^{-1}$ intact at `-0.157σ` (`c = 12` exact), the `+211.206 ppb` tension stays strictly on the **muon-side readout** — where the non-perturbative $4_1$ smooth saddle envelope $E(\ln q_0) = (2/3^{1/4}) e^{-\pi^2/(6\ln q_0)} = 216.315 \text{ ppb}$ (`+2.42%` of gap; microscopic sign/Stokes multiplier open) is the sole surviving zero-fit scale — unless Form-C's underived terms (`2026-12-28-muon-five-leads.md` §3) or bound-state muonium hyperfine theory shift.

---

## 2. Status Check of Related Open PRs (`#21421` & `#21499`)

Checked via `gh pr view` on 2026-12-30 against `main` @ `1416b836a58` (post-`#21664` five-paper `meqou-*` move):
- **PR `#21421`** (*Muon gap: five leads tested, and no map joins the muon and tau words*, branch `claude/muon-five-leads`): `OPEN`, Ready (non-draft), **`mergeStateStatus: DIRTY` / `CONFLICTING`** — needs rebase onto `main` (`#21664`).
- **PR `#21499`** (*exterior cube of the slot module vanishes at $\lambda = -1$, every depth, generic $q$*, branch `claude/verma-cube-lambda-minus-one-proof`, stacks on `#20405`): `OPEN`, Ready (non-draft), **`mergeStateStatus: DIRTY` / `CONFLICTING`** — needs `#20405` + rebase onto `main` (`#21664`, updating `folio/quantum-observable-universe/mass-archimedean-realisation/...` paths to `folio/meqou-standard-model/mass-archimedean-realisation/...`).
