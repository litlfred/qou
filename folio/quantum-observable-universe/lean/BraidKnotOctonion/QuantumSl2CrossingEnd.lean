import BraidKnotOctonion.QuantumSl2StateModelEnd

/-!
# Crossing symmetry and the twist for `Ř`, as endomorphisms, over a commutative ring

Basis-free form of `QuantumSl2CrossingSymmetry` (matrix-to-end strangler, Layer D2).

* `eq_zero_of_dF_comm`: an endomorphism of `V ⊗ V` commuting with `Δ(F) = K⁻¹ ⊗ F + F ⊗ 1`
  that kills every `v_0 ⊗ v_k` is zero, when the q-integers `[1], …, [m]` are units.
* `rotL_rCheck_eq_inv`, `ent_rCheckInv`: crossing symmetry `rot Ř = Ř⁻¹`, in coefficients.
* `rCheck_r2anti`, `rCheck_r2anti'`: antiparallel R2 for both bigons.
* `trR`, `trL`: the partial quantum traces; they are intertwiners (`trR_hom`, `trL_hom`).
* `eq_zero_of_FK_comm`: Schur's lemma on `V` (an endomorphism commuting with `F`, `K⁻¹` that
  kills one `v_j` is zero).
* `rCheck_kink_right`, `rCheck_kink_left`, `rCheckInv_kink_right`, `rCheckInv_kink_left`:
  the four R1 (twist) identities `Σ_i Ř^{±1}_{…} K_i^{±1} = θ^{±1} δ`, `θ = s^{m(m+2)}`.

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

include hsi in
theorem kappa_mul (i : ℕ) (hi : i ≤ m) :
    ((si ^ 2) ^ (m - i) * (s ^ 2) ^ i) * ((si ^ 2) ^ (m - (m - i)) * (s ^ 2) ^ (m - i)) = 1 := by
  rw [show m - (m - i) = i by omega]
  have h2 : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  calc (si ^ 2) ^ (m - i) * (s ^ 2) ^ i * ((si ^ 2) ^ i * (s ^ 2) ^ (m - i))
      = (s ^ 2 * si ^ 2) ^ (m - i) * (s ^ 2 * si ^ 2) ^ i := by ring
    _ = 1 := by rw [h2, one_pow, one_pow, one_mul]

/-- **`K⁻¹ ⊗ K⁻¹` fixes the cup.** -/
theorem fkVV_Km_cupV : (fkVV s si m).Km (cupV hsi m) = cupV hsi m := by
  unfold cupV
  simp only [map_sum, LinearMap.map_smul]
  refine Finset.sum_congr rfl fun p hp => ?_
  have hp' : p ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hp)
  change cupA hsi m p • (irrepKm (s ^ 2) (si ^ 2) m (wv m p) ⊗ₜ irrepKm (s ^ 2) (si ^ 2) m
    (wv m (m - p))) = _
  rw [Km_wv, Km_wv, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, smul_smul, smul_smul,
    mul_assoc, kappa_mul hsi m p hp', mul_one]

/-- The cup `R → V ⊗ V`. -/
noncomputable def cupL : R →ₗ[R] V R m ⊗[R] V R m := LinearMap.toSpanSingleton R _ (cupV hsi m)

theorem cupL_hom : FK.Hom FK.triv (fkVV s si m) (cupL hsi m) := by
  constructor
  · refine LinearMap.ext fun r => ?_
    simp only [LinearMap.comp_apply, cupL, LinearMap.toSpanSingleton_apply, LinearMap.map_smul,
      fkVV_F_cupV, smul_zero]
    simp only [FK.triv, LinearMap.zero_apply, zero_smul]
  · refine LinearMap.ext fun r => ?_
    simp only [LinearMap.comp_apply, cupL, LinearMap.toSpanSingleton_apply, LinearMap.map_smul,
      fkVV_Km_cupV]
    rfl

/-! ### The cap -/

/-- The cap coefficient `b_x = a_{m−x}⁻¹`. -/
noncomputable def capB (x : ℕ) : R := Ring.inverse (cupA hsi m (m - x))

theorem isUnit_cupA (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m)) (p : ℕ) (hp : p ≤ m) :
    IsUnit (cupA hsi m p) := by
  unfold cupA
  refine (((isUnit_neg_one.pow p).mul ?_).mul (isUnit_qfactOf_of_le hp hm)).mul
    (isUnit_qfactOf_of_le (Nat.sub_le m p) hm)
  rw [zpowOf]
  exact Units.isUnit _

theorem cupA_capB (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m)) (x : ℕ) :
    cupA hsi m (m - x) * capB hsi m x = 1 :=
  Ring.mul_inverse_cancel _ (isUnit_cupA hsi m hm _ (Nat.sub_le m x))

/-- **The cap recursion** `κ_x [m−x] b_x + [x+1] b_{x+1} = 0`. -/
theorem capB_rec (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m)) (x : ℕ) (hx : x < m) :
    (si ^ 2) ^ (m - x) * (s ^ 2) ^ x * qintOf (s ^ 2) (si ^ 2) (m - x) * capB hsi m x
      + qintOf (s ^ 2) (si ^ 2) (x + 1) * capB hsi m (x + 1) = 0 := by
  obtain ⟨p, rfl⟩ := Nat.exists_eq_add_of_lt hx
  have hrec := cupA_rec hsi (x + p + 1) p (by omega)
  have ha := cupA_capB hsi (x + p + 1) hm x
  have hb := cupA_capB hsi (x + p + 1) hm (x + 1)
  have hk := kappa_mul hsi (x + p + 1) x (by omega)
  rw [show x + p + 1 - x = p + 1 by omega] at ha hk ⊢
  rw [show x + p + 1 - (x + 1) = p by omega] at hb
  rw [show x + p + 1 - (p + 1) = x by omega, show x + p + 1 - p = x + 1 by omega] at hrec
  rw [show x + p + 1 - (p + 1) = x by omega] at hk
  linear_combination (capB hsi (x + p + 1) x * capB hsi (x + p + 1) (x + 1)
      * ((si ^ 2) ^ (p + 1) * (s ^ 2) ^ x)) * hrec
    - (qintOf (s ^ 2) (si ^ 2) (x + 1) * capB hsi (x + p + 1) (x + 1)) * ha
    - (qintOf (s ^ 2) (si ^ 2) (x + 1) * capB hsi (x + p + 1) (x + 1)
      * cupA hsi (x + p + 1) (p + 1) * capB hsi (x + p + 1) x) * hk
    - ((si ^ 2) ^ (p + 1) * (s ^ 2) ^ x * qintOf (s ^ 2) (si ^ 2) (p + 1)
      * capB hsi (x + p + 1) x) * hb

