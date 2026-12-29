import HeckeTemperleyLieb.HeckeMatsumoto
import HeckeTemperleyLieb.MarkovTraceUnique
import QOU.Confinement.ClassicalClosureOrder

/-!
# At `q = 1` the Markov trace of a permutation is `z ^ cost π`

At `q = 1` the Hecke algebra `H_{n+1}(1)` is the group algebra of `S_{n+1}`. Let `tr` be a Markov
trace with parameter `z`, over any commutative ring. Then `tr(π) = z ^ cost π`, where
`cost π = ∑ (ℓ − 1)` over the cycle lengths `ℓ` of `π`.

* `cost_mul_swap`: multiplying by a transposition that moves one new point raises the cost by `1`.
* `classicalFamily`: so `π ↦ z ^ cost π` is a Markov trace with parameter `z`.
* `tr_word`: by uniqueness of the Markov trace every Markov trace at `q = 1` has these values.

LaTeX label: `prop:classical-closure-order`

-- Ref: [jones1987] https://doi.org/10.2307/1971403 (§5, the Ocneanu trace and its value at `q = 1`)
-/

set_option autoImplicit false

namespace QOU.ClassicalClosureOrder

open Equiv QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset

section Cost

variable {α : Type*} [Fintype α] [DecidableEq α]

theorem cost_mul_of_disjoint {σ τ : Perm α} (h : σ.Disjoint τ) : cost (σ * τ) = cost σ + cost τ := by
  unfold cost
  rw [h.cycleType_mul, Multiset.map_add, Multiset.sum_add]

theorem cost_of_isCycle {σ : Perm α} (h : σ.IsCycle) : cost σ = σ.support.card - 1 := by
  unfold cost
  rw [h.cycleType]
  simp

theorem cost_conj (σ τ : Perm α) : cost (τ * σ * τ⁻¹) = cost σ := by
  unfold cost
  rw [Perm.cycleType_conj]

theorem cost_mul_comm (σ τ : Perm α) : cost (σ * τ) = cost (τ * σ) := by
  rw [← cost_conj (σ * τ) τ]
  congr 1
  group

