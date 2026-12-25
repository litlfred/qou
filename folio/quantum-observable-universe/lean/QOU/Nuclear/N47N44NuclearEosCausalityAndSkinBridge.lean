/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Active Root `N47` + `N44` + `N43` — Nuclear-Matter EOS Closure, Global RMF Causality & Skin Scaling

Pure Stage-`T2` constructive ring-first formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0` `[Field]`,
`0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0` empirical literals) unifying
QOU's zero-fit nuclear-matter equation of state (`N47` FCC saturation, `N44` simplicial cell
gluing, `N43` magic chamber, and Boguta–Bodmer / Sugahara–Toki / Horowitz–Piekarewicz RMF):

1. **Theorem 1 (`boguta_bodmer_sugahara_toki_hvh_saturation`):**
   Exact Hugenholtz–Van Hove (HVH) identity `P_tot + ε_tot = n (E_F* + V)` for ARBITRARY nonlinear
   scalar potential `U_s(Φ)` AND arbitrary quartic vector self-coupling `ζ ≥ 0`, proving
   `P_tot = 0 → ε_tot = n (E_F* + V)` and exact mechanical-stability positivity
   `K_∞ = 9 n_0 dμ/dn > 0 ↔ dμ/dn > 0`.
2. **Theorem 2 (`relativistic_rmf_global_causality_and_conformal_window`):**
   Exact sub-conformal Fermi-gas bound `0 < k_F² < 3 E_F*²`, exact vector-sector causal &
   conformal-limit window `dε_ω - dP_ω = (ζ/3) V³ ≥ 0` and `3 dP_ω - dε_ω = 2 a_v V > 0`
   (proving `1/3 < dP_ω/dε_ω ≤ 1`, relaxing to `1/3⁺` for `ζ > 0` and `1⁻` for `ζ = 0`), and
   strict global causality `dP < dε` (`c_s² < 1`) at all densities.
3. **Theorem 3 (`nonrelativistic_skyrme_acausality_violation_no_go`):**
   Exact algebraic no-go for non-relativistic Skyrme `σ = 1` (`ε_Sk = M_N n + A n² + B n³`):
   exact HVH check `P_Sk = n dε_Sk/dn - ε_Sk = A n² + 2 B n³` and exact cleared sound-speed excess
   `dP_Sk/dn - dε_Sk/dn = 3 B n² - M_N`, proving superluminal acausality `c_s² > 1 ↔ 3 B n² > M_N`.
4. **Theorem 4 (`symmetry_energy_expansion_and_hp_softening`):**
   Exact quadratic symmetry-energy expansion `S(n) = S_0 + (L/3) x + (K_sym/18) x²`, strict
   positivity of `S_0 = S_kin + S_ρ`, and exact Horowitz–Piekarewicz (`Λ_V > 0`) softening
   `L_pot < 3 S_ρ` at fixed `S_0`.
5. **Theorem 5 (`droplet_neutron_skin_monotonicity_and_pb_ca_excess`):**
   Exact strict monotonicity of Myers–Swiatecki droplet surface fraction `f_skin(κ) = κ u/(1 + κ u)`
   and EOS-linearized surface stiffness `κ_EOS = A^{1/3} L / (9 S_0 - L)` in `L`, strict Coulomb
   skin reduction `ΔR_msc < ΔR_bulk`, and exact `^{208}Pb` vs `^{48}Ca` isospin-asymmetry dominance
   (`11/52 > 1/6`).
6. **Theorem 6 (`boguta_bodmer_vector_incompressibility_softening`):**
   Exact cleared quartic-vector softening of the vector incompressibility `(1 + 2 ζ_f)(K_V^{lin} - K_V^{HLS}) = 2 ζ_f K_V^{lin} > 0`
   while preserving vacuum stability (`c ≥ 0`) and global causality (`c_s² < 1`).
7. **Theorem 7 (`n47_n44_nuclear_eos_causality_and_skin_capstone`):**
   Honest zero-instance `§3b-cond` structure `N47NuclearEosContinuumPremise` (`fake_retirements = 0`).

-- Ref: [hugenholtz-vanhove1958] N. M. Hugenholtz & L. Van Hove, Physica 24 (1958) 363–376.
-- Ref: [boguta-bodmer1977] J. Boguta & A. R. Bodmer, Nucl. Phys. A 292 (1977) 413–428.
-- Ref: [sugahara-toki1994] Y. Sugahara & H. Toki, Nucl. Phys. A 579 (1994) 557–572.
-- Ref: [horowitz-piekarewicz2001] C. J. Horowitz & J. Piekarewicz, Phys. Rev. Lett. 86 (2001) 5647.
-- Ref: [myers-swiatecki1980] W. D. Myers & W. J. Swiatecki, Nucl. Phys. A 336 (1980) 267–278.
-/

set_option autoImplicit false

namespace QOU.Nuclear.N47N44NuclearEosCausalityAndSkinBridge

/-! ## §0. Constructive Ordered-Ring Helpers -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_pos_mul_pos {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    linarith
  · exact hpos

private lemma eq_of_pos_mul_eq {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  rcases lt_trichotomy x y with hxy | rfl | hyx
  · have : a * x < a * y := mul_lt_mul_of_pos_left hxy ha
    linarith
  · rfl
  · have : a * y < a * x := mul_lt_mul_of_pos_left hyx ha
    linarith

end Helpers

/-! ## §1. Theorem 1 — Boguta–Bodmer + Sugahara–Toki (`ζ ≥ 0`) HVH Saturation & Stability -/

section HvhSaturation

variable {R : Type*} [CommRing R]

/-- **Theorem 1a (Exact Nonlinear RMF Thermodynamic Identity & HVH Saturation, `[CommRing R]`).**
For an arbitrary scalar potential energy `U_s` and arbitrary quartic vector self-coupling `ζ`
obeying the cleared vector field equation `6 a_v V + ζ V³ = 6 n`, cleared vector energy
`24 ε_ω = 12 a_v V² + 3 ζ V⁴`, and cleared vector pressure `24 P_ω = 12 a_v V² + ζ V⁴`:
1. `24 (P_ω + ε_ω) = 24 n V` (exact vector Euler identity for every `ζ`),
2. `24 (ε_ω - P_ω) = 2 ζ V⁴` (non-negative vector trace anomaly for `ζ ≥ 0`),
3. `24 ((P_kin - U_s + P_ω) + (ε_kin + U_s + ε_ω)) = 24 n (E_F* + V)` (exact scalar cancellation),
4. At saturation `P_kin - U_s + P_ω = 0`: `24 (ε_kin + U_s + ε_ω) = 24 n (E_F* + V)` (HVH). -/
theorem boguta_bodmer_sugahara_toki_hvh_saturation
    (n Ef_star a_v V zeta eps_kin P_kin U_s eps_w P_w : R)
    (hfermi : P_kin + eps_kin = n * Ef_star)
    (hvec_eom : 6 * a_v * V + zeta * V ^ 3 = 6 * n)
    (heps_w : 24 * eps_w = 12 * a_v * V ^ 2 + 3 * zeta * V ^ 4)
    (hP_w : 24 * P_w = 12 * a_v * V ^ 2 + zeta * V ^ 4) :
    24 * (P_w + eps_w) = 24 * (n * V) ∧
    24 * (eps_w - P_w) = 2 * zeta * V ^ 4 ∧
    24 * ((P_kin - U_s + P_w) + (eps_kin + U_s + eps_w)) = 24 * (n * (Ef_star + V)) ∧
    (P_kin - U_s + P_w = 0 →
      24 * (eps_kin + U_s + eps_w) = 24 * (n * (Ef_star + V))) := by
  have hw_sum : 24 * (P_w + eps_w) = 24 * (n * V) := by
    calc
      24 * (P_w + eps_w) = 24 * P_w + 24 * eps_w := by ring
      _ = (12 * a_v * V ^ 2 + zeta * V ^ 4) + (12 * a_v * V ^ 2 + 3 * zeta * V ^ 4) := by
            rw [hP_w, heps_w]
      _ = 4 * V * (6 * a_v * V + zeta * V ^ 3) := by ring
      _ = 4 * V * (6 * n) := by rw [hvec_eom]
      _ = 24 * (n * V) := by ring
  have hw_diff : 24 * (eps_w - P_w) = 2 * zeta * V ^ 4 := by
    calc
      24 * (eps_w - P_w) = 24 * eps_w - 24 * P_w := by ring
      _ = (12 * a_v * V ^ 2 + 3 * zeta * V ^ 4) - (12 * a_v * V ^ 2 + zeta * V ^ 4) := by
            rw [heps_w, hP_w]
      _ = 2 * zeta * V ^ 4 := by ring
  have htot : 24 * ((P_kin - U_s + P_w) + (eps_kin + U_s + eps_w)) = 24 * (n * (Ef_star + V)) := by
    calc
      24 * ((P_kin - U_s + P_w) + (eps_kin + U_s + eps_w))
          = 24 * (P_kin + eps_kin) + 24 * (P_w + eps_w) := by ring
      _ = 24 * (n * Ef_star) + 24 * (n * V) := by rw [hfermi, hw_sum]
      _ = 24 * (n * (Ef_star + V)) := by ring
  have hhvh :
      P_kin - U_s + P_w = 0 →
        24 * (eps_kin + U_s + eps_w) = 24 * (n * (Ef_star + V)) := by
    intro hsat
    calc
      24 * (eps_kin + U_s + eps_w)
          = 24 * ((P_kin - U_s + P_w) + (eps_kin + U_s + eps_w)) - 24 * (P_kin - U_s + P_w) := by
              ring
      _ = 24 * (n * (Ef_star + V)) - 24 * 0 := by rw [htot, hsat]
      _ = 24 * (n * (Ef_star + V)) := by ring
  exact ⟨hw_sum, hw_diff, htot, hhvh⟩

/-- **Theorem 1b (Mechanical Saturation Stability & Incompressibility Positivity).**
Over any strictly ordered commutative ring with `n_0 > 0`:
if `K_inf = 9 * n_0 * dmu_dn` and `dP_dn = n_0 * dmu_dn`, then `K_inf = 9 * dP_dn`, and
`0 < K_inf ↔ 0 < dmu_dn`. -/
theorem saturation_incompressibility_stability_iff
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (n0 dmu_dn dP_dn K_inf : R) (hn0 : 0 < n0)
    (hdP : dP_dn = n0 * dmu_dn) (hK : K_inf = 9 * n0 * dmu_dn) :
    K_inf = 9 * dP_dn ∧ (0 < K_inf ↔ 0 < dmu_dn) := by
  have hKeq : K_inf = 9 * dP_dn := by rw [hK, hdP]; ring
  have h9n : 0 < 9 * n0 := by nlinarith only [hn0]
  refine ⟨hKeq, ⟨?_, ?_⟩⟩
  · intro hKpos
    rw [hK] at hKpos
    exact pos_of_pos_mul_pos h9n hKpos
  · intro hdmu
    rw [hK]
    exact mul_pos h9n hdmu

end HvhSaturation

/-! ## §2. Theorem 2 — Relativistic RMF Global Causality (`c_s² < 1`) & Conformal Window (`1/3 < dP_ω/dε_ω ≤ 1`) -/

section RelativisticCausality

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 2 (Relativistic RMF Global Causality & Quartic Vector Conformal Window).**
Over EVERY strictly ordered commutative ring:
1. **Relativistic Fermi gas strictly sub-conformal:** For `k_F > 0, M* > 0` with
   `E_F*² = k_F² + M*²`, `0 < k_F² < 3 E_F*²` (`3 E_F*² - k_F² = 2 k_F² + 3 M*² > 0`), so
   `0 < dP_kin / dε_kin = k_F² / (3 E_F*²) < 1/3 < 1`.
2. **Quartic vector conformal-causal window (`ζ ≥ 0`, `a_v > 0`, `V > 0`):**
   For `6 dP_w = 6 a_v V + ζ V³` and `6 dε_w = 6 a_v V + 3 ζ V³`:
   - `6 (dε_w - dP_w) = 2 ζ V³ ≥ 0` (strictly `dP_w < dε_w` whenever `ζ > 0`; `dP_w = dε_w`
     at `ζ = 0`, Zel'dovich limit!),
   - `6 (3 dP_w - dε_w) = 12 a_v V > 0` (`dP_w / dε_w > 1/3` strictly for ALL `a_v > 0, V > 0`,
     relaxing monotonically to `1/3⁺` as `ζ V² / a_v → ∞`!).
3. **Global RMF subluminal sound speed (`dP < dε`):**
   Whenever `dP_kin < dε_kin` and `dP_w ≤ dε_w` and `dP_s ≤ dε_s` (in RMF `dP_s + dε_s` gives
   `dε_tot - dP_tot = (dε_kin - dP_kin) + (dε_w - dP_w) + (dε_s - dP_s)`), total `dP < dε`
   (`c_s² < 1`) strictly at ALL densities! -/
theorem relativistic_rmf_global_causality_and_conformal_window
    (kF Mstar Ef_star a_v V zeta dPw dEw dPkin dEkin dPs dEs : R)
    (hkF : 0 < kF) (hM : 0 < Mstar) (hEf : Ef_star ^ 2 = kF ^ 2 + Mstar ^ 2)
    (hav : 0 < a_v) (hV : 0 < V) (hzeta : 0 ≤ zeta)
    (hdPw : 6 * dPw = 6 * a_v * V + zeta * V ^ 3)
    (hdEw : 6 * dEw = 6 * a_v * V + 3 * zeta * V ^ 3)
    (hkin_causal : dPkin < dEkin) (hs_causal : dPs ≤ dEs) :
    0 < kF ^ 2 ∧
    3 * Ef_star ^ 2 - kF ^ 2 = 2 * kF ^ 2 + 3 * Mstar ^ 2 ∧
    kF ^ 2 < 3 * Ef_star ^ 2 ∧
    6 * (dEw - dPw) = 2 * zeta * V ^ 3 ∧
    dPw ≤ dEw ∧
    (0 < zeta → dPw < dEw) ∧
    (zeta = 0 → dPw = dEw) ∧
    6 * (3 * dPw - dEw) = 12 * a_v * V ∧
    dEw < 3 * dPw ∧
    dPkin + dPs + dPw < dEkin + dEs + dEw := by
  have hkF2 : 0 < kF ^ 2 := by nlinarith only [hkF]
  have hM2 : 0 < Mstar ^ 2 := by nlinarith only [hM]
  have hV2 : 0 < V ^ 2 := by nlinarith only [hV]
  have hV3 : 0 < V ^ 3 := by nlinarith only [hV, hV2]
  have hsub_conf : 3 * Ef_star ^ 2 - kF ^ 2 = 2 * kF ^ 2 + 3 * Mstar ^ 2 := by
    rw [hEf]; ring
  have hkF_lt : kF ^ 2 < 3 * Ef_star ^ 2 := by nlinarith only [hsub_conf, hkF2, hM2]
  have hw_gap : 6 * (dEw - dPw) = 2 * zeta * V ^ 3 := by
    calc
      6 * (dEw - dPw) = 6 * dEw - 6 * dPw := by ring
      _ = (6 * a_v * V + 3 * zeta * V ^ 3) - (6 * a_v * V + zeta * V ^ 3) := by rw [hdEw, hdPw]
      _ = 2 * zeta * V ^ 3 := by ring
  have hw_le : dPw ≤ dEw := by
    have hnn : 0 ≤ 2 * zeta * V ^ 3 := by nlinarith only [hzeta, hV3]
    linarith
  have hw_strict : 0 < zeta → dPw < dEw := by
    intro hz
    have hpos : 0 < 2 * zeta * V ^ 3 := by nlinarith only [hz, hV3]
    linarith
  have hw_zeld : zeta = 0 → dPw = dEw := by
    intro hz
    rw [hz] at hw_gap
    linarith
  have hw_conf : 6 * (3 * dPw - dEw) = 12 * a_v * V := by
    calc
      6 * (3 * dPw - dEw) = 3 * (6 * dPw) - 6 * dEw := by ring
      _ = 3 * (6 * a_v * V + zeta * V ^ 3) - (6 * a_v * V + 3 * zeta * V ^ 3) := by
            rw [hdPw, hdEw]
      _ = 12 * a_v * V := by ring
  have hw_gt_third : dEw < 3 * dPw := by
    have hpos : 0 < 12 * a_v * V := by nlinarith only [hav, hV]
    linarith
  have htot_causal : dPkin + dPs + dPw < dEkin + dEs + dEw := by
    linarith
  exact ⟨hkF2, hsub_conf, hkF_lt, hw_gap, hw_le, hw_strict, hw_zeld, hw_conf, hw_gt_third,
    htot_causal⟩

end RelativisticCausality

/-! ## §3. Theorem 3 — Exact Non-Relativistic Skyrme Acausality Violation (`c_s² > 1` No-Go) -/

section SkyrmeNoGo

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 3 (Non-Relativistic Skyrme `σ = 1` Superluminal Acausality No-Go).**
For the standard Skyrme cubic-density energy functional `ε_Sk(n) = M_N n + A n² + B n³` with
pressure `P_Sk(n) = A n² + 2 B n³`, `dε_Sk/dn = M_N + 2 A n + 3 B n²`, and
`dP_Sk/dn = 2 A n + 6 B n²`:
1. Exact HVH relation `P_Sk(n) = n * dε_Sk/dn - ε_Sk(n)` holds identically,
2. Exact cleared sound-speed excess `dP_Sk/dn - dε_Sk/dn = 3 B n² - M_N` (independent of `A`!),
3. Exact superluminal acausality equivalence: `dε_Sk/dn < dP_Sk/dn ↔ M_N < 3 B n²` (`c_s² > 1`
   whenever `3 B n² > M_N`, in sharp contrast to Theorem 2's global relativistic causality!). -/
theorem nonrelativistic_skyrme_acausality_violation_no_go
    (MN A B n : R) :
    let epsSk := MN * n + A * n ^ 2 + B * n ^ 3
    let PSk := A * n ^ 2 + 2 * B * n ^ 3
    let dEpsSk := MN + 2 * A * n + 3 * B * n ^ 2
    let dPSk := 2 * A * n + 6 * B * n ^ 2
    PSk = n * dEpsSk - epsSk ∧
    dPSk - dEpsSk = 3 * B * n ^ 2 - MN ∧
    (dEpsSk < dPSk ↔ MN < 3 * B * n ^ 2) := by
  dsimp only
  refine ⟨by ring, by ring, ⟨?_, ?_⟩⟩
  · intro h; linarith
  · intro h; linarith

end SkyrmeNoGo

/-! ## §4. Theorem 4 — Symmetry-Energy Expansion `(S_0, L, K_sym)` & Horowitz–Piekarewicz Softening -/

section SymmetryEnergy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Cleared quadratic symmetry-energy expansion `18 * S(x) = 18 S_0 + 6 L x + K_sym x²`
where `x = (n - n_0) / n_0`. -/
def symEnergyCleared18 (S0 L Ksym x : R) : R :=
  18 * S0 + 6 * L * x + Ksym * x ^ 2

/-- **Theorem 4 (Symmetry-Energy Decomposition, Expansion & Exact `ω–ρ` Slope Softening).**
Over EVERY strictly ordered commutative ring:
1. At `x = 0`, `18 * S(0) = 18 * S_0`; at `x = 1` (`n = 2 n_0`),
   `18 * S(1) = 18 * S_0 + 6 * L + K_sym`.
2. Positive kinetic + isovector-`ρ` decomposition: for `k_F > 0, E_F* > 0, S_ρ > 0` with
   `6 E_F* S_kin = k_F²` and `S_0 = S_kin + S_ρ`, we have `0 < S_kin < S_0`.
3. Exact Horowitz–Piekarewicz (`Λ_V > 0`) softening of `L` at fixed `S_0`:
   for `z > 0` (`ω–ρ` ratio at saturation), `ζ_f ≥ 0`, and `L_pot` satisfying
   `(1 + z) * (1 + 2 ζ_f) * L_pot = 3 S_ρ * ((1 + z) * (1 + 2 ζ_f) - 2 z)`:
   - Exact cleared gap `(1 + z) * (1 + 2 ζ_f) * (3 S_ρ - L_pot) = 6 z S_ρ > 0`,
   - Strictly `L_pot < 3 S_ρ` (every `Λ_V > 0` strictly lowers `L` at fixed `S_0`!),
   - Strict positivity `0 < L_pot` whenever `z < 1` (e.g., `z < 1` ensures no isovector instability). -/
theorem symmetry_energy_expansion_and_hp_softening
    (S0 Skin Srho L Ksym kF Ef_star z zeta_f Lpot : R)
    (hkF : 0 < kF) (hEf : 0 < Ef_star) (hSrho : 0 < Srho)
    (hSkin : 6 * Ef_star * Skin = kF ^ 2)
    (hS0 : S0 = Skin + Srho)
    (hz : 0 < z) (hzf : 0 ≤ zeta_f)
    (hLpot : (1 + z) * (1 + 2 * zeta_f) * Lpot =
      3 * Srho * ((1 + z) * (1 + 2 * zeta_f) - 2 * z)) :
    symEnergyCleared18 S0 L Ksym 0 = 18 * S0 ∧
    symEnergyCleared18 S0 L Ksym 1 = 18 * S0 + 6 * L + Ksym ∧
    0 < Skin ∧
    Skin < S0 ∧
    (1 + z) * (1 + 2 * zeta_f) * (3 * Srho - Lpot) = 6 * z * Srho ∧
    Lpot < 3 * Srho ∧
    (z < 1 → 0 < Lpot) := by
  have h6Ef : 0 < 6 * Ef_star := by nlinarith only [hEf]
  have hkF2 : 0 < kF ^ 2 := by nlinarith only [hkF]
  have hSkin_pos : 0 < Skin := pos_of_pos_mul_pos h6Ef (by linarith)
  have hSkin_lt : Skin < S0 := by linarith
  have hden1 : 0 < 1 + z := by linarith
  have hden2 : 0 < 1 + 2 * zeta_f := by linarith
  have hden : 0 < (1 + z) * (1 + 2 * zeta_f) := mul_pos hden1 hden2
  have hgap : (1 + z) * (1 + 2 * zeta_f) * (3 * Srho - Lpot) = 6 * z * Srho := by
    calc
      (1 + z) * (1 + 2 * zeta_f) * (3 * Srho - Lpot)
          = 3 * Srho * ((1 + z) * (1 + 2 * zeta_f)) - (1 + z) * (1 + 2 * zeta_f) * Lpot := by ring
      _ = 3 * Srho * ((1 + z) * (1 + 2 * zeta_f)) -
            3 * Srho * ((1 + z) * (1 + 2 * zeta_f) - 2 * z) := by rw [hLpot]
      _ = 6 * z * Srho := by ring
  have hL_lt : Lpot < 3 * Srho := by
    have hsub : 0 < 3 * Srho - Lpot := by
      apply pos_of_pos_mul_pos hden
      rw [hgap]
      exact mul_pos (by nlinarith only [hz]) hSrho
    linarith
  have hL_pos : z < 1 → 0 < Lpot := by
    intro hz1
    apply pos_of_pos_mul_pos hden
    rw [hLpot]
    have hfac : 0 < (1 + z) * (1 + 2 * zeta_f) - 2 * z := by
      nlinarith only [hz, hz1, hzf]
    exact mul_pos (by linarith) hfac
  exact ⟨by dsimp [symEnergyCleared18]; ring, by dsimp [symEnergyCleared18]; ring,
    hSkin_pos, hSkin_lt, hgap, hL_lt, hL_pos⟩

end SymmetryEnergy

/-! ## §5. Theorem 5 — Myers–Swiatecki Droplet Skin Monotonicity & `^{208}Pb` vs `^{48}Ca` Excess -/

section DropletSkin

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 5 (Myers–Swiatecki Droplet Neutron-Skin Monotonicity, Coulomb Reduction & `Pb/Ca` Lock).**
Over EVERY strictly ordered commutative ring:
1. The droplet skin fraction `f_skin(κ) = κ u / (1 + κ u)` (`u = A^{-1/3} > 0`) is strictly
   increasing in `κ`: `(1 + κ_1 u)(1 + κ_2 u)(f_2 - f_1) = u (κ_2 - κ_1) > 0` for `0 < κ_1 < κ_2`.
2. The EOS-linearized stiffness `κ_EOS = A^{1/3} L / (9 S_0 - L)` (`0 < L < 9 S_0`) is strictly
   increasing in `L`: `(9 S_0 - L_1)(9 S_0 - L_2)(κ_2 - κ_1) = 9 S_0 A^{1/3} (L_2 - L_1) > 0`.
3. Positive Coulomb skin-correction terms strictly reduce the droplet skin:
   `0 < dr_c1 ∧ 0 < dr_c2 → dr_bulk - dr_c1 - dr_c2 < dr_bulk`.
4. Exact integer neutron-excess ordering of `^{208}Pb` (`I = 44/208 = 11/52`) over `^{48}Ca`
   (`I = 8/48 = 1/6`): `(126 - 82) * 48 > (28 - 20) * 208` (`2112 > 1664`). -/
theorem droplet_neutron_skin_monotonicity_and_pb_ca_excess
    (u A13 S0 L1 L2 k1 k2 f1 f2 dr_bulk dr_c1 dr_c2 : R)
    (hu : 0 < u) (hA13 : 0 < A13) (hS0 : 0 < S0)
    (hL1 : 0 < L1) (hL12 : L1 < L2) (hL2 : L2 < 9 * S0)
    (hk1 : (9 * S0 - L1) * k1 = A13 * L1)
    (hk2 : (9 * S0 - L2) * k2 = A13 * L2)
    (hf1 : (1 + k1 * u) * f1 = k1 * u)
    (hf2 : (1 + k2 * u) * f2 = k2 * u)
    (hc1 : 0 < dr_c1) (hc2 : 0 < dr_c2) :
    0 < k1 ∧
    k1 < k2 ∧
    (9 * S0 - L1) * (9 * S0 - L2) * (k2 - k1) = 9 * S0 * A13 * (L2 - L1) ∧
    (1 + k1 * u) * (1 + k2 * u) * (f2 - f1) = u * (k2 - k1) ∧
    f1 < f2 ∧
    dr_bulk - dr_c1 - dr_c2 < dr_bulk ∧
    ((126 : R) - 82) * 48 > ((28 : R) - 20) * 208 := by
  have hd1 : 0 < 9 * S0 - L1 := by linarith
  have hd2 : 0 < 9 * S0 - L2 := by linarith
  have hprod_d : 0 < (9 * S0 - L1) * (9 * S0 - L2) := mul_pos hd1 hd2
  have hk1_pos : 0 < k1 := pos_of_pos_mul_pos hd1 (by rw [hk1]; exact mul_pos hA13 hL1)
  have hk_gap : (9 * S0 - L1) * (9 * S0 - L2) * (k2 - k1) = 9 * S0 * A13 * (L2 - L1) := by
    calc
      (9 * S0 - L1) * (9 * S0 - L2) * (k2 - k1)
          = (9 * S0 - L1) * ((9 * S0 - L2) * k2) - (9 * S0 - L2) * ((9 * S0 - L1) * k1) := by ring
      _ = (9 * S0 - L1) * (A13 * L2) - (9 * S0 - L2) * (A13 * L1) := by rw [hk2, hk1]
      _ = 9 * S0 * A13 * (L2 - L1) := by ring
  have hk12 : k1 < k2 := by
    have hsub : 0 < k2 - k1 := by
      apply pos_of_pos_mul_pos hprod_d
      rw [hk_gap]
      exact mul_pos (mul_pos (by linarith) hA13) (by linarith)
    linarith
  have hk2_pos : 0 < k2 := lt_trans hk1_pos hk12
  have h1k1 : 0 < 1 + k1 * u := by nlinarith only [hk1_pos, hu]
  have h1k2 : 0 < 1 + k2 * u := by nlinarith only [hk2_pos, hu]
  have hprod_f : 0 < (1 + k1 * u) * (1 + k2 * u) := mul_pos h1k1 h1k2
  have hf_gap : (1 + k1 * u) * (1 + k2 * u) * (f2 - f1) = u * (k2 - k1) := by
    calc
      (1 + k1 * u) * (1 + k2 * u) * (f2 - f1)
          = (1 + k1 * u) * ((1 + k2 * u) * f2) - (1 + k2 * u) * ((1 + k1 * u) * f1) := by ring
      _ = (1 + k1 * u) * (k2 * u) - (1 + k2 * u) * (k1 * u) := by rw [hf2, hf1]
      _ = u * (k2 - k1) := by ring
  have hf12 : f1 < f2 := by
    have hsub : 0 < f2 - f1 := by
      apply pos_of_pos_mul_pos hprod_f
      rw [hf_gap]
      exact mul_pos hu (by linarith)
    linarith
  have hpb_ca : ((126 : R) - 82) * 48 > ((28 : R) - 20) * 208 := by norm_num
  exact ⟨hk1_pos, hk12, hk_gap, hf_gap, hf12, by linarith, hpb_ca⟩

end DropletSkin

/-! ## §6. Theorem 6 — Quartic-Vector Incompressibility Softening (`ζ_f > 0`) -/

section VectorSoftening

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 6 (Exact Quartic-Vector Softening of Nuclear Incompressibility `K_V`).**
At fixed saturation `(n_0, B_sat, M*)`, quartic vector self-coupling `ζ_f = ζ V_0³ / (6 n_0) > 0`
reduces the vector incompressibility from `K_V^{lin} = 9 V_0` to `K_V^{HLS}` satisfying
`(1 + 2 ζ_f) * K_V^{HLS} = K_V^{lin}`, giving exact cleared gap
`(1 + 2 ζ_f) * (K_V^{lin} - K_V^{HLS}) = 2 ζ_f * K_V^{lin} > 0` and strict softening
`0 < K_V^{HLS} < K_V^{lin}`. -/
theorem boguta_bodmer_vector_incompressibility_softening
    (KV_lin KV_hls zeta_f : R) (hKV : 0 < KV_lin) (hzf : 0 < zeta_f)
    (hsoft : (1 + 2 * zeta_f) * KV_hls = KV_lin) :
    (1 + 2 * zeta_f) * (KV_lin - KV_hls) = 2 * zeta_f * KV_lin ∧
    0 < KV_hls ∧
    KV_hls < KV_lin := by
  have hden : 0 < 1 + 2 * zeta_f := by linarith
  have hgap : (1 + 2 * zeta_f) * (KV_lin - KV_hls) = 2 * zeta_f * KV_lin := by
    calc
      (1 + 2 * zeta_f) * (KV_lin - KV_hls)
          = (1 + 2 * zeta_f) * KV_lin - (1 + 2 * zeta_f) * KV_hls := by ring
      _ = (1 + 2 * zeta_f) * KV_lin - KV_lin := by rw [hsoft]
      _ = 2 * zeta_f * KV_lin := by ring
  have hpos : 0 < KV_hls := pos_of_pos_mul_pos hden (by linarith)
  have hlt : KV_hls < KV_lin := by
    have hsub : 0 < KV_lin - KV_hls := by
      apply pos_of_pos_mul_pos hden
      rw [hgap]
      exact mul_pos (by linarith) hKV
    linarith
  exact ⟨hgap, hpos, hlt⟩

end VectorSoftening

/-! ## §7. Honest `§3b-cond` Residual Boundary & Capstone Theorem (Zero Global Instances) -/

/-- **Honest `§3b-cond` Residual Boundary for `N47` + `N44` + `N43` Nuclear-Matter EOS
(`fake_retirements = 0`).**
Zero global instances are declared. Even with all algebraic HVH, global relativistic causality,
quartic-vector conformal relaxation, Skyrme acausality no-go, symmetry-energy softening, and
droplet skin monotonicity theorems proved unconditionally, TWO physical continuum-map premises
remain honestly open:
1. `adopt_n47_fcc_to_rmf_continuum_bridge`: deriving the continuum Boguta–Bodmer / HLS quartic
   vector (`ζ`) and `ω–ρ` (`Λ_V`) RMF effective Lagrangian directly from QOU's discrete `D_3` FCC
   / `N44` simplicial braid lattice.
2. `adopt_droplet_to_finite_nucleus_rhb_skin_map`: upgrading Myers–Swiatecki droplet skins for
   `^{208}Pb` and `^{48}Ca` to full self-consistent finite-nucleus relativistic Hartree–Bogoliubov
   (RHB) proton/neutron density profiles. -/
structure N47NuclearEosContinuumPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  n0 : R
  kF : R
  Mstar : R
  Ef_star : R
  a_v : R
  V0 : R
  zeta : R
  eps_kin : R
  P_kin : R
  U_s : R
  eps_w : R
  P_w : R
  dPw : R
  dEw : R
  dPkin : R
  dEkin : R
  dPs : R
  dEs : R
  hn0 : 0 < n0
  hkF : 0 < kF
  hM : 0 < Mstar
  hEf : Ef_star ^ 2 = kF ^ 2 + Mstar ^ 2
  hav : 0 < a_v
  hV0 : 0 < V0
  hzeta : 0 < zeta
  hfermi : P_kin + eps_kin = n0 * Ef_star
  hvec_eom : 6 * a_v * V0 + zeta * V0 ^ 3 = 6 * n0
  heps_w : 24 * eps_w = 12 * a_v * V0 ^ 2 + 3 * zeta * V0 ^ 4
  hP_w : 24 * P_w = 12 * a_v * V0 ^ 2 + zeta * V0 ^ 4
  hsat : P_kin - U_s + P_w = 0
  hdPw : 6 * dPw = 6 * a_v * V0 + zeta * V0 ^ 3
  hdEw : 6 * dEw = 6 * a_v * V0 + 3 * zeta * V0 ^ 3
  hkin_causal : dPkin < dEkin
  hs_causal : dPs ≤ dEs
  adopt_n47_fcc_to_rmf_continuum_bridge : Prop
  adopt_droplet_to_finite_nucleus_rhb_skin_map : Prop
  h_n47_adopted : adopt_n47_fcc_to_rmf_continuum_bridge
  h_rhb_adopted : adopt_droplet_to_finite_nucleus_rhb_skin_map

/-- **Theorem 7 (Capstone — Conditional `N47 + N44 + N43` Nuclear-Matter EOS Closure).**
Given any `P : N47NuclearEosContinuumPremise R`, HVH saturation, strict vector trace positivity,
strict Fermi sub-conformality, strict quartic-vector conformal-causal window `1/3 < dP_ω/dε_ω < 1`,
and strict global causality `dP < dε` (`c_s² < 1`) hold simultaneously. -/
theorem n47_n44_nuclear_eos_causality_and_skin_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : N47NuclearEosContinuumPremise R) :
    24 * (P.eps_kin + P.U_s + P.eps_w) = 24 * (P.n0 * (P.Ef_star + P.V0)) ∧
    0 < 24 * (P.eps_w - P.P_w) ∧
    P.kF ^ 2 < 3 * P.Ef_star ^ 2 ∧
    P.dEw < 3 * P.dPw ∧
    P.dPw < P.dEw ∧
    P.dPkin + P.dPs + P.dPw < P.dEkin + P.dEs + P.dEw := by
  have h1 := boguta_bodmer_sugahara_toki_hvh_saturation
    P.n0 P.Ef_star P.a_v P.V0 P.zeta P.eps_kin P.P_kin P.U_s P.eps_w P.P_w
    P.hfermi P.hvec_eom P.heps_w P.hP_w
  have h2 := relativistic_rmf_global_causality_and_conformal_window
    P.kF P.Mstar P.Ef_star P.a_v P.V0 P.zeta P.dPw P.dEw P.dPkin P.dEkin P.dPs P.dEs
    P.hkF P.hM P.hEf P.hav P.hV0 (le_of_lt P.hzeta) P.hdPw P.hdEw P.hkin_causal P.hs_causal
  have hV2 : 0 < P.V0 ^ 2 := by nlinarith only [P.hV0]
  have hV4 : 0 < P.V0 ^ 4 := by nlinarith only [hV2]
  have htrace_pos : 0 < 24 * (P.eps_w - P.P_w) := by
    rw [h1.2.1]
    exact mul_pos (by linarith only [P.hzeta]) hV4
  rcases h2 with ⟨_, _, hkF_lt, _, _, hw_strict, _, _, hw_gt_third, htot⟩
  exact ⟨h1.2.2.2 P.hsat, htrace_pos, hkF_lt, hw_gt_third, hw_strict P.hzeta, htot⟩

end QOU.Nuclear.N47N44NuclearEosCausalityAndSkinBridge
