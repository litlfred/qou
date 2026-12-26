import HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate

/-!
# Scope-(a) Modular-Data Corroboration: Beasley–Witten $SU(2)_k$ Localization vs Hecke/TL MTC (`bwhk`)

Bean `bwhk` (parent `rtep`, sibling of `hkmt` and `bwse`).

## Honest Epistemic Scope (STRICT — `AGENTS.md` §Axiomatization-is-NOT-a-Proof)

That non-abelian Chern–Simons / Beasley–Witten localization on `S³ / 2I = Σ(2,3,5)` outputs the
semisimplified Hecke / Temperley–Lieb modular tensor category is a **physics / gauge-QFT
identification**, NOT a Lean theorem derivable without formalising 3d Chern–Simons path integrals.
Per `AGENTS.md` §Axiomatization-is-NOT-a-Proof, this module **refuses** to package that QFT
identification as a mock class or axiom claiming closure.

Instead, following `bwhk`'s explicit **scope-(a)** specification, this module proves **unconditionally
over `[CommRing R]` (`0 sorry`, `0` `[Field]` binders, `0` `Real.*`)** the exact cyclotomic algebraic
identities matching the gauge-side Beasley–Witten / Witten–Reshetikhin–Turaev `SU(2)_k` modular
formulas against the Hecke / Temperley–Lieb modular `(sMatrix, tMatrix)` of
`HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate` (`hkmt`), paired with the 50-dps numerical
surgery-and-modular corroboration witness
`computations/probes/bwhk_beasley_witten_hecke_modular_corroboration.py`:

1. **§1 — Weyl-Character `S`-Kernel & Casimir Framing `T`-Twist Match (`[CommRing R]`):**
   - `bw_weyl_kernel_eq_qDelta_mul_hecke_sMatrix`: on irreps `a = i + 1, b = j + 1 ∈ {1, …, k + 1}`,
     the Beasley–Witten `SU(2)_k` Weyl-numerator holonomy pairing `ζ^{ab} - ζ^{-ab}` equals
     `(ζ - ζ⁻¹) · (sMatrix ζ k)_{i,j}`, with vacuum row `(sMatrix ζ k)_{0,j} = [j + 1]_ζ`.
   - `bw_casimir_twist_eq_hecke_tMatrix`: the shifted `SU(2)_k` quadratic Casimir Dehn-twist phase
     `ω · ω^{j(j + 2)}` (`4 C₂(j) = j(j + 2) = (j + 1)² - 1`) equals `(tMatrix ω k)_{j,j}` entrywise,
     and off-diagonal entries vanish identically.

2. **§2 — Division-Free Chebyshev / McKay Mark Polynomials (`keystone_lr_amplitude_level7.py` Bridge):**
   - `qInt_chebyshev_mark_expansions`: proves for **every** unit `ζ : Rˣ` in **every** `[CommRing R]`
     (`t := qInt ζ 2 = ζ + ζ⁻¹`) the exact polynomial identities
     `[1] = 1`, `[2] = t`, `[3] = t² - 1`, `[4] = t³ - 2t`, `[5] = t⁴ - 3t² + 1`, and
     `[5] + 1 = t⁴ - 3t² + 2`, algebraically unifying `(sMatrix ζ k)_{0,j}` with the `n = 5`
     value-map polynomial targets tested numerically at `ℓ = 7` (`2 cos(mπ/7)`) in
     `keystone_lr_amplitude_level7.py`.

3. **§3 — Exact `Σ(2,3,5) = S³ / 2I` Icosahedral Root Slice (`ℓ = 5`, `k = 3`, `IsPrimitiveRoot ζ 10`):**
   - `sigma235_icosahedral_modular_identities`: over any `[CommRing R]` holding a
     primitive `10`-th root `ζ : Rˣ`:
     * `qInt ζ 5 = 0` (exact affine-`Ê₈` / `2I` mark-5 truncation `[5]_ζ = 0`);
     * `qInt ζ 4 = 1` and `qInt ζ 3 = qInt ζ 2` (palindrome symmetry `[5 - a]_ζ = [a]_ζ`);
     * `(qInt ζ 2) ^ 2 = qInt ζ 2 + 1` (exact golden-ratio Fibonacci fusion identity `d₁² = d₁ + 1`);
     * `∑ j : Fin 4, ((sMatrix ζ 3) 0 j) ^ 2 = 4 + 2 * qInt ζ 2` and
       `(qDelta ζ) ^ 2 * (4 + 2 * qInt ζ 2) = -10` (cleared global dimension `D² = 5 + √5` of `#4365`).
   - `sigma235_zmod11_witness`: unconditional `ZMod 11` witness (`ζ = 2 ∈ (ZMod 11)ˣ`, primitive
     `10`-th root of unity) certifying non-vacuity of every hypothesis.

