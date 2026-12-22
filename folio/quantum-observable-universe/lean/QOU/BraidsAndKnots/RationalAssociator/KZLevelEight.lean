import QOU.BraidsAndKnots.RationalAssociator.TrieAssociator
import QOU.BraidsAndKnots.RationalAssociator.GeneralStep

/-!
# A rational associator modulo `8`

Bean `qou-rat8`. `Φ₇ = 1 + Φ₂ + Φ₄ + Φ₆` (`phiDeg2`, `phiDeg4`, `phiDeg6` of
`NaturalDenominators.lean`) is a group-like rational associator modulo words of length `8`:
`assocU4_eight`, `GL_eight`. The levels `7` and `8` of the KZ hypothesis follow over every field
(`kzAssociatorExists_le_eight`), with no analysis.

Each equation is one Boolean test on the integer tree `phi6T` of `5806080 · Φ₇`, evaluated by the
Lean kernel, through the soundness theorems of `TrieAssociator.lean`. The pentagon is tested in
degrees `≤ 6` only; degree `7` is free because `Φ₇` is even (`pentagon_of_test_even`).

No `axiom`, no `sorry`, no `native_decide`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct Friedrichs Natural Trie

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-- An integer polynomial with no empty word has constant term `0`. -/
theorem algebraMapInv_ofInt {L : List (ℤ × String)} (h : ∀ kw ∈ L, kw.2.toList ≠ []) :
    FreeAlgebra.algebraMapInv (ofInt L) = 0 := by
  unfold ofInt
  induction L with
  | nil => simp
  | cons kw L ih =>
    simp only [List.map_cons, List.sum_cons, map_add]
    rw [ih fun x hx => h x (List.mem_cons_of_mem _ hx), add_zero, map_zsmul]
    have h0 := h kw List.mem_cons_self
    unfold wordS Natural.word
    cases hs : kw.2.toList with
    | nil => exact absurd hs h0
    | cons c l =>
      rw [List.map_cons, List.map_cons, List.prod_cons, map_mul]
      simp [FreeAlgebra.algebraMapInv]

/-! ### The tree of `Φ₇` and its tests -/

/-- `Φ₇ = 1 + Φ₂ + Φ₄ + Φ₆`, the even rational associator through degree `7`. -/
def phi7Poly : F2 := 1 + phiDeg2 + phiDeg4 + phiDeg6

namespace Trie

/-- The tree of `5806080 · Φ₇`. -/
noncomputable def phi6T : T2 := T2.add (.n 5806080 0 .z .z)
  (T2.add (ofL 241920 numDeg2) (T2.add (ofL 1008 numDeg4) (ofL 2 numDeg6)))

theorem rep_phi6T : Rep 5806080 phi6T phi7Poly := by
  intro R _ _ a b
  simp only [phi6T, phi7Poly, phiDeg2, phiDeg4, phiDeg6, T2.ev_add, ev_ofL, T2.ev_n, T2.ev_z,
    map_add, map_smul, map_one, smul_add, smul_smul]
  rw [show ((5806080 : ℕ) : R) = ((5806080 : ℕ) : ℚ) • (1 : R) by
    rw [Nat.cast_smul_eq_nsmul, nsmul_eq_mul, mul_one]]
  norm_num [add_assoc]

/-- `645120 · 1/(2^k k!)` for `k < 8`; `645120 = 2⁷ · 7!`. -/
def expList8 : List ℕ := [645120, 322560, 80640, 13440, 1680, 168, 14, 1]

theorem repExp8 : RepExp 645120 expList8 8 := by
  intro R _ _ x y
  have hc : ∀ n : ℕ, (n : R) = (n : ℚ) • (1 : R) := fun n => by
    rw [Nat.cast_smul_eq_nsmul, nsmul_eq_mul, mul_one]
  simp only [expList8, pw, T2.ev_n, T2.ev_z, expHalfTrunc, Finset.sum_range_succ,
    Finset.sum_range_zero, map_add, map_smul, map_mul, map_one, eval_X, map_zero, hc, pow_succ, pow_zero,
    mul_add, mul_smul_comm, mul_zero, add_zero, mul_one, one_mul, Nat.factorial, mul_assoc,
    mul_sub]
  module