/-- Splitting off one point of a cycle lowers the cost by `1`. -/
theorem cost_swap_mul (h : Perm α) (a : α) (ha : h a ≠ a) :
    cost h = cost (swap a (h a) * h) + 1 := by
  set c := h.cycleOf a
  have hc : c.IsCycle := Perm.isCycle_cycleOf h ha
  have hca : c a = h a := Perm.cycleOf_apply_self h a
  have hmem : c ∈ h.cycleFactorsFinset :=
    Perm.cycleOf_mem_cycleFactorsFinset_iff.2 (Perm.mem_support.2 ha)
  have hd : c.Disjoint (h * c⁻¹) := (Perm.disjoint_mul_inv_of_mem_cycleFactorsFinset hmem).symm
  have hh : h = c * (h * c⁻¹) := by
    rw [hd.commute.eq]; group
  have hcard := hc.two_le_card_support
  have h1 : cost h = (c.support.card - 1) + cost (h * c⁻¹) := by
    conv_lhs => rw [hh]
    rw [cost_mul_of_disjoint hd, cost_of_isCycle hc]
  have h2 : swap a (h a) * h = (swap a (c a) * c) * (h * c⁻¹) := by
    conv_lhs => rw [← hca, hh]
    rw [mul_assoc]
  have hca' : c a ≠ a := by rw [hca]; exact ha
  by_cases h3 : c (c a) = a
  · have h4 : c = swap a (c a) := hc.eq_swap_of_apply_apply_eq_self hca' h3
    have h5 : swap a (c a) * c = 1 := by
      conv_lhs => rw [h4]
      simp
    have h6 : c.support.card = 2 := by
      rw [h4]; exact Perm.card_support_swap hca'.symm
    rw [h1, h2, h5, one_mul, h6]
    omega
  · have h4 : (swap a (c a) * c).IsCycle := hc.swap_mul hca' h3
    have h5 := Perm.support_swap_mul_eq c a h3
    have h6 : (swap a (c a) * c).Disjoint (h * c⁻¹) :=
      Perm.disjoint_iff_disjoint_support.2
        ((Perm.disjoint_iff_disjoint_support.1 hd).mono_left (by rw [h5]; exact Finset.sdiff_subset))
    have h7 : (swap a (c a) * c).support.card = c.support.card - 1 := by
      rw [h5, Finset.card_sdiff_of_subset
        (Finset.singleton_subset_iff.2 (Perm.mem_support.2 hca')), Finset.card_singleton]
    have h8 := h4.two_le_card_support
    rw [h1, h2, cost_mul_of_disjoint h6, cost_of_isCycle h4]
    omega

/-- **A transposition with one new point raises the cost by `1`.** -/
theorem cost_mul_swap (g : Perm α) {a b : α} (hb : g b = b) (hab : a ≠ b) :
    cost (g * swap a b) = cost g + 1 := by
  have h1 : (g * swap a b) a = b := by simp [hb]
  rw [cost_swap_mul (g * swap a b) a (by rw [h1]; exact hab.symm), h1]
  congr 1
  have := cost_conj g (swap a b)
  rwa [swap_inv, mul_assoc] at this

end Cost

variable {R : Type*} [CommRing R]

theorem cost_permIncl (m : ℕ) (π : Perm (Fin (m + 1))) : cost (permIncl m π) = cost π := by
  unfold cost permIncl
  rw [Perm.extendDomainHom_apply, Perm.cycleType_extendDomain]

/-- `σ_i ↦ s_i`, from `H_{n+1}(1)` to the group algebra of `S_{n+1}`. -/
noncomputable def toGroupAlgebra (R : Type*) [CommRing R] (n : ℕ) :
    Hecke R 1 1 n →ₐ[R] MonoidAlgebra R (Perm (Fin (n + 1))) :=
  Hecke.lift R 1 1 n (fun i => MonoidAlgebra.of R _ (adjT i))
    (fun i => by
      rw [← map_mul, adjT_mul_self, map_one, sub_self, zero_smul, zero_add, mul_one, one_smul])
    (fun i hi => by simp only [← map_mul, adjT_braid i hi])
    (fun i j h => by simp only [← map_mul, adjT_commute i j h])

theorem toGroupAlgebra_σ (n : ℕ) (i : Fin n) :
    toGroupAlgebra R n (σ R 1 1 n i) = MonoidAlgebra.of R _ (adjT i) := by
  simp [toGroupAlgebra]

theorem toGroupAlgebra_word (n : ℕ) (u : List (Fin n)) :
    toGroupAlgebra R n ((u.map (σ R 1 1 n)).prod) = MonoidAlgebra.of R _ ((u.map adjT).prod) := by
  rw [map_list_prod, map_list_prod, List.map_map, List.map_map]
  congr 1
  exact List.map_congr_left fun i _ => toGroupAlgebra_σ n i

theorem toGroupAlgebra_incl (n : ℕ) (x : Hecke R 1 1 n) :
    toGroupAlgebra R (n + 1) (heckeIncl R 1 1 n x) =
      MonoidAlgebra.mapDomainAlgHom R R (permIncl n) (toGroupAlgebra R n x) := by
  have h : (toGroupAlgebra R (n + 1)).comp (heckeIncl R 1 1 n) =
      (MonoidAlgebra.mapDomainAlgHom R R (permIncl n)).comp (toGroupAlgebra R n) := by
    refine Hecke.hom_ext R 1 1 n fun i => ?_
    show toGroupAlgebra R (n + 1) (heckeIncl R 1 1 n (σ R 1 1 n i)) =
      MonoidAlgebra.mapDomainAlgHom R R (permIncl n) (toGroupAlgebra R n (σ R 1 1 n i))
    rw [heckeIncl_σ, toGroupAlgebra_σ, toGroupAlgebra_σ, ← permIncl_adjT]
    exact MonoidAlgebra.mapDomain_single.symm
  exact congrArg (fun f => f x) h

/-- `∑ c_π π ↦ ∑ c_π z ^ cost π`. -/
noncomputable def costForm (z : R) (n : ℕ) : MonoidAlgebra R (Perm (Fin n)) →ₗ[R] R :=
  (Finsupp.linearCombination R fun π => z ^ cost π) ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

theorem costForm_of (z : R) (n : ℕ) (π : Perm (Fin n)) :
    costForm z n (MonoidAlgebra.of R _ π) = z ^ cost π := by
  rw [costForm, MonoidAlgebra.of_apply]
  exact (Finsupp.linearCombination_single R _ _).trans (one_smul _ _)

/-- Linear forms on the group algebra agree if they agree on permutations. -/
theorem form_ext {G M : Type*} [Monoid G] [AddCommGroup M] [Module R M]
    {f g : MonoidAlgebra R G →ₗ[R] M}
    (h : ∀ π, f (MonoidAlgebra.of R _ π) = g (MonoidAlgebra.of R _ π)) : f = g :=
  MonoidAlgebra.lhom_ext' fun π => LinearMap.ext_ring (by simpa [MonoidAlgebra.of_apply] using h π)

/-- **`π ↦ z ^ cost π` is a Markov trace with parameter `z`.** -/
noncomputable def classicalFamily (z : R) : MarkovTraceFamily R 1 1 z where
  tr n := costForm z (n + 1) ∘ₗ (toGroupAlgebra R n).toLinearMap
  tr_one n := by
    show costForm z (n + 1) (toGroupAlgebra R n 1) = 1
    rw [map_one, ← map_one (MonoidAlgebra.of R _), costForm_of, (cost_eq_zero_iff _).2 rfl, pow_zero]
  tr_cyclic n x y := by
    show costForm z (n + 1) (toGroupAlgebra R n (x * y)) = costForm z (n + 1) (toGroupAlgebra R n (y * x))
    rw [map_mul (toGroupAlgebra R n), map_mul (toGroupAlgebra R n)]
    generalize toGroupAlgebra R n x = a
    generalize toGroupAlgebra R n y = b
    have h : (LinearMap.mul R (MonoidAlgebra R (Perm (Fin (n + 1))))).compr₂ (costForm z (n + 1)) =
        (LinearMap.mul R (MonoidAlgebra R (Perm (Fin (n + 1))))).flip.compr₂ (costForm z (n + 1)) := by
      refine form_ext fun π => form_ext fun ρ => ?_
      show costForm z (n + 1) (_ * _) = costForm z (n + 1) (_ * _)
      rw [← map_mul, ← map_mul, costForm_of, costForm_of, cost_mul_comm]
    exact congrArg (fun f => f a b) h
  tr_incl n x := by
    show costForm z (n + 2) (toGroupAlgebra R (n + 1) (heckeIncl R 1 1 n x)) =
      costForm z (n + 1) (toGroupAlgebra R n x)
    rw [toGroupAlgebra_incl]
    generalize toGroupAlgebra R n x = a
    have h : costForm z (n + 2) ∘ₗ (MonoidAlgebra.mapDomainAlgHom R R (permIncl n)).toLinearMap =
        costForm z (n + 1) := by
      refine form_ext fun π => ?_
      show costForm z (n + 2) (MonoidAlgebra.mapDomainAlgHom R R (permIncl n) _) = _
      rw [show MonoidAlgebra.mapDomainAlgHom R R (permIncl n) (MonoidAlgebra.of R _ π) =
        MonoidAlgebra.of R _ (permIncl n π) from MonoidAlgebra.mapDomain_single,
        costForm_of, costForm_of, cost_permIncl]
    exact congrArg (fun f => f a) h
  tr_markov n x := by
    show costForm z (n + 2) (toGroupAlgebra R (n + 1) (heckeIncl R 1 1 n x * _)) =
      z * costForm z (n + 1) (toGroupAlgebra R n x)
    rw [map_mul, toGroupAlgebra_incl, toGroupAlgebra_σ]
    generalize toGroupAlgebra R n x = a
    have h : costForm z (n + 2) ∘ₗ LinearMap.mulRight R (MonoidAlgebra.of R _ (adjT (Fin.last n))) ∘ₗ
        (MonoidAlgebra.mapDomainAlgHom R R (permIncl n)).toLinearMap = z • costForm z (n + 1) := by
      refine form_ext fun π => ?_
      show costForm z (n + 2) (MonoidAlgebra.mapDomainAlgHom R R (permIncl n) _ * _) = z * _
      rw [show MonoidAlgebra.mapDomainAlgHom R R (permIncl n) (MonoidAlgebra.of R _ π) =
        MonoidAlgebra.of R _ (permIncl n π) from MonoidAlgebra.mapDomain_single,
        ← map_mul, costForm_of, costForm_of, adjT, cost_mul_swap _ ?_ ?_, cost_permIncl, pow_succ,
        mul_comm]
      · exact permIncl_apply_last n π
      · exact Fin.ne_of_val_ne (by simp)
    exact congrArg (fun f => f a) h

/-- **The Markov trace at `q = 1`**: a word in the generators has trace `z ^ cost π`, `π` its
permutation. -/
theorem tr_word {z : R} (U : MarkovTraceFamily R 1 1 z) (n : ℕ) (u : List (Fin n)) :
    U.tr n ((u.map (σ R 1 1 n)).prod) = z ^ cost ((u.map adjT).prod) := by
  rw [markovTrace_unique U (classicalFamily z)]
  show costForm z (n + 1) (toGroupAlgebra R n _) = _
  rw [toGroupAlgebra_word, costForm_of]

/-! ### The cost as a number of transpositions, and every item of the proposition -/

section Transpositions

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- `cost π` is the number of points minus the number of cycles, fixed points counted as cycles. -/
theorem cost_add_cycles (π : Perm α) :
    cost π + (Multiset.card π.cycleType + (Fintype.card α - π.support.card)) = Fintype.card α := by
  have h : ∀ s : Multiset ℕ, (∀ a ∈ s, 1 ≤ a) → (s.map (· - 1)).sum + Multiset.card s = s.sum := fun s => by
    induction s using Multiset.induction_on with
    | empty => simp
    | cons a s ih =>
      intro hs
      have h1 := ih fun b hb => hs b (Multiset.mem_cons_of_mem hb)
      have h2 := hs a (Multiset.mem_cons_self a s)
      simp only [Multiset.map_cons, Multiset.sum_cons, Multiset.card_cons]
      omega
  have h1 := h π.cycleType fun a ha => (Perm.two_le_of_mem_cycleType ha).trans' one_le_two
  rw [Perm.sum_cycleType] at h1
  have h2 := π.support.card_le_univ
  unfold cost
  omega

/-- A transposition that moves one new point raises the cost by `1`, on the left. -/
theorem cost_swap_mul_of_fixed {g : Perm α} {a b : α} (ha : g a = a) (hab : a ≠ b) : cost (swap a b * g) = cost g + 1 := by
  rw [cost_mul_comm, swap_comm, cost_mul_swap g ha hab.symm]

/-- A transposition raises the cost by at most `1`. -/
theorem cost_swap_mul_le (n : ℕ) : ∀ (h : Perm α), cost h = n → ∀ a b : α, a ≠ b → cost (swap a b * h) ≤ cost h + 1 := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro h hn a b hab
    by_cases ha : h a = a
    · exact (cost_swap_mul_of_fixed ha hab).le
    have h1 := cost_swap_mul h a ha
    have hf : (swap a (h a) * h) a = a := by simp
    by_cases hb : h a = b
    · rw [hb] at h1
      omega
    -- `(a b) (a c) = (a c) (c b)` with `c = h a`
    have e : swap a b * h = swap a (h a) * (swap (h a) b * (swap a (h a) * h)) := by
      have k : swap a b * swap a (h a) = swap a (h a) * swap (h a) b := by
        have := swap_mul_swap_mul_swap (x := b) (y := h a) (z := a)
        ext x
        simp only [Perm.mul_apply, swap_apply_def]
        split_ifs <;> simp_all
      rw [← mul_assoc, ← mul_assoc, ← k, mul_assoc, mul_assoc, ← mul_assoc (swap a (h a)), swap_mul_self, one_mul]
    have hf' : (swap (h a) b * (swap a (h a) * h)) a = a := by
      rw [Perm.mul_apply, hf, swap_apply_of_ne_of_ne (Ne.symm ha) hab]
    have h2 := ih (cost (swap a (h a) * h)) (by omega) _ rfl (h a) b hb
    rw [e, cost_swap_mul_of_fixed hf' (Ne.symm ha)]
    omega

/-- `π` is a product of `cost π` transpositions. -/
theorem exists_swaps (n : ℕ) : ∀ π : Perm α, cost π = n → ∃ l : List (Perm α), (∀ s ∈ l, s.IsSwap) ∧ l.prod = π ∧ l.length = n := by
  induction n with
  | zero => exact fun π h => ⟨[], by simp, by simp [(cost_eq_zero_iff π).1 h], rfl⟩
  | succ n ih =>
    intro π h
    obtain ⟨a, ha⟩ : ∃ a, π a ≠ a := by
      by_contra hn
      push_neg at hn
      have := (cost_eq_zero_iff π).2 (Perm.ext hn)
      omega
    have h1 := cost_swap_mul π a ha
    obtain ⟨l, h2, h3, h4⟩ := ih _ (show cost (swap a (π a) * π) = n by omega)
    refine ⟨swap a (π a) :: l, ?_, ?_, by simp [h4]⟩
    · intro s hs
      rcases List.mem_cons.1 hs with rfl | hs
      · exact ⟨a, π a, Ne.symm ha, rfl⟩
      · exact h2 s hs
    · rw [List.prod_cons, h3, ← mul_assoc, swap_mul_self, one_mul]

/-- A product of `n` transpositions has cost at most `n`. -/
theorem cost_prod_le (l : List (Perm α)) (h : ∀ s ∈ l, s.IsSwap) : cost l.prod ≤ l.length := by
  induction l with
  | nil => simp [(cost_eq_zero_iff (1 : Perm α)).2 rfl]
  | cons s l ih =>
    obtain ⟨a, b, hab, rfl⟩ := h s List.mem_cons_self
    have h1 := ih fun t ht => h t (List.mem_cons_of_mem _ ht)
    have h2 := cost_swap_mul_le _ l.prod rfl a b hab
    rw [List.prod_cons, List.length_cons]
    omega

/-- **Every item of `prop:classical-closure-order`.** The cost `∑ (ℓ - 1)` over the cycles is the number of points minus the number of
cycles, and the least number of transpositions with product `π`. (1) It is `0` exactly for the identity. (2) `cost (π ^ m) = 0` exactly
when the order of `π` divides `m`. (3) For `0 < z < 1` in an ordered ring, `z ^ cost (π ^ m)` is `1` exactly when the order divides
`m`, and smaller than `1` otherwise. -/
theorem classical_closure_order_every_item (π : Perm α) :
    (cost π + (Multiset.card π.cycleType + (Fintype.card α - π.support.card)) = Fintype.card α ∧
      (∃ l : List (Perm α), (∀ s ∈ l, s.IsSwap) ∧ l.prod = π ∧ l.length = cost π) ∧
      ∀ l : List (Perm α), (∀ s ∈ l, s.IsSwap) → l.prod = π → cost π ≤ l.length) ∧
    (cost π = 0 ↔ π = 1) ∧
    (∀ m : ℕ, cost (π ^ m) = 0 ↔ orderOf π ∣ m) ∧
    ∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {z : R}, 0 < z → z < 1 → ∀ m : ℕ,
      (z ^ cost (π ^ m) = 1 ↔ orderOf π ∣ m) ∧ (¬ orderOf π ∣ m → z ^ cost (π ^ m) < 1) :=
  ⟨⟨cost_add_cycles π, exists_swaps _ π rfl, fun l h e => e ▸ cost_prod_le l h⟩, cost_eq_zero_iff π, cost_pow_eq_zero_iff π,
    fun h0 h1 m => markov_pow_eq_one_iff h0 h1 π m⟩

end Transpositions

end QOU.ClassicalClosureOrder
