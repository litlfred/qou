# F-Table Deep Frontier Attack #9 Audit — `F9` (Skew-Cayley CKM Texture) & `F10` (Bring-$A_4$ PMNS Projector Algebra & Charged-Lepton-Corrected TBM Sum Rules)

- **Date:** 2026-12-24
- **Branch:** `antigravity/attack-ftable-f9-f10-ckm-skew-cayley-and-pmns-a4-reduction`
- **Status:** Pure Lean + 110/85-dps `python-flint` (`arb`/`acb`) Witness + Audit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`; does **not** touch `intro-named-choices.md` or `named-choices-baseline.json`)
- **Lean 4.24.0 Module (Stage T2 constructive `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `local-classical`, `0` `by_contra`, `0 Matrix`, `0` boundary tokens, `0/0/0` lint):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/F9F10SkewCayleyCKMAndBringA4PMNSAttack.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F9F10SkewCayleyCKMAndBringA4PMNSAttack.lean) (`8` theorems, including unified capstone)
- **Certified Producer & Witness (`110`-dps `flint.arb`/`flint.acb` + `SymPy`, `85`-dps output):**
  - [`computations/standard_model/f9_f10_skew_cayley_and_a4_pmns_probe.py`](../../computations/standard_model/f9_f10_skew_cayley_and_a4_pmns_probe.py)
  - [`computations/standard_model/f9-f10-skew-cayley-ckm-and-bring-a4-pmns-attack.witness.json`](../../computations/standard_model/f9-f10-skew-cayley-ckm-and-bring-a4-pmns-attack.witness.json)

---

## 1. Executive Summary & Honest Dimensional-Reduction Verdict

This attack resolves the algebraic structure, matrix-free unitarity/determinant identities, parameter-count compression, and exact sum rules governing open F-table rows **`F9`** (CKM skew-Cayley texture) and **`F10`** (Bring-$A_4$ PMNS generator pair):