set_option maxRecDepth 100000 in
/-- `Φ₇(X + c, Y) = Φ₇(X, Y)` for `c` commuting with `X, Y`. -/
theorem noShift_phi6T : T2.noShift phi6T = true := by decide +kernel

set_option maxRecDepth 100000 in
/-- `Φ₇(X, Y + c) = Φ₇(X, Y)` for `c` commuting with `X, Y`. -/
theorem noShift_swap_phi6T : T2.noShift (T2.swap phi6T) = true := by decide +kernel

set_option maxRecDepth 100000 in
/-- `Φ₇` is even. -/
theorem alt_phi6T : T2.isZ (T2.sub (T2.alt phi6T) phi6T) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem invTest_eight : invTest 8 5806080 phi6T = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem hexTest_eight : hexTest 8 5806080 645120 phi6T (pw expList8) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem glTest_eight : glTest 8 5806080 phi6T = true := by decide +kernel

set_option maxRecDepth 100000 in
/-- The pentagon of `Φ₇` in degrees `≤ 6`. -/
theorem pentTest_seven : pentTest 7 5806080 phi6T = true := by decide +kernel

end Trie

theorem algebraMapInv_phi7Poly : FreeAlgebra.algebraMapInv phi7Poly = 1 := by
  simp only [phi7Poly, phiDeg2, phiDeg4, phiDeg6, map_add, map_smul, map_one]
  rw [algebraMapInv_ofInt (by decide), algebraMapInv_ofInt (by decide),
    algebraMapInv_ofInt (by decide)]
  simp

/-- **A rational associator modulo `8`** for `exp(X/2)`: `Φ₇ = 1 + Φ₂ + Φ₄ + Φ₆`. -/
theorem assocU4_eight : AssocU4 8 (expHalfTrunc 8) phi7Poly where
  const := algebraMapInv_phi7Poly
  inv := inv512_of_test (by norm_num) rep_phi6T invTest_eight
  hex := hexagon_of_test (by norm_num) (by norm_num) rep_phi6T repExp8 noShift_phi6T
    noShift_swap_phi6T hexTest_eight
  pent := pentagon_of_test_even (N := 7) (by decide) (by norm_num) rep_phi6T noShift_phi6T
    pentTest_seven alt_phi6T

/-- **`Φ₇` is group-like modulo `FF2 8`.** -/
theorem GL_eight : RationalAssociator.GL 8 phi7Poly :=
  GL_of_test (by norm_num) rep_phi6T glTest_eight

/-- **The levels up to `8`**, from the single element `Φ₇`. -/
theorem assoc_GL_le_eight {N : ℕ} (hN : N ≤ 8) :
    AssocU4 N (expHalfTrunc N) phi7Poly ∧ RationalAssociator.GL N phi7Poly :=
  ⟨(expFamily_expHalfTrunc.assocU4_iff hN).1 (assocU4_eight.trunc hN), FF2_anti hN GL_eight⟩

variable (K : Type*) [CommRing K] [IsDomain K] [Algebra ℚ K]

/-- **The KZ hypothesis at the levels `N ≤ 8`**, over every domain `K` containing `ℚ`. -/
theorem kzAssociatorExists_le_eight (N : ℕ) (hN : N ≤ 8) :
    ∃ Ψ : K ⊗[ℚ] F2, AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ :=
  ⟨(1 : K) ⊗ₜ phi7Poly, assocK_of_assocU4 (assoc_GL_le_eight hN).1,
    GLK_of_GL (assoc_GL_le_eight hN).2⟩

end QOU.BraidsAndKnots.RationalAssociator
