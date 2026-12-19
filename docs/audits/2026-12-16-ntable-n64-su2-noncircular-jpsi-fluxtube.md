# Wave-7 Derivation-Gap Drain Audit: Retained-Spacing Long-Wavelength Jet (`N64`/`N65`), Non-Circular `SU(2)` `RankOneGaugeData`, and Single-Braid Meson Flux-Tube Hyperfine Splitting

- **Date:** 2026-12-16
- **Tracking Issue:** `#15222`
- **Beans Addressed:** `qou-nr64` (`N64` and dependent `N65`), `qou-0tiw` (non-circular `SU(2)` `RankOneGaugeData`), `qou-qpj9` (parameter-free meson flux-tube threading and single-braid $\eta_c / J/\psi$ spin-projector hyperfine splitting)
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/LongWavelengthEffectiveActionSu2AndFluxTube.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `stage = 2`, `t4_hits = 0`, `t3_hits = 0`, `0 sorryAx`, `0` custom axioms, `0` array/grid or linear-space imports, `0 Classical`, `0 [Field]`, `0` real/complex analytical imports, `0` empirical literals)
- **95/85-dps Exact Probe & Witness:**
  - `computations/standard_model/ntable_n64_su2_jpsi_fluxtube_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
  - `computations/standard_model/ntable-n64-su2-jpsi-fluxtube.witness.json`

---

## 1. Executive Summary & Algebraic Results

Note on substrate variation: $q(x) > 1$ is a **locally varying substrate deformation field** across cosmic patches (increasing in gravitational cusps $q(x) > q_0$ and approaching $1^+$ near horizon/conformal boundaries); $q_0 = 1.109978582751380807591669\ldots$ is solely our local solar/galactic ambient patch benchmark (`q0Anchor = "proton"`).

### 1.1 `qou-nr64` — Retained-Spacing (`a > 0`, No `a → 0` Limit) Long-Wavelength Effective Action (`N64`) and Derived `N65` Correlation Decay

1. **Retained-Spacing Jet & Symanzik Fourth-Difference Isolation (`n64_lattice_jet_fourth_diff_and_symanzik_separation`):**
   At finite discrete lattice spacing $a > 0$ (never sent to $0$), for any mode phase $z \cdot z^{-1} = 1$, the second-difference symbol $\Delta_2(z, z^{-1}) = 2 - (z + z^{-1})$, double-step symbol $\Delta_2(z^2, z^{-2}) = 2 - (z^2 + z^{-2})$, fourth-difference symbol $\Delta_4(z, z^{-1}) = 6 - 4(z + z^{-1}) + (z^2 + z^{-2})$, and $12\times$-cleared Symanzik-improved symbol $\Sigma_{12}(z, z^{-1}) = 16\,\Delta_2(z, z^{-1}) - \Delta_2(z^2, z^{-2})$ satisfy over every `[CommRing R]`:
   $$\Delta_4(z, z^{-1}) = \bigl(\Delta_2(z, z^{-1})\bigr)^2 = 4\,\Delta_2(z, z^{-1}) - \Delta_2(z^2, z^{-2}), \qquad 12\,\Delta_2(z, z^{-1}) = \Sigma_{12}(z, z^{-1}) - \bigl(\Delta_2(z, z^{-1})\bigr)^2.$$
   Expanding at $z = e^{i a k}$ confirms that $\Delta_2 = (a k)^2 - \tfrac{1}{12}(a k)^4 + O((a k)^6)$ while $\tfrac{1}{12}\Sigma_{12} = (a k)^2 - \tfrac{1}{90}(a k)^6 + O((a k)^8)$, algebraically isolating the $-\tfrac{1}{12}(a k)^4$ lattice artefact without taking an $a \to 0$ continuum limit.
2. **Hypercubic `P-iso` Reflection Isotropy (`p_iso_axis_reflection_kills_s4_cross_anisotropy`, `n64_four_dim_retained_spacing_jet_decomposition`):**
   Every $S_4$-axis-permutation-invariant quadratic momentum form $Q(k) = A \sum_{\mu=0}^3 k_\mu^2 + B (\sum_{\mu=0}^3 k_\mu)^2$ satisfies $Q(1, 1, 0, 0) - Q(1, -1, 0, 0) = 4 B$, so per-axis reflection invariance (`P-iso`, hypercubic group $B_4 = (\mathbb{Z}/2\mathbb{Z})^4 \rtimes S_4$) forces $B = 0$ over `[IsStrictOrderedRing R]`, pushing rotational anisotropy strictly to the isolated quartic remainder $\frac{1}{12}\sum_{\mu=0}^3 \Delta_2(z_\mu, z_\mu^{-1})^2 = O(a^2 \sum_\mu k_\mu^4)$.
3. **`N65` Derived Correlation-Length Reading & Local Patch Monotonicity (`n65_imaginary_momentum_pressure_identity`, `n65_correlation_decay_ratio_patch_monotonicity`, `n65_derived_from_n64_premise`):**
   Evaluating $-\Delta_2(z, z^{-1})$ at imaginary-momentum evanescent decay $z = q(x)$ gives $-\Delta_2(q(x), q(x)^{-1}) = P_{\mathrm{press}}(q(x)) = q(x)\,\hbar_{q(x)}^2$ with $\hbar_{q(x)} = 1 - q(x)^{-1}$. Across locally varying cosmic patches $1 < q_1 < q_2$, the discrete correlation-decay scale $\xi_{\mathrm{disc}}(q(x)) = 1/\hbar_{q(x)} = q(x)/(q(x)-1)$ (in retained lattice units $a > 0$) satisfies $1 < \xi_2 < \xi_1$ while $0 < P_{\mathrm{press}}(q_1) < P_{\mathrm{press}}(q_2)$. At our local ambient patch benchmark $q_0$:
   - $\xi_{\mathrm{disc}}(q_0)/a = 10.092679456150245391103970\ldots$,
   - $\xi_{\mathrm{log}}(q_0)/a = 1/\ln q_0 = 9.583985973431364818325232\ldots$,
   - Infrared quartic lattice-artefact fraction at $k \sim 1/\xi_{\mathrm{log}}(q_0)$: $(\ln q_0)^2 / 12 = 9.072488263996826700228\ldots \times 10^{-4}$ (vs $P_{\mathrm{press}}(q_0)/12 = 9.080722255935249793743\ldots \times 10^{-4}$).

### 1.2 `qou-0tiw` — Non-Circular `NonCircularRankOneGaugeData` for `SU(2)` Emergence

1. **Formal Countermodel Against the Legacy Circular Field (`legacy_circular_field_admits_rank3_countermodel`):**
   In `su2-emergence.lean`, `fund_dim_two` was stated on a pre-baked `SpinLabels` literal `({ twice_j := 1 : SpinLabels }).cat_dim = 2`, which reduces to `(1 + 1 : ℕ) = 2` without referencing the universe's own fundamental object. We construct `rank3Countermodel` over `[CommRing R]` (`\mathbf{3} \otimes \mathbf{3} = \bar{\mathbf{3}} \oplus \mathbf{6}$, with `qDim(fundObj) = q^2 + 1 + q^{-2} = 3` at $q = 1$ and `homUnitRank(extSqFund) = 0`) and prove in Lean that it satisfies the legacy literal predicate while violating `qDim(fundObj) = 2` and carrying zero determinant singlet in $\Lambda^2(\text{fundObj})$.
