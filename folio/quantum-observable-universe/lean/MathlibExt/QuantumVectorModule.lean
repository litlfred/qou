import MathlibExt.QuantumWeightDual
import MathlibExt.WeylSimplicity

/-!
# The vector module of `U_q(𝔰𝔩_{n+1})`, its dual, and `V ⊗ V^∨` in coordinates

Let `A` be a commutative ring and `q ∈ Aˣ`. On `V = A^{n+1}`, with standard basis `e_0, …, e_n`,

  `E_i e_{i+1} = e_i`,  `F_i e_i = e_{i+1}`,  and all other `E_i e_a`, `F_i e_a` are `0`,

and `e_a` has weight `μ_i = δ_{a,i} − δ_{a,i+1}`. This is a weight module of `U_q(𝔰𝔩_{n+1})`
(`vec`). With the dual basis `f_b` of `V^∨` and `κ_i(b) = q, q⁻¹, 1` for `b = i`, `b = i+1` and the
other `b`:

* `tensor_E_basis`: `E_i (e_a ⊗ f_b) = δ_{a,i+1} κ_i(b)⁻¹ e_i ⊗ f_b − δ_{b,i} q e_a ⊗ f_{i+1}`;
* `tensor_F_basis`: `F_i (e_a ⊗ f_b) = δ_{a,i} e_{i+1} ⊗ f_b − δ_{b,i+1} κ_i(a)⁻¹ q⁻¹ e_a ⊗ f_i`;
* `tensor_P_basis`: `e_a ⊗ f_b` has the weight of `e_a` minus that of `e_b`.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §9.1
-/

set_option autoImplicit false

open TensorProduct

namespace QuantumWeight

namespace QWt

variable {n : ℕ}

/-- The weight of `e_a`: `μ_i = δ_{a,i} − δ_{a,i+1}`. -/
def vwt (a : Fin (n + 1)) (i : Fin n) : ℤ :=
  (if (a : ℕ) = i then 1 else 0) - (if (a : ℕ) = i + 1 then 1 else 0)

lemma vwt_castSucc (i : Fin n) : vwt i.castSucc = vwt i.succ + root (cartanA n) i := by
  funext j
  simp only [vwt, Pi.add_apply, root, cartanA, Fin.coe_castSucc, Fin.val_succ]
  split_ifs <;> omega

variable (A : Type*) [CommRing A]

/-- `φ ↦ (a ↦ φ(t) if a = s)`: the operator `e_t ↦ e_s`. -/
def shift (s t : Fin (n + 1)) : Module.End A (Fin (n + 1) → A) where
  toFun φ a := if a = s then φ t else 0
  map_add' φ ψ := by funext a; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' r φ := by funext a; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

/-- Restriction to the basis vectors of weight `μ`. -/
def vwtP (μ : Fin n → ℤ) : Module.End A (Fin (n + 1) → A) where
  toFun φ a := if vwt a = μ then φ a else 0
  map_add' φ ψ := by funext a; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' r φ := by funext a; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

variable {A}

lemma shift_apply (s t : Fin (n + 1)) (φ : Fin (n + 1) → A) (a) :
    shift A s t φ a = if a = s then φ t else 0 := rfl

lemma vwtP_apply (μ : Fin n → ℤ) (φ : Fin (n + 1) → A) (a) :
    vwtP A μ φ a = if vwt a = μ then φ a else 0 := rfl

lemma shift_mul (s t s' t' : Fin (n + 1)) :
    shift A s t * shift A s' t' = if t = s' then shift A s t' else 0 := by
  refine LinearMap.ext fun φ => funext fun a => ?_
  rw [Module.End.mul_apply, shift_apply, shift_apply]
  by_cases h : t = s'
  · rw [if_pos h, if_pos h]; rfl
  · rw [if_neg h, if_neg h, ite_self]; rfl

lemma shift_vwtP (s t : Fin (n + 1)) (μ : Fin n → ℤ) :
    shift A s t * vwtP A μ = if vwt t = μ then shift A s t else 0 := by
  refine LinearMap.ext fun φ => funext fun a => ?_
  rw [Module.End.mul_apply, shift_apply, vwtP_apply]
  by_cases h : vwt t = μ
  · rw [if_pos h, if_pos h]; rfl
  · rw [if_neg h, if_neg h, ite_self]; rfl

