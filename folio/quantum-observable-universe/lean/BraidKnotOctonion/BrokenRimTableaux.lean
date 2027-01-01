import BraidKnotOctonion.RationalSchur

/-!
# Broken rim hook tableaux

Let `ℓ = (ℓ₁, …, ℓ_t)` be a sequence of integers, positive or negative. A broken rim hook tableau of type `ℓ` and shape
`γ` leads from the staircase `γ` to the empty staircase `0`: at the step `ℓ_i > 0` a broken rim hook with `ℓ_i` boxes is
removed, at the step `ℓ_i < 0` a broken rim hook with `−ℓ_i` boxes is added. Its weight is the product of the
weights of the hooks, with `q⁻¹` in place of `q` at the negative steps.

* `prod_power_eq_sum`: `∏ p̃_{ℓ_i}(x; q) = ∑_γ (∑_Γ wt(Γ)) s_γ(x)`, the sums over the staircases `γ` and
  the tableaux `Γ` of type `ℓ` and shape `γ`.
* `linearIndependent_ratSchur`: the rational Schur functions of the Laurent polynomial ring are linearly independent.
* `eq_sum_tableaux`: if `∏ p̃_{ℓ_i}(x; q) = ∑_γ X_γ s_γ(x)`, then `X_γ = ∑_Γ wt(Γ)`.

For the values `X_γ` of the irreducible characters of the algebra `H^r_{m,n}(q)` the hypothesis of `eq_sum_tableaux`
is the Frobenius formula (2.6) of the source, and the conclusion is Theorem 3.5. The formula (2.6) is proved in
`MixedTensor.Frobenius`.

-- Ref: [halverson1995] T. Halverson, *A q-rational Murnaghan–Nakayama rule*, J. Combin. Theory Ser. A
-- 71 (1995), 1–18, Theorem 3.5.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.BrokenRimHook

open Finset QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk QOU.SchurWeyl.HeckeFrobenius

variable {R : Type*} [CommRing R] {N : ℕ}

/-! ## One step -/

/-- The power symmetric function `p̃_k(x; q)` for an integer `k`. -/
def power (q : Rˣ) (k : ℤ) (x : Fin N → Rˣ) : R :=
  if 0 < k then ramPoly (q : R) 1 k.toNat fun i => (x i : R)
  else if k < 0 then ramPoly ((q⁻¹ : Rˣ) : R) 1 (-k).toNat fun i => ((x i)⁻¹ : Rˣ) else 1

/-- The staircases before the step `k`. -/
def inner (γ : Fin N → ℤ) (k : ℤ) : Finset (Fin N → ℤ) :=
  if 0 < k then coHooks γ k.toNat else if k < 0 then hooks γ (-k).toNat else {γ}

/-- The staircases after the step `k`. -/
def outer (γ : Fin N → ℤ) (k : ℤ) : Finset (Fin N → ℤ) :=
  if 0 < k then hooks γ k.toNat else if k < 0 then coHooks γ (-k).toNat else {γ}

/-- The weight of the step from `γ` to `δ`. -/
def stepWt (q : Rˣ) (k : ℤ) (γ δ : Fin N → ℤ) : R :=
  if 0 < k then weight (q : R) 1 γ δ else if k < 0 then weight ((q⁻¹ : Rˣ) : R) 1 δ γ else 1

theorem monotone_of_mem_outer {γ δ : Fin N → ℤ} (hγ : Monotone γ) {k : ℤ} (h : δ ∈ outer γ k) : Monotone δ := by
  unfold outer at h
  split_ifs at h
  · exact (mem_hooks.mp h).1
  · exact ((mem_coHooks hγ).mp h).1
  · rwa [mem_singleton.mp h]

theorem mem_inner_iff {γ δ : Fin N → ℤ} (hγ : Monotone γ) (hδ : Monotone δ) (k : ℤ) :
    γ ∈ inner δ k ↔ δ ∈ outer γ k := by
  unfold inner outer
  split_ifs
  · rw [mem_coHooks hδ, mem_hooks]; exact and_congr_left fun _ => iff_of_true hγ hδ
  · rw [mem_coHooks hγ, mem_hooks]; exact and_congr_left fun _ => iff_of_true hγ hδ
  · rw [mem_singleton, mem_singleton]; exact eq_comm

