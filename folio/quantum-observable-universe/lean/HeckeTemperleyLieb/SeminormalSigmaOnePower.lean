import HeckeTemperleyLieb.Fig8ClassCount

/-!
# The characters of `σ₁ⁿ` in the seminormal representations

In Hoefsmit's seminormal representation `V_μ` of `H_{n+1}(q)` (`seminormalRepEndOf`) the first
generator `σ₁` is diagonal in the basis of standard tableaux: the entries `1, 2` sit in the same
row or the same column, `s₁ T` is never standard, and `σ₁` scales `v_T` by `a(1) = q` or
`a(-1) = -q⁻¹` (`seminormalRepEndOf_σ_zero_apply`). Hence

`χ_μ(σ₁ⁿ) = r_μ qⁿ + c_μ (-q⁻¹)ⁿ`     (`trace_σ_zero_pow`),

with `r_μ`, `c_μ` the numbers of standard tableaux with `2` right of `1` or below it. On the three
diagrams of size `3` these numbers are `(1, 0)`, `(1, 1)` and `(0, 1)`
(`trace_σ_zero_pow_row`, `_hook`, `_col`). Over a commutative ring with `q` generic
(`GenericUnits`); no field.

-- Ref: [hoefsmit1974] Hoefsmit, PhD thesis (UBC 1974)
-- Ref: [ram1997] Ram, Proc. London Math. Soc. 75 (1997), §3
-/

namespace QOU.SchurWeyl.SeminormalSigmaOne

open QOU.Mathlib (StandardYoungTableau)
open TableauCells Seminormal SeminormalRep SeminormalEnd Fig8SeminormalTrace Fig8ClassCount
open GenericParameter (rzpow_natCast)

variable {μ : YoungDiagram} {K : Type*} [CommRing K] (q : K)

/-- `axialDist T 1` is the content of the cell of `2`. -/
theorem axialDist_one (T : StandardYoungTableau μ) (hn : 2 ≤ μ.cells.card) :
    axialDist T 1 = cellContent (cellOf T 2) := by
  rw [axialDist, cellOf_one T (by omega), show (1 + 1 : ℕ) = 2 from rfl, axialDistance]
  simp [cellContent]

/-- The eigenvalue of `σ₁` on `v_T`: `q` when `2` is right of `1`, `-q⁻¹` when it is below. -/
noncomputable def eig (qi : K) (T : StandardYoungTableau μ) : K :=
  if cellOf T 2 = (0, 1) then q else -qi

/-- `σ₁` is diagonal: `ρ(σ₁) v = (T ↦ a(axialDist T 1) · v T)`. -/
theorem genEnd_one_apply (hkn : 1 + 1 ≤ μ.cells.card) (v : StandardYoungTableau μ → K)
    (T : StandardYoungTableau μ) :
    genEnd q 1 le_rfl hkn v T = seminormalParam q (axialDist T 1) * v T := by
  rw [genEnd_apply, Finset.sum_eq_single T]
  · rw [genEntry_diag]
  · intro S _ hS
    rw [genEntry_of_not_admissible q 1 le_rfl hkn (Ne.symm hS)
      (not_admissible_one S hkn), zero_mul]
  · intro h; exact absurd (Finset.mem_univ T) h

theorem genEnd_one_pow_apply (hkn : 1 + 1 ≤ μ.cells.card) (k : ℕ)
    (v : StandardYoungTableau μ → K) (T : StandardYoungTableau μ) :
    (genEnd q 1 le_rfl hkn ^ k) v T = seminormalParam q (axialDist T 1) ^ k * v T := by
  induction k generalizing v with
  | zero => simp
  | succ k ih => rw [pow_succ, Module.End.mul_apply, ih, genEnd_one_apply, ← mul_assoc, pow_succ]