theorem fkVV_F_wv (i j : ℕ) : (fkVV s si m).F (wv m i ⊗ₜ wv m j)
    = ((si ^ 2) ^ (m - i) * (s ^ 2) ^ i * qintOf (s ^ 2) (si ^ 2) (j + 1))
        • (wv m i ⊗ₜ wv m (j + 1))
      + qintOf (s ^ 2) (si ^ 2) (i + 1) • (wv m (i + 1) ⊗ₜ wv m j) := by
  change irrepKm (s ^ 2) (si ^ 2) m (wv m i) ⊗ₜ irrepF (s ^ 2) (si ^ 2) m (wv m j)
    + irrepF (s ^ 2) (si ^ 2) m (wv m i) ⊗ₜ wv m j = _
  rw [Km_wv, F_wv, F_wv, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, smul_smul,
    ← TensorProduct.smul_tmul']

theorem fkVV_Km_wv (i j : ℕ) : (fkVV s si m).Km (wv m i ⊗ₜ wv m j)
    = (((si ^ 2) ^ (m - i) * (s ^ 2) ^ i) * ((si ^ 2) ^ (m - j) * (s ^ 2) ^ j))
        • (wv m i ⊗ₜ wv m j) := by
  change irrepKm (s ^ 2) (si ^ 2) m (wv m i) ⊗ₜ irrepKm (s ^ 2) (si ^ 2) m (wv m j) = _
  rw [Km_wv, Km_wv, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, smul_smul]

/-- `a_i = (-1)^m q^{wt i} a_{m−i}`. -/
theorem cupA_rev (i : ℕ) (hi : i ≤ m) :
    cupA hsi m i = (-1) ^ m * zpowOf s si hsi (2 * wt m i) * cupA hsi m (m - i) := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hi
  unfold cupA
  rw [show i + j - i = j by omega, show i + j - j = i by omega]
  have hz : zpowOf s si hsi (2 * ((i : ℤ) * (((i + j : ℕ) : ℤ) - i - 1)))
      = zpowOf s si hsi (2 * wt (i + j) i) * zpowOf s si hsi (2 * ((j : ℤ) * (((i + j : ℕ) : ℤ) - j - 1))) := by
    rw [← zpowOf_add]; congr 1; unfold wt; push_cast; ring
  rw [hz]
  have hs : ((-1 : R) ^ (i + j)) * (-1) ^ j = (-1) ^ i := by
    rw [pow_add, mul_assoc, ← pow_add, ← two_mul, pow_mul, neg_one_sq, one_pow, mul_one]
  linear_combination (zpowOf s si hsi (2 * wt (i + j) i)
    * zpowOf s si hsi (2 * ((j : ℤ) * (((i + j : ℕ) : ℤ) - j - 1)))
    * qfactOf (s ^ 2) (si ^ 2) i * qfactOf (s ^ 2) (si ^ 2) j) * hs.symm

theorem val_rev_eq (i : Fin (m + 1)) : ((i.rev : Fin (m + 1)) : ℕ) = m - i := by
  rw [Fin.val_rev]; omega

theorem cupA_rev' (i : Fin (m + 1)) :
    cupA hsi m i = (-1) ^ m * zpowOf s si hsi (2 * wt m i) * cupA hsi m i.rev := by
  rw [val_rev_eq]; exact cupA_rev hsi m i (by omega)

theorem neg_one_pow_sq : ((-1 : R) ^ m) ^ 2 = 1 := by
  rw [← pow_mul, mul_comm, pow_mul, neg_one_sq, one_pow]

theorem zpowOf_wt_rev (a : Fin (m + 1)) :
    zpowOf s si hsi (2 * wt m a.rev) = zpowOf s si hsi (-(2 * wt m a)) := by
  congr 1; unfold wt; rw [val_rev_eq]; push_cast [Nat.cast_sub (show (a : ℕ) ≤ m by omega)]; ring

theorem zpowOf_mul_neg (n : ℤ) : zpowOf s si hsi n * zpowOf s si hsi (-n) = 1 := by
  rw [← zpowOf_add, add_neg_cancel]; simp [zpowOf]

/-- The cap `V ⊗ V → R`, `v_x ⊗ v_β ↦ b_x [x + β = m]`. -/
noncomputable def capL : V R m ⊗[R] V R m →ₗ[R] R :=
  (tbasis m m).constr R fun x => if (x.1 : ℕ) + x.2 = m then capB hsi m x.1 else 0

theorem capL_wv (i j : ℕ) : capL hsi m (wv m i ⊗ₜ wv m j) = if i + j = m then capB hsi m i else 0 := by
  by_cases h : i ≤ m ∧ j ≤ m
  · have e1 : wv (R := R) m i = vb m ⟨i, by omega⟩ := wv_fin m ⟨i, by omega⟩
    have e2 : wv (R := R) m j = vb m ⟨j, by omega⟩ := wv_fin m ⟨j, by omega⟩
    rw [e1, e2, ← tbasis_apply m m (⟨i, by omega⟩, ⟨j, by omega⟩), capL,
      (tbasis m m).constr_basis]
  · rw [if_neg (by omega)]
    rcases not_and_or.mp h with h | h
    · rw [wv_of_gt (i := i) m (by omega), TensorProduct.zero_tmul, LinearMap.map_zero]
    · rw [wv_of_gt (i := j) m (by omega), TensorProduct.tmul_zero, LinearMap.map_zero]

theorem capL_hom (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m)) :
    FK.Hom (fkVV s si m) FK.triv (capL hsi m) := by
  constructor
  · refine (tbasis m m).ext fun x => ?_
    obtain ⟨⟨i, hi⟩, ⟨j, hj⟩⟩ := x
    rw [tbasis_apply, ← wv_fin, ← wv_fin]
    simp only [LinearMap.comp_apply, fkVV_F_wv, LinearMap.map_add, LinearMap.map_smul, capL_wv,
      smul_eq_mul, FK.triv, LinearMap.zero_apply]
    by_cases h : i + (j + 1) = m
    · rw [if_pos h, if_pos (by omega)]
      rw [show j + 1 = m - i by omega]
      exact capB_rec hsi m hm i (by omega)
    · rw [if_neg h, if_neg (by omega), mul_zero, mul_zero, add_zero]
  · refine (tbasis m m).ext fun x => ?_
    obtain ⟨⟨i, hi⟩, ⟨j, hj⟩⟩ := x
    rw [tbasis_apply, ← wv_fin, ← wv_fin]
    simp only [LinearMap.comp_apply, fkVV_Km_wv, LinearMap.map_smul, capL_wv, smul_eq_mul,
      FK.triv, LinearMap.id_apply]
    by_cases h : i + j = m
    · rw [if_pos h, show j = m - i by omega, kappa_mul hsi m i (by omega), one_mul]
    · rw [if_neg h, mul_zero]

end Cup

/-! ### The rotation of an operator on `V ⊗ V` -/

section Rot

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

theorem cupV_fin : cupV hsi m = ∑ p : Fin (m + 1), cupA hsi m p • (vb m p ⊗ₜ vb m p.rev) := by
  unfold cupV
  rw [← Fin.sum_univ_eq_sum_range (fun p => cupA hsi m p • (wv m p ⊗ₜ wv m (m - p)))]
  refine Finset.sum_congr rfl fun p _ => ?_
  have e : wv (R := R) m (m - p) = vb m p.rev := by
    rw [← wv_fin, Fin.val_rev]; congr 1; omega
  rw [wv_fin, e]

theorem capL_vb (x k : Fin (m + 1)) :
    capL hsi m (vb m x ⊗ₜ vb m k) = if k = x.rev then capB hsi m x else 0 := by
  rw [← wv_fin, ← wv_fin, capL_wv]
  refine if_congr ?_ rfl rfl
  rw [Fin.ext_iff, Fin.val_rev]; omega

