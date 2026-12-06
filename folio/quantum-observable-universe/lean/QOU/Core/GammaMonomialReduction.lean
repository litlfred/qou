import QOU.Core.GammaMonomialAlgebra
import Mathlib.Data.Rat.Floor

/-!
# Reduction of Γ-monomials to one Γ-value, over an arbitrary subgroup of relations

The algebraic part of `QOU.Transcendental.Zeta.GammaKnownCases`, with the subgroup of good
relations (standard relations of algebraic nonzero value) replaced by an arbitrary
`G : AddSubgroup GammaMonomial` that contains the four generators (`StandardMem G`). Nothing
here names a value of `Γ`, `π` or any archimedean function: the only archimedean input is the
proof that `goodRelations` satisfies `StandardMem`, which stays in the transcendental module.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaStandard

open GammaRational

noncomputable section

/-- `G` contains translation, reflection, integer and the `1/6` duplication relation. -/
structure StandardMem (G : AddSubgroup GammaMonomial) : Prop where
  translation : ∀ a : ℚ, Admissible a → translationRel a ∈ G
  reflection : ∀ a : ℚ, (∀ z : ℤ, a ≠ z) → reflectionRel a ∈ G
  integer : ∀ n : ℕ, integerRel n ∈ G
  multiplication_sixth : multiplicationRel 2 (1 / 6) ∈ G

/-- Monomials `w` such that `2w ≡ x·Γ(g) + y·π^{1/2}` modulo `G`. -/
def reducibleTo (G : AddSubgroup GammaMonomial) (g : ℚ) : AddSubgroup GammaMonomial where
  carrier := {w | ∃ x y : ℤ, (2 : ℤ) • w - (x • gammaBasis g + y • sqrtPiBasis) ∈ G}
  zero_mem' := ⟨0, 0, by simp⟩
  add_mem' := by
    rintro w w' ⟨x, y, h⟩ ⟨x', y', h'⟩
    refine ⟨x + x', y + y', ?_⟩
    convert G.add_mem h h' using 1
    simp only [smul_add, add_smul]; abel
  neg_mem' := by
    rintro w ⟨x, y, h⟩
    refine ⟨-x, -y, ?_⟩
    convert G.neg_mem h using 1
    simp only [smul_neg, neg_smul]; abel

variable {G : AddSubgroup GammaMonomial}

theorem le_reducibleTo (G : AddSubgroup GammaMonomial) (g : ℚ) : G ≤ reducibleTo G g := by
  intro r hr
  exact ⟨0, 0, by simpa using G.zsmul_mem hr 2⟩

theorem sqrtPiBasis_mem_reducibleTo (G : AddSubgroup GammaMonomial) (g : ℚ) :
    sqrtPiBasis ∈ reducibleTo G g :=
  ⟨0, 2, by simp⟩

theorem gammaBasis_self_mem_reducibleTo (G : AddSubgroup GammaMonomial) (g : ℚ) :
    gammaBasis g ∈ reducibleTo G g :=
  ⟨2, 0, by simp⟩

theorem gammaBasis_one_mem_reducibleTo (S : StandardMem G) (g : ℚ) :
    gammaBasis 1 ∈ reducibleTo G g := by
  apply le_reducibleTo
  have h := S.integer 0
  rw [integerRel_eq] at h; simpa using h

theorem gammaBasis_half_mem_reducibleTo (S : StandardMem G) (g : ℚ) :
    gammaBasis (1 / 2) ∈ reducibleTo G g := by
  refine ⟨0, 2, ?_⟩
  have h := S.reflection (1 / 2) (not_int_one_div (n := 2) le_rfl)
  rw [reflectionRel_eq] at h
  have e : (1 : ℚ) - 1 / 2 = 1 / 2 := by norm_num
  rw [e] at h
  convert h using 1; simp only [zero_smul, zero_add]; abel

theorem eq_sum_basis (v : GammaMonomial) :
    v = (∑ a ∈ v.1.support, v.1 a • gammaBasis a) + v.2 • sqrtPiBasis := by
  ext x
  · simp [gammaBasis, sqrtPiBasis, Prod.fst_sum, Finsupp.finset_sum_apply, Finsupp.single_apply]
  · simp [gammaBasis, sqrtPiBasis, Prod.snd_sum]

theorem mem_reducibleTo_of_support {g : ℚ} {v : GammaMonomial}
    (h : ∀ a ∈ v.1.support, gammaBasis a ∈ reducibleTo G g) : v ∈ reducibleTo G g := by
  rw [eq_sum_basis v]
  refine (reducibleTo G g).add_mem ((reducibleTo G g).sum_mem fun a ha => ?_)
    ((reducibleTo G g).zsmul_mem (sqrtPiBasis_mem_reducibleTo G g) _)
  exact (reducibleTo G g).zsmul_mem (h a ha) _