theorem power_mul_ratSchur (q : Rˣ) (k : ℤ) (x : Fin N → Rˣ) {γ : Fin N → ℤ} (hγ : Monotone γ) :
    power q k x * ratSchur γ x = ∑ δ ∈ outer γ k, stepWt q k γ δ * ratSchur δ x := by
  unfold power outer stepWt
  split_ifs with h1 h2
  · obtain ⟨j, hj⟩ : ∃ j : ℕ, k.toNat = j + 1 := ⟨k.toNat - 1, by omega⟩
    rw [hj]; exact ramPoly_mul_ratSchur _ _ x hγ j
  · obtain ⟨j, hj⟩ : ∃ j : ℕ, (-k).toNat = j + 1 := ⟨(-k).toNat - 1, by omega⟩
    rw [hj]; exact ramPoly_inv_mul_ratSchur _ _ x hγ j
  · rw [sum_singleton]

/-! ## Tableaux -/

/-- The broken rim hook tableaux of type `ℓ` and shape `γ`, each the list of its staircases after `γ`. -/
def tableaux : List ℤ → (Fin N → ℤ) → Finset (List (Fin N → ℤ))
  | [], γ => if γ = 0 then {[]} else ∅
  | k :: ℓ, γ => (inner γ k).biUnion fun δ => (tableaux ℓ δ).image (List.cons δ)

/-- The weight of a tableau. -/
def tabWt (q : Rˣ) : List ℤ → (Fin N → ℤ) → List (Fin N → ℤ) → R
  | k :: ℓ, γ, δ :: Γ => stepWt q k δ γ * tabWt q ℓ δ Γ
  | _, _, _ => 1

/-- The sum of the weights of the tableaux of type `ℓ` and shape `γ`. -/
def tabSum (q : Rˣ) (ℓ : List ℤ) (γ : Fin N → ℤ) : R := ∑ Γ ∈ tableaux ℓ γ, tabWt q ℓ γ Γ

theorem tabSum_nil (q : Rˣ) (γ : Fin N → ℤ) : tabSum q [] γ = if γ = 0 then 1 else 0 := by
  unfold tabSum tableaux
  split_ifs
  · rw [sum_singleton]; rfl
  · rw [sum_empty]

theorem tabSum_cons (q : Rˣ) (k : ℤ) (ℓ : List ℤ) (γ : Fin N → ℤ) :
    tabSum q (k :: ℓ) γ = ∑ δ ∈ inner γ k, stepWt q k δ γ * tabSum q ℓ δ := by
  rw [tabSum, tableaux, sum_biUnion fun δ _ δ' _ h => disjoint_left.mpr fun Γ h1 h2 => by
    obtain ⟨Γ1, -, rfl⟩ := mem_image.mp h1
    obtain ⟨Γ2, -, h3⟩ := mem_image.mp h2
    exact h (List.cons.inj h3).1.symm]
  refine sum_congr rfl fun δ _ => ?_
  rw [sum_image fun _ _ _ _ h => (List.cons.inj h).2, tabSum, mul_sum]
  rfl

/-- The shapes of the tableaux of type `ℓ`. -/
def shapes : List ℤ → Finset (Fin N → ℤ)
  | [] => {0}
  | k :: ℓ => (shapes ℓ).biUnion fun γ => outer γ k

theorem monotone_of_mem_shapes : ∀ (ℓ : List ℤ) {γ : Fin N → ℤ}, γ ∈ shapes ℓ → Monotone γ
  | [], _, h => by rw [mem_singleton.mp h]; exact monotone_const
  | k :: ℓ, γ, h => by
    obtain ⟨δ, h1, h2⟩ := mem_biUnion.mp h
    exact monotone_of_mem_outer (monotone_of_mem_shapes ℓ h1) h2

theorem monotone_of_mem_inner {γ δ : Fin N → ℤ} (hγ : Monotone γ) {k : ℤ} (h : δ ∈ inner γ k) : Monotone δ := by
  unfold inner at h
  split_ifs at h
  · exact ((mem_coHooks hγ).mp h).1
  · exact (mem_hooks.mp h).1
  · rwa [mem_singleton.mp h]

