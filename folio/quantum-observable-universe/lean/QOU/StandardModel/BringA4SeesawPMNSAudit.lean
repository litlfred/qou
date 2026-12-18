/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Audit of `ident:bring-a4-seesaw-pmns-weinberg-lock` (S2 sibling, 2026-12-18)

Four small, exact results that bear on the two clauses of the conditional. None uses a
measured value. Tier: every statement here is *standard* (true of any such structure); they
say what the conditional's clauses do and do not determine.

1. **Seesaw scale is not fixed by the seesaw relation.** `seesaw_rescaling`,
   `seesaw_ratio_free_of_MR`: the cleared Type-I relations `M_R m_i = d_i²` are invariant
   under `(M_R, m_i) ↦ (λ M_R, μ m_i)` with `λ μ = 1`; their `M_R`-free content is exactly
   `m_3 d_2² = m_2 d_3²` (when `M_R` is a non-zero-divisor). So the absolute scale is the
   single datum `M_R`.
2. **Exponent selection always lands.** `exponent_selection_brackets` (ordered ring, with the
   Archimedean step as a named hypothesis) and `exponent_selection_brackets_archimedean`
   (its instantiation): for `0 < r < 1`, `0 < T < a`, some `k` gives `r T < a r^k ≤ T`.
   A scale `M_R = M_Z (q²-1)^{-k}` with `k` chosen is therefore a disguised parameter: some `k`
   lands within a factor `r⁻¹` of any target.
3. **`A₄` alone does not give TBM.** `magic_mu_tau_eigen_iff`: for a symmetric "magic"
   (`A₄`-residual-`Z₂`-invariant, row sums equal) Majorana matrix, the TBM column `(0,1,-1)`
   is an eigenvector iff `b = c` (the `μ–τ` exchange, an odd permutation outside `A₄`).
   `magic_not_mu_tau_witness` exhibits a magic matrix over `ℤ` without it. Only the democratic
   column `(1,1,1)` is forced (`magic_democratic_eigen`): `TM₂`, not TBM (Lam 2008).
4. **The 1–2 charged-lepton rotation forces the lower octant.** `octant_deficit_eq` and
   `lower_octant_strict`: with `(u_e3,u_μ3,u_τ3) = (-2z, 1-|z|², -(1+|z|²))`,
   `(2D² - |u_e3|²) - 2|u_μ3|² = |u_e3|²`, i.e. `sin²θ₂₃ < 1/2` strictly when `z ≠ 0`.
5. **Framing and self-conjugacy.** `cp_framing_fixed_iff` and `majorana_bilinear_framing`:
   on a framing value `n` in a ring where `2` is regular, the CP image `n ↦ -n` fixes `n`
   iff `n = 0`; a `νν` bilinear carries framing `2n`.
-/

namespace QOU.StandardModel.BringA4SeesawPMNSAudit

/-! ## §1. The seesaw relation fixes ratios, not the scale -/

/-- Rescaling covariance of the cleared Type-I seesaw relation. -/
theorem seesaw_rescaling {R : Type*} [CommRing R] (MR m d lam mu : R)
    (h : MR * m = d ^ 2) (hlm : lam * mu = 1) :
    (lam * MR) * (mu * m) = d ^ 2 := by
  calc (lam * MR) * (mu * m) = (lam * mu) * (MR * m) := by ring
    _ = d ^ 2 := by rw [hlm, h, one_mul]

/-- The `M_R`-free content of two seesaw relations: if `M_R` is a non-zero-divisor then
`m₃ d₂² = m₂ d₃²`. -/
theorem seesaw_ratio_free_of_MR {R : Type*} [CommRing R] (MR m2 m3 d2 d3 : R)
    (hreg : IsLeftRegular MR) (h2 : MR * m2 = d2 ^ 2) (h3 : MR * m3 = d3 ^ 2) :
    m3 * d2 ^ 2 = m2 * d3 ^ 2 := by
  apply hreg
  show MR * (m3 * d2 ^ 2) = MR * (m2 * d3 ^ 2)
  calc MR * (m3 * d2 ^ 2) = (MR * m3) * d2 ^ 2 := by ring
    _ = d3 ^ 2 * d2 ^ 2 := by rw [h3]
    _ = (MR * m2) * d3 ^ 2 := by rw [h2]; ring
    _ = MR * (m2 * d3 ^ 2) := by ring

