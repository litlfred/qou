import MathlibExt.KLR.Character
import QOU.BraidsAndKnots.ShuffleCharacter

/-!
# BraidKnotOctonion.KLRInductionCharacter — an induction product has the shuffle as its character

`CemeteryGroupInduction.ind c χ χ'` is a list of pairs (word, degree), defined from the characters
`χ`, `χ'` by quantum shuffles. This file proves that it is the character of the induction product:
if `M` has the character `χ` and `N` has the character `χ'`, then `M ∘ N` is a graded module with
the character `ind c χ χ'` (`hasCharacter_ind`). Every finite-dimensional graded module over a field
has a character (`exists_hasCharacter`). So the cemetery group is closed under induction of modules
(`cemetery_module_left`, `cemetery_module_right`).

The base ring is any commutative ring, the labels are any set, and `Q` is any family of polynomials
with `Q i i = 0` and `Q j i (v, u) = Q i j (u, v)` that is homogeneous for the form `c`.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, Proposition 2.16, Lemma 2.20.

LaTeX: `\label{prop:cemetery-group-emergence}`
-/

namespace QOU.BraidKnotOctonion.KLRInductionCharacter

open QOU.BraidsAndKnots.CemeteryGroupInduction QOU.BraidsAndKnots.ShuffleCharacter
open MathlibExt.KLR TensorProduct

/-! ## Lists and finite families -/

theorem map_univ_eq_sum {α β : Type*} [Fintype α] (f : α → β) :
    (Finset.univ : Finset α).val.map f = ∑ a, {f a} := by
  rw [Finset.sum, ← Multiset.sum_map_singleton ((Finset.univ : Finset α).val.map f),
    Multiset.map_map]
  rfl

theorem coe_flatMap_eq_sum {α β : Type*} (l : List α) (f : α → List β) :
    ((l.flatMap f : List β) : Multiset β) = ∑ i : Fin l.length, (f (l.get i) : Multiset β) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.flatMap_cons, ← Multiset.coe_add, ih]
    exact (Fin.sum_univ_succ (n := l.length) fun i => (f ((a :: l).get i) : Multiset β)).symm

