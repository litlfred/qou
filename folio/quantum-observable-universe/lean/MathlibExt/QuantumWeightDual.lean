import MathlibExt.QuantumWeightStability
import Mathlib.LinearAlgebra.Contraction

/-!
# Dual modules, and complete reducibility from tensor products of simple modules

Let `V` be a finite-dimensional weight module of `U_q(𝔤)`. The antipode `S(E_i) = −E_i K_i^{−1}`,
`S(F_i) = −K_i F_i` makes the dual space a weight module `V^∨` (`dual`): `x ∈ U_q(𝔤)` acts by the
transpose of `S(x)`.

* `exists_invt_dual`: the element of `V ⊗ V^∨` that corresponds to `id_V` is invariant.
* `irr_dual`, `exists_iso_dual_dual`: if `V` is simple, `V^∨` is simple, and `V^∨∨ ≅ V`.

**Theorem** (`isSimple_of_tensor`, `exists_isCompl_of_tensor`). Let `K` be a field of characteristic
`0` in which `[m]_{q_i} ≠ 0` for `m ≠ 0`. Suppose that every dominant weight is the highest weight of
a simple module, and that the tensor product of two simple modules is completely reducible. Then
every highest-weight module is simple, and every finite-dimensional weight module is completely
reducible.

*Proof.* The three inputs of `MathlibExt/QuantumWeightSplitting.lean` are the hypothesis on tensor
products, `exists_acting`, and the invariant vectors of `V ⊗ V^∨` and of `V^∨ ⊗ V^∨∨ ≅ V^∨ ⊗ V`. So
highest-weight modules are simple (`isSimple_of_inputs`), and then every finite-dimensional module is
a sum of simple modules (`exists_isCompl`). ∎

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

universe u

open TensorProduct

namespace QuantumWeight

section Serre

variable {A 𝓔 : Type*} [CommRing A] [Ring 𝓔] [Algebra A 𝓔] (c : Aˣ)

/-- The Serre expression is homogeneous. -/
lemma serre_smul (n : ℕ) (s t : A) {x y : 𝓔} (h : serre c n x y = 0) :
    serre c n (s • x) (t • y) = 0 := by
  have h1 := congrArg ((s ^ n * t) • ·) h
  simp only [smul_zero] at h1
  rw [← h1, serre, serre, Finset.smul_sum]
  refine Finset.sum_congr rfl fun r hr => ?_
  have hr : n = (n - r) + r := by rw [Finset.mem_range] at hr; omega
  rw [smul_pow, smul_pow, smul_mul_smul_comm, smul_mul_smul_comm, smul_smul, smul_smul]
  congr 1
  conv_rhs => rw [hr, pow_add, ← hr]
  ring

/-- Multiplication by elements that commute up to scalars keeps the Serre relation. -/
lemma serre_mul_right {n : ℕ} (hn : n = 1 ∨ n = 2) {α β : A} {x y u w : 𝓔}
    (hux : u * x = α • (x * u)) (huy : u * y = β • (y * u)) (hwx : w * x = β • (x * w))
    (hwu : w * u = u * w) (h : serre c n x y = 0) : serre c n (x * u) (y * w) = 0 := by
  have hux' : ∀ z, u * (x * z) = α • (x * (u * z)) := fun z => by
    rw [← mul_assoc, hux, smul_mul_assoc, mul_assoc]
  have huy' : ∀ z, u * (y * z) = β • (y * (u * z)) := fun z => by
    rw [← mul_assoc, huy, smul_mul_assoc, mul_assoc]
  have hwx' : ∀ z, w * (x * z) = β • (x * (w * z)) := fun z => by
    rw [← mul_assoc, hwx, smul_mul_assoc, mul_assoc]
  have hwu' : ∀ z, w * (u * z) = u * (w * z) := fun z => by rw [← mul_assoc, hwu, mul_assoc]
  rcases hn with rfl | rfl
  · rw [serre_one_eq] at h ⊢
    have h1 := congrArg (fun z => β • (z * (u * w))) h
    simp only [sub_mul, mul_assoc, smul_sub, zero_mul, smul_zero] at h1
    simp only [mul_assoc, huy', hwx', hwu, mul_smul_comm]
    exact h1
  · rw [serre_two_eq] at h ⊢
    have h1 := congrArg (fun z => (α * β * β) • (z * (u * (u * w)))) h
    simp only [sub_mul, add_mul, mul_assoc, smul_sub, smul_add, zero_mul, smul_zero,
      smul_mul_assoc, smul_smul] at h1
    simp only [mul_assoc, huy', hux', hwx', hwu, mul_smul_comm, smul_mul_assoc,
      smul_smul]
    rw [← h1]
    congr 1
    · congr 1
      congr 1; ring
    · congr 1; ring

