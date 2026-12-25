# Corpus-Wide Vacuum-Ring, Quadratic-Aether, and `QU`-vs-`QOU`-vs-`τ` Hypothesis Audit (Tranche 1)

- **Date:** `2026-12-17`
- **Issue:** `Part of #15401`
- **Epic / Beans / Milestone:** Epic `qou-dq3c` (`Vacuum-Ring / Quadratic-Extension / QU-vs-QOU-vs-τ Hypothesis Strangulation`), Bean `qou-ae2x` (Tranche 1 Classifier & Ratchet) + Bean `qou-64k5` (Foundational `V1`/`V2` Pullback Starter), Milestone `qou-ifwe`
- **Deliverables:**
  - Classifier & drain-only ratchet: `scripts/vacuum-aether-axiom-audit.py`
  - Drain-only baseline: `docs/audits/vacuum-aether-hypothesis-baseline.json`
  - Pre-transcription pullback starter: `folio/quantum-observable-universe/lean/QOU/PreTranscription/T2VacuumAetherHypothesisStrata.lean`

---

## 1. Corpus Hypothesis Census & Top-25 Pullback Ranking

### 1.1 Canonical Six-Stratum Pre-Archimedean Hierarchy

Every pre-Archimedean Lean 4 module under `folio/quantum-observable-universe/lean/QOU/` (excluding `QOU/Transcendental/`, which holds the isolated `T5` Archimedean completion layer) and every monograph statement `.md` block under `folio/quantum-observable-universe/` (paired with a `.ts` block manifest, excluding `*-proof.md`) is classified into the sharpest of six ordered hypothesis strata:

1. **`V0` (`T0`/`T1` Ring-Free Braided Monoidal / Vacuum Monoid $\mathrm{End}_{\mathcal{C}}(\mathbf{1})$ / Observable Quotient):** Pure braided monoidal category, rigid trace, link diagrams, or discrete combinatorics with `0` `[CommRing]`, `0` `QuantumUniverse`/`QuantumObservableUniverse` axiom bundles, and `0` `Module`/`Matrix`/`[Field]` structure.
2. **`V1` (`T2-Vacuum`, Pre-Chiral Vacuum Ring $(k, \delta)$):** Commutative ring `[CommRing k]` equipped with a closed-loop scalar $\delta \in k$, Chebyshev recurrences $s_n(\delta)$ and $u_n(\delta)$, Temperley–Lieb algebra $\mathrm{TL}_n(\delta)$, and bar-invariant polynomials in $\delta = q + q^{-1}$ and $h^2 = \delta^2 - 4$ — with **`0` chiral root $q$**, `0` `QU`/`QOU` axiom bundles, and `0` `Module`/`Matrix`/`[Field]`.
3. **`V2` (`T2-Aether`, Quadratic Aether Extension $k_q = k[x]/(x^2 - \delta x + 1)$):** Commutative ring with chiral root pair $(q, q^{-1})$ satisfying $q q^{-1} = 1$ and $q + q^{-1} = \delta$, sub-leading formal-group coordinate $\hbar_q = 1 - q^{-1}$, and Iwahori–Hecke skein algebra $H_n(k_q)$ — with `0` `QU`/`QOU` axiom bundles and `0` `Module`/`Matrix`/`[Field]`.
4. **`A1` (`QU` Axioms, Definition 2.3.2):** Invokes `QuantumUniverse` (frame coaction, symmetric Frobenius–Hopf truncations, or universal first-order differential calculus $\Omega^1 = \ker\mu$) without `QuantumObservableUniverse` rigidity/Haar-radical/volume-form axioms and without post-transcription $R\text{-Mod}$ coordinates.
5. **`A2` (`QOU` Axioms, Definition 3.1.1):** Invokes `QuantumObservableUniverse` (rigidity duals, non-degenerate Haar radical, adjoint observability $\mathrm{Ad}(A)$, or fundamental exterior-square volume isomorphism $\Lambda^2 V \cong \mathbf{1}_R$) prior to choosing a fibre functor $\tau : \mathcal{C} \to R\text{-Mod}$.
6. **`T3_T4` (Post-Transcription Fibre $\tau : \mathcal{C} \to R\text{-Mod}$):** Uses `Module`, `LinearMap`, `ModuleCat`, or `TensorProduct` (`T3`), or fixed-basis `Matrix` / `[Field]` / `[DivisionRing]` / `field_simp` (`T4`).

