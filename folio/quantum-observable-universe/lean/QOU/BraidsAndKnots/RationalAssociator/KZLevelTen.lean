import QOU.BraidsAndKnots.RationalAssociator.KZLevelEight
import QOU.BraidsAndKnots.RationalAssociator.NaturalDenominatorsLink
import QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget

/-!
# A rational associator modulo `10`

Bean `qou-rat8`. `Φ₉ = 1 + Φ₂ + Φ₄ + Φ₆ + Φ₈` (`phiDeg2`, …, `phiDeg8` of
`NaturalDenominators.lean`) is a group-like rational associator modulo words of length `10`:
`assocU4_ten`, `GL_ten`. Consequences:

* `kzAssociatorExists_le_ten`: the KZ hypothesis holds at every level `N ≤ 10`, over every domain
  containing `ℚ`, with no analysis; `kzAssociatorExists_of_eleven_le`: `KZAssociatorExists K`
  reduces to its levels `N ≥ 11`.
* `steps_expHalfTrunc_le_nine`, `rationalTower_iff_steps_ten`: the lifting step of
  `GeneralStep.lean` is proved in degrees `3 ≤ d ≤ 9`, so the rational tower rests on `d ≥ 10`.
* `naturalAssociatorsAPS_ten`: the statement of Alekseev, Podkopaeva and Ševera (arXiv:1002.2331,
  Thm 4.2) at level `10`: the degree-`n` part of `Φ₉` has denominators dividing `D(n)`.

As in `KZLevelEight.lean`, each equation is one Boolean test on the integer tree of
`1393459200 · Φ₉`, `1393459200 = D(8)`, evaluated by the Lean kernel through the soundness
theorems of `TrieAssociator.lean`. The pentagon is tested in degrees `≤ 8`; degree `9` is free
because `Φ₉` is even. `Φ₈` is not unique: it may be moved along the `grt₁` direction `[σ₃, σ₅]`,
and `phiDeg8` is one point of that line with natural denominators.

**Cost.** `pentTest_nine` takes the kernel about 70 seconds and 5 GB; the other tests take a few
seconds each.

No `axiom`, no `sorry`, no `native_decide`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct Friedrichs Natural Trie

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-- `Φ₉ = 1 + Φ₂ + Φ₄ + Φ₆ + Φ₈`, the even rational associator through degree `9`. -/
def phi9Poly : F2 := 1 + phiDeg2 + phiDeg4 + phiDeg6 + phiDeg8

namespace Trie

/-- The tree of `1393459200 · Φ₉`. -/
noncomputable def phi8T : T2 := T2.add (.n 1393459200 0 .z .z)
  (T2.add (ofL 58060800 numDeg2) (T2.add (ofL 241920 numDeg4)
    (T2.add (ofL 480 numDeg6) (ofL 1 numDeg8))))

theorem rep_phi8T : Rep 1393459200 phi8T phi9Poly := by
  intro R _ _ a b
  simp only [phi8T, phi9Poly, phiDeg2, phiDeg4, phiDeg6, phiDeg8, T2.ev_add, ev_ofL, T2.ev_n,
    T2.ev_z, map_add, map_smul, map_one, smul_add, smul_smul]
  rw [show ((1393459200 : ℕ) : R) = ((1393459200 : ℕ) : ℚ) • (1 : R) by
    rw [Nat.cast_smul_eq_nsmul, nsmul_eq_mul, mul_one]]
  norm_num [add_assoc]

/-- `185794560 · 1/(2^k k!)` for `k < 10`; `185794560 = 2⁹ · 9!`. -/
def expList10 : List ℕ :=
  [185794560, 92897280, 23224320, 3870720, 483840, 48384, 4032, 288, 18, 1]

theorem repExp10 : RepExp 185794560 expList10 10 := by
  intro R _ _ x y
  have hc : ∀ n : ℕ, (n : R) = (n : ℚ) • (1 : R) := fun n => by
    rw [Nat.cast_smul_eq_nsmul, nsmul_eq_mul, mul_one]
  simp only [expList10, pw, T2.ev_n, T2.ev_z, expHalfTrunc, Finset.sum_range_succ,
    Finset.sum_range_zero, map_add, map_smul, map_mul, map_one, eval_X, map_zero, hc, pow_succ,
    pow_zero, mul_add, mul_smul_comm, mul_zero, add_zero, mul_one, one_mul, Nat.factorial,
    mul_assoc, mul_sub]
  module

