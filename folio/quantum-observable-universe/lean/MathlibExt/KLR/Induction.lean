/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.SideBySide

/-!
# Induced modules of Khovanov–Lauda–Rouquier algebras

Let `W` be a module over `R(S₁) ⊗ R(S₂)`. The induced module is

  `Ind W = R(S) ⊗ W / (r * c ⊗ w − r ⊗ c w)`,  `c ∈ R(S₁) ⊗ R(S₂)`,

where `c` acts on `R(S)` from the right through the diagrams side by side. For `W = M ⊗ N` it is
the induction product `M ∘ N`.

* `indEquiv`: `Ind W` is, over `k`, a direct sum of copies of `W`, one for each shuffle `d`; the
  copy is `ψ_{ρ d} ⊗ W`.
* `e_smul_indMap`: the idempotent `e w` acts on the copy of `d` by `e u ⊗ e v`, where `u v` is the
  word `w ∘ d`.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, §2.6, Proposition 2.16, Lemma 2.20.
-/

namespace MathlibExt.KLR

open Equiv TensorProduct

variable {k : Type*} [CommRing k] {I : Type*} [DecidableEq I] {m n : ℕ}
variable {Q : I → I → (ℕ × ℕ →₀ k)}
variable {S₁ : Finset (Fin m → I)} {S₂ : Finset (Fin n → I)} {S : Finset (Fin (m + n) → I)}

/-- An idempotent moves through a product of crossings. -/
theorem e_mul_word {A : Type*} [Ring A] [Algebra k A] {N : ℕ} {S : Finset (Fin N → I)}
    {e : (Fin N → I) → A} {y ψ : ℕ → A} (h : Relations Q S e y ψ) {L : List ℕ}
    (hL : ∀ r ∈ L, r + 1 < N) (w : Fin N → I) :
    e w * (L.map ψ).prod = (L.map ψ).prod * e (w ∘ wordPerm N L) := by
  induction L generalizing w with
  | nil => simp
  | cons r L ih =>
    have hr := hL r (List.mem_cons_self ..)
    have h1 : e w * ψ r = ψ r * e (swapAt r hr w) := by
      rw [h.ψ_e r hr, swapAt_swapAt hr]
    rw [List.map_cons, List.prod_cons, ← mul_assoc, h1, mul_assoc,
      ih (fun s hs => hL s (List.mem_cons_of_mem _ hs)), ← mul_assoc, wordPerm_cons, swapAt_eq]
    rfl

section Ind