### 1.2 Measured Corpus Stratum Distribution (`2026-12-17`)

| Stratum | Description | Lean Modules (`T0..T4`) | Monograph Statement `.md` Blocks |
| :--- | :--- | ---: | ---: |
| **`V0`** | Ring-free braided monoidal / combinatorics (`T0`/`T1`) | `749` | `1,572` |
| **`V1`** | Pre-chiral vacuum ring $(k, \delta)$, Chebyshev, $\mathrm{TL}_n(\delta)$ | `1,415` | `123` |
| **`V2`** | Quadratic aether extension $k_q$, $(q, q^{-1})$, $\hbar_q$, $H_n(k_q)$ | `569` | `1,081` |
| **`A1`** | `QuantumUniverse` (Frobenius–Hopf, frame coaction, $\Omega^1 = \ker\mu$) | `14` | `57` |
| **`A2`** | `QuantumObservableUniverse` (rigidity, Haar radical, $\mathrm{Ad}(A)$, $\Lambda^2 V$) | `27` | `739` |
| **`T3_T4`** | Post-$\tau$ $R\text{-Mod}$ fibre (`T3 = 291`, `T4 = 1,049` in Lean) | `1,340` | `898` |
| **Total** | Pre-Archimedean corpus (`3,712` `Transcendental` `T5` Lean files skipped) | **`4,114`** | **`4,470`** |

### 1.3 Actionable Over-Hypothesis Debt Classes (`1,490` Distinct Files / Blocks in Baseline)

`scripts/vacuum-aether-axiom-audit.py` tracks four concrete over-hypothesis debt classes in `docs/audits/vacuum-aether-hypothesis-baseline.json` (keyed under `"files"` so both `vacuum-aether-axiom-audit.py --check` and `strangler-ratchet-diff.py` enforce monotonic non-growth per file and per debt class):

| Debt Class | Detector Semantics | Lean Files | Monograph `.md` Blocks | Total | Follow-Up Tranche |
| :--- | :--- | ---: | ---: | ---: | :--- |
| **`field_on_ring_algebra`** | `[Field]` / `[DivisionRing]` in non-`Transcendental` Lean, or `"of/over a field"` prose on polynomial/unit algebra (e.g. `aether-parameter-formal-group.md`) | `593` | `112` | **`705`** | `qou-64k5` (Ch 2–3), `qou-qdwi` |
| **`chiral_q_on_bar_even`** | `V2` Lean declarations taking $(q, q^{-1})$ or $q \in R^\times$ whose statement mentions only bar-invariant combinations ($q + q^{-1}$, $(q - q^{-1})^2$, $[n]_q$) and pulls back to `V1` $(k, \delta)$ | `18` | `0` | **`18`** | `qou-64k5`, `qou-qdwi` |
| **`overbundled_qou_axiom`** | Lean modules or monograph `.md` statements carrying `QuantumObservableUniverse` (`#def:quantum-observable-universe`) without invoking rigidity, Haar radical, $\mathrm{Ad}(A)$, or $\Lambda^2 V$ | `7` | `150` | **`157`** | `qou-vspd` (`QU`-vs-`QOU` split) |
| **`gratuitous_post_tau_fibre`** | `T3`/`T4` Lean modules using fixed-size `Matrix` or `Module` wrappers without genuine post-$\tau$ fibre invariants (`finrank`, `Module.rank`, `LinearMap.trace`, `TensorProduct.comm`, `ExteriorAlgebra`, `AlgHom`) | `1,148` | `0` | **`1,148`** | `qou-690z` (pre-$\tau$ vs post-$\tau$) |

### 1.4 Top-25 Highest-Leverage Pullback Targets

