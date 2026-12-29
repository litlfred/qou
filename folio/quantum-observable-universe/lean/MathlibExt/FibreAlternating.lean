import MathlibExt.FibreIsom
import MathlibExt.FibreCoendAntipode
import MathlibExt.FibreExact
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.LinearAlgebra.Dual.Lemmas

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Alternating tensors in a symmetric category

For an object `Q` of a braided category, `ins Q m : Q ⊗ Q^m ⟶ Q^{m+1}` is the alternating sum of the
insertions of the first factor. Under a symmetric fibre functor `H` it gives operators `e_v` on the
fibres of the powers of `Q`, for `v ∈ H Q`, with `e_v e_v = 0` and `e_v e_w = - e_w e_v`. Over a field the
vector `alt v = e_{v 0} ⋯ e_{v (m-1)} 1` is nonzero exactly when `v 0, …, v (m-1)` are linearly
independent (`alt_ne_zero_iff`). So linear independence in a fibre is detected by morphisms of `C`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.FibreIsom

open CategoryTheory MonoidalCategory Limits TensorProduct Module FibreCoend

universe w v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The power `Q ⊗ (Q ⊗ (⋯ ⊗ 𝟙))`. -/
def pow (Q : C) : ℕ → C
  | 0 => 𝟙_ C
  | m + 1 => Q ⊗ pow Q m

variable [Abelian C] [BraidedCategory C]

/-- The alternating sum of the insertions of a factor `Q` into `Q^m`. -/
noncomputable def ins (Q : C) : ∀ m, Q ⊗ pow Q m ⟶ pow Q (m + 1)
  | 0 => 𝟙 _
  | m + 1 => 𝟙 _ - (α_ Q Q (pow Q m)).inv ≫ (β_ Q Q).hom ▷ pow Q m ≫ (α_ Q Q (pow Q m)).hom ≫
      Q ◁ ins Q m

variable {R : Type w} [CommRing R] [Linear R C] {H : FibreFunctor.{w, v, u} R C}

/-- Exchange of the first two factors on fibres. -/
theorem map_swap (sH : IsSymm H) (P Q X : C) (a : H.obj P) (b : H.obj Q) (s : H.obj X) :
    H.map ((α_ P Q X).inv ≫ (β_ P Q).hom ▷ X ≫ (α_ Q P X).hom)
      (H.mu _ _ (a ⊗ₜ H.mu _ _ (b ⊗ₜ s))) = H.mu _ _ (b ⊗ₜ H.mu _ _ (a ⊗ₜ s)) := by
  rw [H.map_comp, H.map_comp, FibreFunctor.map_iso_inv (α_ P Q X) (H.assoc P Q X a b s),
    FibreFunctor.map_whiskerRight, sH, H.assoc]

variable (H) in
/-- The operator `e_v` from the fibre of `Q^m` to the fibre of `Q^{m+1}`. -/
noncomputable def e (Q : C) (m : ℕ) : H.obj Q →ₗ[R] H.obj (pow Q m) →ₗ[R] H.obj (pow Q (m + 1)) :=
  (mu₂ Q (pow Q m)).compr₂ (H.map (ins Q m))

theorem e_apply (Q : C) (m : ℕ) (v : H.obj Q) (s : H.obj (pow Q m)) :
    e H Q m v s = H.map (ins Q m) (H.mu _ _ (v ⊗ₜ s)) := rfl

theorem e_zero (Q : C) (v : H.obj Q) (s : H.obj (pow Q 0)) :
    e H Q 0 v s = H.mu Q (pow Q 0) (v ⊗ₜ s) := H.map_id _ _

/-- The defining rule `e_v (a ⊗ s) = v ⊗ a ⊗ s - a ⊗ e_v s`. -/
theorem e_mu (hH : H.IsExact) (sH : IsSymm H) (Q : C) (m : ℕ) (v a : H.obj Q) (s : H.obj (pow Q m)) :
    e H Q (m + 1) v (H.mu Q (pow Q m) (a ⊗ₜ s)) =
      H.mu Q (pow Q (m + 1)) (v ⊗ₜ H.mu Q (pow Q m) (a ⊗ₜ s)) -
        H.mu Q (pow Q (m + 1)) (a ⊗ₜ e H Q m v s) := by
  have h : (ins Q (m + 1)) = 𝟙 _ - ((α_ Q Q (pow Q m)).inv ≫ (β_ Q Q).hom ▷ pow Q m ≫
      (α_ Q Q (pow Q m)).hom) ≫ Q ◁ ins Q m := by simp [ins]
  rw [e_apply, h, hH.map_sub, H.map_comp]
  refine congrArg₂ (· - ·) (H.map_id _ _) ?_
  refine (congrArg (H.map (Q ◁ ins Q m)) (map_swap sH Q Q (pow Q m) v a s)).trans ?_
  rw [FibreFunctor.map_whiskerLeft]; rfl