set_option maxRecDepth 100000 in
/-- `Φ₉(X + c, Y) = Φ₉(X, Y)` for `c` commuting with `X, Y`. -/
theorem noShift_phi8T : T2.noShift phi8T = true := by decide +kernel

set_option maxRecDepth 100000 in
/-- `Φ₉(X, Y + c) = Φ₉(X, Y)` for `c` commuting with `X, Y`. -/
theorem noShift_swap_phi8T : T2.noShift (T2.swap phi8T) = true := by decide +kernel

set_option maxRecDepth 100000 in
/-- `Φ₉` is even. -/
theorem alt_phi8T : T2.isZ (T2.sub (T2.alt phi8T) phi8T) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem invTest_ten : invTest 10 1393459200 phi8T = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem hexTest_ten : hexTest 10 1393459200 185794560 phi8T (pw expList10) = true := by
  decide +kernel

set_option maxRecDepth 100000 in
theorem glTest_ten : glTest 10 1393459200 phi8T = true := by decide +kernel

set_option maxRecDepth 100000 in
/-- **The degree-`8` certificate**: the pentagon of `Φ₉` in degrees `≤ 8`. -/
theorem pentTest_nine : pentTest 9 1393459200 phi8T = true := by decide +kernel

end Trie

theorem algebraMapInv_phi9Poly : FreeAlgebra.algebraMapInv phi9Poly = 1 := by
  simp only [phi9Poly, phiDeg2, phiDeg4, phiDeg6, phiDeg8, map_add, map_smul, map_one]
  rw [algebraMapInv_ofInt (by decide), algebraMapInv_ofInt (by decide),
    algebraMapInv_ofInt (by decide), algebraMapInv_ofInt (by decide +kernel)]
  simp

/-- **A rational associator modulo `10`** for `exp(X/2)`: `Φ₉ = 1 + Φ₂ + Φ₄ + Φ₆ + Φ₈`. -/
theorem assocU4_ten : AssocU4 10 (expHalfTrunc 10) phi9Poly where
  const := algebraMapInv_phi9Poly
  inv := inv512_of_test (by norm_num) rep_phi8T invTest_ten
  hex := hexagon_of_test (by norm_num) (by norm_num) rep_phi8T repExp10 noShift_phi8T
    noShift_swap_phi8T hexTest_ten
  pent := pentagon_of_test_even (N := 9) (by decide) (by norm_num) rep_phi8T noShift_phi8T
    pentTest_nine alt_phi8T

/-- **`Φ₉` is group-like modulo `FF2 10`.** -/
theorem GL_ten : RationalAssociator.GL 10 phi9Poly :=
  GL_of_test (by norm_num) rep_phi8T glTest_ten

/-- **The levels up to `10`**, from the single element `Φ₉`. -/
theorem assoc_GL_le_ten {N : ℕ} (hN : N ≤ 10) :
    AssocU4 N (expHalfTrunc N) phi9Poly ∧ RationalAssociator.GL N phi9Poly :=
  ⟨(expFamily_expHalfTrunc.assocU4_iff hN).1 (assocU4_ten.trunc hN), FF2_anti hN GL_ten⟩

/-- **The two lifting statements of `GeneralStep.lean` at every degree `3 ≤ d ≤ 9`**, with no
hypothesis: any associator modulo `d` for `exp(X/2)` lifts to degree `d`. -/
theorem steps_expHalfTrunc_le_nine {d : ℕ} (h3 : 3 ≤ d) (h9 : d ≤ 9) :
    PentagonLiftVanishes (expHalfTrunc (d + 1)) d ∧
      FurushoGroupStep (expHalfTrunc (d + 1)) d :=
  steps_of_exists h3 (assoc_GL_le_ten (by omega)).1 (assoc_GL_le_ten (by omega)).2

