# Strategic Monograph: Full Literature Review, `QU`/`QOU` Pullback, Exact Dual Statements, & Strangulation Patterns for the Five Irreducible Roots

- **Date:** 2026-12-31
- **Lean File:** [`FiveRootsPullbackDualAndStrangulationBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Foundations/FiveRootsPullbackDualAndStrangulationBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean), Stage-`T2` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `ℝ`/`ℂ`/`ℚ`, zero global instances, `fake_retirements = 0`)
- **Scope:** Deep formal and strategic blueprint for **Root 1** (`ActionSectorIdentificationLeaf` / Bridge A) and **Root 3** (Substrate Scale Normalizations: Rule-M, `Vol(4₁)`, `S_inst = 1`, Koide `r² = 2 a₀²`), plus a complete unified architecture for **Roots 2, 4, and 5** handing off directly to specialized sibling deep-dives (`W2`, `W10`, `W12`).

---

## Master 5-Root Architecture: Pullback × Dual × Strangulation

| Root | Core Open Leaf | Maximum `QU`/`QOU` Pullback | Exact Dual Statement | Strangulation Pattern (Pinch / Sandwich / Rigidity) | Ranked Top Attack |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Root 1** | `ActionSectorIdentificationLeaf` (Bridge A: physical $n$-body action realizes `TLInf q`) | Local 2-body data on `A₂`: pair-locality + non-resonant Levelt–Deligne pole + rank-2 idempotent law `e² = [2]_q e` (`root1_pullback_skein_tl_equivalence`) | **Tannakian / Ocneanu Trace Dual on `(TL_∞(q))^*`:** a normalized positive Markov trace is uniquely determined by ONE scalar expectation `ε = τ(e₁)` (`root1_dual_ocneanu_markov_uniqueness_and_variance`) | **3-Wall Pinch:** (1) `2 < δ = q + q⁻¹`; (2) upper positivity `ε δ ≤ 1` vs. lower Wenzl–Jones faithfulness `1 ≤ ε δ` ⇒ `ε δ = 1`; (3) non-abelian braid wall eliminates all commutative 1-body actions | **1B** Doplicher–Roberts / Ocneanu trace dual + **1A** Costello–Gwilliam factorization local-to-global |
| **Root 2** | Continuum QFT / `L → ∞` Balaban RG (`1/α` Bloch-`B_3` sign & Cottingham `Δm_np`) | Scale-by-scale block-spin Schur-complement decimation `D_ff D_eff = D_ff D_cc - D_fc D_cf` + forward Compton subtraction | **Osterwalder–Schrader Reflection-Positivity & Legendre–Fenchel Effective-Action Dual** + Euclidean–Minkowski dispersion dual | **Balaban Contraction Invariant Ball:** `a_{k+1} ≤ c a_k + b` (`0 ≤ c < 1`, `(1-c)a_* = b`) preserves `a_k ≤ a_*` to `L → ∞`, bridging the `25.66×` finite-volume gap; Cottingham stability `-Δm_QED < Δm_QCD` | **2A** Gauge-covariant Dimock/Balaban polymer contraction + **2B** dispersive Cottingham elastic/inelastic sum rule |
| **Root 3** | Substrate Normalizations: Rule-M `w_tet = m_e`, `Vol(4₁)`, `S_inst = 1`, Koide `r² = 2 a₀²` | Four discrete/quantized unit locks on `(4₁, subRuleM, V^{⊗3})`: `vacM = 12 w_tet`, `ħ_q² m_μ = Vol·m_e`, `m_scr = m_bare(1 - S E_ħ)`, `108(r² - 2 a₀²) = 0` | **`SL₂(ℤ)` S-Duality `β · βDual = 1`** pairing `1/ħ_q²` with `exp(-2π/ħ_q)` + **Amphicheiral mirror duality** `P(1-z) = P(z)` (`S² = 1`) + **Fibre-functor vs. pivotal Tannakian dual** | **Triple Rigidity Trap:** (3A) integer cusp count `1 ≤ k ≤ 1`; (3B) Cao–Meyerhoff lower bound + Thurston regular-tetrahedron ceiling `2 v₃ ≤ Vol(K) ≤ 2 v₃`; (3C) `S² = 1` + screening sign `⇒ S = 1`, pivotal `q > 1` Koide defect `(q²+1)(q²-1)² > 0` (`-1352σ` excluded) | **3B** Cao–Meyerhoff + Thurston sandwich (`Vol(4₁)`) & **3C** amphicheiral Stokes lock (`S_inst = 1`); **3D** fibre-functor selection (`r² = 2 a₀²`) |
| **Root 4** | Continuum Nuclear / Shell Reading (`H_QOU` `13/13` → ETF + Strutinsky) | Single microscopic `H_QOU` (`#22088/#22106`): `6(ħ⁰) + 3(ħ²) + 4(discrete/2-body)` exact decomposition | **Hohenberg–Kohn / Lieb Legendre–Fenchel Convex Dual:** `F[ρ] = sup_v (E[v] - ∫ v ρ)` (exact density–potential convex conjugacy) | **Lieb–Simon / Rayleigh–Ritz Variational Sandwich:** `E_TF ≤ E_exact ≤ E_trial` + Strutinsky first-order cancellation `E_tot - (E_ETF + δE₁) = c₂ (δρ)²` | **4A** Lieb–Simon semiclassical limit on `H_QOU` + **4B** rigorous Strutinsky `O((δρ)²)` remainder bound |
| **Root 5** | QED Continuum Moment `K = K_lit` & Kashaev `ħ_q` Identification | Cutoff-independent splitting `K = K_lo + K_hi` + Kashaev semiclassical parameter `ħ_q = 1 - q⁻¹` | **Kramers–Kronig Real-State Spectral Dispersion Dual** (`K = ∫ dω Im Σ(ω)/ω`) & **Faddeev Modular Quantum-Dilogarithm Self-Duality** `Φ_b(x)` (`b ↔ b⁻¹`) | **Cutoff Cancellation + Padé–Harmonic Envelope:** `(K_lo + Δ) + (K_hi - Δ) = K` and `(q+1)(1 - q⁻¹) < 2(q-1) < (q+1)(q-1)` strictly strangles `ln q` | **5A** Analytic dispersion-relation moment evaluation + **5B** Faddeev–Kashaev semiclassical expansion matching |

---

## Deep Dive 1 — Root 1: `ActionSectorIdentificationLeaf` (Bridge A)

### 1.1 Exact Statement of the Gap on `main`
On `main`, [`BridgeAAetherInstance.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAAetherInstance.lean) already proves that the aether Temperley–Lieb colimit `TLInf q = colim_n TL_{n+1}(q + q⁻¹)` carries a complete, assumption-free instance of `BridgeAFactorizableAction` (and hence `HeckeMonodromy`), while [`BridgeAActionSector.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAActionSector.lean) proves both that any 1-body Lagrangian insertion `ℒ₀ + ⋯ + ℒₙ` is flat under braid monodromy AND that purely commuting 1-body insertions **cannot** generate non-trivial half-twists (`halfTwists_eq_of_adjoin_commuting`).
The sole irreducible remainder (**Root 1**) is identifying the physical `n`-body sector of the QOU action with this `TLInf q` local system on `Conf_n / S_n` — i.e., proving that the physical 2-body interaction produces a non-abelian rank-2 Temperley–Lieb braiding generator `g_i = q - e_i` with `e_i² = (q + q⁻¹) e_i`.

### 1.2 Full Literature Review & Ranked Attack Options
1. **Factorization Algebras & Factorization Homology (Costello–Gwilliam 2017/2021; Ayala–Francis 2015):**
   - Costello and Gwilliam prove that any perturbative/BV local quantum field theory assigns a **factorization algebra** $\mathcal{F}$ on spacetime whose restriction to configuration spaces of $n$ points yields a local system on $\mathrm{Conf}_n / S_n$ satisfying Weiss cosheaf descent (cluster factorization).
   - Ayala and Francis prove that locally constant factorization algebras on $\mathbb{R}^2$ are **equivalent** to $E_2$-algebras (braided monoidal categories / braid-group representations), so local 2-body braiding data on $\mathrm{Conf}_2(\mathbb{R}^2)/S_2 \simeq \mathbb{R}P^1$ determines the entire $n$-body factorization homology $\int_{\mathbb{R}^2} \mathcal{F}$ globally.
2. **Doplicher–Roberts Superselection Reconstruction & Subfactor Towers (Doplicher–Roberts 1989/1990; Jones 1983/1987; Wenzl 1988; Ocneanu 1988):**
   - Doplicher and Roberts prove that a local net of observables obeying Haag duality and statistical dimension $d < \infty$ reconstructs a unique symmetric/braided tensor category of endomorphisms (in $d = 2+1$ / braid statistics, Fredenhagen–Rehren–Schroer 1989, Rehren 1990), whose intertwiner algebras form a Jones–Ocneanu tower with a unique normalized Markov trace.
   - Jones (1983/1987) and Wenzl (1988) classify every finite-index $C^*$-inclusion of $\mathrm{II}_1$ factors with index $\delta^2 = [2]_q^2$: when the fundamental representation has 2-channel fusion $V_{1/2}^{\otimes 2} = V_0 \oplus V_1$, the intertwiner algebra is **forced** to be a quotient of `TL_n(δ)`, with unique Markov weight $\varepsilon = \delta^{-1}$.
3. **Cobordism Hypothesis & Ribbon TQFTs (Reshetikhin–Turaev 1990/1991; Baez–Dolan 1995; Lurie 2009):**
   - By Lurie's proof of the cobordism hypothesis, an extended framed TQFT on 1- or 2-manifolds is **uniquely determined** by the value $Z(\mathrm{pt})$ (a fully dualizable object with $SO(2)$ framing twist $q$ and dimension $[2]_q$). Any action satisfying locality (gluing) and finiteness (full dualizability) with 2-dimensional spin-$1/2$ fundamental fibre factors uniquely through the Reshetikhin–Turaev `U_q(sl₂)` ribbon category.
4. **Logarithmic Local Systems & KZ Monodromy (Levelt 1961; Deligne 1970; Kohno 1987; Drinfeld 1989):**
   - Deligne's Riemann–Hilbert correspondence for regular-singular connections on $\mathrm{Conf}_n$ paired with Kohno's theorem proves that the monodromy of any flat $S_n$-equivariant KZ connection $\nabla = d - \sum_{i<j} \Omega_{ij} \frac{dz_i - dz_j}{z_i - z_j}$ with Casimir $\Omega_{ij} = \alpha + \beta P_{ij}$ factors through the Hecke algebra $H_n(q)$ (`q = e^{π i β}`), and on `V_{1/2}^{\otimes n}` factors uniquely through `TL_n(q + q⁻¹)`.

**Ranked Attack Options:**
- **Rank 1 (Sharpest / Highest Feasibility): Attack 1B — Dual Ocneanu–Doplicher–Roberts Trace Reconstruction.** Bypass constructing the forward $n$-body path integral; instead characterize the physical expectation functional $\omega : \mathcal{A}_\infty \to K$ on the intertwiner tower via (i) normalization $\omega(1) = 1$, (ii) cluster factorization $\omega(a \cdot e_n) = \varepsilon\,\omega(a)$, (iii) reflection positivity (`τ(x^* x) ≥ 0`), and (iv) 2-channel rank-2 fusion.
- **Rank 2 (Structural / Categorical): Attack 1A — Ayala–Francis / Costello–Gwilliam Local-to-Global Factorization Descent.** Reduce global `TLInf q` identification to checking the 2-point defect algebra `A₂` and Weiss descent across pair-collision strata.
- **Rank 3 (Analytic): Attack 1C — Direct KZ / Levelt–Deligne Regular-Singular Connection Construction.** Derive the exact logarithmic pair residue `α + β P` directly from the QOU 2-body propagator pole.

### 1.3 Maximum Pullback to Pure `QU` / `QOU` Axioms
Stripped of all Standard Model fields, spacetime metrics, and continuum Lagrangians, Root 1 pulls back to **exactly three purely local algebraic conditions on the 2-strand algebra `A₂`**, formalized in `root1_pullback_skein_tl_equivalence`:
1. **Cluster pair-locality:** every adjacent exchange `g_i` lies in the image of a single pair embedding `ι_i : A₂ → A_∞` commuting with spectators (`|i - j| ≥ 2`).
2. **Rank-2 two-channel fusion (`e² = δ e`):** the two-body singlet projection `e ∈ A₂` satisfies `e² = (q + q⁻¹) e`.
3. **Skein-Hecke pairing (`g = q - e`, `g⁻¹ = q⁻¹ - e`):** algebraically equivalent (`↔`) to the Hecke quadratic `(g - q)(g + q⁻¹) = 0`, which automatically implies invertibility `g g⁻¹ = 1` and the Kauffman–Jones skein law `g - g⁻¹ = q - q⁻¹`.

### 1.4 Exact Dual Statement (Tannakian / Ocneanu State Dual)
Rather than proving an algebra isomorphism `Φ : TL_∞(q) ≅ End_Action(V^{⊗∞})` directly, pass to the **dual space of normalized Markov states `(TL_∞(q))^*`**. By Tannakian / GNS reconstruction (Doplicher–Roberts; Ocneanu), two cyclic representations with the same positive Markov state are unitarily isomorphic. In `root1_dual_ocneanu_markov_uniqueness_and_variance`, we prove that on `(TL_∞(q))^*`:
- Every trace value on the entire tower is inductively fixed by the **single scalar** `ε = τ(e₁)` (`τ(g_i) = q - ε`, `τ(g_i⁻¹) = q⁻¹ - ε`),
- The Jones–Wenzl trivial projector `p₂ = 1 - δ⁻¹ e` satisfies `p₂² = p₂`, `p₂ e = 0`, and the dual variance of `e` is `δ ε - ε² = ε (δ - ε)`.

*Why the Dual is Strictly Sharper:* Proving an isomorphism of infinite-dimensional non-commutative algebras requires checking infinitely many relations; proving equality of their GNS/Ocneanu dual states requires certifying **one single scalar `ε = [2]_q⁻¹`** plus reflection positivity!

### 1.5 Strangulation Pattern (3-Wall Algebraic Pinch)
Formalized in `root1_strangulation_three_wall_pinch`:
- **Wall 1 (Quantum Loop Floor):** `1 < q` forces `2 < δ = q + q⁻¹` strictly (`q(δ - 2) = (q - 1)² > 0`), separating genuine quantum braiding from classical `S_n` permutation statistics (`δ = 2`).
- **Wall 2 (Positivity–Faithfulness Sandwich):** Reflection positivity on `p₂ = 1 - δ⁻¹ e` enforces the upper bound `ε δ ≤ 1` (`τ(p₂) ≥ 0`), while faithfulness of the trivial fusion channel `V_0 ⊂ V_{1/2}^{\otimes 2}` (Wenzl–Jones index saturation) enforces the lower bound `1 ≤ ε δ`. Together they pinch **`ε δ = 1` uniquely**!
- **Wall 3 (Non-Abelian Braid Wall):** Any candidate action whose two-body operators commute (`a b = b a`) while obeying Artin's braid law (`a b a = b a b`) with invertible `a b` collapses to `a = b`, eliminating all commutative / purely 1-body theories.

---

## Deep Dive 2 — Root 3: Substrate Scale Normalizations (`Rule-M`, `Vol(4₁)`, `S_inst = 1`, & Koide `r² = 2 a₀²`)

### 2.1 Exact Statement of the Gap on `main`
Root 3 collects the four dimensionless unit-normalization leaves that anchor QOU's absolute lepton and nucleon mass ladder `(m_e, m_μ, m_τ, m_p)` without external fitting:
1. **Rule-M Boundary Weight (`w_tet = m_e`):** `ProtonMuonSeamFKPCoveringAndAxisBridge.lean` proves `subRuleM = ⟨-I⟩` is the unique minimal smooth 4-cusp covering fixing all 4 punctures pointwise, giving `vacM = 12 * w_tet`; locking `w_tet = m_e` fixes the `12 m_e` proton offset (`RuleMFourCuspVacuumPremise`).
2. **Figure-Eight Connector Volume (`Vol(4₁) = 2 v₃`):** `F8F33F45StrandEqualityVolumeAndStokesBridge.lean` separates Seifert-fibered torus closure `Vol(T(2,4)) = 0` from hyperbolic `Vol(4₁) = 2 v₃ > 0` in `ħ_q² m_μ^{bare} = Vol(4₁) m_e`.
3. **Unit Dedekind-Eta Instanton Stokes Multiplier (`S_inst = 1`):** `m_μ^{scr} = m_μ^{bare} (1 - S_inst E_ħ)` with `E_ħ = exp(-2π / ħ_q)` (`F45`, `MuonScreeningReadoutAndTauKoideSeamBridge.lean`).
4. **Classical `4 = 4` Koide Amplitude Lock (`r² = 2 a₀²`):** `#22177` (`KoideBalanceDischargeAndSeesawThresholdRGBridge.lean`) proved `KoideBalance u ↔ r² = 2 a₀²` identically (100% independent of `#21851`'s Klein `j`-invariant phase obstruction), isolating `r² = 2 a₀²` (selecting the fibre-functor weight `d = 2` over pivotal `d = [2]_q`).

### 2.2 Full Literature Review & Ranked Attack Options
1. **Hyperbolic 3-Manifold Volume Rigidity (Thurston 1979; Cao–Meyerhoff 2001; Guéritaud–Futer 2006):**
   - Thurston proved that the maximal volume of any ideal hyperbolic tetrahedron is `v₃ = Im Li₂(e^{iπ/3}) = 1.0149416...`, achieved uniquely by the regular ideal tetrahedron (`z² - z + 1 = 0`).
   - Cao and Meyerhoff (Invent. Math. 2001) proved that the **minimum volume** of ANY orientable cusped hyperbolic 3-manifold is **uniquely `2 v₃ = Vol(4₁) = 2.0298832...`** (shared only with its sister manifold `m003`).
   - Guéritaud and Futer (2006) gave exact two-sided combinatorial volume bounds for all punctured-torus bundles (`Vol(M_φ) = 2 v₃` uniquely for the shortest pseudo-Anosov monodromy `RL`).
2. **Volume Conjecture, Teichmüller TQFT, & Quantum Modular Resurgence (Kashaev 1997; Murakami–Murakami 2001; Andersen–Kashaev 2014; Habiro 2008; Garoufalidis–Zagier 2021/2023; Écalle 1981):**
   - Kashaev (1997) and Murakami–Murakami (2001) established the asymptotic relation `2π lim_{N→∞} (1/N) ln |J_N(4₁; e^{2πi/N})| = Vol(4₁)`.
   - Andersen and Kashaev (2014) constructed the non-compact Teichmüller TQFT whose partition function for `S³ \ 4₁` at coupling `b² = ħ_q / (2π)` evaluates directly via Faddeev's quantum dilogarithm, with leading semiclassical action `Vol(4₁) / (2π ħ_q)` and exact `b ↔ b⁻¹` S-duality.
   - Garoufalidis and Zagier (2021/2023) proved that the Habiro cyclotomic series of `4₁` is a **quantum modular form** whose Borel–Écalle resurgence trans-series carries exact **integer** Stokes constants governed by the amphicheiral symmetry `4₁ ≅ \overline{4₁}` and the Dedekind-eta modular transformation!
3. **Fibre Functor vs. Pivotal Dimension Selection (Bichon 2003; Etingof–Ostrik 2004; Koide 1983; Foot 1994; Brannen 2006):**
   - In `Rep U_q(sl₂)`, the Schur–Weyl decomposition `V_{1/2}^{\otimes 3} = V_{3/2} \oplus 2 V_{1/2}` admits two canonical multiplicative dimension states: the **classical fibre functor** `τ : Rep U_q(sl₂) → Vect` (`d = 2`, giving `4 = 4` and exact `Q = 2/3`) versus the **pivotal quantum trace** (`d = [2]_q`, giving `Q_piv < 2/3` strictly for `q > 1`).

**Ranked Attack Options:**
- **Rank 1 (Immediately Closable via Classical Rigidity): Attack 3B — Cao–Meyerhoff + Thurston Sandwich for `Vol(4₁)` & Amphicheiral Involution for `S_inst = 1`.** Already 90% formalized algebraically; completing the 3-manifold combinatorial triangulation step locks `Vol(4₁) = 2 v₃` with zero continuous freedom, while Garoufalidis–Zagier integer Stokes quantization + amphicheiral involution locks `S_inst = 1`.
- **Rank 2 (Discrete Topological Quantization): Attack 3A — Rule-M Single-Cusp Electron Boundary Charge (`k = 1`).** Prove that `subRuleM = ⟨-I⟩`'s 4th spectator cusp carries minimal unit winding number `k = 1` in `H_1(∂M_w; ℤ)`, locking `w_tet = m_e`.
- **Rank 3 (Categorical Tannakian Selection): Attack 3D — Classical Fibre-Functor Selection for `r² = 2 a₀²`.** Prove that physical charged-lepton mass measurement (passing to the classical Hilbert space `Vect_ℂ` via the fibre functor `τ`) must evaluate generation weights with `dim τ(V_{1/2}) = 2` rather than the internal pivotal trace `[2]_q`, discharging `LeptonSchurWeylAmplitudeLockPremise`.

### 2.3 Maximum Pullback to Pure `QU` / `QOU` Axioms
Formalized in `root3_pullback_four_normalization_locks`: all four Root-3 normalizations pull back to **four discrete/quantized unit-normalization identities** completely stripped of empirical lepton/proton inputs:
1. `vacM - 12 m_e = 12 (w_tet - m_e)` (unit boundary weight `w_tet / m_e = 1`),
2. `ħ_q² m_μ = Vol(K) · m_e` (hyperbolic vs. torus dichotomy `Vol(T(2,4)) = 0 < Vol(4₁) = 2 v₃`),
3. `m_scr(S) - m_scr(1) = -m_bare E_ħ (S - 1)` (unit Stokes multiplier `S_inst = 1`),
4. `108 (r² - 2 a₀²) = 0` (unit classical fibre-functor weight `d = 2`).

### 2.4 Exact Dual Statement (`SL₂(ℤ)` S-Duality + Amphicheiral Mirror Duality + Fibre Dual)
1. **Modular `SL₂(ℤ)` S-Duality (`root3_dual_sduality_reciprocity_identity`):** Under `τ ↦ -1/τ` (`β = ħ_q / (2π)`, `βDual = 2π / ħ_q`, `β · βDual = 1`), the perturbative expansion in `ħ_q` (`Vol(4₁)/ħ_q²`) is **S-dual** to the non-perturbative instanton sector `E_ħ = exp(-2π/ħ_q) = exp(-βDual)` via Dedekind's `η(-1/τ) = √(-iτ) η(τ)`. Over `[IsStrictOrderedRing R]`, `β · βDual = 1` enforces the exact self-dual AM-GM floor `β + βDual ≥ 2` (unique fixed point `β = 1`).
2. **Amphicheiral Orientation-Reversal Dual (`P(1 - z) = P(z)`):** Reversing orientation of `S³ \ 4₁` sends the tetrahedral shape parameter `z ↦ 1 - z`, leaving `P(z) = z² - z + 1` identically invariant. The induced involution on the alien-derivative Stokes automorphism forces `S_inst² = 1` (`S_inst ∈ {+1, -1}`), collapsing a continuous real parameter to a 2-element discrete sign!
3. **Tannakian Fibre-Functor Dual (Koide):** Dualizing from eigenvalue polynomials `u` to dimension states `d` on `Rep U_q(sl₂)` converts `KoideBalance` into the discrete choice `d = dim τ(V_{1/2}) = 2` vs. `d = dim_q(V_{1/2}) = [2]_q`.

### 2.5 Strangulation Pattern (Triple Rigidity Trap)
Formalized in `root3_strangulation_triple_lock`:
- **Trap 3A (Integer Cusp Multiplicity Pinch):** Non-triviality (`k ≥ 1`) + minimal single-electron excitation (`k ≤ 1`) strangles `k = 1`, locking `vacM = 12 m_e`.
- **Trap 3B (Cao–Meyerhoff + Thurston Volume Sandwich):** Cao–Meyerhoff lower bound (`2 v₃ ≤ Vol(K)` for every cusped hyperbolic 3-manifold) + Thurston upper bound (`Vol(K) ≤ 2 v₃` for any 2-tetrahedron connector) uniquely strangles **`Vol(K) = 2 v₃ = Vol(4₁)`**.
- **Trap 3C (Amphicheiral Stokes + Koide `q > 1` Wall):** `S² = 1` + strict screening (`m_scr < m_bare`) uniquely strangles **`S_inst = 1`**; simultaneously, the strict `q > 1` pivotal defect `(q² + 1)(q² - 1)² > 0` pushes pivotal `m_τ` to `1655.2 MeV` (**`-1352.24σ`** excluded by PDG 2024!), strangling the charged-lepton mass state onto classical `d = 2` (`r² = 2 a₀²`, `+0.437σ` PDG-24).

---

## Unified Blueprint — Roots 2, 4, & 5 (Handoff to `W2`, `W10`, `W12`)

### 3. Root 2: Continuum QFT / Infinite-Volume Balaban RG, Bloch-`B_3` Sign (`1/α`), & Cottingham (`Δm_np`)
1. **Literature Review & Ranked Attacks:**
   - *Infinite-Volume Multiscale RG:* Balaban (CMP 1984–1989) gauge-covariant block-spin RG and large-field stability; Dimock (RMP/JMP/AHP 2013–2022) modern reformulation for 3D/4D QED; Bauerschmidt–Brydges–Slade (2019) finite-range decomposition and polymer cluster expansions; Osterwalder–Seiler (1978) reflection positivity on lattice gauge theories.
   - *Two-Loop Sunset & Cottingham:* Bloch–Krein–Broadhurst (1995/2015) elliptic sunset motives and `B_3` modular sign; Cottingham (1963), Gasser–Leutwyler (1982), Walker-Loud–Carlson–Miller (PRL 2012), and Borsanyi et al. (BMW Science 2015) non-perturbative QCD+QED `Δm_np`.
   - *Ranked Attacks:* **(2A)** Bridge the `25.66×` finite-volume plateau gap (`t_*^{uncond} = 0.003573` vs. `t_phys`, audited in `2026-12-30-alpha-multiscale-sunset-and-block-spin.md`) by feeding the proved block-spin Schur complement (`root2_pullback_schur_complement_identity`) into a Dimock–Balaban polymer contraction induction; **(2B)** lock the `B_3` two-loop sign via reflection positivity of the sunset spectral function; **(2C)** bound the Cottingham subtraction function via dispersive Regge asymptotics + lattice BMW constraints.
2. **Maximum `QU`/`QOU` Pullback:** Exact scale-by-scale block-spin Schur-complement elimination `D_ff D_eff = D_ff D_cc - D_fc D_cf` + exact dispersive split `Δm_np = Δm_QED + Δm_QCD`.
3. **Exact Dual Statement:** **Osterwalder–Schrader / Legendre–Fenchel Dual** — passing from lattice link integrals to the dual generating functional of gauge-invariant Wilson loops (`W[C]`), where reflection positivity enforces positivity of the Källén–Lehmann spectral measure `ρ(s) ≥ 0` (locking the `B_3` loop sign and the elastic Cottingham contribution identically!).
4. **Strangulation Pattern (`root2_strangulation_balaban_contraction_and_cottingham`):**
   - **Balaban Contraction Invariant Ball:** Once a multiscale polymer norm satisfies `a_{k+1} ≤ c a_k + b` with `0 ≤ c < 1` and `(1 - c) a_* = b`, entering `a_0 ≤ a_*` locks `a_k ≤ a_*` uniformly for ALL `k → ∞` (`L → ∞`).
   - **Cottingham Proton-Stability Wall:** `Δm_QED < 0 < Δm_QCD` with `Δm_np > 0 ↔ -Δm_QED < Δm_QCD` (pinned between electromagnetic instability below and `u–d` isospin splitting above).

### 4. Root 4: Continuum Nuclear / Shell Reading (`H_QOU` → ETF + Strutinsky)
1. **Literature Review & Ranked Attacks:**
   - Lieb–Simon (Adv. Math. 1977) rigorous Thomas–Fermi limit; Lieb–Thirring (PRL 1975) kinetic-energy lower bounds; Kirzhnits (1957) & Brack–Guet–Håkansson (Phys. Rep. 1985) & Brack–Bhaduri (2003) Wigner–Kirkwood Extended Thomas–Fermi (`ħ⁰, ħ², ħ⁴`) expansion; Strutinsky (Nucl. Phys. A 1967/1968) shell-correction energy theorem; Ring & Schuck (1980) HFB/BCS/RPA; Möller–Nix–Myers–Świątecki FRDM (ADNDT 1995/2016).
   - *Ranked Attacks:* **(4A)** Apply Lieb–Simon + Lieb–Thirring semiclassical bounds directly to the single microscopic `H_QOU` (`#22088` + `#22106`, `13/13` microscopic accounting); **(4B)** derive an explicit upper bound on the Strutinsky second-order rearrangement term `c₂ (δρ)²` from QOU's finite-range Yukawa folding kernel (`⟨r²⟩_FCC = 6/m²`).
2. **Maximum `QU`/`QOU` Pullback:** Single microscopic Hamiltonian `H_QOU` with `0` ad-hoc terms (`#22088/#22106`), whose Wigner–Kirkwood `ħ`-expansion + 2-body residual correlations account for `13/13` terms up to the quadratic Strutinsky remainder `Etot - (E_ETF + δE₁) = c₂ (δρ)²` (`root4_pullback_strutinsky_second_order_identity`).
3. **Exact Dual Statement:** **Hohenberg–Kohn / Lieb Legendre–Fenchel Convex Dual** — `F[ρ] = sup_v (E[v] - ∫ v ρ)` and `E[v] = inf_ρ (F[ρ] + ∫ v ρ)`, replacing the `3A`-dimensional many-body wavefunction by a convex functional on 3D one-body densities `ρ(r)`!
4. **Strangulation Pattern (`root4_strangulation_variational_sandwich`):**
   - **Variational Sandwich:** Lieb–Thirring / Thomas–Fermi lower bound `E_TF` + Rayleigh–Ritz / HFB trial upper bound `E_trial` strangle `E_exact` (`E_TF ≤ E_exact ≤ E_trial`, pinching to `E_exact = E_TF` as the semiclassical gap `E_trial - E_TF → 0`), while Strutinsky's theorem forces the shell-correction mismatch to vanish at first order `O(δρ)`.

### 5. Root 5: QED Continuum Moment (`K = K_lit`) & Kashaev `ħ_q` Identification
1. **Literature Review & Ranked Attacks:**
   - *Bound-State QED Moments:* Bethe (1947) non-relativistic Lamb logarithm; Kroll–Pollock (1952); Erickson–Yennie (1965); Eides–Grotch–Shelyuto (Phys. Rep. 2001) analytic bound-state QED hierarchy; Jentschura–Czarnecki–Pachucki (2005) high-precision Bethe logarithms and two-loop binding corrections; Mohr–Taylor–Newell (CODATA).
   - *Kashaev Parameter & Quantum Dilogarithm:* Faddeev–Kashaev (1994) quantum dilogarithm `Φ_b(x)`; Kashaev (1997); Zagier (2007) dilogarithm function & Bloch–Wigner identities.
   - *Ranked Attacks:* **(5A)** Replace the external scalar `K = K_lit` by a self-contained Kramers–Kronig spectral integral over the exact QOU Coulomb Green's function (isolating the low-energy Bethe sum from the high-energy perturbative subtraction via cutoff cancellation); **(5B)** match Kashaev's `ħ_q = 1 - q⁻¹` to the semiclassical expansion parameter `ln q` of Faddeev's quantum dilogarithm `Φ_b` at leading order plus exact `O((ln q)²)` Bernoulli/Todd corrections.
2. **Maximum `QU`/`QOU` Pullback:** Cutoff-invariant moment decomposition `K = K_lo + K_hi` (`root5_pullback_dispersion_cutoff_invariance`) plus Kashaev parameter `ħ_q = 1 - q⁻¹` in the Habiro/Faddeev `q`-Pochhammer symbol `(q⁻¹; q⁻¹)_n`.
3. **Exact Dual Statement:**
   - **Kramers–Kronig Spectral Dispersion Dual:** Dualizes the virtual off-shell photon loop `K` into an integral over **real on-shell dipole absorption cross-sections** (`Im Σ(ω) ≥ 0` by optical theorem), guaranteeing strict positivity and monotonic convergence!
   - **Faddeev Modular Quantum-Dilogarithm Self-Duality:** `Φ_b(x)` is identically self-dual under `b ↔ b⁻¹` (`q = e^{iπ b²} ↔ \tilde{q} = e^{iπ b⁻²}`), unifying the perturbative `ħ_q` expansion with its non-perturbative `SL₂(ℤ)` dual (`Root 3`).
4. **Strangulation Pattern (`root5_strangulation_kashaev_pade_sandwich`):**
   - **Cutoff-Cancellation Lock:** `(K_lo + Δ) + (K_hi - Δ) = K_lo + K_hi` eliminates matching-scale ambiguity identically, while dispersion positivity bounds `K_lo` from below by finite-`N` partial sums and from above by the Thomas–Reiche–Kuhn / Bethe sum rule!
   - **Kashaev Padé–Harmonic Envelope:** For every `1 < q`, `(q + 1)(1 - q⁻¹) < 2(q - 1) < (q + 1)(q - 1)` strictly strangles `ln q` between its lower Kashaev step `ħ_q = 1 - q⁻¹`, its `[1/1]` Padé midpoint `2(q - 1)/(q + 1)`, and its upper step `q - 1`.

---

## Cross-Root Execution Roadmap (Prioritized by Formalization Feasibility)

1. **Immediate Tier (Purely Algebraic / Categorical / Discrete — Next Sprint):**
   - **Root 3 (Traps 3B & 3C):** Formalize the finite combinatorial 2-tetrahedron triangulation uniqueness for `4₁` (`Vol(4₁) = 2 v₃`) and amphicheiral Stokes sign lock (`S_inst = 1`).
   - **Root 1 (Attack 1B):** Formalize the GNS / Ocneanu Markov-state uniqueness theorem on `(TL_∞(q))^*` directly against `BridgeAAetherInstance.aetherTrace`, reducing Bridge A to a single scalar expectation check `τ(e₁) = [2]_q⁻¹`.
   - **Root 5 (Attack 5A):** Formalize the finite-`N` Bethe-logarithm lower/upper TRK dispersion sandwich in Lean + `85`-dps dual-engine evaluation of `K_lit`.
2. **Intermediate Tier (Convex Analysis & Spectral Theory — `W10` / `W12`):**
   - **Root 4 (Attacks 4A & 4B):** Formalize the Hohenberg–Kohn Legendre–Fenchel duality & Lieb–Thirring lower bound on `H_QOU` over Mathlib's `ConvexOn` / `L^p` APIs.
   - **Root 3 (Attack 3D):** Formalize Tannakian fibre-functor dimension selection (`dim τ(V_{1/2}) = 2` vs. `[2]_q`) to close `LeptonSchurWeylAmplitudeLockPremise`.
3. **Long-Horizon Analytic Frontier (`W2`):**
   - **Root 2 (Attack 2A):** Full gauge-covariant Dimock–Balaban multiscale polymer contraction in 4D to lift `t_*^{uncond}(L → ∞)` past `t_phys` (`25.66×` gap).

---

## Literature

1. K. Costello and O. Gwilliam, *Factorization Algebras in Quantum Field Theory*, Vols. 1–2, Cambridge University Press (2017, 2021).
2. D. Ayala and J. Francis, *"Factorization homology of topological manifolds,"* J. Topol. **8**, 1045–1084 (2015), `arXiv:1206.5522`.
3. V. F. R. Jones, *"Index for subfactors,"* Invent. Math. **72**, 1–25 (1983); *"Hecke algebra representations of braid groups and link polynomials,"* Ann. Math. **126**, 335–388 (1987).
4. H. Wenzl, *"Hecke algebras of type $A_n$ and subfactors,"* Invent. Math. **92**, 349–383 (1988).
5. N. Reshetikhin and V. G. Turaev, *"Invariants of 3-manifolds via link polynomials and quantum groups,"* Invent. Math. **103**, 547–597 (1991).
6. J. Lurie, *"On the classification of topological field theories,"* Current Developments in Mathematics **2008**, 129–280 (2009), `arXiv:0905.0465`.
7. S. Doplicher and J. E. Roberts, *"A new duality theory for compact groups,"* Invent. Math. **98**, 157–218 (1989); *"Why there is a field algebra with a compact gauge group describing the superselection structure in particle physics,"* Commun. Math. Phys. **131**, 51–107 (1990).
8. P. Deligne, *Équations Différentielles à Points Singuliers Réguliers*, Lecture Notes in Mathematics **163**, Springer (1970); T. Kohno, *"Monodromy representations of braid groups and Yang–Baxter equations,"* Ann. Inst. Fourier **37**, 139–160 (1987).
9. T. Balaban, *"Propagators and renormalization transformations for lattice gauge theories I–II,"* Commun. Math. Phys. **95**, 17–40 (1984); **96**, 223–250 (1984); *"Large field renormalization I–II,"* Commun. Math. Phys. **122**, 175–202, 355–392 (1989).
10. J. Dimock, *"The renormalization group according to Balaban I–III,"* Rev. Math. Phys. **25**, 1330010 (2013); J. Math. Phys. **54**, 092301 (2013); Ann. Henri Poincaré **15**, 2133–2175 (2014); *"Ultraviolet regularity for QED in $d = 3$,"* J. Math. Phys. **59**, 012301 (2018).
11. R. Bauerschmidt, D. C. Brydges, and G. Slade, *Introduction to a Renormalisation Group Method*, Lecture Notes in Mathematics **2242**, Springer (2019).
12. K. Osterwalder and E. Seiler, *"Gauge field theories on a lattice,"* Ann. Phys. **110**, 440–471 (1978).
13. S. Bloch, M. Kerr, and P. Vanhove, *"A Feynman integral via higher normal functions,"* Compos. Math. **151**, 2329–2375 (2015); D. Broadhurst, *"Feynman integrals, L-series and Kloosterman moments,"* Commun. Num. Theor. Phys. **10**, 527–569 (2016).
14. W. N. Cottingham, *"The neutron proton mass difference and electron scattering experiments,"* Ann. Phys. **25**, 424–432 (1963); A. Walker-Loud, C. E. Carlson, and G. A. Miller, Phys. Rev. Lett. **108**, 232301 (2012); Sz. Borsanyi et al. (BMW Collaboration), Science **347**, 1452–1455 (2015).
15. W. P. Thurston, *The Geometry and Topology of Three-Manifolds*, Princeton Lecture Notes (1979); C. Cao and G. R. Meyerhoff, *"The orientable cusped hyperbolic 3-manifolds of minimum volume,"* Invent. Math. **146**, 451–478 (2001); F. Guéritaud (with D. Futer), *"On canonical triangulations of once-punctured torus bundles and two-bridge link complements,"* Geom. Topol. **10**, 1239–1284 (2006).
16. R. M. Kashaev, *"The hyperbolic volume of knots from the quantum dilogarithm,"* Lett. Math. Phys. **39**, 269–275 (1997); H. Murakami and J. Murakami, *"The colored Jones polynomials and the simplicial volume of a knot,"* Acta Math. **186**, 85–104 (2001).
17. J. E. Andersen and R. Kashaev, *"A TQFT from quantum Teichmüller theory,"* Commun. Math. Phys. **330**, 887–934 (2014).
18. S. Garoufalidis and D. Zagier, *"Asymptotics of Nahm sums at roots of unity,"* Ramanujan J. **55**, 219–238 (2021); *"Knots, perturbative series and quantum modularity,"* SIGMA **19**, 062 (2023); K. Habiro, *"A unified Witten–Reshetikhin–Turaev invariant for integral homology spheres,"* Invent. Math. **171**, 1–81 (2008); J. Écalle, *Les Fonctions Résurgentes*, Publ. Math. Orsay (1981).
19. Y. Koide, Phys. Rev. D **28**, 252 (1983); R. Foot, `arXiv:hep-ph/9402242` (1994); J. Bichon, *"The representation category of the quantum group of a non-degenerate bilinear form,"* Commun. Algebra **31**, 4831–4851 (2003); P. Etingof and V. Ostrik, *"Finite tensor categories,"* Mosc. Math. J. **4**, 627–654 (2004).
20. E. H. Lieb and B. Simon, *"The Thomas–Fermi theory of atoms, molecules and solids,"* Adv. Math. **23**, 22–116 (1977); E. H. Lieb and W. E. Thirring, Phys. Rev. Lett. **35**, 687 (1975); M. Brack, C. Guet, and H.-B. Håkansson, Phys. Rep. **123**, 275–364 (1985); V. M. Strutinsky, Nucl. Phys. A **95**, 420 (1967); **122**, 1 (1968); P. Möller et al., ADNDT **109–110**, 1–204 (2016).
21. H. A. Bethe, Phys. Rev. **72**, 339 (1947); N. M. Kroll and F. Pollock, Phys. Rev. **86**, 876 (1952); M. I. Eides, H. Grotch, and V. A. Shelyuto, Phys. Rep. **342**, 63–261 (2001); U. D. Jentschura, A. Czarnecki, and K. Pachucki, Phys. Rev. A **72**, 062102 (2005); L. D. Faddeev and R. M. Kashaev, Mod. Phys. Lett. A **9**, 427 (1994); D. Zagier, *"The dilogarithm function,"* Frontiers in Number Theory, Physics, and Geometry II, Springer (2007).
