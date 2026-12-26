import MathlibExt.BinaryIcosahedralSL
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.ZMod.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Complex.Basic

/-!
# Braids, the binary icosahedral group, and the deformed sign

Four facts behind the Bring / SU(2) / braid picture
(`docs/audits/2026-12-04-bring-su2-weyl-deformation-duality.md`, Addendum 5).

1. **The deformed sign.** In the Hecke algebra a generator satisfies
   `σ² = (q - q⁻¹) σ + 1`, so a one-dimensional character sends `σ` to `q` or
   to `-q⁻¹` (`hecke_char_eigen`). The second is the deformed sign; at `q = 1`
   it is the sign `-1`.
2. **No angle for S₅.** Every character of `S₅` into a commutative monoid
   squares to `1` (`perm_char_sq`): with values in `U(1)` the only angles are
   `0` and `π`.
3. **Braids onto 2I.** The images `S = [[1,1],[0,1]]`, `T = [[1,0],[-1,1]]` of
   the braid generators of `B₃` satisfy the braid relation over `ℤ/5`
   (`braid_rel`). With `a = -S`, `b = S T` they satisfy the binary icosahedral
   relations `a⁵ = b³ = (ab)² = -1` (`icosa_rel`), and they generate all of
   `SL(2, 𝔽₅)`, which has 120 elements (`generates`, `card_SL`). Since
   `SL(2, 𝔽₅) ≅ 2I` and `2I / ±1 ≅ A₅`, this is the chain
   `B₃ ↠ 2I ⊂ SU(2)`, `2I ↠ A₅ ⊂ S₅ = Aut(Bring)`. The isomorphism
   `2I ≅ SL(2, 𝔽₅)` is `BinaryIcosahedral.twoIEquivSL`, for the group `2I` of unit
   quaternions over any commutative ring with one half and a golden ratio.
4. **The parameter Klein group.** On `ℂ`, conjugation `q ↦ q̄` and inversion
   in the unit circle `q ↦ q̄⁻¹` compose, in either order, to bar `q ↦ q⁻¹`
   (`inversion_comp_conj`, `conj_comp_inversion`); inversion fixes exactly
   the unit circle (`inversion_fixed_iff`).
-/

namespace QOU.BringsSurface.BringBraidIcosahedral

/-- A character of the Hecke relation takes the value `q` or the deformed
sign `-q⁻¹`. Over an integral domain with `q` a unit, `q⁻¹ = Ring.inverse q`
(over a field: `q ≠ 0` and `q⁻¹`). -/
theorem hecke_char_eigen {R : Type*} [CommRing R] [IsDomain R] (q x : R) (hq : IsUnit q) :
    x ^ 2 = (q - Ring.inverse q) * x + 1 ↔ x = q ∨ x = -Ring.inverse q := by
  have hqq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  constructor
  · intro h
    have : (x - q) * (x + Ring.inverse q) = 0 := by linear_combination h - hqq
    rcases mul_eq_zero.mp this with h1 | h1
    · exact Or.inl (sub_eq_zero.mp h1)
    · exact Or.inr (eq_neg_of_add_eq_zero_left h1)
  · rintro (rfl | rfl)
    · linear_combination hqq
    · linear_combination hqq

/-- Every character of `S₅` into a commutative monoid squares to `1`. -/
theorem perm_char_sq {M : Type*} [CommMonoid M] (f : Equiv.Perm (Fin 5) →* M)
    (σ : Equiv.Perm (Fin 5)) : f σ ^ 2 = 1 := by
  induction σ using Equiv.Perm.swap_induction_on with
  | one => simp
  | swap_mul g x y hxy ih =>
    rw [map_mul, mul_pow, ih, mul_one, sq, ← map_mul, Equiv.swap_mul_self, map_one]

abbrev M5 := Matrix (Fin 2) (Fin 2) (ZMod 5)

/-- Image of the first braid generator of `B₃` in `SL(2, ℤ/5)`. -/
def S5 : M5 := !![1, 1; 0, 1]

/-- Image of the second braid generator of `B₃` in `SL(2, ℤ/5)`. -/
def T5 : M5 := !![1, 0; -1, 1]

theorem braid_rel : S5 * T5 * S5 = T5 * S5 * T5 := by decide

theorem det_S5 : S5.det = 1 := by decide

theorem det_T5 : T5.det = 1 := by decide