/-- The transpose, as an endomorphism. -/
def transp {M : Type*} [AddCommGroup M] [Module A M] (x : Module.End A M) :
    Module.End A (Module.Dual A M) := x.dualMap

lemma transp_apply {M : Type*} [AddCommGroup M] [Module A M] (x : Module.End A M)
    (φ : Module.Dual A M) (z : M) : transp x φ z = φ (x z) := rfl

lemma transp_mul {M : Type*} [AddCommGroup M] [Module A M] (x y : Module.End A M) :
    transp x * transp y = transp (y * x) := rfl

lemma transp_smul {M : Type*} [AddCommGroup M] [Module A M] (k : A) (x : Module.End A M) :
    transp (k • x) = k • transp x :=
  LinearMap.ext fun φ => LinearMap.ext fun z => map_smul φ k (x z)

lemma transp_zero {M : Type*} [AddCommGroup M] [Module A M] :
    transp (0 : Module.End A M) = 0 :=
  LinearMap.ext fun φ => LinearMap.ext fun _ => map_zero φ

lemma transp_sub {M : Type*} [AddCommGroup M] [Module A M] (x y : Module.End A M) :
    transp (x - y) = transp x - transp y :=
  LinearMap.ext fun φ => LinearMap.ext fun z => map_sub φ (x z) (y z)

lemma serre_transp {M : Type*} [AddCommGroup M] [Module A M] {n : ℕ} (hn : n = 1 ∨ n = 2)
    {x y : Module.End A M} (h : serre c n x y = 0) :
    serre c n (transp x) (transp y) = 0 := by
  rcases hn with rfl | rfl
  · rw [serre_one_eq] at h ⊢
    rw [transp_mul, transp_mul, ← transp_sub, ← neg_sub, h, neg_zero, transp_zero]
  · rw [serre_two_eq] at h ⊢
    rw [← transp_zero, ← h]
    simp only [transp_mul]
    refine LinearMap.ext fun φ => LinearMap.ext fun z => ?_
    simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply, transp_apply,
      map_sub, map_add, map_smul, ← mul_assoc]
    ring

end Serre

lemma qIntZ_neg {A : Type*} [CommRing A] (c : Aˣ) (m : ℤ) : qIntZ c (-m) = -qIntZ c m := by
  obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
  · rw [qIntZ_neg_natCast, qIntZ_natCast]
  · rw [neg_neg, qIntZ_neg_natCast, qIntZ_natCast, neg_neg]

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

section Ring

variable {A : Type*} [CommRing A] {q : Aˣ}

lemma P_Kz {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QWt q a d 𝓔) (i : I) (z : ℤ) (μ : I → ℤ) :
    ρ.P μ * ρ.Kz i z = ρ.Kz i z * ρ.P μ := by
  rw [Kz, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun ν _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, ρ.P_mul, ρ.P_mul]
  by_cases h : μ = ν
  · subst h; rfl
  · rw [if_neg h, if_neg (Ne.symm h)]

lemma Kz_mul_neg {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QWt q a d 𝓔) (i : I) (z : ℤ) :
    ρ.Kz i z * ρ.Kz i (-z) = 1 := ρ.ext_right fun μ => by
  rw [mul_assoc, Kz_P, mul_smul_comm, Kz_P, smul_smul, ← Units.val_mul, ← zpow_add, neg_mul,
    neg_add_cancel, zpow_zero, Units.val_one, one_smul, one_mul]

