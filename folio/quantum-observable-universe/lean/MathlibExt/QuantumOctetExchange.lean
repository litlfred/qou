import MathlibExt.QuantumOctetVertex

/-!
# A crossing is a scalar minus one octet exchange

Setting and hypotheses of `MathlibExt/QuantumOctetVertex.lean`: `V` is the vector module of `U_q(𝔰𝔩_{n+1})` over a
commutative ring `A`, `N = n + 1 ≥ 2`, and for `N = 2` the number `[2]_q` is a unit.

* `sig`: the crossing, `σ(e_a ⊗ e_a) = q e_a ⊗ e_a`, `σ(e_a ⊗ e_b) = e_b ⊗ e_a` for `a < b`, and
  `σ(e_a ⊗ e_b) = e_b ⊗ e_a + (q − q⁻¹) e_a ⊗ e_b` for `b < a`. It commutes with the coproduct
  `Δ(E_i) = E_i ⊗ K_i + 1 ⊗ E_i` (`intertwines_sig`) and `σ² = (q − q⁻¹) σ + 1` (`sig_sq`).
* `commutant`: the maps `V ⊗ V → V ⊗ V` are the `α + β σ`, for unique `α`, `β`.
* `exchange`: the first strand emits an octet by `em : V → V ⊗ octet`, and the second absorbs it by `ab : octet ⊗ V → V`.
* `exchange_iff`: these exchange operators are exactly the multiples of `xchg = q^N − [N] σ`. The exchange in which the
  second strand emits and the first absorbs is not treated here.
* `sig_eq`, `sigInv_eq`: if `ν [N] = 1` and `X = ν xchg = (q − σ) − [N−1]/[N]` (`smul_xchg_eq`), then
  `σ = q^N/[N] − X` and `σ⁻¹ = q^{−N}/[N] − X`.
-/

set_option autoImplicit false

open TensorProduct UqSl2Mod

namespace QuantumWeight

namespace QWt

variable {n : ℕ} {A : Type*} [CommRing A]

/-! ### The basis of `V ⊗ V` -/

/-- The basis `e_a ⊗ e_b`. -/
noncomputable def bb (n : ℕ) (A : Type*) [CommRing A] :
    Module.Basis (Fin (n + 1) × Fin (n + 1)) A (Vn n A ⊗[A] Vn n A) := (vb n A).tensorProduct (vb n A)

lemma bb_apply (a b : Fin (n + 1)) : bb n A (a, b) = ve a ⊗ₜ ve b := by
  rw [bb, Module.Basis.tensorProduct_apply, vb_apply, vb_apply]

lemma bb_ext {Q : Type*} [AddCommGroup Q] [Module A Q] {f g : Vn n A ⊗[A] Vn n A →ₗ[A] Q}
    (h : ∀ a b, f (ve a ⊗ₜ ve b) = g (ve a ⊗ₜ ve b)) : f = g :=
  (bb n A).ext fun p => by rw [bb_apply]; exact h p.1 p.2

variable (q : Aˣ)

lemma vv_E (i : Fin n) (a b : Fin (n + 1)) : (tensPair (vec n q) (vec n q)).E i (ve a ⊗ₜ ve b) =
    (if a = i.succ then ((vecKap q i b : Aˣ) : A) • ve i.castSucc ⊗ₜ[A] ve b else 0) +
      if b = i.succ then ve a ⊗ₜ[A] ve i.castSucc else 0 := by
  rw [tensor_E, vec_E_ve, vec_E_ve, vec_Kz_ve, zpow_one, tmul_smul]
  split_ifs <;> simp

