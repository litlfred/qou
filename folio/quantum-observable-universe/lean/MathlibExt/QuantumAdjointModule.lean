import MathlibExt.QuantumVectorModule
import Mathlib.LinearAlgebra.Dual.Basis
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# The submodules of `V ⊗ V^∨` for `U_q(𝔰𝔩_{n+1})`

Let `A` be a commutative ring, `q ∈ Aˣ`, and `V` the vector module of `U_q(𝔰𝔩_{n+1})`, of rank
`n + 1`. On `V ⊗ V^∨` let `qtr (e_a ⊗ f_b) = δ_{ab} q^{n−2a}` be the quantum trace, and
`cup = ∑_a e_a ⊗ f_a`. Both are invariant, and `qtr cup = [n+1]_q`.

**Theorem** (`stable_eq`). Suppose that `[n+1]_q` is a unit of `A`. The submodules `M ⊆ V ⊗ V^∨` that
are stable under all `E_i` and `F_i` are the submodules

  `M = I · ker qtr ⊕ J · cup`,  `I`, `J` ideals of `A`.

If `A` has no ideals except `0` and `A` (that is, `A` is a field), then the only stable submodules are
`0`, `A cup`, `ker qtr` and `V ⊗ V^∨` (`stable_cases`), so `ker qtr` is irreducible (`octet_irreducible`).
It is free of rank `(n+1)² − 1` (`finrank_ker_qtr`). At `n = 2` this is `3 ⊗ 3̄ = 8 ⊕ 1`. No condition is
put on the order of `q`, and `q = 1` is included.

*Proof.* Let `x ∈ M`, and let `i`, `i+1` be neighbouring nodes. Then
`E_i E_{i+1} E_i E_{i+1} x = q² x_{i+2,i} · e_i ⊗ f_{i+2}`. (For `n = 1`,
`E² x = −(1+q²) x_{1,0} · e_0 ⊗ f_1`, and `1 + q² = q [2]_q` is a unit.) The operators `F_i`, `E_i` move
`e_a ⊗ f_b`, `a ≠ b`, to its neighbours up to units, and reach the `e_{i+1} ⊗ f_{i+1} − q^{−2} e_i ⊗ f_i`,
so they generate `ker qtr` from `e_i ⊗ f_{i+2}`. In the same way the coordinate `x_{i+2,i}`, composed
with the operators, gives every `x_{ab}`, `a ≠ b`, and every `x_{ii} − x_{i+1,i+1}`; these give the
coordinates of the component of `x` in `ker qtr`, because `[n+1]_q` is a unit. So
`(coordinate of that component) · ker qtr ⊆ M` for each coordinate. ∎

-- Ref: [fulton-harris1991] Fulton–Harris, "Representation Theory", §13
-/

set_option autoImplicit false

open TensorProduct UqSl2Mod

namespace QuantumWeight

namespace QWt

variable {n : ℕ}

lemma clt (i : Fin n) : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := i)

/-! ### A graph on the off-diagonal pairs -/

/-- If a property of pairs passes between neighbouring pairs off the diagonal, in both directions, then
it holds for all pairs above the diagonal or for none. -/
lemma upper_iff (P : Fin (n + 1) → Fin (n + 1) → Prop)
    (h1 : ∀ (i : Fin n) b, b ≠ i.castSucc → b ≠ i.succ → (P i.castSucc b ↔ P i.succ b))
    (h2 : ∀ (i : Fin n) a, a ≠ i.castSucc → a ≠ i.succ → (P a i.castSucc ↔ P a i.succ))
    (a b : Fin (n + 1)) (hab : a < b) : P a b ↔ P 0 (Fin.last n) := by
  have e1 : ∀ a b : Fin (n + 1), a < b → (P a b ↔ P 0 b) := fun a b => by
    induction a using Fin.induction with
    | zero => exact fun _ => Iff.rfl
    | succ i ih =>
      intro h
      have h3 : i.castSucc < b := lt_trans (clt i) h
      exact (h1 i b h3.ne' h.ne').symm.trans (ih h3)
  have e2 : ∀ b : Fin (n + 1), 0 < b → (P 0 b ↔ P 0 (Fin.last n)) := fun b => by
    induction b using Fin.reverseInduction with
    | last => exact fun _ => Iff.rfl
    | cast i ih =>
      intro h
      exact (h2 i 0 h.ne (lt_trans h (clt _)).ne).trans
        (ih (lt_trans h (clt _)))
  exact (e1 a b hab).trans (e2 b (lt_of_le_of_lt (Fin.zero_le a) hab))

/-- All off-diagonal pairs are reached from one pair above the diagonal, if one pair below is. -/
lemma offdiag_all (P : Fin (n + 1) → Fin (n + 1) → Prop)
    (h1 : ∀ (i : Fin n) b, b ≠ i.castSucc → b ≠ i.succ → (P i.castSucc b ↔ P i.succ b))
    (h2 : ∀ (i : Fin n) a, a ≠ i.castSucc → a ≠ i.succ → (P a i.castSucc ↔ P a i.succ))
    {a b : Fin (n + 1)} (hab : a < b) (h : P a b)
    (hx : (∀ a b, a < b → P a b) → ∃ a b, b < a ∧ P a b) : ∀ a b, a ≠ b → P a b := by
  have hU : ∀ a b, a < b → P a b := fun c d hcd =>
    (upper_iff P h1 h2 c d hcd).2 ((upper_iff P h1 h2 a b hab).1 h)
  obtain ⟨c, d, hcd, h3⟩ := hx hU
  intro a b hne
  rcases lt_or_gt_of_ne hne with h4 | h4
  · exact hU a b h4
  · exact (upper_iff (fun a b => P b a) h2 h1 b a h4).2 ((upper_iff (fun a b => P b a) h2 h1 d c hcd).1 h3)

/-! ### Coordinates -/

variable {A : Type*} [CommRing A]

/-- `V ⊗ V^∨`. -/
abbrev VV (n : ℕ) (A : Type*) [CommRing A] : Type _ :=
  (Fin (n + 1) → A) ⊗[A] Module.Dual A (Fin (n + 1) → A)

/-- The basis vector `e_a ⊗ f_b`. -/
def eb (a b : Fin (n + 1)) : VV n A := ve a ⊗ₜ vf b

/-- The basis `e_a ⊗ f_b` of `V ⊗ V^∨`. -/
noncomputable def ebBasis (n : ℕ) (A : Type*) [CommRing A] :
    Module.Basis (Fin (n + 1) × Fin (n + 1)) A (VV n A) :=
  (Pi.basisFun A (Fin (n + 1))).tensorProduct (Pi.basisFun A (Fin (n + 1))).dualBasis

lemma ebBasis_apply (a b : Fin (n + 1)) : ebBasis n A (a, b) = eb a b := by
  rw [ebBasis, Module.Basis.tensorProduct_apply, eb, Pi.basisFun_apply]
  congr 1
  refine (Pi.basisFun A (Fin (n + 1))).ext fun c => ?_
  rw [Module.Basis.dualBasis_apply_self, vf_apply, Pi.basisFun_apply, Pi.single_apply]
  simp only [eq_comm]

/-- The coordinate at `e_a ⊗ f_b`. -/
noncomputable def cf (a b : Fin (n + 1)) : VV n A →ₗ[A] A := (ebBasis n A).coord (a, b)

