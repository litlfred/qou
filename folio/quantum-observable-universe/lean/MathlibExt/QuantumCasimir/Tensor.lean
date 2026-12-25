import MathlibExt.QuantumCasimir.Existence
import MathlibExt.QuantumTensorRule

/-!
# Tensor products of weight modules for every Cartan matrix of finite type

`MathlibExt/QuantumWeightTensor.lean` proves the Serre relations of a tensor product for `a_{ij} ∈ {0, −1}` by
a computation with words. Here they are proved for every Cartan matrix of finite type.

* `tensorPre`: the tensor product of two weight modules without its Serre relations;
* `TensorSerre ρ σ`: the Serre relations for the operators `Δ(E_i)`, `Δ(F_i)`;
* `tensorSerre_quantum`: they hold if the `q_i − q_i⁻¹` and the `[m]_{q_i}`, `m ≠ 0`, are units, because then
  the Serre relations follow from the other relations (`QPre.serre_F`);
* `tensorSerre_one`: they hold for `q = 1` over any commutative ring, because `∑_r (−1)^r [n choose r] x^{n−r} y x^r`
  is `(ad x)^n y`, and `Δ(E_i) = E_i ⊗ 1 + 1 ⊗ E_i`;
* `QWt.tensorOf`: the tensor product of two weight modules;
* `finrank_tensorOf`: its weight multiplicities.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §3.1.4
-/

open TensorProduct

namespace QuantumWeight

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

section Classical

variable {A 𝓔 : Type*} [CommRing A] [Ring 𝓔] [Algebra A 𝓔]

variable (A) in
/-- `ad x`. -/
def adL (x : 𝓔) : Module.End A 𝓔 := LinearMap.mulLeft A x - LinearMap.mulRight A x

lemma adL_apply (x y : 𝓔) : adL A x y = x * y - y * x := rfl

/-- The classical Serre expression is `(ad x)^n y`. -/
lemma serre_one_ad (n : ℕ) (x y : 𝓔) : serre (1 : Aˣ) n x y = (adL A x ^ n) y := by
  have hc : Commute (-LinearMap.mulRight A x) (LinearMap.mulLeft A x) :=
    (LinearMap.commute_mulLeft_right (R := A) x x).symm.neg_left
  rw [adL, sub_eq_neg_add, hc.add_pow, LinearMap.sum_apply, serre]
  refine Finset.sum_congr rfl fun r _ => ?_
  have h1 : ((-LinearMap.mulRight A x) ^ r * LinearMap.mulLeft A x ^ (n - r)
      * ((n.choose r : ℕ) : Module.End A 𝓔)) y
      = ((-1 : A) ^ r * (n.choose r : A)) • (x ^ (n - r) * y * x ^ r) := by
    rw [neg_pow (LinearMap.mulRight A x), LinearMap.pow_mulRight, LinearMap.pow_mulLeft, Module.End.mul_apply,
      Module.End.natCast_apply, map_nsmul, ← Nat.cast_smul_eq_nsmul A, mul_comm ((-1 : A) ^ r), mul_smul]
    congr 1
    rw [Module.End.mul_apply, Module.End.mul_apply, LinearMap.mulLeft_apply, LinearMap.mulRight_apply]
    rcases Nat.even_or_odd r with hr | hr
    · rw [hr.neg_one_pow, hr.neg_one_pow, one_smul]; rfl
    · rw [hr.neg_one_pow, hr.neg_one_pow, neg_one_smul]; rfl
  rw [h1, qBinom_one]