/-- Two linear maps on the fibre of `Q^{m+1}` that agree on products are equal. -/
theorem pow_ext {Q : C} {m : ℕ} {M : Type*} [AddCommGroup M] [Module R M]
    {f g : H.obj (pow Q (m + 1)) →ₗ[R] M}
    (h : ∀ a s, f (H.mu Q (pow Q m) (a ⊗ₜ s)) = g (H.mu Q (pow Q m) (a ⊗ₜ s))) : f = g :=
  dual_ext_mu (F := H) (X := Q) (Y := pow Q m) h

theorem e_anti (hH : H.IsExact) (sH : IsSymm H) (Q : C) (m : ℕ) (v w : H.obj Q)
    (s : H.obj (pow Q m)) :
    e H Q (m + 1) v (e H Q m w s) + e H Q (m + 1) w (e H Q m v s) = 0 := by
  induction m with
  | zero => rw [e_zero, e_zero, e_mu hH sH, e_mu hH sH, e_zero, e_zero]; abel
  | succ m ih =>
    have h : e H Q (m + 2) v ∘ₗ e H Q (m + 1) w + e H Q (m + 2) w ∘ₗ e H Q (m + 1) v = 0 :=
      pow_ext fun a s => by
        have h1 := congrArg (fun t => H.mu Q (pow Q (m + 2)) (a ⊗ₜ t)) (ih s)
        simp only [TensorProduct.tmul_add, map_add, TensorProduct.tmul_zero, map_zero] at h1
        simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.zero_apply]
        rw [e_mu hH sH, e_mu hH sH, map_sub, map_sub, e_mu hH sH, e_mu hH sH, e_mu hH sH, e_mu hH sH,
          e_mu hH sH, e_mu hH sH, ← h1]
        simp only [TensorProduct.tmul_sub, map_sub]
        abel
    exact LinearMap.congr_fun h s

theorem e_sq (hH : H.IsExact) (sH : IsSymm H) (Q : C) (m : ℕ) (v : H.obj Q) (s : H.obj (pow Q m)) :
    e H Q (m + 1) v (e H Q m v s) = 0 := by
  induction m with
  | zero => rw [e_zero, e_mu hH sH, e_zero, sub_self]
  | succ m ih =>
    have h : e H Q (m + 2) v ∘ₗ e H Q (m + 1) v = 0 := pow_ext fun a s => by
      simp only [LinearMap.comp_apply, LinearMap.zero_apply]
      rw [e_mu hH sH, map_sub, e_mu hH sH, e_mu hH sH, e_mu hH sH, ih]
      simp only [TensorProduct.tmul_sub, map_sub, TensorProduct.tmul_zero, map_zero]
      abel
    exact LinearMap.congr_fun h s

variable (H) in
/-- `alt v = e_{v 0} ⋯ e_{v (m-1)} 1`. -/
noncomputable def alt (Q : C) : ∀ m, (Fin m → H.obj Q) → H.obj (pow Q m)
  | 0, _ => H.unit 1
  | m + 1, v => e H Q m (v 0) (alt Q m (Fin.tail v))

theorem alt_succ (Q : C) (m : ℕ) (v : Fin (m + 1) → H.obj Q) :
    alt H Q (m + 1) v = e H Q m (v 0) (alt H Q m (Fin.tail v)) := rfl

theorem e_alt_mem (hH : H.IsExact) (sH : IsSymm H) (Q : C) (m : ℕ) (v : Fin m → H.obj Q) (i : Fin m) :
    e H Q m (v i) (alt H Q m v) = 0 := by
  induction m with
  | zero => exact i.elim0
  | succ m ih =>
    induction i using Fin.cases with
    | zero => exact e_sq hH sH Q m _ _
    | succ i =>
      have h := e_anti hH sH Q m (v i.succ) (v 0) (alt H Q m (Fin.tail v))
      rw [show e H Q m (v i.succ) (alt H Q m (Fin.tail v)) = 0 from ih (Fin.tail v) i, map_zero,
        add_zero] at h
      exact h

theorem e_alt_span (hH : H.IsExact) (sH : IsSymm H) (Q : C) (m : ℕ) (v : Fin m → H.obj Q)
    {a : H.obj Q} (ha : a ∈ Submodule.span R (Set.range v)) : e H Q m a (alt H Q m v) = 0 := by
  induction ha using Submodule.span_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; exact e_alt_mem hH sH Q m v i
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, LinearMap.add_apply, hx, hy, add_zero]
  | smul r x _ hx => rw [map_smul, LinearMap.smul_apply, hx, smul_zero]

/-- Contraction of the first factor with a functional. -/
noncomputable def ctr (Q : C) (m : ℕ) (φ : Dual R (H.obj Q)) :
    H.obj (pow Q (m + 1)) →ₗ[R] H.obj (pow Q m) :=
  (TensorProduct.lid R _).toLinearMap ∘ₗ φ.rTensor _ ∘ₗ (H.mu Q (pow Q m)).symm.toLinearMap