/-- The binary icosahedral relations `a⁵ = b³ = (ab)² = -1`. -/
theorem icosa_rel :
    (-S5) ^ 5 = -1 ∧ (S5 * T5) ^ 3 = -1 ∧ (-S5 * (S5 * T5)) ^ 2 = -1 := by decide

/-- Evaluate a word in `s`, `t`. -/
def evalWord : List Char → M5
  | [] => 1
  | c :: w => (if c = 's' then S5 else T5) * evalWord w

/-- 120 words, one for each element of `SL(2, 𝔽₅)` (breadth-first search). -/
def words : List String := ["","s","t","ss","st","ts","tt","sss","sst","sts","stt","tss","tts","ttt","ssss","ssst","ssts","sstt","stss","stts","sttt","tsss","tsst","ttss","ttts","tttt","sssst","sssts","ssstt","sstss","sstts","ssttt","stsss","stsst","sttss","sttts","stttt","tssss","tssst","tsstt","ttsss","ttsst","tttss","tttts","ssssts","sssstt","ssstss","ssstts","sssttt","sstsss","sstsst","ssttss","ssttts","sstttt","stssss","stssst","stsstt","sttsss","sttsst","stttss","stttts","tsssst","tssstt","tsstts","tssttt","ttssss","ttssst","ttsstt","tttsss","tttsst","ttttss","sssstss","sssstts","ssssttt","ssstsss","ssstsst","sssttss","sssttts","ssstttt","sstssss","sstssst","sstsstt","ssttsss","sstttss","sstttts","stsssst","stssstt","stsstts","stssttt","sttssss","stttsss","sttttss","tsssstt","tsssttt","ttsssst","ttssstt","ttssttt","tttssss","tttssst","tttsstt","ttttsss","sssstsss","sssstsst","ssssttss","ssssttts","sssstttt","ssstssss","ssstsstt","sstsstts","sstssttt","ssttssss","stsssstt","stsssttt","sttsssst","stttssss","stttssst","tsssstts","tsssttts","ttttssss","ssstsstts"]

theorem words_length : words.length = 120 := by decide

/-- `S5` and `T5` generate all of `SL(2, 𝔽₅)`. -/
theorem generates :
    ∀ M : M5, M.det = 1 → M ∈ words.map (fun w => evalWord w.toList) := by
  decide +kernel

/-- `SL(2, 𝔽₅)` has 120 elements. -/
theorem card_SL : (Finset.univ.filter fun M : M5 => M.det = 1).card = 120 := by
  decide +kernel

/-! ### The mirror is inner at the `2I` level

The mirror `σᵢ ↦ σᵢ⁻¹` sends `S5 ↦ S5⁻¹` and `T5 ↦ T5⁻¹`. In `SL(2, 𝔽₅)` this
is conjugation by `D5 = diag(2, 3)`, because `-1 = 2²` is a square mod 5.
So the image `2I` cannot see the chirality bit: the mirror only acts as an
inner automorphism there. -/

/-- Conjugating element for the mirror. -/
def D5 : M5 := !![2, 0; 0, 3]

/-- Inverse of `S5`. -/
def S5inv : M5 := !![1, -1; 0, 1]

/-- Inverse of `T5`. -/
def T5inv : M5 := !![1, 0; 1, 1]

theorem S5inv_T5inv : S5 * S5inv = 1 ∧ T5 * T5inv = 1 := by decide

theorem det_D5 : D5.det = 1 := by decide

/-- `D5` conjugates each generator to its inverse, and `D5² = -1`. -/
theorem mirror_inner :
    D5 * S5 = S5inv * D5 ∧ D5 * T5 = T5inv * D5 ∧ D5 * D5 = -1 := by decide


/-- Inversion in the unit circle. -/
noncomputable def inversion (q : ℂ) : ℂ := (starRingEnd ℂ q)⁻¹

theorem inversion_comp_conj (q : ℂ) : inversion (starRingEnd ℂ q) = q⁻¹ := by
  simp [inversion]

theorem conj_comp_inversion (q : ℂ) : starRingEnd ℂ (inversion q) = q⁻¹ := by
  simp [inversion]

theorem inversion_fixed_iff (q : ℂ) (hq : q ≠ 0) :
    inversion q = q ↔ q * starRingEnd ℂ q = 1 := by
  have hc : starRingEnd ℂ q ≠ 0 := by simpa using hq
  unfold inversion
  constructor
  · intro h
    nth_rewrite 1 [← h]
    exact inv_mul_cancel₀ hc
  · intro h
    exact inv_eq_of_mul_eq_one_left h

end QOU.BringsSurface.BringBraidIcosahedral
