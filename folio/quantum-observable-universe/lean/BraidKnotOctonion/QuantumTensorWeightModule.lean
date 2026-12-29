import BraidKnotOctonion.QuantumGLNotRootOfUnity
import MathlibExt.QuantumFundamentalModules
import Mathlib.LinearAlgebra.TensorProduct.Pi

/-!
# Tensor space as a weight module of `U_q(𝔰𝔩_{r+1})`

`QuantumGLWeightsRing` has the operators `raiseEnd`, `lowerEnd` and `weightEnd` of `U_q(𝔤𝔩_d)` on
functions on `{0, …, d−1}^n`, the tensor space `(A^d)^{⊗n}`. `MathlibExt/QuantumWeightModule.lean`
has weight modules of `U_q(𝔤)`, with the Serre relations (`QWt`). This file identifies the two for
`d = r + 1`, over any commutative ring `A` and for any unit `q`.

* `stdVec r q`: the vector module.
* `tens r q n`: the tensor power, built one factor at a time by `QWt.tensor`; in particular the Serre
  relations hold.
* `tens_E`: `E_i` is `raiseEnd`.
* `tens_F`: `F_i` is `q · lowerEnd · K_i⁻¹`.
* `tens_P`: the projection to weight `ν` keeps the basis vectors `e_a` with `slWt (content a) = ν`,
  where `slWt μ i = μ(i+1) − μ(i)`.

The vector `e_0` has the lowest weight in this order: `E_i` takes `e_i` to `e_{i+1}`.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

open TensorProduct

namespace QuantumWeight

namespace QWt

open QOU.SchurWeyl.QuantumGL QOU.SchurWeyl.QuantumGLRing

section Transport

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {A : Type*} [CommRing A] {q : Aˣ} {M N : Type*} [AddCommGroup M] [Module A M] [AddCommGroup N]
  [Module A N]

/-- Transport along a linear equivalence. -/
def transport (ρ : QWt q a d (Module.End A M)) (e : M ≃ₗ[A] N) : QWt q a d (Module.End A N) :=
  ρ.map (RingHom.id A) (e.conjRingEquiv : Module.End A M →+* Module.End A N) fun c x => by
    refine LinearMap.ext fun y => ?_
    change e ((c • x) (e.symm y)) = c • e (x (e.symm y))
    rw [LinearMap.smul_apply, map_smul]

variable (ρ : QWt q a d (Module.End A M)) (e : M ≃ₗ[A] N)

lemma transport_E (i : I) (x : M) : (ρ.transport e).E i (e x) = e (ρ.E i x) :=
  congrArg (fun y => e (ρ.E i y)) (e.symm_apply_apply x)

lemma transport_F (i : I) (x : M) : (ρ.transport e).F i (e x) = e (ρ.F i x) :=
  congrArg (fun y => e (ρ.F i y)) (e.symm_apply_apply x)

lemma transport_P (μ : I → ℤ) (x : M) : (ρ.transport e).P μ (e x) = e (ρ.P μ x) :=
  congrArg (fun y => e (ρ.P μ y)) (e.symm_apply_apply x)

end Transport

variable {A : Type*} [CommRing A] {r : ℕ}

/-- The weight of `𝔰𝔩_{r+1}` given by a weight of `𝔤𝔩_{r+1}`. -/
def slWt (μ : Fin (r + 1) → ℕ) (i : Fin r) : ℤ := μ i.succ - μ i.castSucc

lemma slWt_add (μ ν : Fin (r + 1) → ℕ) : slWt (μ + ν) = slWt μ + slWt ν := by
  funext i; simp only [slWt, Pi.add_apply]; push_cast; ring

lemma slWt_zero : slWt (0 : Fin (r + 1) → ℕ) = 0 := by funext i; simp [slWt]