/-- A finite family with the entries of a list is the list, up to the order. -/
theorem exists_equiv_get {α β : Type*} [Fintype α] [DecidableEq β] (f : α → β) (l : List β)
    (h : (Finset.univ : Finset α).val.map f = (l : Multiset β)) :
    ∃ e : α ≃ Fin l.length, ∀ a, l.get (e a) = f a := by
  have h1 : (Finset.univ : Finset α).val.map f =
      (Finset.univ : Finset (Fin l.length)).val.map l.get := by
    rw [h, Fin.univ_val_map, List.ofFn_get]
  have h2 : ∀ x, Nonempty ({a // f a = x} ≃ {i // l.get i = x}) := fun x => by
    have h3 := congrArg (Multiset.count x) h1
    rw [Multiset.count_map, Multiset.count_map] at h3
    refine Fintype.card_eq.1 ?_
    rw [Fintype.card_subtype, Fintype.card_subtype]
    simpa only [eq_comm, Finset.card_def, Finset.filter_val] using h3
  refine ⟨(Equiv.sigmaFiberEquiv f).symm.trans
    ((Equiv.sigmaCongrRight fun x => (h2 x).some).trans (Equiv.sigmaFiberEquiv l.get)), fun a => ?_⟩
  exact ((h2 (f a)).some ⟨a, rfl⟩).2

/-! ## Characters -/

variable {k : Type*} [CommRing k] {ι : Type*} [DecidableEq ι]

/-- **The module `M` has the character `χ`**: it has a basis with one homogeneous vector for each
entry `(w, d)` of `χ`, of degree `d` and fixed by the idempotent `e w`. -/
def HasCharacter (Q : ι → ι → (ℕ × ℕ →₀ k)) {n : ℕ} (S : Finset (Fin n → ι)) {M : Type*}
    [AddCommGroup M] [Module k M] [Module (KLRAlgebra Q S) M] (G : ℤ → Submodule k M)
    (χ : Char ι) : Prop :=
  ∃ (b : Module.Basis (Fin χ.length) k M) (word : Fin χ.length → Fin n → ι),
    (∀ j, List.ofFn (word j) = (χ.get j).1) ∧ IsWeightBasis Q S G b word fun j => (χ.get j).2

/-- A weight basis with the words and degrees of the list `χ` gives the character `χ`. -/
theorem hasCharacter_of_isWeightBasis {Q : ι → ι → (ℕ × ℕ →₀ k)} {n : ℕ} {S : Finset (Fin n → ι)}
    {M : Type*} [AddCommGroup M] [Module k M] [Module (KLRAlgebra Q S) M]
    {G : ℤ → Submodule k M} {J : Type*} [Fintype J] {b : Module.Basis J k M} {word : J → Fin n → ι}
    {deg : J → ℤ} (hb : IsWeightBasis Q S G b word deg) {χ : Char ι}
    (hχ : (Finset.univ : Finset J).val.map (fun j => (List.ofFn (word j), deg j)) =
      (χ : Multiset (List ι × ℤ))) : HasCharacter Q S G χ := by
  obtain ⟨e, he⟩ := exists_equiv_get _ _ hχ
  have h3 : ∀ j, χ.get j = (List.ofFn (word (e.symm j)), deg (e.symm j)) := fun j => by
    rw [← he, Equiv.apply_symm_apply]
  refine ⟨b.reindex e, fun j => word (e.symm j), fun j => ?_, fun j => ?_, fun j => ?_⟩
  · rw [h3]
  · rw [Module.Basis.reindex_apply]; exact hb.e_smul _
  · rw [Module.Basis.reindex_apply, h3]; exact hb.mem _

/-- **Characters exist**: a finite graded module whose weight spaces are free, for example every
finite-dimensional graded module over a field, has a character. -/
theorem exists_hasCharacter {Q : ι → ι → (ℕ × ℕ →₀ k)} {c : ι → ι → ℤ} {n : ℕ}
    {S : Finset (Fin n → ι)} {M : Type*} [AddCommGroup M] [Module k M] [Module (KLRAlgebra Q S) M]
    [IsScalarTower k (KLRAlgebra Q S) M] {G : ℤ → Submodule k M} (hG : IsGraded c Q S G)
    [Module.Finite k M] [∀ w d, Module.Free k (weightSpace Q S G w d)] :
    ∃ χ : Char ι, HasCharacter Q S G χ := by
  rcases subsingleton_or_nontrivial k with hk | hk
  · have : Subsingleton M := Module.subsingleton k M
    have : IsEmpty (Fin ([] : Char ι).length) := inferInstanceAs (IsEmpty (Fin 0))
    exact ⟨[], Module.Basis.empty M, Fin.elim0, fun j => j.elim0, fun j => j.elim0,
      fun j => j.elim0⟩
  · obtain ⟨J, b, word, deg, hb⟩ := exists_isWeightBasis hG
    have : Finite J := Module.Finite.finite_basis b
    have : Fintype J := Fintype.ofFinite J
    exact ⟨_, hasCharacter_of_isWeightBasis hb (Multiset.coe_toList _).symm⟩

variable {Q : ι → ι → (ℕ × ℕ →₀ k)} {c : ι → ι → ℤ} {m n : ℕ}
variable {S₁ : Finset (Fin m → ι)} {S₂ : Finset (Fin n → ι)} {S : Finset (Fin (m + n) → ι)}

omit [DecidableEq ι] in
/-- The words and degrees of the basis of an induced module, as a list. -/
theorem map_labels (χ χ' : Char ι) (word₁ : Fin χ.length → Fin m → ι)
    (word₂ : Fin χ'.length → Fin n → ι) (h₁ : ∀ j, List.ofFn (word₁ j) = (χ.get j).1)
    (h₂ : ∀ j, List.ofFn (word₂ j) = (χ'.get j).1) :
    (Finset.univ : Finset (Σ _ : Shuffles m n, Fin χ.length × Fin χ'.length)).val.map
      (fun t : Σ _ : Shuffles m n, Fin χ.length × Fin χ'.length =>
        (List.ofFn (Fin.append (word₁ t.2.1) (word₂ t.2.2) ∘ ⇑(t.1.1)⁻¹),
        -cross c t.1.1 (Fin.append (word₁ t.2.1) (word₂ t.2.2)) +
          ((χ.get t.2.1).2 + (χ'.get t.2.2).2))) = (ind c χ χ' : Multiset (List ι × ℤ)) := by
  rw [map_univ_eq_sum, Fintype.sum_sigma, ind, coe_flatMap_eq_sum]
  simp only [Fintype.sum_prod_type]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_comm, ← Multiset.map_coe, indWord, coe_flatMap_eq_sum,
    ← Multiset.coe_mapAddMonoidHom, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Multiset.coe_mapAddMonoidHom, ← h₁, ← h₂, ← Multiset.map_coe, ← map_shuffles,
    Multiset.map_map, Multiset.map_map, map_univ_eq_sum]
  refine Finset.sum_congr rfl fun d _ => ?_
  simp only [Function.comp_apply, shiftBy]
  congr 2
  ring

attribute [local instance] pairModule pair_isScalarTower

variable {M N : Type*} [AddCommGroup M] [Module k M] [AddCommGroup N] [Module k N]
variable [Module (KLRAlgebra Q S₁) M] [IsScalarTower k (KLRAlgebra Q S₁) M]
variable [Module (KLRAlgebra Q S₂) N] [IsScalarTower k (KLRAlgebra Q S₂) N]
variable {G₁ : ℤ → Submodule k M} {G₂ : ℤ → Submodule k N}

/-- **The character of the induction product** (Khovanov–Lauda 2009, Lemma 2.20). If the graded
modules `M` and `N` have the characters `χ` and `χ'`, then `M ∘ N` is a graded module, and its
character is the quantum shuffle `ind c χ χ'`. -/
theorem hasCharacter_ind (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j))
    (hc : ∀ i j, c i j = c j i) (hcQ : IsHomog c Q)
    (h₁ : PermClosed S₁) (h₂ : PermClosed S₂) (hS : PermClosed S) (hcat : concat S₁ S₂ ⊆ S)
    (hG₁ : IsGraded c Q S₁ G₁) (hG₂ : IsGraded c Q S₂ G₂) {χ χ' : Char ι}
    (hχ : HasCharacter Q S₁ G₁ χ) (hχ' : HasCharacter Q S₂ G₂ χ') :
    IsGraded c Q S (indDeg c Q S h₁ h₂ (tensorDeg G₁ G₂)) ∧
      HasCharacter Q S (M := IndProd Q S h₁ h₂ M N) (indDeg c Q S h₁ h₂ (tensorDeg G₁ G₂))
        (ind c χ χ') := by
  refine ⟨isGraded_ind S h₁ h₂ hc hcQ (isGradedPair_tensor c Q hG₁ hG₂), ?_⟩
  obtain ⟨b₁, word₁, hw₁, hb₁⟩ := hχ
  obtain ⟨b₂, word₂, hw₂, hb₂⟩ := hχ'
  choose ρ₀ hρ₀ hw₀ using fun d : Shuffles m n => exists_isRed d.1
  exact hasCharacter_of_isWeightBasis
    (isWeightBasis_ind (c := c) hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ hb₁ hb₂)
    (map_labels (c := c) χ χ' word₁ word₂ hw₁ hw₂)

/-- **The cemetery group is closed under induction, for modules.** If the character of `M` is in the
cemetery group, so is the character of `M ∘ N`. -/
theorem cemetery_module_left (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j))
    (hc : ∀ i j, c i j = c j i) (hcQ : IsHomog c Q)
    (h₁ : PermClosed S₁) (h₂ : PermClosed S₂) (hS : PermClosed S) (hcat : concat S₁ S₂ ⊆ S)
    (hG₁ : IsGraded c Q S₁ G₁) (hG₂ : IsGraded c Q S₂ G₂) {χ χ' : Char ι}
    (hχ : HasCharacter Q S₁ G₁ χ) (hχ' : HasCharacter Q S₂ G₂ χ') (hz : Cemetery χ) :
    ∃ χ'', HasCharacter Q S (M := IndProd Q S h₁ h₂ M N)
      (indDeg c Q S h₁ h₂ (tensorDeg G₁ G₂)) χ'' ∧ Cemetery χ'' :=
  ⟨_, (hasCharacter_ind hQ0 hQ hc hcQ h₁ h₂ hS hcat hG₁ hG₂ hχ hχ').2,
    cemetery_ind_left c χ χ' hz⟩

/-- If the character of `N` is in the cemetery group, so is the character of `M ∘ N`. -/
theorem cemetery_module_right (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j))
    (hc : ∀ i j, c i j = c j i) (hcQ : IsHomog c Q)
    (h₁ : PermClosed S₁) (h₂ : PermClosed S₂) (hS : PermClosed S) (hcat : concat S₁ S₂ ⊆ S)
    (hG₁ : IsGraded c Q S₁ G₁) (hG₂ : IsGraded c Q S₂ G₂) {χ χ' : Char ι}
    (hχ : HasCharacter Q S₁ G₁ χ) (hχ' : HasCharacter Q S₂ G₂ χ') (hz : Cemetery χ') :
    ∃ χ'', HasCharacter Q S (M := IndProd Q S h₁ h₂ M N)
      (indDeg c Q S h₁ h₂ (tensorDeg G₁ G₂)) χ'' ∧ Cemetery χ'' :=
  ⟨_, (hasCharacter_ind hQ0 hQ hc hcQ h₁ h₂ hS hcat hG₁ hG₂ hχ hχ').2,
    cemetery_ind_right c χ' χ hz⟩

/-! ## One letter -/

section Letter

variable (Q) (c)

/-- The values of the generators on the module of one letter: the dot is `0`. -/
theorem letter_relations (i : ι) : Relations Q ({fun _ => i} : Finset (Fin 1 → ι))
    (fun w => if w = fun _ => i then (1 : k) else 0) (fun _ => 0) (fun _ => 0) where
  e_mul_self w := by split_ifs <;> simp
  e_mul_ne v w hvw := by
    split_ifs with h1 h2
    · exact absurd (h1.trans h2.symm) hvw
    all_goals simp
  e_eq_zero w hw := if_neg (by simpa using hw)
  sum_e := by simp
  y_comm _ _ _ _ := rfl
  y_e _ _ _ := by simp
  ψ_e r hr := absurd hr (by omega)
  ψ_y_far r _ hr := absurd hr (by omega)
  ψ_ψ_far _ _ _ hs := absurd hs (by omega)
  ψ_y_succ r hr := absurd hr (by omega)
  y_succ_ψ r hr := absurd hr (by omega)
  ψ_sq r hr := absurd hr (by omega)
  ψ_braid r hr := absurd hr (by omega)

/-- The module of one letter: `k`, where the idempotent of the letter `i` is `1` and the dot is
`0`. -/
noncomputable abbrev letterModule (i : ι) : Module (KLRAlgebra Q ({fun _ => i} : Finset (Fin 1 → ι))) k :=
  Module.compHom k (KLRAlgebra.lift (letter_relations Q i)).toRingHom

/-- The grading of the module of one letter: all of it has degree `0`. -/
def letterDeg (d : ℤ) : Submodule k k := if d = 0 then ⊤ else ⊥

/-- The module of one letter is graded. -/
theorem isGraded_letter (i : ι) :
    @IsGraded k _ ι _ c Q 1 {fun _ => i} k _ _ (letterModule Q i) letterDeg := by
  letI := letterModule (k := k) Q i
  have h1 : ∀ a, ∀ r ∈ KLRAlgebra.homog Q ({fun _ => i} : Finset (Fin 1 → ι)) c a,
      a ≠ 0 → KLRAlgebra.lift (letter_relations Q i) r = 0 := by
    intro a r hr ha
    have h2 : KLRAlgebra.homog Q ({fun _ => i} : Finset (Fin 1 → ι)) c a ≤
        LinearMap.ker (KLRAlgebra.lift (letter_relations Q i)).toLinearMap := by
      clear hr r
      refine Submodule.span_le.2 ?_
      rintro x ⟨w, hx⟩
      change KLRAlgebra.lift (letter_relations Q i) x = 0
      cases hx with
      | e w => exact absurd rfl ha
      | y r hr hx => rw [map_mul, KLRAlgebra.lift_y _ hr, zero_mul]
      | ψ r hr hx => exact absurd hr (by omega)
    exact h2 hr
  constructor
  · refine isInternal_of_degMap (Finsupp.lsingle 0) (fun d x hx => ?_) ?_
    · by_cases hd : d = 0
      · rw [hd]; rfl
      · rw [letterDeg, if_neg hd, Submodule.mem_bot] at hx
        rw [hx, map_zero, Finsupp.single_zero]
    · refine eq_top_iff.2 (le_trans ?_ (le_iSup letterDeg 0))
      rw [letterDeg, if_pos rfl]
  · intro a b r x hr hx
    by_cases ha : a = 0
    · by_cases hb : b = 0
      · rw [ha, hb, letterDeg, if_pos (add_zero 0)]; exact Submodule.mem_top
      · rw [letterDeg, if_neg hb, Submodule.mem_bot] at hx
        rw [hx, smul_zero]; exact Submodule.zero_mem _
    · have h3 : r • x = 0 := by
        change KLRAlgebra.lift (letter_relations Q i) r * x = 0
        rw [h1 a r hr ha, zero_mul]
      rw [h3]; exact Submodule.zero_mem _

/-- The module of one letter `i` has the character `[(i, 0)]`. So the hypotheses of
`hasCharacter_ind` hold for modules that are not zero. -/
theorem hasCharacter_letter (i : ι) :
    @HasCharacter k _ ι _ Q 1 {fun _ => i} k _ _ (letterModule Q i) letterDeg [([i], 0)] := by
  letI := letterModule (k := k) Q i
  refine ⟨Module.Basis.singleton (Fin 1) k, fun _ _ => i, fun j => ?_, fun j => ?_, fun j => ?_⟩
  · obtain rfl : j = (0 : Fin 1) := Subsingleton.elim (α := Fin 1) _ _
    simp
  · change KLRAlgebra.lift (letter_relations Q i) (KLRAlgebra.e Q _ _) * _ = _
    rw [KLRAlgebra.lift_e, if_pos rfl, one_mul]
  · obtain rfl : j = (0 : Fin 1) := Subsingleton.elim (α := Fin 1) _ _
    simp [letterDeg]

end Letter

end QOU.BraidKnotOctonion.KLRInductionCharacter