/-! ## §2. Exponent selection always brackets a target -/

/-- Ring form, Archimedean step as a named hypothesis `hArch`: for `0 < r`, a target
`T < a` and some `k` with `a r^k ≤ T`, the least such `k` satisfies `r T < a r^k ≤ T`. -/
theorem exponent_selection_brackets {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a r T : R) (hr : 0 < r) (hTa : T < a)
    (hArch : ∃ k : ℕ, a * r ^ k ≤ T) :
    ∃ k : ℕ, r * T < a * r ^ k ∧ a * r ^ k ≤ T := by
  classical
  refine ⟨Nat.find hArch, ?_, Nat.find_spec hArch⟩
  have hk : a * r ^ Nat.find hArch ≤ T := Nat.find_spec hArch
  have hpos : 0 < Nat.find hArch := by
    rcases Nat.eq_zero_or_pos (Nat.find hArch) with h0 | h
    · rw [h0, pow_zero, mul_one] at hk; exact absurd (lt_of_le_of_lt hk hTa) (lt_irrefl a)
    · exact h
  have hmin : ¬ (a * r ^ (Nat.find hArch - 1) ≤ T) :=
    Nat.find_min hArch (Nat.sub_lt hpos one_pos)
  have hlt : T < a * r ^ (Nat.find hArch - 1) := lt_of_not_ge hmin
  have hpow : r ^ Nat.find hArch = r * r ^ (Nat.find hArch - 1) := by
    rw [← pow_succ']; congr 1; omega
  calc r * T < r * (a * r ^ (Nat.find hArch - 1)) := mul_lt_mul_of_pos_left hlt hr
    _ = a * r ^ Nat.find hArch := by rw [hpow]; ring

/-- Instantiation: over an Archimedean ordered field the Archimedean step holds, so for
`0 < r < 1`, `0 < T < a`, some exponent `k` brackets `T` within the factor `r`. -/
theorem exponent_selection_brackets_archimedean {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [Archimedean K] (a r T : K) (hr0 : 0 < r) (hr1 : r < 1)
    (hT : 0 < T) (hTa : T < a) :
    ∃ k : ℕ, r * T < a * r ^ k ∧ a * r ^ k ≤ T := by
  have ha : 0 < a := hT.trans hTa
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (div_pos hT ha) hr1
  refine exponent_selection_brackets a r T hr0 hTa ⟨k, ?_⟩
  have := (lt_div_iff₀' ha).1 hk
  exact this.le

/-! ## §3. `A₄` residual symmetry forces `TM₂`, not TBM -/

/-- Symmetric `3 × 3` Majorana matrix `[[a,b,c],[b,d,e],[c,e,f]]` is *magic* (commutes with the
all-ones matrix `J`, equivalently with the `A₄` residual `Z₂` generator `S = (2J - 3I)/3` in the
charged-lepton `T`-diagonal basis) iff its row sums agree. -/
def Magic {R : Type*} [CommRing R] (a b c d e f : R) : Prop :=
  a + b + c = b + d + e ∧ b + d + e = c + e + f

/-- Every magic matrix has the democratic column `(1,1,1)` as an eigenvector (the `TM₂` column). -/
theorem magic_democratic_eigen {R : Type*} [CommRing R] (a b c d e f : R)
    (h : Magic a b c d e f) :
    a + b + c = a + b + c ∧ b + d + e = a + b + c ∧ c + e + f = a + b + c := by
  obtain ⟨h1, h2⟩ := h
  exact ⟨rfl, h1.symm, (h1.trans h2).symm⟩

/-- For a magic symmetric matrix, the TBM column `v₃ = (0,1,-1)` is an eigenvector iff `b = c`
(`μ–τ` symmetry). `M v₃ = (b - c, d - e, e - f)`. -/
theorem magic_mu_tau_eigen_iff {R : Type*} [CommRing R] (a b c d e f : R)
    (h : Magic a b c d e f) :
    (∃ lam : R, b - c = lam * 0 ∧ d - e = lam * 1 ∧ e - f = lam * (-1)) ↔ b = c := by
  obtain ⟨h1, h2⟩ := h
  constructor
  · rintro ⟨lam, hb, -, -⟩
    have : b - c = 0 := by rw [hb]; ring
    exact sub_eq_zero.mp this
  · intro hbc
    refine ⟨d - e, by rw [hbc]; ring, by ring, ?_⟩
    have hdf : d = f := by subst hbc; linear_combination h2
    rw [hdf]; ring

/-- A magic symmetric integer matrix that is not `μ–τ` symmetric: `[[0,1,2],[1,2,0],[2,0,1]]`.
It is invariant under the `A₄` residual `Z₂` but `(0,1,-1)` is not an eigenvector. -/
theorem magic_not_mu_tau_witness :
    Magic (0 : ℤ) 1 2 2 0 1 ∧
      ¬ (∃ lam : ℤ, (1 : ℤ) - 2 = lam * 0 ∧ (2 : ℤ) - 0 = lam * 1 ∧ (0 : ℤ) - 1 = lam * (-1)) := by
  refine ⟨⟨by norm_num, by norm_num⟩, ?_⟩
  rintro ⟨lam, h, -, -⟩
  norm_num at h

/-! ## §4. The 1–2 charged-lepton rotation forces the lower octant -/

/-- Cleared octant deficit. With `|u_e3|² = 4(t₁²+t₂²)`, `|u_μ3|² = (1-|z|²)²`, `D = 1+|z|²`,
`(2D² - |u_e3|²) - 2|u_μ3|² = |u_e3|²`. Dividing by `2D²(1 - s₁₃²)`, this reads
`1/2 - sin²θ₂₃ = s₁₃² / (2(1 - s₁₃²))`. -/
theorem octant_deficit_eq {R : Type*} [CommRing R] (t1 t2 : R) :
    (2 * (1 + (t1 ^ 2 + t2 ^ 2)) ^ 2 - 4 * (t1 ^ 2 + t2 ^ 2))
      - 2 * (1 - (t1 ^ 2 + t2 ^ 2)) ^ 2 = 4 * (t1 ^ 2 + t2 ^ 2) := by
  ring

/-- Strict lower octant whenever the charged-lepton rotation is nontrivial. -/
theorem lower_octant_strict {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (t1 t2 : R) (hz : t1 ≠ 0 ∨ t2 ≠ 0) :
    2 * (1 - (t1 ^ 2 + t2 ^ 2)) ^ 2 <
      2 * (1 + (t1 ^ 2 + t2 ^ 2)) ^ 2 - 4 * (t1 ^ 2 + t2 ^ 2) := by
  have hpos : 0 < t1 ^ 2 + t2 ^ 2 := by
    rcases hz with h | h
    · have := pow_pos (abs_pos.mpr h) 2
      rw [sq_abs] at this; nlinarith [sq_nonneg t2]
    · have := pow_pos (abs_pos.mpr h) 2
      rw [sq_abs] at this; nlinarith [sq_nonneg t1]
  have := octant_deficit_eq t1 t2
  linarith

/-! ## §5. Framing under the CP image -/

/-- On a framing value `n` (in a ring where `2` is regular) the CP image `n ↦ -n` fixes `n`
iff `n = 0`. With the ruled neutrino framing `+1`, `ν` is not its own CP image. -/
theorem cp_framing_fixed_iff {R : Type*} [CommRing R] (h2 : IsLeftRegular (2 : R)) (n : R) :
    -n = n ↔ n = 0 := by
  constructor
  · intro h
    apply h2
    show 2 * n = 2 * 0
    linear_combination -h
  · rintro rfl; simp

/-- A `νν` (Majorana) bilinear carries framing `2n`; it is framing-neutral only for `n = 0`,
otherwise it needs a framing `-2n` insertion (the `ΔL = 2` condensate). -/
theorem majorana_bilinear_framing {R : Type*} [CommRing R] (h2 : IsLeftRegular (2 : R)) (n : R) :
    n + n = 2 * n ∧ (n + n = 0 ↔ n = 0) ∧ n + n + (-2 * n) = 0 := by
  refine ⟨by ring, ⟨fun h => h2 (by show 2 * n = 2 * 0; linear_combination h), ?_⟩, by ring⟩
  rintro rfl; ring

/-- The ruled neutrino word `σ₁ ∈ B₂` has framing `1` and is not CP-self-conjugate over `ℤ`. -/
theorem neutrino_framing_one_not_self_conjugate : (-(1 : ℤ)) ≠ 1 := by decide

end QOU.StandardModel.BringA4SeesawPMNSAudit