lemma vwtP_shift (s t : Fin (n + 1)) (μ : Fin n → ℤ) :
    vwtP A μ * shift A s t = if vwt s = μ then shift A s t else 0 := by
  refine LinearMap.ext fun φ => funext fun a => ?_
  rw [Module.End.mul_apply, vwtP_apply, shift_apply]
  by_cases h : a = s
  · subst h
    by_cases h' : vwt a = μ
    · rw [if_pos h', if_pos h', if_pos rfl, shift_apply, if_pos rfl]
    · rw [if_neg h', if_neg h']; rfl
  · rw [if_neg h, ite_self]
    split_ifs
    · rw [shift_apply, if_neg h]
    · rfl

private lemma shift_serre (q : Aˣ) {i j : Fin n} (hij : i ≠ j) (s t : Fin n → Fin (n + 1))
    (h : (∀ i, s i = i.castSucc) ∧ (∀ i, t i = i.succ) ∨
      (∀ i, s i = i.succ) ∧ (∀ i, t i = i.castSucc)) :
    serre q (1 - cartanA n i j).toNat (shift A (s i) (t i)) (shift A (s j) (t j)) = 0 := by
  have hij' : (i : ℕ) ≠ j := fun h => hij (Fin.ext h)
  have h1 : t i ≠ s i := by
    rcases h with ⟨h, h'⟩ | ⟨h, h'⟩ <;> rw [h, h'] <;> simp [Fin.ext_iff]
  have hs2 : shift A (s i) (t i) * shift A (s i) (t i) = 0 := by rw [shift_mul, if_neg h1]
  rw [cartanA, if_neg hij']
  by_cases hn : (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i
  · rw [if_pos hn]
    change serre q 2 _ _ = 0
    have h3 : shift A (s i) (t i) * shift A (s j) (t j) * shift A (s i) (t i) = 0 := by
      rw [shift_mul]
      split_ifs with h4
      · rw [shift_mul, if_neg]
        intro h5
        rcases h with ⟨h, h'⟩ | ⟨h, h'⟩ <;> rw [h, h', Fin.ext_iff] at h4 h5 <;> simp at h4 h5 <;>
          omega
      · rw [zero_mul]
    rw [serre_two_eq, h3, hs2, mul_assoc, hs2]; simp
  · rw [if_neg hn]
    change serre q 1 _ _ = 0
    rw [serre_one_eq, shift_mul, shift_mul, if_neg, if_neg, sub_zero] <;>
    · intro h4
      rcases h with ⟨h, h'⟩ | ⟨h, h'⟩ <;> rw [h, h', Fin.ext_iff] at h4 <;> simp at h4 <;> omega

/-- **The vector module** of `U_q(𝔰𝔩_{n+1})`, over any commutative ring and for any unit `q`. -/
def vec (n : ℕ) (q : Aˣ) :
    QWt q (cartanA n) (fun _ => 1) (Module.End A (Fin (n + 1) → A)) where
  E i := shift A i.castSucc i.succ
  F i := shift A i.succ i.castSucc
  S := Finset.univ.image vwt
  P := vwtP A
  P_mul μ ν := LinearMap.ext fun φ => funext fun a => by
    rw [Module.End.mul_apply, vwtP_apply, vwtP_apply]
    by_cases h : μ = ν
    · subst h; rw [if_pos rfl, vwtP_apply]; split_ifs <;> rfl
    · rw [if_neg h]
      split_ifs with h1 h2
      · exact absurd (h1.symm.trans h2) h
      · rfl
      · rfl
  P_sum := LinearMap.ext fun φ => funext fun a => by
    rw [LinearMap.sum_apply, Finset.sum_apply, Finset.sum_congr rfl fun μ _ => vwtP_apply μ φ a,
      Finset.sum_ite_eq, if_pos (Finset.mem_image_of_mem _ (Finset.mem_univ a))]
    rfl
  E_P i μ := by
    rw [shift_vwtP, vwtP_shift, vwt_castSucc]; simp only [add_left_inj]
  F_P i μ := by
    rw [shift_vwtP, vwtP_shift, vwt_castSucc]; simp only [eq_sub_iff_add_eq]
  EF i j μ := by
    rw [shift_mul, shift_mul]
    by_cases hij : i = j
    · subst hij
      rw [if_pos rfl, if_pos rfl, if_pos rfl]
      refine LinearMap.ext fun φ => funext fun a => ?_
      rw [Module.End.mul_apply, LinearMap.sub_apply, Pi.sub_apply, shift_apply, shift_apply,
        vwtP_apply, vwtP_apply, LinearMap.smul_apply, Pi.smul_apply, vwtP_apply]
      have hne : i.castSucc ≠ i.succ := by simp [Fin.ext_iff]
      by_cases hμ : vwt a = μ
      · subst hμ
        rw [if_pos rfl, vwt]
        by_cases h1 : a = i.castSucc
        · subst h1; simp [qIntZ, hne]
        by_cases h2 : a = i.succ
        · subst h2; simp [qIntZ, hne.symm]
        · have h1' : (a : ℕ) ≠ i := fun h => h1 (Fin.ext h)
          have h2' : (a : ℕ) ≠ i + 1 := fun h => h2 (Fin.ext h)
          rw [if_neg h1, if_neg h2, if_neg h1', if_neg h2']
          simp [qIntZ]
      · rw [if_neg hμ]
        by_cases h1 : a = i.castSucc
        · subst h1; simp [hne, hμ]
        by_cases h2 : a = i.succ
        · subst h2; simp [hne.symm, hμ]
        · rw [if_neg h1, if_neg h2]; simp
    · rw [if_neg hij, if_neg fun h => hij (Fin.succ_injective _ h),
        if_neg fun h => hij (Fin.castSucc_injective _ h).symm, sub_zero, zero_mul]
  serre_E i j hij := shift_serre _ hij _ _ (Or.inl ⟨fun _ => rfl, fun _ => rfl⟩)
  serre_F i j hij := shift_serre _ hij _ _ (Or.inr ⟨fun _ => rfl, fun _ => rfl⟩)

/-! ### The tensor product with the dual -/

/-- The dual `V^∨` of the vector module. -/
def vecDual (n : ℕ) (q : Aˣ) :
    QWt q (cartanA n) (fun _ => 1) (Module.End A (Module.Dual A (Fin (n + 1) → A))) :=
  (vec n q).dual cartanA_symm cartanA_off

/-- `V ⊗ V^∨` as a module of `U_q(𝔰𝔩_{n+1})`. -/
noncomputable def vecVecDual (n : ℕ) (q : Aˣ) : QWt q (cartanA n) (fun _ => 1)
    (Module.End A ((Fin (n + 1) → A) ⊗[A] Module.Dual A (Fin (n + 1) → A))) :=
  (vec n q).tensor (vecDual n q) cartanA_symm cartanA_diag cartanA_off

/-- The basis vector `e_a`. -/
def ve (a : Fin (n + 1)) : Fin (n + 1) → A := Pi.single a 1

/-- The dual basis vector `f_b`. -/
def vf (b : Fin (n + 1)) : Module.Dual A (Fin (n + 1) → A) := LinearMap.proj b

/-- `κ_i(b)`: the scalar by which `K_i` acts on `e_b`. -/
def vecKap (q : Aˣ) (i : Fin n) (b : Fin (n + 1)) : Aˣ := q ^ vwt b i

lemma vf_apply (b : Fin (n + 1)) (φ : Fin (n + 1) → A) : vf b φ = φ b := rfl

lemma shift_ve (s t a : Fin (n + 1)) : shift A s t (ve a) = if a = t then ve s else 0 := by
  funext b
  rw [shift_apply, ve, Pi.single_apply]
  by_cases h : a = t
  · subst h; rw [if_pos rfl, if_pos rfl, ve, Pi.single_apply]
  · rw [if_neg h, if_neg (Ne.symm h), ite_self]; rfl

lemma vwtP_ve (μ : Fin n → ℤ) (a : Fin (n + 1)) :
    vwtP A μ (ve a) = if vwt a = μ then ve a else 0 := by
  funext b
  rw [vwtP_apply]
  by_cases h : b = a
  · rw [h]; split_ifs <;> rfl
  · have h0 : ve (A := A) a b = 0 := Pi.single_eq_of_ne h 1
    rw [h0, ite_self]; split_ifs
    · exact h0.symm
    · rfl

lemma vec_Kz (q : Aˣ) (i : Fin n) (z : ℤ) (φ : Fin (n + 1) → A) (a : Fin (n + 1)) :
    (vec n q).Kz i z φ a = ((vecKap q i a ^ z : Aˣ) : A) * φ a := by
  have h : ∀ μ ∈ (vec (A := A) n q).S,
      ((((q ^ 1) ^ (z * μ i) : Aˣ) : A) • (vec n q).P μ) φ a
        = if vwt a = μ then (((q ^ 1) ^ (z * μ i) : Aˣ) : A) * φ a else 0 := fun μ _ => by
    rw [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul]
    change _ * vwtP A μ φ a = _
    rw [vwtP_apply]; split_ifs <;> simp
  rw [Kz, LinearMap.sum_apply, Finset.sum_apply, Finset.sum_congr rfl h, Finset.sum_ite_eq,
    if_pos (show vwt a ∈ (vec (A := A) n q).S from Finset.mem_image_of_mem _ (Finset.mem_univ a)),
    pow_one, vecKap, ← zpow_mul, mul_comm z]

lemma vecDual_Kz_vf (q : Aˣ) (i : Fin n) (z : ℤ) (b : Fin (n + 1)) :
    (vecDual n q).Kz i z (vf b) = ((vecKap q i b ^ (-z) : Aˣ) : A) • vf b := by
  refine LinearMap.ext fun φ => ?_
  rw [vecDual, dual_Kz, vf_apply, vec_Kz]; rfl

lemma vecDual_E_vf (q : Aˣ) (i : Fin n) (b : Fin (n + 1)) :
    (vecDual n q).E i (vf b) = if b = i.castSucc then -(q : A) • vf i.succ else 0 := by
  refine LinearMap.ext fun φ => ?_
  rw [vecDual, dual_E, vf_apply]
  change -(shift A i.castSucc i.succ _ b) = _
  rw [shift_apply]
  split_ifs with h
  · rw [vec_Kz, LinearMap.smul_apply, vf_apply, vecKap, vwt]; simp
  · simp

lemma vecDual_F_vf (q : Aˣ) (i : Fin n) (b : Fin (n + 1)) :
    (vecDual n q).F i (vf b) =
      if b = i.succ then -((q⁻¹ : Aˣ) : A) • vf i.castSucc else 0 := by
  refine LinearMap.ext fun φ => ?_
  rw [vecDual, dual_F, vf_apply, vec_Kz]
  change -(_ * shift A i.succ i.castSucc φ b) = _
  rw [shift_apply]
  split_ifs with h
  · subst h; rw [LinearMap.smul_apply, vf_apply, vecKap, vwt]; simp
  · simp

/-- `E_i (e_a ⊗ f_b)`. -/
theorem tensor_E_basis (q : Aˣ) (i : Fin n) (a b : Fin (n + 1)) :
    (vecVecDual n q).E i (ve a ⊗ₜ vf b)
      = (if a = i.succ then (((vecKap q i b)⁻¹ : Aˣ) : A) • ve i.castSucc ⊗ₜ[A] vf b else 0)
        - (if b = i.castSucc then (q : A) • ve a ⊗ₜ[A] vf i.succ else 0) := by
  rw [vecVecDual, tensor_E, vecDual_Kz_vf, vecDual_E_vf]
  change shift A i.castSucc i.succ (ve a) ⊗ₜ _ + _ = _
  rw [shift_ve, zpow_neg_one, tmul_smul]
  split_ifs <;> simp [tmul_smul, sub_eq_add_neg, neg_smul, neg_tmul, smul_tmul']

/-- `F_i (e_a ⊗ f_b)`. -/
theorem tensor_F_basis (q : Aˣ) (i : Fin n) (a b : Fin (n + 1)) :
    (vecVecDual n q).F i (ve a ⊗ₜ vf b)
      = (if a = i.castSucc then ve i.succ ⊗ₜ[A] vf b else 0)
        - (if b = i.succ then ((((vecKap q i a)⁻¹ * q⁻¹ : Aˣ) : A)) • ve a ⊗ₜ[A] vf i.castSucc
            else 0) := by
  have hK : (vec n q).Kz i (-1) (ve a) = (((vecKap q i a)⁻¹ : Aˣ) : A) • (ve a : Fin (n + 1) → A) := by
    funext c
    rw [vec_Kz, zpow_neg_one, Pi.smul_apply, smul_eq_mul, ve, Pi.single_apply]
    by_cases h : c = a
    · rw [h]
    · rw [if_neg h, mul_zero, mul_zero]
  rw [vecVecDual, tensor_F, vecDual_F_vf, hK]
  change shift A i.succ i.castSucc (ve a) ⊗ₜ _ + _ = _
  rw [shift_ve]
  split_ifs <;>
    simp [tmul_smul, smul_tmul', sub_eq_add_neg, neg_smul, neg_tmul, smul_smul, mul_comm]

/-- `e_a ⊗ f_b` has the weight of `e_a` minus the weight of `e_b`. -/
theorem tensor_P_basis (q : Aˣ) (a b : Fin (n + 1)) :
    (vecVecDual n q).P (vwt a - vwt b) (ve a ⊗ₜ vf b) = ve (A := A) a ⊗ₜ[A] vf b := by
  rw [sub_eq_add_neg]
  refine tensor_P_self _ _ _ ?_ ?_
  · change vwtP A _ (ve a) = _
    rw [vwtP_ve, if_pos rfl]
  · refine LinearMap.ext fun φ => ?_
    rw [vecDual, dual_P, neg_neg, vf_apply]
    change vwtP A _ φ b = _
    rw [vwtP_apply, if_pos rfl]; rfl

end QWt

end QuantumWeight