theorem ctr_mu (Q : C) (m : ℕ) (φ : Dual R (H.obj Q)) (a : H.obj Q) (s : H.obj (pow Q m)) :
    ctr Q m φ (H.mu Q (pow Q m) (a ⊗ₜ s)) = φ a • s :=
  (congrArg (fun t => TensorProduct.lid R _ (φ.rTensor _ t))
    ((H.mu Q (pow Q m)).symm_apply_apply (a ⊗ₜ s))).trans (by simp)

theorem ctr_e (hH : H.IsExact) (sH : IsSymm H) (Q : C) (m : ℕ) (φ : Dual R (H.obj Q)) (v : H.obj Q)
    (s : H.obj (pow Q (m + 1))) :
    ctr Q (m + 1) φ (e H Q (m + 1) v s) = φ v • s - e H Q m v (ctr Q m φ s) := by
  have h : ctr Q (m + 1) φ ∘ₗ e H Q (m + 1) v = φ v • LinearMap.id - e H Q m v ∘ₗ ctr Q m φ :=
    pow_ext fun a s => by
      simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply]
      rw [e_mu hH sH, map_sub, ctr_mu, ctr_mu, ctr_mu, map_smul]
  exact LinearMap.congr_fun h s

/-- A functional that kills all `v i` kills `alt v`. -/
theorem ctr_alt (hH : H.IsExact) (sH : IsSymm H) (Q : C) (m : ℕ) (φ : Dual R (H.obj Q))
    (v : Fin (m + 1) → H.obj Q) (h : ∀ i, φ (v i) = 0) : ctr Q m φ (alt H Q (m + 1) v) = 0 := by
  induction m with
  | zero => rw [alt_succ, e_zero, ctr_mu, h, zero_smul]
  | succ m ih =>
    rw [alt_succ, ctr_e hH sH, h, zero_smul, ih (Fin.tail v) fun i => h i.succ, map_zero, sub_zero]

/-- If `φ (v 0) = 1` and `φ` kills the other vectors, contraction with `φ` removes `v 0`. -/
theorem ctr_alt_one (hH : H.IsExact) (sH : IsSymm H) (Q : C) (m : ℕ) (φ : Dual R (H.obj Q))
    (v : Fin (m + 1) → H.obj Q) (h0 : φ (v 0) = 1) (h : ∀ i : Fin m, φ (v i.succ) = 0) :
    ctr Q m φ (alt H Q (m + 1) v) = alt H Q m (Fin.tail v) := by
  cases m with
  | zero => rw [alt_succ, e_zero, ctr_mu, h0, one_smul]
  | succ m =>
    rw [alt_succ, ctr_e hH sH, h0, one_smul, ctr_alt hH sH Q m φ (Fin.tail v) h, map_zero, sub_zero]

/-- **Over a field, `alt v ≠ 0` exactly when the vectors `v i` are linearly independent.** -/
theorem alt_ne_zero_iff (hR : IsField R) (hH : H.IsExact) (sH : IsSymm H) (Q : C) (m : ℕ)
    (v : Fin m → H.obj Q) : alt H Q m v ≠ 0 ↔ LinearIndependent R v := by
  letI := hR.toField
  induction m with
  | zero =>
    refine iff_of_true (fun h => ?_) linearIndependent_empty_type
    exact one_ne_zero (α := R) (H.unit.injective (h.trans (map_zero H.unit).symm))
  | succ m ih =>
    have hv : v = Fin.cons (v 0) (Fin.tail v) := (Fin.cons_self_tail v).symm
    have ih' := ih (Fin.tail v)
    have hc : LinearIndependent R v ↔ LinearIndependent R (Fin.tail v) ∧
        v 0 ∉ Submodule.span R (Set.range (Fin.tail v)) := by
      conv_lhs => rw [hv]
      exact linearIndependent_fin_cons
    refine Iff.trans ?_ hc.symm
    constructor
    · intro h
      refine ⟨ih'.1 fun h0 => h ?_, fun hs => h ?_⟩
      · rw [alt_succ, h0, map_zero]
      · exact e_alt_span hH sH Q m _ hs
    · rintro ⟨h1, h2⟩ h0
      obtain ⟨φ, hφ0, hφ⟩ := Submodule.exists_dual_map_eq_bot_of_notMem h2 inferInstance
      have hφ' : ∀ i : Fin m, φ (v i.succ) = 0 := fun i => by
        have : φ (v i.succ) ∈ Submodule.map φ (Submodule.span R (Set.range (Fin.tail v))) :=
          ⟨_, Submodule.subset_span ⟨i, rfl⟩, rfl⟩
        rwa [hφ, Submodule.mem_bot] at this
      refine ih'.2 h1 ?_
      rw [← ctr_alt_one hH sH Q m ((φ (v 0))⁻¹ • φ) v (by simp [hφ0]) fun i => by simp [hφ' i], h0,
        map_zero]

end MathlibExt.FibreIsom
