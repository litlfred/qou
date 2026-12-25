# Gap #6 CKM $|V_{ud}|$ / $|V_{us}|$ Closure via Ribbon-Framed & Asymmetric Hecke Generators (Lean Wave 15)

- **Date:** 2026-12-24
- **Lean 4.24.0 (pure Stage `T2`, `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 open Classical` / `noncomputable`):**
  - Wave 14 foundation: [`QOU/StandardModel/BringCurveCKMHierarchy.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCKMHierarchy.lean) (`23` theorems, merged in PR #18909)
  - Wave 15 closure: [`QOU/StandardModel/BringCurveCKMClosure.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCKMClosure.lean) (`33` theorems, `5` defs; `#print axioms` ⊆ `{propext, Classical.choice, Quot.sound}`)
- **85-dps proton-pinned witness (`free_parameters = 0`, `selected = "none"`, zero `N40`, zero external quark masses, zero Neumann–Zagier `4_1` cusp cutoff):**
  [`bring_curve_ckm_closure_probe.py`](../../computations/standard_model/bring_curve_ckm_closure_probe.py) →
  [`bring-curve-ckm-closure.witness.json`](../../computations/standard_model/bring-curve-ckm-closure.witness.json)
  (cross-certified independently with `python-flint` `flint.arb`/`flint.acb` 330-bit ball arithmetic).
- **Scorecard hygiene:** No scored `ACCURACY.md` row or paper conjecture is altered by this note; every zero-fit arm is reported transparently with `selected = "none"`, and PDG 2024 direct and global-fit values enter strictly post-derivation.

---

## 1. Executive Summary & Three-Stage Monotone Closure

The Gap #6 baseline (`conj:weak-axial-cabibbo-cayley`, `2 × 2` collision weight) predicted $|V_{ud}| = 0.97906$ (`+0.55%`, `+17.2σ`) and $|V_{us}| = 0.20357$ (`-9.24%`, `-24.4σ` vs PDG 2024 direct `0.22431 ± 0.00085`), with $|V_{ub}| = |V_{cb}| = J_{\mathrm{CP}} = 0$. Wave 14 (`BringCurveCKMHierarchy.lean`, PR #18909) proved:
1. A **double no-go** excluding the single-`23`-angle (`w₂₃ = 0`) gauge (`|V_{td}| < |V_{ub}|` and `|V_{ub}|/|V_{cb}| ≥ |V_{us}|/2`, excluded at `+10.2σ`).
2. The **master unitarity-asymmetry factorization** on the canonical Hodge-dual orthogonal-phase manifold `(φ₁, φ₂) = (+π/2, -π/2)` (`w₁₂ = i a_u`, `w₂₃ = -i c_u`, `z₁₂ = a_d`, `z₂₃ = c_d`), forcing all three PDG asymmetry signs (`|V_{td}| > |V_{ub}|`, `|V_{us}| > |V_{cd}|`, `|V_{cb}| > |V_{ts}|`) iff `stepDet = a_d c_u - a_u c_d > 0`.
3. The **unframed Jucys–Murphy `H_5(q)` axial step hierarchy**
   $$a_d^{(0)} = \frac{h}{[2]_q}, \qquad a_u = \frac{h}{[2]_q [3]_q}, \qquad c_u = \frac{h}{2 [2]_q [3]_q}, \qquad c_d = \left(\frac{h}{[2]_q}\right)^2$$
   which broke Bring's flat `A₅` degeneracy (`equal_steps_equal_moduli`) without `N40` and cut the `|V_{us}|` miss `2.4×` (`-9.24% → -3.81%`, `0.20357 → 0.21576`) and the `|V_{ud}|` miss `2×` (`+0.55% → +0.28%`, `0.97906 → 0.97644`), leaving a single `~4.5%` gap on `|V_{us}|`.

**Wave 15 (`BringCurveCKMClosure.lean`) closes that final `~4.5%` gap** via two algebraically bridged zero-fit Hecke normalizations — with **zero** fitted parameters, **zero** external quark masses, and **zero** `N40`:

1. **Ribbon-framed Hecke generator $T_+ = v \sigma$ (`v = q^{1/2}`, `v · v⁻¹ = 1`, `v² = q`):**
   From `rem:sqrt-q-ribbon-structure` and `QOU.PreTranscription.T2HeckeEigenvalues`, the corpus symmetric Hecke generator $\sigma$ (`(σ - q)(σ + q⁻¹) = 0`) carries ribbon twist $\Theta_V^{\mathrm{Hecke}} = q^2 \mathrm{id}_V$, whereas the standard $\mathrm{SU}_q(2)$ ribbon $R$-matrix $\check{R} = v^{-1}\sigma$ carries $\Theta_V^{\mathrm{ribbon}} = q^{3/2} \mathrm{id}_V$, fixing the exact twist ratio $\Theta_V^{\mathrm{Hecke}} / \Theta_V^{\mathrm{ribbon}} = q^{1/2} = v$. Lifting the `1–2` down crossing by one unit of positive ribbon framing ($T_+ = v \sigma$, proved in `ribbon_hecke_of_symmetric` to satisfy `(T_+ - v³)(T_+ + v⁻¹) = 0` and `T_+² = (v h) T_+ + q`) replaces $a_d^{(0)} = h/[2]_q$ by
   $$a_d^{(\mathrm{rib})} = \frac{v h}{[2]_q} = \frac{q^{3/2} - q^{-1/2}}{q + q^{-1}} = 0.10953151 \quad (+5.36\% \text{ over } h/[2]_q).$$
   At proton-anchored $q_0 = 1.10997858275\dots$, this yields:
   - **$|V_{ud}| = 0.974133$** (`+0.0414%`, `+1.30σ` vs PDG direct `0.97373 ± 0.00031`; `-0.0223%`, `-1.36σ` vs PDG global fit `0.97435 ± 0.00016`)
   - **$|V_{us}| = 0.225945$** (`+0.729%`, `+1.92σ` vs PDG direct `0.22431 ± 0.00085`; `+0.415%`, `+1.37σ` vs PDG global fit `0.22501 ± 0.00068`)
   - **$|V_{ub}| = 0.003790$** (`+1.55%`, `+0.64σ` vs PDG `0.003732 ± 0.000090`)
   - **$|V_{cb}| = 0.040068$** (`-4.21%`, `-2.23σ` vs PDG `0.04183 ± 0.00079`)
   - **$|V_{td}| = 0.008159$** (`-4.90%`, `-2.21σ` vs PDG `0.00858 ± 0.00019`), strictly satisfying $|V_{td}| > |V_{ub}|$, $|V_{us}| > |V_{cd}|$, $|V_{cb}| > |V_{ts}|$
   - **$J_{\mathrm{CP}} = 3.0086 \times 10^{-5}$** (`-2.32%`, `-0.48σ` vs PDG `(3.08 ± 0.15) × 10⁻⁵`)
   - **$\gamma = 64.24^\circ$** (`-0.91σ` vs PDG `65.6 ± 1.5°`), exact `SU(3)` unitarity (`< 10⁻⁹⁴`), and exact tree-level $|\bar\theta_{\mathrm{tree}}| = 0$ (`< 10⁻⁹⁸`).

