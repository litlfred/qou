import MathlibExt.HochschildChainComplexAndHKR
import MathlibExt.HochschildSeparableVanishing

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Hochschild homology of a separable algebra vanishes in positive degree

For a commutative ring `R` and an `R`-algebra `A` with a separability element
`e = ∑ᵢ aᵢ ⊗ bᵢ` (`IsSeparabilityFamily`: `∑ᵢ aᵢ bᵢ = 1` and `x e = e x`), the Hochschild
homology `HH_{n+1}(A, A)` vanishes for every `n` (Weibel, *An Introduction to Homological
Algebra*, §9.1–§9.2; Loday, *Cyclic Homology*, §1.1).

The proof is the contracting homotopy dual to the one of `HochschildSeparableVanishing`:
`s(m ⊗ x₁ ⊗ ⋯ ⊗ xₖ) = ∑ᵢ m aᵢ ⊗ bᵢ ⊗ x₁ ⊗ ⋯ ⊗ xₖ`. Its first face gives back the chain
because `∑ᵢ aᵢ bᵢ = 1`; its second face equals `s` after the first face because `e` commutes
with every element; every later face commutes with `s`. So `b s + s b = id` on
`C_{n+1}(A, A)` (`hochschildDiff_sepHom_add`), every positive-degree cycle is a boundary, and
`HH_{n+1}(A, A) = 0` (`hh_succ_subsingleton`). Everything is over a commutative ring: no field,
no division.

Main results:

* `sepHom` — the homotopy `C_n(A, A) → C_{n+1}(A, A)`.
* `hochschildDiff_sepHom_add` — `b ∘ s + s ∘ b = id` on `C_{n+1}`.
* `hochschildCycles_succ_le_boundaries` — `Z_{n+1} ≤ B_{n+1}`.
* `hh_succ_subsingleton` — `HH_{n+1}(A, A) = 0`.
* `isSeparabilityFamily_mapAlgEquiv` — separability transports along an algebra isomorphism.
* `matrix_exists_separabilityFamily`, `pi_exists_separabilityFamily` — full matrix algebras and
  finite products of separable algebras are separable.
-/

set_option autoImplicit false

namespace MathlibExt.HochschildSeparableHomology

open scoped BigOperators TensorProduct
open MathlibExt.HochschildChainComplexAndHKR MathlibExt.HochschildSeparableVanishing

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-! ## The tuple `(f₀ x, y, f₁, …, fₙ)` -/

/-- `sepTuple x y f = (f₀ x, y, f₁, …, fₙ)`. -/
def sepTuple (x y : A) {n : ℕ} (f : Fin (n + 1) → A) (j : Fin (n + 2)) : A :=
  if j.val = 0 then f 0 * x
  else if j.val = 1 then y
  else f ⟨j.val - 1, by omega⟩

theorem sepTuple_update_zero (x y : A) {n : ℕ} [DecidableEq (Fin (n + 1))]
    [DecidableEq (Fin (n + 2))] (f : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : m.val = 0) (z : A) :
    sepTuple x y (Function.update f m z) = Function.update (sepTuple x y f) 0 (z * x) := by
  have hm0 : m = 0 := Fin.ext hm
  subst hm0
  funext j
  simp only [sepTuple, Function.update_apply, Fin.ext_iff, Fin.val_zero]
  split_ifs <;> first | rfl | omega

theorem sepTuple_update_pos (x y : A) {n : ℕ} [DecidableEq (Fin (n + 1))]
    [DecidableEq (Fin (n + 2))] (f : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : 0 < m.val) (z : A) :
    sepTuple x y (Function.update f m z)
      = Function.update (sepTuple x y f) ⟨m.val + 1, by omega⟩ z := by
  funext j
  simp only [sepTuple, Function.update_apply, Fin.ext_iff, Fin.val_zero]
  split_ifs <;> first | rfl | omega