/-- The tail of the rotation on a pure tensor. -/
theorem rot_tail (x : V R m) (t : V R m ⊗[R] V R m) (w : V R m) :
    (TensorProduct.lid R (V R m ⊗[R] V R m)).toLinearMap
      (TensorProduct.map (capL hsi m) LinearMap.id
        ((TensorProduct.assoc R (V R m) (V R m) (V R m ⊗[R] V R m)).symm
          (TensorProduct.map LinearMap.id (TensorProduct.assoc R (V R m) (V R m) (V R m)).toLinearMap
            (x ⊗ₜ (t ⊗ₜ w)))))
      = ∑ k, ((tbasis m m).repr t k * capL hsi m (x ⊗ₜ vb m k.1)) • (vb m k.2 ⊗ₜ w) := by
  conv_lhs => rw [← (tbasis m m).sum_repr t]
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum, LinearMap.map_smul,
    TensorProduct.smul_tmul', TensorProduct.tmul_smul, LinearEquiv.map_smul, tbasis_apply,
    TensorProduct.map_tmul, LinearMap.id_apply, LinearEquiv.coe_coe, TensorProduct.assoc_tmul,
    TensorProduct.assoc_symm_tmul, TensorProduct.lid_tmul, smul_smul]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [← TensorProduct.smul_tmul' _ x, LinearMap.map_smul, smul_eq_mul,
    ← TensorProduct.smul_tmul' _ (vb m k.2) w]

/-- **The rotation** `rot Z = (cap ⊗ 1 ⊗ 1)(1 ⊗ Z ⊗ 1)(1 ⊗ 1 ⊗ cup)` of an operator on `V ⊗ V`. -/
noncomputable def rotL (Z : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m) :
    V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m :=
  (TensorProduct.lid R (V R m ⊗[R] V R m)).toLinearMap
    ∘ₗ TensorProduct.map (capL hsi m) LinearMap.id
    ∘ₗ (TensorProduct.assoc R (V R m) (V R m) (V R m ⊗[R] V R m)).symm.toLinearMap
    ∘ₗ TensorProduct.map LinearMap.id (TensorProduct.assoc R (V R m) (V R m) (V R m)).toLinearMap
    ∘ₗ TensorProduct.map LinearMap.id (TensorProduct.map Z LinearMap.id)
    ∘ₗ TensorProduct.map LinearMap.id (TensorProduct.assoc R (V R m) (V R m) (V R m)).symm.toLinearMap
    ∘ₗ (TensorProduct.assoc R (V R m) (V R m) (V R m ⊗[R] V R m)).toLinearMap
    ∘ₗ TensorProduct.map LinearMap.id (cupL hsi m)
    ∘ₗ (TensorProduct.rid R (V R m ⊗[R] V R m)).symm.toLinearMap

theorem rotL_tmul (Z : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m) (x y : V R m) :
    rotL hsi m Z (x ⊗ₜ y) = ∑ p : Fin (m + 1), cupA hsi m p •
      ∑ k, ((tbasis m m).repr (Z (y ⊗ₜ vb m p)) k * capL hsi m (x ⊗ₜ vb m k.1))
        • (vb m k.2 ⊗ₜ vb m p.rev) := by
  have h1 : (TensorProduct.rid R (V R m ⊗[R] V R m)).symm (x ⊗ₜ y) = (x ⊗ₜ y) ⊗ₜ (1 : R) := rfl
  simp only [rotL, LinearMap.comp_apply, LinearEquiv.coe_coe, h1, TensorProduct.map_tmul,
    LinearMap.id_apply, cupL, LinearMap.toSpanSingleton_apply, one_smul, cupV_fin,
    TensorProduct.tmul_sum, map_sum, TensorProduct.tmul_smul, LinearEquiv.map_smul,
    LinearMap.map_smul, TensorProduct.assoc_tmul, TensorProduct.assoc_symm_tmul]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [← rot_tail hsi m x (Z (y ⊗ₜ vb m p)) (vb m p.rev)]
  rfl

/-- **Coefficients of the rotation**:
`(rot Z)_{(y₁,y₂),(x₁,x₂)} = b_{x₁} a_{m−y₂} Z_{(m−x₁,y₁),(x₂,m−y₂)}`. -/
theorem ent_rotL (Z : Module.End R (V R m ⊗[R] V R m)) (y1 y2 x1 x2 : Fin (m + 1)) :
    ent (rotL hsi m Z) (y1, y2) (x1, x2)
      = capB hsi m x1 * cupA hsi m y2.rev * ent Z (x1.rev, y1) (x2, y2.rev) := by
  unfold ent
  rw [tbasis_apply, rotL_tmul]
  simp only [map_sum, LinearEquiv.map_smul, Finsupp.coe_finset_sum, Finset.sum_apply,
    Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul, capL_vb, tbasis_repr_tmul, vb_apply,
    mul_ite, mul_zero, mul_one, ite_mul, zero_mul, Fintype.sum_prod_type]
  rw [Fintype.sum_eq_single y2.rev (fun x hx => by
    have h : ¬ y2 = x.rev := fun h => hx (by rw [h, Fin.rev_rev])
    simp only [h, if_false, Finset.sum_const_zero, mul_zero])]
  rw [Fintype.sum_eq_single x1.rev (fun x hx => by simp [hx])]
  rw [Fintype.sum_eq_single y1 (fun x hx => by simp [Ne.symm hx])]
  simp only [Fin.rev_rev, if_true, tbasis_apply]
  ring

/-- **The rotation of an intertwiner is an intertwiner.** -/
theorem rotL_hom (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m))
    {Z : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m} (hZ : FK.Hom (fkVV s si m) (fkVV s si m) Z) :
    FK.Hom (fkVV s si m) (fkVV s si m) (rotL hsi m Z) := by
  have hV := FK.Hom.id (fkV s si m)
  have hVV := FK.Hom.id (fkVV s si m)
  unfold rotL
  refine (FK.Hom.lid _).comp ?_
  refine (FK.Hom.tensorMap (capL_hom hsi m hm) hVV).comp ?_
  refine (FK.Hom.symm (FK.Hom.assoc _ _ _)).comp ?_
  refine (FK.Hom.tensorMap hV (FK.Hom.assoc _ _ _)).comp ?_
  refine (FK.Hom.tensorMap hV (FK.Hom.tensorMap hZ hV)).comp ?_
  refine (FK.Hom.tensorMap hV (FK.Hom.symm (FK.Hom.assoc _ _ _))).comp ?_
  refine (FK.Hom.assoc _ _ _).comp ?_
  refine (FK.Hom.tensorMap hVV (cupL_hom hsi m)).comp ?_
  exact FK.Hom.symm (FK.Hom.rid _)

end Rot

/-! ### Partial quantum traces -/

section Trace

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

/-- The right partial quantum trace `(1 ⊗ cap)(Z ⊗ 1)(1 ⊗ cup)` of an operator on `V ⊗ V`. -/
noncomputable def trR (Z : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m) : V R m →ₗ[R] V R m :=
  (TensorProduct.rid R (V R m)).toLinearMap
    ∘ₗ TensorProduct.map LinearMap.id (capL hsi m)
    ∘ₗ (TensorProduct.assoc R (V R m) (V R m) (V R m)).toLinearMap
    ∘ₗ TensorProduct.map Z LinearMap.id
    ∘ₗ (TensorProduct.assoc R (V R m) (V R m) (V R m)).symm.toLinearMap
    ∘ₗ TensorProduct.map LinearMap.id (cupL hsi m)
    ∘ₗ (TensorProduct.rid R (V R m)).symm.toLinearMap

/-- The left partial quantum trace `(cap ⊗ 1)(1 ⊗ Z)(cup ⊗ 1)` of an operator on `V ⊗ V`. -/
noncomputable def trL (Z : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m) : V R m →ₗ[R] V R m :=
  (TensorProduct.lid R (V R m)).toLinearMap
    ∘ₗ TensorProduct.map (capL hsi m) LinearMap.id
    ∘ₗ (TensorProduct.assoc R (V R m) (V R m) (V R m)).symm.toLinearMap
    ∘ₗ TensorProduct.map LinearMap.id Z
    ∘ₗ (TensorProduct.assoc R (V R m) (V R m) (V R m)).toLinearMap
    ∘ₗ TensorProduct.map (cupL hsi m) LinearMap.id
    ∘ₗ (TensorProduct.lid R (V R m)).symm.toLinearMap

theorem trR_hom (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m))
    {Z : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m} (hZ : FK.Hom (fkVV s si m) (fkVV s si m) Z) :
    FK.Hom (fkV s si m) (fkV s si m) (trR hsi m Z) := by
  have hV := FK.Hom.id (fkV s si m)
  unfold trR
  refine (FK.Hom.rid _).comp ?_
  refine (FK.Hom.tensorMap hV (capL_hom hsi m hm)).comp ?_
  refine (FK.Hom.assoc _ _ _).comp ?_
  refine (FK.Hom.tensorMap hZ hV).comp ?_
  refine (FK.Hom.symm (FK.Hom.assoc _ _ _)).comp ?_
  refine (FK.Hom.tensorMap hV (cupL_hom hsi m)).comp ?_
  exact FK.Hom.symm (FK.Hom.rid _)