| Rank | Debt Class | Surface | Current | Target | Importers | Weight | Path | Tranche |
| ---: | :--- | :--- | :---: | :---: | ---: | ---: | :--- | :--- |
| 1 | `field_on_ring_algebra` | `lean` | `T3_T4` | `V1` | `50` | `2` | `QOU/Core/CutLimit.lean` | `qou-qdwi` |
| 2 | `gratuitous_post_tau_fibre` | `lean` | `T3_T4` | `V1` | `50` | `2` | `QOU/Core/CutLimit.lean` | `qou-690z` |
| 3 | `gratuitous_post_tau_fibre` | `lean` | `T3_T4` | `V2` | `45` | `20` | `QOU/Core/KohnoAssembly.lean` | `qou-690z` |
| 4 | `field_on_ring_algebra` | `lean` | `T3_T4` | `V2` | `43` | `2` | `QOU/MassTheory/KohnoComparison.lean` | `qou-qdwi` |
| 5 | `field_on_ring_algebra` | `lean` | `T3_T4` | `V1` | `26` | `1` | `QOU/Core/LawvereCut.lean` | `qou-qdwi` |
| 6 | `gratuitous_post_tau_fibre` | `lean` | `T3_T4` | `V1` | `26` | `1` | `QOU/Core/LawvereCut.lean` | `qou-690z` |
| 7 | `gratuitous_post_tau_fibre` | `lean` | `T3_T4` | `V2` | `17` | `266` | `QOU/BraidsAndKnots/NucleonWeightSpaceTwoTerm.lean` | `qou-690z` |
| 8 | `gratuitous_post_tau_fibre` | `lean` | `T3_T4` | `V2` | `16` | `12` | `QOU/Core/FiveTwoFormalGaussian.lean` | `qou-690z` |
| 9 | `field_on_ring_algebra` | `lean` | `T3_T4` | `V2` | `16` | `1` | `QOU/Core/FiveTwoFormalGaussian.lean` | `qou-qdwi` |
| 10 | `gratuitous_post_tau_fibre` | `lean` | `T3_T4` | `V2` | `15` | `4` | `QOU/MassTheory/GammaGammaWordSelection.lean` | `qou-690z` |
| 11 | `field_on_ring_algebra` | `lean` | `T3_T4` | `V2` | `15` | `1` | `QOU/MassTheory/GammaGammaWordSelection.lean` | `qou-qdwi` |
| 12 | `field_on_ring_algebra` | `monograph_md` | `T3_T4` | `V2` | `0` | `2` | `folio/quantum-observable-universe/quantum-observable-universes/substrate-self-duality.md` | `qou-64k5` |
| 13 | `field_on_ring_algebra` | `monograph_md` | `T3_T4` | `V2` | `0` | `1` | `folio/quantum-observable-universe/quantum-observable-universes/aether-parameter-formal-group.md` | `qou-64k5` |
| 14 | `overbundled_qou_axiom` | `monograph_md` | `T3_T4` | `V1`/`A1` | `0` | `1` | `folio/quantum-observable-universe/quantum-observable-universes/aether-coend-growth-and-tl-trace.md` | `qou-vspd` |
| 15 | `overbundled_qou_axiom` | `monograph_md` | `A2` | `V0`/`A1` | `0` | `1` | `folio/quantum-observable-universe/quantum-observable-universes/braid-action-tensor.md` | `qou-vspd` |
| 16 | `overbundled_qou_axiom` | `monograph_md` | `A2` | `A1` | `0` | `1` | `folio/quantum-observable-universe/quantum-observable-universes/categorical-dirac-operator-remark.md` | `qou-vspd` |
| 17 | `overbundled_qou_axiom` | `monograph_md` | `A2` | `A1` | `0` | `1` | `folio/quantum-observable-universe/quantum-observable-universes/categorical-fourier-peter-weyl.md` | `qou-vspd` |
| 18 | `overbundled_qou_axiom` | `monograph_md` | `A2` | `A1` | `0` | `1` | `folio/quantum-observable-universe/quantum-observable-universes/categorical-fourier-transform-unique-invariance.md` | `qou-vspd` |
| 19 | `overbundled_qou_axiom` | `monograph_md` | `T3_T4` | `A1` | `0` | `1` | `folio/quantum-observable-universe/quantum-observable-universes/categorical-hamiltonian.md` | `qou-vspd` |
| 20 | `chiral_q_on_bar_even` | `lean` | `V2` | `V1` | `11` | `1` | `QOU/StandardModel/ElectroweakBringSchwingerBridge.lean` | `qou-64k5` |
| 21 | `chiral_q_on_bar_even` | `lean` | `V2` | `V1` | `3` | `2` | `QOU/StandardModel/WeakDecayKMSPassivityAndCouplings.lean` | `qou-qdwi` |
| 22 | `chiral_q_on_bar_even` | `lean` | `V2` | `V1` | `2` | `1` | `QOU/Core/QWalkDoobTransform.lean` | `qou-64k5` |
| 23 | `chiral_q_on_bar_even` | `lean` | `V2` | `V1` | `2` | `1` | `QOU/Nuclear/NeutronStaticReading.lean` | `qou-qdwi` |
| 24 | `chiral_q_on_bar_even` | `lean` | `V2` | `V1` | `2` | `1` | `QOU/StandardModel/HiggsCupCapChannel.lean` | `qou-qdwi` |
| 25 | `chiral_q_on_bar_even` | `lean` | `V2` | `V1` | `1` | `2` | `QOU/Nuclear/FccGamowTellerSelection.lean` | `qou-qdwi` |