/-! ### Translation: every admissible `Γ(a)` reduces to `Γ(r)`, `r ∈ (0, 1]` -/

theorem shift_nat_mem (S : StandardMem G) {a : ℚ} (ha : Admissible a) (n : ℕ) :
    gammaBasis (a + n) - gammaBasis a ∈ G := by
  induction n with
  | zero => simp
  | succ n ih =>
    have han : Admissible (a + n) := fun m h => ha (m + n) (by push_cast; linarith)
    have h := G.add_mem (S.translation _ han) ih
    rw [translationRel_eq] at h
    have e : a + ((n + 1 : ℕ) : ℚ) = a + n + 1 := by push_cast; ring
    rw [e]; convert h using 1; abel

theorem exists_unit_representative (S : StandardMem G) {a : ℚ} (ha : Admissible a) :
    ∃ r : ℚ, 0 < r ∧ r ≤ 1 ∧ (∃ m : ℤ, a = r + m) ∧ gammaBasis a - gammaBasis r ∈ G := by
  set m : ℤ := ⌈a⌉ - 1 with hmdef
  have hlt := Int.ceil_lt_add_one a
  have hle := Int.le_ceil a
  have hr0 : 0 < a - m := by rw [hmdef]; push_cast; linarith
  refine ⟨a - m, hr0, by rw [hmdef]; push_cast; linarith, ⟨m, by ring⟩, ?_⟩
  rcases le_or_gt 0 m with hm | hm
  · have h := shift_nat_mem S (admissible_of_pos hr0) m.toNat
    have e : a - m + ((m.toNat : ℕ) : ℚ) = a := by
      rw [show ((m.toNat : ℕ) : ℚ) = (m : ℚ) by exact_mod_cast Int.toNat_of_nonneg hm]; ring
    rwa [e] at h
  · have h := shift_nat_mem S ha (-m).toNat
    have e : a + (((-m).toNat : ℕ) : ℚ) = a - m := by
      rw [show (((-m).toNat : ℕ) : ℚ) = ((-m : ℤ) : ℚ) by
        exact_mod_cast Int.toNat_of_nonneg (by omega)]; push_cast; ring
    rw [e] at h
    convert G.neg_mem h using 1; abel

/-! ### The tables for `g = 1/3` (denominators dividing 6) and `g = 1/4` (dividing 4) -/

theorem reflectionRel_third_mem (S : StandardMem G) :
    gammaBasis (1 / 3) + gammaBasis (2 / 3) - (2 : ℤ) • sqrtPiBasis ∈ G := by
  have h := S.reflection (1 / 3) (not_int_one_div (n := 3) (by norm_num))
  rw [reflectionRel_eq] at h
  have e : (1 : ℚ) - 1 / 3 = 2 / 3 := by norm_num
  rwa [e] at h

theorem reflectionRel_sixth_mem (S : StandardMem G) :
    gammaBasis (1 / 6) + gammaBasis (5 / 6) - (2 : ℤ) • sqrtPiBasis ∈ G := by
  have h := S.reflection (1 / 6) (not_int_one_div (n := 6) (by norm_num))
  rw [reflectionRel_eq] at h
  have e : (1 : ℚ) - 1 / 6 = 5 / 6 := by norm_num
  rwa [e] at h

theorem reflectionRel_quarter_mem (S : StandardMem G) :
    gammaBasis (1 / 4) + gammaBasis (3 / 4) - (2 : ℤ) • sqrtPiBasis ∈ G := by
  have h := S.reflection (1 / 4) (not_int_one_div (n := 4) (by norm_num))
  rw [reflectionRel_eq] at h
  have e : (1 : ℚ) - 1 / 4 = 3 / 4 := by norm_num
  rwa [e] at h

theorem multiplication_sixth_mem (S : StandardMem G) :
    gammaBasis (1 / 6) + gammaBasis (2 / 3) - gammaBasis (1 / 3) - sqrtPiBasis ∈ G := by
  rw [← multiplicationRel_two_one_sixth]; exact S.multiplication_sixth

/-- `2Γ(2/3) ≡ −2Γ(1/3) + 4·π^{1/2}` (reflection at `1/3`). -/
theorem gammaBasis_two_thirds_mem (S : StandardMem G) :
    gammaBasis (2 / 3) ∈ reducibleTo G (1 / 3) := by
  refine ⟨-2, 4, ?_⟩
  convert G.zsmul_mem (reflectionRel_third_mem S) 2 using 1
  simp only [smul_sub, smul_add, smul_smul]; abel