-- Ref: [beasleywitten2005] https://doi.org/10.4310/jdg/1143593746
-- Ref: [kirbymelvin1991] Kirby & Melvin, Invent. Math. 105 (1991) 473-545, https://doi.org/10.1007/BF01232277
-- Ref: [lawrence-zagier-1999] Asian J. Math. 3 (1999), 93–108
-- Ref: [turaev1994] Quantum invariants of knots and 3-manifolds, ch. II
-/

namespace QOU.HeckeTemperleyLieb.BWHeckeCorroboration

open Finset QOU.HeckeTemperleyLieb.TLRootOfUnity

/-! ## §1 — Gauge-Side Weyl Kernel & Quadratic Casimir Twist vs Hecke `(sMatrix, tMatrix)` -/

section GaugeVsHeckeModularFormulas

variable {R : Type*} [CommRing R]

/-- Beasley–Witten / Witten–Reshetikhin–Turaev unnormalised `SU(2)_k` Weyl-character pairing
`ζ^{(i+1)(j+1)} - ζ^{-(i+1)(j+1)}` at shifted level `ℓ = k + 2`. -/
def bwWeylKernel (ζ : Rˣ) (k : ℕ) : Matrix (Fin (k + 1)) (Fin (k + 1)) R :=
  fun i j => tildeS ζ (i.val + 1) (j.val + 1)

/-- Beasley–Witten / Chern–Simons `SU(2)_k` quadratic Casimir Dehn-twist diagonal matrix
`diag(ω · ω^{j(j+2)})`, where `4 C₂(j) = j(j + 2)` on the `(j + 1)`-dimensional `SU(2)` irrep. -/
def bwCasimirTwistMatrix (ω : Rˣ) (k : ℕ) : Matrix (Fin (k + 1)) (Fin (k + 1)) R :=
  Matrix.diagonal fun j => (ω : R) * ((ω ^ ((j.val : ℤ) * ((j.val : ℤ) + 2)) : Rˣ) : R)

/-- **Exact Weyl-Kernel = `(ζ - ζ⁻¹) · sMatrix` Identity (`0 sorry`, `[CommRing R]`):**
At every level `k` and over every commutative ring `R`, the gauge-side Weyl-numerator matrix
`bwWeylKernel ζ k` equals `qDelta ζ • sMatrix ζ k`, and the vacuum row `(sMatrix ζ k) 0 j`
is identically the Hecke quantum dimension `qInt ζ (j + 1)`. -/
theorem bw_weyl_kernel_eq_qDelta_mul_hecke_sMatrix (ζ : Rˣ) (k : ℕ) :
    bwWeylKernel ζ k = qDelta ζ • sMatrix ζ k ∧
    ∀ j : Fin (k + 1), sMatrix ζ k 0 j = qIntBal ζ (j.val + 1) := by
  refine ⟨?_, fun j => by simp [sMatrix]⟩
  ext i j
  simp only [bwWeylKernel, Matrix.smul_apply, smul_eq_mul, sMatrix, tildeS_eq_qDelta_mul_qInt]

/-- **Exact Shifted Quadratic Casimir Twist = Hecke `tMatrix` Identity (`0 sorry`, `[CommRing R]`):**
At every level `k` and unit `ω : Rˣ`, `bwCasimirTwistMatrix ω k = tMatrix ω k` as `(k+1) × (k+1)`
matrices over `R` (`1 + j(j + 2) = (j + 1)^2`). -/
theorem bw_casimir_twist_eq_hecke_tMatrix (ω : Rˣ) (k : ℕ) :
    bwCasimirTwistMatrix ω k = tMatrix ω k := by
  unfold bwCasimirTwistMatrix tMatrix thetaW
  congr 1
  funext j
  have h1 : (ω : R) = ((ω ^ (1 : ℤ) : Rˣ) : R) := by rw [zpow_one]
  rw [h1, val_zpow_mul_val_zpow]
  congr 2
  push_cast
  ring

