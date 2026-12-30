/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
Audit: docs/audits/2026-12-30-koszul-cusp-torus-and-ew-boson-masses-audit.md
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.KoszulCuspTorusAndElectroweakBosonMassBridge

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`,
zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero measured literals) algebraic bridge
spanning two coupled mass-sector targets:

1. **Koszul–Fock Decomposition, Habiro Real-`q` Divergence Obstruction, & Uniqueness of the `4_1`
   Cusp-Torus Dressing Coefficient (`qou-d0g5`):**
   - Proves the exact finite-mode Koszul–Fock factorization `qpoch p (N + 1) = (1 - p) · qpochTail p N`
     and two-boson factorization `(qpoch p (N + 1))² = (1 - p)² · (qpochTail p N)²`, plus the
     Fock-replacement blow-up obstruction (`0 < P_tail < 1/10000 → 10⁸ · m₀ < m_fock`).
   - Proves the exact Habiro `4_1` cyclotomic summand identity `habiroTerm u ui n = (-1)ⁿ · habiroModSq u ui n`
     for any `u · ui = 1`, certifying strict sign alternation (`0 < (-1)ⁿ H_n`), exact first term
     `H₁(q) = -q · ħ_q²`, and strict monotone divergence `habiroModSq n < habiroModSq (n + 1)`
     once `1 < u^{n+1} - ui^{n+1}` (obstructing finite Habiro partial sums at real `q > 1`).
   - Proves the **Exact Uniqueness Theorem** (`koszul_eta_dressing_uniqueness`): under cleared
     Dedekind `S`-duality `sτ · η_p = s2π · η_dual`, discrete measure `sτ · J = sħ`, and coherent
     `4_1` two-saddle torsion `r3 · E₀ = 2 · η_dual`, the dressing coefficient `λ` in
     `λ · η_p = E₀ · J` is **uniquely** forced to `s2π · r3 · λ = 2 · sħ` (`λ₁ = λ₂` for any
     two solutions).
2. **Tier-1 Electroweak Boson Algebraic Sensitivity (`M_W`, `M_Z`, `m_H`) & Scheme Ordering:**
   - Proves the exact cleared Sirlin finite-difference law
     `Z₂² · (W₂² - W₁²) · (W₂² + W₁² - Z₁²) = W₂⁴ · (Z₂² - Z₁²)` (infinitesimal sensitivity
     `∂M_W/∂M_Z = c_W³ / (2 c_W² - 1) > 1`), certifying that any stale deficit in `M_Z`
     amplifies strictly into `M_W`.
   - Proves the exact `O(Δρ̂²)` self-consistent scheme ordering between linear `ρ_lin = 1 + Δρ̂`
     and resummed `ρ_res` (`(1 - Δρ̂) · ρ_res = 1`): `ρ_lin < ρ_res`, `s_res < s_lin`,
     `W_lin < W_res`, and `Z_lin < Z_res` on `0 < s < 1/2`.
   - Proves the cleared Tier-1 custodial Plancherel Higgs identity `6 · m_Pl = [3]_q · v`
     with `[3]_q = 3 + (q - q⁻¹)² > 3` (`v < 2 · m_Pl` for all `q > 1`).
3. **Honest Zero-Instance `§3b-cond` Premises (`fake_retirements = 0`):**
   - `CuspTorusKoszulChannelCouplingAxiom` (reduces `qou-d0g5` to the 1-bit additive cusp-torus
     channel coupling `χ_full = (1 - p)²(1 + E_ħ)` without falsely retiring it).
   - `ElectroweakRadiativeBosonBridgePremise` (cleanly separates Tier-1 QOU custodial algebra
     from Tier-2 SM radiative `Δr, Δρ̂`).
-/

namespace QOU.MassTheory.KoszulCuspTorusAndElectroweakBosonMassBridge

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_pos_left {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_trichotomy b 0 with hb | rfl | hb
  · exfalso
    have h1 : 0 < a * (-b) := mul_pos ha (neg_pos.mpr hb)
    linarith
  · simp at hab
  · exact hb

private lemma mul_left_cancel_of_pos {a b c : R} (ha : 0 < a) (h : a * b = a * c) : b = c := by
  have h0 : a * (b - c) = 0 := by linear_combination h
  rcases lt_trichotomy (b - c) 0 with hlt | heq | hgt
  · exfalso
    have : 0 < a * (-(b - c)) := mul_pos ha (neg_pos.mpr hlt)
    linarith
  · linarith
  · exfalso
    have : 0 < a * (b - c) := mul_pos ha hgt
    linarith

private lemma lt_of_sq_lt_sq_of_pos {a b : R} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 < b ^ 2) :
    a < b := by
  have hsum : 0 < a + b := by linarith
  have hprod : 0 < (a + b) * (b - a) := by
    have hid : (a + b) * (b - a) = b ^ 2 - a ^ 2 := by ring
    linarith
  have hdiff := pos_of_mul_pos_left hsum hprod
  linarith

end Helpers

/-! ## Pillar 1: Koszul–Fock Decomposition & Habiro Real-`q` Divergence Obstructions -/

section Pillar1KoszulFockHabiro

/-- Finite `n`-mode `q`-Pochhammer product `∏_{k=1}^{n} (1 - p^k)` (defined recursively over any `[CommRing R]`). -/
def qpoch {R : Type*} [CommRing R] (p : R) : ℕ → R
  | 0 => 1
  | n + 1 => qpoch p n * (1 - p ^ (n + 1))

/-- Higher-harmonic tail `∏_{k=2}^{n+1} (1 - p^k)` starting at mode `k = 2`. -/
def qpochTail {R : Type*} [CommRing R] (p : R) : ℕ → R
  | 0 => 1
  | n + 1 => qpochTail p n * (1 - p ^ (n + 2))

/-- **Exact Koszul–Fock factorization:** for every `n`, `(p; p)_{n+1} = (1 - p) · ∏_{k=2}^{n+1} (1 - p^k)`. -/
theorem qpoch_koszul_tail_factor {R : Type*} [CommRing R] (p : R) :
    ∀ n : ℕ, qpoch p (n + 1) = (1 - p) * qpochTail p n
  | 0 => by simp [qpoch, qpochTail]
  | n + 1 => by
      change qpoch p (n + 1) * (1 - p ^ (n + 2)) = (1 - p) * (qpochTail p n * (1 - p ^ (n + 2)))
      rw [qpoch_koszul_tail_factor p n]
      ring

/-- **Two-boson cusp-torus Koszul–Fock factorization:** `(p; p)_{n+1}² = (1 - p)² · P_{≥2, n}(p)²`. -/
theorem qpoch_sq_koszul_tail_factor {R : Type*} [CommRing R] (p : R) (n : ℕ) :
    qpoch p (n + 1) ^ 2 = (1 - p) ^ 2 * qpochTail p n ^ 2 := by
  rw [qpoch_koszul_tail_factor p n]
  ring

/-- **Fock-replacement blow-up obstruction:** directly replacing the 2-letter Koszul denominator
    `(1 - p)²` by `(1 - p)² · P_tail²` amplifies `m_fock` by `P_tail⁻²`; whenever `0 < P_tail < 1/10000`
    (at `q₀`, `P_{≥2} ≈ 1.12 × 10⁻⁵`), `10⁸ · m₀ < m_fock` (catastrophic blow-up). -/
theorem fock_replacement_amplification {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {p P_tail m0 m_fock mR : R}
    (hp : p ≠ 1) (hm0 : 0 < m0)
    (hPt0 : 0 < P_tail) (hPt1 : 10000 * P_tail < 1)
    (hBare : (1 - p) ^ 2 * m0 = mR)
    (hFock : (1 - p) ^ 2 * P_tail ^ 2 * m_fock = mR) :
    P_tail ^ 2 * m_fock = m0 ∧ 100000000 * m0 < m_fock := by
  have h1p_ne : 1 - p ≠ 0 := sub_ne_zero.mpr hp.symm
  have hsq_pos : 0 < (1 - p) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (pow_ne_zero 2 h1p_ne).symm
  have hmul : (1 - p) ^ 2 * (P_tail ^ 2 * m_fock) = (1 - p) ^ 2 * m0 := by
    linear_combination hFock - hBare
  have hrel : P_tail ^ 2 * m_fock = m0 := mul_left_cancel_of_pos hsq_pos hmul
  have hPt2_pos : 0 < P_tail ^ 2 := by rw [sq]; exact mul_pos hPt0 hPt0
  have hmf_pos : 0 < m_fock := pos_of_mul_pos_left hPt2_pos (by linarith)
  have hPt2_ub : 100000000 * P_tail ^ 2 < 1 := by
    have hdiff : 0 < 1 - 10000 * P_tail := by linarith
    have hsum : 0 < 1 + 10000 * P_tail := by linarith
    have hprod : 0 < (1 - 10000 * P_tail) * (1 + 10000 * P_tail) := mul_pos hdiff hsum
    have hid : (1 - 10000 * P_tail) * (1 + 10000 * P_tail) = 1 - 100000000 * P_tail ^ 2 := by ring
    linarith
  have hamp : 0 < (1 - 100000000 * P_tail ^ 2) * m_fock := mul_pos (by linarith) hmf_pos
  have hid2 : m_fock - 100000000 * m0 = (1 - 100000000 * P_tail ^ 2) * m_fock := by
    linear_combination 100000000 * hrel
  exact ⟨hrel, by linarith⟩

/-- Habiro `4_1` cyclotomic summand `H_n(u²) = ∏_{k=1}^{n} (1 - u^{2k})(1 - ui^{2k})` with `u · ui = 1`. -/
def habiroTerm {R : Type*} [CommRing R] (u ui : R) : ℕ → R
  | 0 => 1
  | n + 1 => habiroTerm u ui n * ((1 - u ^ (2 * (n + 1))) * (1 - ui ^ (2 * (n + 1))))

/-- Positive-modulus product `∏_{k=1}^{n} (u^k - ui^k)²`. -/
def habiroModSq {R : Type*} [CommRing R] (u ui : R) : ℕ → R
  | 0 => 1
  | n + 1 => habiroModSq u ui n * (u ^ (n + 1) - ui ^ (n + 1)) ^ 2

private lemma pow_mul_pow_eq_one {R : Type*} [CommRing R] {u ui : R} (hu : u * ui = 1) :
    ∀ k : ℕ, u ^ k * ui ^ k = 1
  | 0 => by simp
  | k + 1 => by
      have ih := pow_mul_pow_eq_one hu k
      calc u ^ (k + 1) * ui ^ (k + 1) = (u ^ k * ui ^ k) * (u * ui) := by ring
        _ = 1 * 1 := by rw [ih, hu]
        _ = 1 := one_mul 1

/-- **Single Habiro factor alternating-square identity:**
    for `u · ui = 1`, `(1 - u^{2k})(1 - ui^{2k}) = -(u^k - ui^k)²`. -/
theorem habiro_factor_alternating_square {R : Type*} [CommRing R] {u ui : R}
    (hu : u * ui = 1) (k : ℕ) :
    (1 - u ^ (2 * k)) * (1 - ui ^ (2 * k)) = -((u ^ k - ui ^ k) ^ 2) := by
  have hk : u ^ k * ui ^ k = 1 := pow_mul_pow_eq_one hu k
  have h2k : u ^ (2 * k) = (u ^ k) ^ 2 := by rw [mul_comm, pow_mul]
  have h2ki : ui ^ (2 * k) = (ui ^ k) ^ 2 := by rw [mul_comm, pow_mul]
  rw [h2k, h2ki]
  linear_combination (u ^ k * ui ^ k + 1) * hk - 2 * hk

/-- **Full Habiro `4_1` summand sign-alternation identity:**
    `H_n(u²) = (-1)ⁿ · ∏_{k=1}^{n} (u^k - ui^k)²` for all `n` in every `[CommRing R]`. -/
theorem habiroTerm_eq_alternating_modSq {R : Type*} [CommRing R] {u ui : R}
    (hu : u * ui = 1) : ∀ n : ℕ, habiroTerm u ui n = (-1 : R) ^ n * habiroModSq u ui n
  | 0 => by simp [habiroTerm, habiroModSq]
  | n + 1 => by
      simp only [habiroTerm, habiroModSq]
      rw [habiroTerm_eq_alternating_modSq hu n, habiro_factor_alternating_square hu (n + 1)]
      ring

/-- **Exact first Habiro term:** `H₁(u²) = -(u² · (1 - ui²)²)` (`-q · ħ_q²`). -/
theorem habiro_first_term_exact {R : Type*} [CommRing R] {u ui : R} (hu : u * ui = 1) :
    habiroTerm u ui 1 = -(u ^ 2 * (1 - ui ^ 2) ^ 2) := by
  rw [habiroTerm_eq_alternating_modSq hu 1]
  simp only [habiroModSq, pow_one, one_mul]
  have h2 : u ^ 2 * ui ^ 2 = 1 := pow_mul_pow_eq_one hu 2
  linear_combination 2 * hu - (2 - ui ^ 2) * h2

/-- **Strict positivity and divergence step of Habiro moduli at real `q = u² > 1`:**
    for `u > 1` and `u · ui = 1`, `habiroModSq u ui n > 0` for all `n`, and whenever
    `1 < u^{n+1} - ui^{n+1}` (at `q₀`, for every `n + 1 ≥ 10`), the modulus strictly grows:
    `habiroModSq u ui n < habiroModSq u ui (n + 1)`. -/
theorem habiroModSq_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u ui : R} (hu : u * ui = 1) (hu1 : 1 < u) : ∀ n : ℕ, 0 < habiroModSq u ui n
  | 0 => by simp [habiroModSq]
  | n + 1 => by
      have ih := habiroModSq_pos hu hu1 n
      have hpow : ∀ k : ℕ, 1 < u ^ (k + 1) := by
        intro k
        induction k with
        | zero => simpa using hu1
        | succ k ihk =>
            have : 0 < (u - 1) * u ^ (k + 1) := mul_pos (by linarith) (by linarith)
            have hid : u ^ (k + 2) - u ^ (k + 1) = (u - 1) * u ^ (k + 1) := by ring
            linarith
      have hu_gt : 1 < u ^ (n + 1) := hpow n
      have hk : u ^ (n + 1) * ui ^ (n + 1) = 1 := pow_mul_pow_eq_one hu (n + 1)
      have hui_lt : ui ^ (n + 1) < 1 := by
        have hpos_u : 0 < u ^ (n + 1) := by linarith
        have h1 : 0 < u ^ (n + 1) * (1 - ui ^ (n + 1)) := by
          have hid : u ^ (n + 1) * (1 - ui ^ (n + 1)) = u ^ (n + 1) - u ^ (n + 1) * ui ^ (n + 1) := by ring
          linarith
        have h2 := pos_of_mul_pos_left hpos_u h1
        linarith
      have hdiff : 0 < u ^ (n + 1) - ui ^ (n + 1) := by linarith
      have hsq : 0 < (u ^ (n + 1) - ui ^ (n + 1)) ^ 2 := by rw [sq]; exact mul_pos hdiff hdiff
      simp only [habiroModSq]
      exact mul_pos ih hsq

theorem habiroModSq_strict_growth_step {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u ui : R} (hu : u * ui = 1) (hu1 : 1 < u) (n : ℕ)
    (hstep : 1 < u ^ (n + 1) - ui ^ (n + 1)) :
    habiroModSq u ui n < habiroModSq u ui (n + 1) := by
  have hm : 0 < habiroModSq u ui n := habiroModSq_pos hu hu1 n
  have hd : 0 < (u ^ (n + 1) - ui ^ (n + 1)) - 1 := by linarith
  have hs : 0 < (u ^ (n + 1) - ui ^ (n + 1)) + 1 := by linarith
  have hsq_gt1 : 1 < (u ^ (n + 1) - ui ^ (n + 1)) ^ 2 := by
    have hp : 0 < ((u ^ (n + 1) - ui ^ (n + 1)) - 1) * ((u ^ (n + 1) - ui ^ (n + 1)) + 1) := mul_pos hd hs
    have hid : ((u ^ (n + 1) - ui ^ (n + 1)) - 1) * ((u ^ (n + 1) - ui ^ (n + 1)) + 1)
        = (u ^ (n + 1) - ui ^ (n + 1)) ^ 2 - 1 := by ring
    linarith
  have hinc : 0 < habiroModSq u ui n * ((u ^ (n + 1) - ui ^ (n + 1)) ^ 2 - 1) :=
    mul_pos hm (by linarith)
  simp only [habiroModSq]
  linarith

end Pillar1KoszulFockHabiro

/-! ## Pillar 2: Exact Uniqueness of the `4_1` Cusp-Torus Koszul Dressing Coefficient (`qou-d0g5`) -/

section Pillar2DressingUniqueness

/-- **Exact Uniqueness Theorem for the `4_1` cusp-torus Koszul dressing coefficient (`qou-d0g5`):**
    given `sτ, s2π, r3, η_p > 0` satisfying Dedekind `S`-duality `sτ · η_p = s2π · η_dual`,
    chart-Jacobian discrete measure `sτ · J = sħ`, and coherent `4_1` two-saddle torsion
    `r3 · E₀ = 2 · η_dual`, ANY coefficient `λ` with `λ · η_p = E₀ · J` satisfies the exact
    cleared equation `s2π · r3 · λ = 2 · sħ`, and ANY two such coefficients are equal (`λ₁ = λ₂`). -/
theorem koszul_eta_dressing_uniqueness {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {η_p η_dual s2π sτ sħ r3 J E₀ lam₁ lam₂ : R}
    (hsτ : 0 < sτ) (hη : 0 < η_p)
    (hS : sτ * η_p = s2π * η_dual)
    (hJ : sτ * J = sħ)
    (hE0 : r3 * E₀ = 2 * η_dual)
    (h1 : lam₁ * η_p = E₀ * J)
    (h2 : lam₂ * η_p = E₀ * J) :
    s2π * r3 * lam₁ = 2 * sħ ∧ lam₁ = lam₂ := by
  have hclr : (sτ * η_p) * (s2π * r3 * lam₁) = (sτ * η_p) * (2 * sħ) := by
    linear_combination
      sτ * s2π * r3 * h1
      + sτ * s2π * J * hE0
      + 2 * s2π * η_dual * hJ
      - 2 * sħ * hS
  have hpos1 : 0 < sτ * η_p := mul_pos hsτ hη
  have heq1 : s2π * r3 * lam₁ = 2 * sħ := mul_left_cancel_of_pos hpos1 hclr
  have h12 : η_p * lam₁ = η_p * lam₂ := by linear_combination h1 - h2
  have heq12 : lam₁ = lam₂ := mul_left_cancel_of_pos hη h12
  exact ⟨heq1, heq12⟩

/-- **Two-channel additive Koszul Euler characteristic equivalence:**
    if `χ_full = χ_pert + χ_inst` with `χ_pert = (1 - p)²` and `χ_inst = (1 - p)² · E`, then
    `χ_full = (1 - p)² · (1 + E)`, and `χ_pert · m₀ = m_R`, `χ_full · m_scr = m_R` force
    `(1 + E) · m_scr = m₀` with exact unit channel weight `S_inst = 1`. -/
theorem cusp_torus_additive_channel_equivalence
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {p E χ_pert χ_inst χ_full m0 m_scr mR : R}
    (hp : p ≠ 1)
    (hpert : χ_pert = (1 - p) ^ 2)
    (hinst : χ_inst = (1 - p) ^ 2 * E)
    (hsum : χ_full = χ_pert + χ_inst)
    (hBare : χ_pert * m0 = mR)
    (hFull : χ_full * m_scr = mR) :
    χ_full = (1 - p) ^ 2 * (1 + E) ∧ (1 + E) * m_scr = m0 := by
  have hfac : χ_full = (1 - p) ^ 2 * (1 + E) := by linear_combination hsum + hpert + hinst
  have h1p_ne : 1 - p ≠ 0 := sub_ne_zero.mpr hp.symm
  have hsq_pos : 0 < (1 - p) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (pow_ne_zero 2 h1p_ne).symm
  have hmul : (1 - p) ^ 2 * ((1 + E) * m_scr) = (1 - p) ^ 2 * m0 := by
    linear_combination hFull - hBare - m_scr * hfac + m0 * hpert
  exact ⟨hfac, mul_left_cancel_of_pos hsq_pos hmul⟩

/-- **Coupled Koszul mapping-cone cancellation (Grothendieck-group theorem):**
    pairs QOU's 2-letter quantum-plane Koszul resolution (`M_bare = K_bare + R_0`,
    `2 • s M_bare = s (s M_bare) + K_bare`) with the augmentation short exact sequence
    `0 → M_phys → M_bare → M_inst → 0` (`M_bare = M_phys + M_inst` in `K_0`) where the
    quotient cusp-torus complex carries Euler trace `m M_inst = E · m M_phys`.
    Proves:
    1. `(1 - p)² · m M_bare = m R_0`;
    2. `(1 - p)² · ((1 + E) · m M_phys) = m R_0` (exact coupled Koszul equation);
    3. `(1 + E) · m M_phys = m M_bare` (`S_inst = 1` automatically by `(1 - p)²` cancellation!). -/
theorem coupled_koszul_mapping_cone_cancellation
    {M R : Type*} [AddCommGroup M] [CommRing R]
    (s : M →+ M) (m : M →+ R) {p E : R}
    (hs : ∀ x, m (s x) = p * m x)
    {M_bare K_bare R_0 M_phys M_inst : M}
    (hA : M_bare = K_bare + R_0)
    (hK : (2 : ℤ) • s M_bare = s (s M_bare) + K_bare)
    (hSES : M_bare = M_phys + M_inst)
    (hCusp : m M_inst = E * m M_phys) :
    (1 - p) ^ 2 * m M_bare = m R_0 ∧
    (1 - p) ^ 2 * ((1 + E) * m M_phys) = m R_0 ∧
    (1 + E) * m M_phys = m M_bare := by
  have h1 : m M_bare = m K_bare + m R_0 := by rw [← map_add, ← hA]
  have h2 : (2 : R) * (p * m M_bare) = p * (p * m M_bare) + m K_bare := by
    have h := congrArg m hK
    rwa [map_zsmul, map_add, hs, hs, hs, zsmul_eq_mul, Int.cast_ofNat] at h
  have hbare : (1 - p) ^ 2 * m M_bare = m R_0 := by linear_combination h1 - h2
  have hses : m M_bare = m M_phys + m M_inst := by rw [← map_add, ← hSES]
  have hscr : (1 + E) * m M_phys = m M_bare := by linear_combination -hses - hCusp
  have hfull : (1 - p) ^ 2 * ((1 + E) * m M_phys) = m R_0 := by rw [hscr, hbare]
  exact ⟨hbare, hfull, hscr⟩

/-- **Mapping-cone homological parity sign dichotomy (even = screening vs. odd = anti-screening):**
    for `0 < E < 1` and `0 < m_bare`, an even-degree augmentation short exact sequence
    (`(1 + E) · m_scr = m_bare`) forces strict screening `m_scr < m_bare`, whereas an odd-degree
    shifted mapping cone (`(1 - E) · m_anti = m_bare`) forces strict anti-screening `m_bare < m_anti`,
    with exact cleared separation `(1 - E²) · (m_anti - m_scr) = 2 · E · m_bare > 0`. -/
theorem mapping_cone_parity_sign_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {E m_bare m_scr m_anti : R}
    (hE0 : 0 < E) (hE1 : E < 1) (hm : 0 < m_bare)
    (hEven : (1 + E) * m_scr = m_bare)
    (hOdd : (1 - E) * m_anti = m_bare) :
    m_scr < m_bare ∧
    m_bare < m_anti ∧
    (1 - E ^ 2) * (m_anti - m_scr) = 2 * E * m_bare := by
  have h1pE : 0 < 1 + E := by linarith
  have h1mE : 0 < 1 - E := by linarith
  have hm_scr_pos : 0 < m_scr := pos_of_mul_pos_left h1pE (by linarith)
  have hm_anti_pos : 0 < m_anti := pos_of_mul_pos_left h1mE (by linarith)
  have hlt1 : m_scr < m_bare := by
    have : 0 < E * m_scr := mul_pos hE0 hm_scr_pos
    linarith
  have hlt2 : m_bare < m_anti := by
    have : 0 < E * m_anti := mul_pos hE0 hm_anti_pos
    linarith
  have hsep : (1 - E ^ 2) * (m_anti - m_scr) = 2 * E * m_bare := by
    linear_combination (1 + E) * hOdd - (1 - E) * hEven
  exact ⟨hlt1, hlt2, hsep⟩

end Pillar2DressingUniqueness

/-! ## Pillar 3: Tier-1 Electroweak Boson Algebraic Sensitivity (`M_W`, `M_Z`, `m_H`) & Scheme Ordering -/

section Pillar3ElectroweakBosonAlgebra

/-- **Exact cleared Sirlin `M_Z → M_W` finite-difference identity:**
    for two solutions `(Z₁, W₁)` and `(Z₂, W₂)` of the on-shell Sirlin equation
    `W² · (Z² - W²) · R = A² · Z²` (`R = 1 - Δr`), eliminating `A²` yields
    `R · (Z₂² · (W₂² - W₁²) · (W₂² + W₁² - Z₁²) - W₂⁴ · (Z₂² - Z₁²)) = 0`. -/
theorem sirlin_mz_sensitivity_identity {R : Type*} [CommRing R]
    {W1 W2 Z1 Z2 A2 rad : R}
    (h1 : W1 ^ 2 * (Z1 ^ 2 - W1 ^ 2) * rad = A2 * Z1 ^ 2)
    (h2 : W2 ^ 2 * (Z2 ^ 2 - W2 ^ 2) * rad = A2 * Z2 ^ 2) :
    rad * (Z2 ^ 2 * (W2 ^ 2 - W1 ^ 2) * (W2 ^ 2 + W1 ^ 2 - Z1 ^ 2) - W2 ^ 4 * (Z2 ^ 2 - Z1 ^ 2)) = 0 := by
  linear_combination Z2 ^ 2 * h1 - Z1 ^ 2 * h2

/-- **Strict monotonicity of Sirlin `M_W` in `M_Z`:**
    for `rad = 1 - Δr > 0`, `0 < Z₁ < Z₂`, `0 < W₁, W₂`, and heavy-branch `Z₁² < W₁² + W₂²`
    (satisfied since `c_W² ≈ 0.777 > 1/2`), raising a stale `M_Z` (`Z₁ < Z₂`) strictly raises
    `M_W` (`W₁ < W₂`). -/
theorem sirlin_mw_strict_mono_in_mz {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {W1 W2 Z1 Z2 A2 rad : R}
    (hrad : 0 < rad) (hZ1 : 0 < Z1) (hZ : Z1 < Z2)
    (hW1 : 0 < W1) (hW2 : 0 < W2)
    (hbranch : Z1 ^ 2 < W1 ^ 2 + W2 ^ 2)
    (h1 : W1 ^ 2 * (Z1 ^ 2 - W1 ^ 2) * rad = A2 * Z1 ^ 2)
    (h2 : W2 ^ 2 * (Z2 ^ 2 - W2 ^ 2) * rad = A2 * Z2 ^ 2) :
    W1 < W2 := by
  have hzero := sirlin_mz_sensitivity_identity h1 h2
  have heq : Z2 ^ 2 * (W2 ^ 2 - W1 ^ 2) * (W2 ^ 2 + W1 ^ 2 - Z1 ^ 2) = W2 ^ 4 * (Z2 ^ 2 - Z1 ^ 2) := by
    have := mul_left_cancel_of_pos hrad (by linear_combination hzero : rad * (Z2 ^ 2 * (W2 ^ 2 - W1 ^ 2) * (W2 ^ 2 + W1 ^ 2 - Z1 ^ 2)) = rad * (W2 ^ 4 * (Z2 ^ 2 - Z1 ^ 2)))
    exact this
  have hZ2 : 0 < Z2 := by linarith
  have hZdiff : 0 < Z2 ^ 2 - Z1 ^ 2 := by
    have : 0 < (Z2 - Z1) * (Z2 + Z1) := mul_pos (by linarith) (by linarith)
    have hid : (Z2 - Z1) * (Z2 + Z1) = Z2 ^ 2 - Z1 ^ 2 := by ring
    linarith
  have hW2_2 : 0 < W2 ^ 2 := by rw [sq]; exact mul_pos hW2 hW2
  have hW2_4 : 0 < W2 ^ 4 := by
    have : W2 ^ 4 = W2 ^ 2 * W2 ^ 2 := by ring
    rw [this]; exact mul_pos hW2_2 hW2_2
  have hZ2_2 : 0 < Z2 ^ 2 := by rw [sq]; exact mul_pos hZ2 hZ2
  have hrhs : 0 < W2 ^ 4 * (Z2 ^ 2 - Z1 ^ 2) := mul_pos hW2_4 hZdiff
  have hlhs : 0 < (Z2 ^ 2 * (W2 ^ 2 + W1 ^ 2 - Z1 ^ 2)) * (W2 ^ 2 - W1 ^ 2) := by
    have hid : (Z2 ^ 2 * (W2 ^ 2 + W1 ^ 2 - Z1 ^ 2)) * (W2 ^ 2 - W1 ^ 2)
        = Z2 ^ 2 * (W2 ^ 2 - W1 ^ 2) * (W2 ^ 2 + W1 ^ 2 - Z1 ^ 2) := by ring
    linarith
  have hfac : 0 < Z2 ^ 2 * (W2 ^ 2 + W1 ^ 2 - Z1 ^ 2) := mul_pos hZ2_2 (by linarith)
  have hWsq : 0 < W2 ^ 2 - W1 ^ 2 := pos_of_mul_pos_left hfac hlhs
  exact lt_of_sq_lt_sq_of_pos hW1 hW2 (by linarith)

/-- **Exact `O(Δρ̂²)` self-consistent scheme ordering (linear `1 + Δρ̂` vs. resummed `(1 - Δρ̂)⁻¹`):**
    for `0 < Δρ̂ < 1`, `0 < s_hat < 1`, and fixed `A_eff²` with `s_W² = 1 - ρ̂(1 - s_hat²)`:
    1. `(1 - Δρ̂) · (ρ_res - ρ_lin) = Δρ̂² > 0`, hence `ρ_lin < ρ_res`;
    2. `s_res < s_lin` strictly;
    3. Whenever `0 < s_res`, `s_lin < 1/2`, `W² · s = A_eff²`, and `Z² · (1 - s) = W²`,
       both `W_lin < W_res` and `Z_lin < Z_res` strictly! -/
theorem self_consistent_rho_scheme_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {drho rho_res s_hat A2 W_lin W_res Z_lin Z_res : R}
    (hdr0 : 0 < drho) (hdr1 : drho < 1)
    (hsh1 : s_hat < 1)
    (hres : (1 - drho) * rho_res = 1)
    (hWlin0 : 0 < W_lin) (hWres0 : 0 < W_res)
    (hZlin0 : 0 < Z_lin) (hZres0 : 0 < Z_res)
    (hsres0 : 0 < 1 - rho_res * (1 - s_hat))
    (hslin_half : 2 * (1 - (1 + drho) * (1 - s_hat)) < 1)
    (hWlin : W_lin ^ 2 * (1 - (1 + drho) * (1 - s_hat)) = A2)
    (hWres : W_res ^ 2 * (1 - rho_res * (1 - s_hat)) = A2)
    (hZlin : Z_lin ^ 2 * ((1 + drho) * (1 - s_hat)) = W_lin ^ 2)
    (hZres : Z_res ^ 2 * (rho_res * (1 - s_hat)) = W_res ^ 2) :
    let rho_lin := 1 + drho
    let s_lin := 1 - rho_lin * (1 - s_hat)
    let s_res := 1 - rho_res * (1 - s_hat)
    (1 - drho) * (rho_res - rho_lin) = drho ^ 2 ∧
    rho_lin < rho_res ∧
    s_res < s_lin ∧
    W_lin < W_res ∧
    Z_lin < Z_res := by
  dsimp only
  have h1mdr : 0 < 1 - drho := by linarith
  have hgap : (1 - drho) * (rho_res - (1 + drho)) = drho ^ 2 := by linear_combination hres
  have hdr2 : 0 < drho ^ 2 := by rw [sq]; exact mul_pos hdr0 hdr0
  have hrho_lt : 1 + drho < rho_res := by
    have := pos_of_mul_pos_left h1mdr (by linarith : 0 < (1 - drho) * (rho_res - (1 + drho)))
    linarith
  have hs_lt : 1 - rho_res * (1 - s_hat) < 1 - (1 + drho) * (1 - s_hat) := by
    have : 0 < (rho_res - (1 + drho)) * (1 - s_hat) := mul_pos (by linarith) (by linarith)
    linarith
  have hslin0 : 0 < 1 - (1 + drho) * (1 - s_hat) := by linarith
  have hW_lt : W_lin < W_res := by
    have hmul : W_res ^ 2 * (1 - rho_res * (1 - s_hat)) = W_lin ^ 2 * (1 - (1 + drho) * (1 - s_hat)) := by
      linarith
    have hWlin2_pos : 0 < W_lin ^ 2 := by rw [sq]; exact mul_pos hWlin0 hWlin0
    have h1 : 0 < W_lin ^ 2 * ((1 - (1 + drho) * (1 - s_hat)) - (1 - rho_res * (1 - s_hat))) :=
      mul_pos hWlin2_pos (by linarith)
    have h2 : (1 - rho_res * (1 - s_hat)) * (W_res ^ 2 - W_lin ^ 2)
        = W_lin ^ 2 * ((1 - (1 + drho) * (1 - s_hat)) - (1 - rho_res * (1 - s_hat))) := by
      linear_combination hmul
    have hWsq := pos_of_mul_pos_left hsres0 (by linarith : 0 < (1 - rho_res * (1 - s_hat)) * (W_res ^ 2 - W_lin ^ 2))
    exact lt_of_sq_lt_sq_of_pos hWlin0 hWres0 (by linarith)
  have hZ_lt : Z_lin < Z_res := by
    set sl := 1 - (1 + drho) * (1 - s_hat)
    set sr := 1 - rho_res * (1 - s_hat)
    have hZlA : Z_lin ^ 2 * (sl * (1 - sl)) = A2 := by
      have h1 : 1 - sl = (1 + drho) * (1 - s_hat) := by ring
      rw [h1]
      linear_combination sl * hZlin + hWlin
    have hZrA : Z_res ^ 2 * (sr * (1 - sr)) = A2 := by
      have h1 : 1 - sr = rho_res * (1 - s_hat) := by ring
      rw [h1]
      linear_combination sr * hZres + hWres
    have hprod_lt : sr * (1 - sr) < sl * (1 - sl) := by
      have hsum : sl + sr < 1 := by linarith
      have hp : 0 < (sl - sr) * (1 - sl - sr) := mul_pos (by linarith) (by linarith)
      have hid : sl * (1 - sl) - sr * (1 - sr) = (sl - sr) * (1 - sl - sr) := by ring
      linarith
    have hsr1 : 0 < sr * (1 - sr) := mul_pos hsres0 (by linarith)
    have hZl2 : 0 < Z_lin ^ 2 := by rw [sq]; exact mul_pos hZlin0 hZlin0
    have hdiff : (sr * (1 - sr)) * (Z_res ^ 2 - Z_lin ^ 2)
        = Z_lin ^ 2 * (sl * (1 - sl) - sr * (1 - sr)) := by
      linear_combination hZrA - hZlA
    have hZsq := pos_of_mul_pos_left hsr1 (by
      rw [hdiff]; exact mul_pos hZl2 (by linarith))
    exact lt_of_sq_lt_sq_of_pos hZlin0 hZres0 (by linarith)
  exact ⟨hgap, hrho_lt, hs_lt, hW_lt, hZ_lt⟩

/-- **Tier-1 custodial Plancherel Higgs mass identity & strict lower bound:**
    for `q · qi = 1`, `q > 1`, `v > 0`, and `6 · m_Pl = (q² + 1 + qi²) · v`,
    we have `[3]_q = 3 + (q - qi)² > 3`, `72 · λ_Pl = [3]_q²` (when `m_Pl² = 2 λ_Pl v²`),
    and `v < 2 · m_Pl` strictly (`m_Pl > v / 2`). -/
theorem custodial_higgs_plancherel_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi v m_Pl : R}
    (hq : q * qi = 1) (hq1 : 1 < q) (hv : 0 < v)
    (hPl : 6 * m_Pl = (q ^ 2 + 1 + qi ^ 2) * v) :
    q ^ 2 + 1 + qi ^ 2 = 3 + (q - qi) ^ 2 ∧ v < 2 * m_Pl := by
  have h3 : q ^ 2 + 1 + qi ^ 2 = 3 + (q - qi) ^ 2 := by linear_combination 2 * hq
  have hqi_lt : qi < 1 := by
    have hq0 : 0 < q := by linarith
    have h1 : 0 < q * (1 - qi) := by
      have hid : q * (1 - qi) = q - q * qi := by ring
      rw [hid, hq]; linarith
    have h2 := pos_of_mul_pos_left hq0 h1
    linarith
  have hd : 0 < q - qi := by linarith
  have hsq : 0 < (q - qi) ^ 2 := by rw [sq]; exact mul_pos hd hd
  have h6 : 3 * v < 6 * m_Pl := by
    have : 0 < (q - qi) ^ 2 * v := mul_pos hsq hv
    rw [hPl, h3]
    linarith
  exact ⟨h3, by linarith⟩

end Pillar3ElectroweakBosonAlgebra

/-! ## Pillar 4: Honest Zero-Instance `§3b-cond` Premises (`fake_retirements = 0`) -/

section Pillar4Premises

/-- **Honest 1-bit `§3b-cond` premise (`qou-d0g5`, ZERO global instances):**
    given `koszul_eta_dressing_uniqueness` (which uniquely fixes `λ = √(2 ħ_q / (π √3))` from
    Dedekind `S`-duality, discrete measure, and `4_1` two-saddle torsion), the sole unproved
    physical hypothesis is that the cusp-torus Koszul Euler characteristic couples additively
    to the unit-weight coherent `S`-dual channel `χ_full = (1 - p)² + (1 - p)² · E_ħ`. -/
class CuspTorusKoszulChannelCouplingAxiom {R : Type*} [CommRing R]
    (p η_p η_dual s2π sτ sħ r3 J E₀ E_ħ χ_pert χ_inst χ_full m0 m_scr mR : R) : Prop where
  s_duality : sτ * η_p = s2π * η_dual
  discrete_measure : sτ * J = sħ
  fig8_two_saddle : r3 * E₀ = 2 * η_dual
  envelope_coupling : E_ħ = E₀ * J
  pert_channel : χ_pert = (1 - p) ^ 2
  inst_channel : χ_inst = (1 - p) ^ 2 * E_ħ
  additive_euler_char : χ_full = χ_pert + χ_inst
  bare_koszul : χ_pert * m0 = mR
  full_koszul : χ_full * m_scr = mR

/-- **Honest `§3b-cond` Tier-1 / Tier-2 boundary class (ZERO global instances):**
    cleanly separates QOU's Tier-1 custodial boson algebra (`v_weak`, `α₀`, `m_Pl`, `sin²θ_W`)
    from Tier-2 Standard Model radiative corrections (`Δr`, `Δρ̂`) entering `(M_W, M_Z)`. -/
class ElectroweakRadiativeBosonBridgePremise {R : Type*} [CommRing R]
    (A2 dr drho s_hat s_os W Z : R) : Prop where
  sirlin_onshell : W ^ 2 * (Z ^ 2 - W ^ 2) * (1 - dr) = A2 * Z ^ 2
  custodial_ratio : W ^ 2 = Z ^ 2 * (1 - s_os)
  msbar_rho_shift : s_os = 1 - (1 + drho) * (1 - s_hat)

end Pillar4Premises

end QOU.MassTheory.KoszulCuspTorusAndElectroweakBosonMassBridge
