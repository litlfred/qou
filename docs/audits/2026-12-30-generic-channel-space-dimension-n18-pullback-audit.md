# Audit & Preregistration: Incremental Spatial-Channel Construction (`d = 1 → 5`) & Generic-QOU `N18` Root Pullback

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m28-channel-dim-n18-pullback-2026-12-30`
- **Mission:** Mission 28 (User Question #80 + Top-2 Open DAG Root `N18` Pullback) — Answering directly whether non-SM Quantum Observable Universes use Bring's curve or construct space incrementally one spatial channel at a time (`d = 1 → 2 → 3 → 4 → 5` spatial coordinates + `1` Reeb clock = `D = d + 1` spacetime, `N = d + 2` permutohedral $A_{d+1}^*$ coordinates), and pulling back the #2 open DAG root **`N18`** (mass-tower extensivity & normalised invariant trace, `18` downstream dependents) onto arbitrary `d`-channel QOUs.
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Direct Answer to User Question #80:**
  - **Yes — space is constructed channel-by-channel (`d = 1 → 2 → 3 → 4 → 5`), and Bring's surface $\Sigma_4$ (`N = 5`) is NOT the surface for generic $d \neq 3$ QOUs; it is specifically the `d = 3` slice of the exact `N = d + 2` permutohedral / $A_{d+1}^*$ lattice tower!**
  - Adding one spatial channel $d \mapsto d + 1$ adds one $A_{d+1}$ Cartan coordinate (`N = d + 2 → d + 3`), increases the $A_{d+1}^*$ coordination number by $+2$ (`Z(d) = 2(d + 2) = 6, 8, 10, 12, 14`), and obeys the exact permutohedral facet recursion `F(d + 1) = 2 F(d) + 2` (`F(d) = 2^{d+2} - 2 = 6, 14, 30, 62, 126`).
  - Five independent algebraic/physical obstructions uniquely select **`d = 3` (`N = 5`, Bring's surface)** for the Standard-Model QOU: (1) transverse photon/graviton helicity equality `2(d - 1) = (d + 1)(d - 2) ↔ d = 3` (`2 = 2`); (2) propagating graviton threshold `d ≥ 3`; (3) ambient 1-loop knotting codimension-2 lock `1 + 2 = d ↔ d = 3`; (4) minimal non-abelian rotation/spin group `SO(d)` (`dim SO(d) ≥ 3 ↔ d ≥ 3`, vs trivial `SO(1)` and abelian anyonic `SO(2)`); and (5) Ehrenfest–Kepler circular-orbit stability `(2 < d ∧ d < 4) ↔ d = 3`.

## Literature

Prior work in the repository and published mathematical-physics literature checked before derivation:

1. **Corpus & Landed Repository Sources (`origin/main`):**
   - `folio/quantum-observable-universe/introduction/intro-named-choices.md` (line 11): verbatim definition of root `:defterm[N18]` (extensivity over independent parts/levels, absorption of `N15`, `N17`, `N24`, classical vs quantum normalised trace `[2]_q / 2` vs `(q² + q⁻²)/[2]_q`, and exact `(2,1)` mixed-cable obstruction).
   - `folio/quantum-observable-universe/lean/MathlibExt/SlotFockTrace.lean`: exclusion Fock trace factorization `∏ (1 + x k_m)` over disjoint level sets.
   - `folio/quantum-observable-universe/lean/QOU/StandardModel/N18MixedCableRecouplingDefect.lean` and `docs/audits/2026-12-17-n18-mixed-cable-recoupling-defect.md`: exact spin-½ `(2,1)` mixed-cable recoupling defect `2 Tr(A F B F) - δ² Tr A Tr B = -(δ² - 2)(a_0 - a_1)(b_0 - b_1)`.
   - `docs/audits/2026-12-13-variational-bicomplex-on-the-aether.md` & `docs/audits/2026-12-05-mass-tower-choices-n18-n20-n25-attack.md`: `N18` trace narrowing and prime-piece additivity analysis.

2. **External Published Mathematical & Physical Literature:**
   - P. Ehrenfest, *In what way does it become manifest in the fundamental laws of physics that space has three dimensions?*, Proc. Amsterdam Acad. **20**, 200 (1917); *Welche Rolle spielt die Dreidimensionalität des Raumes in den Grundgesetzen der Physik?*, Ann. Phys. **366**, 440 (1920) (orbital stability `d < 4` & inverse-power attraction `d ≥ 3`).
   - F. R. Tangherlini, *Schwarzschild field in $n$ dimensions and the dimensionality of space problem*, Nuovo Cimento **27**, 636 (1963) (higher-dimensional Kepler & relativistic stability).
   - M. Tegmark, *On the dimensionality of spacetime*, Class. Quant. Grav. **14**, L69 (1997) (hyperbolicity, polarization, and stability taxonomy across `(d, t)`).
   - J. H. Conway and N. J. A. Sloane, *Sphere Packings, Lattices and Groups* (3rd ed., Springer, 1999), Ch. 4 & 21 ($A_n^*$ dual root lattices, coordination number `2(n + 1)`, and Voronoi permutohedron facet count `2^{n+1} - 2`).
   - E. C. Zeeman, *Unknotting combinatorial balls*, Ann. Math. **78**, 501 (1963); D. Rolfsen, *Knots and Links* (AMS Chelsea, 1976) (codimension-2 ambient knotting `1 + 2 = d ↔ d = 3`).
   - S. Weinberg, *The Quantum Theory of Fields, Vol. I* (Cambridge, 1995) (massless little group `ISO(d - 1)`: `d - 1` vector polarizations and `(d + 1)(d - 2)/2` symmetric traceless tensor polarizations).
   - J. M. Leinaas and J. Myrheim, *On the theory of identical particles*, Nuovo Cimento B **37**, 1 (1977) (abelian `SO(2)` anyons in `d = 2` vs non-abelian `SO(d)` spin in `d ≥ 3`).

## Exact Stage-`T2` Lean Companion & Preregistered Theorems

Companion Lean 4 file: [`GenericChannelSpaceDimensionAndN18PullbackBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Foundations/GenericChannelSpaceDimensionAndN18PullbackBridge.lean) (registered in `QOU.lean`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ`, fully kernel-checked Stage-`T2`).

1. **§1 Incremental Spatial-Channel Construction (`d = 1 → 2 → 3 → 4 → 5`, `D = d + 1`, `N = d + 2`):**
   - `channel_addition_step_invariants`: proves exact step laws `D(d+1) = D(d)+1`, `N(d+1) = N(d)+1`, `Z(d+1) = Z(d)+2`, `F(d+1) = 2 F(d)+2`, and `N(d) = 5 ↔ d = 3`.
   - `channel_ladder_d1_to_d5_concrete`: kernel-checked exact invariants across `d = 1..5`.
2. **§2 Five-Fold Algebraic Selection of `d = 3` (`N = 5` Bring Slice):**
   - `photon_graviton_polarization_uniqueness_d3`: proves `2(d - 1) = (d + 1)(d - 2) ↔ d = 3` (for `d ≥ 2`), `n_g(d) ≥ 1 ↔ d ≥ 3`, and `n_γ(d) ≥ 1 ↔ d ≥ 2`.
   - `ambient_knotting_and_nonabelian_spin_selection`: proves `1 + 2 = d ↔ d = 3` and `dim SO(d) ≥ 3 ↔ d ≥ 3`.
   - `ehrenfest_kepler_stability_unique_d3`: cleared `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` radial stiffness `(4 - d) L² > 0 ↔ d < 4` plus attraction `d > 2`, uniquely pinning `d = 3`.
3. **§3 Generic `d`-Channel Pullback of Root `N18` (`18` Downstream Dependents):**
   - `n18_d_channel_fock_factorization_and_extensivity`: exact incremental `Fin.snoc` product factorization `Z_{d+1} = Z_d * z_new` and additive cost extensivity `F(Z_d) = ∑_{i=1}^d F(Z_i)` for EVERY `d : ℕ`.
   - `n18_classical_vs_quantum_trace_gap_cleared`: exact cleared gap `2(q² + q⁻²) - [2]_q² = (q - q⁻¹)² = h² > 0` for every chiral QOU (`q ≠ q⁻¹`), showing the exact algebraic separation between the classical `N18` normalised trace `[2]_q / 2` and quantum trace `(q² + q⁻²)/[2]_q`.
   - `n18_multichannel_hook_defect_lift`: proves that on a `d`-channel product with `d - 1` scalar channels and one `(2,1)` mixed-cable hook cut, the `N18` recoupling defect `-(δ² - 2)(a_0 - a_1)(b_0 - b_1)` lifts verbatim and is strictly dimension-independent.
   - `n18_generic_d_channel_dispersion_and_causal_cone`: proves for ALL `d : ℕ` that (a) adding spatial channel `d + 1` adds `c² k_{d+1}²` preserving isotropic causal speed `c`, (b) the cleared 4th-order lattice dispersion defect satisfies `12(ω_cont² - ω_lat_quartic²) = c² a² ∑ k_i⁴ ≥ 0`, and (c) the bulk quantum-pressure Helmholtz–Yukawa recurrence factors on each channel as `(z - q)(z - q⁻¹) = 0`, giving exact `d`-channel Manhattan exponential additivity `∏ q^{-n_i} = q^{-∑ n_i}`.
4. **§4 Zero-Global-Instance Minimal Quarantine Premises (`fake_retirements = 0`):**
   - `N18SlotLogDetAndClassicalTracePremise` & `GenericDChannelContinuumLimitPremise` honestly quarantine the two irreducible non-algebraic choices without claiming false retirement.

## Certified 160/150-dps Dual-Engine Results (`6/6` Assertions, `2.635e-149` Parity)

- **Dual-Engine Parity (`FLINT arb 160 dps` vs `mpmath 150 dps`):** max relative difference **`2.63542 × 10⁻¹⁴⁹`** across `43` quantities (`0` quadrature calls, `0` AST float literals, `0` raw JSON floats).
- **Incremental Spatial-Channel Ladder (`d = 1 → 5`):**

| `d` (Space) | `D = d + 1` | `N = d + 2` | `A_{d+1}^*` Coord `Z` | Permutohedral Facets `F` | Photon `n_γ` | Graviton `n_g` | `dim SO(d)` | Ehrenfest `4 - d` | Bring `N = 5`? |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `1` | `2` | `3` | `6` | `6` | `0` | `0` | `0` (trivial) | `+3` (no `1/r^{d-2}`) | No |
| `2` | `3` | `4` | `8` | `14` | `1` | `0` | `1` (abelian anyons) | `+2` (log potential) | No |
| **`3`** | **`4`** | **`5`** | **`10`** | **`30`** | **`2`** | **`2`** | **`3` (`SO(3)`)** | **`+1` (stable `1/r`)** | **YES (unique)** |
| `4` | `5` | `6` | `12` | `62` | `3` | `5` | `6` (`SO(4)`) | `0` (collapse) | No |
| `5` | `6` | `7` | `14` | `126` | `4` | `9` | `10` (`SO(5)`) | `-1` (unstable) | No |

- **Generic-QOU `N18` Pullback Certified at Proton-Pinned `q_0`:**
  - Classical `N18` normalised trace mean `[2]_{q_0}/2 = 1.0054484333535611...` vs Quantum normalised trace mean `(q_0² + q_0⁻²)/[2]_{q_0} = 1.0163157754972912...` — exact gap `h_0²/(2[2]_{q_0}) = 0.0108673421437300...` (**`+1.0808%`** separation, cleared residual `0e-159`).
  - `(2,1)` mixed-cable weights `w_0 = 1/[2]_{q_0}² = 0.2472978867...`, `w_1 = [3]_{q_0}/[2]_{q_0}² = 0.7527021133...` (`w_0 + w_1 = 1`), generator defect `-(δ² - 2)δ² = -8.2641474839...` (dimension-independent across all `d ≥ 1`).
  - Bulk quantum-pressure gap `Q_0 = 0.0108968667...`, inverse correlation length `ln q_0 = 0.1043407203...`, lattice-to-continuum dispersion ratio `Q_0 / (ln q_0)² = 1.0009075781...`.
  - Exact `N18` incremental `d`-channel exclusion-Fock log extensivity, Helmholtz–Yukawa product Green's decay additivity, and 12-cleared quartic lattice dispersion verified to `0` residual across all `d = 1..5`.