2. **Non-Circular Rank-1 Fusion & `SU(3)` Exclusion (`NonCircularRankOneGaugeData`, `noncircular_rank_one_forces_su2_fusion_and_classical_dim_two`, `noncircular_rank_one_excludes_su3_and_separates_channels`, `chebyshev_su2_spin_tower_fusion`):**
   `NonCircularRankOneGaugeData` constrains `PreSpinRigidUniverseData`'s *own* `fundObj` (`qDim(fundObj) = q + q^{-1}`), determinant singlet (`qDim(extSqFund) = 1`, `homUnitRank(extSqFund) = 1`), and adjoint irreducibility (`homUnitRank(symSqFund) = 0`). From `(qDim fundObj)^2 = qDim extSqFund + qDim symSqFund`, it non-circularly derives:
   $$\mathrm{qDim}(\mathrm{symSqFund}) = q^2 + 1 + q^{-2} = [3]_q, \qquad q^2\bigl([3]_q - [2]_q\bigr) = q^2(q - 1)^2 + q(q^2 - 1) + 1 \ge 1 > 0 \quad (\forall\, q \ge 1),$$
   proving `unitObj ≠ symSqFund` and `fundObj ≠ symSqFund` (eliminating constant-`simpleObj` vacuity), strictly excluding rank-2 `SU(3)` at every $q \ge 1$ ($q_0^2([3]_{q_0} - [2]_{q_0}) = 1.272475284282343873258521\ldots > 1$ at local ambient patch $q_0$), and establishing the universal Chebyshev Clebsch–Gordan tower $[2]_q [k+1]_q = [k]_q + [k+2]_q$.

