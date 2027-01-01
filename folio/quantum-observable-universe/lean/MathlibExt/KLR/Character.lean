/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.InducedGrading
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.StdBasis

/-!
# Characters of graded modules, and the character of an induced module

* `IsWeightBasis`: a basis of a graded module over `R(S)` in which each vector has a word and a
  degree.
* `IsWeightBasis.coord_eq_zero`: the number of basis vectors with a given word and degree does not
  depend on the basis: these vectors span the elements with that word and degree.
* `exists_isWeightBasis`: a graded module with free weight spaces has a weight basis.
* `indBasis`: from weight bases of `M` and `N`, a weight basis of `M ∘ N`, indexed by a shuffle and
  a pair of basis vectors.
* `isWeightBasis_ind`: for words `u`, `v` and degrees `a`, `b`, the vector of the shuffle `d` has the
  word `(u v) ∘ d⁻¹` and the degree `a + b - cross c d (u v)`.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, Proposition 2.16, Lemma 2.20.
-/

namespace MathlibExt.KLR

open TensorProduct Equiv

variable {k : Type*} [CommRing k] {I : Type*} [DecidableEq I]
variable {Q : I → I → (ℕ × ℕ →₀ k)}

/-- A basis of a module over `R(S)` in which the vector `b j` has the word `word j` and the degree
`deg j`. -/
structure IsWeightBasis (Q : I → I → (ℕ × ℕ →₀ k)) {n : ℕ} (S : Finset (Fin n → I)) {M : Type*} [AddCommGroup M] [Module k M]
    [Module (KLRAlgebra Q S) M] (G : ℤ → Submodule k M) {J : Type*} (b : Module.Basis J k M)
    (word : J → Fin n → I) (deg : J → ℤ) : Prop where
  e_smul : ∀ j, KLRAlgebra.e Q S (word j) • b j = b j
  mem : ∀ j, b j ∈ G (deg j)

section Unique

variable {n : ℕ} {S : Finset (Fin n → I)} {M : Type*} [AddCommGroup M] [Module k M]
variable [Module (KLRAlgebra Q S) M] [IsScalarTower k (KLRAlgebra Q S) M]
variable {G : ℤ → Submodule k M} {J : Type*} {b : Module.Basis J k M}
variable {word : J → Fin n → I} {deg : J → ℤ}

/-- An element with the word `w` and the degree `d` is a combination of the basis vectors with that
word and degree. So their number is the rank of the space of these elements. -/
theorem IsWeightBasis.coord_eq_zero (hb : IsWeightBasis Q S G b word deg)
    (hG : DirectSum.IsInternal G) {w : Fin n → I} {d : ℤ} {x : M}
    (hw : KLRAlgebra.e Q S w • x = x) (hd : x ∈ G d) {j : J} (hj : ¬ (word j = w ∧ deg j = d)) :
    b.repr x j = 0 := by
  by_cases h1 : word j = w
  · have h2 : deg j ≠ d := fun h2 => hj ⟨h1, h2⟩
    -- the part of `x` in the degree of `b j`
    have h3 : ∀ z : M, b.repr z j = b.repr (splitDeg hG z (deg j)) j := by
      intro z
      have h4 : (Finsupp.lapply j ∘ₗ b.repr.toLinearMap) =
          Finsupp.lapply j ∘ₗ b.repr.toLinearMap ∘ₗ Finsupp.lapply (deg j) ∘ₗ splitDeg hG := by
        refine b.ext fun i => ?_
        change b.repr (b i) j = b.repr (splitDeg hG (b i) (deg j)) j
        rw [splitDeg_of_mem hG (hb.mem i), Finsupp.single_apply]
        split_ifs with h5
        · rfl
        · rw [b.repr_self, map_zero, Finsupp.zero_apply,
            Finsupp.single_eq_of_ne fun h6 => h5 (by rw [h6])]
      exact LinearMap.congr_fun h4 z
    rw [h3, splitDeg_of_mem hG hd, Finsupp.single_eq_of_ne h2, map_zero, Finsupp.zero_apply]
  · have h3 : ∀ z : M, b.repr (KLRAlgebra.e Q S w • z) j = 0 := by
      intro z
      have h4 : Finsupp.lapply j ∘ₗ b.repr.toLinearMap ∘ₗ
          (Algebra.lsmul k k M (KLRAlgebra.e Q S w)) = 0 := by
        refine b.ext fun i => ?_
        change b.repr (KLRAlgebra.e Q S w • b i) j = 0
        by_cases h5 : w = word i
        · rw [h5, hb.e_smul, b.repr_self, Finsupp.single_eq_of_ne]
          rintro rfl; exact h1 h5.symm
        · rw [← hb.e_smul i, smul_smul, (KLRAlgebra.relations Q S).e_mul_ne _ _ h5, zero_smul,
            map_zero, Finsupp.zero_apply]
      exact LinearMap.congr_fun h4 z
    rw [← hw, h3]