lemma cf_eb (a b c d : Fin (n + 1)) : cf (A := A) a b (eb c d) = if c = a ∧ d = b then 1 else 0 := by
  rw [← ebBasis_apply, cf, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply]
  simp only [Prod.mk.injEq]

lemma hom_ext {N : Type*} [AddCommGroup N] [Module A N] {f g : VV n A →ₗ[A] N}
    (h : ∀ a b, f (eb a b) = g (eb a b)) : f = g :=
  (ebBasis n A).ext fun p => by rw [ebBasis_apply]; exact h p.1 p.2

lemma sum_cf (x : VV n A) : x = ∑ a, ∑ b, cf a b x • eb a b := by
  conv_lhs => rw [← (ebBasis n A).sum_repr x]
  rw [Fintype.sum_prod_type]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by rw [ebBasis_apply]; rfl

variable (q : Aˣ)

lemma E_eb (i : Fin n) (a b : Fin (n + 1)) : (vecVecDual n q).E i (eb a b)
    = (if a = i.succ then (((vecKap q i b)⁻¹ : Aˣ) : A) • eb i.castSucc b else 0)
        - (if b = i.castSucc then (q : A) • eb a i.succ else 0) := tensor_E_basis q i a b

lemma F_eb (i : Fin n) (a b : Fin (n + 1)) : (vecVecDual n q).F i (eb a b)
    = (if a = i.castSucc then eb i.succ b else 0)
        - (if b = i.succ then ((((vecKap q i a)⁻¹ * q⁻¹ : Aˣ) : A)) • eb a i.castSucc else 0) :=
  tensor_F_basis q i a b

lemma cf_E (i : Fin n) (a b : Fin (n + 1)) : cf a b ∘ₗ (vecVecDual n q).E i
    = (if a = i.castSucc then (((vecKap q i b)⁻¹ : Aˣ) : A) • cf i.succ b else 0)
        - (if b = i.succ then (q : A) • cf a i.castSucc else 0) := by
  refine hom_ext fun c d => ?_
  rw [LinearMap.comp_apply, E_eb, LinearMap.sub_apply, map_sub]
  simp only [eq_comm (a := a) (b := i.castSucc), eq_comm (a := b) (b := i.succ)]
  congr 1
  · by_cases h1 : c = i.succ <;> by_cases h2 : i.castSucc = a <;> by_cases h3 : d = b <;>
      simp [h1, h2, h3, cf_eb]
  · by_cases h1 : d = i.castSucc <;> by_cases h2 : i.succ = b <;> by_cases h3 : c = a <;>
      simp [h1, h2, h3, cf_eb]

lemma cf_F (i : Fin n) (a b : Fin (n + 1)) : cf a b ∘ₗ (vecVecDual n q).F i
    = (if a = i.succ then cf i.castSucc b else 0)
        - (if b = i.castSucc then (((vecKap q i a)⁻¹ * q⁻¹ : Aˣ) : A) • cf a i.succ else 0) := by
  refine hom_ext fun c d => ?_
  rw [LinearMap.comp_apply, F_eb, LinearMap.sub_apply, map_sub]
  simp only [eq_comm (a := a) (b := i.succ), eq_comm (a := b) (b := i.castSucc)]
  congr 1
  · by_cases h1 : c = i.castSucc <;> by_cases h2 : i.succ = a <;> by_cases h3 : d = b <;>
      simp [h1, h2, h3, cf_eb]
  · by_cases h1 : d = i.succ <;> by_cases h2 : i.castSucc = b <;> by_cases h3 : c = a <;>
      simp [h1, h2, h3, cf_eb]

lemma kap_castSucc (i : Fin n) : vecKap q i i.castSucc = q := by simp [vecKap, vwt]

lemma kap_succ (i : Fin n) : vecKap q i i.succ = q⁻¹ := by simp [vecKap, vwt]

lemma kap_of_ne (i : Fin n) {b : Fin (n + 1)} (h1 : b ≠ i.castSucc) (h2 : b ≠ i.succ) :
    vecKap q i b = 1 := by
  have h1' : (b : ℕ) ≠ i := fun h => h1 (Fin.ext h)
  have h2' : (b : ℕ) ≠ i + 1 := fun h => h2 (Fin.ext h)
  rw [vecKap, vwt, if_neg h1', if_neg h2', sub_zero, zpow_zero]

lemma cs_ne_su (i : Fin n) : i.castSucc ≠ i.succ := (clt _).ne

/-! ### Generation of the kernel of the quantum trace -/