variable (Q S) (h₁ : PermClosed S₁) (h₂ : PermClosed S₂)
variable (W : Type*) [AddCommGroup W] [Module k W] [Module (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W]
variable [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W]

/-- An element of the pair of smaller algebras as an element of the larger one. -/
noncomputable def pairVal : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂ →ₗ[k] KLRAlgebra Q S :=
  Corner.val _ ∘ₗ (pairHom (KLRAlgebra.relations Q S) h₁ h₂).toLinearMap

theorem pairVal_mul (a b : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) :
    pairVal Q S h₁ h₂ (a * b) = pairVal Q S h₁ h₂ a * pairVal Q S h₁ h₂ b := by
  simp only [pairVal, LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul (pairHom _ h₁ h₂),
    Corner.val_mul]

theorem pairVal_one : pairVal Q S h₁ h₂ (1 : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) =
    ∑ w ∈ concat S₁ S₂, KLRAlgebra.e Q S w := by
  simp only [pairVal, LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_one, Corner.val_one]

/-- The relations of the induced module. -/
noncomputable def indRel : Submodule (KLRAlgebra Q S) (KLRAlgebra Q S ⊗[k] W) :=
  Submodule.span _ {x | ∃ (r : KLRAlgebra Q S) (c : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) (w : W),
    x = (r * pairVal Q S h₁ h₂ c) ⊗ₜ w - r ⊗ₜ (c • w)}

/-- **The induced module.** -/
abbrev Ind : Type _ := (KLRAlgebra Q S ⊗[k] W) ⧸ indRel Q S h₁ h₂ W

variable {W}

/-- The class of `r ⊗ w`. -/
noncomputable def indMk (r : KLRAlgebra Q S) (w : W) : Ind Q S h₁ h₂ W :=
  Submodule.Quotient.mk (r ⊗ₜ w)

omit [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W] in
theorem indMk_mul (r : KLRAlgebra Q S) (c : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) (w : W) :
    indMk Q S h₁ h₂ (r * pairVal Q S h₁ h₂ c) w = indMk Q S h₁ h₂ r (c • w) :=
  (Submodule.Quotient.eq _).2 (Submodule.subset_span ⟨r, c, w, rfl⟩)

omit [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W] in
theorem smul_indMk (s r : KLRAlgebra Q S) (w : W) :
    s • indMk Q S h₁ h₂ r w = indMk Q S h₁ h₂ (s * r) w := rfl

/-- The class of `r ⊗ w` as a bilinear map. -/
noncomputable def indMkₗ : KLRAlgebra Q S →ₗ[k] W →ₗ[k] Ind Q S h₁ h₂ W :=
  (TensorProduct.mk k _ _).compr₂ ((indRel Q S h₁ h₂ W).mkQ.restrictScalars k)

omit [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W] in
theorem indMkₗ_apply (r : KLRAlgebra Q S) (w : W) :
    indMkₗ Q S h₁ h₂ r w = indMk Q S h₁ h₂ r w := rfl

variable (ρ₀ : Shuffles m n → List ℕ)

/-- `(x_d) ↦ ∑ d, ψ_{ρ d} ⊗ x_d`. -/
noncomputable def indMap : (Shuffles m n → W) →ₗ[k] Ind Q S h₁ h₂ W :=
  ∑ d, (indMkₗ Q S h₁ h₂ ((ρ₀ d).map (KLRAlgebra.ψ Q S)).prod) ∘ₗ LinearMap.proj d

omit [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W] in
theorem indMap_apply (x : Shuffles m n → W) : indMap Q S h₁ h₂ ρ₀ x =
    ∑ d, indMk Q S h₁ h₂ ((ρ₀ d).map (KLRAlgebra.ψ Q S)).prod (x d) := by
  simp [indMap, indMkₗ_apply]

end Ind

section Equiv

variable (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j))
variable (h₁ : PermClosed S₁) (h₂ : PermClosed S₂) (hS : PermClosed S)
variable (hcat : concat S₁ S₂ ⊆ S)
variable {ρ₀ : Shuffles m n → List ℕ} (hρ₀ : ∀ d, IsRed (m + n) (ρ₀ d))
variable (hw₀ : ∀ d, wordPerm (m + n) (ρ₀ d) = d.1)

/-- The coordinates of `r * ε` in the basis `ψ_{ρ d}` over the pair of smaller algebras. -/
noncomputable def coords :
    KLRAlgebra Q S →ₗ[k] (Shuffles m n → KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) :=
  (LinearEquiv.ofInjective _
    (shuffleMap_injective hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀)).symm.toLinearMap ∘ₗ
  (LinearMap.mulRight k (∑ w ∈ concat S₁ S₂, KLRAlgebra.e Q S w)).codRestrict _ fun x =>
    exists_shuffleMap hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ (by
      rw [LinearMap.mulRight_apply, mul_assoc, idem_of_sum (KLRAlgebra.relations Q S)])

theorem shuffleMap_coords (r : KLRAlgebra Q S) :
    shuffleMap (KLRAlgebra.relations Q S) h₁ h₂ ρ₀ (coords hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ r) =
      r * ∑ w ∈ concat S₁ S₂, KLRAlgebra.e Q S w :=
  congrArg Subtype.val ((LinearEquiv.ofInjective _
    (shuffleMap_injective hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀)).apply_symm_apply _)

theorem coords_mul (r : KLRAlgebra Q S) (c : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) :
    coords hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ (r * pairVal Q S h₁ h₂ c) =
      fun d => coords hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ r d * c := by
  refine shuffleMap_injective hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ ?_
  rw [shuffleMap_coords, shuffleMap_mul, shuffleMap_coords, mul_assoc, mul_assoc]
  congr 1
  change pairVal Q S h₁ h₂ c * _ = _ * pairVal Q S h₁ h₂ c
  rw [← pairVal_one Q S h₁ h₂, ← pairVal_mul, ← pairVal_mul, one_mul, mul_one]