### 1.3 `qou-qpj9` — Meson Flux-Tube Threading Obstructions & Single-Braid $\eta_c / J/\psi$ Spin-Projector Hyperfine Split

1. **Connected-Sum and 2-Strand Abelian Obstructions (`connected_sum_zero_volume_obstruction`, `two_strand_hecke_commutative`):**
   Connected sum of two zero-volume 2-strand torus links gives $\mathrm{Vol}(L_1 \# L_2) = 0 + 0 = 0$, and the 2-strand Hecke algebra $H_2(q)$ is strictly commutative (`mulHecke2 h x y = mulHecke2 h y x`), proving that a non-commuting Jucys–Murphy flux-tube channel requires threading at least a third (flux-tube / Markov) strand in $H_n(q)$ ($n \ge 3$).
2. **Exact Single-Braid Simultaneous Diagonalization on $S^{(2,1)} \subset H_3(q)$ (`h3_hook_specht_hecke_and_braid_relations`, `spin_projectors_orthogonal_bar_invariant_resolution`, `single_braid_jucys_murphy_hyperfine_projector_split`, `single_braid_hyperfine_positivity_and_classical_collapse`):**
   On the division-free 2-dimensional hook Specht representation `End2 R` (`0` array/grid imports), $T_1 = (-q^{-1}, q; 0, q)$ (quark-antiquark exchange) and $T_2 = (q, 0; q^{-1}, -q^{-1})$ (flux-tube strand threading) satisfy $T_i^2 = (q - q^{-1})T_i + I$ and $T_1 T_2 T_1 = T_2 T_1 T_2$ with $T_1 T_2 \neq T_2 T_1$. The $[2]_q$-cleared Kazhdan–Lusztig bar-invariant spin projectors $E_+ = T_1 + q^{-1} I$ (triplet vector $S=1$, $J/\psi$) and $E_- = q I - T_1$ (singlet pseudoscalar $S=0$, $\eta_c$) satisfy $E_+ + E_- = [2]_q I$, $E_+ E_- = E_- E_+ = 0$, $E_\pm^2 = [2]_q E_\pm$, and are **exact eigen-projectors** of the bar-even Jucys–Murphy hyperfine difference operator $H_{\mathrm{hyp}} = (q - q^{-1})(J_2 - J_3) = (q - q^{-1})(T_1^2 - T_2 T_1^2 T_2)$ on the **same** base braid (`selected = "none"`, `fitted_parameters = 0`, zero empirical target mass):
   $$H_{\mathrm{hyp}} = (q - q^{-1})^2 (E_+ - E_-), \qquad E_\pm H_{\mathrm{hyp}} = \pm (q - q^{-1})^2 (q + q^{-1})\, E_\pm,$$
   $$\mathrm{tr}\bigl((E_+ + E_-) H_{\mathrm{hyp}}\bigr) = 0, \qquad \mathrm{tr}\bigl((E_+ - E_-) H_{\mathrm{hyp}}\bigr) = 2\,(q - q^{-1})^2 (q + q^{-1})^2 > 0 \quad (\forall\, q(x) > 1).$$
   At local ambient patch benchmark $q_0$, the normalized single-braid projector shifts are $\pm h_{q_0}^2 [2]_{q_0} = \pm 0.087888677793696562255584\ldots$ (normalized triplet-minus-singlet gap $2 h_{q_0}^2 [2]_{q_0} = 0.175777355587393124511169\ldots$, cleared trace splitting $2 h_{q_0}^2 [2]_{q_0}^2 = 0.353470133588752511116827\ldots$), eliminating post-hoc per-state topology switching while leaving the canonical base quarkonium word isolated in the zero-instance carrier `CanonicalMesonFluxTubeThreadingPremise` (`selected = "none"`).

---

## 2. Scope-(a) Derived Theorems vs Scope-(b) Isolated Premise Carriers

| Bean | Scope-(a) Derived Stage-`T2` `[CommRing R]` Result (`0 sorry`, `0` fit) | Scope-(b) Isolated Zero-Instance Premise (`selected = "none"`) |
|---|---|---|
| `qou-nr64` (`N64`, `N65`) | Retained-$a > 0$ identity $\Delta_4 = \Delta_2^2 = 4\Delta_2 - \Delta_2(z^2)$, $12\Delta_2 = \Sigma_{12} - \Delta_2^2$ ($-\tfrac{1}{12}(ak)^4$ cancellation), `P-iso` reflection proof $B = 0$ on $S_4$ quadratic forms, and `N65` derived reading $-\Delta_2(q(x), q(x)^{-1}) = q(x)\hbar_{q(x)}^2$ with patch monotonicity $1 < \xi_2 < \xi_1$ for $1 < q_1 < q_2$. | `N64LongWavelengthEffectiveActionPremise`: infrared window $(a k)^2 \ll 12$ under which the retained-$a > 0$ quadratic jet governs coarse-grained dispersion without taking $a \to 0$. |
| `qou-0tiw` (`SU(2)`) | `rank3Countermodel` refuting the legacy circular literal field; `NonCircularRankOneGaugeData` constraining `qDim(fundObj) = q + q⁻¹`, non-circularly deriving `qDim(symSqFund) = q² + 1 + q⁻²`, proving $q^2([3]_q - [2]_q) \ge 1 > 0$ ($\forall q \ge 1$, excluding `SU(3)`), and proving Chebyshev fusion $[2]_q[k+1]_q = [k]_q + [k+2]_q$. | Full Tannaka–Krein / Woronowicz categorical reconstruction functor from the pre-spin rigid Grothendieck skeleton to $U_q(\mathfrak{su}_2)\text{-Mod}_{\mathrm{fd}}$ remains tracked at Stage `T3/T4`. |
| `qou-qpj9` (Flux-tube) | Connected-sum zero-volume obstruction ($0 + 0 = 0$), 2-strand $H_2(q)$ commutativity obstruction, and exact single-braid $H_3(q)$ $S^{(2,1)}$ diagonalization $H_{\mathrm{hyp}} = h_q^2(E_+ - E_-)$ splitting vector ($E_+$) above pseudoscalar ($E_-$) around zero center-of-gravity shift across all $q(x) > 1$. | `CanonicalMesonFluxTubeThreadingPremise`: first-principles categorical rule selecting the unique base 3-strand heavy-quarkonium flux-tube braid word (`selected = "none"`). |

---

## 3. Literature Checked

1. **K. Symanzik (1983)**, *Continuum limit and improved action in lattice theories (I): Principles and $\varphi^4$ theory*, Nucl. Phys. B **226**, 187–204 — finite-spacing next-to-nearest-neighbour difference operator $\frac{4}{3}\Delta_2(a) - \frac{1}{12}\Delta_2(2a)$ isolating and cancelling the $-\frac{1}{12} a^2 \sum_\mu k_\mu^4$ hypercubic dispersion artefact at fixed $a > 0$.
2. **G. Lusztig (1993)**, *Introduction to Quantum Groups*, Birkhäuser — Kazhdan–Lusztig bar involution $(q, T_i) \mapsto (q^{-1}, T_i^{-1})$ and balanced quantum dimensions $[k]_q$ for $U_q(\mathfrak{sl}_2)$.
3. **J. Bichon (2003)**, *The representation category of the quantum group of a non-degenerate bilinear form*, Glasgow Math. J. **45**, 167–180 — classification of rigid monoidal categories generated by a self-dual object with $\Lambda^2 V \cong \mathbf{1}$ by quantum dimension $q + q^{-1}$.
4. **G. E. Murphy (1995)**, *The representations of Hecke algebras of type $A_n$*, J. Algebra **173**, 97–121, and **A. Ram (1997)**, *Seminormal representations of Weyl groups and Iwahori–Hecke algebras*, Semin. Congr. **2**, 85–102 — commuting Jucys–Murphy elements $J_k = T_{k-1} \cdots T_1^2 \cdots T_{k-1}$ in $H_n(q)$ and simultaneous seminormal action on $S^{(2,1)}$.
5. **E. Eichten, K. Gottfried, T. Kinoshita, K. D. Lane, and T.-M. Yan (1978)**, *Charmonium: The model*, Phys. Rev. D **17**, 3090, and **N. Brambilla, A. Pineda, J. Soto, and A. Vairo (2005)**, *Effective-field theories for heavy quarkonium*, Rev. Mod. Phys. **77**, 1423–1496 — single-potential spin-averaged $1S$ center-of-gravity conservation $(3 M_{1^3S_1} + M_{1^1S_0})/4$ vs spin-spin contact hyperfine splitting without changing the spatial/flux-tube state between singlet and triplet.