/-- `ker qtr` lies in every stable submodule that contains some `e_a ⊗ f_b` with `a < b`: its
off-diagonal vectors do, and the vectors `e_{i+1} ⊗ f_{i+1} − q^{−2} e_i ⊗ f_i`. -/
lemma gen_mem {T : Submodule A (VV n A)}
    (hE : ∀ i, ∀ x ∈ T, (vecVecDual n q).E i x ∈ T) (hF : ∀ i, ∀ x ∈ T, (vecVecDual n q).F i x ∈ T)
    (hu : n = 1 → IsUnit ((q : A) + ((q⁻¹ : Aˣ) : A))) {a b : Fin (n + 1)} (hab : a < b)
    (h : eb a b ∈ T) :
    (∀ a b, a ≠ b → eb a b ∈ T) ∧
      ∀ i : Fin n, eb i.succ i.succ - ((q⁻¹ * q⁻¹ : Aˣ) : A) • eb i.castSucc i.castSucc ∈ T := by
  have hsm : ∀ (u : Aˣ) (x : VV n A), (u : A) • x ∈ T → x ∈ T := fun u x hx =>
    (Submodule.smul_mem_iff_of_isUnit T u.isUnit).1 hx
  have hD : (∀ a b, a < b → eb a b ∈ T) →
      ∀ i : Fin n, eb i.succ i.succ - ((q⁻¹ * q⁻¹ : Aˣ) : A) • eb i.castSucc i.castSucc ∈ T :=
    fun hU i => by
      have h1 := hF i _ (hU i.castSucc i.succ (clt _))
      rwa [F_eb, if_pos rfl, if_pos rfl, kap_castSucc] at h1
  have key : ∀ a b, a ≠ b → eb a b ∈ T := by
    refine offdiag_all (fun a b => eb a b ∈ T) (fun i b hb1 hb2 => ⟨fun h1 => ?_, fun h1 => ?_⟩)
      (fun i a ha1 ha2 => ⟨fun h1 => ?_, fun h1 => ?_⟩) hab h fun hU => ?_
    · have h2 := hF i _ h1
      rwa [F_eb, if_pos rfl, if_neg hb2, sub_zero] at h2
    · have h2 := hE i _ h1
      rw [E_eb, if_pos rfl, if_neg hb1, sub_zero] at h2
      exact hsm _ _ h2
    · have h2 := hE i _ h1
      rw [E_eb, if_neg ha2, if_pos rfl, zero_sub] at h2
      exact hsm _ _ (neg_mem_iff.1 h2)
    · have h2 := hF i _ h1
      rw [F_eb, if_neg ha1, if_pos rfl, zero_sub] at h2
      exact hsm _ _ (neg_mem_iff.1 h2)
    · obtain _ | _ | m := n
      · exact absurd hab (by simp [Fin.lt_def])
      · refine ⟨1, 0, by decide, ?_⟩
        have h2 := hF 0 _ (hD hU 0)
        have e : (vecVecDual 1 q).F 0
            (eb (0 : Fin 1).succ (0 : Fin 1).succ
              - ((q⁻¹ * q⁻¹ : Aˣ) : A) • eb (0 : Fin 1).castSucc (0 : Fin 1).castSucc)
            = -(((q⁻¹ : Aˣ) : A) * ((q : A) + ((q⁻¹ : Aˣ) : A))) • eb (A := A) 1 0 := by
          rw [map_sub, map_smul, F_eb, F_eb, if_neg (cs_ne_su _).symm, if_pos rfl, if_pos rfl,
            if_neg (cs_ne_su _), kap_succ, inv_inv, mul_inv_cancel, Units.val_one, one_smul, sub_zero,
            zero_sub, mul_add, Units.inv_mul, Units.val_mul]
          change -eb 1 0 - _ • eb 1 0 = _
          module
        rw [e] at h2
        exact (Submodule.smul_mem_iff_of_isUnit T ((q⁻¹.isUnit.mul (hu rfl)).neg)).1 h2
      · let i : Fin (m + 2) := 0
        let j : Fin (m + 2) := 1
        have hij : j.castSucc = i.succ := rfl
        have hi : i.castSucc ≠ j.castSucc := by rw [hij]; exact cs_ne_su i
        have hi' : i.castSucc ≠ j.succ :=
          (lt_trans (clt i) (hij ▸ clt j)).ne
        refine ⟨j.succ, j.castSucc, (clt _), ?_⟩
        have h2 := hF j _ (hD hU i)
        rwa [map_sub, map_smul, F_eb, F_eb, if_pos hij.symm, if_neg (hij ▸ cs_ne_su j), if_neg hi,
          if_neg hi', sub_zero, sub_zero, smul_zero, sub_zero, ← hij] at h2
  exact ⟨key, hD fun a b h => key a b h.ne⟩

/-- The dual statement for coordinates. -/
lemma cf_mem {S : Submodule A (VV n A →ₗ[A] A)}
    (hE : ∀ i, ∀ x ∈ S, x ∘ₗ (vecVecDual n q).E i ∈ S) (hF : ∀ i, ∀ x ∈ S, x ∘ₗ (vecVecDual n q).F i ∈ S)
    (hu : n = 1 → IsUnit ((q : A) + ((q⁻¹ : Aˣ) : A))) {a b : Fin (n + 1)} (hab : a < b)
    (h : cf b a ∈ S) :
    (∀ a b, a ≠ b → cf a b ∈ S) ∧
      ∀ i : Fin n, cf i.castSucc i.castSucc - cf i.succ i.succ ∈ S := by
  have hsm : ∀ (u : Aˣ) (x : VV n A →ₗ[A] A), (u : A) • x ∈ S → x ∈ S := fun u x hx =>
    (Submodule.smul_mem_iff_of_isUnit S u.isUnit).1 hx
  have hD : (∀ a b, a < b → cf b a ∈ S) →
      ∀ i : Fin n, cf i.castSucc i.castSucc - cf i.succ i.succ ∈ S :=
    fun hU i => by
      have h1 := hF i _ (hU i.castSucc i.succ (clt _))
      rwa [cf_F, if_pos rfl, if_pos rfl, kap_succ, inv_inv, mul_inv_cancel, Units.val_one,
        one_smul] at h1
  have key : ∀ a b, a ≠ b → cf b a ∈ S := by
    refine offdiag_all (fun a b => cf b a ∈ S) (fun i b hb1 hb2 => ⟨fun h1 => ?_, fun h1 => ?_⟩)
      (fun i a ha1 ha2 => ⟨fun h1 => ?_, fun h1 => ?_⟩) hab h fun hU => ?_
    · have h2 := hF i _ h1
      rw [cf_F, if_neg hb2, if_pos rfl, zero_sub] at h2
      exact hsm _ _ (neg_mem_iff.1 h2)
    · have h2 := hE i _ h1
      rw [cf_E, if_neg hb1, if_pos rfl, zero_sub] at h2
      exact hsm _ _ (neg_mem_iff.1 h2)
    · have h2 := hE i _ h1
      rw [cf_E, if_pos rfl, if_neg ha2, sub_zero] at h2
      exact hsm _ _ h2
    · have h2 := hF i _ h1
      rwa [cf_F, if_pos rfl, if_neg ha1, sub_zero] at h2
    · obtain _ | _ | m := n
      · exact absurd hab (by simp [Fin.lt_def])
      · refine ⟨1, 0, by decide, ?_⟩
        have h2 := hF 0 _ (hD hU 0)
        have e : (cf (0 : Fin 1).castSucc (0 : Fin 1).castSucc - cf (0 : Fin 1).succ (0 : Fin 1).succ)
              ∘ₗ (vecVecDual 1 q).F 0
            = -(((q⁻¹ : Aˣ) : A) * ((q : A) + ((q⁻¹ : Aˣ) : A))) • cf (A := A) 0 1 := by
          rw [LinearMap.sub_comp, cf_F, cf_F, if_neg (cs_ne_su _), if_pos rfl, if_pos rfl,
            if_neg (cs_ne_su _).symm, kap_castSucc, sub_zero, zero_sub, mul_add, Units.inv_mul,
            Units.val_mul]
          change -(_ • cf 0 1) - cf 0 1 = _
          module
        rw [e] at h2
        exact (Submodule.smul_mem_iff_of_isUnit S ((q⁻¹.isUnit.mul (hu rfl)).neg)).1 h2
      · let i : Fin (m + 2) := 0
        let j : Fin (m + 2) := 1
        have hij : j.castSucc = i.succ := rfl
        have hi : i.castSucc ≠ j.castSucc := by rw [hij]; exact cs_ne_su i
        have hi' : i.castSucc ≠ j.succ :=
          (lt_trans (clt i) (hij ▸ clt j)).ne
        refine ⟨j.succ, j.castSucc, (clt _), ?_⟩
        have h2 := hF j _ (hD hU i)
        rw [LinearMap.sub_comp, cf_F, cf_F, if_neg hi', if_neg hi, if_neg (hij ▸ cs_ne_su j),
          if_pos hij.symm, sub_zero, zero_sub, zero_sub, neg_neg, ← hij] at h2
        exact hsm _ _ h2
  exact ⟨fun a b h => key b a h.symm, hD fun a b h => key a b h.ne⟩

/-! ### The operator that isolates one coordinate -/

lemma EE_eb {i j : Fin n} (hij : j.castSucc = i.succ) (c d : Fin (n + 1)) :
    (vecVecDual n q).E i ((vecVecDual n q).E j ((vecVecDual n q).E i ((vecVecDual n q).E j (eb c d))))
      = (if c = j.succ ∧ d = i.castSucc then ((q * q : Aˣ) : A) else 0) • eb i.castSucc j.succ := by
  have hpr : i.castSucc ≠ j.castSucc := by rw [hij]; exact cs_ne_su i
  have hrs := cs_ne_su j
  have hps : i.castSucc ≠ j.succ :=
    (lt_trans (clt i) (hij ▸ clt j)).ne
  have hP : ∀ d, (vecVecDual n q).E i ((vecVecDual n q).E j (eb i.castSucc d)) = 0 := fun d => by
    rw [E_eb, if_neg hps, zero_sub, map_neg]
    split_ifs
    · rw [map_smul, E_eb, if_neg (hij ▸ hpr), if_neg hps.symm, sub_zero, smul_zero, neg_zero]
    · rw [map_zero, neg_zero]
  have hR : (vecVecDual n q).E i ((vecVecDual n q).E j (eb j.castSucc j.castSucc))
      = -(q : A) • eb i.castSucc j.succ := by
    rw [E_eb, if_neg hrs, if_pos rfl, zero_sub, map_neg, map_smul, E_eb, if_pos hij, if_neg hps.symm,
      kap_of_ne q i hps.symm (hij ▸ hrs.symm), inv_one, Units.val_one, one_smul, sub_zero]
    module
  have h1 : (vecVecDual n q).E i ((vecVecDual n q).E j (eb c d))
      = (if c = j.succ then (((vecKap q j d)⁻¹ : Aˣ) : A) • ((((vecKap q i d)⁻¹ : Aˣ) : A) • eb i.castSucc d
          - if d = i.castSucc then (q : A) • eb j.castSucc j.castSucc else 0) else 0)
        - (if d = j.castSucc ∧ c = j.castSucc then
            (q : A) • (((vecKap q i j.succ)⁻¹ : Aˣ) : A) • eb i.castSucc j.succ else 0) := by
    rw [E_eb, map_sub]
    congr 1
    · split_ifs with h2 h3
      · rw [map_smul, E_eb, if_pos hij, if_pos h3, hij]
      · rw [map_smul, E_eb, if_pos hij, if_neg h3]
      · rw [map_zero]
    · by_cases h2 : d = j.castSucc
      · rw [if_pos h2, map_smul, E_eb, if_neg hps.symm, sub_zero, ← hij]
        by_cases h3 : c = j.castSucc
        · rw [if_pos h3, if_pos ⟨h2, h3⟩]
        · rw [if_neg h3, if_neg fun h => h3 h.2, smul_zero]
      · rw [if_neg h2, if_neg fun h => h2 h.1, map_zero]
  rw [h1, map_sub, map_sub]
  have h0 : (vecVecDual n q).E i ((vecVecDual n q).E j (if d = j.castSucc ∧ c = j.castSucc then
      (q : A) • (((vecKap q i j.succ)⁻¹ : Aˣ) : A) • eb i.castSucc j.succ else 0)) = 0 := by
    split_ifs
    · rw [map_smul, map_smul, map_smul, map_smul, hP, smul_zero, smul_zero]
    · rw [map_zero, map_zero]
  rw [h0, sub_zero]
  by_cases h2 : c = j.succ
  · rw [if_pos h2, map_smul, map_smul, map_sub, map_sub, map_smul, map_smul, hP, smul_zero, zero_sub]
    by_cases h3 : d = i.castSucc
    · rw [if_pos h3, if_pos ⟨h2, h3⟩, map_smul, map_smul, hR, h3, kap_of_ne q j hpr hps, inv_one,
        Units.val_one, one_smul, Units.val_mul]
      module
    · rw [if_neg h3, if_neg fun h => h3 h.2, map_zero, map_zero, neg_zero, smul_zero, zero_smul]
  · rw [if_neg h2, if_neg fun h => h2 h.1, map_zero, map_zero, zero_smul]

lemma EE_eb_one (i : Fin n) (c d : Fin (n + 1)) :
    (vecVecDual n q).E i ((vecVecDual n q).E i (eb c d))
      = (if c = i.succ ∧ d = i.castSucc then -((q : A) * ((q : A) + ((q⁻¹ : Aˣ) : A))) else 0)
          • eb i.castSucc i.succ := by
  have h := cs_ne_su i
  by_cases h1 : c = i.succ <;> by_cases h2 : d = i.castSucc
  · subst h1 h2
    rw [E_eb, if_pos rfl, if_pos rfl, if_pos ⟨rfl, rfl⟩, map_sub, map_smul, map_smul, E_eb, E_eb,
      if_neg h, if_pos rfl, if_pos rfl, if_neg h.symm, kap_castSucc, kap_succ, inv_inv, mul_add,
      Units.mul_inv, zero_sub, sub_zero, smul_neg, smul_smul, smul_smul, Units.inv_mul]
    module
  · rw [E_eb, if_pos h1, if_neg h2, sub_zero, map_smul, E_eb, if_neg h, if_neg h2, sub_zero,
      smul_zero, if_neg fun h => h2 h.2, zero_smul]
  · rw [E_eb, if_neg h1, if_pos h2, zero_sub, map_neg, map_smul, E_eb, if_neg h1, if_neg h.symm,
      sub_zero, smul_zero, neg_zero, if_neg fun h => h1 h.1, zero_smul]
  · rw [E_eb, if_neg h1, if_neg h2, sub_zero, map_zero, if_neg fun h => h1 h.1, zero_smul]

/-- For `n ≥ 1` some product of the `E_i` is `x ↦ u x_{ba} e_a ⊗ f_b` with `a < b` and `u` a unit. -/
lemma exists_isolate (hn : n ≠ 0) (hu : n = 1 → IsUnit ((q : A) + ((q⁻¹ : Aˣ) : A)))
    {M : Submodule A (VV n A)} (hE : ∀ i, ∀ x ∈ M, (vecVecDual n q).E i x ∈ M) :
    ∃ a b : Fin (n + 1), a < b ∧ ∀ x ∈ M, cf b a x • eb a b ∈ M := by
  obtain _ | _ | m := n
  · exact absurd rfl hn
  · refine ⟨(0 : Fin 1).castSucc, (0 : Fin 1).succ, (clt _), fun x hx => ?_⟩
    have h1 := hE 0 _ (hE 0 _ hx)
    have e : (vecVecDual 1 q).E 0 ∘ₗ (vecVecDual 1 q).E 0
        = -((q : A) * ((q : A) + ((q⁻¹ : Aˣ) : A))) •
          (cf (0 : Fin 1).succ (0 : Fin 1).castSucc).smulRight
            (eb (A := A) (0 : Fin 1).castSucc (0 : Fin 1).succ) := hom_ext fun c d => by
      rw [LinearMap.comp_apply, EE_eb_one, LinearMap.smul_apply, LinearMap.smulRight_apply, cf_eb]
      split_ifs
      · rw [one_smul]
      · rw [zero_smul, smul_zero]
    have h2 := LinearMap.congr_fun e x
    rw [LinearMap.comp_apply] at h2
    rw [h2] at h1
    exact (Submodule.smul_mem_iff_of_isUnit M ((q.isUnit.mul (hu rfl)).neg)).1 h1
  · let i : Fin (m + 2) := 0
    let j : Fin (m + 2) := 1
    have hij : j.castSucc = i.succ := rfl
    refine ⟨i.castSucc, j.succ,
      lt_trans (clt i) (hij ▸ clt j), fun x hx => ?_⟩
    have h1 := hE i _ (hE j _ (hE i _ (hE j _ hx)))
    have e : (vecVecDual _ q).E i ∘ₗ (vecVecDual _ q).E j ∘ₗ (vecVecDual _ q).E i ∘ₗ
          (vecVecDual _ q).E j
        = ((q * q : Aˣ) : A) • (cf j.succ i.castSucc).smulRight (eb (A := A) i.castSucc j.succ) :=
      hom_ext fun c d => by
        rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, EE_eb q hij,
          LinearMap.smul_apply, LinearMap.smulRight_apply, cf_eb]
        split_ifs <;> simp
    have h2 := LinearMap.congr_fun e x
    simp only [LinearMap.comp_apply] at h2
    rw [h2] at h1
    exact (Submodule.smul_mem_iff_of_isUnit M (q * q).isUnit).1 h1