theorem trL_hom (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m))
    {Z : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m} (hZ : FK.Hom (fkVV s si m) (fkVV s si m) Z) :
    FK.Hom (fkV s si m) (fkV s si m) (trL hsi m Z) := by
  have hV := FK.Hom.id (fkV s si m)
  unfold trL
  refine (FK.Hom.lid _).comp ?_
  refine (FK.Hom.tensorMap (capL_hom hsi m hm) hV).comp ?_
  refine (FK.Hom.symm (FK.Hom.assoc _ _ _)).comp ?_
  refine (FK.Hom.tensorMap hV hZ).comp ?_
  refine (FK.Hom.assoc _ _ _).comp ?_
  refine (FK.Hom.tensorMap (cupL_hom hsi m) hV).comp ?_
  exact FK.Hom.symm (FK.Hom.lid _)

theorem trR_vb (Z : Module.End R (V R m ⊗[R] V R m)) (y x : Fin (m + 1)) :
    trR hsi m Z (vb m y) x = ∑ p : Fin (m + 1), cupA hsi m p * capB hsi m p * ent Z (x, p) (y, p) := by
  have h1 : (TensorProduct.rid R (V R m)).symm (vb m y) = vb m y ⊗ₜ (1 : R) := rfl
  simp only [trR, LinearMap.comp_apply, LinearEquiv.coe_coe, h1, TensorProduct.map_tmul,
    LinearMap.id_apply, cupL, LinearMap.toSpanSingleton_apply, one_smul, cupV_fin,
    TensorProduct.tmul_sum, map_sum, TensorProduct.tmul_smul, LinearEquiv.map_smul,
    LinearMap.map_smul, TensorProduct.assoc_symm_tmul]
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  refine Finset.sum_congr rfl fun p _ => ?_
  conv_lhs => rw [← (tbasis m m).sum_repr (Z (vb m y ⊗ₜ vb m p))]
  simp only [TensorProduct.sum_tmul, map_sum, LinearMap.map_smul, TensorProduct.smul_tmul',
    LinearEquiv.map_smul, tbasis_apply, TensorProduct.map_tmul, LinearMap.id_apply,
    LinearEquiv.coe_coe, TensorProduct.assoc_tmul, TensorProduct.rid_tmul, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul, capL_vb, vb_apply, Fintype.sum_prod_type]
  rw [Fintype.sum_eq_single x (fun a ha => by simp [Ne.symm ha])]
  rw [Fintype.sum_eq_single p (fun a ha => by
    have h : ¬ p.rev = a.rev := fun h => ha (Fin.rev_inj.mp h).symm
    simp [h])]
  simp only [if_true, mul_one, ent, tbasis_apply]
  ring