/-- With the same total, weights of `𝔤𝔩` are determined by their weights for `𝔰𝔩`. -/
lemma slWt_injective {μ ν : Fin (r + 1) → ℕ} (hs : ∑ x, μ x = ∑ x, ν x) (h : slWt μ = slWt ν) :
    μ = ν := by
  have h1 : ∀ x : Fin (r + 1), (μ x : ℤ) - ν x = μ 0 - ν 0 := by
    intro x
    induction x using Fin.induction with
    | zero => rfl
    | succ i ih =>
      have := congrFun h i
      simp only [slWt] at this
      linarith
  have h2 : ∑ x, ((μ x : ℤ) - ν x) = 0 := by
    rw [Finset.sum_sub_distrib, sub_eq_zero]; exact_mod_cast hs
  rw [Finset.sum_congr rfl fun x _ => h1 x, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul] at h2
  have h3 : (μ 0 : ℤ) - ν 0 = 0 := (mul_eq_zero.mp h2).resolve_left (by positivity)
  funext x
  have := h1 x
  omega

/-- The weight of `e_x`. -/
def eWt (x : Fin (r + 1)) : Fin r → ℤ := slWt (Pi.single x 1)

lemma eWt_apply (x : Fin (r + 1)) (i : Fin r) :
    eWt x i = (if x = i.succ then 1 else 0) - (if x = i.castSucc then 1 else 0) := by
  simp only [eWt, slWt, Pi.single_apply, eq_comm (a := x)]
  push_cast; rfl

lemma eWt_succ (i : Fin r) : eWt i.succ = eWt i.castSucc + root (cartanA r) i := by
  funext j
  rw [Pi.add_apply, eWt_apply, eWt_apply, root, cartanA]
  simp only [Fin.ext_iff, Fin.val_succ, Fin.coe_castSucc]
  split_ifs <;> omega

section Vector

/-- `f ↦ (x ↦ f(y) if x = z)`. -/
def move (A : Type*) [CommRing A] (z y : Fin (r + 1)) : Module.End A (Fin (r + 1) → A) where
  toFun f x := if x = z then f y else 0
  map_add' f g := by funext x; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c f := by funext x; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

lemma move_apply (z y : Fin (r + 1)) (f : Fin (r + 1) → A) (x) :
    move A z y f x = if x = z then f y else 0 := rfl

lemma move_mul (z y z' y' : Fin (r + 1)) :
    move A z y * move A z' y' = if y = z' then move A z y' else 0 := by
  refine LinearMap.ext fun f => funext fun x => ?_
  rw [Module.End.mul_apply, move_apply, move_apply]
  split_ifs <;> simp_all [move_apply]

/-- The projection to weight `μ`. -/
def vecP (A : Type*) [CommRing A] (μ : Fin r → ℤ) : Module.End A (Fin (r + 1) → A) where
  toFun f x := if eWt x = μ then f x else 0
  map_add' f g := by funext x; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c f := by funext x; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

lemma vecP_apply (μ : Fin r → ℤ) (f : Fin (r + 1) → A) (x) :
    vecP A μ f x = if eWt x = μ then f x else 0 := rfl

lemma move_vecP (z y : Fin (r + 1)) (κ : Fin r → ℤ) (h : eWt z = eWt y + κ) (μ : Fin r → ℤ) :
    move A z y * vecP A μ = vecP A (μ + κ) * move A z y := by
  refine LinearMap.ext fun f => funext fun x => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, move_apply, vecP_apply, vecP_apply, move_apply]
  by_cases hx : x = z
  · subst hx
    by_cases h1 : eWt y = μ <;> simp [h, h1]
  · simp [hx]