variable (Q S G) in
/-- The elements with the word `w` and the degree `d`. -/
noncomputable def weightSpace (w : Fin n → I) (d : ℤ) : Submodule k M :=
  G d ⊓ LinearMap.eqLocus (Algebra.lsmul k k M (KLRAlgebra.e Q S w)) LinearMap.id

omit [IsScalarTower k (KLRAlgebra Q S) M] in
theorem mem_weightSpace [IsScalarTower k (KLRAlgebra Q S) M] {w : Fin n → I} {d : ℤ} {x : M} :
    x ∈ weightSpace Q S G w d ↔ x ∈ G d ∧ KLRAlgebra.e Q S w • x = x := Iff.rfl

/-- **A graded module is the sum of its weight spaces.** -/
theorem isInternal_weightSpace {c : I → I → ℤ} (hG : IsGraded c Q S G) :
    DirectSum.IsInternal fun t : S × ℤ => weightSpace Q S G t.1.1 t.2 := by
  refine isInternal_of_degMap (∑ w : S, Finsupp.lmapDomain M k (fun d : ℤ => (w, d)) ∘ₗ
    splitDeg hG.isInternal ∘ₗ Algebra.lsmul k k M (KLRAlgebra.e Q S w.1)) ?_ ?_
  · rintro ⟨w, d⟩ x ⟨hx, hw⟩
    replace hw : KLRAlgebra.e Q S w.1 • x = x := hw
    rw [LinearMap.sum_apply, Finset.sum_eq_single w]
    · change Finsupp.mapDomain _ (splitDeg _ (KLRAlgebra.e Q S w.1 • x)) = _
      rw [hw, splitDeg_of_mem _ hx, Finsupp.mapDomain_single]
    · intro v _ hv
      change Finsupp.mapDomain _ (splitDeg _ (KLRAlgebra.e Q S v.1 • x)) = _
      rw [← hw, smul_smul, (KLRAlgebra.relations Q S).e_mul_ne _ _ fun h => hv (Subtype.ext h),
        zero_smul, map_zero, Finsupp.mapDomain_zero]
    · intro h; exact absurd (Finset.mem_univ _) h
  · refine eq_top_iff.2 (le_trans (le_of_eq hG.isInternal.submodule_iSup_eq_top.symm) ?_)
    refine iSup_le fun d x hx => ?_
    have h1 : x = ∑ w ∈ S, KLRAlgebra.e Q S w • x := by
      rw [← Finset.sum_smul, (KLRAlgebra.relations Q S).sum_e, one_smul]
    rw [h1]
    refine Submodule.sum_mem _ fun w hw => Submodule.mem_iSup_of_mem (⟨w, hw⟩, d) ⟨?_, ?_⟩
    · have h2 := hG.smul_mem (e_mem_homog c w) hx
      rwa [zero_add] at h2
    · change KLRAlgebra.e Q S w • KLRAlgebra.e Q S w • x = KLRAlgebra.e Q S w • x
      rw [smul_smul, (KLRAlgebra.relations Q S).e_mul_self]