variable {M : Type*} [AddCommGroup M] [Module A M]
  (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
  (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1)

include hs in
/-- `[S(E_i), S(F_j)]`, up to order. -/
lemma antipode_EF {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QWt q a d 𝓔) (i j : I) :
    ρ.Kz j 1 * ρ.F j * (ρ.E i * ρ.Kz i (-1)) - ρ.E i * ρ.Kz i (-1) * (ρ.Kz j 1 * ρ.F j)
      = -(((q ^ d j) ^ (a j i - a j j) : Aˣ) : A) •
          ((ρ.E i * ρ.F j - ρ.F j * ρ.E i) * (ρ.Kz j 1 * ρ.Kz i (-1))) := by
  have h1 : ρ.Kz j 1 * ρ.F j * (ρ.E i * ρ.Kz i (-1)) = (((q ^ d j) ^ (a j i - a j j) : Aˣ) : A) •
      (ρ.F j * ρ.E i * (ρ.Kz j 1 * ρ.Kz i (-1))) := by
    rw [Kz_F, smul_mul_assoc, mul_assoc, ← mul_assoc (ρ.Kz j 1), Kz_E, smul_mul_assoc,
      mul_smul_comm, smul_smul, ← Units.val_mul, ← zpow_add, mul_assoc, mul_assoc]
    congr 3; ring
  have h2 : ρ.E i * ρ.Kz i (-1) * (ρ.Kz j 1 * ρ.F j) = (((q ^ d j) ^ (a j i - a j j) : Aˣ) : A) •
      (ρ.E i * ρ.F j * (ρ.Kz j 1 * ρ.Kz i (-1))) := by
    rw [Kz_F, mul_smul_comm, mul_assoc, ← mul_assoc (ρ.Kz i (-1)), Kz_F, smul_mul_assoc,
      mul_smul_comm, smul_smul, show -(-1 * a i j) = 1 * a i j by ring, qpow_symm hs i j, ← Units.val_mul, ← zpow_add, mul_assoc, mul_assoc,
      (ρ.Kz_commute i j (-1) 1).eq]
    congr 3; ring
  rw [h1, h2, neg_smul, sub_mul, smul_sub, neg_sub]

/-- **The dual module.** `E_i`, `F_i` act by the transposes of `−E_i K_i^{−1}`, `−K_i F_i`. -/
def dual (ρ : QWt q a d (Module.End A M)) : QWt q a d (Module.End A (Module.Dual A M)) :=
  have hn : ∀ i j, i ≠ j → (1 - a i j).toNat = 1 ∨ (1 - a i j).toNat = 2 := fun i j h => by
    rcases hl i j h with h1 | h1 <;> rw [h1]
    · exact Or.inl rfl
    · exact Or.inr rfl
  { E := fun i => (-1 : A) • transp (ρ.E i * ρ.Kz i (-1))
    F := fun i => (-1 : A) • transp (ρ.Kz i 1 * ρ.F i)
    S := ρ.S.image fun μ => -μ
    P := fun μ => transp (ρ.P (-μ))
    P_mul := fun μ ν => by
      rw [transp_mul, ρ.P_mul]
      by_cases h : μ = ν
      · subst h; rw [if_pos rfl, if_pos rfl]
      · rw [if_neg h, if_neg fun h' => h (neg_injective h').symm, transp_zero]
    P_sum := by
      rw [Finset.sum_image fun _ _ _ _ h => neg_injective h]
      refine LinearMap.ext fun φ => LinearMap.ext fun z => ?_
      simp only [LinearMap.sum_apply, transp_apply, neg_neg]
      rw [← map_sum, ← LinearMap.sum_apply, ρ.P_sum]; rfl
    E_P := fun i μ => by
      rw [smul_mul_assoc, mul_smul_comm, transp_mul, transp_mul, mul_assoc, ← P_Kz, ← mul_assoc, ← mul_assoc,
        ρ.E_P]
      congr 5; abel
    F_P := fun i μ => by
      rw [smul_mul_assoc, mul_smul_comm, transp_mul, transp_mul, mul_assoc, ρ.F_P, ← mul_assoc, ← mul_assoc,
        P_Kz]
      congr 5; abel
    EF := fun i j μ => by
      rw [smul_mul_smul_comm, smul_mul_smul_comm, neg_mul_neg, one_mul, one_smul, one_smul,
        transp_mul, transp_mul]
      rw [← transp_sub, transp_mul, antipode_EF hs, mul_smul_comm, ← mul_assoc, P_EF]
      split_ifs with h
      · subst h
        rw [sub_self, zpow_zero, Units.val_one, neg_smul, one_smul, Kz_mul_neg, mul_one, ← neg_smul]
        have h1 : -qIntZ (q ^ d i) ((-μ) i) = qIntZ (q ^ d i) (μ i) := by
          have h2 := qIntZ_neg (q ^ d i) (μ i)
          rw [Pi.neg_apply, h2, neg_neg]
        rw [h1, transp_smul]
      · rw [zero_mul, smul_zero, transp_zero]
    serre_E := fun i j h =>
      serre_smul (q ^ d i) _ (-1) (-1) (serre_transp (q ^ d i) (hn i j h)
        (serre_mul_right (q ^ d i) (hn i j h) (ρ.Kz_E i i (-1)) (ρ.Kz_E i j (-1))
          (by rw [Kz_E, qpow_symm hs j i]) (ρ.Kz_commute j i (-1) (-1)).eq (ρ.serre_E i j h)))
    serre_F := fun i j h => by
      have h1 := serre_smul (q ^ d i) _ (-1) (-1) (serre_transp (q ^ d i) (hn i j h)
        (serre_smul (q ^ d i) _ (((q ^ d i) ^ (-(1 * a i i)) : Aˣ) : A)
          (((q ^ d j) ^ (-(1 * a j j)) : Aˣ) : A)
          (serre_mul_right (q ^ d i) (hn i j h) (ρ.Kz_F i i 1) (ρ.Kz_F i j 1)
            (by rw [Kz_F, ← neg_mul, ← neg_mul, qpow_symm hs j i]) (ρ.Kz_commute j i 1 1).eq
            (ρ.serre_F i j h))))
      rw [← Kz_F, ← Kz_F] at h1
      exact h1 }

