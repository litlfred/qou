import MathlibExt.QuantumOctetExchange

/-!
# Three strands of `U_q(𝔰𝔩₃)`: crossings, symmetrisers, the determinant

`V` is the vector module of `U_q(𝔰𝔩₃)` over a commutative ring `A`, of rank three.

* `HeckeThree.symm`: the symmetriser `∑_w q^{ℓ(w)} T_w` of the Hecke algebra of three strands.
* `sig1`, `sig2`: the crossings on `V ⊗ V ⊗ V`; they satisfy the relations of that algebra (`sig1_sq`, `sig2_sq`,
  `sig_braid`) and commute with the quantum group.
* `det`: the quantum determinant, `det σ_i = −q⁻¹ det` (`det_sig1`, `det_sig2`), an invariant functional.
* `eq_smul_det`: every invariant functional on `V ⊗ V ⊗ V` is a multiple of `det`.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.2
-/

set_option autoImplicit false

open TensorProduct UqSl2Mod

universe u

/-! ### The symmetriser in the Hecke algebra of three strands -/

namespace HeckeThree

variable {A R : Type*} [CommRing A] [Ring R] [Algebra A R]

/-- `∑_w q^{ℓ(w)} T_w`. -/
def symm (q : A) (s t : R) : R :=
  1 + q • s + q • t + q ^ 2 • (s * t) + q ^ 2 • (t * s) + q ^ 3 • (s * (t * s))

variable {q p : A} {s t : R} (h : q * p = 1) (hs : s * s = (q - p) • s + 1) (ht : t * t = (q - p) • t + 1)
  (hst : t * (s * t) = s * (t * s))
include h hs ht hst

omit ht hst in
theorem symm_mul_left : symm q s t * s = q • symm q s t := by
  simp only [symm, add_mul, one_mul, smul_mul_assoc, mul_assoc, hs, smul_add, mul_add, mul_one, mul_smul_comm]
  match_scalars
  all_goals first | ring1 | linear_combination -h | linear_combination -q * h | linear_combination -q ^ 2 * h

theorem symm_mul_right : symm q s t * t = q • symm q s t := by
  have h3 : ∀ x, s * (s * x) = (q - p) • (s * x) + x := fun x => by
    rw [← mul_assoc, hs, add_mul, smul_mul_assoc, one_mul]
  simp only [symm, add_mul, one_mul, smul_mul_assoc, mul_assoc, ht, hst, h3, smul_add, mul_add, mul_one,
    mul_smul_comm]
  match_scalars
  all_goals first | ring1 | linear_combination -h | linear_combination -q * h | linear_combination -q ^ 2 * h