end GaugeVsHeckeModularFormulas

/-! ## §2 — Division-Free Chebyshev / McKay Mark Polynomials (`keystone_lr_amplitude_level7` Bridge) -/

section ChebyshevMarkBridge

/-- Two-term Chebyshev recurrence `qInt ζ (n + 2) = qInt ζ 2 * qInt ζ (n + 1) - qInt ζ n`
over any `[CommRing R]` (`0` division). -/
theorem qInt_add_two {R : Type*} [CommRing R] (ζ : Rˣ) (n : ℕ) :
    qIntBal ζ (n + 2) = qIntBal ζ 2 * qIntBal ζ (n + 1) - qIntBal ζ n := by
  have hq2 : qIntBal ζ 2 = (ζ : R) + ((ζ⁻¹ : Rˣ) : R) := by simp [qIntBal]
  have hstep_pow : ((ζ ^ ((n + 1 : ℕ) : ℤ) : Rˣ) : R) =
      (ζ : R) * ((ζ ^ (n : ℤ) : Rˣ) : R) := by
    rw [zpow_natCast, zpow_natCast, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, pow_succ']
  have hlhs : qIntBal ζ (n + 2) =
      ((ζ ^ ((n + 1 : ℕ) : ℤ) : Rˣ) : R) + ((ζ⁻¹ : Rˣ) : R) * qIntBal ζ (n + 1) := rfl
  have hn1 : qIntBal ζ (n + 1) =
      ((ζ ^ (n : ℤ) : Rˣ) : R) + ((ζ⁻¹ : Rˣ) : R) * qIntBal ζ n := rfl
  have hcancel : (ζ : R) * ((ζ⁻¹ : Rˣ) : R) = 1 := Units.mul_inv ζ
  linear_combination hlhs + hstep_pow - (ζ : R) * hn1 - qIntBal ζ (n + 1) * hq2 - qIntBal ζ n * hcancel

/-- **Exact Chebyshev / McKay Mark Polynomial Expansions (`0 sorry`, `[CommRing R]`):**
For **every** unit `ζ : Rˣ` in **every** commutative ring `R`, putting `t := qInt ζ 2` (`= ζ + ζ⁻¹`),
the division-free quantum integers `qInt ζ m` (`1 ≤ m ≤ 5`) coincide identically with the
polynomials evaluated in `keystone_lr_amplitude_level7.py` on the `n = 5` block labels
`((5), (4,1), (3,2), (3,1,1))`. -/
theorem qInt_chebyshev_mark_expansions {R : Type*} [CommRing R] (ζ : Rˣ) :
    let t : R := qIntBal ζ 2
    t = (ζ : R) + ((ζ⁻¹ : Rˣ) : R) ∧
    qIntBal ζ 1 = 1 ∧
    qIntBal ζ 2 = t ∧
    qIntBal ζ 3 = t ^ 2 - 1 ∧
    qIntBal ζ 4 = t ^ 3 - 2 * t ∧
    qIntBal ζ 5 = t ^ 4 - 3 * t ^ 2 + 1 ∧
    qIntBal ζ 5 + 1 = t ^ 4 - 3 * t ^ 2 + 2 := by
  intro t
  have ht : t = (ζ : R) + ((ζ⁻¹ : Rˣ) : R) := by simp [t, qIntBal]
  have hq1 : qIntBal ζ 1 = 1 := by simp [qIntBal]
  have hq2 : qIntBal ζ 2 = t := rfl
  have hq3 : qIntBal ζ 3 = t ^ 2 - 1 := by
    rw [qInt_add_two ζ 1, hq2, hq1]; ring
  have hq4 : qIntBal ζ 4 = t ^ 3 - 2 * t := by
    rw [qInt_add_two ζ 2, hq3, hq2]; ring
  have hq5 : qIntBal ζ 5 = t ^ 4 - 3 * t ^ 2 + 1 := by
    rw [qInt_add_two ζ 3, hq4, hq3]; ring
  have hq5_plus : qIntBal ζ 5 + 1 = t ^ 4 - 3 * t ^ 2 + 2 := by
    rw [hq5]; ring
  exact ⟨ht, hq1, hq2, hq3, hq4, hq5, hq5_plus⟩

end ChebyshevMarkBridge

/-! ## §3 — Exact `Σ(2,3,5) = S³ / 2I` Icosahedral Fold Identities (`ℓ = 5`, `k = 3`, `2ℓ = 10`) -/

section Sigma235IcosahedralSlice

/-- **Exact `Σ(2,3,5)` Modular & Golden-Ratio Truncation Identities (`0 sorry`, `[CommRing R]`):**
For any primitive `10`-th root of unity `ζ : Rˣ` (`ℓ = 5`, `k = 3`):
1. `qInt ζ 5 = 0` (the affine-`Ê₈` / binary-icosahedral `2I` mark-5 truncation `[5]_ζ = 0`);
2. `qInt ζ 4 = 1` and `qInt ζ 3 = qInt ζ 2` (palindrome folding `[5 - a]_ζ = [a]_ζ` across the `4` simples);
3. `(qInt ζ 2) ^ 2 = qInt ζ 2 + 1` (the exact golden-ratio Fibonacci equation `d₁² = d₁ + 1`);
4. `∑ j : Fin 4, ((sMatrix ζ 3) 0 j) ^ 2 = 4 + 2 * qInt ζ 2` and
   `(qDelta ζ) ^ 2 * (4 + 2 * qInt ζ 2) = -10` (exact cleared global dimension of `#4365`). -/
theorem sigma235_icosahedral_modular_identities
    {R : Type*} [CommRing R] {ζ : Rˣ}
    (hζ : MathlibExt.RegularRoot ζ 10) :
    qIntBal ζ 5 = 0 ∧
    qIntBal ζ 4 = 1 ∧
    qIntBal ζ 3 = qIntBal ζ 2 ∧
    (qIntBal ζ 2) ^ 2 = qIntBal ζ 2 + 1 ∧
    (∑ j : Fin 4, (sMatrix ζ 3 0 j) ^ 2 = 4 + 2 * qIntBal ζ 2) ∧
    (qDelta ζ) ^ 2 * (4 + 2 * qIntBal ζ 2) = -10 := by
  have hζ10 : MathlibExt.RegularRoot ζ (2 * (3 + 2)) := hζ
  have hδ := qDelta_regular 3 hζ10
  have hζ5_u : ζ ^ 5 = -1 := pow_half_eq_neg_one (ℓ := 5) (by norm_num) hζ
  have hζ5 : (ζ : R) ^ 5 = -1 := by
    have hval := congrArg Units.val hζ5_u
    simpa [Units.val_pow_eq_pow_val] using hval
  have hmul : (ζ : R) * ((ζ⁻¹ : Rˣ) : R) = 1 := Units.mul_inv ζ
  have hq5 : qIntBal ζ 5 = 0 := by
    have h0 : tildeS ζ 5 1 = 0 := tildeS_half_left (ℓ := 5) (by norm_num) hζ 1
    rw [tildeS_eq_qDelta_mul_qInt, mul_one] at h0
    exact cancel_regular hδ (h0.trans (mul_zero _).symm)
  -- Palindrome helper: tildeS ζ (5 - a) 1 = tildeS ζ a 1 for a ≤ 5!
  have hpal : ∀ a : ℕ, a ≤ 5 → qIntBal ζ (5 - a) = qIntBal ζ a := by
    intro a ha
    apply cancel_regular hδ
    rw [qDelta_mul_qInt, qDelta_mul_qInt, Nat.cast_sub ha]
    have hm5 : ((ζ ^ (5 : ℤ) : Rˣ) : R) = -1 := by
      rw [show (5 : ℤ) = ((5 : ℕ) : ℤ) by rfl, zpow_natCast, hζ5_u]
      rfl
    have hm5_neg : ((ζ ^ (-5 : ℤ) : Rˣ) : R) = -1 := by
      rw [show (-5 : ℤ) = -((5 : ℕ) : ℤ) by rfl, zpow_neg, zpow_natCast, hζ5_u, inv_neg, inv_one]
      rfl
    have e1 : ((5 : ℕ) : ℤ) - (a : ℤ) = 5 + -(a : ℤ) := by norm_num; ring
    have e2 : -(5 + -(a : ℤ)) = -5 + (a : ℤ) := by ring
    rw [e1, e2, ← val_zpow_mul_val_zpow, ← val_zpow_mul_val_zpow, hm5, hm5_neg]
    ring
  have hq4 : qIntBal ζ 4 = 1 := by
    have h41 := hpal 1 (by norm_num)
    simpa [ (qInt_chebyshev_mark_expansions ζ).2.1 ] using h41
  have hq3 : qIntBal ζ 3 = qIntBal ζ 2 := hpal 2 (by norm_num)
  have hgolden : (qIntBal ζ 2) ^ 2 = qIntBal ζ 2 + 1 := by
    have hcheb3 := (qInt_chebyshev_mark_expansions ζ).2.2.2.1
    linear_combination -hcheb3 + hq3
  have hsum4 : ∑ j : Fin 4, (sMatrix ζ 3 0 j) ^ 2 = 4 + 2 * qIntBal ζ 2 := by
    rw [Fin.sum_univ_four]
    simp only [sMatrix, Fin.val_zero, Fin.val_one, Fin.val_two]
    change (qIntBal ζ 1) ^ 2 + (qIntBal ζ 2) ^ 2 + (qIntBal ζ 3) ^ 2 + (qIntBal ζ 4) ^ 2 = 4 + 2 * qIntBal ζ 2
    rw [(qInt_chebyshev_mark_expansions ζ).2.1, hq3, hq4]
    linear_combination 2 * hgolden
  have hglob : (qDelta ζ) ^ 2 * (4 + 2 * qIntBal ζ 2) = -10 := by
    have hg := globalDimSq_eq 3 hζ10
    have hrng : ∑ j ∈ range 4, qIntBal ζ (j + 1) ^ 2 = ∑ j : Fin 4, (sMatrix ζ 3 0 j) ^ 2 := by
      rw [← Fin.sum_univ_eq_sum_range (fun j => qIntBal ζ (j + 1) ^ 2) 4]
      refine Finset.sum_congr rfl fun j _ => by simp [sMatrix]
    rw [hrng, hsum4] at hg
    norm_num at hg ⊢
    exact hg
  exact ⟨hq5, hq4, hq3, hgolden, hsum4, hglob⟩

instance fact_prime_eleven : Fact (Nat.Prime 11) := ⟨by norm_num⟩

/-- Concrete unit `2 ∈ (ZMod 11)ˣ` (`2 * 6 = 12 ≡ 1 mod 11`). -/
def two11 : (ZMod 11)ˣ := ⟨2, 6, by decide, by decide⟩

/-- `2 ∈ (ZMod 11)ˣ` is a primitive `10`-th root of unity (`2^5 = 32 ≡ 10 ≡ -1 mod 11`), providing an
unconditional finite-field model inhabiting `sigma235_icosahedral_modular_identities`. -/
theorem two11_isPrimitiveRoot_ten : IsPrimitiveRoot two11 10 := by
  rw [← IsPrimitiveRoot.coe_units_iff]
  refine IsPrimitiveRoot.mk_of_lt (2 : ZMod 11) (by norm_num) (by decide) ?_
  intro l h0 hl
  interval_cases l <;> decide

theorem sigma235_zmod11_witness :
    qIntBal two11 5 = 0 ∧
    (qIntBal two11 2) ^ 2 = qIntBal two11 2 + 1 ∧
    (sMatrix two11 3).det ≠ 0 := by
  have h := sigma235_icosahedral_modular_identities two11_isPrimitiveRoot_ten.regularRoot
  exact ⟨h.1, h.2.2.2.1, nonZeroDivisors.ne_zero (sMatrix_det_regular 3 two11_isPrimitiveRoot_ten.regularRoot)⟩

end Sigma235IcosahedralSlice

end QOU.HeckeTemperleyLieb.BWHeckeCorroboration