/-- `f ↦ (f₀ x, y, f₁, …, fₙ)` is multilinear. -/
def sepMultilinear (x y : A) (n : ℕ) :
    MultilinearMap R (fun _ : Fin (n + 1) => A) (HochschildChain R A (n + 1)) where
  toFun f := PiTensorProduct.tprod R (sepTuple x y f)
  map_update_add' f m u v := by
    by_cases hm : m.val = 0
    · rw [sepTuple_update_zero x y f m hm, sepTuple_update_zero x y f m hm,
        sepTuple_update_zero x y f m hm, add_mul, (PiTensorProduct.tprod R).map_update_add]
    · have hm' : 0 < m.val := Nat.pos_of_ne_zero hm
      rw [sepTuple_update_pos x y f m hm', sepTuple_update_pos x y f m hm',
        sepTuple_update_pos x y f m hm', (PiTensorProduct.tprod R).map_update_add]
  map_update_smul' f m c u := by
    by_cases hm : m.val = 0
    · rw [sepTuple_update_zero x y f m hm, sepTuple_update_zero x y f m hm, smul_mul_assoc,
        (PiTensorProduct.tprod R).map_update_smul]
    · have hm' : 0 < m.val := Nat.pos_of_ne_zero hm
      rw [sepTuple_update_pos x y f m hm', sepTuple_update_pos x y f m hm',
        (PiTensorProduct.tprod R).map_update_smul]

variable {ι : Type*} [Fintype ι]

/-- The contracting homotopy `s(m ⊗ x) = ∑ᵢ m aᵢ ⊗ bᵢ ⊗ x`, `C_n(A, A) → C_{n+1}(A, A)`. -/
noncomputable def sepHom (a b : ι → A) (n : ℕ) :
    HochschildChain R A n →ₗ[R] HochschildChain R A (n + 1) :=
  ∑ i, PiTensorProduct.lift (sepMultilinear (R := R) (a i) (b i) n)

theorem sepHom_tprod (a b : ι → A) {n : ℕ} (f : Fin (n + 1) → A) :
    sepHom (R := R) a b n (PiTensorProduct.tprod R f)
      = ∑ i, PiTensorProduct.tprod R (sepTuple (a i) (b i) f) := by
  simp only [sepHom, LinearMap.sum_apply, Finset.sum_apply, PiTensorProduct.lift.tprod]
  rfl

/-! ## The faces of `sepTuple` -/

/-- Close the index goals `f ⟨a, _⟩ = f ⟨b, _⟩` left by `split_ifs`. -/
macro "fin_idx" : tactic => `(tactic| first
  | rfl
  | contradiction
  | omega
  | (apply congrArg _; ext; simp only at *; omega)
  | (congr 1 <;> (try congr 1) <;>
      (try exact Fin.ext (by first | omega | (simp only [Fin.val_mk, Fin.val_zero, Fin.val_one] at *; omega))); done)
  | (simp only [mul_assoc]; congr 1 <;> (try congr 1) <;>
      (try exact Fin.ext (by first | omega | (simp only [Fin.val_mk, Fin.val_zero, Fin.val_one] at *; omega))); done))

theorem faceTuple_of_le {n : ℕ} (i : Fin (n + 2)) (hi : i.val ≤ n) (f : Fin (n + 2) → A) :
    faceTuple n i f = adjFaceTuple n i hi f := dif_pos hi

theorem faceTuple_of_not_le {n : ℕ} (i : Fin (n + 2)) (hi : ¬ i.val ≤ n) (f : Fin (n + 2) → A) :
    faceTuple n i f = wrapFaceTuple n f := dif_neg hi

/-- `d₀ (f₀ x, y, f₁, …) = (f₀ x y, f₁, …)`. -/
theorem faceTuple_zero_sepTuple (x y : A) {n : ℕ} (f : Fin (n + 2) → A) :
    faceTuple (n + 1) 0 (sepTuple x y f) = Function.update f 0 (f 0 * x * y) := by
  funext k
  rw [faceTuple_of_le 0 (by simp)]
  simp only [adjFaceTuple, sepTuple, Function.update_apply, Fin.ext_iff, Fin.val_zero]
  split_ifs <;> fin_idx

/-- `d₁ (f₀ x, y, f₁, f₂, …) = (f₀ x, y f₁, f₂, …)`. -/
theorem faceTuple_one_sepTuple (x y : A) {n : ℕ} (f : Fin (n + 2) → A) :
    faceTuple (n + 1) 1 (sepTuple x y f)
      = Function.update (Function.update f 0 (f 0 * x)) 1 (y * f 1) := by
  funext k
  rw [faceTuple_of_le 1 (by simp)]
  simp only [adjFaceTuple, sepTuple, Function.update_apply, Fin.ext_iff, Fin.val_zero,
    Fin.val_one]
  split_ifs <;> fin_idx

/-- `s` after the first face: `(f₀ f₁ x, y, f₂, …)`. -/
theorem sepTuple_faceTuple_zero (x y : A) {n : ℕ} (f : Fin (n + 2) → A) :
    sepTuple x y (faceTuple n 0 f)
      = Function.update (Function.update f 0 (f 0 * (f 1 * x))) 1 y := by
  funext k
  rw [faceTuple_of_le 0 (by simp)]
  simp only [adjFaceTuple, sepTuple, Function.update_apply, Fin.ext_iff, Fin.val_zero,
    Fin.val_one]
  split_ifs <;> fin_idx

/-- Every inner face after the first commutes with `s`. -/
theorem faceTuple_succ_sepTuple_adj (x y : A) {n : ℕ} (f : Fin (n + 2) → A) (i : Fin (n + 2))
    (hi : 0 < i.val) (hin : i.val ≤ n) :
    faceTuple (n + 1) i.succ (sepTuple x y f) = sepTuple x y (faceTuple n i f) := by
  funext k
  rw [faceTuple_of_le i.succ (by simp only [Fin.val_succ]; omega), faceTuple_of_le i hin]
  simp only [adjFaceTuple, sepTuple, Fin.val_succ]
  split_ifs <;> fin_idx

/-- The wrap-around face commutes with `s`. -/
theorem faceTuple_last_sepTuple (x y : A) {n : ℕ} (f : Fin (n + 2) → A) :
    faceTuple (n + 1) (Fin.last (n + 2)) (sepTuple x y f)
      = sepTuple x y (faceTuple n (Fin.last (n + 1)) f) := by
  funext k
  rw [faceTuple_of_not_le _ (by simp), faceTuple_of_not_le _ (by simp)]
  simp only [wrapFaceTuple, sepTuple]
  split_ifs <;> fin_idx

theorem faceTuple_succ_sepTuple (x y : A) {n : ℕ} (f : Fin (n + 2) → A) (i : Fin (n + 2))
    (hi : 0 < i.val) :
    faceTuple (n + 1) i.succ (sepTuple x y f) = sepTuple x y (faceTuple n i f) := by
  by_cases hin : i.val ≤ n
  · exact faceTuple_succ_sepTuple_adj x y f i hi hin
  · have : i = Fin.last (n + 1) := Fin.ext (by simp only [Fin.val_last]; omega)
    subst this
    exact faceTuple_last_sepTuple x y f

/-! ## The homotopy identity -/

/-- An alternating sum identity: if `D₀ = x`, `D₁ = E₀` and `D_{k+2} = E_{k+1}`, then
`∑ (-1)ⁱ Dᵢ + ∑ (-1)ⁱ Eᵢ = x`. -/
theorem alt_sum_cancel {M : Type*} [AddCommGroup M] [Module R M] (n : ℕ)
    (D : Fin (n + 3) → M) (E : Fin (n + 2) → M) (x : M) (h0 : D 0 = x) (h1 : D 1 = E 0)
    (hs : ∀ k : Fin (n + 1), D k.succ.succ = E k.succ) :
    ∑ i : Fin (n + 3), ((-1 : R) ^ (i : ℕ)) • D i
      + ∑ i : Fin (n + 2), ((-1 : R) ^ (i : ℕ)) • E i = x := by
  have e1 : ∀ k : ℕ, (-1 : R) ^ (k + 1 + 1) = (-1) ^ k := fun k => by ring
  have e2 : ∀ k : ℕ, (-1 : R) ^ (k + 1) = -(-1) ^ k := fun k => by ring
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ, Fin.sum_univ_succ (f := fun i : Fin (n + 2) => _)]
  rw [← Fin.succ_zero_eq_one] at h1
  simp only [Fin.val_zero, Fin.val_succ, h0, h1, hs, e1, e2, pow_zero, zero_add,
    one_smul, neg_smul, Finset.sum_neg_distrib]
  abel

theorem hochschildDiff_tprod {n : ℕ} (g : Fin (n + 2) → A) :
    hochschildDiff R A n (PiTensorProduct.tprod R g)
      = ∑ i : Fin (n + 2), ((-1 : R) ^ (i : ℕ)) • PiTensorProduct.tprod R (faceTuple n i g) := by
  simp only [hochschildDiff, LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply,
    hochschildFace_tprod]

variable {a b : ι → A}

/-- The first face of `s` gives the chain back: `∑ᵢ (f₀ aᵢ bᵢ, f₁, …) = f`. -/
theorem sum_tprod_faceZero (h : IsSeparabilityFamily (R := R) a b) {n : ℕ}
    (f : Fin (n + 2) → A) :
    ∑ i, PiTensorProduct.tprod R (faceTuple (n + 1) 0 (sepTuple (a i) (b i) f))
      = PiTensorProduct.tprod R f := by
  simp only [faceTuple_zero_sepTuple]
  have hL : ∀ i, PiTensorProduct.tprod R (Function.update f 0 (f 0 * a i * b i))
      = ((PiTensorProduct.tprod R).toLinearMap f 0) (f 0 * a i * b i) := fun i => by
    rw [MultilinearMap.toLinearMap_apply]
  simp_rw [hL, ← map_sum, mul_assoc, ← Finset.mul_sum, h.sum_mul, mul_one,
    MultilinearMap.toLinearMap_apply, Function.update_eq_self]

/-- The bilinear map `(p, q) ↦ (f₀ p, q, f₂, …)`. -/
noncomputable def slotPair {n : ℕ} (f : Fin (n + 2) → A) :
    A →ₗ[R] A →ₗ[R] HochschildChain R A (n + 1) :=
  LinearMap.mk₂ R
    (fun p q => PiTensorProduct.tprod R (Function.update (Function.update f 0 (f 0 * p)) 1 q))
    (fun p p' q => by
      (try dsimp only)
      simp only [Function.update_comm (show (0 : Fin (n + 2)) ≠ 1 by simp), mul_add,
        (PiTensorProduct.tprod R).map_update_add])
    (fun c p q => by
      (try dsimp only)
      simp only [Function.update_comm (show (0 : Fin (n + 2)) ≠ 1 by simp), mul_smul_comm,
        (PiTensorProduct.tprod R).map_update_smul])
    (fun p q q' => by
      simp only [(PiTensorProduct.tprod R).map_update_add])
    (fun c p q => by
      simp only [(PiTensorProduct.tprod R).map_update_smul])

/-- The second face of `s` is `s` after the first face, summed over the separability family. -/
theorem sum_tprod_faceOne (h : IsSeparabilityFamily (R := R) a b) {n : ℕ}
    (f : Fin (n + 2) → A) :
    ∑ i, PiTensorProduct.tprod R (faceTuple (n + 1) 1 (sepTuple (a i) (b i) f))
      = ∑ i, PiTensorProduct.tprod R (sepTuple (a i) (b i) (faceTuple n 0 f)) := by
  simp only [faceTuple_one_sepTuple, sepTuple_faceTuple_zero]
  have := congrArg (TensorProduct.lift (slotPair (R := R) f)) (h.comm (f 1))
  simp only [map_sum, TensorProduct.lift.tmul, slotPair, LinearMap.mk₂_apply] at this
  exact this.symm

/-- **The contracting homotopy.** `b ∘ s + s ∘ b = id` on `C_{n+1}(A, A)`. -/
theorem hochschildDiff_sepHom_add (h : IsSeparabilityFamily (R := R) a b) (n : ℕ) :
    hochschildDiff R A (n + 1) ∘ₗ sepHom (R := R) a b (n + 1)
      + sepHom (R := R) a b n ∘ₗ hochschildDiff R A n = LinearMap.id := by
  apply PiTensorProduct.ext
  apply MultilinearMap.ext
  intro f
  simp only [LinearMap.compMultilinearMap_apply, LinearMap.add_apply, LinearMap.comp_apply,
    LinearMap.id_apply, sepHom_tprod, map_sum, hochschildDiff_tprod, map_smul]
  rw [Finset.sum_comm]
  simp only [← Finset.smul_sum]
  refine alt_sum_cancel (R := R) n _ _ _ (sum_tprod_faceZero h f) (sum_tprod_faceOne h f)
    (fun k => ?_)
  exact Finset.sum_congr rfl fun i _ =>
    congrArg _ (faceTuple_succ_sepTuple (a i) (b i) f k.succ (by simp))

/-- Every positive-degree Hochschild cycle of a separable algebra is a boundary. -/
theorem hochschildCycles_succ_le_boundaries (h : IsSeparabilityFamily (R := R) a b) (n : ℕ) :
    hochschildCycles R A (n + 1) ≤ hochschildBoundaries R A (n + 1) := by
  intro z hz
  have hz0 : hochschildDiff R A n z = 0 := hz
  have key := LinearMap.congr_fun (hochschildDiff_sepHom_add h n) z
  simp only [LinearMap.add_apply, LinearMap.comp_apply, hz0, map_zero, add_zero,
    LinearMap.id_apply] at key
  exact ⟨_, key⟩

/-- **Hochschild homology of a separable algebra vanishes in positive degree:**
`HH_{n+1}(A, A) = 0`. -/
theorem hh_succ_subsingleton (h : IsSeparabilityFamily (R := R) a b) (n : ℕ) :
    Subsingleton (HH R A (n + 1)) := by
  refine ⟨fun α β => ?_⟩
  have hz : ∀ γ : HH R A (n + 1), γ = 0 := by
    rintro ⟨_, z, hz, rfl⟩
    apply Subtype.ext
    simp only [Submodule.mkQ_apply, ZeroMemClass.coe_zero, Submodule.Quotient.mk_eq_zero]
    exact hochschildCycles_succ_le_boundaries h n hz
  rw [hz α, hz β]

/-! ## Which algebras are separable -/

/-- Separability transports along an algebra isomorphism. -/
theorem isSeparabilityFamily_mapAlgEquiv {B : Type*} [Ring B] [Algebra R B]
    (h : IsSeparabilityFamily (R := R) a b) (φ : A ≃ₐ[R] B) :
    IsSeparabilityFamily (R := R) (fun i => φ (a i)) (fun i => φ (b i)) := by
  constructor
  · rw [← map_one φ, ← h.sum_mul, map_sum]
    simp only [map_mul]
  · intro y
    obtain ⟨x, rfl⟩ := φ.surjective y
    have := congrArg (TensorProduct.map φ.toLinearMap φ.toLinearMap) (h.comm x)
    simpa only [map_sum, TensorProduct.map_tmul, AlgEquiv.toLinearMap_apply, map_mul] using this

omit [Ring A] [Algebra R A] in
/-- The split full endomorphism algebra `End_R(Rᵐ)` is separable, over any commutative ring and
for any finite `m`, empty included. -/
theorem end_exists_separabilityFamily (m : Type*) [Fintype m] [DecidableEq m] :
    ∃ a b : m → Module.End R (m → R), IsSeparabilityFamily (R := R) a b := by
  rcases isEmpty_or_nonempty m with hm | hm
  · refine ⟨fun _ => 0, fun _ => 0, ?_, ?_⟩
    · exact Subsingleton.elim _ _
    · intro x
      simp only [Finset.univ_eq_empty, Finset.sum_empty]
  · obtain ⟨i₀⟩ := hm
    exact ⟨_, _, end_isSeparabilityFamily (R := R) i₀⟩

omit [Ring A] [Algebra R A] in
/-- A finite product of separable algebras is separable. -/
theorem pi_isSeparabilityFamily {L : Type*} [Fintype L] [DecidableEq L] {B : L → Type*}
    [∀ l, Ring (B l)] [∀ l, Algebra R (B l)] {κ : L → Type*} [∀ l, Fintype (κ l)]
    {a b : ∀ l, κ l → B l} (h : ∀ l, IsSeparabilityFamily (R := R) (a l) (b l)) :
    IsSeparabilityFamily (R := R) (A := ∀ l, B l)
      (fun p : Σ l, κ l => Pi.single p.1 (a p.1 p.2))
      (fun p : Σ l, κ l => Pi.single p.1 (b p.1 p.2)) := by
  constructor
  · rw [Fintype.sum_sigma]
    funext j
    rw [Finset.sum_apply, Finset.sum_eq_single j]
    · simp only [Finset.sum_apply, ← Pi.single_mul, Pi.single_eq_same, (h j).sum_mul,
        Pi.one_apply]
    · intro l _ hl
      simp only [Finset.sum_apply, ← Pi.single_mul]
      exact Finset.sum_eq_zero fun k _ => Pi.single_eq_of_ne (Ne.symm hl) _
    · intro hj
      exact absurd (Finset.mem_univ j) hj
  · intro x
    have hL : ∀ l (y : B l), x * Pi.single l y = Pi.single l (x l * y) := by
      intro l y
      funext j
      by_cases hj : j = l
      · subst hj
        simp
      · simp [Pi.single_eq_of_ne hj]
    have hR : ∀ l (y : B l), Pi.single l y * x = Pi.single l (y * x l) := by
      intro l y
      funext j
      by_cases hj : j = l
      · subst hj
        simp
      · simp [Pi.single_eq_of_ne hj]
    rw [Fintype.sum_sigma, Fintype.sum_sigma]
    simp only [hL, hR]
    refine Finset.sum_congr rfl fun l _ => ?_
    have := congrArg (TensorProduct.map (LinearMap.single R B l) (LinearMap.single R B l))
      ((h l).comm (x l))
    simpa only [map_sum, TensorProduct.map_tmul, LinearMap.coe_single] using this

end MathlibExt.HochschildSeparableHomology