omit ht hst in
theorem left_mul_symm : s * symm q s t = q • symm q s t := by
  have hs' : ∀ x, s * (s * x) = (q - p) • (s * x) + x := fun x => by
    rw [← mul_assoc, hs, add_mul, smul_mul_assoc, one_mul]
  simp only [symm, mul_add, mul_one, mul_smul_comm, hs, hs', smul_add]
  match_scalars
  all_goals first | ring1 | linear_combination -h | linear_combination -q * h | linear_combination -q ^ 2 * h

omit hs in
theorem right_mul_symm : t * symm q s t = q • symm q s t := by
  have hs' : ∀ x, t * (t * x) = (q - p) • (t * x) + x := fun x => by
    rw [← mul_assoc, ht, add_mul, smul_mul_assoc, one_mul]
  have h3 : t * (s * (t * s)) = (q - p) • (s * (t * s)) + s * t := by
    rw [← hst, hs']
  simp only [symm, mul_add, mul_one, mul_smul_comm, ht, hs', hst, h3, smul_add]
  match_scalars
  all_goals first | ring1 | linear_combination -h | linear_combination -q * h | linear_combination -q ^ 2 * h

omit h hs ht hst in
/-- If `x s = a x` and `x t = a x`, then `x` times the symmetriser is `(1 + 2 a q + 2 a² q² + a³ q³) x`. -/
theorem mul_symm_of {x : R} {a : A} (h1 : x * s = a • x) (h2 : x * t = a • x) :
    x * symm q s t = (1 + 2 * (a * q) + 2 * (a * q) ^ 2 + (a * q) ^ 3) • x := by
  have h3 : ∀ y, x * (s * y) = a • (x * y) := fun y => by rw [← mul_assoc, h1, smul_mul_assoc]
  have h4 : ∀ y, x * (t * y) = a • (x * y) := fun y => by rw [← mul_assoc, h2, smul_mul_assoc]
  simp only [symm, mul_add, mul_one, mul_smul_comm, h3, h4, h1, h2]
  module

end HeckeThree

namespace QuantumWeight

namespace QWt

section Defs

variable {A : Type u} [CommRing A]

/-- `V ⊗ V ⊗ V`. -/
abbrev V3 (A : Type u) [CommRing A] : Type u := (Vn 2 A ⊗[A] Vn 2 A) ⊗[A] Vn 2 A

noncomputable instance : AddCommGroup (V3 A) :=
  TensorProduct.addCommGroup (R := A) (M := Vn 2 A ⊗[A] Vn 2 A) (N := Vn 2 A)

/-- The action on `V ⊗ V ⊗ V`. -/
noncomputable abbrev act3 (q : Aˣ) : QWt q (cartanA 2) (fun _ => 1) (Module.End A (V3 A)) :=
  tensPair (tensPair (vec 2 q) (vec 2 q)) (vec 2 q)

/-- The crossing of the first two strands. -/
noncomputable def sig1 (q : Aˣ) : Module.End A (V3 A) := TensorProduct.map (sig 2 q) LinearMap.id

/-- The crossing of the last two strands. -/
noncomputable def sig2 (q : Aˣ) : Module.End A (V3 A) :=
  (TensorProduct.assoc A _ _ _).symm.toLinearMap ∘ₗ TensorProduct.map LinearMap.id (sig 2 q) ∘ₗ
    (TensorProduct.assoc A _ _ _).toLinearMap

/-- The `q`-symmetriser of three strands. -/
noncomputable def ySym (q : Aˣ) : Module.End A (V3 A) := HeckeThree.symm (q : A) (sig1 q) (sig2 q)

/-- The `q`-antisymmetriser of three strands. -/
noncomputable def yAnti (q : Aˣ) : Module.End A (V3 A) := HeckeThree.symm (-((q⁻¹ : Aˣ) : A)) (sig1 q) (sig2 q)

/-- `e_a ⊗ e_b ⊗ e_c`. -/
def e3 (a b c : Fin 3) : V3 A := (ve a ⊗ₜ ve b) ⊗ₜ ve c

variable (q : Aˣ)

lemma e3_ext {Q : Type*} [AddCommGroup Q] [Module A Q] {f g : V3 A →ₗ[A] Q}
    (h : ∀ a b c, f (e3 a b c) = g (e3 a b c)) : f = g :=
  TensorProduct.ext <| bb_ext fun a b => (vb 2 A).ext fun c => by rw [vb_apply]; exact h a b c

/-! ### The crossings -/

lemma intertwines_sig1 : Intertwines (act3 q) (act3 q) (sig1 (A := A) q) :=
  Intertwines.map _ _ _ (intertwines_sig q) Intertwines.id

lemma intertwines_sig2 : Intertwines (act3 q) (act3 q) (sig2 (A := A) q) :=
  ((intertwines_assoc _ _ _).comp (Intertwines.map _ _ _ Intertwines.id (intertwines_sig q))).comp
    (intertwines_assoc _ _ _).symm

lemma sig1_e3 (a b c : Fin 3) : sig1 q (e3 a b c) =
    if a = b then (q : A) • e3 a b c
    else if b < a then e3 b a c + ((q : A) - ((q⁻¹ : Aˣ) : A)) • e3 a b c else e3 b a c := by
  rw [sig1, e3, TensorProduct.map_tmul, sig_ve, sigv, LinearMap.id_apply]
  split_ifs <;> simp [e3, add_tmul, smul_tmul']

lemma sig2_e3 (a b c : Fin 3) : sig2 q (e3 a b c) =
    if b = c then (q : A) • e3 a b c
    else if c < b then e3 a c b + ((q : A) - ((q⁻¹ : Aˣ) : A)) • e3 a b c else e3 a c b := by
  change (TensorProduct.assoc A (Vn 2 A) (Vn 2 A) (Vn 2 A)).symm (ve a ⊗ₜ sig 2 q (ve b ⊗ₜ ve c)) = _
  rw [sig_ve, sigv]
  split_ifs
  · rw [tmul_smul, LinearEquiv.map_smul]; rfl
  · rw [tmul_add, tmul_smul, LinearEquiv.map_add, LinearEquiv.map_smul]; rfl
  · rfl

lemma sig1_sq : sig1 (A := A) q * sig1 q = ((q : A) - ((q⁻¹ : Aˣ) : A)) • sig1 q + 1 := by
  rw [sig1, ← TensorProduct.map_mul]
  change TensorProduct.map (sig 2 q ∘ₗ sig 2 q) (LinearMap.id ∘ₗ LinearMap.id) = _
  rw [sig_sq, LinearMap.id_comp, TensorProduct.map_add_left, TensorProduct.map_smul_left, TensorProduct.map_id]; rfl

lemma sig2_sq : sig2 (A := A) q * sig2 q = ((q : A) - ((q⁻¹ : Aˣ) : A)) • sig2 q + 1 := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  refine e3_ext fun a b c => ?_
  rw [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply]
  rcases lt_trichotomy b c with h | rfl | h
  · simp only [sig2_e3, if_neg h.ne, if_neg h.not_gt, if_neg h.ne', if_pos h]; abel
  · simp only [sig2_e3, if_true, map_smul]; match_scalars; linear_combination hq
  · simp only [sig2_e3, if_neg h.ne', if_pos h, map_add, map_smul, if_neg h.ne, if_neg h.not_gt]; abel

lemma sig_braid : sig2 (A := A) q * (sig1 q * sig2 q) = sig1 q * (sig2 q * sig1 q) := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  refine e3_ext fun a b c => ?_
  simp only [Module.End.mul_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [sig1_e3, sig2_e3] <;> try match_scalars
  all_goals first
    | ring1
    | linear_combination ((q : A) - ((q⁻¹ : Aˣ) : A)) * hq
    | linear_combination -((q : A) - ((q⁻¹ : Aˣ) : A)) * hq

/-! ### The action on basis vectors -/

lemma act3_E (i : Fin 2) (a b c : Fin 3) : (act3 q).E i (e3 (A := A) a b c) =
    (if a = i.succ then ((vecKap q i b * vecKap q i c : Aˣ) : A) • e3 i.castSucc b c else 0) +
      (if b = i.succ then ((vecKap q i c : Aˣ) : A) • e3 a i.castSucc c else 0) +
        if c = i.succ then e3 a b i.castSucc else 0 := by
  rw [e3, tensor_E, vv_E, vec_E_ve, vec_Kz_ve, zpow_one]
  split_ifs <;> simp [e3, add_tmul, smul_tmul', tmul_smul, smul_smul, mul_comm]

lemma act3_F (i : Fin 2) (a b c : Fin 3) : (act3 q).F i (e3 (A := A) a b c) =
    (if a = i.castSucc then e3 i.succ b c else 0) +
      (if b = i.castSucc then (((vecKap q i a)⁻¹ : Aˣ) : A) • e3 a i.succ c else 0) +
        if c = i.castSucc then (((vecKap q i a)⁻¹ * (vecKap q i b)⁻¹ : Aˣ) : A) • e3 a b i.succ else 0 := by
  rw [e3, tensor_F, vv_F, vec_F_ve, Kz_tmul, vec_Kz_ve, vec_Kz_ve, zpow_neg_one, zpow_neg_one]
  split_ifs <;> simp [e3, add_tmul, smul_tmul', tmul_smul, smul_smul, mul_comm]

lemma act3_P (μ : Fin 2 → ℤ) (a b c : Fin 3) : (act3 q).P μ (e3 (A := A) a b c) =
    if μ = vwt a + vwt b + vwt c then e3 a b c else 0 :=
  tensor_P _ _ _ _ (tensor_P_self _ _ _ (vec_P_ve a) (vec_P_ve b)) (vec_P_ve c)

/-- An invariant functional is `0` on vectors of nonzero weight. -/
lemma invariant_eq_zero {M : Type*} [AddCommGroup M] [Module A M] {q : Aˣ} {n : ℕ}
    {ρ : QWt q (cartanA n) (fun _ => 1) (Module.End A M)} {φ : M →ₗ[A] A}
    (hφ : Intertwines ρ (triv n q) φ) {μ : Fin n → ℤ} (hμ : μ ≠ 0) {x : M}
    (hx : ρ.P μ x = x) : φ x = 0 := by
  rw [← hx, hφ.P]
  change (if μ = 0 then (1 : Module.End A A) else 0) _ = 0
  rw [if_neg hμ]; rfl

/-! ### The quantum determinant -/

/-- `det (e_a ⊗ e_b ⊗ e_c)`: `(−q⁻¹)^ℓ` for a permutation of length `ℓ`, and `0` if two indices are equal. -/
def detv (q : Aˣ) : Fin 3 → Fin 3 → Fin 3 → A :=
  ![![![0, 0, 0], ![0, 0, 1], ![0, -((q⁻¹ : Aˣ) : A), 0]],
    ![![0, 0, -((q⁻¹ : Aˣ) : A)], ![0, 0, 0], ![((q⁻¹ : Aˣ) : A) ^ 2, 0, 0]],
    ![![0, ((q⁻¹ : Aˣ) : A) ^ 2, 0], ![-((q⁻¹ : Aˣ) : A) ^ 3, 0, 0], ![0, 0, 0]]]

/-- **The quantum determinant.** -/
noncomputable def det (q : Aˣ) : V3 A →ₗ[A] A :=
  ((bb 2 A).tensorProduct (vb 2 A)).constr A fun p => detv q p.1.1 p.1.2 p.2

lemma det_e3 (a b c : Fin 3) : det q (e3 a b c) = detv q a b c := by
  rw [e3, ← bb_apply, ← vb_apply, ← Module.Basis.tensorProduct_apply, det, Module.Basis.constr_basis]

lemma det_sig1 (x : V3 A) : det q (sig1 q x) = -((q⁻¹ : Aˣ) : A) * det q x := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  refine LinearMap.congr_fun (f := det q ∘ₗ sig1 q) (g := (-((q⁻¹ : Aˣ) : A)) • det q) (e3_ext fun a b c => ?_) x
  rw [LinearMap.comp_apply, LinearMap.smul_apply, det_e3, sig1_e3]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [det_e3, detv] <;>
    first
    | ring1
    | linear_combination -hq
    | linear_combination -((q⁻¹ : Aˣ) : A) * hq
    | linear_combination ((q⁻¹ : Aˣ) : A) * hq
    | linear_combination -((q⁻¹ : Aˣ) : A) ^ 2 * hq

lemma det_sig2 (x : V3 A) : det q (sig2 q x) = -((q⁻¹ : Aˣ) : A) * det q x := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  refine LinearMap.congr_fun (f := det q ∘ₗ sig2 q) (g := (-((q⁻¹ : Aˣ) : A)) • det q) (e3_ext fun a b c => ?_) x
  rw [LinearMap.comp_apply, LinearMap.smul_apply, det_e3, sig2_e3]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [det_e3, detv] <;>
    first
    | ring1
    | linear_combination -hq
    | linear_combination -((q⁻¹ : Aˣ) : A) * hq
    | linear_combination ((q⁻¹ : Aˣ) : A) * hq
    | linear_combination -((q⁻¹ : Aˣ) : A) ^ 2 * hq

lemma det_symm (a : A) (x : V3 A) : det q (HeckeThree.symm a (sig1 q) (sig2 q) x) =
    (1 + 2 * (-((q⁻¹ : Aˣ) : A) * a) + 2 * (-((q⁻¹ : Aˣ) : A) * a) ^ 2 + (-((q⁻¹ : Aˣ) : A) * a) ^ 3) * det q x := by
  simp only [HeckeThree.symm, LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, Module.End.one_apply,
    map_add, map_smul, det_sig1, det_sig2, smul_eq_mul]
  ring

/-- The determinant is invariant. -/
theorem intertwines_det : Intertwines (act3 q) (triv 2 q) (det (A := A) q) := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have hE : ∀ i a b c, det q ((act3 q).E i (e3 a b c)) = 0 := fun i a b c => by
    rw [act3_E]
    simp only [LinearMap.map_add, apply_ite (det q), LinearMap.map_smul, LinearMap.map_zero, det_e3]
    fin_cases i <;> fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [detv, vecKap, vwt] <;> ring1
  have hF : ∀ i a b c, det q ((act3 q).F i (e3 a b c)) = 0 := fun i a b c => by
    rw [act3_F]
    simp only [LinearMap.map_add, apply_ite (det q), LinearMap.map_smul, LinearMap.map_zero, det_e3]
    fin_cases i <;> fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [detv, vecKap, vwt] <;> ring1
  refine ⟨fun i => LinearMap.congr_fun (f := det q ∘ₗ (act3 q).E i) (g := 0) (e3_ext (hE i)),
    fun i => LinearMap.congr_fun (f := det q ∘ₗ (act3 q).F i) (g := 0) (e3_ext (hF i)),
    fun μ => LinearMap.congr_fun (f := det q ∘ₗ (act3 q).P μ) (g := (triv 2 q).P μ ∘ₗ det q)
      (e3_ext fun a b c => ?_)⟩
  · rw [LinearMap.comp_apply, LinearMap.comp_apply, act3_P]
    change _ = (if μ = 0 then (1 : Module.End A A) else 0) _
    by_cases h : vwt a + vwt b + vwt c = 0
    · rw [h]
      by_cases hμ : μ = 0
      · rw [if_pos hμ, if_pos hμ]; rfl
      · rw [if_neg hμ, if_neg hμ]; exact LinearMap.map_zero _
    · have h1 : detv (A := A) q a b c = 0 := by
        fin_cases a <;> fin_cases b <;> fin_cases c <;> first | rfl | exact absurd (by decide) h
      rw [det_e3, h1, LinearMap.map_zero]
      split_ifs
      · rw [det_e3, h1]
      · exact LinearMap.map_zero _

/-- **Invariant functionals on `V ⊗ V ⊗ V` are the multiples of the determinant.** -/
theorem eq_smul_det {φ : V3 A →ₗ[A] A} (hφ : Intertwines (act3 q) (triv 2 q) φ) :
    φ = φ (e3 0 1 2) • det q := by
  have h0 : ∀ a b c, vwt a + vwt b + vwt c ≠ 0 → φ (e3 a b c) = 0 := fun a b c h =>
    invariant_eq_zero hφ h (by rw [act3_P, if_pos rfl])
  have hF : ∀ i a b c, φ ((act3 q).F i (e3 a b c)) = 0 := fun i a b c => hφ.F i _
  have r1 := hF 0 0 0 2
  have r2 := hF 1 0 1 1
  have r3 := hF 1 1 0 1
  have r4 := hF 0 0 2 0
  have r5 := hF 1 1 1 0
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  rw [act3_F] at r1 r2 r3 r4 r5
  simp [vecKap, vwt] at r1 r2 r3 r4 r5
  have d1 : φ (e3 1 0 2) = φ (e3 0 1 2) * -((q⁻¹ : Aˣ) : A) := by linear_combination r1
  have d2 : φ (e3 0 2 1) = φ (e3 0 1 2) * -((q⁻¹ : Aˣ) : A) := by linear_combination r2
  have d3 : φ (e3 2 0 1) = φ (e3 0 1 2) * ((q⁻¹ : Aˣ) : A) ^ 2 := by linear_combination r3 - ((q⁻¹ : Aˣ) : A) * r1
  have d4 : φ (e3 1 2 0) = φ (e3 0 1 2) * ((q⁻¹ : Aˣ) : A) ^ 2 := by linear_combination r4 - ((q⁻¹ : Aˣ) : A) * r2
  have d5 : φ (e3 2 1 0) = φ (e3 0 1 2) * -((q⁻¹ : Aˣ) : A) ^ 3 := by linear_combination r5 - ((q⁻¹ : Aˣ) : A) * r4 + ((q⁻¹ : Aˣ) : A) ^ 2 * r2
  refine e3_ext fun a b c => ?_
  rw [LinearMap.smul_apply, det_e3, smul_eq_mul]
  have h1 : vwt a + vwt b + vwt c ≠ 0 → detv q a b c = 0 → φ (e3 a b c) = φ (e3 0 1 2) * detv q a b c :=
    fun h h' => by rw [h', mul_zero, h0 a b c h]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> first
    | exact h1 (by decide) rfl
    | exact d1
    | exact d2
    | exact d3
    | exact d4
    | exact d5
    | exact (mul_one _).symm

end Defs

end QWt

end QuantumWeight