theorem trL_vb (Z : Module.End R (V R m ⊗[R] V R m)) (y x : Fin (m + 1)) :
    trL hsi m Z (vb m y) x
      = ∑ p : Fin (m + 1), cupA hsi m p * capB hsi m p * ent Z (p.rev, x) (p.rev, y) := by
  have h1 : (TensorProduct.lid R (V R m)).symm (vb m y) = (1 : R) ⊗ₜ vb m y := rfl
  simp only [trL, LinearMap.comp_apply, LinearEquiv.coe_coe, h1, TensorProduct.map_tmul,
    LinearMap.id_apply, cupL, LinearMap.toSpanSingleton_apply, one_smul, cupV_fin,
    TensorProduct.sum_tmul, map_sum, TensorProduct.smul_tmul', LinearEquiv.map_smul,
    LinearMap.map_smul, TensorProduct.assoc_tmul]
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  refine Finset.sum_congr rfl fun p _ => ?_
  conv_lhs => rw [← (tbasis m m).sum_repr (Z (vb m p.rev ⊗ₜ vb m y))]
  simp only [TensorProduct.tmul_sum, map_sum, LinearMap.map_smul, TensorProduct.tmul_smul,
    LinearEquiv.map_smul, tbasis_apply, TensorProduct.map_tmul, LinearMap.id_apply,
    LinearEquiv.coe_coe, TensorProduct.assoc_symm_tmul, TensorProduct.lid_tmul, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul, capL_vb, vb_apply, Fintype.sum_prod_type]
  simp only [← TensorProduct.smul_tmul', LinearMap.map_smul, capL_vb, smul_eq_mul]
  rw [Fintype.sum_eq_single p.rev (fun a ha => by simp [ha])]
  rw [Fintype.sum_eq_single x (fun a ha => by simp [Ne.symm ha])]
  simp only [if_true, mul_one, ent, tbasis_apply]
  ring

end Trace

/-! ### Schur's lemma on `V` -/

section Schur

variable {q qi : R} (m : ℕ)

theorem irrepKm_apply (w : V R m) (k : Fin (m + 1)) :
    irrepKm q qi m w k = (qi ^ (m - (k : ℕ)) * q ^ (k : ℕ)) * w k := by
  unfold irrepKm opOn
  rw [Module.Basis.constr_apply_fintype, Finset.sum_apply, Fintype.sum_eq_single k (fun j hj => by
    simp [Pi.single_apply, Ne.symm hj])]
  simp [Pi.single_apply, mul_comm]

/-- **Schur's lemma on `V`**: an endomorphism commuting with `F` and `K⁻¹` that kills one `v_j`
is zero, when `q − q⁻¹` and `[1], …, [m]` are units. -/
theorem eq_zero_of_FK_comm (hqq : q * qi = 1) (hu : IsUnit (q - qi))
    (hF : ∀ i < m, IsUnit (qintOf q qi (i + 1))) {g : V R m →ₗ[R] V R m}
    (hgF : g ∘ₗ irrepF q qi m = irrepF q qi m ∘ₗ g)
    (hgK : g ∘ₗ irrepKm q qi m = irrepKm q qi m ∘ₗ g) (j : Fin (m + 1)) (hj : g (vb m j) = 0) :
    g = 0 := by
  have hqi : IsUnit qi := IsUnit.of_mul_eq_one_right (b := qi) q hqq
  -- the components of `g v₀` off `v₀` vanish
  have h0 : ∀ k : Fin (m + 1), k ≠ 0 → g (vb m 0) k = 0 := by
    intro k hk
    have h := congrArg (fun w : V R m => w k) (LinearMap.congr_fun hgK (vb m 0))
    simp only [LinearMap.comp_apply, irrepKm_vb, LinearMap.map_smul, irrepKm_apply,
      Pi.smul_apply, smul_eq_mul, Fin.val_zero, pow_zero, mul_one, Nat.sub_zero] at h
    have hk1 : 1 ≤ (k : ℕ) := by
      rcases Nat.eq_zero_or_pos (k : ℕ) with h' | h'
      · exact absurd (Fin.ext h') hk
      · exact h'
    have hunit : IsUnit (qi ^ (m - (k : ℕ)) * (qintOf q qi k * (q - qi))) := by
      refine (hqi.pow _).mul (IsUnit.mul ?_ hu)
      have := hF ((k : ℕ) - 1) (by omega)
      rwa [Nat.sub_add_cancel hk1] at this
    have e : qi ^ (m - (k : ℕ)) * (qintOf q qi k * (q - qi)) * g (vb m 0) k = 0 := by
      rw [qintOf_mul_sub]
      have hm : qi ^ m = qi ^ (m - (k : ℕ)) * qi ^ (k : ℕ) := by
        rw [← pow_add]; congr 1; omega
      rw [hm] at h
      linear_combination -h
    exact (hunit.mul_right_eq_zero).mp e
  set d := g (vb m 0) 0
  have hv0 : g (vb m 0) = d • vb m 0 := by
    funext k
    by_cases hk : k = 0
    · subst hk; simp [d]
    · rw [h0 k hk]; simp [Pi.single_apply, hk]
  have hall : ∀ i : ℕ, ∀ hi : i ≤ m, g (vb m ⟨i, by omega⟩) = d • vb m ⟨i, by omega⟩ := by
    intro i
    induction i with
    | zero => intro _; exact hv0
    | succ i ih =>
      intro hi
      have h := LinearMap.congr_fun hgF (vb m ⟨i, by omega⟩)
      simp only [LinearMap.comp_apply, ih (by omega), LinearMap.map_smul] at h
      rw [irrepF_vb m ⟨i, by omega⟩, dif_pos (show i < m by omega), LinearMap.map_smul,
        smul_comm d] at h
      exact ((hF i (by omega)).smul_left_cancel).mp h
  have hd : d = 0 := by
    have h := hall j (by omega)
    rw [show (⟨(j : ℕ), _⟩ : Fin (m + 1)) = j from rfl, hj] at h
    have := congrArg (fun w : V R m => w j) h
    simpa using this.symm
  refine ext_vb fun i => ?_
  rw [show i = ⟨(i : ℕ), i.isLt⟩ from rfl, hall i (by omega), hd, zero_smul]
  rfl

end Schur

/-! ### Crossing symmetry `rot Ř = Ř⁻¹` -/

section Crossing

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- **The column of `Ř` at `v_0 ⊗ v_k`**: `Ř (v_0 ⊗ v_k) = s^{wt 0 · wt k} v_k ⊗ v_0`. -/
theorem rCheck_vb0 (k : Fin (m + 1)) :
    Ř (vb m 0 ⊗ₜ vb m k) = zpowOf s si hsi (wt m 0 * wt m k) • (vb m k ⊗ₜ vb m 0) := by
  have hS : emb m m (rSum s si (irrepE (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m) m)
      (vb m 0 ⊗ₜ vb m k) = vb m 0 ⊗ₜ vb m k := by
    unfold rSum
    rw [map_sum, LinearMap.coe_sum, Finset.sum_apply, Finset.sum_eq_single 0]
    · rw [rcoefOf_zero, one_smul, pow_zero, pow_zero, emb_tmul_apply, Module.End.one_apply,
        Module.End.one_apply]
    · intro n _ hn
      rw [map_smul, LinearMap.smul_apply, emb_tmul_apply,
        irrepE_pow_vb m n 0 (by simp; omega), TensorProduct.zero_tmul, smul_zero]
    · simp
  rw [rCheck, Module.End.mul_apply, rMat_eq hsi m, Module.End.mul_apply, hS, cartanTheta_tb,
    LinearMap.map_smul, Fin.val_zero]
  rfl

theorem ent_rCheck_col0 (y : Fin (m + 1) × Fin (m + 1)) (k : Fin (m + 1)) :
    ent Ř y (0, k) = if y = (k, 0) then zpowOf s si hsi (wt m 0 * wt m k) else 0 := by
  unfold ent
  rw [tbasis_apply, rCheck_vb0, LinearEquiv.map_smul, ← tbasis_apply m m (k, 0),
    (tbasis m m).repr_self, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul]
  by_cases h : y = (k, 0)
  · rw [if_pos h.symm, if_pos h, mul_one]
  · rw [if_neg (Ne.symm h), if_neg h, mul_zero]

theorem zpowOf_wt0_rev (k : Fin (m + 1)) :
    zpowOf s si hsi (wt m 0 * wt m k) * zpowOf s si hsi (wt m 0 * wt m k.rev) = 1 := by
  rw [← zpowOf_add, show wt m 0 * wt m k + wt m 0 * wt m k.rev = 0 by
    unfold wt; rw [Fin.val_rev, show m + 1 - ((k : ℕ) + 1) = m - k by omega];
    push_cast [Nat.cast_sub (show (k : ℕ) ≤ m by omega)]; ring]
  simp [zpowOf]

/-- `rot Ř (v_k ⊗ v_0) = b_k a_{m−k} s^{wt 0 · wt(m−k)} v_0 ⊗ v_k`. -/
theorem rotL_rCheck_vbk0 (k : Fin (m + 1)) :
    rotL hsi m Ř (vb m k ⊗ₜ vb m 0)
      = (capB hsi m k * cupA hsi m k.rev * zpowOf s si hsi (wt m 0 * wt m k.rev))
          • (vb m 0 ⊗ₜ vb m k) := by
  apply (tbasis m m).repr.injective
  ext ⟨y1, y2⟩
  rw [show (tbasis m m).repr (rotL hsi m Ř (vb m k ⊗ₜ vb m 0)) (y1, y2)
      = ent (rotL hsi m Ř) (y1, y2) (k, 0) by unfold ent; rw [tbasis_apply],
    ent_rotL, ent_rCheck_col0 hsi m, LinearEquiv.map_smul, ← tbasis_apply m m (0, k),
    (tbasis m m).repr_self, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul]
  by_cases hy : y1 = 0 ∧ y2 = k
  · obtain ⟨rfl, rfl⟩ := hy
    rw [if_pos rfl, if_pos rfl, mul_one]
  · rw [if_neg, if_neg, mul_zero, mul_zero]
    · intro h'; apply hy; simp only [Prod.mk.injEq] at h'; exact ⟨h'.1.symm, h'.2.symm⟩
    · intro h'; apply hy; simp only [Prod.mk.injEq, Fin.rev_inj] at h'; exact ⟨h'.2, h'.1.symm⟩

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

theorem hint_of_hfact : ∀ k < rOrder m m, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1)) :=
  fun k hk => isUnit_qfactOf_of_le (by rw [rOrder, max_self] at hk; omega) hfact

theorem hm_of_hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) m) :=
  isUnit_qfactOf_of_le (by omega) hfact

theorem hF_of_hfact : ∀ i < m, IsUnit (qintOf (s ^ 2) (si ^ 2) (i + 1)) := fun i hi => by
  have h := isUnit_qfactOf_of_le (show i + 1 ≤ 2 * m by omega) hfact
  rw [qfactOf_succ] at h
  exact isUnit_of_mul_isUnit_right h

/-- **Crossing symmetry: `rot Ř · Ř = 1`.** -/
theorem rotL_rCheck_mul : (rotL hsi m Ř : Module.End R (V R m ⊗[R] V R m)) * Ř = 1 := by
  have hR := rCheck_hom m hsi hu (hint_of_hfact m hu hfact)
  have hW := rotL_hom hsi m (hm_of_hfact m hu hfact) hR
  rw [← sub_eq_zero]
  refine eq_zero_of_dF_comm (s ^ 2) (si ^ 2) m (hF_of_hfact m hu hfact) _ ?_ ?_
  · have h1 : (rotL hsi m Ř : Module.End R _) * dF (s ^ 2) (si ^ 2) m
        = dF (s ^ 2) (si ^ 2) m * rotL hsi m Ř := by
      rw [← fkVV_F s si m, Module.End.mul_eq_comp, Module.End.mul_eq_comp]; exact hW.1
    have h2 : Ř * dF (s ^ 2) (si ^ 2) m = dF (s ^ 2) (si ^ 2) m * Ř := by
      rw [← fkVV_F s si m, Module.End.mul_eq_comp, Module.End.mul_eq_comp]; exact hR.1
    refine LinearMap.ext fun v => ?_
    simp only [Module.End.mul_apply, LinearMap.sub_apply, Module.End.one_apply, LinearMap.map_sub]
    rw [← Module.End.mul_apply Ř, h2, Module.End.mul_apply, ← Module.End.mul_apply (rotL hsi m Ř),
      h1, Module.End.mul_apply]
  · intro k
    have e0 : (⟨0, by omega⟩ : Fin (m + 1)) = 0 := rfl
    rw [e0, LinearMap.sub_apply, Module.End.mul_apply, rCheck_vb0, LinearMap.map_smul,
      rotL_rCheck_vbk0, smul_smul, Module.End.one_apply]
    have hab := cupA_capB hsi m (hm_of_hfact m hu hfact) k
    have e : ((k.rev : Fin (m + 1)) : ℕ) = m - k := by rw [Fin.val_rev]; omega
    rw [← e] at hab
    have hz := zpowOf_wt0_rev hsi m k
    rw [show zpowOf s si hsi (wt m 0 * wt m k)
        * (capB hsi m k * cupA hsi m k.rev * zpowOf s si hsi (wt m 0 * wt m k.rev))
        = (cupA hsi m k.rev * capB hsi m k)
          * (zpowOf s si hsi (wt m 0 * wt m k) * zpowOf s si hsi (wt m 0 * wt m k.rev)) by ring,
      hab, hz, one_mul, one_smul, sub_self]

