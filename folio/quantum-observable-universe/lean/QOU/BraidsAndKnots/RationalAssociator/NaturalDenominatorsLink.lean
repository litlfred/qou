import QOU.BraidsAndKnots.RationalAssociator.ExplicitLevelFive
import QOU.BraidsAndKnots.RationalAssociator.NaturalDenominators

/-!
# The explicit associator `Φ₅` is natural, and the APŠ statement as a named hypothesis

Bean `qou-rat8`. Companion of `NaturalDenominators.lean`.

* `phi5Poly_eq`: `phi5Poly = 1 + Φ₂ + Φ₄` with `Φ₂ = phiDeg2`, `Φ₄ = phiDeg4`, so the explicit
  rational associator modulo `6` of `ExplicitLevelFive.lean` (`assocU4_five`) has natural
  denominators: `24 = D(2)` in degree `2` and `5760 = D(4)` in degree `4`, both attained.
* `NaturalAssociatorsAPS` (**named hypothesis, no instance**): for every level `N` there is a
  group-like rational associator modulo `N` whose degree-`n` part has denominators dividing `D(n)`.
  This is the truncated form of Alekseev–Podkopaeva–Ševera, Thm 4.2 (arXiv:1002.2331). Their proof
  passes through `GT_p` and Drinfeld's surjectivity of the cyclotomic character, which uses the KZ
  associator, so it sits beside, not inside, the algebraic tower: it does not discharge the
  open degree-`≥ 6` step of `GeneralStep.lean`.
* `naturalAssociatorsAPS_five`: the level-`5` instance, witnessed by `phi5Poly`.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.Natural

open QOU.BraidsAndKnots.RationalAssociator

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-- `Φ₂ = [X, Y]/24` is the degree-`2` part of `phiPoly (1/24)`. -/
theorem phiPoly_eq : phiPoly (1 / 24) = 1 + phiDeg2 := by
  simp only [phiPoly, phiDeg2, ofInt, numDeg2]
  simp [wordS, word, smul_sub, ← Int.cast_smul_eq_zsmul ℚ]
  module

/-- `Φ₄` is the degree-`4` part `phi5Deg4` of `phi5Poly`. -/
theorem phi5Deg4_eq : phi5Deg4 = phiDeg4 := by
  simp only [phi5Deg4, phiDeg4, LXY, brF, ofInt, numDeg4]
  simp [wordS, word, ← Int.cast_smul_eq_zsmul ℚ, smul_smul, mul_sub, sub_mul, mul_assoc,
    smul_sub, smul_add]
  module

/-- **`phi5Poly = 1 + Φ₂ + Φ₄`.** -/
theorem phi5Poly_eq : phi5Poly = 1 + phiDeg2 + phiDeg4 := by
  rw [phi5Poly, phiPoly_eq, phi5Deg4_eq]

/-- Homogeneous elements of degree `n`: the `ℚ`-span of the words of length `n`. -/
def HomDeg (n : ℕ) : Submodule ℚ F2 :=
  Submodule.span ℚ {x | ∃ l : List (Fin 2), l.length = n ∧ x = word l}

theorem ofInt_mem_HomDeg {n : ℕ} (L : List (ℤ × String))
    (h : ∀ kw ∈ L, kw.2.length = n) : ofInt L ∈ HomDeg n := by
  unfold ofInt
  induction L with
  | nil => simp
  | cons kw L ih =>
    simp only [List.map_cons, List.sum_cons]
    refine Submodule.add_mem _ ?_ (ih fun k hk => h k (List.mem_cons_of_mem _ hk))
    rw [← Int.cast_smul_eq_zsmul ℚ]
    refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, ?_, rfl⟩)
    simpa [String.length] using h kw (List.mem_cons_self ..)

/-- **APŠ natural associators, truncated (named hypothesis).** For every `N` there are
homogeneous `x n` of degree `n` with denominators dividing `D(n)`, `x 0 = 1`, whose sum below
`N` is a group-like rational associator modulo `N`. -/
def NaturalAssociatorsAPS : Prop :=
  ∀ N : ℕ, ∃ x : ℕ → F2, x 0 = 1 ∧ (∀ n, 1 ≤ n → x n ∈ HomDeg n ∧ NaturalDeg n (x n)) ∧
    AssocU4 N (expHalfTrunc N) (∑ n ∈ Finset.range N, x n) ∧
    RationalAssociator.GL N (∑ n ∈ Finset.range N, x n)

/-- The parts of `phi5Poly`, indexed by degree. -/
noncomputable def phi5Parts (n : ℕ) : F2 :=
  if n = 0 then 1 else if n = 2 then phiDeg2 else if n = 4 then phiDeg4 else 0

theorem natural_zero (n : ℕ) : NaturalDeg n 0 := by
  simp [NaturalDeg]

/-- **Level `5`: `phi5Poly` is a natural associator modulo `5`.** -/
theorem naturalAssociatorsAPS_five : ∃ x : ℕ → F2, x 0 = 1 ∧
    (∀ n, 1 ≤ n → x n ∈ HomDeg n ∧ NaturalDeg n (x n)) ∧
    AssocU4 5 (expHalfTrunc 5) (∑ n ∈ Finset.range 5, x n) ∧
    RationalAssociator.GL 5 (∑ n ∈ Finset.range 5, x n) := by
  have hsum : ∑ n ∈ Finset.range 5, phi5Parts n = phi5Poly := by
    simp [Finset.sum_range_succ, phi5Parts, phi5Poly_eq]
  refine ⟨phi5Parts, by simp [phi5Parts], fun n hn => ?_, ?_, ?_⟩
  · by_cases h2 : n = 2
    · subst h2
      refine ⟨?_, natural_phiDeg2⟩
      simp only [phi5Parts, phiDeg2]
      exact Submodule.smul_mem _ _ (ofInt_mem_HomDeg _ (by decide))
    by_cases h4 : n = 4
    · subst h4
      refine ⟨?_, natural_phiDeg4⟩
      simp only [phi5Parts, phiDeg4]
      exact Submodule.smul_mem _ _ (ofInt_mem_HomDeg _ (by decide))
    have h0 : n ≠ 0 := by omega
    simp only [phi5Parts, h0, h2, h4, if_false]
    exact ⟨Submodule.zero_mem _, natural_zero n⟩
  · rw [hsum]; exact assocU4_five
  · rw [hsum]; exact GL_five

end QOU.BraidsAndKnots.RationalAssociator.Natural