/-! ### The quantum trace and the invariant vector -/

/-- `q^{n−2a}`, the scalar by which `K_{2ρ}` acts on `e_a`. -/
def mu (q : Aˣ) (a : Fin (n + 1)) : Aˣ := q ^ ((n : ℤ) - 2 * (a : ℕ))

lemma mu_castSucc (i : Fin n) : mu q i.castSucc = q * q * mu q i.succ := by
  rw [mu, mu, ← zpow_two, ← zpow_add]
  congr 1
  simp only [Fin.coe_castSucc, Fin.val_succ, Nat.cast_add, Nat.cast_one]
  ring

/-- The quantum trace `e_a ⊗ f_b ↦ δ_{ab} q^{n−2a}`. -/
noncomputable def qtr (q : Aˣ) : VV n A →ₗ[A] A := ∑ a, ((mu q a : Aˣ) : A) • cf a a

/-- The coevaluation vector `∑_a e_a ⊗ f_a`. -/
def cup (n : ℕ) (A : Type*) [CommRing A] : VV n A := ∑ a, eb a a

lemma qtr_eb (a b : Fin (n + 1)) : qtr q (eb a b) = if a = b then ((mu q a : Aˣ) : A) else 0 := by
  rw [qtr, LinearMap.sum_apply, Finset.sum_eq_single a]
  · rw [LinearMap.smul_apply, cf_eb, smul_eq_mul]
    by_cases h : a = b
    · subst h; simp
    · simp [h, Ne.symm h]
  · intro c _ hc
    rw [LinearMap.smul_apply, cf_eb, if_neg fun h => hc h.1.symm, smul_zero]
  · exact fun h => absurd (Finset.mem_univ a) h