/-- `2Γ(1/6) ≡ 4Γ(1/3) − 2·π^{1/2}` (duplication at `1/6`, reflection at `1/3`). -/
theorem gammaBasis_one_sixth_mem (S : StandardMem G) :
    gammaBasis (1 / 6) ∈ reducibleTo G (1 / 3) := by
  refine ⟨4, -2, ?_⟩
  convert G.sub_mem (G.zsmul_mem (multiplication_sixth_mem S) 2)
    (G.zsmul_mem (reflectionRel_third_mem S) 2) using 1
  simp only [smul_sub, smul_add, smul_smul]; abel

/-- `2Γ(5/6) ≡ −4Γ(1/3) + 6·π^{1/2}` (reflection at `1/6` and `1/3`, duplication at `1/6`). -/
theorem gammaBasis_five_sixths_mem (S : StandardMem G) :
    gammaBasis (5 / 6) ∈ reducibleTo G (1 / 3) := by
  refine ⟨-4, 6, ?_⟩
  convert G.zsmul_mem (G.add_mem (G.sub_mem
    (reflectionRel_sixth_mem S) (multiplication_sixth_mem S)) (reflectionRel_third_mem S)) 2
    using 1
  simp only [smul_sub, smul_add, smul_smul]; abel

/-- `2Γ(3/4) ≡ −2Γ(1/4) + 4·π^{1/2}` (reflection at `1/4`). -/
theorem gammaBasis_three_quarters_mem (S : StandardMem G) :
    gammaBasis (3 / 4) ∈ reducibleTo G (1 / 4) := by
  refine ⟨-2, 4, ?_⟩
  convert G.zsmul_mem (reflectionRel_quarter_mem S) 2 using 1
  simp only [smul_sub, smul_add, smul_smul]; abel

/-- Reduce `a` to its representative `r ∈ (0, 1]`, keeping `r·N ∈ ℤ`. -/
theorem gammaBasis_mem_reducibleTo_of_unit (S : StandardMem G) {g : ℚ} {N : ℕ} (hN0 : 0 < N)
    {a : ℚ} (ha : Admissible a) (hN : ∃ z : ℤ, a * N = z)
    (hunit : ∀ k : ℤ, 0 < k → k ≤ N → gammaBasis (k / N) ∈ reducibleTo G g) :
    gammaBasis a ∈ reducibleTo G g := by
  obtain ⟨r, hr0, hr1, ⟨m, hm⟩, hgood⟩ := exists_unit_representative S ha
  obtain ⟨z, hz⟩ := hN
  have hNq : (0 : ℚ) < N := by exact_mod_cast hN0
  set k : ℤ := z - m * N with hk
  have hrk : r = k / N := by
    rw [hk]; push_cast; rw [eq_div_iff hNq.ne', ← hz, hm]; ring
  have hk0 : 0 < k := by
    have : (0 : ℚ) < k := by rw [hrk] at hr0; exact (div_pos_iff_of_pos_right hNq).mp hr0
    exact_mod_cast this
  have hkN : k ≤ N := by
    have : (k : ℚ) ≤ N := by rw [hrk] at hr1; exact (div_le_one hNq).mp hr1
    exact_mod_cast this
  have hsum : gammaBasis a = (gammaBasis a - gammaBasis r) + gammaBasis r := by abel
  rw [hsum]
  exact (reducibleTo G g).add_mem (le_reducibleTo G g hgood) (hrk ▸ hunit k hk0 hkN)

/-- Every `Γ(k/6)`, `1 ≤ k ≤ 6`, reduces to `Γ(1/3)` and `π`. -/
theorem gammaBasis_sixths_mem (S : StandardMem G) (k : ℤ) (hk0 : 0 < k) (hk : k ≤ (6 : ℕ)) :
    gammaBasis (k / (6 : ℕ)) ∈ reducibleTo G (1 / 3) := by
  push_cast at hk ⊢
  interval_cases k <;> norm_num
  · exact gammaBasis_one_sixth_mem S
  · exact gammaBasis_self_mem_reducibleTo _ _
  · exact gammaBasis_half_mem_reducibleTo S _
  · exact gammaBasis_two_thirds_mem S
  · exact gammaBasis_five_sixths_mem S
  · exact gammaBasis_one_mem_reducibleTo S _

/-- Every `Γ(k/4)`, `1 ≤ k ≤ 4`, reduces to `Γ(1/4)` and `π`. -/
theorem gammaBasis_quarters_mem (S : StandardMem G) (k : ℤ) (hk0 : 0 < k) (hk : k ≤ (4 : ℕ)) :
    gammaBasis (k / (4 : ℕ)) ∈ reducibleTo G (1 / 4) := by
  push_cast at hk ⊢
  interval_cases k <;> norm_num
  · exact gammaBasis_self_mem_reducibleTo _ _
  · exact gammaBasis_half_mem_reducibleTo S _
  · exact gammaBasis_three_quarters_mem S
  · exact gammaBasis_one_mem_reducibleTo S _

end

end QOU.Transcendental.Zeta.GammaStandard
