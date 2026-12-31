# Audit: Track-2 Pillar 1B — First-Principles Generic-QOU Discrete-Symmetry (`ℤ₂` Inversion, `C`, `P`, `T`, and `CPT`) Exhaustion & Exact Fate of Unwanted Odd/CP Operators

- **Date:** 2026-12-30
- **Lean 4 Companion (Stage `T2`):** [`GenericQOUDiscreteSymmetryCPTAndUnwantedOperatorExhaustionBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Foundations/GenericQOUDiscreteSymmetryCPTAndUnwantedOperatorExhaustionBridge.lean) (`QOU.Foundations.GenericQOUDiscreteSymmetryCPTAndUnwantedOperatorExhaustionBridge`)
- **Dual-Engine Certified Probe:** [`generic_qou_discrete_symmetry_cpt_exhaustion_probe.py`](../../computations/foundations/generic_qou_discrete_symmetry_cpt_exhaustion_probe.py)
- **Witness Artifact:** [`generic-qou-discrete-symmetry-cpt-exhaustion.witness.json`](../../computations/foundations/generic-qou-discrete-symmetry-cpt-exhaustion.witness.json)
- **Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `measurement_based_pass_fail_gates = 0`, `quadrature_calls = 0`, dual `135`-dps `python-flint` (`flint.arb`, `460`-bit balls) + `125`-dps `mpmath` + exact SymPy (`85`-dps witness output, zero raw JSON floats).

---

## 1. Executive Summary & Generic-QOU First Architecture

Following directly on the Pillar 1 Molien/Chevalley operator exhaustion (`PR #22094`), which showed that **every** generic QOU simplex lattice `A_d^*` (`d ≥ 2`) forces an unwanted cubic Lorentz-violating invariant `e_3` and **every** multi-factor gauge group forces `n_simple - 1` unwanted Strong-CP angles `θ̄_a`, this audit establishes the complete first-principles **discrete-symmetry (`ℤ₂` inversion, `C`, `P`, `T`, and `CPT`) exhaustion** for generic QOU `(d, r_V, r_W, N_g, q > 1)` FIRST, recovering the Standard Model `(4, 3, 2, 3)` and `SU(7)_dark` as corollarial specializations.

Every theorem is proved unconditionally over `[Ring A]`, `[CommRing R]`, or `[LinearOrder R] [IsStrictOrderedRing R]`, while the dynamical IR mechanisms (lattice orientation averaging / `V ↔ V^*` pairing for `P_lat`, and continuum matching of the real-`q` Strong-CP lock) remain explicitly quarantined inside an uninstantiated Tier-2 premise class (`DiscreteSymmetryIRQuarantinePremise`, `fake_retirements = 0`).

---

## 2. Complete `ℤ₂³` Action Table & Noncommutative `q`-Plane `CPT` Exactness

### 2.1 Universal `A_d^*` Central-Inversion Parity Law (ALL `d : ℕ`, ALL `k : ℕ`)
In [`generic_aDStar_power_sum_central_inversion`](../../folio/quantum-observable-universe/lean/QOU/Foundations/GenericQOUDiscreteSymmetryCPTAndUnwantedOperatorExhaustionBridge.lean), we prove for **every** dimension `d : ℕ` and **every** degree `k : ℕ` on the `(d + 1)` simplex coordinates that spatial/lattice central inversion `P_lat : x ↦ -x` transforms the Newton power-sum generators as
$$p_k(-x) = \sum_{i=0}^{d} (-x_i)^k = (-1)^k \sum_{i=0}^{d} x_i^k = (-1)^k p_k(x).$$
Combined with `neg_one_pow_even_and_odd` and `odd_invariant_strictly_vanishes`, `P_lat`-invariance strictly annihilates EVERY odd-degree lattice operator (`e_3, e_5, e_7, ... → 0`) across ALL dimensions `d ≥ 2` while preserving every even-degree operator (`e_2, e_4, e_6, ...`).

### 2.2 Noncommutative `q`-Plane `CPT` Exactness vs. Bare `T_rev` Breaking (`[Ring A]`)
On QOU's fundamental noncommutative `q`-plane `y * x = q * x * y` (with central invertible `q`, `q * q⁻¹ = 1`):
- **Bare Reeb-clock reversal `T_rev` (`q ↦ q⁻¹` without order reversal):** forces `(q - q⁻¹) * (x * y) = 0` (`bare_t_reversal_forces_q_minus_qi_annihilator`). At proton-anchored `q_0 = 1.10997858...`, the breaking amplitude is `q_0 - q_0⁻¹ = 0.20906030...` (`18.835%` relative to `q_0`), proving that `T_rev` alone is broken for every real `q > 1`!
- **Combined `CPT` anti-automorphism (`order reversal (a b)^Θ = b^Θ a^Θ` + `q ↦ q⁻¹`):** maps `y * x = q * x * y` to `x^Θ y^Θ = q⁻¹ y^Θ x^Θ ⇔ y^Θ x^Θ = q x^Θ y^Θ` (`noncommutative_qplane_cpt_exact_invariance`), with exact involutivity `(CPT)² = id` (`noncommutative_qplane_cpt_involutive`) for ALL real `q > 1` and ALL `(d, r_V, r_W, N_g)`!

---

## 3. Exhaustive Operator-Fate Classification: Killed vs. Preserved

| Operator Class | `C` | `P` / `P_lat` | `T` | `CP` | `CPT` | Exact Fate & Mechanism |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **`A_d^*` odd lattice invariants (`e_3, e_5, ...`, all `d ≥ 2`)** | `+1` | `-1` | `+1` | `-1` | `-1` | **KILLED by `P_lat` (`S_{d+1} × ℤ₂`)**; unavoidable under bare `S_{d+1}` (`0.097%–0.098%` Hilbert weight at `t = ℏ_q`) |
| **`A_d^*` even lattice invariants (`e_2, e_4, ...`)** | `+1` | `+1` | `+1` | `+1` | `+1` | **PRESERVED**: `e_2` isotropic + `e_4` `O((E/M_P)²)` dispersion |
| **Strong-CP `θ_a F_a \tilde F_a` (`n_simple - 1` physical)** | `+1` | `-1` | `-1` | `-1` | `+1` | **NOT killed by `CPT`** (`sCPT = +1`); **KILLED by real-`q` orientation** (`sCP = -1` ⇒ `θ̄_3 = 0` in SM; `θ̄_3 = θ̄_7^{dark} = 0` in SM × `SU(7)_dark`) |
| **Chiral `SU(r_W)_L` weak vertex (`2 P_L = 1 - χ`)** | Violated | Violated | Preserved | Preserved | **EXACT** | **NOT killed by `C` or `P`** (`chiral_projection_maximal_parity_flip`: `2 P_L(-χ) = 2 P_R(χ)`, `2 P_R - 2 P_L = 2 χ ≠ 0`) |
| **CKM Jarlskog quark CP phases `N_CP(N_g)`** | Violated | Violated | Violated (`N_g ≥ 3`) | Violated (`N_g ≥ 3`) | **EXACT (all `N_g`)** | **KILLED ONLY for `N_g ≤ 2`**; **SURVIVES uniquely minimally at `N_g = 3`** (`N_CP = 1`) |

### 3.1 Dispersion Suppression of Unwanted Cubic `e_3` (`lattice_cubic_elimination_strict_suppression`)
Killing `e_3` via `P_lat` reduces lattice Lorentz violation from `O(E/M_P)` to `O((E/M_P)²)` (extra suppression `E/M_P < 1`):
- At `E = 31 GeV` (Fermi-LAT GRB 090510, which excludes `O(E/M_P)` up to `M_{QG,1} > 7.6 M_P`): `e_3 ~ 2.54 × 10⁻¹⁸` → surviving `e_4 ~ 6.45 × 10⁻³⁶`!
- At `E = 10 TeV` (LHC): `e_3 ~ 8.19 × 10⁻¹⁶` → surviving `e_4 ~ 6.71 × 10⁻³¹`!
- At `E = 100 EeV` (UHECR): `e_3 ~ 8.19 × 10⁻⁹` → surviving `e_4 ~ 6.71 × 10⁻¹⁷`!

### 3.2 Exact Generic `N_g` CKM & Majorana CP-Phase Census (`generic_ng_ckm_and_majorana_phase_identities`)
From `U(N_g)` parameter conservation `N_g(N_g - 1) + (N_g - 1)(N_g - 2) + 2(2 N_g - 1) = 2 N_g²`:

| Generations `N_g` | `U(N_g)` Real Params | Euler Angles `N_g(N_g-1)/2` | CKM Dirac CP Phases `(N_g-1)(N_g-2)/2` | Majorana Total CP Phases `N_g(N_g-1)/2` | Quark CP Violation? |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `1` | `1` | `0` | **`0`** | `0` | Impossible |
| `2` | `4` | `1` | **`0`** | `1` | Impossible |
| **`3` (SM)** | **`9`** | **`3`** | **`1` (unique minimal!)** | **`3`** | **YES (`25%` of physical CKM params)** |
| `4` | `16` | `6` | `3` | `6` | YES (`33.3%`) |
| `5` | `25` | `10` | `6` | `10` | YES (`37.5%`) |
| `6` | `36` | `15` | `10` | `15` | YES (`40.0%`) |

---

## 4. Honest Quarantine (`fake_retirements = 0`) & Verification Gates
- **Quarantined IR Mechanisms:** (1) dynamical IR lattice orientation averaging / `V ↔ V^*` pairing enforcing `P_lat` (`S_{d+1} × ℤ₂`) over bare single-simplex orientation breaking; (2) continuum non-perturbative realization of real-`q` Strong-CP orientation lock (`θ̄_a = 0`).
- **Lean 4 `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`
- **`lean-best-practices-lint.py --fail-on minor`**: `critical=0, major=0, minor=0`
- **Dual-engine `135/125`-dps FLINT + mpmath**: `32` quantities, `0` SymPy defects, `max_rel_diff = 8.20 × 10⁻¹²⁴`, `max_arb_rad = 2.61 × 10⁻¹³⁵`, `0` raw JSON floats
- **`nonexact-compute-audit.py`**: `{}` | **`ruff check`**: pass | **`literature-first-check.py --base origin/main`**: `EXIT 0`

---

## Literature

1. **G. Lüders**, "On the Equivalence of Invariance under Time Reversal and under Particle-Antiparticle Conjugation for Relativistic Field Theories," *Dan. Mat. Fys. Medd.* **28**, 5 (1954); **W. Pauli**, in *Niels Bohr and the Development of Physics* (Pergamon, 1955). (Foundational CPT theorem.)
2. **C. S. Wu, E. Ambler, R. W. Hayward, D. D. Hoppes, and R. P. Hudson**, "Experimental Test of Parity Conservation in Beta Decay," *Phys. Rev.* **105**, 1413–1415 (1957). (Maximal parity violation of chiral weak interactions.)
3. **M. Kobayashi and T. Maskawa**, "CP-Violation in the Renormalizable Theory of Weak Interaction," *Prog. Theor. Phys.* **49**, 652–657 (1973). (Exact `(N_g - 1)(N_g - 2)/2` quark CP-phase threshold requiring `N_g ≥ 3`.)
4. **C. Jarlskog**, "Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Nonconservation," *Phys. Rev. Lett.* **55**, 1039–1042 (1985). (Rephasing-invariant CP measure at `N_g = 3`.)
5. **M. Ackermann et al. (Fermi-LAT Collaboration)**, "A limit on the variation of the speed of light arising from quantum gravity effects," *Nature* **462**, 331–334 (2009); **V. Vasileiou et al.**, *Phys. Rev. D* **87**, 122001 (2013). (Astrophysical exclusion of linear `O(E/M_P)` cubic dispersion `e_3` up to `M_{QG,1} > 7.6 M_P`.)
6. **C. Abel et al. (nEDM Collaboration)**, "Measurement of the Permanent Electric Dipole Moment of the Neutron," *Phys. Rev. Lett.* **124**, 081803 (2020). (`|θ̄| < 10⁻¹⁰` Strong-CP bound.)
7. **S. Navas et al. (Particle Data Group)**, "Review of Particle Physics," *Phys. Rev. D* **110**, 030001 (2024). (CKM Jarlskog invariant `J = (3.12 ± 0.09) × 10⁻⁵` and discrete-symmetry review.)
