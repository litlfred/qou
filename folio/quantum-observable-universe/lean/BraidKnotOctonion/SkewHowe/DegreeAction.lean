import BraidKnotOctonion.SkewHowe.Degree
import MathlibExt.QuantumExterior.Action

/-!
# The tensor power operators are the operators of the quantum exterior algebra

The natural map `prodMap : (R^n)^{⊗K} ⊗ (R^{n'})^{⊗K} → QExt q n n'` carries the Chevalley and Cartan
operators of `(R^n)^{⊗K}`, for the parameter `q⁻¹`, to the operators `rowOp`, `rowK` of the algebra
(`prodMap_move`, `prodMap_cartan`), and those of `(R^{n'})^{⊗K}` to `colOp`, `colK`.

-- Ref: [cautis-kamnitzer-morrison2014] §4.2.
-/

namespace QOU.SkewHowe

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing MathlibExt.QuantumExterior
open scoped TensorProduct

variable {R : Type*} [CommRing R] (q : Rˣ) {n n' : ℕ}

/-- The operator of a Chevalley move on the tensor power. -/
noncomputable def moveEnd (μ : Move n) (K : ℕ) : Module.End R (Tensor R n K) :=
  if μ.s = μ.i then raiseEnd ((q⁻¹ : Rˣ) : R) q K μ.i μ.j else lowerEnd ((q⁻¹ : Rˣ) : R) q K μ.i μ.j

/-- **The move on a basis tensor**: each letter `s` becomes `t`, with the Cartan weights of the later
letters. -/
theorem moveEnd_ket (μ : Move n) {K : ℕ} (x : Fin K → Fin n) :
    moveEnd q μ K (ket x) = ∑ k, if x k = μ.s then
      (∏ l ∈ Finset.Ioi k, μ.wt q (x l)) • ket (Function.update x k μ.t) else 0 := by
  have key : moveEnd q μ K (ket x) = fun a => ∑ k, if (∀ l, l ≠ k → a l = x l) then
      (if a k = μ.t ∧ x k = μ.s then (1 : R) else 0) * ∏ l ∈ Finset.Ioi k, μ.wt q (x l) else 0 := by
    have hne : μ.j ≠ μ.i := fun h => by have := μ.succ; rw [h] at this; omega
    unfold moveEnd
    rcases μ.ends with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [if_pos h1]
      funext a
      rw [raiseEnd, endOf_apply, Finset.sum_eq_single x]
      · rw [ket, Pi.single_eq_same, mul_one, QuantumGL.raiseOp, QuantumGL.siteOp,
          Finset.sum_apply, Finset.sum_apply]
        refine Finset.sum_congr rfl fun k _ => ?_
        simp only [QuantumGL.siteTerm, QuantumGL.single_apply', h1, h2]
        rfl
      · intro b _ hb; rw [ket, Pi.single_eq_of_ne hb, mul_zero]
      · intro h; exact absurd (Finset.mem_univ _) h
    · rw [if_neg (by rw [h1]; exact hne)]
      funext a
      rw [lowerEnd, endOf_apply, Finset.sum_eq_single x]
      · rw [ket, Pi.single_eq_same, mul_one, QuantumGL.lowerOp, QuantumGL.siteOp,
          Finset.sum_apply, Finset.sum_apply]
        refine Finset.sum_congr rfl fun k _ => ?_
        simp only [QuantumGL.siteTerm, QuantumGL.single_apply', h1, h2]
        rfl
      · intro b _ hb; rw [ket, Pi.single_eq_of_ne hb, mul_zero]
      · intro h; exact absurd (Finset.mem_univ _) h
  rw [key]
  funext a
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  by_cases hs : x k = μ.s
  · rw [if_pos hs, Pi.smul_apply, smul_eq_mul, ket, Pi.single_apply]
    by_cases h : ∀ l, l ≠ k → a l = x l
    · rw [if_pos h]
      by_cases ht : a k = μ.t
      · rw [if_pos ⟨ht, hs⟩, if_pos, mul_comm]
        funext l
        by_cases hl : l = k
        · subst hl; simp [ht]
        · simp [hl, h l hl]
      · rw [if_neg (fun h' => ht h'.1), if_neg, mul_comm]
        rintro rfl; simp at ht
    · rw [if_neg h, if_neg, mul_zero]
      rintro rfl
      exact h fun l hl => by simp [hl]
  · simp [hs]

/-! ## Products of generators -/

/-- The product of the letters of `g`. -/
noncomputable def letters {K : ℕ} (g : Fin K → Fin n × Fin n') : QExt q n n' :=
  (List.ofFn fun k => gen q (g k).1 (g k).2).prod

theorem letters_succ {K : ℕ} (g : Fin (K + 1) → Fin n × Fin n') :
    letters q g = gen q (g 0).1 (g 0).2 * letters q fun k => g k.succ := by
  rw [letters, List.ofFn_succ, List.prod_cons]; rfl

theorem rowK_letters (w : Fin n → R) {K : ℕ} (g : Fin K → Fin n × Fin n') :
    rowK w (letters q g) = (∏ k, w (g k).1) • letters q g := by
  induction K with
  | zero => simp [letters]
  | succ K ih =>
    rw [letters_succ, map_mul, ih, rowK_gen, Fin.prod_univ_succ, smul_mul_smul_comm]

theorem rowOp_letters (μ : Move n) {K : ℕ} (g : Fin K → Fin n × Fin n') :
    rowOp μ (letters q g) = ∑ k, if (g k).1 = μ.s then (∏ l ∈ Finset.Ioi k, μ.wt q (g l).1) •
      letters q (Function.update g k (μ.t, (g k).2)) else 0 := by
  induction K with
  | zero => simp [letters]
  | succ K ih =>
    rw [letters_succ, rowOp_mul, ih, rowOp_gen, rowK_letters, Fin.sum_univ_succ, add_comm]
    congr 1
    · split_ifs with h
      · rw [letters_succ, Fin.prod_Ioi_zero, mul_smul_comm]
        simp
      · rw [zero_mul]
    · rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      split_ifs with h
      · rw [letters_succ, Fin.prod_Ioi_succ, mul_smul_comm]
        have e : (fun l : Fin K => Function.update g k.succ (μ.t, (g k.succ).2) l.succ)
            = Function.update (fun l => g l.succ) k (μ.t, (g k.succ).2) := by
          funext l
          by_cases hl : l = k
          · subst hl; simp
          · simp [hl]
        rw [e, Function.update_of_ne (Fin.succ_ne_zero k).symm]
      · rw [mul_zero]

theorem prodMap_pairKet' {K : ℕ} (g : Fin K → Fin n × Fin n') :
    prodMap q n n' K (pairKet g) = letters q g := prodMap_pairKet q g

/-- **The Chevalley operators of the row index.** -/
theorem prodMap_move (μ : Move n) {K : ℕ} (w : Tensor R n K ⊗[R] Tensor R n' K) :
    prodMap q n n' K (TensorProduct.map (moveEnd q μ K) 1 w) = rowOp μ (prodMap q n n' K w) := by
  suffices H : prodMap q n n' K ∘ₗ TensorProduct.map (moveEnd q μ K) 1
      = rowOp μ ∘ₗ prodMap q n n' K from LinearMap.congr_fun H w
  refine pairKet_ext fun g => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, prodMap_pairKet', rowOp_letters, pairKet,
    TensorProduct.map_tmul, moveEnd_ket, TensorProduct.sum_tmul, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  split_ifs with h
  · have e1 : (fun l => (Function.update g k (μ.t, (g k).2) l).1)
        = Function.update (fun l => (g l).1) k μ.t := by
      funext l
      by_cases hl : l = k
      · subst hl; simp
      · simp [hl]
    have e2 : (fun l => (Function.update g k (μ.t, (g k).2) l).2) = fun l => (g l).2 := by
      funext l
      by_cases hl : l = k
      · subst hl; simp
      · simp [hl]
    rw [← TensorProduct.smul_tmul', map_smul, ← prodMap_pairKet', pairKet, e1, e2,
      Module.End.one_apply]
  · rw [TensorProduct.zero_tmul, map_zero]

theorem cartanEnd_ket {d K : ℕ} (w : Fin d → R) (x : Fin K → Fin d) :
    cartanEnd w (ket x) = (∏ k, w (x k)) • ket x := by
  funext a
  rw [cartanEnd_apply, Pi.smul_apply, smul_eq_mul, ket]
  by_cases h : a = x
  · rw [h]
  · rw [Pi.single_eq_of_ne h, mul_zero, mul_zero]

/-- **The Cartan operators of the row index.** -/
theorem prodMap_cartan (c : Fin n → R) {K : ℕ} (w : Tensor R n K ⊗[R] Tensor R n' K) :
    prodMap q n n' K (TensorProduct.map (cartanEnd c) 1 w) = rowK c (prodMap q n n' K w) := by
  suffices H : prodMap q n n' K ∘ₗ TensorProduct.map (cartanEnd c) 1
      = (rowK c).toLinearMap ∘ₗ prodMap q n n' K from LinearMap.congr_fun H w
  refine pairKet_ext fun g => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, prodMap_pairKet', AlgHom.toLinearMap_apply,
    rowK_letters, pairKet, TensorProduct.map_tmul, cartanEnd_ket, ← TensorProduct.smul_tmul',
    map_smul, ← prodMap_pairKet', pairKet, Module.End.one_apply]

/-! ## The column index -/

/-- The Chevalley operators of the column index. -/
noncomputable def colOp (μ : Move n') : Module.End R (QExt q n n') :=
  (transpose q n' n).toLinearMap ∘ₗ rowOp μ ∘ₗ (transpose q n n').toLinearMap

/-- The Cartan operators of the column index. -/
noncomputable def colK (c : Fin n' → R) : QExt q n n' →ₐ[R] QExt q n n' :=
  ((transpose q n' n).toAlgHom.comp (rowK c)).comp (transpose q n n').toAlgHom

theorem transpose_gen (x : Fin n) (c : Fin n') : transpose q n n' (gen q x c) = gen q c x :=
  transposeHom_gen x c

theorem transpose_transpose (a : QExt q n n') : transpose q n' n (transpose q n n' a) = a :=
  (transpose q n n').symm_apply_apply a

@[simp] theorem colOp_gen (μ : Move n') (x : Fin n) (c : Fin n') :
    colOp q μ (gen q x c) = if c = μ.s then gen q x μ.t else 0 := by
  change transpose q n' n (rowOp μ (transpose q n n' (gen q x c))) = _
  rw [transpose_gen, rowOp_gen]
  split_ifs
  · rw [transpose_gen]
  · rw [map_zero]

@[simp] theorem colK_gen (w : Fin n' → R) (x : Fin n) (c : Fin n') :
    colK q w (gen q x c) = w c • gen q x c := by
  change transpose q n' n (rowK w (transpose q n n' (gen q x c))) = _
  rw [transpose_gen, rowK_gen, map_smul, transpose_gen]

@[simp] theorem colOp_one (μ : Move n') : colOp q μ (1 : QExt q n n') = 0 := by
  change transpose q n' n (rowOp μ (transpose q n n' 1)) = _
  rw [map_one, rowOp_one, map_zero]

/-- The coproduct rule for the column index. -/
theorem colOp_mul (μ : Move n') (a b : QExt q n n') :
    colOp q μ (a * b) = a * colOp q μ b + colOp q μ a * colK q (μ.wt q) b := by
  change transpose q n' n (rowOp μ (transpose q n n' (a * b))) = _
  rw [map_mul, rowOp_mul, map_add, map_mul, map_mul, transpose_transpose]
  rfl

/-- The exchange of the two tensor factors. -/
theorem prodMap_comm {K : ℕ} (w : Tensor R n K ⊗[R] Tensor R n' K) :
    transpose q n n' (prodMap q n n' K w) = prodMap q n' n K (TensorProduct.comm R _ _ w) := by
  suffices H : (transpose q n n').toLinearMap ∘ₗ prodMap q n n' K
      = prodMap q n' n K ∘ₗ (TensorProduct.comm R _ _).toLinearMap from LinearMap.congr_fun H w
  refine pairKet_ext fun g => ?_
  have e : TensorProduct.comm R _ _ (pairKet (R := R) g) = pairKet fun k => ((g k).2, (g k).1) := rfl
  change transpose q n n' (prodMap q n n' K (pairKet g))
    = prodMap q n' n K (TensorProduct.comm R _ _ (pairKet g))
  rw [e, prodMap_pairKet, prodMap_pairKet, map_list_prod, List.map_ofFn]
  congr 2
  funext k
  exact transpose_gen q _ _

theorem comm_map {C F : Type*} [AddCommGroup C] [Module R C] [AddCommGroup F] [Module R F]
    (X : Module.End R F) (w : C ⊗[R] F) : TensorProduct.comm R C F (TensorProduct.map 1 X w)
      = TensorProduct.map X 1 (TensorProduct.comm R C F w) := by
  induction w with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | tmul x y => rfl

/-- **The Chevalley operators of the column index.** -/
theorem prodMap_move' (μ : Move n') {K : ℕ} (w : Tensor R n K ⊗[R] Tensor R n' K) :
    prodMap q n n' K (TensorProduct.map 1 (moveEnd q μ K) w) = colOp q μ (prodMap q n n' K w) := by
  change _ = transpose q n' n (rowOp μ (transpose q n n' (prodMap q n n' K w)))
  rw [prodMap_comm, ← prodMap_move, ← comm_map, ← prodMap_comm, transpose_transpose]

/-- **The Cartan operators of the column index.** -/
theorem prodMap_cartan' (c : Fin n' → R) {K : ℕ} (w : Tensor R n K ⊗[R] Tensor R n' K) :
    prodMap q n n' K (TensorProduct.map 1 (cartanEnd c) w) = colK q c (prodMap q n n' K w) := by
  change _ = transpose q n' n (rowK c (transpose q n n' (prodMap q n n' K w)))
  rw [prodMap_comm, ← prodMap_cartan, ← comm_map, ← prodMap_comm, transpose_transpose]

end QOU.SkewHowe
