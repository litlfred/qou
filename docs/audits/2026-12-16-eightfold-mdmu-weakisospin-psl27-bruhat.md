# Audit: Wave-8 Eightfold Way `m_d - m_u` Dashen Premise, Orthogonal `(g, 2 T₃)` Weak-Isospin Grading, and Iwahori–Bruhat `PSL(2, 7)` Realisation (`qou-37y0`, `qou-20sx`, `qou-8p1h`)

- **Date:** `2026-12-16`
- **Branch:** `claude/eightfold-mdmu-weakisospin-psl27-bruhat-2026-12-16`
- **Tracking Issue:** `#15230`
- **Beans Addressed (Epic `qou-8lxd`):**
  - `qou-37y0` (*GAP: `m_d - m_u` extraction claimed 'no new inputs' — needs the underived EM coupling `k`, and does not cite the existing substrate split*)
  - `qou-20sx` (*Weak-isospin (up/down-type) grading orthogonal to generation winding — unlocking charmed-hadron masses + `sin² θ_W` + hypercharge `Y`*)
  - `qou-8p1h` (*`qou-8p1x/h`: Bruhat / `GL_n(𝔽_q)` realisation of `H_n(q)` as a native route to `PSL(2, 7)`*)
- **Deliverables (4 net-new files only, `0` edits to existing files):**
  1. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/LightQuarkSplitWeakIsospinAndBruhatPsl27.lean` — Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `[Field]`, `0` `ℝ`/`ℂ`, `0` empirical fitting beyond `CAL-1/2/3`, `selected = "none"`).
  2. `computations/eightfold_way/eightfold_mdmu_weakisospin_psl27_probe.py` — `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` numerical quadratures or root-finders.
  3. `computations/eightfold_way/eightfold-mdmu-weakisospin-psl27.witness.json` — generated under `QOU_WITNESS_STRICT_FLOAT64=1` in a 2-commit producer-first sequence (`0` `SELF-stale`).
  4. `docs/audits/2026-12-16-eightfold-mdmu-weakisospin-psl27-bruhat.md` — this report.

---

## 1. Part I (`qou-37y0`) — Honest Dashen Premise Decomposition & Current vs. Dressed Split

### 1.1 Stage-`T2` `[CommRing R]` Non-Identifiability & Convention-D Dressed Split

In the linearised chiral + QED pseudoscalar mass-squared quartet (`mkDashenQuartet`),
$$M_{\pi^0}^2 = B_0(m_u + m_d), \quad M_{\pi^\pm}^2 = B_0(m_u + m_d) + \Delta_{\mathrm{EM}}, \quad M_{K^0}^2 = B_0(m_d + m_s), \quad M_{K^\pm}^2 = B_0(m_u + m_s) + \kappa_{\mathrm{EM}} \Delta_{\mathrm{EM}},$$
`LightQuarkSplitWeakIsospinAndBruhatPsl27.lean` proves:
1. **`dashen_meson_and_nucleon_isospin_decomposition`:** Over any `[CommRing R]`,
   $$(M_{K^0}^2 - M_{K^\pm}^2) - (M_{\pi^0}^2 - M_{\pi^\pm}^2) = B_0(m_d - m_u) - (\kappa_{\mathrm{EM}} - 1)\,\Delta_{\mathrm{EM}},$$
   reducing to $B_0(m_d - m_u)$ only under Dashen's chiral-limit premise $\kappa_{\mathrm{EM}} = 1$, while on the nucleon doublet $9(\Sigma qq(p) - \Sigma qq(n)) = +3$ fixes the negative electromagnetic shift sign on $m_n - m_p$ without fixing its magnitude $k_{\mathrm{EM}}$.
2. **`dashen_light_quark_split_nonidentifiable`:** Shifting $(B_0(m_d - m_u), \kappa_{\mathrm{EM}}) \mapsto (B_0(m_d - m_u) + \delta\kappa\,\Delta_{\mathrm{EM}},\, \kappa_{\mathrm{EM}} + \delta\kappa)$ leaves **both** observable isospin splittings $M_{\pi^0}^2 - M_{\pi^\pm}^2$ and $M_{K^0}^2 - M_{K^\pm}^2$ identically unchanged while shifting $B_0(m_d - m_u)$ by $\delta\kappa\,\Delta_{\mathrm{EM}}$ (and similarly $(3\Delta_{\mathrm{strong}} + \delta, k_{\mathrm{EM}} + \delta)$ leaves $3(m_n - m_p)$ invariant). Extracting current-quark $m_d - m_u$ is therefore **not** input-free until $\kappa_{\mathrm{EM}}$ (or $k_{\mathrm{EM}}$) is derived (`ElectromagneticDashenCouplingPremise`, `0` global instances).
3. **`conventionDDressedSplit_at_one_and_pos_of_gt_one`:** Formalizes the cleared Convention-D constituent/dressed splitting numerator $N_{\mathrm{dressed}}(q) = (q - 1)^2 (q^4 - 1)(q^2 + 1)$ from $3 q^3 (q^4 + 1)(\mu_d - \mu_u) = M_N N_{\mathrm{dressed}}(q)$ (`QOU.FlavorDressing.dressed_mass_from_substrate_split`), proving $N_{\mathrm{dressed}}(1) = 0$ and $N_{\mathrm{dressed}}(q) > 0$ across every locally varying substrate patch $q(x) > 1$.

### 1.2 85-dps Benchmarks (`fitted_parameters = 0`, `selected = "none"`)

Substrate deformation $q(x) > 1$ varies locally across cosmic patches, cusps ($q(x) > q_0$), and horizon boundaries ($q(x) \to 1^+$); $q_0$ is solely our local ambient patch benchmark:
- At local patch $q_0 = 1.109978582751380807591669\dots$:
  * Substrate nucleon splitting $M_N (q_0 - 1)^2 (1 - q_0^{-4}) / 3 = 1.29168067911628813842784\dots\;\mathrm{MeV}$;
  * Convention-D dressed constituent splitting $\mu_d - \mu_u = 1.27094423825533827673597\dots\;\mathrm{MeV}$ (`1.097e-98` cleared-polynomial residual), which is a constituent-level object distinct from $\overline{\mathrm{MS}}$ current-quark $m_d - m_u(\text{2 GeV}) \approx 2.5\;\mathrm{MeV}$;
  * Varying $\kappa_{\mathrm{EM}}$ from Dashen's chiral limit $\kappa_{\mathrm{EM}} = 1$ ($B_0(m_d - m_u) = 5160.8842185121\;\mathrm{MeV}^2$) to lattice-QCD / FLAG Dashen-violation benchmark $\kappa_{\mathrm{EM}} = 9/5 = 1.8$ ($6169.80999972178\;\mathrm{MeV}^2$) shifts $B_0(m_d - m_u)$ by **`19.5494752157132608902937...%`**, confirming numerically why $\kappa_{\mathrm{EM}}$ is load-bearing.

---

## 2. Part II (`qou-20sx`) — Orthogonal `(g, 2 T₃)` Weak-Isospin Grading & Hypercharge Lock

`LightQuarkSplitWeakIsospinAndBruhatPsl27.lean` proves over arbitrary `[CommRing R]`:
1. **`weakIsospin_orthogonal_to_generation_grading`:** On `GenIndex3 × WeakIsospinSign` ($g \in \{1, 2, 3\}$, $2 T_3 \in \{+1, -1\}$), $\sum_s 2 T_3(s) = 0$, $\sum_s (2 T_3(s))^2 = 2$, and $\sum_{g, s} f(g)\,(2 T_3(s)) = 0$ for **every** generation observable $f : \mathrm{GenIndex3} \to R$ — in particular generation index $\{1, 2, 3\}$, ruled 3-strand lepton linking sums $\{2, 2, 4\}$ (now $\{2, 4, 6\}$, since 2027-01-02) (`LinkingDoesNotFixCharge.lepton_linkSums`), and torus-knot windings $\{3, 5, 7\}$.
2. **`gellMannNishijima_hypercharge_and_anomaly_lock`:** Across all 8 one-generation chiral slots (24 Weyl states across 3 generations):
   - Cleared Gell-Mann–Nishijima law $6 Q(\psi) = 3(2 T_3(\psi)) + 3 Y(\psi)$ ($Y = 2(Q - T_3)$) holds identically;
   - Left-handed doublets satisfy $3 Y_L = 3 B - 3 L$ ($Y(Q_L) = +1/3$, $Y(L_L) = -1$);
   - Per-generation quadratic traces $\mathrm{Tr}_G((2 T_3)^2) = 8$ and $\mathrm{Tr}_G((3 Y)^2) = 120$ satisfy $8 \cdot (9\,\mathrm{Tr}_G((2 T_3)^2)) = 3 \cdot (9\,\mathrm{Tr}_G((2 T_3)^2) + \mathrm{Tr}_G((3 Y)^2)) = 576$, locking unrenormalized $\sin^2\theta_W^0 = 3/8$;
   - All four chiral gauge anomalies ($[SU(3)_c]^2 U(1)_Y$, $[SU(2)_L]^2 U(1)_Y$, $[\mathrm{Grav}]^2 U(1)_Y$, and $[U(1)_Y]^3$) vanish identically.
3. **`BraidWeakIsospinSignGradingPremise` (`0` global instances):** Isolates the open topological map assigning $2 T_3 \in \{+1, -1\}$ to braid states orthogonally to generation winding.

---

## 3. Literature Checked

1. **R. Dashen (1969)**, *Chiral $SU(3) \otimes SU(3)$ as a symmetry of the strong interactions*, Phys. Rev. **183**, 1245–1260 — chiral-limit equality $(M_{K^\pm}^2 - M_{K^0}^2)_{\mathrm{EM}} = (M_{\pi^\pm}^2 - M_{\pi^0}^2)_{\mathrm{EM}}$ ($\kappa_{\mathrm{EM}} = 1$) and extraction of $B_0(m_d - m_u)$ up to $SU(3)$-breaking electromagnetic corrections.
2. **Flavour Lattice Averaging Group — Y. Aoki et al. (FLAG 2024)**, *FLAG Review 2024*, arXiv:2411.04268 — QCD+QED lattice determination of the Dashen-violation parameter $\varepsilon_{\mathrm{Dashen}} = \kappa_{\mathrm{EM}} - 1 \approx 0.7\text{--}0.8$ showing $\mathcal{O}(15\text{--}20\%)$ sensitivity of $m_d - m_u$ to $\kappa_{\mathrm{EM}}$.
3. **N. Iwahori (1964)**, *On the structure of a Hecke ring of a Chevalley group over a finite field*, J. Fac. Sci. Univ. Tokyo Sect. I **10**, 215–236 — double-coset convolution algebra $\mathbb{Z}[B \backslash GL_n(\mathbb{F}_q) / B] \cong H_n(q)$ with Bruhat cell sizes $|B w B| / |B| = q^{\ell(w)}$ and quadratic relation $(T_i - q)(T_i + 1) = 0$.
4. **F. Klein (1879)**, *Über die Transformation siebenter Ordnung der elliptischen Funktionen*, Math. Ann. **14**, 428–471 — simple group $PSL(2, 7) \cong GL_3(\mathbb{F}_2)$ of order $168 = 84(g - 1)$ acting on the genus-$3$ Klein quartic and the $7$-point / $7$-line / $21$-flag Fano projective plane $\mathbb{P}^2(\mathbb{F}_2)$.

---

## 4. Part III (`qou-8p1h`) — Iwahori–Bruhat `GL₃(𝔽₂) ≅ PSL(2, 7)` Realisation & Honest Scope-(b) Classification

### 4.1 Stage-`T2` Proofs & Exact 168-Element Group Convolution Check

`LightQuarkSplitWeakIsospinAndBruhatPsl27.lean` and `eightfold_mdmu_weakisospin_psl27_probe.py` verify:
1. **`s3_bruhat_poincare_and_gl3_order_identity`:** Over any `[CommRing R]`, $P_{S_3}(q) = \sum_{w \in S_3} q^{\ell(w)} = 1 + 2 q + 2 q^2 + q^3 = (1 + q)(1 + q + q^2)$ and $|B_3(q)|\,P_{S_3}(q) = q^3(q - 1)^3(1 + q)(1 + q + q^2) = (q^3 - 1)(q^3 - q)(q^3 - q^2) = |GL_3(\mathbb{F}_q)|$.
2. **`iwahori_gl3_f2_psl27_hurwitz_and_local_patch_gap` & Full `GL₃(𝔽₂)` Enumeration:**
   - At $q = 2$: $7$ Fano points, $7$ Fano lines, $P_{S_3}(2) = 21$ complete incident flags, $|B_3(\mathbb{F}_2)| = 8$, Bruhat double-coset cell sizes `{"e": 8, "s1": 16, "s2": 16, "s1s2": 32, "s2s1": 32, "w0": 64}` summing to $|GL_3(\mathbb{F}_2)| = 168 = 7(7^2 - 1)/2 = |PSL(2, 7)| = 84(3 - 1)$;
   - Direct double-coset convolution in $\mathbb{Z}[B \backslash GL_3(\mathbb{F}_2) / B]$ confirms $T_i^2 = T_i + 2 T_e$ and $T_1 T_2 T_1 = T_2 T_1 T_2 = T_{w_0}$, matching the 2D Hook `(2, 1)` operators `iwahoriHookT1`, `iwahoriHookT2` over `[CommRing R]`;
   - Conversely, on every local ambient substrate patch satisfying $1 < q < 3/2$ (`2 - q_0 = 0.890021417248619192408331... > 0`), $q < 2$ ($q \neq 2$).

### 4.2 Summary of Zero-Instance Premises (`selected = "none"`)

- **`ElectromagneticDashenCouplingPremise` (`qou-37y0`):** Isolates the underived electromagnetic Dashen-violation parameter $\kappa_{\mathrm{EM}}$ required to extract current-quark $m_d - m_u$, keeping it cleanly distinct from QOU's already-derived Convention-D dressed constituent split $\mu_d - \mu_u$.
- **`BraidWeakIsospinSignGradingPremise` (`qou-20sx`):** Isolates the open topological assignment of $2 T_3 \in \{+1, -1\}$ orthogonal to generation winding; once supplied, hypercharge $Y = 2(Q - T_3)$, $\sin^2\theta_W^0 = 3/8$, and 4-channel chiral anomaly cancellation follow algebraically.
- **`GenericQToPrimePowerKleinBridgePremise` (`qou-8p1h`):** Isolates the three honest gaps separating the finite-building specialization $q_{\mathrm{building}} = 2$ ($\mathbb{Z}[B \backslash GL_3(\mathbb{F}_2) / B] = H_3(2)$, $|GL_3(\mathbb{F}_2)| = 168 = |PSL(2, 7)|$) from locally varying real deformation $q(x) > 1$ and complexified $\mathbf{3} \oplus \overline{\mathbf{3}}$ colour fibers.