*(In addition, the `7` Lean `overbundled_qou_axiom` targets — `QOU/Units/CategoricalActionUnits.lean`, `QOU/Core/QuantumGroupRepBridge.lean`, `QOU/FluidDynamics/KmsViscosityDerived.lean`, `QOU/Nuclear/FccLatticeEmergence.lean`, `QOU/QuantumObservableUniverses/DynamicLocalizationAndFrameCoend.lean`, `QOU/Cosmology/DarkEnergyTraceConstraint.lean`, and `QOU/Gravity/CosmologicalConstant.lean` — are queued directly for `qou-vspd`.)*

---

## 2. Foundational Pre-Transcription Pullback Module (`T2VacuumAetherHypothesisStrata.lean`)

`folio/quantum-observable-universe/lean/QOU/PreTranscription/T2VacuumAetherHypothesisStrata.lean` establishes the pure `[CommRing]` pullback target for `qou-64k5` (`0` `sorryAx`, `0` custom axioms, `0` `[Field]`/`field_simp`/`Matrix`/`Module`/`LinearMap`/`ModuleCat`/`TensorProduct`/`ℝ`/`ℂ`, `0` `pre-transcription-audit.py` zone violations, `0` self-debt in `vacuum-aether-hypothesis-baseline.json`):

1. **Pre-Chiral Vacuum Ring $(K, \delta)$ (`V1`, Zero Chiral Root $q$):**
   - Defines Chebyshev polynomials `chebS δ : ℕ → K` ($s_0 = 2, s_1 = \delta, s_{n+2} = \delta s_{n+1} - s_n$) and `chebU δ : ℕ → K` ($u_0 = 0, u_1 = 1, u_{n+2} = \delta u_{n+1} - u_n$) over **any** `[CommRing K]`.
   - Proves `chebU_cassini` ($u_{n+1}(\delta)^2 - u_n(\delta) u_{n+2}(\delta) = 1$), `chebS_succ_eq_chebU_sub` ($s_{n+1}(\delta) = u_{n+2}(\delta) - u_n(\delta)$), and `vacuum_ring_chebyshev_and_observables` ($u_2 = \delta$, $u_3 = \delta^2 - 1 = h^2 + 3$, $u_4 = \delta(\delta^2 - 2)$, palindromic Borromean core $3 - (\delta^2 - 4)^2(\delta^2 - 1) = 3 - (h^2)^2 u_3$, Higgs Plancherel-to-Coleman–Weinberg identity $2 u_3 - (u_3 + 3) = \delta^2 - 4$, and classical $\delta = 2$ boundary values).