variable (ρ : QWt q a d (Module.End A M))

lemma dual_E (i : I) (φ : Module.Dual A M) (x : M) :
    (ρ.dual hs hl).E i φ x = -φ (ρ.E i (ρ.Kz i (-1) x)) :=
  neg_one_mul (φ (ρ.E i (ρ.Kz i (-1) x)))

lemma dual_F (i : I) (φ : Module.Dual A M) (x : M) :
    (ρ.dual hs hl).F i φ x = -φ (ρ.Kz i 1 (ρ.F i x)) :=
  neg_one_mul (φ (ρ.Kz i 1 (ρ.F i x)))

lemma dual_P (μ : I → ℤ) (φ : Module.Dual A M) (x : M) :
    (ρ.dual hs hl).P μ φ x = φ (ρ.P (-μ) x) := rfl

lemma dual_Kz (i : I) (z : ℤ) (φ : Module.Dual A M) (x : M) :
    (ρ.dual hs hl).Kz i z φ x = φ (ρ.Kz i (-z) x) := by
  change (Finset.sum (ρ.S.image fun μ => -μ) _ : Module.End A (Module.Dual A M)) φ x = _
  rw [Finset.sum_image fun _ _ _ _ h => neg_injective h, LinearMap.sum_apply, LinearMap.sum_apply,
    Kz, LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun μ _ => ?_
  rw [LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, dual_P, neg_neg,
    Pi.neg_apply, mul_neg, neg_mul]

end Ring

section Field

variable {K : Type u} [Field K] {q : Kˣ} (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i)
  (hd : ∀ i, a i i = 2) (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1)

/-- The element of `V ⊗ V^∨` that corresponds to the identity is invariant. -/
lemma exists_invt_dual {V : Type u} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    [Nontrivial V] (ρ : QWt q a d (Module.End K V)) :
    ∃ c, c ≠ 0 ∧ (ρ.tensor (ρ.dual hs hl) hs hd hl).Invt c := by
  let Φ : V ⊗[K] Module.Dual K V ≃ₗ[K] Module.End K V :=
    (TensorProduct.comm K V (Module.Dual K V)).trans
      (dualTensorHomEquiv K V V)
  have hΦ : ∀ v φ x, Φ (v ⊗ₜ φ) x = φ x • v := fun v φ x => by
    change dualTensorHomEquiv K V V (φ ⊗ₜ v) x = _
    rw [dualTensorHomEquiv, dualTensorHomEquivOfBasis_apply, dualTensorHom_apply]
  set θ := ρ.tensor (ρ.dual hs hl) hs hd hl
  have hE : ∀ i t, Φ (θ.E i t) = ρ.E i * Φ t * ρ.Kz i (-1) - Φ t * (ρ.E i * ρ.Kz i (-1)) := by
    intro i t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]; noncomm_ring
    | tmul v φ =>
      refine LinearMap.ext fun x => ?_
      rw [tensor_E, map_add, LinearMap.add_apply, hΦ, hΦ, dual_Kz, dual_E, LinearMap.sub_apply,
        Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply, hΦ,
        hΦ, map_smul, neg_smul, sub_eq_add_neg]
  have hF : ∀ i t, Φ (θ.F i t) = ρ.F i * Φ t - ρ.Kz i (-1) * Φ t * (ρ.Kz i 1 * ρ.F i) := by
    intro i t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]; noncomm_ring
    | tmul v φ =>
      refine LinearMap.ext fun x => ?_
      rw [tensor_F, map_add, LinearMap.add_apply, hΦ, hΦ, dual_F, LinearMap.sub_apply,
        Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply, hΦ,
        hΦ, map_smul, map_smul, neg_smul, sub_eq_add_neg]
  have hP : ∀ t, Φ (θ.P 0 t) = ∑ ν ∈ ρ.S, ρ.P ν * Φ t * ρ.P ν := by
    intro t
    have h1 : θ.P 0 t = ∑ ν ∈ ρ.S, TensorProduct.map (ρ.P ν) ((ρ.dual hs hl).P (0 - ν)) t := by
      change Module.endTensorEndAlgHom (R := K) (S := K) (A := K) (tP ρ (ρ.dual hs hl) 0) t = _
      rw [tP, map_sum, LinearMap.sum_apply]; rfl
    rw [h1, map_sum]
    refine Finset.sum_congr rfl fun ν _ => ?_
    clear h1
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]; noncomm_ring
    | tmul v φ =>
      refine LinearMap.ext fun x => ?_
      rw [map_tmul, hΦ, dual_P, Module.End.mul_apply, Module.End.mul_apply, hΦ, map_smul, zero_sub,
        neg_neg]
  refine ⟨Φ.symm 1, fun h => ?_, ?_, fun i => ?_, fun i => ?_⟩
  · rw [LinearEquiv.map_eq_zero_iff] at h
    exact one_ne_zero h
  · refine Φ.injective ?_
    rw [hP, LinearEquiv.apply_symm_apply, ← ρ.P_sum]
    exact Finset.sum_congr rfl fun ν _ => by rw [ρ.P_sum, mul_one, ρ.P_mul, if_pos rfl]
  · refine Φ.injective ?_
    rw [hE, LinearEquiv.apply_symm_apply, map_zero, mul_one, one_mul, sub_self]
  · refine Φ.injective ?_
    have h1 := ρ.Kz_mul_neg i (-1)
    rw [neg_neg] at h1
    rw [hF, LinearEquiv.apply_symm_apply, map_zero, mul_one, mul_one, ← mul_assoc, h1, one_mul,
      sub_self]