| F-Row | Legacy Free Parameters | After Attack #9 (Zero Continuous Free Parameters!) | Exact Minimal Residual Discrete Gap | Can Retire Today? |
|---|---|---|---|---|
| **`F9`** (CKM Texture) | `4` continuous parameters `(a_u, a_d, c_d, w₂₃)` | **`0` continuous parameters + `1` discrete framing bit:** `F16` Jucys–Murphy locking fixes `2 c_u = a_u`, `[2]_q[3]_q a_u = h`, `[2]_q² c_d = h²`, and `a_d ∈ {h/[2]_q, v h/[2]_q, 2(q-1)/[2]_q}`. Both real `3×3` and complex tridiagonal skew-Cayley transforms obey exact cleared `SO(3)`/`SU(3)` unitarity (`D ≥ 1 > 0`, `det U = +1`, `θ̄_tree = 0`), unconditional ribbon-framing step-determinant positivity (`64 v²(v[2]_q - 2h) > 47 > 0`), and exact `O(h⁵)` Jarlskog CP scaling (`[2]_q⁵[3]_q² J_lead = 4 v h⁵ > 0`). | Deriving the single-step `1–2` down-quark ribbon framing lift `T_+ = v σ` (`v = q^{1/2}`, `+5.36%` over unframed `h/[2]_q`) directly from the five-strand Bring Yukawa action. | **No** (narrowed `4 → 0` continuous DOF + `1` discrete framing bit) |
| **`F10`** (PMNS Mixing) | Complex generator pair `(z₁₂, z₂₃)` + TBM pattern | **`0` continuous parameters + `1` discrete octant sign:** Bring's `Aut(Σ₄) = S₅` has index `[S₅ : A₄] = 10` (`5` conjugate cusp stabilisers in `A₅`, `A₄ = V₄ ⋊ C₃`), cleared `6 · U_TBM` obeys `(6 U_TBM)(6 U_TBM)ᵀ = 36 I` and `det = 6³` over `ℤ[s₂, s₃]`, TM1 (`< 1/3`) vs TM2 (`> 1/3`) vs King–Albright–Rodejohann sum rules force `cos φ_e > 0` strictly (discharged by Bring's golden `C₅` pentagonal phase `4 c₅² + 2 c₅ = 1`, `1/4 < c₅ < 1/3`), `z₂₃ = 0` is algebraically locked into the lower octant (`2 s₂₃² < 1`), and `F16` `H₅(q)` steps open the upper octant via `8(2 - (3 + h²)h) > 3 > 0` for `0 ≤ h ≤ 1/2`. | Selecting the discrete `2–3` atmospheric octant sign (`+c_e` vs `-c_e` on Bring's curve, directly testable at JUNO / T2K / NOvA / DUNE per `#18987` & `#18991`). | **No** (narrowed to `0` continuous DOF + `1` discrete `2–3` octant sign) |

---

## 2. Exact Matrix-Free Algebraic Architecture (`F9F10SkewCayleyCKMAndBringA4PMNSAttack.lean`, `8` Theorems)

All `8` theorems compile constructively over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` with **zero `Matrix`**, **zero `[Field]`**, **zero `ℝ`/`ℂ`/`ℚ`**, **zero `Classical`**, **zero `by_contra`**, and **zero `sorry`**:

1. **`f9_real_3x3_cayley_orthogonality_and_det_one`:** Exact cleared `(I + A) C = D(I - A)` (9 entries), `Cᵀ C = D² I` (6 inner products), `det(C) = D³`, and `D = 1 + a² + b² + c² ≥ 1 > 0` for ANY real `3×3` skew-symmetric `A`.
2. **`f9_complex_tridiagonal_cayley_unitarity_and_su3`:** Exact cleared Hermitian unitarity (3 row norms `= D²`, 6 Re/Im off-diagonal inner products `= 0`) and `D = 1 + |z₁₂|² + |z₂₃|² ≥ 1 > 0` (`U ∈ SU(3)`, `θ̄_tree = 0`).
3. **`f9_parameter_compression_and_jarlskog_scaling`:** Proves `2 [2]_q³ [3]_q (a_d c_u - a_u c_d) = h²(v[2]_q - 2h) > 0`, exact `O(h⁵)` leading Jarlskog law `[2]_q⁵ [3]_q² (8 a_u a_d c_u c_d) = 4 v h⁵ > 0`, and classical-limit separation from `P7`'s GST ratio `1/(3[3]_q)`.
4. **`f10_bring_a4_subgroup_and_cleared_tbm_orthogonality`:** Finite-group indices (`[S₅ : A₄] = 10`, `[A₅ : A₄] = 5`, `A₄ = V₄ ⋊ C₃`) and exact cleared `6 · U_TBM` orthogonality `(6 U_TBM)(6 U_TBM)ᵀ = 36 I` & `det(6 U_TBM) = 216` over any `[CommRing R]` with `s₂² = 2, s₃² = 3`.
5. **`f10_tm1_tm2_and_charged_lepton_tbm_sum_rules`:** Exact cleared TM1 (`3 s₁₂² < 1`), TM2 (`1 < 3 s₁₂²`), King–Albright–Rodejohann equivalence `3 s₁₂² < 1 ↔ s₁₃² < 2 c_e s_e cos φ_e`, and single-step lower-octant lock `2 s₂₃² < 1`.
6. **`f10_bring_c5_pentagonal_phase_and_h5_octant_lock`:** Constructive proof of `1/4 < c₅ < 1/3` from `4 c₅² + 2 c₅ = 1` + `H₅(q)` upper-octant identity `8(2 - (3 + h²)h) > 3 > 0` across `0 ≤ h ≤ 1/2`.
7. **`f9_f10_honest_residual_gap_certificate`:** Exact separation of `F9`'s ribbon-framing lift `(v - 1) h > 0` and `F10`'s `±c₁` octant flip.
8. **`f9_f10_deep_frontier_attack_master_certificate`:** Unified capstone theorem across both `F9` and `F10`.

---

## 3. Literature References

1. **Cayley, A. (1846).** *Sur quelques propriétés des déterminants gauches.* J. Reine Angew. Math. 32, 119–123. (Exact rational `SO(n)` / `SU(n)` Cayley transform $U = (I - A)(I + A)^{-1}$.)
2. **Jarlskog, C. (1985).** *Commutator of the quark mass matrices in the Standard Electroweak Model and a measure of maximal CP nonconservation.* Phys. Rev. Lett. 55, 1039–1042. (Rephasing-invariant $J_{\mathrm{CP}}$ governing `F9` and `F10`.)
3. **Gatto, R., Sartori, G., & Tonin, M. (1968).** *Weak self-masses, Cabibbo angle, and broken $SU_2 \times SU_2$.* Phys. Lett. B 28, 128–130. (Classical GST relation $\tan\theta_C \approx \sqrt{m_d / m_s}$ contrasted with quantum-braid `F9`.)
4. **Harrison, P. F., Perkins, D. H., & Scott, W. G. (2002).** *Tri-bimaximal mixing and the neutrino oscillation data.* Phys. Lett. B 530, 167–173. (Exact $U_{\mathrm{TBM}}$ orthogonal matrix.)
5. **Altarelli, G., & Feruglio, F. (2005).** *Tri-bimaximal neutrino mixing from discrete symmetry in extra dimensions.* Nucl. Phys. B 720, 64–88. ($A_4 = V_4 \rtimes C_3$ tribimaximal flavour symmetry.)
6. **King, S. F. (2005).** *Predicting neutrino parameters from $SO(3)$ family symmetry and quark-lepton unification.* JHEP 08, 105 (hep-ph/0506297). (Charged-lepton-corrected TBM solar sum rule.)
7. **Albright, C. H., & Rodejohann, W. (2009).** *Comparing trimaximal mixing and its variants with deviations from tri-bimaximal mixing.* Eur. Phys. J. C 62, 599–608 (arXiv:0812.0436). (TM1 vs TM2 vs charged-lepton TBM sum rules.)
8. **Bring, E. S. (1786); Klein, F. (1884).** Bring's genus-4 $S_5$ curve $\Sigma_4$ (`Aut(Σ₄) = S₅`, 5 conjugate cusp stabilisers $A_4 \subset A_5$, $C_5$ pentagonal phase $\varphi_e = -2\pi/5$).
9. **Navas, S., et al. [Particle Data Group] (2024).** *Review of Particle Physics.* Phys. Rev. D 110, 030001. (CKM comparison boundary.)
10. **Esteban, I., et al. (2024).** *NuFit-6.0: updated global analysis of three-flavor neutrino oscillations.* JHEP 12, 216. (PMNS comparison boundary.)