/-- **Weight bases exist**: a graded module whose weight spaces are free, for example every graded
module over a field, has a weight basis. -/
theorem exists_isWeightBasis.{uk, uI, uM} {k : Type uk} [CommRing k] {I : Type uI}
    [DecidableEq I] {Q : I → I → (ℕ × ℕ →₀ k)} {n : ℕ} {S : Finset (Fin n → I)} {M : Type uM}
    [AddCommGroup M] [Module k M] [Module (KLRAlgebra Q S) M] [IsScalarTower k (KLRAlgebra Q S) M]
    {G : ℤ → Submodule k M} {c : I → I → ℤ} (hG : IsGraded c Q S G)
    [∀ w d, Module.Free k (weightSpace Q S G w d)] :
    ∃ (J : Type (max uI uM)) (b : Module.Basis J k M) (word : J → Fin n → I) (deg : J → ℤ),
      IsWeightBasis Q S G b word deg := by
  have h := isInternal_weightSpace hG
  let b := h.collectedBasis fun t => Module.Free.chooseBasis k (weightSpace Q S G t.1.1 t.2)
  have hb : ∀ j : (Σ t : S × ℤ, Module.Free.ChooseBasisIndex k (weightSpace Q S G t.1.1 t.2)),
      b j ∈ weightSpace Q S G j.1.1.1 j.1.2 := fun j => h.collectedBasis_mem _ j
  exact ⟨Σ t : S × ℤ, Module.Free.ChooseBasisIndex k (weightSpace Q S G t.1.1 t.2), b,
    fun j => j.1.1.1, fun j => j.1.2, fun j => (hb j).2, fun j => (hb j).1⟩

end Unique

/-! ## The induction product -/

section Ind

variable {c : I → I → ℤ} {m n : ℕ}
variable {S₁ : Finset (Fin m → I)} {S₂ : Finset (Fin n → I)} {S : Finset (Fin (m + n) → I)}
variable (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j))
variable (h₁ : PermClosed S₁) (h₂ : PermClosed S₂) (hS : PermClosed S)
variable (hcat : concat S₁ S₂ ⊆ S)
variable {ρ₀ : Shuffles m n → List ℕ} (hρ₀ : ∀ d, IsRed (m + n) (ρ₀ d))
variable (hw₀ : ∀ d, wordPerm (m + n) (ρ₀ d) = d.1)
variable {M N : Type*} [AddCommGroup M] [Module k M] [AddCommGroup N] [Module k N]
variable [Module (KLRAlgebra Q S₁) M] [IsScalarTower k (KLRAlgebra Q S₁) M]
variable [Module (KLRAlgebra Q S₂) N] [IsScalarTower k (KLRAlgebra Q S₂) N]

attribute [local instance] pairModule pair_isScalarTower

variable (Q S M N) in
/-- **The induction product `M ∘ N`.** -/
abbrev IndProd : Type _ := Ind Q S h₁ h₂ (M ⊗[k] N)

variable {J₁ J₂ : Type*} (b₁ : Module.Basis J₁ k M) (b₂ : Module.Basis J₂ k N)

/-- The basis of `M ∘ N`: `ψ_{ρ d} ⊗ (b₁ i ⊗ b₂ j)`. -/
noncomputable def indBasis :
    Module.Basis (Σ _ : Shuffles m n, J₁ × J₂) k (IndProd Q S h₁ h₂ M N) :=
  (Pi.basis fun _ : Shuffles m n => b₁.tensorProduct b₂).map
    (indEquiv hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀)

theorem indBasis_apply (t : Σ _ : Shuffles m n, J₁ × J₂) :
    indBasis hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ b₁ b₂ t =
      indMap Q S h₁ h₂ ρ₀ (Pi.single t.1 (b₁ t.2.1 ⊗ₜ[k] b₂ t.2.2)) := by
  rw [indBasis, Module.Basis.map_apply, Pi.basis_apply, Module.Basis.tensorProduct_apply,
    indEquiv_apply]

theorem indMap_single (d : Shuffles m n) (x : M ⊗[k] N) :
    indMap Q S h₁ h₂ ρ₀ (Pi.single d x) =
      indMk Q S h₁ h₂ ((ρ₀ d).map (KLRAlgebra.ψ Q S)).prod x := by
  rw [indMap_apply, Finset.sum_eq_single d]
  · rw [Pi.single_eq_same]
  · intro d' _ hd
    rw [Pi.single_eq_of_ne hd, ← indMkₗ_apply, map_zero]
  · intro hd; exact absurd (Finset.mem_univ _) hd