lemma dual_isSimple {V : Type u} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    {ρ : QWt q a d (Module.End K V)} (h : ρ.IsSimple) : (ρ.dual hs hl).IsSimple := by
  intro L hL
  have hKK : ∀ i (x : V), ρ.Kz i (-1) (ρ.Kz i 1 x) = x := fun i x => ρ.Kz_neg_Kz i 1 x
  have hK : ∀ i z, ∀ x ∈ L.dualCoannihilator, ρ.Kz i z x ∈ L.dualCoannihilator := by
    intro i z x hx
    rw [Submodule.mem_dualCoannihilator] at hx ⊢
    intro φ hφ
    have h1 := hx _ (hL.Kz i (-z) hφ)
    rwa [dual_Kz, neg_neg] at h1
  have hann : ρ.Stable L.dualCoannihilator := by
    refine ⟨fun i x hx => ?_, fun i x hx => ?_, fun μ x hx => ?_⟩
    · have h1 := hK i 1 x hx
      rw [Submodule.mem_dualCoannihilator] at h1 ⊢
      intro φ hφ
      have h2 := h1 _ (hL.E i φ hφ)
      rwa [dual_E, hKK, neg_eq_zero] at h2
    · rw [Submodule.mem_dualCoannihilator] at hx ⊢
      intro φ hφ
      have h2 := hx _ (hL.F i _ (hL.Kz i 1 hφ))
      rwa [dual_F, dual_Kz, hKK, neg_eq_zero] at h2
    · rw [Submodule.mem_dualCoannihilator] at hx ⊢
      intro φ hφ
      have h2 := hx _ (hL.P (-μ) φ hφ)
      rwa [dual_P, neg_neg] at h2
  rw [← Subspace.dualCoannihilator_dualAnnihilator_eq (W := L)]
  rcases h _ hann with h1 | h1
  · exact Or.inr (by rw [h1, Submodule.dualAnnihilator_bot])
  · exact Or.inl (by rw [h1, Submodule.dualAnnihilator_top])