/-- The quantum trace is invariant under `E_i`. -/
theorem qtr_E (i : Fin n) (x : VV n A) : qtr q ((vecVecDual n q).E i x) = 0 := by
  have e : qtr q ∘ₗ (vecVecDual n q).E i = 0 := hom_ext fun a b => by
    rw [LinearMap.comp_apply, E_eb, map_sub, LinearMap.zero_apply]
    by_cases h1 : a = i.succ <;> by_cases h2 : b = i.castSucc
    · subst h1 h2
      rw [if_pos rfl, if_pos rfl, map_smul, map_smul, qtr_eb, qtr_eb, if_pos rfl, if_pos rfl,
        kap_castSucc, mu_castSucc, smul_eq_mul, smul_eq_mul, ← Units.val_mul, ← Units.val_mul,
        mul_assoc q, inv_mul_cancel_left, sub_self]
    · rw [if_pos h1, if_neg h2, map_smul, qtr_eb, if_neg (Ne.symm h2), smul_zero, map_zero, sub_zero]
    · rw [if_neg h1, if_pos h2, map_smul, qtr_eb, if_neg h1, smul_zero, map_zero, sub_zero]
    · rw [if_neg h1, if_neg h2, map_zero, sub_zero]
  exact LinearMap.congr_fun e x

/-- The quantum trace is invariant under `F_i`. -/
theorem qtr_F (i : Fin n) (x : VV n A) : qtr q ((vecVecDual n q).F i x) = 0 := by
  have e : qtr q ∘ₗ (vecVecDual n q).F i = 0 := hom_ext fun a b => by
    rw [LinearMap.comp_apply, F_eb, map_sub, LinearMap.zero_apply]
    by_cases h1 : a = i.castSucc <;> by_cases h2 : b = i.succ
    · subst h1 h2
      rw [if_pos rfl, if_pos rfl, map_smul, qtr_eb, qtr_eb, if_pos rfl, if_pos rfl, kap_castSucc,
        mu_castSucc, smul_eq_mul, ← Units.val_mul, ← mul_inv, inv_mul_cancel_left, sub_self]
    · rw [if_pos h1, if_neg h2, qtr_eb, if_neg (Ne.symm h2), map_zero, sub_zero]
    · rw [if_neg h1, if_pos h2, map_smul, qtr_eb, if_neg h1, smul_zero, map_zero, sub_zero]
    · rw [if_neg h1, if_neg h2, map_zero, sub_zero]
  exact LinearMap.congr_fun e x

/-- `cup` is killed by `E_i`. -/
theorem E_cup (i : Fin n) : (vecVecDual n q).E i (cup n A) = 0 := by
  rw [cup, map_sum, Finset.sum_congr rfl fun a _ => E_eb q i a a, Finset.sum_sub_distrib,
    Finset.sum_ite_eq' Finset.univ i.succ (fun a => (((vecKap q i a)⁻¹ : Aˣ) : A) • eb i.castSucc a),
    Finset.sum_ite_eq' Finset.univ i.castSucc (fun a => (q : A) • eb a i.succ),
    if_pos (Finset.mem_univ _), if_pos (Finset.mem_univ _), kap_succ, inv_inv, sub_self]

/-- `cup` is killed by `F_i`. -/
theorem F_cup (i : Fin n) : (vecVecDual n q).F i (cup n A) = 0 := by
  rw [cup, map_sum, Finset.sum_congr rfl fun a _ => F_eb q i a a, Finset.sum_sub_distrib,
    Finset.sum_ite_eq' Finset.univ i.castSucc (fun a => eb i.succ a),
    Finset.sum_ite_eq' Finset.univ i.succ
      (fun a => (((vecKap q i a)⁻¹ * q⁻¹ : Aˣ) : A) • eb a i.castSucc),
    if_pos (Finset.mem_univ _), if_pos (Finset.mem_univ _), kap_succ, inv_inv, mul_inv_cancel,
    Units.val_one, one_smul, sub_self]

/-- The quantum dimension of `V`: `qtr cup = [n+1]_q`. -/
theorem qtr_cup : qtr q (cup n A) = qInt q (n + 1) := by
  rw [cup, map_sum, Finset.sum_congr rfl fun a _ => (qtr_eb q a a).trans (if_pos rfl)]
  induction n with
  | zero => simp [mu, qInt]
  | succ n ih =>
    rw [Fin.sum_univ_succ, qInt_succ q (n + 1), ← ih, Finset.mul_sum]
    congr 1
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← Units.val_mul, mu, mu, ← zpow_neg_one, ← zpow_add]
    congr 2
    simp only [Fin.val_succ, Nat.cast_add, Nat.cast_one]
    ring

lemma eb_mem_ker {a b : Fin (n + 1)} (h : a ≠ b) : eb a b ∈ LinearMap.ker (qtr (A := A) q) := by
  rw [LinearMap.mem_ker, qtr_eb, if_neg h]

