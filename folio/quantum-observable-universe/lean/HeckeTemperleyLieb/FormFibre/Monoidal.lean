/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.FormFibre.Functor
import HeckeTemperleyLieb.TLRectFibreMonoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The functor of a bilinear form is monoidal

The weight of a juxtaposition of two diagrams is the product of the two weights (`rho_tensD`). So the functor of a form is a monoidal
functor from the Temperley–Lieb category to the modules (`formFunctor`, instance `Monoidal`): the functions on words with `a + b`
letters are the tensor product of the functions on words with `a` and with `b` letters (`wordTensor`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.HeckeTemperleyLieb.FormFibre

open CategoryTheory MonoidalCategory RTL RTL.Assoc TLRect TensorProduct
open TLRectFibre (ofCoeff coeff ofCoeff_apply coeff_ofCoeff ext_coeff coeff_comp coeff_smul coeff_id coeff_sum coeff_add apply_eq_sum
  prod_range_tsh)

universe u

section Words

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- The first `a` letters of a word on `a + b` letters. -/
def wl {a b : ℕ} (x : Fin (a + b) → ι) : Fin a → ι := fun i => x (Fin.castAdd b i)

/-- The last `b` letters of a word on `a + b` letters. -/
def wr {a b : ℕ} (x : Fin (a + b) → ι) : Fin b → ι := fun j => x (Fin.natAdd a j)

@[simp] theorem wl_append {a b : ℕ} (u : Fin a → ι) (v : Fin b → ι) :
    wl (Fin.append u v) = u := funext fun i => Fin.append_left u v i

@[simp] theorem wr_append {a b : ℕ} (u : Fin a → ι) (v : Fin b → ι) :
    wr (Fin.append u v) = v := funext fun j => Fin.append_right u v j

@[simp] theorem append_wl_wr {a b : ℕ} (x : Fin (a + b) → ι) : Fin.append (wl x) (wr x) = x :=
  Fin.append_castAdd_natAdd

theorem word_ext {a b : ℕ} {x y : Fin (a + b) → ι} : x = y ↔ wl x = wl y ∧ wr x = wr y := by
  constructor
  · rintro rfl; exact ⟨rfl, rfl⟩
  · rintro ⟨h1, h2⟩; rw [← append_wl_wr x, ← append_wl_wr y, h1, h2]

/-- A sum over words on `a + b` letters is a double sum over the two halves. -/
theorem sum_words {M : Type*} [AddCommMonoid M] {a b : ℕ} (g : (Fin (a + b) → ι) → M) :
    ∑ x, g x = ∑ u, ∑ v, g (Fin.append u v) := by
  rw [← (Fin.appendEquiv a b).sum_comp, Fintype.sum_prod_type]
  rfl

end Words

section Tensor

variable {K : Type u} [CommRing K] {ι : Type} [Fintype ι] [DecidableEq ι]

variable {n m k n' m' k' : ℕ}

/-- **`F ⊗ G` on words**: `F` acts on the first letters and `G` on the last ones,
`coeff (F ⊗ G) (x, y) = coeff F (x₁, y₁) · coeff G (x₂, y₂)` with `x = x₁x₂`, `y = y₁y₂`.
This is the tensor product of linear maps under `(K²)^{⊗(n+n')} = (K²)^{⊗n} ⊗ (K²)^{⊗n'}`,
written on the word basis so that no `TensorProduct` of modules is needed. -/
noncomputable def tensLin {n m n' m' : ℕ}
    (F : ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K))
    (G : ((Fin n' → ι) → K) →ₗ[K] ((Fin m' → ι) → K)) :
    ((Fin (n + n') → ι) → K) →ₗ[K] ((Fin (m + m') → ι) → K) :=
  ofCoeff fun x y => coeff F (wl x) (wl y) * coeff G (wr x) (wr y)


theorem coeff_tensLin (F : ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K))
    (G : ((Fin n' → ι) → K) →ₗ[K] ((Fin m' → ι) → K)) (x : Fin (m + m') → ι)
    (y : Fin (n + n') → ι) :
    coeff (tensLin F G) x y = coeff F (wl x) (wl y) * coeff G (wr x) (wr y) :=
  coeff_ofCoeff _ x y

/-- The functions on words of `a + b` letters are the tensor product of the functions on words of `a` and of `b` letters. -/
noncomputable def wordTensor (K : Type u) [CommRing K] (ι : Type) [Fintype ι] [DecidableEq ι] (a b : ℕ) :
    ((Fin a → ι) → K) ⊗[K] ((Fin b → ι) → K) ≃ₗ[K] ((Fin (a + b) → ι) → K) :=
  ((Pi.basisFun K (Fin a → ι)).tensorProduct (Pi.basisFun K (Fin b → ι))).equivFun ≪≫ₗ
    LinearEquiv.funCongrLeft K K (Fin.appendEquiv a b).symm

theorem wordTensor_tmul {a b : ℕ} (v : (Fin a → ι) → K) (w : (Fin b → ι) → K) (x : Fin (a + b) → ι) :
    wordTensor K ι a b (v ⊗ₜ w) x = v (wl x) * w (wr x) := by
  have h : (Fin.appendEquiv a b).symm x = (wl x, wr x) :=
    (Equiv.symm_apply_eq _).2 (append_wl_wr x).symm
  simp [wordTensor, LinearEquiv.funCongrLeft_apply, LinearMap.funLeft_apply, h, mul_comm]

/-- The tensor product of two maps on words is their tensor product. -/
theorem tensLin_wordTensor (F : ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K))
    (G : ((Fin n' → ι) → K) →ₗ[K] ((Fin m' → ι) → K)) (v : (Fin n → ι) → K) (w : (Fin n' → ι) → K) :
    tensLin F G (wordTensor K ι n n' (v ⊗ₜ w)) = wordTensor K ι m m' (F v ⊗ₜ G w) := by
  funext x
  rw [wordTensor_tmul, tensLin, ofCoeff_apply, sum_words, apply_eq_sum F, apply_eq_sum G, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun y' _ => ?_
  rw [wordTensor_tmul, wl_append, wr_append]
  ring


/-- The functions on the empty word are the scalars. -/
noncomputable def wordUnit (K : Type u) [CommRing K] (ι : Type) : K ≃ₗ[K] ((Fin 0 → ι) → K) := (LinearEquiv.funUnique (Fin 0 → ι) K K).symm

theorem wordUnit_apply (r : K) (x : Fin 0 → ι) : wordUnit K ι r x = r := rfl



/-- Reading words on `b` letters as words on `a = b` letters: the identity of `(K²)^{⊗a}` seen
from a different strand count. Associators and unitors of `TPComod` are these maps. -/
noncomputable def reidx {a b : ℕ} (e : a = b) :
    ((Fin a → ι) → K) →ₗ[K] ((Fin b → ι) → K) :=
  LinearMap.funLeft K K (fun x : Fin b → ι => x ∘ Fin.cast e)

theorem reidx_rfl (a : ℕ) : reidx (K := K) (ι := ι) (rfl : a = a) = LinearMap.id := by
  ext v x
  simp [reidx, LinearMap.funLeft_apply]



end Tensor

section RhoTens

variable {K : Type u} [CommRing K] {ι : Type} [Fintype ι] [DecidableEq ι] [Inhabited ι] (E X : ι → ι → K)
theorem wordAt_wl {a b : ℕ} (x : Fin (a + b) → ι) {k : ℕ} (hk : k < a) :
    wordAt x k = wordAt (wl x) k := by
  unfold wordAt wl
  rw [dif_pos (by omega), dif_pos hk]
  rfl

theorem wordAt_wr {a b : ℕ} (x : Fin (a + b) → ι) (k : ℕ) :
    wordAt x (a + k) = wordAt (wr x) k := by
  unfold wordAt wr
  by_cases hk : k < b
  · rw [dif_pos (by omega), dif_pos hk]; rfl
  · rw [dif_neg (by omega), dif_neg hk]

variable {n m n' m' : ℕ}

/-- The labels of the left factor of `d ⊗ d'` are read from the first letters of the words. -/
theorem lab_tsh (x : Fin (m + m') → ι) (y : Fin (n + n') → ι) {r : ℕ} (hr : r < n + m) :
    lab x y (tsh n (n' + m') r) = lab (wl x) (wl y) r := by
  unfold lab tsh
  by_cases h : r < n
  · simp only [h, if_true, show r < n + n' by omega]
    exact wordAt_wl y h
  · simp only [h, if_false, show ¬ r + (n' + m') < n + n' by omega]
    rw [show n + n' + (m + m') - 1 - (r + (n' + m')) = n + m - 1 - r by omega]
    exact wordAt_wl x (by omega)

/-- The labels of the right factor of `d ⊗ d'` are read from the last letters of the words. -/
theorem lab_blk (x : Fin (m + m') → ι) (y : Fin (n + n') → ι) {r : ℕ} (hr : r < n' + m') :
    lab x y (n + r) = lab (wr x) (wr y) r := by
  unfold lab
  by_cases h : r < n'
  · simp only [h, if_true, show n + r < n + n' by omega]
    exact wordAt_wr y r
  · simp only [h, if_false, show ¬ n + r < n + n' by omega]
    rw [show n + n' + (m + m') - 1 - (n + r) = m + (n' + m' - 1 - r) by omega]
    exact wordAt_wr x _


/-- **ρ of a juxtaposition is the tensor product of the ρ's**, on words: the weight of
`d ⊗ d'` at `(x, y)` is the weight of `d` on the first letters times the weight of `d'` on the
last letters. The arcs of `d ⊗ d'` are the arcs of `d` (positions moved by `tsh`) and those of
`d'` (positions in the block), and the labels of each come from the matching halves of the
words (`lab_tsh`, `lab_blk`). -/
theorem rho_tensD (d : TLDiagram n m) (d' : TLDiagram n' m') (x : Fin (m + m') → ι)
    (y : Fin (n + n') → ι) :
    wt E X (tensD d d') x y = wt E X d (wl x) (wl y) * wt E X d' (wr x) (wr y) := by
  rw [rho_eq_Wt, rho_eq_Wt, rho_eq_Wt,
    Wt_congr E X (π' := tensPi n (n' + m') (partner d.w) (partner d'.w))
      (fun p hp => partner_tensD d d' hp)]
  unfold Wt
  rw [show n + n' + (m + m') = (n + m) + (n' + m') by omega,
    prod_range_tsh n (n + m) (n' + m') (by omega)]
  congr 1
  · refine Finset.prod_congr rfl fun r hr => ?_
    have hr' := Finset.mem_range.mp hr
    obtain ⟨-, -, hlt⟩ := pinv d (p := r) hr'
    rw [tensPi_tsh]
    simp only [tsh_lt_tsh]
    split_ifs with hrr
    · unfold arcW
      rw [lab_tsh x y hr', lab_tsh x y hlt]
      have e1 : tsh n (n' + m') (partner d.w r) < n + n' ↔ partner d.w r < n := by
        unfold tsh; split_ifs <;> omega
      have e2 : n + n' ≤ tsh n (n' + m') r ↔ n ≤ r := by unfold tsh; split_ifs <;> omega
      simp only [e1, e2]
    · rfl
  · refine Finset.prod_congr rfl fun r hr => ?_
    have hr' := Finset.mem_range.mp hr
    obtain ⟨-, -, hlt⟩ := pinv d' (p := r) hr'
    rw [tensPi_blk n (n' + m') _ _ hr']
    simp only [Nat.add_lt_add_iff_left]
    split_ifs with hrr
    · unfold arcW
      rw [lab_blk x y hr', lab_blk x y hlt]
      simp only [Nat.add_lt_add_iff_left, Nat.add_le_add_iff_left]
    · rfl

theorem rhoL_tensD (d : TLDiagram n m) (d' : TLDiagram n' m') :
    rhoL E X (tensD d d') = tensLin (rhoL E X d) (rhoL E X d') :=
  ext_coeff fun x y => by rw [coeff_rhoL, coeff_tensLin, coeff_rhoL, coeff_rhoL, rho_tensD]

/-- **`ρ` is monoidal on morphisms**: `ρ(f ⊗ g) = ρ(f) ⊗ ρ(g)`, by bilinearity from
`rhoL_tensD`. This generalises `rhoM_addStrand` (`g` the identity of one strand). -/
theorem rhoM_tensL {δ : K} (f : obj δ n ⟶ obj δ m) (g : obj δ n' ⟶ obj δ m') :
    rhoM E X (tensL δ f g) = tensLin (rhoM E X f) (rhoM E X g) := by
  rw [tensL_apply, rhoM_sum]
  simp only [rhoM_smul, rhoM_sum, rhoM_dg, rhoL_tensD]
  refine ext_coeff fun x y => ?_
  simp only [coeff_sum, coeff_smul, coeff_tensLin, coeff_rhoL, Finset.mul_sum]
  erw [coeff_rhoM, coeff_rhoM]
  rw [Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun d' _ => ?_
  ring

end RhoTens



section Monoidal

variable {K : Type u} [CommRing K] {ι : Type} [Fintype ι] [DecidableEq ι] [Inhabited ι] {E X : ι → ι → K} {δ : K}
  (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0)
  (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) (hδ : ∑ a, ∑ b, X a b * E a b = δ)

theorem rhoM_eqToHom {a b : ℕ} (e : a = b) : rhoM E X (eqToHom (congrArg (obj δ) e)) = reidx e := by
  subst e
  rw [eqToHom_refl, rhoM_id, reidx_rfl]

/-- The tensor structure of the functor. -/
noncomputable def formCore : (formFunctor h1 h2 hδ).CoreMonoidal where
  εIso := (wordUnit K ι).toModuleIso
  μIso S T := (wordTensor K ι S.n T.n).toModuleIso
  μIso_hom_natural_left {S S'} f T := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext' fun v w => ?_
    have h : rhoM E X (f ▷ T) = tensLin (rhoM E X f) LinearMap.id := by
      rw [← tensorHom_id, ← rhoM_id E X (δ := δ) T.n]; exact rhoM_tensL E X f (𝟙 T)
    change wordTensor K ι S'.n T.n (rhoM E X f v ⊗ₜ w) = rhoM E X (f ▷ T) (wordTensor K ι S.n T.n (v ⊗ₜ w))
    rw [h]; exact (tensLin_wordTensor (rhoM E X f) LinearMap.id v w).symm
  μIso_hom_natural_right {S S'} T f := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext' fun v w => ?_
    have h : rhoM E X (T ◁ f) = tensLin LinearMap.id (rhoM E X f) := by
      rw [← id_tensorHom, ← rhoM_id E X (δ := δ) T.n]; exact rhoM_tensL E X (𝟙 T) f
    change wordTensor K ι T.n S'.n (v ⊗ₜ rhoM E X f w) = rhoM E X (T ◁ f) (wordTensor K ι T.n S.n (v ⊗ₜ w))
    rw [h]; exact (tensLin_wordTensor LinearMap.id (rhoM E X f) v w).symm
  associativity S T U := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext_threefold fun u v w => ?_
    have h : rhoM E X (α_ S T U).hom = reidx (Nat.add_assoc S.n T.n U.n) :=
      rhoM_eqToHom (E := E) (X := X) (δ := δ) (Nat.add_assoc S.n T.n U.n)
    change rhoM E X (α_ S T U).hom (wordTensor K ι (S.n + T.n) U.n (wordTensor K ι S.n T.n (u ⊗ₜ v) ⊗ₜ w)) =
      wordTensor K ι S.n (T.n + U.n) (u ⊗ₜ wordTensor K ι T.n U.n (v ⊗ₜ w))
    rw [h]
    funext x
    change wordTensor K ι (S.n + T.n) U.n (wordTensor K ι S.n T.n (u ⊗ₜ v) ⊗ₜ w) (x ∘ Fin.cast _) = _
    rw [wordTensor_tmul, wordTensor_tmul, wordTensor_tmul, wordTensor_tmul, mul_assoc]
    congr 2
    congr 1; funext i; simp only [wr, Function.comp]; congr 1; ext; simp; omega
  left_unitality S := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext' fun r v => ?_
    have h : rhoM E X (λ_ S).hom = reidx (Nat.zero_add S.n) := rhoM_eqToHom (E := E) (X := X) (δ := δ) (Nat.zero_add S.n)
    change r • v = rhoM E X (λ_ S).hom (wordTensor K ι 0 S.n (wordUnit K ι r ⊗ₜ v))
    rw [h]
    funext x
    change r * v x = wordTensor K ι 0 S.n (wordUnit K ι r ⊗ₜ v) (x ∘ Fin.cast _)
    rw [wordTensor_tmul, wordUnit_apply]
    congr 2
    funext i; simp only [wr, Function.comp]; congr 1; ext; simp
  right_unitality S := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext' fun v r => ?_
    have h : rhoM E X (ρ_ S).hom = reidx (Nat.add_zero S.n) := rhoM_eqToHom (E := E) (X := X) (δ := δ) (Nat.add_zero S.n)
    change r • v = rhoM E X (ρ_ S).hom (wordTensor K ι S.n 0 (v ⊗ₜ wordUnit K ι r))
    rw [h]
    funext x
    change r * v x = wordTensor K ι S.n 0 (v ⊗ₜ wordUnit K ι r) (x ∘ Fin.cast _)
    rw [wordTensor_tmul, wordUnit_apply, mul_comm]
    rfl

noncomputable instance : (formFunctor h1 h2 hδ).Monoidal := (formCore h1 h2 hδ).toMonoidal

end Monoidal

end QOU.HeckeTemperleyLieb.FormFibre