/-- **`rot Ř = Ř⁻¹`.** -/
theorem rotL_rCheck_eq_inv : (rotL hsi m Ř : Module.End R (V R m ⊗[R] V R m)) = Ring.inverse Ř := by
  have hR := isUnit_rCheck s si hsi m
  calc (rotL hsi m Ř : Module.End R (V R m ⊗[R] V R m))
      = rotL hsi m Ř * (Ř * Ring.inverse Ř) := by rw [Ring.mul_inverse_cancel _ hR, mul_one]
    _ = Ring.inverse Ř := by rw [← mul_assoc, rotL_rCheck_mul hsi m hu hfact, one_mul]

/-- **Crossing symmetry in coefficients**:
`Ř⁻¹_{(y₁,y₂),(x₁,x₂)} = b_{x₁} a_{m−y₂} Ř_{(m−x₁,y₁),(x₂,m−y₂)}`. -/
theorem ent_rCheckInv (y1 y2 x1 x2 : Fin (m + 1)) :
    ent (Ring.inverse Ř) (y1, y2) (x1, x2)
      = capB hsi m x1 * cupA hsi m y2.rev * ent Ř (x1.rev, y1) (x2, y2.rev) := by
  rw [← rotL_rCheck_eq_inv hsi m hu hfact, ent_rotL]

theorem cupA_capB_rev (i : Fin (m + 1)) : cupA hsi m i * capB hsi m i.rev = 1 := by
  have h := cupA_capB hsi m (hm_of_hfact m hu hfact) i.rev
  rwa [val_rev_eq, show m - (m - (i : ℕ)) = i by omega, ← val_rev_eq] at h

theorem cupA_rev_capB (i : Fin (m + 1)) : cupA hsi m i.rev * capB hsi m i = 1 := by
  have h := cupA_capB hsi m (hm_of_hfact m hu hfact) i
  rwa [← val_rev_eq] at h