/-- A submodule that contains the vectors of `gen_mem` contains `ker qtr`. -/
lemma ker_le {T : Submodule A (VV n A)} (h1 : ∀ a b, a ≠ b → eb a b ∈ T)
    (h2 : ∀ i : Fin n, eb i.succ i.succ - ((q⁻¹ * q⁻¹ : Aˣ) : A) • eb i.castSucc i.castSucc ∈ T) :
    LinearMap.ker (qtr q) ≤ T := by
  have hd : ∀ a : Fin (n + 1), eb a a - ((mu q a * (mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A) • eb 0 0 ∈ T := by
    intro a
    induction a using Fin.induction with
    | zero => rw [mul_inv_cancel, Units.val_one, one_smul, sub_self]; exact T.zero_mem
    | succ i ih =>
      have h3 := T.add_mem (h2 i) (T.smul_mem ((q⁻¹ * q⁻¹ : Aˣ) : A) ih)
      rw [smul_sub, smul_smul, ← Units.val_mul, mu_castSucc, sub_add_sub_cancel,
        show q⁻¹ * q⁻¹ * (q * q * mu q i.succ * (mu q (0 : Fin (n + 1)))⁻¹)
          = mu q i.succ * (mu q (0 : Fin (n + 1)))⁻¹ by
          rw [mul_assoc (q * q), ← mul_inv, inv_mul_cancel_left]] at h3
      exact h3
  intro x hx
  have e : x = (∑ a, ∑ b, cf a b x • (eb a b - if a = b then
        ((mu q a * (mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A) • eb 0 0 else 0))
      + (qtr q x * (((mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A)) • eb 0 0 := by
    have h3 : (qtr q x * (((mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A)) • eb (n := n) (A := A) 0 0
        = ∑ a, ∑ b, cf a b x • (if a = b then
          ((mu q a * (mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A) • eb 0 0 else 0) := by
      rw [qtr, LinearMap.sum_apply, Finset.sum_mul, Finset.sum_smul]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.sum_eq_single a (fun b _ hb => by rw [if_neg hb.symm, smul_zero])
        fun h => absurd (Finset.mem_univ a) h, if_pos rfl, smul_smul, LinearMap.smul_apply,
        smul_eq_mul, Units.val_mul]
      congr 1; ring
    rw [h3, ← Finset.sum_add_distrib]
    conv_lhs => rw [sum_cf x]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun b _ => by rw [smul_sub, sub_add_cancel]
  rw [LinearMap.mem_ker] at hx
  rw [e, hx, zero_mul, zero_smul, add_zero]
  refine T.sum_mem fun a _ => T.sum_mem fun b _ => T.smul_mem _ ?_
  by_cases h : a = b
  · subst h; rw [if_pos rfl]; exact hd a
  · rw [if_neg h, sub_zero]; exact h1 a b h

/-- A space of functionals that contains those of `cf_mem` contains
`[n+1] x_{ab} − δ_{ab} qtr x`. -/
lemma cf_sub_mem {S : Submodule A (VV n A →ₗ[A] A)} (h1 : ∀ a b, a ≠ b → cf a b ∈ S)
    (h2 : ∀ i : Fin n, cf i.castSucc i.castSucc - cf i.succ i.succ ∈ S) (a b : Fin (n + 1)) :
    qInt q (n + 1) • cf a b - (if a = b then qtr q else 0) ∈ S := by
  by_cases h : a = b
  · subst h
    have hd : ∀ a : Fin (n + 1), cf 0 0 - cf a a ∈ S := by
      intro a
      induction a using Fin.induction with
      | zero => rw [sub_self]; exact S.zero_mem
      | succ i ih => simpa using S.add_mem ih (h2 i)
    rw [if_pos rfl, qtr, ← qtr_cup, cup, map_sum,
      Finset.sum_congr rfl fun a _ => (qtr_eb q a a).trans (if_pos rfl), Finset.sum_smul,
      ← Finset.sum_sub_distrib]
    refine S.sum_mem fun c _ => ?_
    rw [← smul_sub]
    refine S.smul_mem _ ?_
    simpa using S.sub_mem (hd c) (hd a)
  · rw [if_neg h, sub_zero]; exact S.smul_mem _ (h1 a b h)

/-! ### The classification -/

/-- **Stable submodules.** If `[n+1]_q` is a unit, every submodule of `V ⊗ V^∨` stable under the `E_i`
and `F_i` is `I · ker qtr ⊕ J · cup` for two ideals `I`, `J`. -/
theorem stable_eq (hN : IsUnit (qInt q (n + 1) : A)) {M : Submodule A (VV n A)}
    (hE : ∀ i, ∀ x ∈ M, (vecVecDual n q).E i x ∈ M) (hF : ∀ i, ∀ x ∈ M, (vecVecDual n q).F i x ∈ M) :
    ∃ I J : Ideal A, M = I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A} := by
  obtain ⟨N', hN'⟩ := hN.exists_left_inv
  have hu : n = 1 → IsUnit ((q : A) + ((q⁻¹ : Aˣ) : A)) := fun h => by
    subst h; simpa [qInt_succ, qInt] using hN
  -- the ideal that multiplies `ker qtr` into `M`
  let I : Ideal A :=
    { carrier := {r | ∀ y ∈ LinearMap.ker (qtr (n := n) q), r • y ∈ M}
      add_mem' := fun h h' y hy => by rw [add_smul]; exact M.add_mem (h y hy) (h' y hy)
      zero_mem' := fun y _ => by rw [zero_smul]; exact M.zero_mem
      smul_mem' := fun c r h y hy => by rw [smul_assoc]; exact M.smul_mem c (h y hy) }
  let J : Ideal A :=
    { carrier := {r | r • cup n A ∈ M}
      add_mem' := fun {r s} h h' => by
        rw [Set.mem_setOf_eq, add_smul]; exact M.add_mem h h'
      zero_mem' := by rw [Set.mem_setOf_eq, zero_smul]; exact M.zero_mem
      smul_mem' := fun c r h => by
        rw [Set.mem_setOf_eq, smul_assoc]; exact M.smul_mem c h }
  let p : VV n A → VV n A := fun x => x - (N' * qtr q x) • cup n A
  have hp : ∀ x, p x ∈ LinearMap.ker (qtr q) := fun x => by
    rw [LinearMap.mem_ker, map_sub, map_smul, qtr_cup, smul_eq_mul, mul_right_comm, hN', one_mul,
      sub_self]
  have hp2 : ∀ x ∈ LinearMap.ker (qtr q), p x = x := fun x hx => by
    change x - _ = x
    rw [LinearMap.mem_ker.1 hx, mul_zero, zero_smul, sub_zero]
  -- the coordinates of `p x` lie in `I`
  have hI : ∀ x ∈ M, ∀ a b, cf a b (p x) ∈ I := by
    by_cases hn : n = 0
    · subst hn
      intro x _ a b y hy
      have h0 : ∀ z ∈ LinearMap.ker (qtr (n := 0) q), z = 0 := fun z hz => by
        have h1 := LinearMap.mem_ker.1 hz
        rw [qtr, Fin.sum_univ_one, LinearMap.smul_apply, smul_eq_mul, Units.mul_right_eq_zero] at h1
        rw [sum_cf z, Fin.sum_univ_one, Fin.sum_univ_one, h1, zero_smul]
      rw [h0 y hy, smul_zero]; exact M.zero_mem
    · obtain ⟨a₀, b₀, hab, hiso⟩ := exists_isolate q hn hu hE
      let S : Submodule A (VV n A →ₗ[A] A) :=
        { carrier := {φ | ∀ x ∈ M, φ x ∈ I}
          add_mem' := fun h h' x hx => I.add_mem (h x hx) (h' x hx)
          zero_mem' := fun x _ => I.zero_mem
          smul_mem' := fun c φ h x hx => I.mul_mem_left c (h x hx) }
      have hS0 : cf b₀ a₀ ∈ S := fun x hx => by
        let T : Submodule A (VV n A) := M.comap (LinearMap.lsmul A (VV n A) (cf b₀ a₀ x))
        obtain ⟨t1, t2⟩ := gen_mem q (T := T)
          (fun i y hy => by
            have hy' : cf b₀ a₀ x • y ∈ M := hy
            have h := hE i _ hy'
            rw [map_smul] at h; exact h)
          (fun i y hy => by
            have hy' : cf b₀ a₀ x • y ∈ M := hy
            have h := hF i _ hy'
            rw [map_smul] at h; exact h) hu hab (hiso x hx)
        exact fun y hy => ker_le q t1 t2 hy
      obtain ⟨s1, s2⟩ := cf_mem q (S := S) (fun i φ hφ x hx => hφ _ (hE i x hx))
        (fun i φ hφ x hx => hφ _ (hF i x hx)) hu hab hS0
      intro x hx a b
      have h1 := I.mul_mem_left N' (cf_sub_mem q s1 s2 a b x hx)
      convert h1 using 1
      change cf a b (x - _) = _
      have h2 : cf a b (cup n A) = if a = b then 1 else 0 := by
        rw [cup, map_sum]; simp only [cf_eb]
        by_cases h : a = b
        · subst h; simp
        · rw [if_neg h]
          exact Finset.sum_eq_zero fun c _ => if_neg fun h' => h (h'.1.symm.trans h'.2)
      rw [map_sub, map_smul, h2, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul]
      split_ifs
      · linear_combination (-(cf a b x)) * hN'
      · rw [LinearMap.zero_apply]; linear_combination (-(cf a b x)) * hN'
  have hpI : ∀ x ∈ M, p x ∈ I • LinearMap.ker (qtr q) := fun x hx => by
    let P : VV n A →ₗ[A] VV n A :=
      LinearMap.id - (N' • qtr q).smulRight (cup n A)
    have hP : ∀ y, P y = p y := fun y => by
      change y - (N' * qtr q y) • cup n A = _; rfl
    rw [← hp2 _ (hp x), ← hP, sum_cf (p x), map_sum]
    refine Submodule.sum_mem _ fun a _ => ?_
    rw [map_sum]
    refine Submodule.sum_mem _ fun b _ => ?_
    rw [map_smul, hP]
    exact Submodule.smul_mem_smul (hI x hx a b) (hp _)
  have hIM : I • LinearMap.ker (qtr q) ≤ M := Submodule.smul_le.2 fun r hr y hy => hr y hy
  refine ⟨I, J, le_antisymm (fun x hx => ?_) (sup_le hIM ?_)⟩
  · have h1 : (N' * qtr q x) • cup n A ∈ M := by
      have h2 := M.sub_mem hx (hIM (hpI x hx))
      rwa [show x - p x = (N' * qtr q x) • cup n A from sub_sub_cancel _ _] at h2
    rw [show x = p x + (N' * qtr q x) • cup n A from (sub_add_cancel _ _).symm]
    exact Submodule.add_mem_sup (hpI x hx)
      (Submodule.smul_mem_smul (show N' * qtr q x ∈ J from h1) (Submodule.mem_span_singleton_self _))
  · refine Submodule.smul_le.2 fun r hr y hy => ?_
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hy
    rw [smul_comm]; exact M.smul_mem c hr

/-- Conversely every `I · ker qtr + J · cup` is stable. -/
theorem stable_sup (I J : Ideal A) (i : Fin n) (x : VV n A)
    (hx : x ∈ I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A}) :
    (vecVecDual n q).E i x ∈ I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A} ∧
      (vecVecDual n q).F i x ∈ I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A} := by
  have key : ∀ T : Module.End A (VV n A), (∀ y, qtr q (T y) = 0) → T (cup n A) = 0 →
      T x ∈ I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A} := fun T h1 h2 => by
    have h3 : (I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A}).map T
        ≤ I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A} := by
      rw [Submodule.map_sup, Submodule.map_smul'', Submodule.map_smul'', Submodule.map_span,
        Set.image_singleton, h2]
      refine sup_le (le_sup_of_le_left (Submodule.smul_mono le_rfl ?_)) (by simp)
      rintro _ ⟨y, _, rfl⟩
      exact h1 y
    exact h3 (Submodule.mem_map_of_mem hx)
  exact ⟨key _ (qtr_E q i) (E_cup q i), key _ (qtr_F q i) (F_cup q i)⟩

/-- `V ⊗ V^∨ = ker qtr ⊕ A cup` if `[n+1]_q` is a unit. -/
theorem isCompl_ker_cup (hN : IsUnit (qInt q (n + 1) : A)) :
    IsCompl (LinearMap.ker (qtr q)) (Submodule.span A {cup n A}) := by
  obtain ⟨N', hN'⟩ := hN.exists_left_inv
  refine ⟨Submodule.disjoint_def.2 fun x hx hx' => ?_, codisjoint_iff_le_sup.2 fun x _ => ?_⟩
  · obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hx'
    rw [LinearMap.mem_ker, map_smul, qtr_cup, smul_eq_mul, hN.mul_left_eq_zero] at hx
    rw [hx, zero_smul]
  · rw [show x = (x - (N' * qtr q x) • cup n A) + (N' * qtr q x) • cup n A from
      (sub_add_cancel _ _).symm]
    refine Submodule.add_mem_sup ?_ (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _))
    rw [LinearMap.mem_ker, map_sub, map_smul, qtr_cup, smul_eq_mul, mul_right_comm, hN', one_mul,
      sub_self]

/-- The ideals of `stable_eq` are determined by the submodule, for `n ≥ 1`. -/
theorem ideals_unique (hn : n ≠ 0) (hN : IsUnit (qInt q (n + 1) : A)) {I J I' J' : Ideal A}
    (h : I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A}
      = I' • LinearMap.ker (qtr q) ⊔ J' • Submodule.span A {cup n A}) : I = I' ∧ J = J' := by
  have h0 : (0 : Fin (n + 1)) ≠ Fin.last n := fun h => hn (by simpa using (congrArg Fin.val h).symm)
  have hc : cf (A := A) 0 (Fin.last n) (cup n A) = 0 := by
    rw [cup, map_sum]
    exact Finset.sum_eq_zero fun c _ => by rw [cf_eb, if_neg fun h' => h0 (h'.1.symm.trans h'.2)]
  have k1 : ∀ I J : Ideal A, ∀ r : A,
      r ∈ I ↔ r • eb 0 (Fin.last n) ∈ I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A} :=
    fun I J r => by
      refine ⟨fun hr => Submodule.mem_sup_left (Submodule.smul_mem_smul hr (eb_mem_ker q h0)),
        fun hr => ?_⟩
      have h1 : (I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A}).map
          (cf 0 (Fin.last n)) ≤ I := by
        rw [Submodule.map_sup, Submodule.map_smul'', Submodule.map_smul'', Submodule.map_span,
          Set.image_singleton, hc]
        refine sup_le (Submodule.smul_le.2 fun r hr y _ => I.mul_mem_right y hr) (by simp)
      have h2 := h1 (Submodule.mem_map_of_mem hr)
      rwa [map_smul, cf_eb, if_pos ⟨rfl, rfl⟩, smul_eq_mul, mul_one] at h2
  have k2 : ∀ I J : Ideal A, ∀ r : A,
      r ∈ J ↔ r • cup n A ∈ I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A} :=
    fun I J r => by
      refine ⟨fun hr => Submodule.mem_sup_right
        (Submodule.smul_mem_smul hr (Submodule.mem_span_singleton_self _)), fun hr => ?_⟩
      have h1 : (I • LinearMap.ker (qtr q) ⊔ J • Submodule.span A {cup n A}).map (qtr q) ≤ J := by
        rw [Submodule.map_sup, Submodule.map_smul'', Submodule.map_smul'']
        refine sup_le (Submodule.smul_le.2 fun r _ y hy => ?_)
          (Submodule.smul_le.2 fun r hr y _ => J.mul_mem_right y hr)
        obtain ⟨z, hz, rfl⟩ := hy
        rw [LinearMap.mem_ker.1 hz, smul_zero]; exact J.zero_mem
      have h2 := h1 (Submodule.mem_map_of_mem hr)
      rw [map_smul, qtr_cup, smul_eq_mul] at h2
      exact (Ideal.mul_unit_mem_iff_mem J hN).1 h2
  exact ⟨Ideal.ext fun r => by rw [k1 I J, h, ← k1 I' J'], Ideal.ext fun r => by rw [k2 I J, h, ← k2 I' J']⟩

/-- **Over a field** (a ring with no ideals except `0` and itself) the stable submodules of `V ⊗ V^∨`
are `0`, `A cup`, `ker qtr` and everything. -/
theorem stable_cases [IsSimpleOrder (Ideal A)] (hN : IsUnit (qInt q (n + 1) : A))
    {M : Submodule A (VV n A)} (hE : ∀ i, ∀ x ∈ M, (vecVecDual n q).E i x ∈ M)
    (hF : ∀ i, ∀ x ∈ M, (vecVecDual n q).F i x ∈ M) :
    M = ⊥ ∨ M = Submodule.span A {cup n A} ∨ M = LinearMap.ker (qtr q) ∨ M = ⊤ := by
  obtain ⟨I, J, rfl⟩ := stable_eq q hN hE hF
  rcases eq_bot_or_eq_top I with rfl | rfl <;> rcases eq_bot_or_eq_top J with rfl | rfl
  · left; simp
  · right; left; simp
  · right; right; left; simp
  · right; right; right
    rw [Submodule.top_smul, Submodule.top_smul]; exact (isCompl_ker_cup q hN).sup_eq_top

/-- **The octet is irreducible.** Over a field in which `[n+1]_q ≠ 0`, `ker qtr` has no stable
submodules except `0` and itself. -/
theorem octet_irreducible [IsSimpleOrder (Ideal A)] (hN : IsUnit (qInt q (n + 1) : A))
    {M : Submodule A (VV n A)} (hM : M ≤ LinearMap.ker (qtr q))
    (hE : ∀ i, ∀ x ∈ M, (vecVecDual n q).E i x ∈ M) (hF : ∀ i, ∀ x ∈ M, (vecVecDual n q).F i x ∈ M) :
    M = ⊥ ∨ M = LinearMap.ker (qtr q) := by
  obtain ⟨I, J, h⟩ := stable_eq q hN hE hF
  have hJ : J • Submodule.span A {cup n A} = ⊥ := by
    have h1 : J • Submodule.span A {cup n A} ≤ M := h ▸ le_sup_right
    exact le_bot_iff.1 ((isCompl_ker_cup q hN).disjoint (h1.trans hM) Submodule.smul_le_right)
  rw [hJ, sup_bot_eq] at h
  rcases eq_bot_or_eq_top I with rfl | rfl
  · left; rw [h, Submodule.bot_smul]
  · right; rw [h, Submodule.top_smul]

/-- `ker qtr` is free: its elements are determined by the coordinates other than the first, and these
are arbitrary. -/
noncomputable def kerEquiv : LinearMap.ker (qtr (n := n) q) ≃ₗ[A]
    ({p : Fin (n + 1) × Fin (n + 1) // p ≠ (0, 0)} → A) :=
  LinearEquiv.ofBijective
    (LinearMap.pi fun p => (cf p.1.1 p.1.2) ∘ₗ (LinearMap.ker (qtr q)).subtype) <| by
    have hq : ∀ x : VV n A, (∀ p : Fin (n + 1) × Fin (n + 1), p ≠ (0, 0) → cf p.1 p.2 x = 0) →
        x = cf 0 0 x • eb 0 0 := fun x hx => by
      conv_lhs => rw [sum_cf x]
      rw [Finset.sum_eq_single 0, Finset.sum_eq_single 0]
      · exact fun b _ hb => by rw [hx (0, b) fun h => hb (Prod.ext_iff.1 h).2, zero_smul]
      · exact fun h => absurd (Finset.mem_univ _) h
      · exact fun a _ ha => Finset.sum_eq_zero fun b _ => by
          rw [hx (a, b) fun h => ha (Prod.ext_iff.1 h).1, zero_smul]
      · exact fun h => absurd (Finset.mem_univ _) h
    refine ⟨(injective_iff_map_eq_zero _).2 fun x hx => Subtype.ext ?_, fun φ => ?_⟩
    · have h1 := hq x fun p hp => congrFun hx ⟨p, hp⟩
      have h2 := LinearMap.mem_ker.1 x.2
      rw [h1, map_smul, qtr_eb, if_pos rfl, smul_eq_mul, Units.mul_left_eq_zero] at h2
      rw [h1, h2, zero_smul]; rfl
    · let y : VV n A := ∑ p : {p : Fin (n + 1) × Fin (n + 1) // p ≠ (0, 0)}, φ p • eb p.1.1 p.1.2
      refine ⟨⟨y - ((((mu q (0 : Fin (n + 1)))⁻¹ : Aˣ) : A) * qtr q y) • eb 0 0, ?_⟩, funext fun p => ?_⟩
      · rw [LinearMap.mem_ker, map_sub, map_smul, qtr_eb, if_pos rfl, smul_eq_mul, mul_right_comm,
          Units.inv_mul, one_mul, sub_self]
      · rw [LinearMap.pi_apply, LinearMap.comp_apply, Submodule.subtype_apply, map_sub, map_smul, cf_eb, if_neg fun h => p.2 (Prod.ext h.1.symm h.2.symm), smul_zero,
          sub_zero, map_sum, Finset.sum_eq_single p]
        · rw [map_smul, cf_eb, if_pos ⟨rfl, rfl⟩, smul_eq_mul, mul_one]
        · intro r _ hr
          rw [map_smul, cf_eb, if_neg fun h => hr (Subtype.ext (Prod.ext h.1 h.2)), smul_zero]
        · exact fun h => absurd (Finset.mem_univ _) h

/-- `ker qtr` is free of rank `(n+1)² − 1`. -/
theorem finrank_ker_qtr [Nontrivial A] :
    Module.finrank A (LinearMap.ker (qtr (n := n) (A := A) q)) = (n + 1) ^ 2 - 1 := by
  rw [(kerEquiv q).finrank_eq, Module.finrank_pi]
  simp [Fintype.card_subtype_compl, sq]

end QWt

end QuantumWeight