/-- The classical Serre relation for `x + u` and `y + w`, where `x, y` commute with `u, w`. -/
lemma serre_one_comm_add {n : ℕ} {x y u w : 𝓔} (hxu : Commute x u) (hxw : Commute x w)
    (huy : Commute u y) (h1 : serre (1 : Aˣ) n x y = 0) (h2 : serre (1 : Aˣ) n u w = 0) :
    serre (1 : Aˣ) n (x + u) (y + w) = 0 := by
  have hadd : adL A (x + u) = adL A x + adL A u := LinearMap.ext fun z => by
    simp only [adL_apply, LinearMap.add_apply]; noncomm_ring
  have hc : Commute (adL A x) (adL A u) := LinearMap.ext fun z => by
    simp only [Module.End.mul_apply, adL_apply]
    have e1 : x * (u * z) = u * (x * z) := by rw [← mul_assoc, hxu.eq, mul_assoc]
    have e2 : z * u * x = z * x * u := by rw [mul_assoc, ← hxu.eq, mul_assoc]
    simp only [mul_sub, sub_mul, e1, e2, ← mul_assoc]
    abel
  have key : ∀ (D D' : Module.End A 𝓔) (z : 𝓔), Commute D D' → D' z = 0 → ∀ k : ℕ,
      ((D + D') ^ k) z = (D ^ k) z := fun D D' z hD hz k => by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [pow_succ', Module.End.mul_apply, ih, LinearMap.add_apply, ← Module.End.mul_apply D' (D ^ k),
        ← (hD.pow_left k).eq, Module.End.mul_apply (D ^ k), hz, map_zero, add_zero, pow_succ',
        Module.End.mul_apply]
  rw [serre_one_ad] at h1 h2 ⊢
  rw [map_add, hadd, key _ _ y hc (by rw [adL_apply, huy.eq, sub_self]), h1, add_comm (adL A x),
    key _ _ w hc.symm (by rw [adL_apply, hxw.eq, sub_self]), h2, add_zero]

end Classical

namespace QWt

section Pre

variable {A : Type*} [CommRing A] {q : Aˣ} {𝓔₁ 𝓔₂ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂]
  [Algebra A 𝓔₂] (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂)

/-- The tensor product without its Serre relations. -/
def tensorPre (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) : QPre q a d (𝓔₁ ⊗[A] 𝓔₂) where
  E := tE ρ σ
  F := tF ρ σ
  S := (ρ.S ×ˢ σ.S).image fun p => p.1 + p.2
  P := tP ρ σ
  P_mul := tP_mul_tP ρ σ
  P_sum := sum_tP ρ σ
  E_P := tE_tP ρ σ
  F_P := tF_tP ρ σ
  EF := tE_tF_tP ρ σ hs

end Pre

/-- The Serre relations of the tensor product. -/
def TensorSerre {A : Type*} [CommRing A] {q : Aˣ} {𝓔₁ 𝓔₂ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂]
    [Algebra A 𝓔₂] (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) : Prop :=
  ∀ i j, i ≠ j → serre (q ^ d i) (1 - a i j).toNat (tE ρ σ i) (tE ρ σ j) = 0 ∧
    serre (q ^ d i) (1 - a i j).toNat (tF ρ σ i) (tF ρ σ j) = 0

/-- **Tensor products satisfy the Serre relations**, for `q` such that the `q_i − q_i⁻¹` and the `[m]_{q_i}`
are units. -/
theorem tensorSerre_quantum {A : Type*} [CommRing A] {q : Aˣ} {𝓔₁ 𝓔₂ : Type*} [Ring 𝓔₁]
    [Algebra A 𝓔₁] [Ring 𝓔₂] [Algebra A 𝓔₂] (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) (h : FinType a d)
    (hoff : ∀ i j, i ≠ j → a i j ≤ 0)
    (hδ : ∀ i, IsUnit (((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A)))
    (hU : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (A := A) (q ^ d i) m)) :
    TensorSerre ρ σ :=
  fun _ _ hij => ⟨(ρ.tensorPre σ h.symm).serre_E h hoff hδ hU hij,
    (ρ.tensorPre σ h.symm).serre_F h hoff hδ hU hij⟩

lemma Kz_one {A 𝓔 : Type*} [CommRing A] [Ring 𝓔] [Algebra A 𝓔] (ρ : QWt (1 : Aˣ) a d 𝓔) (i : I)
    (z : ℤ) : ρ.Kz i z = 1 := by
  rw [Kz, ← ρ.P_sum]
  exact Finset.sum_congr rfl fun μ _ => by simp

/-- **Tensor products satisfy the Serre relations for `q = 1`**, over any commutative ring. -/
theorem tensorSerre_one {A : Type*} [CommRing A] {𝓔₁ 𝓔₂ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂]
    [Algebra A 𝓔₂] (ρ : QWt (1 : Aˣ) a d 𝓔₁) (σ : QWt (1 : Aˣ) a d 𝓔₂) : TensorSerre ρ σ := by
  intro i j hij
  have hc : ∀ (x : 𝓔₁) (y : 𝓔₂), Commute (x ⊗ₜ[A] (1 : 𝓔₂)) ((1 : 𝓔₁) ⊗ₜ[A] y) := fun x y => by
    rw [Commute, SemiconjBy, Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul,
      one_mul, one_mul, mul_one, mul_one]
  have h1 := ρ.serre_E i j hij
  have h2 := σ.serre_E i j hij
  have h3 := ρ.serre_F i j hij
  have h4 := σ.serre_F i j hij
  rw [one_pow] at h1 h2 h3 h4 ⊢
  constructor
  · rw [tE, tE, Kz_one, Kz_one]
    refine serre_one_comm_add (hc _ _) (hc _ _) (hc _ _).symm ?_ ?_
    · rw [serre_tmul_left _ _ (Commute.one_left 1), h1, zero_tmul]
    · rw [serre_tmul_right _ _ (Commute.one_left 1), h2, tmul_zero]
  · rw [tF, tF, Kz_one, Kz_one]
    refine serre_one_comm_add (hc _ _) (hc _ _) (hc _ _).symm ?_ ?_
    · rw [serre_tmul_left _ _ (Commute.one_left 1), h3, zero_tmul]
    · rw [serre_tmul_right _ _ (Commute.one_left 1), h4, tmul_zero]

section Tensor

variable {A : Type*} [CommRing A] {q : Aˣ} {M N : Type*} [AddCommGroup M] [Module A M]
  [AddCommGroup N] [Module A N]

/-- **The tensor product of two weight modules**, for every Cartan matrix of finite type. -/
noncomputable def tensorOf (ρ : QWt q a d (Module.End A M)) (σ : QWt q a d (Module.End A N))
    (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i)
    (hT : TensorSerre ρ σ) :
    QWt q a d (Module.End A (M ⊗[A] N)) :=
  QWt.map (RingHom.id A)
    (Module.endTensorEndAlgHom (R := A) (S := A) (A := A) (M := M) (N := N)).toRingHom
    (fun c x => map_smul Module.endTensorEndAlgHom c x)
    { ρ.tensorPre σ hs with
      serre_E := fun i j hij => (hT i j hij).1
      serre_F := fun i j hij => (hT i j hij).2 }

end Tensor

/-- `dim (M ⊗ N)_μ = ∑_ν dim M_ν · dim N_{μ−ν}`, for modules that are free of finite rank over a principal ideal domain. -/
theorem finrank_tensorOf {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R] [CharZero R] {q : Rˣ} {M N : Type*} [AddCommGroup M]
    [Module R M] [Module.Free R M] [Module.Finite R M] [AddCommGroup N] [Module R N] [Module.Free R N] [Module.Finite R N]
    (ρ : QWt q a d (Module.End R M)) (σ : QWt q a d (Module.End R N)) (hs hT) (μ : I → ℤ)
    {S : Finset (I → ℤ)} (hS : ρ.S ⊆ S) :
    Module.finrank R (LinearMap.range ((ρ.tensorOf σ hs hT).P μ)) =
      ∑ ν ∈ S, Module.finrank R (LinearMap.range (ρ.P ν))
        * Module.finrank R (LinearMap.range (σ.P (μ - ν))) :=
  finrank_of_tP ρ σ μ rfl hS

end QWt

end QuantumWeight