variable {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
  (hgen : ∀ (i : I) (m : ℤ), m ≠ 0 → qIntZ (q ^ d i) m ≠ 0)

lemma Irr.nontrivial {V : Type*} [AddCommGroup V] [Module K V] {ρ : QWt q a d (Module.End K V)}
    (h : ρ.Irr) : Nontrivial V := by
  obtain ⟨-, _, v, hv, -⟩ := h
  exact ⟨v, 0, hv⟩

include hht in
lemma Irr.finiteDimensional {V : Type*} [AddCommGroup V] [Module K V]
    {ρ : QWt q a d (Module.End K V)} (h : ρ.Irr) : FiniteDimensional K V := by
  obtain ⟨-, _, _, -, h⟩ := h
  exact h.finiteDimensional hht

include hd hht hgen in
/-- The dual of a simple module is simple. -/
lemma irr_dual {V : Type u} [AddCommGroup V] [Module K V] {ρ : QWt q a d (Module.End K V)}
    (h : ρ.Irr) : (ρ.dual hs hl).Irr := by
  haveI := h.nontrivial
  haveI := h.finiteDimensional hht
  obtain ⟨φ, hφ⟩ := exists_ne (0 : Module.Dual K V)
  have h1 := dual_isSimple hs hl h.1
  obtain ⟨lam, v, hv0, hv⟩ := isHighest_of_isSimple hht hd hgen h1 hφ
  exact ⟨h1, _, v, hv0, hv⟩

include hd hht hgen in
/-- `V^∨∨ ≅ V`: both are simple, with the same weights. -/
lemma exists_iso_dual_dual {V : Type u} [AddCommGroup V] [Module K V]
    {ρ : QWt q a d (Module.End K V)} (h : ρ.Irr) :
    Nonempty (((ρ.dual hs hl).dual hs hl).Iso ρ) := by
  haveI := h.finiteDimensional hht
  obtain ⟨h1, lam, v, hv0, hv⟩ := h
  obtain ⟨h2, κ, w, hw0, hw⟩ := irr_dual hs hd hl hht hgen
    (irr_dual hs hd hl hht hgen ⟨h1, lam, v, hv0, hv⟩)
  have hP : ∀ (μ : I → ℤ) (x : V), ((ρ.dual hs hl).dual hs hl).P μ (Module.Dual.eval K V x)
      = Module.Dual.eval K V (ρ.P μ x) := fun μ x => LinearMap.ext fun φ => by
    rw [dual_P, Module.Dual.eval_apply, dual_P, neg_neg, Module.Dual.eval_apply]
  obtain ⟨y, rfl⟩ := (Module.evalEquiv K V).surjective w
  have hev : ∀ x, Module.evalEquiv K V x = Module.Dual.eval K V x := fun _ => rfl
  have hy : ρ.P κ y = y := (Module.evalEquiv K V).injective (by
    rw [hev, ← hP, ← hev]; exact hw.P_v)
  have hy0 : y ≠ 0 := fun h => hw0 (by rw [h, map_zero])
  have hκ : κ = lam := by
    by_contra hne
    obtain ⟨l, hl'⟩ := exists_word hv hy hy0
    obtain ⟨l', hl''⟩ := exists_word hw (w := Module.Dual.eval K V v)
      (by rw [hP, hv.P_v]) fun h => hv0 ((Module.evalEquiv K V).injective (by rw [hev, h, map_zero]))
    have h3 := ht_wtOf (lam := lam) hht l
    have h4 := ht_wtOf (lam := κ) hht l'
    rw [← hl'] at h3
    rw [← hl''] at h4
    have h5 : l = [] := List.length_eq_zero_iff.mp (by omega)
    exact hne (by rw [hl', h5]; rfl)
  subst hκ
  obtain ⟨e, -⟩ := iso_of_simple hht hw hv hw0 hv0 h2 h1
  exact ⟨e⟩

section Main

variable [CharZero K]
  (H1 : ∀ {M N : Type u} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    {ρ : QWt q a d (Module.End K M)} {σ : QWt q a d (Module.End K N)}, ρ.Irr → σ.Irr →
    (ρ.tensor σ hs hd hl).Reducible)
  (Hex : ∀ ν : I → ℕ, ∃ (N : Type u) (_ : AddCommGroup N) (_ : Module K N)
    (σ : QWt q a d (Module.End K N)) (v : N), v ≠ 0 ∧ σ.IsHighest (fun i => (ν i : ℤ)) v ∧
      σ.IsSimple)
include hht hgen H1 Hex

/-- **Highest-weight modules are simple**, if tensor products of simple modules are completely
reducible. -/
theorem isSimple_of_tensor {V : Type u} [AddCommGroup V] [Module K V]
    {ρ : QWt q a d (Module.End K V)} {lam : I → ℤ} {v : V} (hv : ρ.IsHighest lam v) :
    ρ.IsSimple := by
  refine isSimple_of_inputs hht hs hd hl H1
    (fun hS hα => exists_acting hht hs hd hl H1 Hex hgen hS hα) (fun {N} _ _ σ hσ => ?_) hgen hv
  have hD := irr_dual hs hd hl hht hgen hσ
  haveI := hσ.nontrivial
  haveI := hσ.finiteDimensional hht
  haveI := hD.nontrivial
  obtain ⟨e⟩ := exists_iso_dual_dual hs hd hl hht hgen hσ
  obtain ⟨c, hc0, hc⟩ := exists_invt_dual hs hd hl (σ.dual hs hl)
  refine ⟨_, _, _, σ.dual hs hl, hD, exists_invt_dual hs hd hl σ,
    TensorProduct.map LinearMap.id e.toEquiv.toLinearMap c, fun h => hc0 ?_,
    hc.map (Intertwines.map hs hd hl Intertwines.id e.intertwines)⟩
  exact map_injective (f := (LinearMap.id : Module.Dual K N →ₗ[K] _)) Function.injective_id
    e.toEquiv.injective (h.trans (map_zero _).symm)

/-- **Complete reducibility of every finite-dimensional weight module**, if tensor products of simple
modules are completely reducible. -/
theorem exists_isCompl_of_tensor {V : Type u} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (ρ : QWt q a d (Module.End K V)) : ρ.Reducible := fun _ hN =>
  exists_isCompl hht (fun _ _ _ _ _ _ h => isSimple_of_tensor hs hd hl hht hgen H1 Hex h) ρ hN

end Main

end Field

end QWt

end QuantumWeight