2. **Quadratic Aether Extension `AetherExt K δ` (`V2`, $K[x]/(x^2 - \delta x + 1)$ on `K × K`):**
   - Constructs `[CommRing (AetherExt K δ)]` directly on coordinate pairs $\langle a, b \rangle$ representing $a + b x$ (`0` `Module` or `LinearMap` imports, staying strictly inside the `QOU/PreTranscription/T2*` zone ceiling), base embedding `ofBase K δ : K →+* AetherExt K δ`, fundamental roots `qRoot δ = ⟨0, 1⟩` and `qiRoot δ = ⟨δ, -1⟩`, and Galois deck involution `deck K δ : AetherExt K δ →+* AetherExt K δ` (`aetherExt_defining_relations_and_deck`).
   - Proves the universal specialization and uniqueness theorem `liftAetherExt_spec_and_unique` for any `[CommRing R]` with $q \cdot q_i = 1$ and $q + q_i = f(\delta)$, together with `cheb_pullback_specialization` ($s_n(q + q_i) = q^n + q_i^n$, $u_n(q + q_i) = \sum_{j=0}^{n-1} q^{n-1-j} q_i^j$, and $(q - q_i) u_n(q + q_i) = q^n - q_i^n$).
3. **Multiplicative Formal-Group Law Pulled Back from `[Field]` to `[CommRing R]` (`aether-parameter-formal-group` Pullback):**
   - `aether_formal_group_law_commRing` proves for **any** units $q q_i = 1$ and $q' q_i' = 1$ in `[CommRing R]` (with $\hbar(q_i) = 1 - q_i$) that $(q q')(q_i q_i') = 1$, $\hbar(q_i q_i') = \hbar(q_i) + \hbar(q_i') - \hbar(q_i)\hbar(q_i')$, $q(1 - \hbar(q_i)) = 1$, and $q(q + q_i - 2) = (q - 1)^2$ (plus its universal specialization in `AetherExt K δ`), removing the `[Field]` hypothesis of Rank-13 target `aether-parameter-formal-group.md`.
4. **Explicit `V1`-vs-`V2` and Pre-$\tau$-vs-Post-$\tau$ Algebraic Separation Witnesses:**
   - `v1_v2_and_post_tau_rank_separation` proves over `AetherExt ℤ δ` that `deck ℤ δ` fixes every `V1` scalar `ofBase ℤ δ c` while `qRoot δ ≠ qiRoot δ` and `hbarCoord (qiRoot δ) ≠ hbarCoord (qRoot δ)` (`V1` does not determine `V2` chirality), and exhibits two models sharing the identical `(ℤ, δ, qRoot δ)` `V2` algebra with distinct post-$\tau$ fibre ranks $n = 2$ ($\binom{2}{2} = 1$) and $n = 3$ ($\binom{3}{2} = 3 \ne 1$).

---

## 3. Literature Checked

1. **F. W. Lawvere (1963)**, *Functorial Semantics of Algebraic Theories*, Proc. Natl. Acad. Sci. USA **50**(5), 869–872 — functorial separation between presentation-free algebraic theories (here pre-fibre `V0`–`A2`) and set/module-valued models (`τ : C → R-Mod`).
2. **B. Toën & M. Vaquié (2009)**, *Au-dessous de $\mathrm{Spec}\,\mathbb{Z}$*, J. K-Theory **3**(3), 437–500 — algebraic geometry and monoidal Descent below $\mathrm{Spec}\,\mathbb{Z}$ (`V0` braided monoidal endomorphism monoids prior to base-ring enrichment `V1`).
3. **A. Bruguières (2000)**, *Catégories prémodulaires, modularisations et invariants des variétés de dimension 3*, Math. Ann. **316**(2), 215–236 — premodular ribbon categories over commutative rings and separation of categorical trace invariants from modularizable fibre realisations.
4. **P. Bressler, R. Nest, & B. Tsygan (2002)**, *Riemann–Roch theorems via deformation quantization. I, II*, Adv. Math. **167**(1), 1–25 and 26–73 — formal-group and deformation-parameter ring structures prior to field localization.
5. **P. Etingof, S. Gelaki, D. Nikshych, & V. Ostrik (2015)**, *Tensor Categories*, Mathematical Surveys and Monographs **205**, American Mathematical Society (§2.10, §4.2, §5.3) — separation between pivotal/spherical/braided monoidal axioms (`A1`/`A2`) and fibre functors (`T3_T4`).
6. **C. Kassel (1995)**, *Quantum Groups*, Graduate Texts in Mathematics **155**, Springer-Verlag (Ch. XII & XIV) — Laurent-ring vs Chebyshev vacuum-ring presentations of Temperley–Lieb and Iwahori–Hecke skein algebras over arbitrary commutative rings (`V1` vs `V2`).