variable {G₁ : ℤ → Submodule k M} {G₂ : ℤ → Submodule k N} {b₁ b₂}
variable {word₁ : J₁ → Fin m → I} {deg₁ : J₁ → ℤ} {word₂ : J₂ → Fin n → I} {deg₂ : J₂ → ℤ}

/-- **The character of `M ∘ N`.** The basis vector of a shuffle `d` and of basis vectors with the
words `u`, `v` and the degrees `a`, `b` has the word `(u v) ∘ d⁻¹` and the degree
`a + b - cross c d (u v)`. -/
theorem isWeightBasis_ind (hb₁ : IsWeightBasis Q S₁ G₁ b₁ word₁ deg₁)
    (hb₂ : IsWeightBasis Q S₂ G₂ b₂ word₂ deg₂) :
    IsWeightBasis Q S (indDeg c Q S h₁ h₂ (tensorDeg G₁ G₂))
      (indBasis hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ b₁ b₂)
      (fun t => Fin.append (word₁ t.2.1) (word₂ t.2.2) ∘ ⇑(t.1.1)⁻¹)
      (fun t => -cross c t.1.1 (Fin.append (word₁ t.2.1) (word₂ t.2.2)) +
        (deg₁ t.2.1 + deg₂ t.2.2)) := by
  have hfix : ∀ i j, splitE Q S₁ S₂ (Fin.append (word₁ i) (word₂ j)) • (b₁ i ⊗ₜ[k] b₂ j) =
      b₁ i ⊗ₜ[k] b₂ j := fun i j => by
    rw [splitE, win_append_left, win_append_right, tmul_smul_tmul, hb₁.e_smul, hb₂.e_smul]
  constructor
  · rintro ⟨d, i, j⟩
    rw [indBasis_apply, e_smul_indMap h₁ h₂ hρ₀ hw₀]
    congr 1
    funext d'
    by_cases hd : d' = d
    · subst hd
      rw [Pi.single_eq_same]
      have h3 : (Fin.append (word₁ i) (word₂ j) ∘ ⇑(d'.1)⁻¹) ∘ ⇑d'.1 =
          Fin.append (word₁ i) (word₂ j) := by funext x; simp
      rw [h3, hfix]
    · rw [Pi.single_eq_of_ne hd, smul_zero]
  · rintro ⟨d, i, j⟩
    rw [indBasis_apply, indMap_single]
    have h3 : indMk Q S h₁ h₂ ((ρ₀ d).map (KLRAlgebra.ψ Q S)).prod (b₁ i ⊗ₜ[k] b₂ j) =
        indMk Q S h₁ h₂ (((ρ₀ d).map (KLRAlgebra.ψ Q S)).prod *
          KLRAlgebra.e Q S (Fin.append (word₁ i) (word₂ j)) *
            ∑ w ∈ concat S₁ S₂, KLRAlgebra.e Q S w) (b₁ i ⊗ₜ[k] b₂ j) := by
      rw [mul_assoc, ← pairVal_splitE h₁ h₂, indMk_mul, hfix]
    rw [h3]
    refine indMk_mem_indDeg c Q S h₁ h₂ ?_ (tmul_mem_tensorDeg (hb₁.mem i) (hb₂.mem j))
    have h4 := (isMon_word c (e := KLRAlgebra.e Q S) (y := KLRAlgebra.y Q S)
      (ψ := KLRAlgebra.ψ Q S) (hρ₀ d) (Fin.append (word₁ i) (word₂ j))).mem (k := k)
    rw [hw₀] at h4
    have h5 := mul_mem_homog c (KLRAlgebra.relations Q S) h4
      (Submodule.sum_mem _ fun w (_ : w ∈ concat S₁ S₂) => e_mem_homog c w)
    rwa [add_zero] at h5

end Ind

end MathlibExt.KLR