/-- A staircase that is not a shape has no tableaux. -/
theorem tabSum_eq_zero (q : Rˣ) : ∀ (ℓ : List ℤ) {γ : Fin N → ℤ}, Monotone γ → γ ∉ shapes ℓ →
    tabSum q ℓ γ = 0
  | [], _, _, h => by rw [tabSum_nil, if_neg fun h1 => h (mem_singleton.mpr h1)]
  | k :: ℓ, γ, hγ, h => by
    rw [tabSum_cons]
    refine sum_eq_zero fun δ hδ => ?_
    have h1 := monotone_of_mem_inner hγ hδ
    rw [tabSum_eq_zero q ℓ h1 fun h2 => h (mem_biUnion.mpr ⟨δ, h2, (mem_inner_iff h1 hγ k).mp hδ⟩), mul_zero]

theorem ratSchur_zero (x : Fin N → Rˣ) : ratSchur 0 x = 1 := by
  haveI := isDomain_laurent N
  obtain ⟨f, rfl⟩ := exists_hom x
  have h : ratSchur 0 (var N) = 1 := by
    refine mul_left_cancel₀ (altZ_var_ne_zero N) ?_
    rw [altZ_mul_ratSchur (γ := 0) monotone_const, mul_one]
    simp only [Pi.zero_apply, zero_add]
  rw [map_ratSchur, h, map_one]

/-- **The product of power functions is the sum over broken rim hook tableaux.** -/
theorem prod_power_eq_sum (q : Rˣ) (x : Fin N → Rˣ) : ∀ ℓ : List ℤ,
    (ℓ.map fun k => power q k x).prod = ∑ γ ∈ shapes ℓ, tabSum q ℓ γ * ratSchur γ x
  | [] => by
    rw [List.map_nil, List.prod_nil, shapes, sum_singleton, tabSum_nil, if_pos rfl, one_mul, ratSchur_zero]
  | k :: ℓ => by
    have h1 : ∀ γ ∈ shapes ℓ, power q k x * (tabSum q ℓ γ * ratSchur γ x)
        = ∑ δ ∈ shapes (k :: ℓ), if δ ∈ outer γ k then stepWt q k γ δ * tabSum q ℓ γ * ratSchur δ x else 0 :=
      fun γ hγ => by
        have h2 : outer γ k ⊆ shapes (k :: ℓ) := subset_biUnion_of_mem (fun γ => outer γ k) hγ
        rw [← sum_filter, filter_mem_eq_inter, inter_eq_right.mpr h2,
          mul_left_comm, power_mul_ratSchur q k x (monotone_of_mem_shapes ℓ hγ), mul_sum]
        exact sum_congr rfl fun δ _ => by ring
    rw [List.map_cons, List.prod_cons, prod_power_eq_sum q x ℓ, mul_sum, sum_congr rfl h1, sum_comm]
    refine sum_congr rfl fun δ hδ => ?_
    have hm := monotone_of_mem_shapes (k :: ℓ) hδ
    rw [← sum_filter, tabSum_cons, sum_mul]
    refine sum_subset (fun γ hγ => ?_) fun γ hγ hn => ?_
    · obtain ⟨h2, h3⟩ := mem_filter.mp hγ
      exact (mem_inner_iff (monotone_of_mem_shapes ℓ h2) hm k).mpr h3
    · have h2 := monotone_of_mem_inner hm hγ
      rw [tabSum_eq_zero q ℓ h2 fun h3 => hn (mem_filter.mpr ⟨h3, (mem_inner_iff h2 hm k).mp hγ⟩),
        mul_zero, zero_mul]

/-! ## Uniqueness of the coefficients -/

section Independent

variable (R N)

/-- The ring of Laurent polynomials over `R`. -/
abbrev LaurentOver : Type _ := Localization.Away (∏ i : Fin N, (MvPolynomial.X i : MvPolynomial (Fin N) R))

theorem isUnit_X_over (i : Fin N) :
    IsUnit (algebraMap (MvPolynomial (Fin N) R) (LaurentOver R N) (MvPolynomial.X i)) := by
  have h : IsUnit (algebraMap (MvPolynomial (Fin N) R) (LaurentOver R N) (∏ i : Fin N, MvPolynomial.X i)) :=
    IsLocalization.Away.algebraMap_isUnit _
  rw [map_prod] at h
  exact isUnit_of_dvd_unit (dvd_prod_of_mem
    (fun i => algebraMap (MvPolynomial (Fin N) R) (LaurentOver R N) (MvPolynomial.X i)) (mem_univ i)) h

/-- The variables. -/
noncomputable def varOver (i : Fin N) : (LaurentOver R N)ˣ := (isUnit_X_over R N i).unit