/-- The rational tower is equivalent to the two lifting statements at `d ≥ 10` only. -/
theorem rationalTower_iff_steps_ten :
    RationalTower ↔ ∀ d, 10 ≤ d →
      PentagonLiftVanishes (expHalfTrunc (d + 1)) d ∧
        FurushoGroupStep (expHalfTrunc (d + 1)) d := by
  rw [rationalTower_iff_steps]
  refine ⟨fun h d hd => h d (by omega), fun h d hd => ?_⟩
  rcases Nat.lt_or_ge d 10 with h' | h'
  · exact steps_expHalfTrunc_le_nine (by omega) (by omega)
  · exact h d h'

section KZ
variable (K : Type*) [CommRing K] [IsDomain K] [Algebra ℚ K]

/-- **The KZ hypothesis at the levels `N ≤ 10`**, over every domain `K` containing `ℚ`. -/
theorem kzAssociatorExists_le_ten (N : ℕ) (hN : N ≤ 10) :
    ∃ Ψ : K ⊗[ℚ] F2, AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ :=
  ⟨(1 : K) ⊗ₜ phi9Poly, assocK_of_assocU4 (assoc_GL_le_ten hN).1,
    GLK_of_GL (assoc_GL_le_ten hN).2⟩

end KZ

/-- `KZAssociatorExists K` reduces to the levels `N ≥ 11`. -/
theorem KZTowerTarget.kzAssociatorExists_of_eleven_le (K : Type*) [Field K] [Algebra ℚ K]
    (h11 : ∀ N : ℕ, 11 ≤ N → ∃ Ψ : K ⊗[ℚ] F2, AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ) :
    KZTowerTarget.KZAssociatorExists K :=
  ⟨fun N _ => if h : N ≤ 10 then kzAssociatorExists_le_ten K N h else h11 N (by omega)⟩

namespace Natural

/-- The parts of `phi9Poly`, indexed by degree. -/
noncomputable def phi9Parts (n : ℕ) : F2 :=
  if n = 0 then 1 else if n = 2 then phiDeg2 else if n = 4 then phiDeg4 else
    if n = 6 then phiDeg6 else if n = 8 then phiDeg8 else 0

/-- **Level `10`: `phi9Poly` is a natural associator modulo `10`.** -/
theorem naturalAssociatorsAPS_ten : ∃ x : ℕ → F2, x 0 = 1 ∧
    (∀ n, 1 ≤ n → x n ∈ HomDeg n ∧ NaturalDeg n (x n)) ∧
    AssocU4 10 (expHalfTrunc 10) (∑ n ∈ Finset.range 10, x n) ∧
    RationalAssociator.GL 10 (∑ n ∈ Finset.range 10, x n) := by
  have hsum : ∑ n ∈ Finset.range 10, phi9Parts n = phi9Poly := by
    simp [Finset.sum_range_succ, phi9Parts, phi9Poly]
  refine ⟨phi9Parts, by simp [phi9Parts], fun n hn => ?_, ?_, ?_⟩
  · have key : ∀ {c m : ℕ} {L : List (ℤ × String)}, (∀ kw ∈ L, kw.2.length = m) →
        ((c : ℚ)⁻¹ • ofInt L) ∈ HomDeg m :=
      fun h => Submodule.smul_mem _ _ (ofInt_mem_HomDeg _ h)
    by_cases h2 : n = 2
    · subst h2; exact ⟨key (by decide), natural_phiDeg2⟩
    by_cases h4 : n = 4
    · subst h4; exact ⟨key (by decide), natural_phiDeg4⟩
    by_cases h6 : n = 6
    · subst h6; exact ⟨key (by decide +kernel), natural_phiDeg6⟩
    by_cases h8 : n = 8
    · subst h8; exact ⟨key (by decide +kernel), natural_phiDeg8⟩
    have h0 : n ≠ 0 := by omega
    simp only [phi9Parts, h0, h2, h4, h6, h8, if_false]
    exact ⟨Submodule.zero_mem _, natural_zero n⟩
  · rw [hsum]; exact assocU4_ten
  · rw [hsum]; exact GL_ten

end Natural

end QOU.BraidsAndKnots.RationalAssociator