lemma move_serre (u v : Fin r → Fin (r + 1)) (h2 : ∀ i, u i ≠ v i)
    (h3 : ∀ i j : Fin r, u i = v j → (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i)
    (h4 : ∀ i j : Fin r, u i = v j → v i ≠ u j)
    (q : Aˣ) {i j : Fin r} (hij : i ≠ j) :
    serre q (1 - cartanA r i j).toNat (move A (u i) (v i)) (move A (u j) (v j)) = 0 := by
  have hij' : (i : ℕ) ≠ j := fun h => hij (Fin.ext h)
  rw [cartanA, if_neg hij']
  by_cases h : (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i
  · rw [if_pos h]
    change serre q 2 _ _ = 0
    rw [serre_two_eq]
    have e1 : move A (u i) (v i) * move A (u i) (v i) = 0 := by
      rw [move_mul, if_neg (h2 i).symm]
    have e2 : move A (u i) (v i) * move A (u j) (v j) * move A (u i) (v i) = 0 := by
      rw [move_mul]
      split_ifs with h5
      · rw [move_mul, if_neg]
        exact fun h6 => h4 i j h6.symm h5
      · rw [zero_mul]
    rw [e2, e1, mul_assoc, e1]; simp
  · rw [if_neg h]
    change serre q 1 _ _ = 0
    rw [serre_one_eq, move_mul, move_mul, if_neg, if_neg, sub_zero]
    · exact fun h5 => h (h3 i j h5.symm)
    · exact fun h5 => h (h3 j i h5.symm).symm

/-- **The vector module** `A^{r+1}` of `U_q(𝔰𝔩_{r+1})`, over any commutative ring. -/
def stdVec (r : ℕ) (q : Aˣ) :
    QWt q (cartanA r) (fun _ => 1) (Module.End A (Fin (r + 1) → A)) where
  E i := move A i.succ i.castSucc
  F i := move A i.castSucc i.succ
  S := Finset.univ.image eWt
  P := vecP A
  P_mul μ ν := LinearMap.ext fun f => funext fun x => by
    rw [Module.End.mul_apply, vecP_apply, vecP_apply]
    by_cases h : μ = ν
    · subst h; rw [if_pos rfl, vecP_apply]; split_ifs <;> rfl
    · rw [if_neg h]
      split_ifs with h1 h2
      · exact absurd (h1.symm.trans h2) h
      · rfl
      · rfl
  P_sum := LinearMap.ext fun f => funext fun x => by
    rw [LinearMap.sum_apply, Finset.sum_apply, Finset.sum_congr rfl fun μ _ => vecP_apply μ f x,
      Finset.sum_ite_eq, if_pos (Finset.mem_image_of_mem _ (Finset.mem_univ x))]
    rfl
  E_P i μ := move_vecP _ _ _ (eWt_succ i) μ
  F_P i μ := by
    rw [sub_eq_add_neg]
    exact move_vecP _ _ _ (by rw [eWt_succ, add_neg_cancel_right]) μ
  EF i j μ := by
    refine LinearMap.ext fun f => funext fun x => ?_
    rw [move_mul, move_mul]
    simp only [Fin.castSucc_inj, Fin.succ_inj, eq_comm (a := j)]
    by_cases hij : i = j
    · subst hij
      simp only [if_pos]
      rw [Module.End.mul_apply, LinearMap.sub_apply, Pi.sub_apply, move_apply, move_apply,
        LinearMap.smul_apply, Pi.smul_apply, vecP_apply, vecP_apply, vecP_apply, pow_one]
      by_cases hμ : eWt x = μ
      · have h1 := eWt_apply x i
        rw [if_pos hμ, ← hμ]
        have h2 : i.castSucc ≠ i.succ := fun h => by simp [Fin.ext_iff] at h
        by_cases hx : x = i.succ
        · subst hx
          rw [if_pos rfl, if_neg h2.symm] at h1
          rw [h1, if_pos rfl, if_neg h2.symm, if_pos rfl]; simp [qIntZ]
        · by_cases hx' : x = i.castSucc
          · subst hx'
            rw [if_pos rfl, if_neg h2] at h1
            rw [h1, if_pos rfl, if_neg h2, if_pos rfl]; simp [qIntZ]
          · rw [if_neg hx, if_neg hx'] at h1
            rw [h1, if_neg hx, if_neg hx']; simp [qIntZ]
      · rw [if_neg hμ, smul_zero]
        have h2 : i.castSucc ≠ i.succ := fun h => by simp [Fin.ext_iff] at h
        by_cases hx : x = i.succ
        · subst hx; simp [hμ, h2.symm]
        · by_cases hx' : x = i.castSucc
          · subst hx'; simp [hμ, h2]
          · simp [hx, hx']
    · simp [hij]
  serre_E i j hij := move_serre Fin.succ Fin.castSucc (fun i h => by simp [Fin.ext_iff] at h)
    (fun i j h => Or.inl (by simpa [Fin.ext_iff] using h))
    (fun i j h h' => by simp [Fin.ext_iff] at h h'; omega) _ hij
  serre_F i j hij := move_serre Fin.castSucc Fin.succ (fun i h => by simp [Fin.ext_iff] at h)
    (fun i j h => Or.inr (by simpa [Fin.ext_iff] using h.symm))
    (fun i j h h' => by simp [Fin.ext_iff] at h h'; omega) _ hij

end Vector

section Power

/-- `(A^d)^{⊗n} ⊗ A^d ≅ (A^d)^{⊗(n+1)}`. -/
noncomputable def snocEquiv (A : Type*) [CommRing A] (d n : ℕ) :
    Tensor A d n ⊗[A] (Fin d → A) ≃ₗ[A] Tensor A d (n + 1) :=
  (TensorProduct.piScalarRight A A (Tensor A d n) (Fin d)).trans
    { toFun := fun f b => f (b (Fin.last n)) (Fin.init b)
      invFun := fun v x a => v (Fin.snoc a x)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun f => by funext x a; simp
      right_inv := fun v => by funext b; simp }

lemma snocEquiv_tmul {d n : ℕ} (v : Tensor A d n) (f : Fin d → A) (a : Fin n → Fin d) (x : Fin d) :
    snocEquiv A d n (v ⊗ₜ f) (Fin.snoc a x) = f x * v a := by
  change (TensorProduct.piScalarRight A A (Tensor A d n) (Fin d) (v ⊗ₜ f))
    ((Fin.snoc a x : Fin (n + 1) → Fin d) (Fin.last n))
      (Fin.init (Fin.snoc a x : Fin (n + 1) → Fin d)) = _
  rw [Fin.snoc_last, Fin.init_snoc, TensorProduct.piScalarRight_apply,
    TensorProduct.piScalarRightHom_tmul]
  rfl

/-- Linear maps out of `(A^d)^{⊗(n+1)}` agree if they do on `v ⊗ f`. -/
lemma snoc_ext {d n : ℕ} {T T' : Module.End A (Tensor A d (n + 1))}
    (h : ∀ v f a x, T (snocEquiv A d n (v ⊗ₜ f)) (Fin.snoc a x)
      = T' (snocEquiv A d n (v ⊗ₜ f)) (Fin.snoc a x)) : T = T' := by
  have h1 : T ∘ₗ (snocEquiv A d n).toLinearMap = T' ∘ₗ (snocEquiv A d n).toLinearMap := by
    refine TensorProduct.ext' fun v f => funext fun b => ?_
    rw [← Fin.snoc_init_self b]
    exact h v f _ _
  refine LinearMap.ext fun w => ?_
  obtain ⟨t, rfl⟩ := (snocEquiv A d n).surjective w
  exact LinearMap.congr_fun h1 t

/-- The trivial module, on functions on one point. -/
def stdTriv (r : ℕ) (q : Aˣ) :
    QWt q (cartanA r) (fun _ => 1) (Module.End A (Tensor A (r + 1) 0)) where
  E _ := 0
  F _ := 0
  S := {0}
  P μ := if μ = 0 then 1 else 0
  P_mul μ ν := by by_cases h : μ = 0 <;> by_cases h' : ν = 0 <;> simp [h, h', eq_comm]
  P_sum := by simp
  E_P _ _ := by simp
  F_P _ _ := by simp
  EF i j μ := by
    by_cases h : μ = 0
    · subst h; simp [qIntZ]
    · simp [h]
  serre_E i j h := by
    have : (1 - cartanA r i j).toNat ≠ 0 := by
      rcases cartanA_off i j h with h | h <;> rw [h] <;> decide
    rw [serre]
    exact Finset.sum_eq_zero fun _ _ => by simp
  serre_F i j h := by
    rw [serre]
    exact Finset.sum_eq_zero fun _ _ => by simp

/-- **The tensor power** `(A^{r+1})^{⊗n}` as a weight module of `U_q(𝔰𝔩_{r+1})`. -/
noncomputable def tens (r : ℕ) (q : Aˣ) :
    (n : ℕ) → QWt q (cartanA r) (fun _ => 1) (Module.End A (Tensor A (r + 1) n))
  | 0 => stdTriv r q
  | n + 1 => ((tens r q n).tensor (stdVec r q) cartanA_symm cartanA_diag cartanA_off).transport
      (snocEquiv A (r + 1) n)

lemma stdVec_Kz (q : Aˣ) (i : Fin r) (z : ℤ) (f : Fin (r + 1) → A) (x : Fin (r + 1)) :
    (stdVec r q).Kz i z f x = ((q ^ (z * eWt x i) : Aˣ) : A) * f x := by
  have h1 : (stdVec r q).P (eWt x) (Pi.single x 1 : Fin (r + 1) → A) = Pi.single x 1 := by
    funext y
    change (if eWt y = eWt x then (Pi.single x 1 : Fin (r + 1) → A) y else 0) = _
    by_cases hy : y = x
    · subst hy; rw [if_pos rfl]
    · rw [Pi.single_eq_of_ne hy, ite_self]
  rw [Kz, LinearMap.sum_apply, Finset.sum_apply]
  have h2 : ∀ μ, (((((q ^ 1) ^ (z * μ i) : Aˣ) : A) • (stdVec r q).P μ) f) x
      = if eWt x = μ then (((q ^ 1) ^ (z * μ i) : Aˣ) : A) * f x else 0 := fun μ => by
    change _ * (if eWt x = μ then f x else 0) = _
    rw [mul_ite, mul_zero]
  rw [Finset.sum_congr rfl fun μ _ => h2 μ, Finset.sum_ite_eq,
    if_pos (show eWt x ∈ (stdVec r q).S from Finset.mem_image_of_mem _ (Finset.mem_univ x)), pow_one]

lemma tens_P (q : Aˣ) (n : ℕ) (ν : Fin r → ℤ) (v : Tensor A (r + 1) n) (a : Fin n → Fin (r + 1)) :
    (tens r q n).P ν v a = if slWt (content a) = ν then v a else 0 := by
  induction n generalizing ν with
  | zero =>
    have h0 : slWt (content a) = 0 := by
      rw [show content a = 0 from funext fun x => by simp [content], slWt_zero]
    rw [h0]
    change (if ν = 0 then (1 : Module.End A (Tensor A (r + 1) 0)) else 0) v a = _
    by_cases h : ν = 0
    · rw [if_pos h, if_pos h.symm]; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]; rfl
  | succ n ih =>
    let W : Module.End A (Tensor A (r + 1) (n + 1)) :=
      { toFun := fun v a => if slWt (content a) = ν then v a else 0
        map_add' := fun f g => by funext x; simp only [Pi.add_apply]; split_ifs <;> simp
        map_smul' := fun c f => by
          funext x; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp }
    suffices h : (tens r q (n + 1)).P ν = W from congrFun (LinearMap.congr_fun h v) a
    refine snoc_ext fun w f b x => ?_
    change _ = if slWt (content (Fin.snoc b x : Fin (n + 1) → Fin (r + 1))) = ν
      then snocEquiv A (r + 1) n (w ⊗ₜ f) (Fin.snoc b x) else 0
    rw [content_snoc, slWt_add, snocEquiv_tmul, tens, transport_P]
    have h1 : ((tens r q n).tensor (stdVec r q) cartanA_symm cartanA_diag cartanA_off).P ν (w ⊗ₜ f)
        = ∑ κ ∈ (tens r q n).S, (tens r q n).P κ w ⊗ₜ (stdVec r q).P (ν - κ) f := by
      change Module.endTensorEndAlgHom (R := A) (S := A) (A := A) (tP _ _ ν) (w ⊗ₜ f) = _
      rw [tP, map_sum, LinearMap.sum_apply]; rfl
    have h2 : ∀ κ, snocEquiv A (r + 1) n ((tens r q n).P κ w ⊗ₜ (stdVec r q).P (ν - κ) f)
        (Fin.snoc b x) = if slWt (content b) = κ then
          (if slWt (content b) + eWt x = ν then f x * w b else 0) else 0 := fun κ => by
      rw [snocEquiv_tmul, ih]
      change (if eWt x = ν - κ then f x else 0) * _ = _
      by_cases h : slWt (content b) = κ
      · subst h
        rw [if_pos rfl, if_pos rfl]
        by_cases h5 : slWt (content b) + eWt x = ν
        · rw [if_pos h5, if_pos (by rw [← h5, add_sub_cancel_left])]
        · rw [if_neg h5, if_neg fun h6 => h5 (by rw [h6, add_sub_cancel]), zero_mul]
      · rw [if_neg h, if_neg h, mul_zero]
    have h5 := map_sum (snocEquiv A (r + 1) n).toLinearMap
      (fun κ => (tens r q n).P κ w ⊗ₜ[A] (stdVec r q).P (ν - κ) f) (tens r q n).S
    simp only [LinearEquiv.coe_coe] at h5
    rw [h1, h5, Finset.sum_apply, Finset.sum_congr rfl fun κ _ => h2 κ, Finset.sum_ite_eq]
    by_cases h3 : slWt (content b) ∈ (tens r q n).S
    · rw [if_pos h3]; rfl
    · rw [if_neg h3]
      have h4 := ih (slWt (content b)) w b
      rw [P_eq_zero _ h3, if_pos rfl] at h4
      rw [← h4]; simp

lemma tens_Kz (q : Aˣ) (n : ℕ) (i : Fin r) (z : ℤ) (v : Tensor A (r + 1) n)
    (a : Fin n → Fin (r + 1)) :
    (tens r q n).Kz i z v a = ((q ^ (z * slWt (content a) i) : Aˣ) : A) * v a := by
  rw [Kz, LinearMap.sum_apply, Finset.sum_apply]
  have h2 : ∀ μ, (((((q ^ 1) ^ (z * μ i) : Aˣ) : A) • (tens r q n).P μ) v) a
      = if slWt (content a) = μ then (((q ^ 1) ^ (z * μ i) : Aˣ) : A) * v a else 0 := fun μ => by
    rw [LinearMap.smul_apply, Pi.smul_apply, tens_P, smul_eq_mul, mul_ite, mul_zero]
  rw [Finset.sum_congr rfl fun μ _ => h2 μ, Finset.sum_ite_eq, pow_one]
  split_ifs with h3
  · rfl
  · have h4 := tens_P q n (slWt (content a)) v a
    rw [P_eq_zero _ h3, if_pos rfl] at h4
    rw [← h4]; simp

lemma kap_eq (q : Aˣ) (i : Fin r) (x : Fin (r + 1)) :
    kap (q : A) ((q⁻¹ : Aˣ) : A) i.castSucc i.succ x = ((q ^ eWt x i : Aˣ) : A) := by
  have h2 : i.castSucc ≠ i.succ := fun h => by simp [Fin.ext_iff] at h
  rw [kap, eWt_apply]
  by_cases h : x = i.succ
  · subst h; rw [if_pos rfl, if_pos rfl, if_neg h2.symm]; simp
  · by_cases h' : x = i.castSucc
    · subst h'; rw [if_neg h, if_pos rfl, if_neg h, if_pos rfl]; simp
    · rw [if_neg h, if_neg h', if_neg h, if_neg h']; simp

lemma slice_snocEquiv {d n : ℕ} (v : Tensor A d n) (f : Fin d → A) (x : Fin d) :
    slice (snocEquiv A d n (v ⊗ₜ f)) x = f x • v := by
  funext a; exact snocEquiv_tmul v f a x

/-- `E_i` on the tensor power is the raising operator. -/
theorem tens_E (q : Aˣ) (n : ℕ) (i : Fin r) :
    (tens r q n).E i = raiseEnd (q : A) ((q⁻¹ : Aˣ) : A) n i.castSucc i.succ := by
  induction n with
  | zero =>
    refine LinearMap.ext fun v => funext fun a => ?_
    refine Eq.trans ?_ (endOf_apply (raiseOp (q : A) ((q⁻¹ : Aˣ) : A) i.castSucc i.succ) v a).symm
    simp only [raiseOp, siteOp, Finset.univ_eq_empty, Finset.sum_empty]
    change (0 : A) = _
    exact (Finset.sum_eq_zero fun b _ => zero_mul _).symm
  | succ n ih =>
    refine snoc_ext fun w f b x => ?_
    rw [raiseEnd_snoc, slice_snocEquiv, slice_snocEquiv, map_smul, ← ih, tens, transport_E]
    change snocEquiv A (r + 1) n ((tens r q n).E i w ⊗ₜ (stdVec r q).Kz i 1 f
      + w ⊗ₜ (stdVec r q).E i f) (Fin.snoc b x) = _
    rw [map_add, Pi.add_apply, snocEquiv_tmul, snocEquiv_tmul, stdVec_Kz, kap_eq, one_mul]
    change _ + (if x = i.succ then f i.castSucc else 0) * w b = _
    rw [Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, ite_mul, zero_mul]
    ring

/-- `Δ(F) = F ⊗ κ + 1 ⊗ F` on vectors, for the lowering operator. -/
theorem lowerEnd_snoc {d n : ℕ} (q qi : A) (i j : Fin d) (v : (Fin (n + 1) → Fin d) → A)
    (a : Fin n → Fin d) (x : Fin d) :
    lowerEnd q qi (n + 1) i j v (Fin.snoc a x)
      = kap q qi i j x * lowerEnd q qi n i j (slice v x) a
        + (if x = i then slice v j a else 0) := by
  refine (endOf_apply (lowerOp q qi i j) v _).trans (Eq.trans ?_
    (congrArg (fun z => kap q qi i j x * z + _) (endOf_apply (lowerOp q qi i j) (slice v x) a).symm))
  rw [sum_snoc]
  simp only [lowerOp, siteOp_succ_apply, Fin.init_snoc, Fin.snoc_last, add_mul,
    Finset.sum_add_distrib]
  congr 1
  · rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Finset.sum_eq_single x]
    · simp [QOU.SchurWeyl.QuantumGL.slice]; ring
    · intro y _ hy; simp [Ne.symm hy]
    · simp
  · rw [Finset.sum_eq_single a]
    · by_cases hx : x = i
      · subst hx
        rw [Finset.sum_eq_single j]
        · simp [QOU.SchurWeyl.QuantumGL.slice]
        · intro y _ hy; simp [Ne.symm hy]
        · simp
      · simp [single_apply', hx]
    · intro b _ hb; simp [Ne.symm hb]
    · simp

/-- `F_i` on the tensor power is `q · lowerEnd · K_i⁻¹`. -/
theorem tens_F (q : Aˣ) (n : ℕ) (i : Fin r) :
    (tens r q n).F i = (q : A) • (lowerEnd (q : A) ((q⁻¹ : Aˣ) : A) n i.castSucc i.succ
      * (tens r q n).Kz i (-1)) := by
  induction n with
  | zero =>
    refine LinearMap.ext fun v => funext fun a => ?_
    refine Eq.trans ?_ (congrArg ((q : A) * ·)
      (endOf_apply (lowerOp (q : A) ((q⁻¹ : Aˣ) : A) i.castSucc i.succ) ((tens r q 0).Kz i (-1) v) a)).symm
    simp only [lowerOp, siteOp, Finset.univ_eq_empty, Finset.sum_empty]
    change (0 : A) = _
    rw [Finset.sum_eq_zero fun b _ => zero_mul _, mul_zero]
  | succ n ih =>
    refine snoc_ext fun w f b x => ?_
    have hsl : ∀ y, slice ((tens r q (n + 1)).Kz i (-1) (snocEquiv A (r + 1) n (w ⊗ₜ f))) y
        = (((q ^ (-eWt y i) : Aˣ) : A) * f y) • (tens r q n).Kz i (-1) w := fun y => by
      funext a
      rw [QOU.SchurWeyl.QuantumGL.slice, tens_Kz, content_snoc, slWt_add, snocEquiv_tmul, Pi.smul_apply, tens_Kz,
        Pi.add_apply, smul_eq_mul, neg_one_mul, neg_one_mul, neg_add, zpow_add, Units.val_mul]
      change _ * ((q ^ (-eWt y i) : Aˣ) : A) * _ = _
      ring
    have h2 : i.castSucc ≠ i.succ := fun h => by simp [Fin.ext_iff] at h
    have h3 : eWt i.succ i = 1 := by rw [eWt_apply, if_pos rfl, if_neg h2.symm, sub_zero]
    rw [LinearMap.smul_apply, Module.End.mul_apply, Pi.smul_apply, lowerEnd_snoc, hsl, hsl,
      map_smul, kap_eq, h3]
    have h4 : (tens r q n).F i w b = (q : A) * lowerEnd (q : A) ((q⁻¹ : Aˣ) : A) n i.castSucc i.succ
        ((tens r q n).Kz i (-1) w) b := by rw [ih]; rfl
    change ((((tens r q n).tensor (stdVec r q) cartanA_symm cartanA_diag cartanA_off).transport
      (snocEquiv A (r + 1) n)).F i (snocEquiv A (r + 1) n (w ⊗ₜ f))) (Fin.snoc b x) = _
    rw [transport_F]
    change snocEquiv A (r + 1) n ((tens r q n).F i w ⊗ₜ f
      + (tens r q n).Kz i (-1) w ⊗ₜ (stdVec r q).F i f) (Fin.snoc b x) = _
    rw [map_add, Pi.add_apply, snocEquiv_tmul, snocEquiv_tmul, h4]
    change _ + (if x = i.castSucc then f i.succ else 0) * _ = _
    have h5 : ((q ^ eWt x i : Aˣ) : A) * ((q ^ (-eWt x i) : Aˣ) : A) = 1 := by
      rw [← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one]
    have h6 : (q : A) * ((q ^ (-1 : ℤ) : Aˣ) : A) = 1 := by simp
    rw [Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, smul_eq_mul]
    split_ifs
    · linear_combination (-(q : A) * f x * lowerEnd (q : A) ((q⁻¹ : Aˣ) : A) n i.castSucc i.succ
        ((tens r q n).Kz i (-1) w) b) * h5 - (f i.succ * (tens r q n).Kz i (-1) w b) * h6
    · linear_combination (-(q : A) * f x * lowerEnd (q : A) ((q⁻¹ : Aˣ) : A) n i.castSucc i.succ
        ((tens r q n).Kz i (-1) w) b) * h5

end Power

end QWt

end QuantumWeight