theorem coords_word (d : Shuffles m n) :
    coords hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ ((ρ₀ d).map (KLRAlgebra.ψ Q S)).prod = Pi.single d 1 := by
  refine shuffleMap_injective hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ ?_
  rw [shuffleMap_coords, shuffleMap_single, map_one, Corner.val_one]

variable {W : Type*} [AddCommGroup W] [Module k W]
variable [Module (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W]
variable [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W]

/-- `r ⊗ w ↦ (r_d w)_d`, with `r_d` the coordinates of `r`. -/
noncomputable def indBack₀ : KLRAlgebra Q S ⊗[k] W →ₗ[k] (Shuffles m n → W) :=
  TensorProduct.lift (LinearMap.mk₂ k
    (fun r w d => coords hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ r d • w)
    (fun r r' w => by
      funext d
      exact (congrArg (· • w) (congrFun (map_add (coords _ _ _ _ _ _ _ _) r r') d)).trans
        (add_smul _ _ _))
    (fun c r w => by
      funext d
      exact (congrArg (· • w) (congrFun (map_smul (coords _ _ _ _ _ _ _ _) c r) d)).trans
        (smul_assoc c (coords hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ r d) w))
    (fun r w w' => by funext d; exact smul_add _ _ _)
    (fun c r w => by funext d; exact smul_algebra_smul_comm _ _ _))

theorem indBack₀_tmul (r : KLRAlgebra Q S) (w : W) :
    indBack₀ hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ (r ⊗ₜ w) =
      fun d => coords hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ r d • w := rfl

theorem indBack₀_rel {x : KLRAlgebra Q S ⊗[k] W} (hx : x ∈ indRel Q S h₁ h₂ W) :
    indBack₀ hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ x = 0 := by
  have key : ∀ s : KLRAlgebra Q S, indBack₀ hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ (s • x) = 0 := by
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨r, c, w, rfl⟩ := hx
      intro s
      rw [smul_sub, TensorProduct.smul_tmul', TensorProduct.smul_tmul', smul_eq_mul, smul_eq_mul,
        ← mul_assoc, map_sub, indBack₀_tmul, indBack₀_tmul, coords_mul, sub_eq_zero]
      funext d
      exact mul_smul _ _ _
    | zero => intro s; rw [smul_zero, map_zero]
    | add a b _ _ ha hb => intro s; rw [smul_add, map_add, ha, hb, add_zero]
    | smul c a _ ha => intro s; rw [smul_smul]; exact ha _
  simpa using key 1

/-- The coordinates of an element of the induced module. -/
noncomputable def indBack : Ind Q S h₁ h₂ W →ₗ[k] (Shuffles m n → W) :=
  ((indRel Q S h₁ h₂ W).restrictScalars k).liftQ (indBack₀ hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀)
    fun _ hx => indBack₀_rel hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ hx

theorem indBack_indMk (r : KLRAlgebra Q S) (w : W) :
    indBack hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ (indMk Q S h₁ h₂ r w) =
      fun d => coords hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ r d • w := rfl

theorem indBack_indMap (x : Shuffles m n → W) :
    indBack hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ (indMap Q S h₁ h₂ ρ₀ x) = x := by
  rw [indMap_apply, map_sum]
  funext d
  rw [Finset.sum_apply, Finset.sum_eq_single d]
  · rw [indBack_indMk, coords_word]
    simp only [Pi.single_eq_same, one_smul]
  · intro d' _ hd
    rw [indBack_indMk, coords_word]
    simp only [Pi.single_eq_of_ne (Ne.symm hd)]
    exact zero_smul (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) (x d')
  · intro hd; exact absurd (Finset.mem_univ _) hd

theorem indMap_indBack (z : Ind Q S h₁ h₂ W) :
    indMap Q S h₁ h₂ ρ₀ (indBack hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ z) = z := by
  obtain ⟨t, rfl⟩ := Submodule.Quotient.mk_surjective _ z
  induction t with
  | zero => rw [Submodule.Quotient.mk_zero, map_zero, map_zero]
  | add a b ha hb => rw [Submodule.Quotient.mk_add, map_add, map_add, ha, hb]
  | tmul r w =>
    change indMap Q S h₁ h₂ ρ₀ (indBack hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ (indMk Q S h₁ h₂ r w)) =
      indMk Q S h₁ h₂ r w
    rw [indBack_indMk, indMap_apply]
    simp only [← indMk_mul]
    have h3 := shuffleMap_coords hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ r
    rw [shuffleMap_apply] at h3
    have h4 := congrArg (fun x => indMkₗ Q S h₁ h₂ x w) h3
    simp only [map_sum, LinearMap.sum_apply, indMkₗ_apply] at h4
    refine h4.trans ?_
    rw [← pairVal_one Q S h₁ h₂, indMk_mul, one_smul]

/-- **The induced module is a sum of copies of `W`**, one for each shuffle. -/
noncomputable def indEquiv : (Shuffles m n → W) ≃ₗ[k] Ind Q S h₁ h₂ W :=
  LinearEquiv.ofLinear (indMap Q S h₁ h₂ ρ₀) (indBack hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀)
    (LinearMap.ext (indMap_indBack hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀))
    (LinearMap.ext (indBack_indMap hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀))

theorem indEquiv_apply (x : Shuffles m n → W) :
    indEquiv hQ0 hQ h₁ h₂ hS hcat hρ₀ hw₀ x = indMap Q S h₁ h₂ ρ₀ x := rfl

/-- The idempotent of the pair of smaller algebras for the two halves of a word. It is `0` if the
word is not a concatenation of words of `S₁` and `S₂`. -/
noncomputable def splitE (Q : I → I → (ℕ × ℕ →₀ k)) (S₁ : Finset (Fin m → I))
    (S₂ : Finset (Fin n → I)) (w : Fin (m + n) → I) : KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂ :=
  KLRAlgebra.e Q S₁ (win 0 m (by omega) w) ⊗ₜ KLRAlgebra.e Q S₂ (win m n le_rfl w)

theorem pairVal_splitE (w : Fin (m + n) → I) : pairVal Q S h₁ h₂ (splitE Q S₁ S₂ w) =
    KLRAlgebra.e Q S w * ∑ w ∈ concat S₁ S₂, KLRAlgebra.e Q S w := by
  have h3 := sum_e_mul_sum_e (KLRAlgebra.relations Q S) {w} (concat S₁ S₂)
  rw [Finset.sum_singleton] at h3
  rw [h3]
  simp only [Finset.mem_singleton]
  rw [Finset.sum_filter, Finset.sum_ite_eq']
  split_ifs with hw
  · obtain ⟨hu, hv⟩ := mem_concat_iff.1 hw
    change Corner.val _ (pairHom _ h₁ h₂ _) = _
    rw [splitE, pairHom_tmul, val_e_e _ h₁ h₂ hu hv, append_win]
  · rw [mem_concat_iff, not_and_or] at hw
    rw [splitE]
    rcases hw with hw | hw
    · rw [(KLRAlgebra.relations Q S₁).e_eq_zero _ hw, TensorProduct.zero_tmul, map_zero]
    · rw [(KLRAlgebra.relations Q S₂).e_eq_zero _ hw, TensorProduct.tmul_zero, map_zero]

omit [IsScalarTower k (KLRAlgebra Q S₁ ⊗[k] KLRAlgebra Q S₂) W] in
include hρ₀ hw₀ in
/-- **The idempotents on the induced module**: `e w` acts on the copy of the shuffle `d` by
`e u ⊗ e v`, where `u v` is the word `w ∘ d`. -/
theorem e_smul_indMap (w : Fin (m + n) → I) (x : Shuffles m n → W) :
    KLRAlgebra.e Q S w • indMap Q S h₁ h₂ ρ₀ x =
      indMap Q S h₁ h₂ ρ₀ fun d => splitE Q S₁ S₂ (w ∘ d.1) • x d := by
  rw [indMap_apply, indMap_apply, Finset.smul_sum]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [smul_indMk, e_mul_word (KLRAlgebra.relations Q S) (hρ₀ d).1, hw₀]
  have h3 : ∀ r : KLRAlgebra Q S, indMk Q S h₁ h₂ r (x d) =
      indMk Q S h₁ h₂ (r * ∑ w ∈ concat S₁ S₂, KLRAlgebra.e Q S w) (x d) := fun r => by
    rw [← pairVal_one Q S h₁ h₂, indMk_mul, one_smul]
  rw [h3, mul_assoc, ← pairVal_splitE h₁ h₂, indMk_mul]

end Equiv

end MathlibExt.KLR