/-- At generic `q` the diagonal entry of `σ₁` is `eig`. -/
theorem seminormalParam_axialDist_one (qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (hn : 2 ≤ μ.cells.card) (T : StandardYoungTableau μ) :
    seminormalParam q (axialDist T 1) = eig q qi T := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hinv : Ring.inverse q = qi := by
    rw [← mul_one (Ring.inverse q), ← hqi, ← mul_assoc, Ring.inverse_mul_cancel q hq, one_mul]
  have h4 : IsUnit (1 - q ^ 4) := by
    have := hq2.isUnit (m := 4) (by norm_num)
    rwa [show (4 : ℤ) = ((4 : ℕ) : ℤ) by norm_num, rzpow_natCast] at this
  rw [axialDist_one T hn, eig]
  rcases cellOf_two T hn with h | h <;> rw [h]
  · simp only [if_true]; simpa [cellContent] using param_one hq h4
  · rw [if_neg (by decide)]
    have := param_neg_one hq h4
    simp only [cellContent, Nat.cast_zero, Nat.cast_one, zero_sub] at this ⊢
    rw [this, hinv]

variable (qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
  (hN : μ.cells.card = n + 1 + 1)

/-- `ρ(σ₁)` in the seminormal representation is the diagonal operator `genEnd q 1`. -/
theorem seminormalRepEndOf_σ_zero :
    seminormalRepEndOf q qi hqi hq2 (n + 1) hN (Hecke.σ K q qi (n + 1) 0)
      = genEnd q 1 le_rfl (by omega) := by
  rw [seminormalRepEndOf_σ]
  ext v T
  rfl

/-- **`χ_μ(σ₁ᵏ) = r_μ qᵏ + c_μ (-q⁻¹)ᵏ`**: the trace of `σ₁ᵏ` in the seminormal representation
is the sum of `eig T ^ k` over the standard tableaux. -/
theorem trace_σ_zero_pow (k : ℕ) :
    LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 (n + 1) hN (Hecke.σ K q qi (n + 1) 0 ^ k))
      = ∑ T : StandardYoungTableau μ, eig q qi T ^ k := by
  rw [map_pow, seminormalRepEndOf_σ_zero, SeminormalEnd.trace_eq_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  rw [genEnd_one_pow_apply, seminormalParam_axialDist_one q qi hqi hq2 (by omega)]
  simp

/-- A three-cell diagram in which the pattern of `2` forces that of `3` has exactly one tableau
with `2` at `c₂`. -/
theorem card_filter_two (hμ : μ.cells.card = 3) (c₂ c₃ : ℕ × ℕ)
    (hex : ∃ T : StandardYoungTableau μ, cellOf T 2 = c₂)
    (hforce : ∀ T : StandardYoungTableau μ, cellOf T 2 = c₂ → cellOf T 3 = c₃) :
    (Finset.univ.filter fun T : StandardYoungTableau μ => cellOf T 2 = c₂).card = 1 := by
  obtain ⟨T, hT⟩ := hex
  refine Finset.card_eq_one.mpr ⟨T, Finset.eq_singleton_iff_unique_mem.mpr ⟨by simpa using hT, ?_⟩⟩
  intro U hU
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hU
  exact eq_of_pattern hμ (hU.trans hT.symm) ((hforce U hU).trans (hforce T hT).symm)

/-- The sum of `eig ^ k` splits by where `2` sits. -/
theorem sum_eig_pow (hn : 2 ≤ μ.cells.card) (k : ℕ) :
    ∑ T : StandardYoungTableau μ, eig q qi T ^ k
      = (Finset.univ.filter fun T : StandardYoungTableau μ => cellOf T 2 = (0, 1)).card * q ^ k
        + (Finset.univ.filter fun T : StandardYoungTableau μ => cellOf T 2 = (1, 0)).card
          * (-qi) ^ k := by
  rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (fun T => cellOf T 2 = (0, 1))]
  congr 1
  · rw [Finset.sum_congr rfl fun T hT => by
      rw [eig, if_pos (Finset.mem_filter.mp hT).2], Finset.sum_const, nsmul_eq_mul]
  · have : (Finset.univ.filter fun T : StandardYoungTableau μ => ¬ cellOf T 2 = (0, 1))
        = Finset.univ.filter fun T => cellOf T 2 = (1, 0) := by
      ext T
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      rcases cellOf_two T hn with h | h <;> simp [h]
    rw [this, Finset.sum_congr rfl fun T hT => by
      rw [eig, if_neg (by rw [(Finset.mem_filter.mp hT).2]; decide)], Finset.sum_const,
      nsmul_eq_mul]

theorem mem2 {ν : YoungDiagram} (hμ : ν.cells.card = 3) (T : StandardYoungTableau ν) :
    cellOf T 2 ∈ ν := cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩

theorem mem3 {ν : YoungDiagram} (hμ : ν.cells.card = 3) (T : StandardYoungTableau ν) :
    cellOf T 3 ∈ ν := cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩

theorem card_two_row :
    (Finset.univ.filter fun T : StandardYoungTableau nuRow => cellOf T 2 = (0, 1)).card = 1 ∧
    (Finset.univ.filter fun T : StandardYoungTableau nuRow => cellOf T 2 = (1, 0)).card = 0 := by
  refine ⟨card_filter_two card_nuRow _ (0, 2) ?_ ?_, ?_⟩
  · obtain ⟨T, h2, -⟩ := hex_row nuRow card_nuRow fun _ hx => hx
    exact ⟨T, h2⟩
  · intro T h2
    have m3 := (mem_nuRow _).mp (mem3 card_nuRow T)
    rcases cellOf_three T (by rw [card_nuRow]) with ⟨_, h3⟩ | ⟨h, _⟩ | ⟨_, h3⟩ | ⟨h, _⟩
    · exact h3
    · rw [h] at h2; simp at h2
    · rw [h3] at m3; simp at m3
    · rw [h] at h2; simp at h2
  · refine Finset.card_eq_zero.mpr (Finset.filter_eq_empty_iff.mpr fun T _ h => ?_)
    have m2 := (mem_nuRow _).mp (mem2 card_nuRow T)
    rw [h] at m2; simp at m2

theorem card_two_col :
    (Finset.univ.filter fun T : StandardYoungTableau nuCol => cellOf T 2 = (0, 1)).card = 0 ∧
    (Finset.univ.filter fun T : StandardYoungTableau nuCol => cellOf T 2 = (1, 0)).card = 1 := by
  refine ⟨?_, card_filter_two card_nuCol _ (2, 0) ?_ ?_⟩
  · refine Finset.card_eq_zero.mpr (Finset.filter_eq_empty_iff.mpr fun T _ h => ?_)
    have m2 := (mem_nuCol _).mp (mem2 card_nuCol T)
    rw [h] at m2; simp at m2
  · obtain ⟨T, h2, -⟩ := hex_col nuCol card_nuCol fun _ hx => hx
    exact ⟨T, h2⟩
  · intro T h2
    have m3 := (mem_nuCol _).mp (mem3 card_nuCol T)
    rcases cellOf_three T (by rw [card_nuCol]) with ⟨h, _⟩ | ⟨_, h3⟩ | ⟨h, _⟩ | ⟨_, h3⟩
    · rw [h] at h2; simp at h2
    · exact h3
    · rw [h] at h2; simp at h2
    · rw [h3] at m3; simp at m3

theorem card_two_hook :
    (Finset.univ.filter fun T : StandardYoungTableau nuHook => cellOf T 2 = (0, 1)).card = 1 ∧
    (Finset.univ.filter fun T : StandardYoungTableau nuHook => cellOf T 2 = (1, 0)).card = 1 := by
  obtain ⟨T, h2, h3⟩ := hex_hook nuHook card_nuHook fun _ hx => hx
  refine ⟨card_filter_two card_nuHook _ (1, 0) ⟨T, h2⟩ ?_,
    card_filter_two card_nuHook _ (0, 1) ?_ ?_⟩
  · intro U hU
    have m3 := (mem_nuHook _).mp (mem3 card_nuHook U)
    rcases cellOf_three U (by rw [card_nuHook]) with ⟨_, h⟩ | ⟨h, _⟩ | ⟨_, h⟩ | ⟨h, _⟩
    · rw [h] at m3; simp at m3
    · rw [h] at hU; simp at hU
    · exact h
    · rw [h] at hU; simp at hU
  · have hadm := admissible_of_X h2 h3
    obtain ⟨s2, -⟩ := swap_cells (by rw [card_nuHook]) T hadm
    exact ⟨_, s2.trans h3⟩
  · intro U hU
    have m3 := (mem_nuHook _).mp (mem3 card_nuHook U)
    rcases cellOf_three U (by rw [card_nuHook]) with ⟨h, _⟩ | ⟨_, h⟩ | ⟨h, _⟩ | ⟨_, h⟩
    · rw [h] at hU; simp at hU
    · rw [h] at m3; simp at m3
    · rw [h] at hU; simp at hU
    · exact h

/-- **The characters of `σ₁ᵏ` on the three seminormal blocks of `H₃`**
(`prop:h3-character-sum-of-sigma-power`, item 1, the character side): in Hoefsmit's
representations of shapes `(3)`, `(2,1)`, `(1,1,1)`, `tr ρ(σ₁ᵏ)` is `qᵏ`, `qᵏ + (-q⁻¹)ᵏ` and
`(-q⁻¹)ᵏ`. -/
theorem h3_sigma_one_pow_characters (k : ℕ) :
    LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 2 (by rw [card_nuRow])
        (Hecke.σ K q qi 2 0 ^ k)) = q ^ k ∧
    LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 2 (by rw [card_nuHook])
        (Hecke.σ K q qi 2 0 ^ k)) = q ^ k + (-qi) ^ k ∧
    LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 2 (by rw [card_nuCol])
        (Hecke.σ K q qi 2 0 ^ k)) = (-qi) ^ k := by
  refine ⟨?_, ?_, ?_⟩
  · rw [trace_σ_zero_pow q qi hqi hq2 1, sum_eig_pow q qi (by rw [card_nuRow]; norm_num),
      card_two_row.1, card_two_row.2]
    simp
  · rw [trace_σ_zero_pow q qi hqi hq2 1, sum_eig_pow q qi (by rw [card_nuHook]; norm_num),
      card_two_hook.1, card_two_hook.2]
    simp
  · rw [trace_σ_zero_pow q qi hqi hq2 1, sum_eig_pow q qi (by rw [card_nuCol]; norm_num),
      card_two_col.1, card_two_col.2]
    simp

end QOU.SchurWeyl.SeminormalSigmaOne