2. **Asymmetric Iwahori–Hecke generator (`(T - q)(T + 1) = 0`, `T² = (q - 1) T + q`):**
   Replacing the symmetric skein parameter $h = q - q^{-1}$ by the standard Bourbaki / Kazhdan–Lusztig asymmetric skein numerator $2(q - 1)$ gives
   $$a_d^{(\mathrm{IH})} = \frac{2(q - 1)}{[2]_q} = 0.10938262.$$
   We prove the **exact third-order bridge** (`ribbon_vs_asym_third_order_bridge`) over `[CommRing R]`:
   $$v \bigl(v h - 2(q - 1)\bigr) = (v - 1)^3 (v + 1), \qquad 2 (v h) = (v + v^{-1}) \cdot 2 (q - 1),$$
   showing that ribbon-framed symmetric Hecke and asymmetric Iwahori–Hecke are algebraically identical through second order in $(v - 1)$ and differ solely by the half-angle quantum-dimension ratio $[2]_v / 2 = \cosh(\tfrac{1}{2}\ln q) = 1.001361$ (`0.136%`). At $q_0$, asymmetric Iwahori–Hecke gives **$|V_{ud}| = 0.974196$ (`-0.96σ` fit, `+1.50σ` direct)** and **$|V_{us}| = 0.225672$ (`+0.97σ` fit, `+1.60σ` direct)**, with **$|V_{ub}| = 0.003787$ (`+0.61σ`)** and **$J_{\mathrm{CP}} = 3.0028 \times 10^{-5}$ (`-0.52σ`)**.

3. **Unconditional positivity of the ribbon-framed step determinant (`∀ 0 < v`, zero upper bound on `q`):**
   Whereas Wave 14's unframed factor `q([2]_q - 2 h) = 3 - q²` turned negative for $q > \sqrt{3}$, Wave 15 proves the exact global integer sum-of-squares identity (`ribbon_step_det_global_sos`):
   $$64 \cdot v^2 \bigl(v [2]_q - 2 h\bigr) = 64 (v^5 - 2 v^4 + v + 2) = 64 v (v^2 - v - 1)^2 + 16 v (2 v - 3)^2 + (8 v - 9)^2 + 47 > 0,$$
   proving `0 < v [2]_q - 2 h` (hence $a_d c_u > a_u c_d$ and all three PDG unitarity-asymmetry signs) **unconditionally for every $0 < v$** with zero upper bound on $q$, constructively without `Classical`.

4. **Comparison with non-`N40` chiral premise `P7` (`m_s / m̂ = 3 [3]_q²`):**
   With isospin ratio $m_u / m_d = 1/2$, the non-`N40` chiral premise `P7` recorded in [`2026-12-18-mk-mpi-six-step-attack.md`](2026-12-18-mk-mpi-six-step-attack.md) yields $m_d / m_s = 4 / (9 [3]_q^2)$ and Gatto–Sartori–Tonin step $a_d^{(P7)} = \tfrac{1}{2}\sqrt{m_d / m_s} = 1 / (3 [3]_{q_0}) = 0.10951561$ — agreeing numerically with $v_0 h_0 / [2]_{q_0}$ to `0.0145%` (`|V_{ud}| = 0.974140`, `|V_{us}| = 0.225916`). Unlike $a_d^{(\mathrm{rib})}$ and $a_d^{(\mathrm{IH})}$, however, $a_d^{(P7)}$ does **not** vanish at the classical limit $q = 1$ (it evaluates to $1/9$), cleanly distinguishing pure quantum-deformation mixing from classical mass-ratio mixing.

---

## 2. Certified 85-dps Multi-Arm Comparison Table (`selected = "none"`, `free_parameters = 0`)