theorem algebraMap_injective : Function.Injective (algebraMap (MvPolynomial (Fin N) R) (LaurentOver R N)) := by
  have h : IsRegular (∏ i : Fin N, (MvPolynomial.X i : MvPolynomial (Fin N) R)) :=
    IsRegular.prod fun _ _ => MvPolynomial.isRegular_X
  refine IsLocalization.injective _ (M := Submonoid.powers (∏ i : Fin N, (MvPolynomial.X i : MvPolynomial (Fin N) R))) ?_
  rintro _ ⟨n, rfl⟩
  exact (h.pow n).mem_nonZeroDivisors

/-- **The rational Schur functions are linearly independent.** -/
theorem linearIndependent_ratSchur (S : Finset (Fin N → ℤ)) (hS : ∀ γ ∈ S, Monotone γ) (c : (Fin N → ℤ) → R)
    (h : ∑ γ ∈ S, algebraMap R (LaurentOver R N) (c γ) * ratSchur γ (varOver R N) = 0) : ∀ γ ∈ S, c γ = 0 := by
  obtain ⟨e, he⟩ : ∃ e : ℤ, ∀ γ ∈ S, ∀ j, e ≤ γ j := by
    refine ⟨-∑ γ ∈ S, ∑ j, |γ j|, fun γ hγ j => ?_⟩
    have h1 : |γ j| ≤ ∑ j, |γ j| := single_le_sum (f := fun j => |γ j|) (fun i _ => abs_nonneg _) (mem_univ j)
    have h2 : ∑ j, |γ j| ≤ ∑ γ ∈ S, ∑ j, |γ j| :=
      single_le_sum (f := fun γ : Fin N → ℤ => ∑ j, |γ j|) (fun i _ => sum_nonneg fun j _ => abs_nonneg _) hγ
    have h3 := neg_abs_le (γ j)
    omega
  have h1 : ∑ γ ∈ S, MvPolynomial.C (c γ) *
      alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) (coord e γ) = 0 := by
    refine algebraMap_injective R N ?_
    rw [map_zero, map_sum]
    have h2 : ∀ γ ∈ S, altZ (varOver R N) (fun j => ((j : ℕ) : ℤ)) *
        (algebraMap R (LaurentOver R N) (c γ) * ratSchur γ (varOver R N))
        = (((∏ i, varOver R N i) ^ e : (LaurentOver R N)ˣ) : LaurentOver R N) *
          algebraMap (MvPolynomial (Fin N) R) (LaurentOver R N) (MvPolynomial.C (c γ) *
            alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) (coord e γ)) := fun γ hγ => by
      have h3 : (fun j => γ j + ((j : ℕ) : ℤ)) = fun j => ((coord e γ j : ℕ) : ℤ) + e := funext fun j => by
        rw [coord_eq (he γ hγ)]; ring
      have h4 : algebraMap (MvPolynomial (Fin N) R) (LaurentOver R N)
          (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) (coord e γ))
          = alt (fun i => (varOver R N i : LaurentOver R N)) (coord e γ) := by
        simp only [alt_eq_sum, map_sum, map_mul, map_prod, map_pow, map_intCast]; rfl
      have h5 : algebraMap (MvPolynomial (Fin N) R) (LaurentOver R N) (MvPolynomial.C (c γ))
          = algebraMap R (LaurentOver R N) (c γ) :=
        (IsScalarTower.algebraMap_apply R (MvPolynomial (Fin N) R) (LaurentOver R N) (c γ)).symm
      rw [mul_left_comm, altZ_mul_ratSchur (hS γ hγ), h3, altZ_add_const, altZ_natCast, map_mul, h4, h5]; ring
    have h6 := congrArg (altZ (varOver R N) (fun j => ((j : ℕ) : ℤ)) * ·) h
    simp only [mul_zero, mul_sum] at h6
    rw [sum_congr rfl h2, ← mul_sum] at h6
    exact (Units.mul_right_eq_zero _).mp h6
  intro γ hγ
  have h2 := congrArg (fun p : MvPolynomial _ _ => p.coeff (Finsupp.equivFunOnFinite.symm (coord e γ))) h1
  rw [MvPolynomial.coeff_sum, MvPolynomial.coeff_zero, sum_eq_single γ] at h2
  · rwa [MvPolynomial.coeff_C_mul, coeff_alt _ _ (coord_strictMono (he γ hγ) (hS γ hγ))
      (coord_strictMono (he γ hγ) (hS γ hγ)), if_pos rfl, mul_one] at h2
  · intro δ hδ hne
    rw [MvPolynomial.coeff_C_mul, coeff_alt _ _ (coord_strictMono (he δ hδ) (hS δ hδ))
      (coord_strictMono (he γ hγ) (hS γ hγ)), if_neg, mul_zero]
    refine fun h3 => hne (funext fun j => ?_)
    have h4 := coord_eq (he δ hδ) j
    rw [h3, coord_eq (he γ hγ)] at h4
    omega
  · exact fun h3 => absurd hγ h3

