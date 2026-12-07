# Audit: Constructive Algebra Package D (`qou-mq3p` Slices 2 & 3 + `qou-9d8p` under `qou-dk7p`)

**Date:** 2026-12-01  
**Beans:** `qou-mq3p` (Slices 2 & 3), `qou-9d8p`, `qou-dk7p`  
**Transcendental Boundary Impact:** `+0` new outside-boundary modules  
**Tier-A / Reservoir Boundary (`BP008`):** `0` `QOU.*` upward imports in `MathlibExt/` (`+0` `community_to_qou_cut_edges`)

---

## 1. Constructive Riemann–Roch, Global Residue-Sum-Zero & Dart-Map Riemann–Hurwitz (`MathlibExt/RiemannRochRationalAndGlobalResidueZero.lean`)

Strict `[Field K]` generality (`0` `ℝ`, `0` `ℂ`, `0` `NormedSpace`, `0` `Classical.choose`, `0` `QOU.*` imports):

1. **Constructive Divisors & Riemann–Roch on $\mathbb{P}^1(K) = K \sqcup \{\infty\}$:**
   - `P1Point K := Option K`, `P1Divisor K := P1Point K →₀ ℤ`, `divDeg D`, and `canonicalDivP1 K := Finsupp.single none (-2)` (`divDeg = -2`).
   - Explicit unit multiplier `divisorShiftUnit D : (RatFunc K)ˣ` and constructive `K`-submodule `rrSpace D ≤ RatFunc K`.
   - Constructive linear equivalence `rrSpaceEquivFin D : rrSpace D ≃ₗ[K] (Fin (degBoundNat D) → K)`, proving exact dimension `finrank_rrSpace : Module.finrank K (rrSpace D) = Int.toNat (divDeg D + 1)` and **exact Riemann–Roch (`riemann_roch_P1`)**:
     $$(\mathrm{finrank}_K\;L(D) : \mathbb{Z}) - (\mathrm{finrank}_K\;L(K_{\mathbb{P}^1} - D) : \mathbb{Z}) = \mathrm{divDeg}\;D + 1.$$
2. **Constructive `RatFunc K` Residues & Global Residue-Sum-Zero:**
   - Computable Cauchy-recurrence Laurent residue `resAt : K → RatFunc K → K` (`resAtLinear`) and infinity residue `resInfty : RatFunc K → K` (`resInftyLinear`), proved scale-invariant and `K`-linear over every field `K`.
   - Bezout partial-fraction decomposition `mem_polarSubmodule_of_denom_dvd` and **Global Residue-Sum-Zero (`sum_resAt_add_resInfty_eq_zero`)**:
     $$\sum_{p \in S} \mathrm{resAt}\;p\;f + \mathrm{resInfty}\;f = 0.$$
   - Constructive `[Field K]` period-residue carrier `AlgSWPeriodResidue K k` (`algSWPeriodOfRatFunc`, `algSWPeriod_eq_zero_of_all_poles_enclosed`, `algSWPeriod_bipolar_subcontour_ne_zero`), paired with genuine non-toy inhabitants `swPeriodResidueOfResidues` and `swPeriodResidueBipolarFull` of `QOU.Brings.SWPeriodResidue` (`brings-surface/sw-period-residue-sum.lean:61`).
3. **Combinatorial Dart-Map Riemann–Hurwitz:**
   - `FiniteDartMap.dartMap_riemann_hurwitz` ($\chi_{\mathrm{top}} = d\,\chi_{\mathrm{bot}} - R_{\mathrm{tot}}$ and $2g_{\mathrm{top}} - 2 = d(2g_{\mathrm{bot}} - 2) + R_{\mathrm{tot}}$).

---

## 2. Cellular Hodge Decomposition, Exact Rational Half-Turn Gauss–Bonnet, & `ℚ[i]` Dolbeault Split (`MathlibExt/CellularHodgeAndDolbeaultSplit.lean`)

Strict `0` `ℝ`, `0` `ℂ`, `0` `Real.pi`, `0` `NormedSpace`, `0` `QOU.*` imports:

1. **Orthogonal Hodge Decomposition over `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`ℚ`):**
   - `CellularCochain2 K V E F`: coboundaries `d0`, `d1` (`d1 ∘ d0 = 0`), transposed formal adjoints `d0Adj`, `d1Adj`, and `laplacian1 = d0 ∘ d0Adj + d1Adj ∘ d1`.
   - `mem_ker_laplacian1_iff` (`Δ₁ ω = 0 ↔ d1 ω = 0 ∧ d0* ω = 0`), pure rank-nullity orthogonal complement splitting `sup_dotOrthogonal_eq_top`, and **`cellular_hodge_decomposition`**:
     $$C^1 = \mathrm{im}(d_0) \oplus \ker(\Delta_1) \oplus \mathrm{im}(d_1^*).$$
   - Dart-level cochain exactness `dartCoboundary1_comp_dartCoboundary0` ($d_1 \circ d_0 = 0$) on every combinatorial ribbon map `(D, σ, α)` via face-cycle telescoping.
2. **Combinatorial Gauss–Bonnet in Exact Rational Half-Turns (`combinatorial_gauss_bonnet_rat`):**
   - $\mathrm{totalVertexCurv}\;\sigma\;\theta + \mathrm{totalFaceCurv}\;\sigma\;\alpha\;\theta = \chi(D, \sigma, \alpha) \in \mathbb{Q}$ for every rational corner-angle assignment $\theta : D \to \mathbb{Q}$.
3. **`ℚ[i]` (`GaussianRat`) Dolbeault Split & `[CommRing R]` `AlgQHarmonicForm`:**
   - Explicit choice-free `[Field GaussianRat]` (`ℚ[i]`), 2D Hodge star `hodgeStar2D` (`⋆² = -1`), chiral involution `chiralStarLin` (`(-i ⋆)² = +1`), Dolbeault projectors `proj10`, `proj01` (`dolbeault_projector_identities`, `dolbeault_harmonic_split`), and `cellularAlgQHarmonicForm`.

---

## 3. `QOU` Model-Carrier Bridges (`ConstructiveRRAndCellularHodgeBridge.lean` & `ConstructiveRRAndHodgeRealisations.lean`)

1. **`QOU/BringsSurface/ConstructiveRRAndCellularHodgeBridge.lean` (`0` `ℝ`, `0` `ℂ`):**
   - Packages `QOU.BringRegularMap` as `bringDartMap` and discharges `QOU.MassTheory.BringsRiemannHurwitzContext` constructively (`bringDartMapHurwitzContext`, `bringDartMap_riemann_hurwitz_derived`).
   - Evaluates exact rational Gauss–Bonnet on Bring's $\{5, 4\}$ map at $\theta = \frac{1}{2}$ (`bringRegularMap_gauss_bonnet_right_pentagon`: vertex curvature $0$, face curvature $-6 = \chi(\Sigma_4)$).
   - Provides genuine non-toy inhabitants of `QOU.HodgeInvolution` (`cellularHodgeInvolution`, `bringCellularHodgeInvolution`) and `QOU.CatHodgeInvolution` (`cellularCatHodgeInvolution`, `bringCatHodgeInvolution` in `ModuleCat GaussianRat`; `catHodge_isSelfDual_iff_proj10`).
2. **`QOU/Transcendental/MathlibExt/ConstructiveRRAndHodgeRealisations.lean` (inside `QOU/Transcendental/`):**
   - Specializes `AlgSWPeriodResidue ℂ` (`complexRatFuncSWPeriod`) and `cellularAlgQHarmonicForm ℚ` along $\mathbb{Q} \to \mathbb{R}$ to genuinely instantiate `QOU.QHarmonicForm`, `QOU.Boson`, and `QOU.Fermion` (`cellularQHarmonicFormReal`, `cellularBosonReal`, `cellularFermionReal`).

---

## 4. `qou-9d8p` Audit & Choice-Free Constructive Upgrades

Inventory of `Classical.choose` / `.choose` outside `QOU/Transcendental/` (excluding fenced sibling files):

| File | Previous `Classical.choose` / `.choose` | Action Taken |
|---|---|---|
| `QOU/BraidsAndKnots/JimboGLWeyl.lean` | `blockE := Classical.choose (heckeProduct_surjective ...)` | **Eliminated (`0` `Classical.choose`):** replaced `blockE` with the explicit $\mathbb{Q}(q)$ Murphy–Lagrange projector `ExplicitCentralIdempotentGeneral.proj q m t` (`= jmProjIn q (Hecke.σ K q q⁻¹ m) (contentVec t)`). |
| `QOU/MassTheory/InterfaceVertexArity.lean` | `Classical.choose_spec (response_oneBody_of_junctionFactorisation ...)` | **Eliminated (`0` `Classical.choose`):** replaced by explicit constructive trace-ratio function `junctionRightRatio tRb tR0 b := tRb b / tR0 b`. |
| `BraidKnotOctonion/BraidClosure.lean` | `noncomputable def leaderOf := (exists_leader f p).choose` | **Eliminated (`0` `.choose`, promoted to computable `def`):** replaced by `((p :: walk f p n).toFinset).min'`. |
| `Float` across `folio/quantum-observable-universe/lean/` | Previously 3 files (`QuotientIdeal`, `IsotopeRecord`, `SixTermPerDerivationWeights`) | Verified **already `0` `Float` declarations** on `origin/main` (only 2 historical docstring mentions remain). |
| Remaining non-model / sibling-fenced sites (`KZHolonomy/*`, `PL*`, `CechH2Colimit*`, `RothSelection`, `StandardPart` / `Conjectures` surreal/analytic limits) | Tracked under `qou-ywyq`, `qou-hypr`, and Diophantine/Čech proof internals | Left untouched per sibling-fence and epic `qou-dk7p` item boundaries. |