/-- **Antiparallel R2, positive bigon**, in coefficients. -/
theorem rCheck_r2anti (a b c e : Fin (m + 1)) :
    ∑ i, ∑ k, ent Ř (a, k) (e, i) * zpowOf s si hsi (2 * wt m i) * ent (Ring.inverse Ř) (c, i) (b, k)
      = if a = b ∧ c = e then zpowOf s si hsi (2 * wt m a) else 0 := by
  have key : ∀ i k : Fin (m + 1),
      ent Ř (a, k) (e, i) * zpowOf s si hsi (2 * wt m i) * ent (Ring.inverse Ř) (c, i) (b, k)
        = ((-1) ^ m * cupA hsi m a * capB hsi m b)
          * (ent Ř (b.rev, c) (k, i.rev) * ent (Ring.inverse Ř) (k, i.rev) (a.rev, e)) := by
    intro i k
    have h2 := ent_rCheckInv hsi m hu hfact k i.rev a.rev e
    rw [Fin.rev_rev, Fin.rev_rev] at h2
    rw [ent_rCheckInv hsi m hu hfact c i b k, h2]
    have hA := cupA_rev' hsi m i
    have hB := cupA_capB_rev hsi m hu hfact a
    linear_combination (-(zpowOf s si hsi (2 * wt m i) * cupA hsi m i.rev * capB hsi m b
        * ent Ř (a, k) (e, i) * ent Ř (b.rev, c) (k, i.rev))) * neg_one_pow_sq (R := R) m
      - ((-1) ^ m * capB hsi m b * ent Ř (a, k) (e, i) * ent Ř (b.rev, c) (k, i.rev)) * hA
      - ((-1) ^ m * capB hsi m b * ent Ř (a, k) (e, i) * ent Ř (b.rev, c) (k, i.rev)
          * cupA hsi m i) * hB
  simp only [key, ← Finset.mul_sum]
  have hsum : ∑ i : Fin (m + 1), ∑ k : Fin (m + 1),
      ent Ř (b.rev, c) (k, i.rev) * ent (Ring.inverse Ř) (k, i.rev) (a.rev, e)
        = if (b.rev, c) = (a.rev, e) then 1 else 0 := by
    rw [← rCheck_r2par hsi m, Fintype.sum_prod_type, Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    exact Equiv.sum_comp Fin.revPerm (fun i =>
      ent Ř (b.rev, c) (k, i) * ent (Ring.inverse Ř) (k, i) (a.rev, e))
  rw [hsum]
  by_cases h : a = b ∧ c = e
  · obtain ⟨rfl, rfl⟩ := h
    rw [if_pos rfl, if_pos ⟨rfl, rfl⟩, mul_one]
    have hA := cupA_rev' hsi m a
    have hB := cupA_rev_capB hsi m hu hfact a
    linear_combination (zpowOf s si hsi (2 * wt m a) * cupA hsi m a.rev * capB hsi m a)
        * neg_one_pow_sq (R := R) m + ((-1) ^ m * capB hsi m a) * hA
      + zpowOf s si hsi (2 * wt m a) * hB
  · rw [if_neg, if_neg h, mul_zero]
    intro h'
    apply h
    simp only [Prod.mk.injEq, Fin.rev_inj] at h'
    exact ⟨h'.1.symm, h'.2⟩

/-- **Antiparallel R2, negative bigon**, in coefficients. -/
theorem rCheck_r2anti' (a b c e : Fin (m + 1)) :
    ∑ i, ∑ k, ent (Ring.inverse Ř) (k, a) (i, e) * zpowOf s si hsi (-(2 * wt m i))
        * ent Ř (i, c) (k, b)
      = if a = b ∧ c = e then zpowOf s si hsi (-(2 * wt m a)) else 0 := by
  have key : ∀ i k : Fin (m + 1),
      ent (Ring.inverse Ř) (k, a) (i, e) * zpowOf s si hsi (-(2 * wt m i)) * ent Ř (i, c) (k, b)
        = ((-1) ^ m * cupA hsi m a.rev * capB hsi m b.rev)
          * (ent (Ring.inverse Ř) (c, b.rev) (i.rev, k) * ent Ř (i.rev, k) (e, a.rev)) := by
    intro i k
    have h2 := ent_rCheckInv hsi m hu hfact c b.rev i.rev k
    rw [Fin.rev_rev, Fin.rev_rev] at h2
    rw [ent_rCheckInv hsi m hu hfact k a i e, h2]
    have hA := cupA_rev' hsi m i
    have hB1 := cupA_rev_capB hsi m hu hfact i
    have hB2 := cupA_capB_rev hsi m hu hfact i
    have hB3 := cupA_capB_rev hsi m hu hfact b
    have hZ := zpowOf_mul_neg hsi (2 * wt m i)
    have hbZ : capB hsi m i * zpowOf s si hsi (-(2 * wt m i)) = (-1) ^ m * capB hsi m i.rev := by
      linear_combination (capB hsi m i.rev * capB hsi m i * zpowOf s si hsi (-(2 * wt m i))) * hA
        - (capB hsi m i * zpowOf s si hsi (-(2 * wt m i))) * hB2
        + ((-1) ^ m * cupA hsi m i.rev * capB hsi m i * capB hsi m i.rev) * hZ
        + ((-1) ^ m * capB hsi m i.rev) * hB1
    linear_combination (cupA hsi m a.rev * ent Ř (i.rev, k) (e, a.rev) * ent Ř (i, c) (k, b)) * hbZ
      - ((-1) ^ m * cupA hsi m a.rev * capB hsi m i.rev * ent Ř (i, c) (k, b)
          * ent Ř (i.rev, k) (e, a.rev)) * hB3
  simp only [key, ← Finset.mul_sum]
  have hsum : ∑ i : Fin (m + 1), ∑ k : Fin (m + 1),
      ent (Ring.inverse Ř) (c, b.rev) (i.rev, k) * ent Ř (i.rev, k) (e, a.rev)
        = if (c, b.rev) = (e, a.rev) then 1 else 0 := by
    rw [← rCheck_r2par' hsi m, Fintype.sum_prod_type]
    exact Equiv.sum_comp Fin.revPerm (fun i => ∑ k : Fin (m + 1),
      ent (Ring.inverse Ř) (c, b.rev) (i, k) * ent Ř (i, k) (e, a.rev))
  rw [hsum]
  by_cases h : a = b ∧ c = e
  · obtain ⟨rfl, rfl⟩ := h
    rw [if_pos rfl, if_pos ⟨rfl, rfl⟩, mul_one]
    have hA := cupA_rev' hsi m a.rev
    rw [Fin.rev_rev] at hA
    have hB := cupA_capB_rev hsi m hu hfact a
    have hZr := zpowOf_wt_rev hsi m a
    linear_combination ((-1) ^ m * capB hsi m a.rev) * hA
      + (zpowOf s si hsi (2 * wt m a.rev) * cupA hsi m a * capB hsi m a.rev)
        * neg_one_pow_sq (R := R) m
      + zpowOf s si hsi (2 * wt m a.rev) * hB + hZr
  · rw [if_neg, if_neg h, mul_zero]
    intro h'
    apply h
    simp only [Prod.mk.injEq, Fin.rev_inj] at h'
    exact ⟨h'.2.symm, h'.1⟩

end Crossing

/-! ### Columns of `Ř` at the highest weight -/

section Columns

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- **The column of `Ř` at `v_k ⊗ v_m`**: `Ř (v_k ⊗ v_m) = s^{wt k · wt m} v_m ⊗ v_k`. -/
theorem rCheck_vbLast (k : Fin (m + 1)) :
    Ř (vb m k ⊗ₜ vb m (Fin.last m))
      = zpowOf s si hsi (wt m k * wt m (Fin.last m)) • (vb m (Fin.last m) ⊗ₜ vb m k) := by
  have hS : emb m m (rSum s si (irrepE (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m) m)
      (vb m k ⊗ₜ vb m (Fin.last m)) = vb m k ⊗ₜ vb m (Fin.last m) := by
    unfold rSum
    rw [map_sum, LinearMap.coe_sum, Finset.sum_apply, Finset.sum_eq_single 0]
    · rw [rcoefOf_zero, one_smul, pow_zero, pow_zero, emb_tmul_apply, Module.End.one_apply,
        Module.End.one_apply]
    · intro n _ hn
      rw [map_smul, LinearMap.smul_apply, emb_tmul_apply,
        irrepF_pow_vb m n (Fin.last m) (by simp; omega), TensorProduct.tmul_zero, smul_zero]
    · simp
  rw [rCheck, Module.End.mul_apply, rMat_eq hsi m, Module.End.mul_apply, hS, cartanTheta_tb,
    LinearMap.map_smul]
  rfl

theorem rCheck_inv_apply_of {v w : V R m ⊗[R] V R m} {n : ℤ} (h : Ř v = zpowOf s si hsi n • w) :
    Ring.inverse Ř w = zpowOf s si hsi (-n) • v := by
  have hR := isUnit_rCheck s si hsi m
  have h1 : Ring.inverse Ř (Ř v) = v := by
    rw [← Module.End.mul_apply, Ring.inverse_mul_cancel _ hR, Module.End.one_apply]
  rw [h, LinearMap.map_smul] at h1
  rw [← h1, smul_smul, mul_comm, zpowOf_mul_neg, one_smul]

theorem ent_of_apply {Z : Module.End R (V R m ⊗[R] V R m)} {j k : Fin (m + 1) × Fin (m + 1)}
    {c : R} (h : Z (vb m j.1 ⊗ₜ vb m j.2) = c • (vb m k.1 ⊗ₜ vb m k.2))
    (y : Fin (m + 1) × Fin (m + 1)) : ent Z y j = if y = k then c else 0 := by
  unfold ent
  rw [tbasis_apply, h, LinearEquiv.map_smul, ← tbasis_apply m m k,
    (tbasis m m).repr_self, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul]
  by_cases hy : y = k
  · rw [if_pos hy.symm, if_pos hy, mul_one]
  · rw [if_neg (Ne.symm hy), if_neg hy, mul_zero]

end Columns

/-! ### The twist (R1) -/

section Twist

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

include hsi in
/-- From one eigenvector to all: a trace intertwiner is a scalar. -/
theorem apply_vb_of_hom (hu : IsUnit (s ^ 2 - si ^ 2))
    (hF : ∀ i < m, IsUnit (qintOf (s ^ 2) (si ^ 2) (i + 1))) {f : V R m →ₗ[R] V R m}
    (hf : FK.Hom (fkV s si m) (fkV s si m) f) (j : Fin (m + 1)) (c : R)
    (hj : ∀ x, f (vb m j) x = c * if x = j then 1 else 0) (x y : Fin (m + 1)) :
    f (vb m y) x = c * if x = y then 1 else 0 := by
  have hqq : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have h1 : f ∘ₗ irrepF (s ^ 2) (si ^ 2) m = irrepF (s ^ 2) (si ^ 2) m ∘ₗ f := hf.1
  have h2 : f ∘ₗ irrepKm (s ^ 2) (si ^ 2) m = irrepKm (s ^ 2) (si ^ 2) m ∘ₗ f := hf.2
  have h0 := eq_zero_of_FK_comm m hqq hu hF (g := f - c • LinearMap.id)
    (by rw [LinearMap.sub_comp, LinearMap.comp_sub, h1]; ext; simp)
    (by rw [LinearMap.sub_comp, LinearMap.comp_sub, h2]; ext; simp) j
    (by funext x; simp [hj, vb_apply])
  have := congrArg (fun g : V R m →ₗ[R] V R m => g (vb m y) x) h0
  simp only [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, Pi.sub_apply,
    Pi.smul_apply, smul_eq_mul, LinearMap.zero_apply, Pi.zero_apply, sub_eq_zero, vb_apply] at this
  exact this

end Twist

section TwistCases

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

theorem cupA_mul_capB (i : Fin (m + 1)) :
    cupA hsi m i * capB hsi m i = (-1) ^ m * zpowOf s si hsi (2 * wt m i) := by
  rw [cupA_rev' hsi m i, mul_assoc, cupA_rev_capB hsi m hu hfact, mul_one]

/-- The right trace in coefficients: `a_p b_p = (−1)^m K_p`. -/
theorem trR_vb' (Z : Module.End R (V R m ⊗[R] V R m)) (y x : Fin (m + 1)) :
    trR hsi m Z (vb m y) x
      = (-1) ^ m * ∑ i, ent Z (x, i) (y, i) * zpowOf s si hsi (2 * wt m i) := by
  rw [trR_vb, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [cupA_mul_capB hsi m hu hfact]; ring

/-- The left trace in coefficients: `a_{m−i} b_{m−i} = (−1)^m K_i⁻¹`. -/
theorem trL_vb' (Z : Module.End R (V R m ⊗[R] V R m)) (y x : Fin (m + 1)) :
    trL hsi m Z (vb m y) x
      = (-1) ^ m * ∑ i, ent Z (i, x) (i, y) * zpowOf s si hsi (-(2 * wt m i)) := by
  rw [trL_vb, Finset.mul_sum, ← Equiv.sum_comp Fin.revPerm]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Fin.revPerm_apply, Fin.rev_rev]
  rw [cupA_mul_capB hsi m hu hfact, zpowOf_wt_rev]; ring

theorem sum_eq_of_neg_one_pow {S T d : R} (h : (-1) ^ m * S = ((-1) ^ m * T) * d) :
    S = T * d := by
  have hsq := neg_one_pow_sq (R := R) m
  linear_combination (-1) ^ m * h + (T * d - S) * hsq

theorem isUnit_twist_hom :
    FK.Hom (fkVV s si m) (fkVV s si m) Ř ∧ FK.Hom (fkVV s si m) (fkVV s si m) (Ring.inverse Ř) := by
  have hR := rCheck_hom m hsi hu (hint_of_hfact m hu hfact)
  refine ⟨hR, ?_⟩
  rw [← rotL_rCheck_eq_inv hsi m hu hfact]
  exact rotL_hom hsi m (hm_of_hfact m hu hfact) hR

/-- **R1, `Ř` with the loop on the right**: `Σ_i Ř_{(x,i),(y,i)} K_i = θ δ_{xy}`. -/
theorem rCheck_kink_right (x y : Fin (m + 1)) :
    ∑ i, ent Ř (x, i) (y, i) * zpowOf s si hsi (2 * wt m i)
      = zpowOf s si hsi ((m : ℤ) * (m + 2)) * if x = y then 1 else 0 := by
  have hP := trR_hom hsi m (hm_of_hfact m hu hfact) (isUnit_twist_hom hsi m hu hfact).1
  refine sum_eq_of_neg_one_pow m hu hfact ?_
  rw [← trR_vb' hsi m hu hfact]
  refine apply_vb_of_hom hsi m hu (hF_of_hfact m hu hfact) hP 0 _ (fun x => ?_) x y
  rw [trR_vb' hsi m hu hfact, Fintype.sum_eq_single 0 (fun i hi => by
    rw [ent_of_apply m (j := (0, i)) (k := (i, 0)) (rCheck_vb0 hsi m i)]
    simp only [Prod.mk.injEq, hi, and_false, if_false, zero_mul])]
  rw [ent_of_apply m (j := (0, 0)) (k := (0, 0)) (rCheck_vb0 hsi m 0)]
  by_cases hx : x = 0
  · subst hx
    simp only [if_true, mul_one, ← zpowOf_add]
    congr 2; unfold wt; simp; ring
  · simp [hx]

/-- **R1, `Ř⁻¹` with the loop on the left**: `Σ_i Ř⁻¹_{(i,x),(i,y)} K_i⁻¹ = θ⁻¹ δ_{xy}`. -/
theorem rCheckInv_kink_left (x y : Fin (m + 1)) :
    ∑ i, ent (Ring.inverse Ř) (i, x) (i, y) * zpowOf s si hsi (-(2 * wt m i))
      = zpowOf s si hsi (-((m : ℤ) * (m + 2))) * if x = y then 1 else 0 := by
  have hP := trL_hom hsi m (hm_of_hfact m hu hfact) (isUnit_twist_hom hsi m hu hfact).2
  refine sum_eq_of_neg_one_pow m hu hfact ?_
  rw [← trL_vb' hsi m hu hfact]
  refine apply_vb_of_hom hsi m hu (hF_of_hfact m hu hfact) hP 0 _ (fun x => ?_) x y
  rw [trL_vb' hsi m hu hfact, Fintype.sum_eq_single 0 (fun i hi => by
    rw [ent_of_apply m (j := (i, 0)) (k := (0, i)) (rCheck_inv_apply_of hsi m (rCheck_vb0 hsi m i))]
    simp only [Prod.mk.injEq, hi, false_and, if_false, zero_mul])]
  rw [ent_of_apply m (j := (0, 0)) (k := (0, 0)) (rCheck_inv_apply_of hsi m (rCheck_vb0 hsi m 0))]
  by_cases hx : x = 0
  · subst hx
    simp only [if_true, mul_one, ← zpowOf_add]
    congr 2; unfold wt; simp; ring
  · simp [hx]

/-- **R1, `Ř` with the loop on the left**: `Σ_i Ř_{(i,x),(i,y)} K_i⁻¹ = θ δ_{xy}`. -/
theorem rCheck_kink_left (x y : Fin (m + 1)) :
    ∑ i, ent Ř (i, x) (i, y) * zpowOf s si hsi (-(2 * wt m i))
      = zpowOf s si hsi ((m : ℤ) * (m + 2)) * if x = y then 1 else 0 := by
  have hP := trL_hom hsi m (hm_of_hfact m hu hfact) (isUnit_twist_hom hsi m hu hfact).1
  refine sum_eq_of_neg_one_pow m hu hfact ?_
  rw [← trL_vb' hsi m hu hfact]
  refine apply_vb_of_hom hsi m hu (hF_of_hfact m hu hfact) hP (Fin.last m) _ (fun x => ?_) x y
  rw [trL_vb' hsi m hu hfact, Fintype.sum_eq_single (Fin.last m) (fun i hi => by
    rw [ent_of_apply m (j := (i, Fin.last m)) (k := (Fin.last m, i)) (rCheck_vbLast hsi m i)]
    simp only [Prod.mk.injEq, hi, false_and, if_false, zero_mul])]
  rw [ent_of_apply m (j := (Fin.last m, Fin.last m)) (k := (Fin.last m, Fin.last m))
    (rCheck_vbLast hsi m (Fin.last m))]
  by_cases hx : x = Fin.last m
  · subst hx
    simp only [Prod.mk.injEq, and_self, if_true, mul_one, ← zpowOf_add]
    congr 2; unfold wt; simp; ring
  · simp [hx]

/-- **R1, `Ř⁻¹` with the loop on the right**: `Σ_i Ř⁻¹_{(x,i),(y,i)} K_i = θ⁻¹ δ_{xy}`. -/
theorem rCheckInv_kink_right (x y : Fin (m + 1)) :
    ∑ i, ent (Ring.inverse Ř) (x, i) (y, i) * zpowOf s si hsi (2 * wt m i)
      = zpowOf s si hsi (-((m : ℤ) * (m + 2))) * if x = y then 1 else 0 := by
  have hP := trR_hom hsi m (hm_of_hfact m hu hfact) (isUnit_twist_hom hsi m hu hfact).2
  refine sum_eq_of_neg_one_pow m hu hfact ?_
  rw [← trR_vb' hsi m hu hfact]
  refine apply_vb_of_hom hsi m hu (hF_of_hfact m hu hfact) hP (Fin.last m) _ (fun x => ?_) x y
  rw [trR_vb' hsi m hu hfact, Fintype.sum_eq_single (Fin.last m) (fun i hi => by
    rw [ent_of_apply m (j := (Fin.last m, i)) (k := (i, Fin.last m))
      (rCheck_inv_apply_of hsi m (rCheck_vbLast hsi m i))]
    simp only [Prod.mk.injEq, hi, and_false, if_false, zero_mul])]
  rw [ent_of_apply m (j := (Fin.last m, Fin.last m)) (k := (Fin.last m, Fin.last m))
    (rCheck_inv_apply_of hsi m (rCheck_vbLast hsi m (Fin.last m)))]
  by_cases hx : x = Fin.last m
  · subst hx
    simp only [Prod.mk.injEq, and_self, if_true, mul_one, ← zpowOf_add]
    congr 2; unfold wt; simp; ring
  · simp [hx]

end TwistCases

end QOU.Mass.QuantumSl2.Alg