end Independent

theorem map_stepWt {S : Type*} [CommRing S] (f : R →+* S) (q : Rˣ) (k : ℤ) (γ δ : Fin N → ℤ) :
    stepWt (Units.map f.toMonoidHom q) k γ δ = f (stepWt q k γ δ) := by
  unfold stepWt
  split_ifs
  · rw [← map_weight, map_one]; rfl
  · rw [← map_weight, map_one, ← map_inv]; rfl
  · rw [map_one]

theorem map_tabSum {S : Type*} [CommRing S] (f : R →+* S) (q : Rˣ) : ∀ (ℓ : List ℤ) (γ : Fin N → ℤ),
    tabSum (Units.map f.toMonoidHom q) ℓ γ = f (tabSum q ℓ γ)
  | [], γ => by rw [tabSum_nil, tabSum_nil]; split_ifs <;> simp
  | k :: ℓ, γ => by
    rw [tabSum_cons, tabSum_cons, map_sum]
    exact sum_congr rfl fun δ _ => by rw [map_mul, map_stepWt, map_tabSum f q ℓ δ]

/-- **The rule for characters, from the Frobenius formula.** Let `X_γ`, `γ ∈ S`, be elements of `R` with
`∏ p̃_{ℓ_i}(x; q) = ∑_γ X_γ s_γ(x)` in the ring of Laurent polynomials. Then `X_γ` is the sum of the weights of
the broken rim hook tableaux of type `ℓ` and shape `γ`. -/
theorem eq_sum_tableaux (q : Rˣ) (ℓ : List ℤ) (S : Finset (Fin N → ℤ)) (hS : ∀ γ ∈ S, Monotone γ)
    (X : (Fin N → ℤ) → R)
    (hX : (ℓ.map fun k => power (Units.map (algebraMap R (LaurentOver R N)).toMonoidHom q) k (varOver R N)).prod
      = ∑ γ ∈ S, algebraMap R (LaurentOver R N) (X γ) * ratSchur γ (varOver R N)) :
    ∀ γ ∈ S, X γ = ∑ Γ ∈ tableaux ℓ γ, tabWt q ℓ γ Γ := by
  intro γ hγ
  rw [prod_power_eq_sum] at hX
  simp only [map_tabSum] at hX
  let c : (Fin N → ℤ) → R := fun δ => (if δ ∈ S then X δ else 0) - if δ ∈ shapes ℓ then tabSum q ℓ δ else 0
  have h : ∑ δ ∈ S ∪ shapes ℓ, algebraMap R (LaurentOver R N) (c δ) * ratSchur δ (varOver R N) = 0 := by
    simp only [c, map_sub, sub_mul, sum_sub_distrib]
    rw [sub_eq_zero, ← sum_subset subset_union_left fun δ _ h => by rw [if_neg h, map_zero, zero_mul],
      ← sum_subset subset_union_right fun δ _ h => by rw [if_neg h, map_zero, zero_mul]]
    exact (sum_congr rfl fun δ h => by rw [if_pos h]).trans
      (hX.symm.trans (sum_congr rfl fun δ h => by rw [if_pos h]))
  have h1 := linearIndependent_ratSchur R N (S ∪ shapes ℓ)
    (fun δ hδ => (mem_union.mp hδ).elim (hS δ) (monotone_of_mem_shapes ℓ)) c h γ (mem_union_left _ hγ)
  simp only [c, if_pos hγ, sub_eq_zero] at h1
  rw [h1]
  split_ifs with h2
  · rfl
  · exact (tabSum_eq_zero q ℓ (hS γ hγ) h2).symm

end QOU.SchurWeyl.BrokenRimHook
