import Leitner2005.Thesis.DistFiltration

/-!
# Lemma 6.2.11: `Dist` of a product of one-dimensional formal groups

A formal group law `G` in the coordinates `ι` is a *product of one-dimensional laws*
(`IsProductLaw`) when each `F_j(X, Y)` involves only the variables `X_j` and `Y_j`. For such a
law, `δ_I · δ_J = δ_{I+J}` in `Dist(G)` whenever `I` and `J` have disjoint supports
(`conv_single_single_of_disjoint`). Lemma 6.2.11 is the case `I = (I_1, …, I_{i₀}, 0, …, 0)`,
`J = (0, …, 0, J_{i₀+1}, …, J_n)` (`product_lemma`).

Proof. `δ_I δ_J (K)` is the coefficient of `X^I Y^J` in `F^K = ∏_j F_j^{K_j}`. Split the
coordinates into `S` (where `I` lives) and its complement. `F^K = F^{K|_S} · F^{K|_{Sᶜ}}`, the
first factor involves only the variables of `S` and the second only those of `Sᶜ`, so the
coefficient factors (`coeff_mul_of_supportedIn`) as the coefficient of `X^I` in `F^{K|_S}` times
that of `Y^J` in `F^{K|_{Sᶜ}}`. By the unit axioms these are `[K|_S = I]` and `[K|_{Sᶜ} = J]`
(`conv_one`, `one_conv`). Over any commutative ring.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Lemma 6.2.11.
-/

namespace Leitner2005.Thesis.DistProduct

open MvPowerSeries QOU.FormalGroups Leitner2005.Thesis.DistFiltration

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R]

/-! ### Power series involving only some of the variables -/

section Support

variable {σ : Type*}

/-- `P` involves only the variables in `V`. -/
def SupportedIn (V : Set σ) (P : MvPowerSeries σ R) : Prop :=
  ∀ D, coeff D P ≠ 0 → ∀ x, x ∉ V → D x = 0

variable {V : Set σ}

lemma supportedIn_one : SupportedIn V (1 : MvPowerSeries σ R) := by
  intro D hD x _
  classical
  rw [coeff_one] at hD
  split_ifs at hD with h
  · rw [h, Finsupp.coe_zero, Pi.zero_apply]
  · exact absurd rfl hD

lemma SupportedIn.mul {P Q : MvPowerSeries σ R} (hP : SupportedIn V P) (hQ : SupportedIn V Q) :
    SupportedIn V (P * Q) := by
  intro D hD x hx
  classical
  rw [coeff_mul] at hD
  obtain ⟨⟨a, b⟩, hab, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hD
  rw [Finset.mem_antidiagonal] at hab
  rw [← hab, Finsupp.add_apply, hP a (left_ne_zero_of_mul hne) x hx,
    hQ b (right_ne_zero_of_mul hne) x hx]

lemma SupportedIn.pow {P : MvPowerSeries σ R} (hP : SupportedIn V P) (n : ℕ) :
    SupportedIn V (P ^ n) := by
  induction n with
  | zero => rw [pow_zero]; exact supportedIn_one
  | succ n ih => rw [pow_succ]; exact ih.mul hP

lemma supportedIn_prod {κ : Type*} (s : Finset κ) (f : κ → MvPowerSeries σ R)
    (h : ∀ k ∈ s, SupportedIn V (f k)) : SupportedIn V (∏ k ∈ s, f k) := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [Finset.prod_empty]; exact supportedIn_one
  | insert a s ha ih =>
    rw [Finset.prod_insert ha]
    exact (h a (Finset.mem_insert_self _ _)).mul
      (ih fun k hk => h k (Finset.mem_insert_of_mem hk))

/-- The coefficient of a product of series in complementary sets of variables factors. -/
lemma coeff_mul_of_supportedIn [DecidablePred (· ∈ V)] {P Q : MvPowerSeries σ R}
    (hP : SupportedIn V P) (hQ : SupportedIn Vᶜ Q) (D : σ →₀ ℕ) :
    coeff D (P * Q) = coeff (D.filter (· ∈ V)) P * coeff (D.filter (· ∉ V)) Q := by
  classical
  rw [coeff_mul, Finset.sum_eq_single (D.filter (· ∈ V), D.filter (· ∉ V))]
  · rintro ⟨a, b⟩ hab hne
    rw [Finset.mem_antidiagonal] at hab
    by_contra h
    have ha := hP a (left_ne_zero_of_mul h)
    have hb := hQ b (right_ne_zero_of_mul h)
    refine hne (Prod.ext ?_ ?_) <;> ext x <;> simp only [Finsupp.filter_apply] <;>
      by_cases hx : x ∈ V
    · rw [if_pos hx, ← hab, Finsupp.add_apply, hb x (not_not.mpr hx), add_zero]
    · rw [if_neg hx, ha x hx]
    · rw [if_neg (not_not.mpr hx), hb x (not_not.mpr hx)]
    · rw [if_pos hx, ← hab, Finsupp.add_apply, ha x hx, zero_add]
  · intro h
    exact absurd (Finset.mem_antidiagonal.mpr (Finsupp.filter_pos_add_filter_neg _ _)) h

end Support

/-! ### Products of one-dimensional laws -/

variable {ι : Type*} [Finite ι] (G : FormalGroupLaw R ι)

/-- `G` is a product of one-dimensional formal group laws in its coordinates: each `F_j`
involves only `X_j = (0, j)` and `Y_j = (1, j)`. -/
def IsProductLaw : Prop :=
  ∀ j (D : Fin 2 × ι →₀ ℕ), coeff D (G.F j) ≠ 0 → ∀ b k, k ≠ j → D (b, k) = 0