lemma vv_F (i : Fin n) (a b : Fin (n + 1)) : (tensPair (vec n q) (vec n q)).F i (ve a ⊗ₜ ve b) =
    (if a = i.castSucc then ve i.succ ⊗ₜ[A] ve b else 0) +
      if b = i.castSucc then (((vecKap q i a)⁻¹ : Aˣ) : A) • ve a ⊗ₜ[A] ve i.succ else 0 := by
  rw [tensor_F, vec_F_ve, vec_F_ve, vec_Kz_ve, zpow_neg_one, ← smul_tmul']
  split_ifs <;> simp

lemma vv_P (μ : Fin n → ℤ) (a b : Fin (n + 1)) : (tensPair (vec n q) (vec n q)).P μ (ve a ⊗ₜ ve b) =
    if μ = vwt a + vwt b then ve (A := A) a ⊗ₜ[A] ve b else 0 :=
  tensor_P _ _ _ _ (vec_P_ve a) (vec_P_ve b)

/-! ### The crossing -/

/-- `σ (e_a ⊗ e_b)`. -/
noncomputable def sigv (a b : Fin (n + 1)) : Vn n A ⊗[A] Vn n A :=
  if a = b then (q : A) • ve a ⊗ₜ ve b
  else if b < a then ve b ⊗ₜ ve a + ((q : A) - ((q⁻¹ : Aˣ) : A)) • ve a ⊗ₜ ve b
  else ve b ⊗ₜ ve a

/-- **The crossing** of two strands. -/
noncomputable def sig (n : ℕ) (q : Aˣ) : Module.End A (Vn n A ⊗[A] Vn n A) :=
  (bb n A).constr A fun p => sigv q p.1 p.2

lemma sig_ve (a b : Fin (n + 1)) : sig n q (ve a ⊗ₜ ve b) = sigv q a b := by
  rw [← bb_apply, sig, Module.Basis.constr_basis]

lemma sigv_self (a : Fin (n + 1)) : sigv q a a = (q : A) • ve a ⊗ₜ ve a := if_pos rfl

lemma sigv_lt {a b : Fin (n + 1)} (h : a < b) : sigv q a b = ve (A := A) b ⊗ₜ ve a := by
  rw [sigv, if_neg h.ne, if_neg h.not_gt]

lemma sigv_gt {a b : Fin (n + 1)} (h : b < a) :
    sigv q a b = ve b ⊗ₜ ve a + ((q : A) - ((q⁻¹ : Aˣ) : A)) • ve a ⊗ₜ ve b := by
  rw [sigv, if_neg h.ne', if_pos h]

/-- `σ² = (q − q⁻¹) σ + 1`. -/
theorem sig_sq : sig n q ∘ₗ sig n q = ((q : A) - ((q⁻¹ : Aˣ) : A)) • sig n q + LinearMap.id := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  refine bb_ext fun a b => ?_
  rw [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply, sig_ve]
  rcases lt_trichotomy a b with h | rfl | h
  · rw [sigv_lt q h, sig_ve, sigv_gt q h]; exact add_comm _ _
  · rw [sigv_self, map_smul, sig_ve, sigv_self]
    match_scalars; linear_combination hq
  · rw [sigv_gt q h, map_add, map_smul, sig_ve, sig_ve, sigv_lt q h, sigv_gt q h]; exact add_comm _ _

lemma order_other {i : Fin n} {b : Fin (n + 1)} (h1 : b ≠ i.castSucc) (h2 : b ≠ i.succ) :
    (b < i.castSucc ∧ b < i.succ) ∨ (i.castSucc < b ∧ i.succ < b) := by
  simp only [ne_eq, Fin.ext_iff, Fin.lt_def, Fin.coe_castSucc, Fin.val_succ] at *
  omega

/-- The crossing commutes with the quantum group. -/
theorem intertwines_sig : Intertwines (tensPair (vec n q) (vec n q)) (tensPair (vec n q) (vec n q)) (sig n q) := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  refine ⟨fun i => LinearMap.congr_fun (f := sig n q ∘ₗ (tensPair (vec n q) (vec n q)).E i)
      (g := (tensPair (vec n q) (vec n q)).E i ∘ₗ sig n q) (bb_ext fun a b => ?_),
    fun i => LinearMap.congr_fun (f := sig n q ∘ₗ (tensPair (vec n q) (vec n q)).F i)
      (g := (tensPair (vec n q) (vec n q)).F i ∘ₗ sig n q) (bb_ext fun a b => ?_),
    fun μ => LinearMap.congr_fun (f := sig n q ∘ₗ (tensPair (vec n q) (vec n q)).P μ)
      (g := (tensPair (vec n q) (vec n q)).P μ ∘ₗ sig n q) (bb_ext fun a b => ?_)⟩ <;>
    rw [LinearMap.comp_apply, LinearMap.comp_apply, sig_ve]
  · have hcs := cs_ne_su i
    have hlt := clt i
    rw [vv_E]
    by_cases ha : a = i.succ
    · subst ha
      by_cases hb : b = i.succ
      · subst hb
        simp only [if_true, sigv_self, map_add, map_smul, sig_ve, vv_E, kap_succ, sigv_lt q hlt, sigv_gt q hlt]
        match_scalars <;> first | ring1 | linear_combination hq | linear_combination -hq
      by_cases hb' : b = i.castSucc
      · subst hb'
        simp only [if_true, if_neg hcs, add_zero, map_add, map_smul, sig_ve, vv_E, kap_castSucc, sigv_self,
          sigv_gt q hlt, zero_add]
        match_scalars; linear_combination hq
      · rcases order_other hb' hb with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · simp [sig_ve, vv_E, kap_of_ne q i hb' hb, sigv_gt q h1, sigv_gt q h2, hb]
        · simp [sig_ve, vv_E, kap_of_ne q i hb' hb, sigv_lt q h1, sigv_lt q h2, hb]
    · by_cases hb : b = i.succ
      · subst hb
        by_cases ha' : a = i.castSucc
        · subst ha'
          simp [sig_ve, vv_E, kap_castSucc, sigv_self, sigv_lt q hlt, hcs]
        · rcases order_other ha' ha with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · simp [sig_ve, vv_E, kap_of_ne q i ha' ha, sigv_lt q h1, sigv_lt q h2, ha]
          · simp [sig_ve, vv_E, kap_of_ne q i ha' ha, sigv_gt q h1, sigv_gt q h2, ha]
      · rw [if_neg ha, if_neg hb, add_zero, map_zero, sigv]
        split_ifs <;> simp [vv_E, ha, hb]
  · have hcs := cs_ne_su i
    have hlt := clt i
    rw [vv_F]
    by_cases ha : a = i.castSucc
    · subst ha
      by_cases hb : b = i.castSucc
      · subst hb
        simp only [if_true, sigv_self, map_add, map_smul, sig_ve, vv_F, kap_castSucc, sigv_lt q hlt, sigv_gt q hlt]
        match_scalars <;> first | ring1 | linear_combination hq | linear_combination -hq
      by_cases hb' : b = i.succ
      · subst hb'
        simp [sig_ve, vv_F, kap_succ, sigv_self, sigv_lt q hlt, hcs.symm]
      · rcases order_other hb hb' with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · simp [sig_ve, vv_F, kap_of_ne q i hb hb', sigv_gt q h1, sigv_gt q h2, hb]
        · simp [sig_ve, vv_F, kap_of_ne q i hb hb', sigv_lt q h1, sigv_lt q h2, hb]
    · by_cases hb : b = i.castSucc
      · subst hb
        by_cases ha' : a = i.succ
        · subst ha'
          simp only [if_true, if_neg hcs.symm, zero_add, add_zero, map_add, map_smul, sig_ve, vv_F, kap_succ, inv_inv,
            sigv_self, sigv_gt q hlt]
          match_scalars; linear_combination hq
        · rcases order_other ha ha' with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · simp [sig_ve, vv_F, kap_of_ne q i ha ha', sigv_lt q h1, sigv_lt q h2, ha]
          · simp [sig_ve, vv_F, kap_of_ne q i ha ha', sigv_gt q h1, sigv_gt q h2, ha]
      · rw [if_neg ha, if_neg hb, add_zero, map_zero, sigv]
        split_ifs <;> simp [vv_F, ha, hb]
  · rw [vv_P, sigv]
    split_ifs <;> simp only [map_add, map_smul, map_zero, sig_ve, sigv, vv_P] <;> split_ifs <;> simp_all [add_comm]

/-- The inverse crossing `σ − (q − q⁻¹)`. -/
noncomputable def sigInv (n : ℕ) (q : Aˣ) : Module.End A (Vn n A ⊗[A] Vn n A) :=
  sig n q - ((q : A) - ((q⁻¹ : Aˣ) : A)) • LinearMap.id

theorem sig_mul_sigInv : sig n q * sigInv n q = 1 := LinearMap.ext fun x => by
  have h : sig n q (sig n q x) = _ := LinearMap.congr_fun (sig_sq q) x
  change sig n q (sig n q x - ((q : A) - ((q⁻¹ : Aˣ) : A)) • x) = x
  rw [map_sub, map_smul, h]
  exact add_sub_cancel_left _ _

theorem sigInv_mul_sig : sigInv n q * sig n q = 1 := LinearMap.ext fun x => by
  have h : sig n q (sig n q x) = _ := LinearMap.congr_fun (sig_sq q) x
  change sig n q (sig n q x) - ((q : A) - ((q⁻¹ : Aˣ) : A)) • sig n q x = x
  rw [h]
  exact add_sub_cancel_left _ _

/-! ### The commutant -/

/-- A vector of the weight of `e_0 ⊗ e_n`. -/
lemma eq_of_weight {t : Vn n A ⊗[A] Vn n A} {c d : Fin (n + 1)} (hcd : c ≠ d)
    (h : (tensPair (vec n q) (vec n q)).P (vwt c + vwt d) t = t) :
    t = (bb n A).repr t (c, d) • ve c ⊗ₜ[A] ve d + (bb n A).repr t (d, c) • ve d ⊗ₜ[A] ve c := by
  have h1 : ∀ p : Fin (n + 1) × Fin (n + 1), ¬(p = (c, d) ∨ p = (d, c)) → (bb n A).repr t p = 0 := fun p hp => by
    have h2 : (bb n A).coord p ∘ₗ (tensPair (vec n q) (vec n q)).P (vwt c + vwt d) = 0 := bb_ext fun a b => by
      rw [LinearMap.comp_apply, vv_P]
      split_ifs with h3
      · rw [← bb_apply, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply, if_neg]
        · rfl
        · rintro rfl
          rcases vwt_add h3 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact hp (Or.inl rfl)
          · exact hp (Or.inr rfl)
      · rw [map_zero]; rfl
    have h3 := LinearMap.congr_fun h2 t
    rwa [LinearMap.comp_apply, h] at h3
  conv_lhs => rw [← (bb n A).sum_repr t]
  rw [Finset.sum_eq_add_of_mem (c, d) (d, c) (Finset.mem_univ _) (Finset.mem_univ _)
    (fun h => hcd (Prod.ext_iff.1 h).1) fun p _ hp => by
      rw [h1 p (by rintro (h | h); exacts [hp.1 h, hp.2 h]), zero_smul], bb_apply, bb_apply]

lemma vv_ext {Q : Type*} [AddCommGroup Q] [Module A Q]
    {τ : QWt q (cartanA n) (fun _ => 1) (Module.End A Q)} {f g : Vn n A ⊗[A] Vn n A →ₗ[A] Q}
    (hf : Intertwines (tensPair (vec n q) (vec n q)) τ f) (hg : Intertwines (tensPair (vec n q) (vec n q)) τ g)
    (h : f (ve 0 ⊗ₜ ve (Fin.last n)) = g (ve 0 ⊗ₜ ve (Fin.last n))) : f = g :=
  ext_cyclic (vec_E_zero (q := q)) (fun _ hT => vec_gen_F hT.F) (fun _ => vec_gen_E) hf hg h

/-- **The commutant.** The maps `V ⊗ V → V ⊗ V` that commute with every `E_i` and `F_i` and preserve weights are the
`α + β σ`. -/
theorem commutant (hn : n ≠ 0) {T : Module.End A (Vn n A ⊗[A] Vn n A)}
    (hT : Intertwines (tensPair (vec n q) (vec n q)) (tensPair (vec n q) (vec n q)) T) :
    ∃! p : A × A, T = p.1 • LinearMap.id + p.2 • sig n q := by
  have hne := zero_ne_last hn
  have hs : sig n q (ve 0 ⊗ₜ ve (Fin.last n)) = ve (A := A) (Fin.last n) ⊗ₜ ve 0 := by
    rw [sig_ve, sigv_lt q (lt_of_le_of_ne (Fin.zero_le _) hne)]
  have h1 := hT.P (vwt 0 + vwt (Fin.last n)) (ve 0 ⊗ₜ ve (Fin.last n))
  rw [vv_P, if_pos rfl] at h1
  refine ⟨((bb n A).repr (T (ve 0 ⊗ₜ ve (Fin.last n))) (0, Fin.last n),
    (bb n A).repr (T (ve 0 ⊗ₜ ve (Fin.last n))) (Fin.last n, 0)), vv_ext q hT
      ((Intertwines.id.smul _).add ((intertwines_sig q).smul _)) ?_, ?_⟩
  · rw [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, hs, LinearMap.id_apply]
    exact eq_of_weight q hne h1.symm
  · rintro ⟨x, y⟩ h
    have h2 : T (ve 0 ⊗ₜ ve (Fin.last n)) = x • bb n A (0, Fin.last n) + y • bb n A (Fin.last n, 0) := by
      rw [h, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, hs, bb_apply, bb_apply]; rfl
    rw [h2]
    simp [hne, hne.symm]

/-! ### Closing a strand -/

lemma P_eb (μ : Fin n → ℤ) (a b : Fin (n + 1)) :
    (vecVecDual n q).P μ (eb a b) = if μ = vwt a - vwt b then eb (A := A) a b else 0 := by
  have h2 := LinearMap.congr_fun ((vecVecDual (A := A) n q).P_mul μ (vwt a - vwt b)) (eb a b)
  rw [Module.End.mul_apply, eb, tensor_P_basis] at h2
  rw [eb, h2]
  split_ifs with h
  · rw [h, tensor_P_basis]
  · rfl

/-- `r ↦ r cup`. -/
lemma intertwines_coev : Intertwines (triv n q) (vecVecDual n q)
    (LinearMap.toSpanSingleton A (VV n A) (cup n A)) := by
  refine ⟨fun i x => ?_, fun i x => ?_, fun μ x => ?_⟩
  · rw [LinearMap.toSpanSingleton_apply, LinearMap.toSpanSingleton_apply, map_smul, E_cup, smul_zero]
    exact zero_smul A _
  · rw [LinearMap.toSpanSingleton_apply, LinearMap.toSpanSingleton_apply, map_smul, F_cup, smul_zero]
    exact zero_smul A _
  · rw [LinearMap.toSpanSingleton_apply, LinearMap.toSpanSingleton_apply, map_smul, cup, map_sum,
      Finset.sum_congr rfl fun a _ => P_eb q μ a a]
    change ((if μ = 0 then (1 : Module.End A A) else 0) x) • _ = _
    simp only [sub_self]
    split_ifs <;> simp

/-- `v ↦ ∑_a T (v ⊗ e_a) ⊗ f_a`: the second strand of `T` is bent up. -/
noncomputable def emit (T : Module.End A (Vn n A ⊗[A] Vn n A)) : Vn n A →ₗ[A] Vn n A ⊗[A] VV n A :=
  (TensorProduct.assoc A (Vn n A) (Vn n A) (Module.Dual A (Vn n A))).toLinearMap ∘ₗ
    TensorProduct.map T LinearMap.id ∘ₗ
      (TensorProduct.assoc A (Vn n A) (Vn n A) (Module.Dual A (Vn n A))).symm.toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id (LinearMap.toSpanSingleton A (VV n A) (cup n A)) ∘ₗ
          (TensorProduct.rid A (Vn n A)).symm.toLinearMap

lemma emit_apply (T : Module.End A (Vn n A ⊗[A] Vn n A)) (v : Vn n A) :
    emit T v = ∑ a, TensorProduct.assoc A _ _ _ (T (v ⊗ₜ ve a) ⊗ₜ vf a) := by
  simp only [emit, LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.rid_symm_apply, TensorProduct.map_tmul,
    LinearMap.id_apply, LinearMap.toSpanSingleton_apply, one_smul, cup, tmul_sum, map_sum, eb,
    TensorProduct.assoc_symm_tmul]

lemma intertwines_emit {T : Module.End A (Vn n A ⊗[A] Vn n A)}
    (hT : Intertwines (tensPair (vec n q) (vec n q)) (tensPair (vec n q) (vec n q)) T) :
    Intertwines (vec n q) (tensPair (vec n q) (vecVecDual n q)) (emit T) := by
  have h1 := (intertwines_rid' q (vec (A := A) n q)).symm
  have h2 := Intertwines.map cartanA_symm cartanA_diag cartanA_off (Intertwines.id (ρ := vec (A := A) n q))
    (intertwines_coev (n := n) (A := A) q)
  have h3 := (intertwines_assoc (ρ := vec (A := A) n q) (σ := vec n q) (τ := vecDual n q) cartanA_symm cartanA_diag
    cartanA_off).symm
  have h4 := Intertwines.map cartanA_symm cartanA_diag cartanA_off hT (Intertwines.id (ρ := vecDual (A := A) n q))
  have h5 := intertwines_assoc (ρ := vec (A := A) n q) (σ := vec n q) (τ := vecDual n q) cartanA_symm cartanA_diag
    cartanA_off
  exact (((h1.comp h2).comp h3).comp h4).comp h5

/-- `x ⊗ z ↦ qtr z • x`. -/
noncomputable def capR (n : ℕ) (q : Aˣ) : Vn n A ⊗[A] VV n A →ₗ[A] Vn n A :=
  (TensorProduct.rid A (Vn n A)).toLinearMap ∘ₗ TensorProduct.map LinearMap.id (qtr q)

lemma capR_tmul (x : Vn n A) (z : VV n A) : capR n q (x ⊗ₜ z) = qtr q z • x := by simp [capR]

lemma intertwines_capR : Intertwines (tensPair (vec n q) (vecVecDual n q)) (vec (A := A) n q) (capR n q) :=
  (Intertwines.map _ _ _ Intertwines.id (intertwines_qtr q)).comp (intertwines_rid' q _)

/-- The second strand of `α + β σ` closed: `α [N] + β q^N`. -/
theorem capR_emit (x y : A) (v : Vn n A) :
    capR n q (emit (x • LinearMap.id + y • sig n q) v) = (x * qInt q (n + 1) + y * (q : A) ^ (n + 1)) • v := by
  have h0 : capR n q (emit (x • LinearMap.id + y • sig n q) (ve 0)) =
      (x * qInt q (n + 1) + y * (q : A) ^ (n + 1)) • ve 0 := by
    have h1 : ∀ a : Fin (n + 1), capR n q (TensorProduct.assoc A _ _ _ (((x • LinearMap.id + y • sig n q :
        Module.End A (Vn n A ⊗[A] Vn n A)) (ve 0 ⊗ₜ ve a)) ⊗ₜ vf a)) =
        (x * ((mu q a : Aˣ) : A)) • ve 0 + if a = 0 then (y * (q : A) ^ (n + 1)) • ve 0 else 0 := fun a => by
      rw [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.id_apply, sig_ve]
      by_cases ha : a = 0
      · subst ha
        rw [sigv_self, if_pos rfl]
        simp only [add_tmul, ← smul_tmul', LinearEquiv.map_add, LinearEquiv.map_smul, LinearMap.map_add,
          LinearMap.map_smul, TensorProduct.assoc_tmul, capR_tmul]
        rw [show ve (A := A) (0 : Fin (n + 1)) ⊗ₜ[A] vf (A := A) 0 = eb 0 0 from rfl, qtr_eb, if_pos rfl]
        have h2 : ((mu q (0 : Fin (n + 1)) : Aˣ) : A) = (q : A) ^ n := by simp [mu]
        rw [h2]
        match_scalars; ring1
      · rw [sigv_lt q (Fin.pos_of_ne_zero ha), if_neg ha]
        simp only [add_tmul, ← smul_tmul', LinearEquiv.map_add, LinearEquiv.map_smul, LinearMap.map_add,
          LinearMap.map_smul, TensorProduct.assoc_tmul, capR_tmul]
        rw [show ve (A := A) a ⊗ₜ[A] vf (A := A) a = eb a a from rfl,
          show ve (A := A) (0 : Fin (n + 1)) ⊗ₜ[A] vf (A := A) a = eb 0 a from rfl, qtr_eb, qtr_eb, if_pos rfl,
          if_neg (Ne.symm ha), zero_smul, smul_zero, add_zero, smul_smul, add_zero]
    have h2 : ∑ a : Fin (n + 1), ((mu q a : Aˣ) : A) = qInt q (n + 1) := by
      rw [← qtr_cup, cup, map_sum]
      exact Finset.sum_congr rfl fun a _ => ((qtr_eb q a a).trans (if_pos rfl)).symm
    rw [emit_apply, map_sum, Finset.sum_congr rfl fun a _ => h1 a, Finset.sum_add_distrib, Finset.sum_ite_eq',
      if_pos (Finset.mem_univ _), ← Finset.sum_smul, ← Finset.mul_sum, ← add_smul, h2]
  have h1 : Intertwines (vec (A := A) n q) (vec n q) (capR n q ∘ₗ emit (x • LinearMap.id + y • sig n q)) :=
    (intertwines_emit q ((Intertwines.id.smul x).add ((intertwines_sig q).smul y))).comp (intertwines_capR q)
  have h2 : LinearMap.ker (capR n q ∘ₗ emit (x • LinearMap.id + y • sig n q) -
      (x * qInt q (n + 1) + y * (q : A) ^ (n + 1)) • LinearMap.id) = ⊤ := by
    refine vec_gen_F (q := q) (fun i z hz => ?_) ?_
    · rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero] at hz ⊢
      rw [h1.F, hz, LinearMap.smul_apply, LinearMap.smul_apply, map_smul]; rfl
    · rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]; exact h0
  exact LinearMap.congr_fun (sub_eq_zero.1 (LinearMap.ker_eq_top.1 h2)) v

/-! ### Octet exchange -/

/-- **An exchange**: the first strand emits an octet by `em` and the second absorbs it by `ab`. -/
noncomputable def exchange (em : Vn n A →ₗ[A] Vn n A ⊗[A] Oct n q) (ab : Oct n q ⊗[A] Vn n A →ₗ[A] Vn n A) :
    Module.End A (Vn n A ⊗[A] Vn n A) :=
  TensorProduct.map LinearMap.id ab ∘ₗ (TensorProduct.assoc A (Vn n A) (Oct n q) (Vn n A)).toLinearMap ∘ₗ
    TensorProduct.map em LinearMap.id

/-- `T` is an exchange of one octet, by maps of modules. -/
def IsExchange (T : Module.End A (Vn n A ⊗[A] Vn n A)) : Prop :=
  ∃ em ab, Intertwines (vec n q) (tensPair (vec n q) (octet n q)) em ∧
    Intertwines (tensPair (octet n q) (vec n q)) (vec n q) ab ∧ T = exchange q em ab

variable {q}

lemma intertwines_exchange {em : Vn n A →ₗ[A] Vn n A ⊗[A] Oct n q} {ab : Oct n q ⊗[A] Vn n A →ₗ[A] Vn n A}
    (h1 : Intertwines (vec n q) (tensPair (vec n q) (octet n q)) em)
    (h2 : Intertwines (tensPair (octet n q) (vec n q)) (vec n q) ab) :
    Intertwines (tensPair (vec n q) (vec n q)) (tensPair (vec n q) (vec n q)) (exchange q em ab) :=
  ((Intertwines.map _ _ _ h1 Intertwines.id).comp (intertwines_assoc _ _ _)).comp (Intertwines.map _ _ _ Intertwines.id h2)

variable (q)

/-- `z = ∑_a pairing (z ⊗ e_a) ⊗ f_a`. -/
lemma sum_pairing (z : VV n A) : ∑ a, pairing n A (z ⊗ₜ ve a) ⊗ₜ[A] vf a = z := by
  have h : (∑ a, ((TensorProduct.mk A (Vn n A) (Module.Dual A (Vn n A))).flip (vf a) ∘ₗ pairing n A ∘ₗ
      (TensorProduct.mk A (VV n A) (Vn n A)).flip (ve a))) = LinearMap.id := hom_ext fun c d => by
    rw [LinearMap.sum_apply, Finset.sum_eq_single d]
    · simp [eb, vf_apply, ve]
    · intro a _ ha; simp [eb, vf_apply, ve, ha.symm]
    · exact fun h => absurd (Finset.mem_univ _) h
  have h1 := LinearMap.congr_fun h z
  rw [LinearMap.sum_apply] at h1
  exact h1

/-- Bending the second strand of an exchange up gives back the emission. -/
lemma emit_exchange (em : Vn n A →ₗ[A] Vn n A ⊗[A] Oct n q) (v : Vn n A) :
    emit (exchange q em (absorb n q)) v = TensorProduct.map LinearMap.id (Oct n q).subtype (em v) := by
  rw [emit_apply]
  have h : ∀ t : Vn n A ⊗[A] Oct n q, ∑ a, TensorProduct.assoc A _ _ _ ((TensorProduct.map LinearMap.id (absorb n q)
      (TensorProduct.assoc A (Vn n A) (Oct n q) (Vn n A) (t ⊗ₜ ve a))) ⊗ₜ vf a) =
      TensorProduct.map LinearMap.id (Oct n q).subtype t := fun t => by
    induction t using TensorProduct.induction_on with
    | zero => simp only [zero_tmul, LinearEquiv.map_zero, LinearMap.map_zero, Finset.sum_const_zero]
    | tmul x o =>
      simp only [TensorProduct.assoc_tmul, TensorProduct.map_tmul, LinearMap.id_apply, ← tmul_sum]
      congr 1
      exact sum_pairing (o : VV n A)
    | add t t' h h' => simp only [add_tmul, LinearEquiv.map_add, LinearMap.map_add, Finset.sum_add_distrib, h, h']
  exact h (em v)

/-- Absorbing the bent strand gives back the operator. -/
lemma pairing_emit (T : Module.End A (Vn n A ⊗[A] Vn n A)) (v w : Vn n A) :
    TensorProduct.map LinearMap.id (pairing n A) (TensorProduct.assoc A _ _ _ (emit T v ⊗ₜ w)) = T (v ⊗ₜ w) := by
  have h : ∀ (t : Vn n A ⊗[A] Vn n A) (a : Fin (n + 1)), TensorProduct.map LinearMap.id (pairing n A)
      (TensorProduct.assoc A _ _ _ (TensorProduct.assoc A _ _ _ (t ⊗ₜ vf a) ⊗ₜ w)) = w a • t := fun t a => by
    induction t using TensorProduct.induction_on with
    | zero => simp only [zero_tmul, LinearEquiv.map_zero, LinearMap.map_zero, smul_zero]
    | tmul x y => simp [vf_apply]
    | add t t' h h' => simp only [add_tmul, LinearEquiv.map_add, LinearMap.map_add, smul_add, h, h']
  rw [emit_apply, sum_tmul, map_sum, map_sum, Finset.sum_congr rfl fun a _ => h _ a]
  simp only [← map_smul, ← tmul_smul]
  rw [← map_sum, ← tmul_sum]
  congr 2
  funext c
  simp [ve, Pi.single_apply]

/-- **The exchange operator** `q^N − [N] σ`. -/
noncomputable def xchg (n : ℕ) (q : Aˣ) : Module.End A (Vn n A ⊗[A] Vn n A) :=
  (q : A) ^ (n + 1) • LinearMap.id + (-qInt q (n + 1)) • sig n q

/-- A linear projection to the octet along `e_0 ⊗ f_0`. -/
noncomputable def retr (n : ℕ) (q : Aˣ) : VV n A →ₗ[A] Oct n q :=
  LinearMap.codRestrict _ (LinearMap.id - ((((mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A) • qtr q).smulRight (eb 0 0)) fun z => by
    refine LinearMap.mem_ker.2 ?_
    change qtr q (z - ((((mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A) * qtr q z) • eb 0 0) = 0
    rw [LinearMap.map_sub, LinearMap.map_smul, qtr_eb, if_pos rfl, smul_eq_mul, mul_right_comm, Units.inv_mul, one_mul,
      sub_self]

lemma subtype_retr (t : Vn n A ⊗[A] VV n A) (h : capR n q t = 0) :
    TensorProduct.map LinearMap.id (Oct n q).subtype (TensorProduct.map LinearMap.id (retr n q) t) = t := by
  have h1 : ∀ t : Vn n A ⊗[A] VV n A,
      TensorProduct.map LinearMap.id (Oct n q).subtype (TensorProduct.map LinearMap.id (retr n q) t) =
        t - (((mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A) • capR n q t ⊗ₜ eb 0 0 := fun t => by
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul x z =>
      rw [TensorProduct.map_tmul, TensorProduct.map_tmul, capR_tmul, LinearMap.id_apply, LinearMap.id_apply]
      change x ⊗ₜ[A] (z - ((((mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A) * qtr q z) • eb 0 0) = _
      rw [tmul_sub, tmul_smul, ← smul_tmul', smul_smul]
    | add t t' h h' => rw [map_add, map_add, map_add, h, h', add_tmul, smul_add]; abel
  rw [h1, h]; simp

lemma retr_subtype : retr n q ∘ₗ (Oct n q).subtype = LinearMap.id := LinearMap.ext fun x => Subtype.ext <| by
  change (x : VV n A) - ((((mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A) * qtr q (x : VV n A)) • eb 0 0 = (x : VV n A)
  rw [LinearMap.mem_ker.1 x.2, mul_zero, zero_smul, sub_zero]

/-- `xchg` is an exchange. -/
theorem isExchange_smul_xchg (r : A) : IsExchange q (r • xchg n q) := by
  have h0 : Intertwines (tensPair (vec (A := A) n q) (vec n q)) (tensPair (vec n q) (vec n q)) (xchg n q) :=
    (Intertwines.id.smul _).add ((intertwines_sig q).smul _)
  let em : Vn n A →ₗ[A] Vn n A ⊗[A] Oct n q := TensorProduct.map LinearMap.id (retr n q) ∘ₗ emit (xchg n q)
  have h1 : TensorProduct.map LinearMap.id (Oct n q).subtype ∘ₗ em = emit (xchg n q) := LinearMap.ext fun v =>
    subtype_retr q _ (by rw [xchg, capR_emit]; rw [show (q : A) ^ (n + 1) * qInt q (n + 1) +
      -qInt q (n + 1) * (q : A) ^ (n + 1) = 0 by ring, zero_smul])
  have hinj : Function.Injective (TensorProduct.map (LinearMap.id (R := A) (M := Vn n A)) (Oct n q).subtype) :=
    Function.LeftInverse.injective (g := TensorProduct.map LinearMap.id (retr n q)) fun t => by
      rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, retr_subtype, LinearMap.id_comp, TensorProduct.map_id,
        LinearMap.id_apply]
  refine ⟨em, r • absorb n q, Intertwines.of_comp (Intertwines.map _ _ _ Intertwines.id (intertwines_octet q)) hinj ?_,
    (intertwines_absorb q).smul r, ?_⟩
  · rw [h1]; exact intertwines_emit q h0
  · have h2 : exchange q em (absorb n q) = xchg n q := TensorProduct.ext' fun v w => by
      have h3 : ∀ (t : Vn n A ⊗[A] Oct n q), TensorProduct.map LinearMap.id (absorb n q)
          (TensorProduct.assoc A (Vn n A) (Oct n q) (Vn n A) (t ⊗ₜ w)) = TensorProduct.map LinearMap.id (pairing n A)
            (TensorProduct.assoc A _ _ _ (TensorProduct.map LinearMap.id (Oct n q).subtype t ⊗ₜ w)) := fun t => by
        induction t using TensorProduct.induction_on with
        | zero => simp only [zero_tmul, LinearEquiv.map_zero, LinearMap.map_zero]
        | tmul x o => rfl
        | add t t' h h' => simp only [add_tmul, LinearEquiv.map_add, LinearMap.map_add, h, h']
      rw [← pairing_emit (xchg n q) v w, ← h1]
      exact h3 (em v)
    rw [← h2, exchange, exchange, TensorProduct.map_smul_right, LinearMap.smul_comp]

/-- **Octet exchange.** The operators on two strands in which the first strand emits an octet and the second absorbs it
are exactly the multiples of `q^N − [N] σ`. -/
theorem exchange_iff (hn : n ≠ 0) (hu : n = 1 → IsUnit ((q : A) + ((q⁻¹ : Aˣ) : A)))
    (T : Module.End A (Vn n A ⊗[A] Vn n A)) : IsExchange q T ↔ ∃ r : A, T = r • xchg n q := by
  refine ⟨?_, fun ⟨r, hr⟩ => hr ▸ isExchange_smul_xchg q r⟩
  rintro ⟨em, ab, hem, hab, rfl⟩
  obtain ⟨r, rfl, -⟩ := absorb_unique q hn hu hab
  obtain ⟨⟨x, y⟩, hxy, -⟩ := commutant q hn (intertwines_exchange hem (intertwines_absorb q))
  have h1 : capR n q (emit (exchange q em (absorb n q)) (ve 0)) = 0 := by
    rw [emit_exchange]
    generalize em (ve 0) = t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul v o => rw [TensorProduct.map_tmul, capR_tmul, Submodule.subtype_apply, LinearMap.mem_ker.1 o.2, zero_smul]
    | add t t' h h' => rw [map_add, map_add, h, h', add_zero]
  rw [hxy, capR_emit] at h1
  have h2 : x * qInt q (n + 1) + y * (q : A) ^ (n + 1) = 0 := by
    have := congrFun h1 0
    simpa [ve] using this
  have hq : (q : A) ^ (n + 1) * ((q⁻¹ : Aˣ) : A) ^ (n + 1) = 1 := by rw [← mul_pow, Units.mul_inv, one_pow]
  refine ⟨r * (x * ((q⁻¹ : Aˣ) : A) ^ (n + 1)), ?_⟩
  have h3 : exchange q em (r • absorb n q) = r • exchange q em (absorb n q) := by
    rw [exchange, exchange, TensorProduct.map_smul_right, LinearMap.smul_comp]
  rw [h3, hxy, xchg]
  refine LinearMap.ext fun t => ?_
  simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply]
  match_scalars
  · linear_combination -(r * x) * hq
  · linear_combination -(r * y) * hq + r * ((q⁻¹ : Aˣ) : A) ^ (n + 1) * h2

/-- The scale `r` in `exchange_iff` is unique. -/
theorem smul_xchg_injective (hn : n ≠ 0) : Function.Injective fun r : A => r • xchg n q := fun r s h => by
  have h1 : ∀ r : A, r • xchg n q = (r * (q : A) ^ (n + 1)) • LinearMap.id + (r * -qInt q (n + 1)) • sig n q :=
    fun r => by rw [xchg, smul_add, smul_smul, smul_smul]
  have h2 := (commutant q hn (T := r • xchg n q) (by
    rw [h1]; exact (Intertwines.id.smul _).add ((intertwines_sig q).smul _))).unique (y₁ := (_, _)) (y₂ := (_, _))
      (h1 r) (h.trans (h1 s))
  exact (q.isUnit.pow (n + 1)).mul_right_cancel (Prod.ext_iff.1 h2).1

/-! ### The crossing identity -/

/-- `[N] σ = q^N − xchg`. -/
theorem qInt_smul_sig : (qInt q (n + 1) : A) • sig n q = (q : A) ^ (n + 1) • LinearMap.id - xchg n q := LinearMap.ext fun t => by
  simp only [xchg, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply]
  module

/-- `[N] σ⁻¹ = q^{−N} − xchg`. -/
theorem qInt_smul_sigInv :
    (qInt q (n + 1) : A) • sigInv n q = ((q⁻¹ : Aˣ) : A) ^ (n + 1) • LinearMap.id - xchg n q := LinearMap.ext fun t => by
  simp only [xchg, sigInv, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply]
  match_scalars
  · ring
  · linear_combination -sub_mul_qInt q (n + 1)

variable {q} {ν : A} (hν : ν * qInt q (n + 1) = 1)
include hν

/-- With `[N]` a unit, `xchg/[N] = (q − σ) − [N−1]/[N]`. -/
theorem smul_xchg_eq :
    ν • xchg n q = ((q : A) • LinearMap.id - sig n q) - (ν * qInt q n) • LinearMap.id := by
  have h1 : (q : A) ^ (n + 1) = (q : A) * qInt q (n + 1) - qInt q n := by
    rw [qInt_succ]; linear_combination -qInt q n * q.mul_inv
  refine LinearMap.ext fun t => ?_
  simp only [xchg, h1, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply]
  match_scalars
  · linear_combination (q : A) * hν
  · linear_combination -hν

/-- **The crossing** is `q^N/[N]` minus one octet exchange. -/
theorem sig_eq : sig n q = (ν * (q : A) ^ (n + 1)) • LinearMap.id - ν • xchg n q := LinearMap.ext fun t => by
  have h : (qInt q (n + 1) : A) • sig n q t = (q : A) ^ (n + 1) • t - xchg n q t :=
    LinearMap.congr_fun (qInt_smul_sig q) t
  change _ = (ν * (q : A) ^ (n + 1)) • t - ν • xchg n q t
  rw [mul_smul]
  refine Eq.trans ?_ (smul_sub ν _ _)
  rw [← h, smul_smul, hν, one_smul]

/-- **The inverse crossing** is `q^{−N}/[N]` minus the same octet exchange. -/
theorem sigInv_eq : sigInv n q = (ν * ((q⁻¹ : Aˣ) : A) ^ (n + 1)) • LinearMap.id - ν • xchg n q := LinearMap.ext fun t => by
  have h : (qInt q (n + 1) : A) • sigInv n q t = ((q⁻¹ : Aˣ) : A) ^ (n + 1) • t - xchg n q t :=
    LinearMap.congr_fun (qInt_smul_sigInv q) t
  change _ = (ν * ((q⁻¹ : Aˣ) : A) ^ (n + 1)) • t - ν • xchg n q t
  rw [mul_smul]
  refine Eq.trans ?_ (smul_sub ν _ _)
  rw [← h, smul_smul, hν, one_smul]

end QWt

end QuantumWeight
