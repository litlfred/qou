import BraidKnotOctonion.QuantumSl2StateModelEnd

/-!
# Crossing symmetry and the twist for `Ř`, as endomorphisms, over a commutative ring

Basis-free form of `QuantumSl2CrossingSymmetry` (matrix-to-end strangler, Layer D2).

* `eq_zero_of_dF_comm`: an endomorphism of `V ⊗ V` commuting with `Δ(F) = K⁻¹ ⊗ F + F ⊗ 1`
  that kills every `v_0 ⊗ v_k` is zero, when the q-integers `[1], …, [m]` are units.

## Base ring (§7c)

`[CommRing R]`; the q-integers enter only as units.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000
set_option maxHeartbeats 1000000

variable {R : Type*} [CommRing R]

section Generation

variable (q qi : R) (m : ℕ)

/-- `Δ(F) = K⁻¹ ⊗ F + F ⊗ 1` on `V ⊗ V`. -/
noncomputable abbrev dF : Module.End R (V R m ⊗[R] V R m) :=
  emb m m (irrepKm q qi m ⊗ₜ irrepF q qi m + irrepF q qi m ⊗ₜ 1)

theorem dF_vb (i k : Fin (m + 1)) :
    dF q qi m (vb m i ⊗ₜ vb m k)
      = irrepKm q qi m (vb m i) ⊗ₜ irrepF q qi m (vb m k) + irrepF q qi m (vb m i) ⊗ₜ vb m k := by
  have e : emb m m (irrepKm q qi m ⊗ₜ irrepF q qi m + irrepF q qi m ⊗ₜ (1 : Module.End R (V R m)))
      = emb m m (irrepKm q qi m ⊗ₜ irrepF q qi m) + emb m m (irrepF q qi m ⊗ₜ 1) :=
    (emb m m).toRingHom.map_add _ _
  rw [dF, e, LinearMap.add_apply, emb_tmul_apply, emb_tmul_apply, Module.End.one_apply]

/-- **A `Δ(F)`-module map on `V ⊗ V` that kills every `v_0 ⊗ v_k` is zero.** -/
theorem eq_zero_of_dF_comm (hF : ∀ i < m, IsUnit (qintOf q qi (i + 1)))
    (Z : Module.End R (V R m ⊗[R] V R m)) (hZ : Z * dF q qi m = dF q qi m * Z)
    (h0 : ∀ k : Fin (m + 1), Z (vb m ⟨0, by omega⟩ ⊗ₜ vb m k) = 0) : Z = 0 := by
  have key : ∀ i : ℕ, ∀ hi : i ≤ m, ∀ k : Fin (m + 1), Z (vb m ⟨i, by omega⟩ ⊗ₜ vb m k) = 0 := by
    intro i
    induction i with
    | zero => intro _ k; exact h0 k
    | succ i ih =>
      intro hi k
      have IH := ih (by omega)
      have h := congrArg (fun g : Module.End R (V R m ⊗[R] V R m) =>
        g (vb m ⟨i, by omega⟩ ⊗ₜ vb m k)) hZ
      simp only [Module.End.mul_apply, IH k, LinearMap.map_zero] at h
      rw [dF_vb, irrepKm_vb, irrepF_vb m ⟨i, by omega⟩, dif_pos (show i < m by omega),
        ← TensorProduct.smul_tmul', ← TensorProduct.smul_tmul', LinearMap.map_add,
        LinearMap.map_smul, LinearMap.map_smul] at h
      have h1 : Z (vb m ⟨i, by omega⟩ ⊗ₜ irrepF q qi m (vb m k)) = 0 := by
        rw [irrepF_vb]
        split_ifs with hk
        · rw [TensorProduct.tmul_smul, LinearMap.map_smul, IH, smul_zero]
        · rw [TensorProduct.tmul_zero, LinearMap.map_zero]
      rw [h1, smul_zero, zero_add] at h
      exact ((hF i (by omega)).smul_eq_zero).mp h
  refine ext_tb fun p r => ?_
  rw [LinearMap.zero_apply]
  exact key p (by omega) r