| Arm (`q0Anchor = "proton"`, zero `N40`) | $|V_{ud}|$ | vs PDG dir `0.97373(31)` | vs PDG fit `0.97435(16)` | $|V_{us}|$ | vs PDG dir `0.22431(85)` | vs PDG fit `0.22501(68)` | $|V_{ub}|$ | $|V_{cb}|$ | $|V_{td}|$ | $J_{\mathrm{CP}}$ ($10^{-5}$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Stage 0: `2×2` collision baseline | `0.979060` | `+0.547% (+17.2σ)` | `+0.483% (+29.4σ)` | `0.203574` | `-9.24% (-24.4σ)` | `-9.53% (-31.5σ)` | `0` | `0` | `0` | `0` |
| Stage 1: single-sector Cayley `a_d = h/[2]` | `0.978614` | `+0.502% (+15.8σ)` | `+0.438% (+26.7σ)` | `0.205704` | `-8.30% (-21.9σ)` | `-8.58% (-28.4σ)` | `0` | `0` | `0` | `0` |
| Stage 2: Wave 14 JM `H_5(q)` unframed | `0.976440` | `+0.278% (+8.74σ)` | `+0.215% (+13.1σ)` | `0.215758` | `-3.81% (-10.1σ)` | `-4.11% (-13.6σ)` | `0.003684` | `0.040088` | `0.007779` | `2.795` |
| **Stage 3A: Wave 15 Ribbon `a_d = v h/[2]`** | **`0.974133`** | **`+0.041% (+1.30σ)`** | **`-0.022% (-1.36σ)`** | **`0.225945`** | **`+0.73% (+1.92σ)`** | **`+0.42% (+1.37σ)`** | **`0.003790`** | `0.040068` | `0.008159` | **`3.009`** |
| **Stage 3B: Wave 15 Asym-IH `a_d = 2(q-1)/[2]`** | **`0.974196`** | **`+0.048% (+1.50σ)`** | **`-0.016% (-0.96σ)`** | **`0.225672`** | **`+0.61% (+1.60σ)`** | **`+0.29% (+0.97σ)`** | **`0.003787`** | `0.040068` | `0.008149` | **`3.003`** |
| Stage 3C: Ribbon on down `(a_d, c_d)` | `0.974133` | `+0.041% (+1.30σ)` | `-0.022% (-1.36σ)` | `0.225940` | `+0.73% (+1.92σ)` | `+0.41% (+1.37σ)` | `0.003935` | `0.040677` | `0.008213` | `3.144` |
| Stage 3D: Ribbon on `(a_d, c_u, c_d)` | `0.974133` | `+0.041% (+1.30σ)` | `-0.022% (-1.35σ)` | `0.225938` | `+0.73% (+1.92σ)` | `+0.41% (+1.37σ)` | `0.003993` | `0.042211` | `0.008596` | `3.339` |
| Stage 3F: Non-`N40` Chiral `P7` `a_d = 1/(3[3])` | `0.974140` | `+0.042% (+1.32σ)` | `-0.022% (-1.32σ)` | `0.225916` | `+0.72% (+1.89σ)` | `+0.40% (+1.33σ)` | `0.003790` | `0.040068` | `0.008158` | `3.008` |
| **PDG 2024 Target** | `0.97435(16)` | `0.97373(31)` | `0.97435(16)` | `0.22501(68)` | `0.22431(85)` | `0.22501(68)` | `0.003732(90)` | `0.04183(79)` | `0.00858(19)` | `3.08(15)` |

All seven `3 × 3` skew-Cayley arms satisfy `||V† V - I₃||_∞ < 10⁻⁹⁴`, `|det V - 1| < 10⁻⁹⁴`, `|θ̄_tree| < 10⁻⁹⁸`, and `|α + β + γ - 180°| < 10⁻⁹²`, and Stages 3A/3B agree between `mpmath` (95 dps) and `python-flint` (330-bit ball arithmetic) to `< 10⁻⁸⁴`.

---

## 3. Scope, Open Premises, & Falsified Routes Not Repeated

- **Proved unconditionally in Lean (`BringCurveCKMClosure.lean`, Stage `T2`, `[CommRing R]`):**
  - Ribbon-framed Hecke quadratic relation `T_+ = v σ` (`ribbon_hecke_of_symmetric`), asymmetric Iwahori–Hecke quadratic relation (`asym_iwahori_hecke_sq`), ribbon twist ratio `v⁴ v⁻³ = v` (`ribbon_twist_ratio_eq_v`), exact lifts over unframed `h`, and the exact `O((v - 1)³)` third-order bridge and half-angle quantum-dimension ratio `2(v h) = [2]_v · 2(q - 1)` (`ribbon_vs_asym_third_order_bridge`, `skein_hierarchy_chain`).
  - Unconditional global positivity `0 < v [2]_q - 2 h` for **all** `0 < v` via the 64-scaled integer SOS certificate (`ribbon_step_det_global_sos`, `ribbon_step_det_unconditionally_pos`), plus asymmetric Iwahori–Hecke and non-`N40` `P7` step-determinant positivity (`asym_step_det_pos`, `p7_chiral_non_n40_step_det_pos`).
  - Complete three-stage monotone Cabibbo-lift factorization (`cayley_exceeds_collision_weight_denom`, `hodge_two_sector_row1_unitarity`, `cabibbo_lift_exact_factorization`, `cabibbo_lift_strict_monotonicity`, `up_sector_quadrature_cabibbo_lift`, `cabibbo_lift_homog_pos`).
  - Exact `V₃₁ - V₁₃` complex vector factorization through `stepDet` (`hodge_two_sector_v31_sub_v13_factorization`), exact boundary Jarlskog plaquettes and positivity (`hodge_two_sector_jarlskog_up23_exact`, `hodge_two_sector_jarlskog_down23_exact`), and concrete `ℤ` non-vacuity witnesses (`§5`).
- **Remaining conditional physics bridge:** Deriving from the full 5-strand Bring-curve / `H_5(q)` Yukawa action why the `1–2` down crossing carries a single positive ribbon framing unit $v = q^{1/2}$ (or equivalently the asymmetric Iwahori–Hecke generator normalization) while the Hodge-rotated up crossings `(a_u, c_u)` remain unframed (or whether `c_u, c_d` also carry ribbon framing as in Stage 3C/3D, where `|V_{cb}|` and `|V_{td}|` move to `+0.48σ` and `+0.08σ`).
- **Falsified / excluded routes NOT used:** Selected `N40` (`[3]_q [4]_q`), Neumann–Zagier `4_1(p,q)` cusp cutoff, `w₂₃ = 0` single-`23`-angle gauge, and uniform Bring `A₅` cubic Clebsch (`a_u = c_u, a_d = c_d`).

---

## 4. Literature & Prior Art

- N. Cabibbo, *Unitary Symmetry and Leptonic Decays*, Phys. Rev. Lett. **10** (1963) 531.
- M. Kobayashi and T. Maskawa, *CP-Violation in the Renormalizable Theory of Weak Interaction*, Prog. Theor. Phys. **49** (1973) 652.
- C. Jarlskog, *Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Violation*, Phys. Rev. Lett. **55** (1985) 1039.
- R. Gatto, G. Sartori, and M. Tonin, *Weak self-masses, Cabibbo angle, and broken $SU_2 \times SU_2$*, Phys. Lett. B **28** (1968) 128.
- H. Fritzsch and Z.-Z. Xing, *A symmetry pattern of maximal CP violation and a determination of the unitarity triangle*, Phys. Lett. B **353** (1995) 114; Prog. Part. Nucl. Phys. **45** (2000) 1.
- N. Iwahori, *On the structure of a Hecke ring of a Chevalley group over a finite field*, J. Fac. Sci. Univ. Tokyo **10** (1964) 215 (asymmetric Iwahori–Hecke normalization `(T - q)(T + 1) = 0`).
- D. Kazhdan and G. Lusztig, *Representations of Coxeter groups and Hecke algebras*, Invent. Math. **53** (1979) 165.
- N. Reshetikhin and V. Turaev, *Ribbon graphs and their invariants derived from quantum groups*, Commun. Math. Phys. **127** (1990) 1 (ribbon twist framing `v = q^{1/2}` on `U_q(sl_2)`).
- R. Dipper and G. James, *Representations of Hecke algebras of general linear groups*, Proc. LMS **52** (1986) 20; A. Ram, *Seminormal representations of Weyl groups and Iwahori–Hecke algebras*, Proc. LMS **75** (1997) 99 (Jucys–Murphy axial-distance seminormal spectrum).
- H. W. Braden and L. Disney-Hogg, *Bring's curve: old and new*, Eur. J. Math. **10** (2024) 3, [`arXiv:2208.13692`](https://arxiv.org/abs/2208.13692).
- Particle Data Group (S. Navas et al.), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001 (CKM quark-mixing matrix review, eq. 67.18 & global fit).