/-- The variables `X_j, Y_j` with `j ∈ S`. -/
def blkSet (S : Set ι) : Set (Fin 2 × ι) := {x | x.2 ∈ S}

lemma powF_supportedIn (hG : IsProductLaw G) {S : Set ι} (K : ι →₀ ℕ)
    (hK : ∀ j, K j ≠ 0 → j ∈ S) : SupportedIn (blkSet S) (powF G K) := by
  rw [powF, Finsupp.prod]
  refine supportedIn_prod _ _ fun j hj => SupportedIn.pow ?_ _
  intro D hD x hx
  obtain ⟨b, k⟩ := x
  refine hG j D hD b k ?_
  rintro rfl
  exact hx (hK k (Finsupp.mem_support_iff.mp hj))

/-- **Lemma 6.2.11, disjoint supports.** For a product of one-dimensional laws,
`δ_I · δ_J = δ_{I+J}` whenever no coordinate occurs in both `I` and `J`. -/
theorem conv_single_single_of_disjoint (hG : IsProductLaw G) {I J : ι →₀ ℕ}
    (hIJ : ∀ j, I j = 0 ∨ J j = 0) :
    conv G (Finsupp.single I 1) (Finsupp.single J 1) = Finsupp.single (I + J) 1 := by
  classical
  set S : Set ι := {j | I j ≠ 0}
  ext K
  rw [conv_single_single_apply, powF, ← Finsupp.prod_filter_mul_prod_filter_not (· ∈ S)]
  have hS : SupportedIn (blkSet S) (powF G (K.filter (· ∈ S))) :=
    powF_supportedIn G hG _ fun j hj => by
      rw [Finsupp.filter_apply] at hj
      by_contra h'
      exact hj (if_neg (by simpa using h'))
  have hSc : SupportedIn (blkSet S)ᶜ (powF G (K.filter (· ∉ S))) := by
    have := powF_supportedIn G hG (S := Sᶜ) (K.filter (· ∉ S)) fun j hj => by
      rw [Finsupp.filter_apply] at hj
      by_contra h'
      exact hj (if_neg (by simpa using h'))
    exact this
  rw [coeff_mul_of_supportedIn hS hSc]
  have hX : (pairIdx I J).filter (· ∈ blkSet S) = pairIdx I 0 := by
    refine pairIdx_ext (fun i => ?_) (fun i => ?_) <;>
      simp only [Finsupp.filter_apply, pairIdx_apply_zero, pairIdx_apply_one, blkSet,
        Set.mem_setOf_eq, S, Finsupp.coe_zero, Pi.zero_apply]
    · split_ifs <;> rcases hIJ i with h' | h' <;> simp_all
    · split_ifs <;> rcases hIJ i with h' | h' <;> simp_all
  have hY : (pairIdx I J).filter (· ∉ blkSet S) = pairIdx 0 J := by
    refine pairIdx_ext (fun i => ?_) (fun i => ?_) <;>
      simp only [Finsupp.filter_apply, pairIdx_apply_zero, pairIdx_apply_one, blkSet,
        Set.mem_setOf_eq, S, Finsupp.coe_zero, Pi.zero_apply]
    · split_ifs <;> rcases hIJ i with h' | h' <;> simp_all
    · split_ifs <;> rcases hIJ i with h' | h' <;> simp_all
  rw [hX, hY, ← conv_single_single_apply, ← conv_single_single_apply,
    show (Finsupp.single (0 : ι →₀ ℕ) (1 : R)) = one from rfl, conv_one, one_conv]
  simp only [Finsupp.single_apply]
  have hsplit : (K.filter (· ∈ S) = I ∧ K.filter (· ∉ S) = J) ↔ I + J = K := by
    constructor
    · rintro ⟨h1, h2⟩; rw [← h1, ← h2, Finsupp.filter_pos_add_filter_neg]
    · rintro rfl
      constructor <;> ext j <;> simp only [Finsupp.filter_apply, Finsupp.add_apply, S,
        Set.mem_setOf_eq] <;> split_ifs with h <;> rcases hIJ j with h' | h' <;> simp_all
  by_cases h : I + J = K
  · rw [if_pos (hsplit.mpr h).1.symm, if_pos (hsplit.mpr h).2.symm, if_pos h, mul_one]
  · rw [if_neg h]
    by_cases h1 : I = K.filter (· ∈ S)
    · rw [if_pos h1, if_neg (fun h2 => h (hsplit.mp ⟨h1.symm, h2.symm⟩)), mul_zero]
    · rw [if_neg h1, zero_mul]

/-- **Lemma 6.2.11.** For `G = ∏_i H_i` with `H_i` one-dimensional and coordinates `x_1, …, x_n`,
`δ_I δ_J = δ_{I+J}` for `I = (I_1, …, I_{i₀}, 0, …, 0)` and `J = (0, …, 0, J_{i₀+1}, …, J_n)`. -/
theorem product_lemma {n : ℕ} (G : FormalGroupLaw R (Fin n)) (hG : IsProductLaw G) (i₀ : ℕ)
    {I J : Fin n →₀ ℕ} (hI : ∀ i : Fin n, i₀ < i.val + 1 → I i = 0)
    (hJ : ∀ i : Fin n, i.val + 1 ≤ i₀ → J i = 0) :
    conv G (Finsupp.single I 1) (Finsupp.single J 1) = Finsupp.single (I + J) 1 :=
  conv_single_single_of_disjoint G hG fun i => by
    by_cases h : i₀ < i.val + 1
    · exact Or.inl (hI i h)
    · exact Or.inr (hJ i (by omega))

end Leitner2005.Thesis.DistProduct