end Generation

/-! ### Modules with `F` and `K⁻¹`, and their intertwiners -/

/-- A module with the action of `F` and `K⁻¹` (the part of `U_q(sl₂)` that crossing symmetry
uses). -/
structure FK (M : Type*) [AddCommGroup M] [Module R M] where
  F : M →ₗ[R] M
  Km : M →ₗ[R] M

namespace FK

variable {M N P : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  [AddCommGroup P] [Module R P]

/-- The tensor product action `F ↦ K⁻¹ ⊗ F + F ⊗ 1`, `K⁻¹ ↦ K⁻¹ ⊗ K⁻¹`. -/
noncomputable def tensor (A : FK (R := R) M) (B : FK (R := R) N) : FK (R := R) (M ⊗[R] N) where
  F := TensorProduct.map A.Km B.F + TensorProduct.map A.F LinearMap.id
  Km := TensorProduct.map A.Km B.Km

/-- The trivial action on `R`. -/
def triv : FK (R := R) R where
  F := 0
  Km := LinearMap.id

/-- `f` intertwines the actions. -/
def Hom (A : FK (R := R) M) (B : FK (R := R) N) (f : M →ₗ[R] N) : Prop :=
  f ∘ₗ A.F = B.F ∘ₗ f ∧ f ∘ₗ A.Km = B.Km ∘ₗ f

theorem Hom.comp {A : FK (R := R) M} {B : FK (R := R) N} {C : FK (R := R) P} {f : M →ₗ[R] N}
    {g : N →ₗ[R] P} (hg : Hom B C g) (hf : Hom A B f) : Hom A C (g ∘ₗ f) :=
  ⟨by rw [LinearMap.comp_assoc, hf.1, ← LinearMap.comp_assoc, hg.1, LinearMap.comp_assoc],
   by rw [LinearMap.comp_assoc, hf.2, ← LinearMap.comp_assoc, hg.2, LinearMap.comp_assoc]⟩

theorem Hom.id (A : FK (R := R) M) : Hom A A LinearMap.id :=
  ⟨by rw [LinearMap.id_comp, LinearMap.comp_id], by rw [LinearMap.id_comp, LinearMap.comp_id]⟩

variable {M' N' : Type*} [AddCommGroup M'] [Module R M'] [AddCommGroup N'] [Module R N']

theorem Hom.tensorMap {A : FK (R := R) M} {B : FK (R := R) N} {A' : FK (R := R) M'}
    {B' : FK (R := R) N'} {f : M →ₗ[R] M'} {g : N →ₗ[R] N'} (hf : Hom A A' f) (hg : Hom B B' g) :
    Hom (A.tensor B) (A'.tensor B') (TensorProduct.map f g) := by
  constructor
  · apply TensorProduct.ext'
    intro x y
    simp only [tensor, LinearMap.comp_apply, LinearMap.add_apply, TensorProduct.map_tmul,
      LinearMap.id_apply, TensorProduct.tmul_add, TensorProduct.add_tmul, LinearMap.map_add]
    rw [← LinearMap.comp_apply f A.Km, hf.2, ← LinearMap.comp_apply g B.F, hg.1,
      ← LinearMap.comp_apply f A.F, hf.1]
    rfl
  · apply TensorProduct.ext'
    intro x y
    simp only [tensor, LinearMap.comp_apply, TensorProduct.map_tmul]
    rw [← LinearMap.comp_apply f A.Km, hf.2, ← LinearMap.comp_apply g B.Km, hg.2]
    rfl

theorem Hom.assoc (A : FK (R := R) M) (B : FK (R := R) N) (C : FK (R := R) P) :
    Hom ((A.tensor B).tensor C) (A.tensor (B.tensor C))
      (TensorProduct.assoc R M N P).toLinearMap := by
  constructor
  · apply TensorProduct.ext_threefold
    intro x y z
    simp only [tensor, LinearMap.comp_apply, LinearMap.add_apply, TensorProduct.map_tmul,
      LinearMap.id_apply, LinearEquiv.coe_coe, TensorProduct.assoc_tmul, TensorProduct.tmul_add,
      TensorProduct.add_tmul, LinearEquiv.map_add, add_assoc]
  · apply TensorProduct.ext_threefold
    intro x y z
    simp only [tensor, LinearMap.comp_apply, TensorProduct.map_tmul, LinearEquiv.coe_coe,
      TensorProduct.assoc_tmul]

theorem Hom.symm {A : FK (R := R) M} {B : FK (R := R) N} {e : M ≃ₗ[R] N}
    (h : Hom A B e.toLinearMap) : Hom B A e.symm.toLinearMap := by
  constructor
  · refine LinearMap.ext fun y => ?_
    have := LinearMap.congr_fun h.1 (e.symm y)
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this ⊢
    rw [← this, LinearEquiv.symm_apply_apply]
  · refine LinearMap.ext fun y => ?_
    have := LinearMap.congr_fun h.2 (e.symm y)
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this ⊢
    rw [← this, LinearEquiv.symm_apply_apply]

theorem Hom.rid (A : FK (R := R) M) :
    Hom (A.tensor triv) A (TensorProduct.rid R M).toLinearMap := by
  constructor
  · apply TensorProduct.ext'
    intro x r
    simp [tensor, triv]
  · apply TensorProduct.ext'
    intro x r
    simp [tensor, triv]

theorem Hom.lid (A : FK (R := R) M) :
    Hom (triv.tensor A) A (TensorProduct.lid R M).toLinearMap := by
  constructor
  · apply TensorProduct.ext'
    intro r x
    simp [tensor, triv]
  · apply TensorProduct.ext'
    intro r x
    simp [tensor, triv]

end FK

end QOU.Mass.QuantumSl2.Alg

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000
set_option maxHeartbeats 1000000

variable {R : Type*} [CommRing R]


/-! ### `ℕ`-indexed weight vectors (zero past the top weight) -/

section Wv

variable (m : ℕ)

/-- `w_i = v_i` for `i ≤ m`, and `0` for `i > m`. -/
def wv (i : ℕ) : V R m := fun c => if (c : ℕ) = i then 1 else 0

theorem wv_fin (j : Fin (m + 1)) : wv (R := R) m j = vb m j := by
  funext c
  rw [wv, vb, Pi.single_apply]
  simp only [Fin.val_inj]

theorem wv_of_gt {i : ℕ} (h : m < i) : wv (R := R) m i = 0 := by
  funext c
  rw [wv, if_neg (by have := c.isLt; omega)]
  rfl

variable (q qi : R)

theorem F_wv (i : ℕ) : irrepF q qi m (wv m i) = qintOf q qi (i + 1) • wv m (i + 1) := by
  rcases lt_trichotomy i m with h | h | h
  · have e1 : wv (R := R) m i = vb m ⟨i, by omega⟩ := wv_fin m ⟨i, by omega⟩
    have e2 : wv (R := R) m (i + 1) = vb m ⟨i + 1, by omega⟩ := wv_fin m ⟨i + 1, by omega⟩
    rw [e1, irrepF_vb, dif_pos h, e2]
  · have e1 : wv (R := R) m i = vb m ⟨i, by omega⟩ := wv_fin m ⟨i, by omega⟩
    rw [e1, irrepF_vb, dif_neg (by simp; omega), wv_of_gt m (by omega), smul_zero]
  · rw [wv_of_gt m h, wv_of_gt m (by omega), LinearMap.map_zero, smul_zero]

theorem Km_wv (i : ℕ) : irrepKm q qi m (wv m i) = (qi ^ (m - i) * q ^ i) • wv m i := by
  rcases le_or_gt i m with h | h
  · have e1 : wv (R := R) m i = vb m ⟨i, by omega⟩ := wv_fin m ⟨i, by omega⟩
    rw [e1, irrepKm_vb]
  · rw [wv_of_gt m h, LinearMap.map_zero, smul_zero]

theorem Kp_wv (i : ℕ) : irrepKp q qi m (wv m i) = (q ^ (m - i) * qi ^ i) • wv m i := by
  rcases le_or_gt i m with h | h
  · have e1 : wv (R := R) m i = vb m ⟨i, by omega⟩ := wv_fin m ⟨i, by omega⟩
    rw [e1, irrepKp_vb]
  · rw [wv_of_gt m h, LinearMap.map_zero, smul_zero]

end Wv

/-! ### `V` and `V ⊗ V` as `F, K⁻¹`-modules; `Ř` is an intertwiner -/

section Rep

variable (s si : R) (m : ℕ)

/-- `V_{m+1}` with `F` and `K⁻¹` at `q = s²`. -/
noncomputable def fkV : FK (R := R) (V R m) := ⟨irrepF (s ^ 2) (si ^ 2) m, irrepKm (s ^ 2) (si ^ 2) m⟩

/-- `V ⊗ V`. -/
noncomputable abbrev fkVV : FK (R := R) (V R m ⊗[R] V R m) := (fkV s si m).tensor (fkV s si m)

theorem emb_add (a b : Module.End R (V R m) ⊗[R] Module.End R (V R m)) :
    emb m m (a + b) = emb m m a + emb m m b := (emb m m).toRingHom.map_add _ _

theorem emb_mul (a b : Module.End R (V R m) ⊗[R] Module.End R (V R m)) :
    emb m m (a * b) = emb m m a * emb m m b := (emb m m).toRingHom.map_mul _ _

theorem fkVV_F : (fkVV s si m).F = dF (s ^ 2) (si ^ 2) m :=
  TensorProduct.ext' fun x y => by
    rw [dF, emb_add, LinearMap.add_apply, emb_tmul_apply, emb_tmul_apply]
    rfl

theorem fkVV_Km : (fkVV s si m).Km
    = emb m m (irrepKm (s ^ 2) (si ^ 2) m ⊗ₜ irrepKm (s ^ 2) (si ^ 2) m) :=
  TensorProduct.ext' fun _ _ => rfl

variable {s si} (hsi : s * si = 1)

/-- **`Ř` is an intertwiner of `V ⊗ V`.** -/
theorem rCheck_hom (hu : IsUnit (s ^ 2 - si ^ 2))
    (hint : ∀ k < rOrder m m, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    FK.Hom (fkVV s si m) (fkVV s si m) (rCheck s si hsi m) := by
  constructor
  · rw [fkVV_F, ← Module.End.mul_eq_comp, ← Module.End.mul_eq_comp, rCheck, mul_assoc,
      rMat_F hsi hu m m hint, ← mul_assoc, ← mul_assoc]
    congr 1
    refine ext_tb fun _ _ => ?_
    simp only [Module.End.mul_apply, emb_add, LinearMap.add_apply, emb_tmul_apply,
      Module.End.one_apply, LinearMap.map_add]
    exact add_comm _ _
  · rw [fkVV_Km, ← Module.End.mul_eq_comp, ← Module.End.mul_eq_comp, rCheck, mul_assoc,
      rMat_Km hsi m m, ← mul_assoc, ← mul_assoc]
    congr 1
    exact ext_tb fun _ _ => rfl

end Rep

/-! ### The cup -/

section Cup

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

/-- The cup coefficient `a_p = (-1)^p q^{p(m-p-1)} [p]! [m-p]!` (`q = s²`), with no division. -/
noncomputable def cupA (p : ℕ) : R :=
  (-1) ^ p * zpowOf s si hsi (2 * ((p : ℤ) * ((m : ℤ) - p - 1)))
    * qfactOf (s ^ 2) (si ^ 2) p * qfactOf (s ^ 2) (si ^ 2) (m - p)

/-- The `K⁻¹` eigenvalue of `v_i`, as a power of `s`. -/
theorem km_eig (i : ℕ) (hi : i ≤ m) :
    (si ^ 2) ^ (m - i) * (s ^ 2) ^ i = zpowOf s si hsi (2 * ((i : ℤ) - (m - i : ℕ))) := by
  rw [← pow_mul, ← pow_mul, ← zpowOf_neg_natCast s si hsi, ← zpowOf_natCast s si hsi,
    ← zpowOf_add]
  congr 1
  push_cast
  ring

/-- **The cup recursion** `a_{p+1} κ_{p+1} [m−p] + a_p [p+1] = 0`. -/
theorem cupA_rec (p : ℕ) (hp : p < m) :
    cupA hsi m (p + 1) * ((si ^ 2) ^ (m - (p + 1)) * (s ^ 2) ^ (p + 1))
        * qintOf (s ^ 2) (si ^ 2) (m - p)
      + cupA hsi m p * qintOf (s ^ 2) (si ^ 2) (p + 1) = 0 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hp
  have e1 : p + k + 1 - p = k + 1 := by omega
  have e2 : p + k + 1 - (p + 1) = k := by omega
  rw [km_eig hsi (p + k + 1) (p + 1) (by omega)]
  unfold cupA
  rw [e1, e2, qfactOf_succ, qfactOf_succ]
  have hZ : zpowOf s si hsi (2 * (((p + 1 : ℕ) : ℤ) * (((p + k + 1 : ℕ) : ℤ) - ((p + 1 : ℕ) : ℤ) - 1)))
      * zpowOf s si hsi (2 * (((p + 1 : ℕ) : ℤ) - ((k : ℕ) : ℤ)))
      = zpowOf s si hsi (2 * ((p : ℤ) * (((p + k + 1 : ℕ) : ℤ) - (p : ℤ) - 1))) := by
    rw [← zpowOf_add]
    congr 1
    push_cast
    ring
  linear_combination ((-1) ^ (p + 1) * qfactOf (s ^ 2) (si ^ 2) p * qintOf (s ^ 2) (si ^ 2) (p + 1)
    * qfactOf (s ^ 2) (si ^ 2) k * qintOf (s ^ 2) (si ^ 2) (k + 1)) * hZ

/-- The cup vector `Σ_p a_p v_p ⊗ v_{m−p}`. -/
noncomputable def cupV : V R m ⊗[R] V R m :=
  ∑ p ∈ Finset.range (m + 1), cupA hsi m p • (wv m p ⊗ₜ wv m (m - p))

/-- **The cup is killed by `Δ(F)`.** -/
theorem fkVV_F_cupV : (fkVV s si m).F (cupV hsi m) = 0 := by
  have hterm : ∀ p, (fkVV s si m).F (wv m p ⊗ₜ wv m (m - p))
      = ((si ^ 2) ^ (m - p) * (s ^ 2) ^ p * qintOf (s ^ 2) (si ^ 2) (m - p + 1))
          • (wv m p ⊗ₜ wv m (m - p + 1))
        + qintOf (s ^ 2) (si ^ 2) (p + 1) • (wv m (p + 1) ⊗ₜ wv m (m - p)) := by
    intro p
    change irrepKm (s ^ 2) (si ^ 2) m (wv m p) ⊗ₜ irrepF (s ^ 2) (si ^ 2) m (wv m (m - p))
      + irrepF (s ^ 2) (si ^ 2) m (wv m p) ⊗ₜ wv m (m - p) = _
    rw [Km_wv, F_wv, F_wv, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, smul_smul,
      ← TensorProduct.smul_tmul']
  unfold cupV
  simp only [map_sum, LinearMap.map_smul, hterm, smul_add, Finset.sum_add_distrib, smul_smul]
  rw [Finset.sum_range_succ', Finset.sum_range_succ]
  simp only [Nat.sub_zero, wv_of_gt m (Nat.lt_succ_self m), TensorProduct.tmul_zero,
    TensorProduct.zero_tmul, smul_zero, add_zero, Nat.sub_self]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun p hp => ?_
  have hp' : p < m := Finset.mem_range.mp hp
  rw [show m - (p + 1) + 1 = m - p by omega, ← add_smul]
  have h := cupA_rec hsi m p hp'
  rw [← mul_assoc, h, zero_smul]

end Cup

end QOU.Mass.QuantumSl2.Alg
