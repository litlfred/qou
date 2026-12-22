import BraidKnotOctonion.QuantumSl2DecompositionEnd

/-!
# The clasp, over a commutative ring

Stage G4 of the ring-first redo of van der Veen's Lemma 1. The clasp tangle has antiparallel
strands: it is the monodromy `Ř²` turned through 90°, `X = rot(Ř²)` (`rotL` of
`QuantumSl2CrossingEnd`).

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, proof of Lemma 1
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XIV
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000

variable {R : Type*} [CommRing R]

/-! ### Modules with `E` and `K`, and their intertwiners -/

/-- A module with the action of `E` and `K`. -/
structure EK (M : Type*) [AddCommGroup M] [Module R M] where
  E : M →ₗ[R] M
  Kp : M →ₗ[R] M

namespace EK

variable {M N P : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  [AddCommGroup P] [Module R P]

/-- The tensor product action `E ↦ E ⊗ K + 1 ⊗ E`, `K ↦ K ⊗ K`. -/
noncomputable def tensor (A : EK (R := R) M) (B : EK (R := R) N) : EK (R := R) (M ⊗[R] N) where
  E := TensorProduct.map A.E B.Kp + TensorProduct.map LinearMap.id B.E
  Kp := TensorProduct.map A.Kp B.Kp

/-- The trivial action on `R`. -/
def triv : EK (R := R) R where
  E := 0
  Kp := LinearMap.id

/-- `f` intertwines the actions. -/
def Hom (A : EK (R := R) M) (B : EK (R := R) N) (f : M →ₗ[R] N) : Prop :=
  f ∘ₗ A.E = B.E ∘ₗ f ∧ f ∘ₗ A.Kp = B.Kp ∘ₗ f

theorem Hom.comp {A : EK (R := R) M} {B : EK (R := R) N} {C : EK (R := R) P} {f : M →ₗ[R] N}
    {g : N →ₗ[R] P} (hg : Hom B C g) (hf : Hom A B f) : Hom A C (g ∘ₗ f) :=
  ⟨by rw [LinearMap.comp_assoc, hf.1, ← LinearMap.comp_assoc, hg.1, LinearMap.comp_assoc],
   by rw [LinearMap.comp_assoc, hf.2, ← LinearMap.comp_assoc, hg.2, LinearMap.comp_assoc]⟩

theorem Hom.id (A : EK (R := R) M) : Hom A A LinearMap.id :=
  ⟨by rw [LinearMap.id_comp, LinearMap.comp_id], by rw [LinearMap.id_comp, LinearMap.comp_id]⟩

variable {M' N' : Type*} [AddCommGroup M'] [Module R M'] [AddCommGroup N'] [Module R N']

theorem Hom.tensorMap {A : EK (R := R) M} {B : EK (R := R) N} {A' : EK (R := R) M'}
    {B' : EK (R := R) N'} {f : M →ₗ[R] M'} {g : N →ₗ[R] N'} (hf : Hom A A' f) (hg : Hom B B' g) :
    Hom (A.tensor B) (A'.tensor B') (TensorProduct.map f g) := by
  constructor
  · apply TensorProduct.ext'
    intro x y
    simp only [tensor, LinearMap.comp_apply, LinearMap.add_apply, TensorProduct.map_tmul,
      LinearMap.id_apply, LinearMap.map_add]
    rw [← LinearMap.comp_apply f A.E, hf.1, ← LinearMap.comp_apply g B.Kp, hg.2,
      ← LinearMap.comp_apply g B.E, hg.1]
    rfl
  · apply TensorProduct.ext'
    intro x y
    simp only [tensor, LinearMap.comp_apply, TensorProduct.map_tmul]
    rw [← LinearMap.comp_apply f A.Kp, hf.2, ← LinearMap.comp_apply g B.Kp, hg.2]
    rfl

theorem Hom.assoc (A : EK (R := R) M) (B : EK (R := R) N) (C : EK (R := R) P) :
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

theorem Hom.symm {A : EK (R := R) M} {B : EK (R := R) N} {e : M ≃ₗ[R] N}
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

theorem Hom.rid (A : EK (R := R) M) :
    Hom (A.tensor triv) A (TensorProduct.rid R M).toLinearMap := by
  constructor
  · apply TensorProduct.ext'
    intro x r
    simp [tensor, triv]
  · apply TensorProduct.ext'
    intro x r
    simp [tensor, triv]

theorem Hom.lid (A : EK (R := R) M) :
    Hom (triv.tensor A) A (TensorProduct.lid R M).toLinearMap := by
  constructor
  · apply TensorProduct.ext'
    intro r x
    simp [tensor, triv]
  · apply TensorProduct.ext'
    intro r x
    simp [tensor, triv]

end EK

/-! ### `V ⊗ V` as an `E, K`-module; cup, cap and `Ř` are intertwiners -/

section RepE

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

variable (s si) in
/-- `V_{m+1}` with `E` and `K` at `q = s²`. -/
noncomputable def ekV : EK (R := R) (V R m) := ⟨irrepE (s ^ 2) (si ^ 2) m, irrepKp (s ^ 2) (si ^ 2) m⟩

variable (s si) in
noncomputable abbrev ekVV : EK (R := R) (V R m ⊗[R] V R m) := (ekV s si m).tensor (ekV s si m)

theorem ekVV_E : (ekVV s si m).E = dE (s ^ 2) (si ^ 2) m :=
  TensorProduct.ext' fun x y => by rw [dE_tmul]; rfl

theorem ekVV_Kp : (ekVV s si m).Kp = kk s si m := TensorProduct.ext' fun _ _ => rfl

/-- `σ` fixes the cup vector. -/
theorem sig_cupV : sig m (cupV hsi m) = cupV hsi m := by
  unfold cupV
  rw [map_sum]
  refine Finset.sum_congr rfl fun p hp => ?_
  have hp' := Nat.lt_succ_iff.mp (Finset.mem_range.mp hp)
  rw [LinearMap.map_smul, sig_tmul, ← vbN_eq_wv, ← vbN_eq_wv, revV_vbN m _ (by omega),
    revV_vbN m _ hp', show m - (m - p) = p by omega]

/-- The cap is `σ`-invariant. -/
theorem capL_sig (y : V R m ⊗[R] V R m) : capL hsi m (sig m y) = capL hsi m y := by
  have key : capL hsi m ∘ₗ sig m = capL hsi m := by
    refine (tbasis m m).ext fun x => ?_
    obtain ⟨⟨i, hi⟩, ⟨j, hj⟩⟩ := x
    rw [tbasis_apply, LinearMap.comp_apply, sig_tmul]
    have e1 : (vb m ⟨i, hi⟩ : V R m) = vbN m i := (vbN_of_le m (by omega)).symm
    have e2 : (vb m ⟨j, hj⟩ : V R m) = vbN m j := (vbN_of_le m (by omega)).symm
    rw [e1, e2, revV_vbN m _ (by omega), revV_vbN m _ (by omega), vbN_eq_wv, vbN_eq_wv,
      vbN_eq_wv, vbN_eq_wv, capL_wv, capL_wv]
    by_cases h : i + j = m
    · rw [if_pos (by omega), if_pos h, show m - j = i by omega]
    · rw [if_neg (by omega), if_neg h]
  exact LinearMap.congr_fun key y

include hsi in
theorem kk_Km (y : V R m ⊗[R] V R m) :
    kk s si m (emb m m (irrepKm (s ^ 2) (si ^ 2) m ⊗ₜ irrepKm (s ^ 2) (si ^ 2) m) y) = y := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have h := (rhoT hqi m).Kp_Km
  rw [rhoT_Kp, rhoT_Km] at h
  rw [← Module.End.mul_apply, h, Module.End.one_apply]

include hsi in
theorem Km_kk (y : V R m ⊗[R] V R m) :
    emb m m (irrepKm (s ^ 2) (si ^ 2) m ⊗ₜ irrepKm (s ^ 2) (si ^ 2) m) (kk s si m y) = y := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have h := (rhoT hqi m).Km_Kp
  rw [rhoT_Kp, rhoT_Km] at h
  rw [← Module.End.mul_apply, h, Module.End.one_apply]

theorem cupL_homE : EK.Hom EK.triv (ekVV s si m) (cupL hsi m) := by
  constructor
  · refine LinearMap.ext fun r => ?_
    simp only [LinearMap.comp_apply, cupL, LinearMap.toSpanSingleton_apply, LinearMap.map_smul,
      EK.triv, LinearMap.zero_apply, zero_smul, ekVV_E]
    rw [← sig_cupV hsi m, ← sig_dF, ← fkVV_F, fkVV_F_cupV, LinearMap.map_zero, smul_zero]
  · refine LinearMap.ext fun r => ?_
    simp only [LinearMap.comp_apply, cupL, LinearMap.toSpanSingleton_apply, LinearMap.map_smul,
      EK.triv, LinearMap.id_apply, ekVV_Kp]
    congr 1
    conv_rhs => rw [← fkVV_Km_cupV hsi m]
    rw [fkVV_Km, kk_Km hsi]

theorem capL_homE (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m)) :
    EK.Hom (ekVV s si m) EK.triv (capL hsi m) := by
  have hF := (capL_hom hsi m hm).1
  have hK := (capL_hom hsi m hm).2
  rw [fkVV_F] at hF
  rw [fkVV_Km] at hK
  constructor
  · refine LinearMap.ext fun y => ?_
    rw [LinearMap.comp_apply, ekVV_E, ← capL_sig, sig_dE, ← LinearMap.comp_apply (capL hsi m), hF]
    rfl
  · refine LinearMap.ext fun y => ?_
    have h := LinearMap.congr_fun hK (kk s si m y)
    rw [LinearMap.comp_apply, Km_kk hsi m] at h
    rw [LinearMap.comp_apply, ekVV_Kp]
    exact h.symm

/-- **`Ř` is an `E, K`-intertwiner.** -/
theorem rCheck_homE (hu : IsUnit (s ^ 2 - si ^ 2))
    (hint : ∀ k < rOrder m m, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    EK.Hom (ekVV s si m) (ekVV s si m) Ř := by
  rw [EK.Hom, ekVV_E, ekVV_Kp, ← Module.End.mul_eq_comp, ← Module.End.mul_eq_comp,
    ← Module.End.mul_eq_comp, ← Module.End.mul_eq_comp]
  exact ⟨rCheck_dE hsi m hu hint, rCheck_kk hsi m⟩

/-- **The rotation of an `E, K`-intertwiner is an `E, K`-intertwiner.** -/
theorem rotL_homE (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m))
    {Z : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m} (hZ : EK.Hom (ekVV s si m) (ekVV s si m) Z) :
    EK.Hom (ekVV s si m) (ekVV s si m) (rotL hsi m Z) := by
  have hV := EK.Hom.id (ekV s si m)
  have hVV := EK.Hom.id (ekVV s si m)
  unfold rotL
  refine (EK.Hom.lid _).comp ?_
  refine (EK.Hom.tensorMap (capL_homE hsi m hm) hVV).comp ?_
  refine (EK.Hom.symm (EK.Hom.assoc _ _ _)).comp ?_
  refine (EK.Hom.tensorMap hV (EK.Hom.assoc _ _ _)).comp ?_
  refine (EK.Hom.tensorMap hV (EK.Hom.tensorMap hZ hV)).comp ?_
  refine (EK.Hom.tensorMap hV (EK.Hom.symm (EK.Hom.assoc _ _ _))).comp ?_
  refine (EK.Hom.assoc _ _ _).comp ?_
  refine (EK.Hom.tensorMap hVV (cupL_homE hsi m)).comp ?_
  exact EK.Hom.symm (EK.Hom.rid _)

end RepE

/-! ### Grade-preserving operators, in coefficients -/

section GradeP

variable (m : ℕ)

/-- `f` sends each `v_p ⊗ v_r` into grade `p + r`. -/
def GradeP (f : Module.End R (V R m ⊗[R] V R m)) : Prop :=
  ∀ p r, InG m (p + r) (f (vbN m p ⊗ₜ vbN m r))

theorem GradeP.map {f : Module.End R (V R m ⊗[R] V R m)} (hf : GradeP m f) {j : ℕ}
    {y : V R m ⊗[R] V R m} (hy : InG m j y) : InG m j (f y) :=
  InG_map m f hf hy

theorem GradeP.mul {f g : Module.End R (V R m ⊗[R] V R m)} (hf : GradeP m f) (hg : GradeP m g) :
    GradeP m (f * g) := fun p r => by
  rw [Module.End.mul_apply]; exact hf.map m (hg p r)

theorem ent_eq_crd (f : Module.End R (V R m ⊗[R] V R m)) (y x : Fin (m + 1) × Fin (m + 1)) :
    ent f y x = crd m (f (vbN m x.1 ⊗ₜ vbN m x.2)) y.1 y.2 := by
  rw [crd_fin, vbN_of_le m (Nat.lt_succ_iff.mp x.1.isLt), vbN_of_le m (Nat.lt_succ_iff.mp x.2.isLt),
    ent, tbasis_apply]

theorem GradeP.ent_eq_zero {f : Module.End R (V R m ⊗[R] V R m)} (hf : GradeP m f)
    (y x : Fin (m + 1) × Fin (m + 1)) (h : (y.1 : ℕ) + y.2 ≠ x.1 + x.2) : ent f y x = 0 := by
  rw [ent_eq_crd]
  obtain ⟨c, hc⟩ := hf x.1 x.2
  rw [hc, crd_gv' m c _ _ _ (Nat.lt_succ_iff.mp y.1.isLt) (Nat.lt_succ_iff.mp y.2.isLt), if_neg h]

theorem gradeP_of_ent {f : Module.End R (V R m ⊗[R] V R m)}
    (h : ∀ y x : Fin (m + 1) × Fin (m + 1), (y.1 : ℕ) + y.2 ≠ x.1 + x.2 → ent f y x = 0) :
    GradeP m f := by
  intro p r
  refine zero_or_tmul m p r (fun y => InG m (p + r) (f y))
    (by beta_reduce; rw [LinearMap.map_zero]; exact InG_zero m _) fun hp hr => ?_
  beta_reduce
  have e : (vbN m p ⊗ₜ vbN m r : V R m ⊗[R] V R m) = tbasis m m (⟨p, by omega⟩, ⟨r, by omega⟩) := by
    rw [tbasis_apply, vbN_of_le m hp, vbN_of_le m hr]
  rw [e, ← (tbasis m m).sum_repr (f (tbasis m m _))]
  refine InG_sum m _ _ fun y _ => ?_
  by_cases hy : (y.1 : ℕ) + y.2 = p + r
  · refine InG_smul m _ ?_
    rw [tbasis_apply, ← vbN_of_le m (Nat.lt_succ_iff.mp y.1.isLt),
      ← vbN_of_le m (Nat.lt_succ_iff.mp y.2.isLt)]
    exact hy ▸ InG_tmul m y.1 y.2
  · have h0 : (tbasis m m).repr (f (tbasis m m (⟨p, by omega⟩, ⟨r, by omega⟩))) y = 0 := h y _ hy
    rw [h0, zero_smul]; exact InG_zero m _

end GradeP

/-! ### Operators commuting with `Δ(E)` and `Δ(F)` -/

section Eig

variable (q qi : R) (m : ℕ)

/-- The scalar of a grade-preserving operator `Y` on `w_j`, read at `v_0 ⊗ v_j`. -/
noncomputable def hwEig (Y : Module.End R (V R m ⊗[R] V R m)) (j : ℕ) : R :=
  Ring.inverse (hwB q qi m j 0) * crd m (Y (hwV q qi m j)) 0 j

variable {q qi m}

/-- **A grade-preserving operator commuting with `Δ(E)` scales each highest-weight vector.** -/
theorem hwV_eig (hqi : q * qi = 1) {Y : Module.End R (V R m ⊗[R] V R m)} (hY : GradeP m Y)
    (hE : Y * dE q qi m = dE q qi m * Y) (j : ℕ) (hj : j ≤ m)
    (hint : ∀ p < j, IsUnit (qintOf q qi (m - p))) :
    Y (hwV q qi m j) = hwEig q qi m Y j • hwV q qi m j := by
  obtain ⟨c, hc⟩ := hY.map m (⟨_, rfl⟩ : InG m j (hwV q qi m j))
  have hd : dE q qi m (gv m c j) = 0 := by
    rw [← hc, ← Module.End.mul_apply, ← hE, Module.End.mul_apply, dE_hwV _ _ m hqi j hj,
      LinearMap.map_zero]
  have hU := hw_unique _ _ m hqi j hj hint c hd
  have hb0 := isUnit_hwB_zero _ _ m j hint
  have hc0 : c 0 = crd m (Y (hwV q qi m j)) 0 j := by
    rw [hc, crd_gv m c j hj, if_pos (by omega)]
  rw [hwEig, ← hc0, hc, mul_smul, ← hU, smul_smul, Ring.inverse_mul_cancel _ hb0, one_smul]

/-- ... and then the whole string `Δ(F)^i w_j`. -/
theorem str_eig (hqi : q * qi = 1) {Y : Module.End R (V R m ⊗[R] V R m)} (hY : GradeP m Y)
    (hE : Y * dE q qi m = dE q qi m * Y) (hF : Y * dF q qi m = dF q qi m * Y) (j i : ℕ)
    (hj : j ≤ m) (hint : ∀ p < j, IsUnit (qintOf q qi (m - p))) :
    Y (str q qi m j i) = hwEig q qi m Y j • str q qi m j i :=
  str_eig_of_comm _ _ m _ hF (hwEig q qi m Y) j i (hwV_eig hqi hY hE j hj hint)

end Eig

/-! ### The clasp and the mirror clasp -/

section Clasp

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- **The clasp** `X = rot(Ř²) = (cap ⊗ 1 ⊗ 1)(1 ⊗ Ř² ⊗ 1)(1 ⊗ 1 ⊗ cup)`. -/
noncomputable def claspX : Module.End R (V R m ⊗[R] V R m) := rotL hsi m (Ř * Ř)

/-- **The mirror clasp** `X̄ = rot(Ř⁻²)`. -/
noncomputable def claspXbar : Module.End R (V R m ⊗[R] V R m) :=
  rotL hsi m (Ring.inverse Ř * Ring.inverse Ř)

theorem gradeP_rCheck : GradeP m Ř := fun p r => InG_rCheck hsi m (InG_tmul m p r)

theorem gradeP_rotL {Z : Module.End R (V R m ⊗[R] V R m)} (hZ : GradeP m Z) :
    GradeP m (rotL hsi m Z) := by
  refine gradeP_of_ent m fun y x h => ?_
  rw [ent_rotL, hZ.ent_eq_zero m, mul_zero]
  simp only [Fin.val_rev]
  have := y.1.isLt; have := y.2.isLt; have := x.1.isLt; have := x.2.isLt
  omega

theorem gradeP_claspX : GradeP m (claspX hsi m) :=
  gradeP_rotL hsi m ((gradeP_rCheck hsi m).mul m (gradeP_rCheck hsi m))

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

theorem gradeP_rCheckInv : GradeP m (Ring.inverse Ř) := by
  rw [← rotL_rCheck_eq_inv hsi m hu hfact]
  exact gradeP_rotL hsi m (gradeP_rCheck hsi m)

theorem gradeP_claspXbar : GradeP m (claspXbar hsi m) :=
  gradeP_rotL hsi m ((gradeP_rCheckInv hsi m hu hfact).mul m (gradeP_rCheckInv hsi m hu hfact))

theorem rCheckInv_homE : EK.Hom (ekVV s si m) (ekVV s si m) (Ring.inverse Ř) := by
  rw [← rotL_rCheck_eq_inv hsi m hu hfact]
  exact rotL_homE hsi m (hm_of_hfact m hu hfact) (rCheck_homE hsi m hu (hint_of_hfact m hu hfact))

theorem claspX_dE : claspX hsi m * dE (s ^ 2) (si ^ 2) m = dE (s ^ 2) (si ^ 2) m * claspX hsi m := by
  have hR := rCheck_homE hsi m hu (hint_of_hfact m hu hfact)
  have h := (rotL_homE hsi m (hm_of_hfact m hu hfact) (hR.comp hR)).1
  rw [ekVV_E] at h
  exact h

theorem claspX_dF : claspX hsi m * dF (s ^ 2) (si ^ 2) m = dF (s ^ 2) (si ^ 2) m * claspX hsi m := by
  have hR := (isUnit_twist_hom hsi m hu hfact).1
  have h := (rotL_hom hsi m (hm_of_hfact m hu hfact) (hR.comp hR)).1
  rw [fkVV_F] at h
  exact h

theorem claspXbar_dE :
    claspXbar hsi m * dE (s ^ 2) (si ^ 2) m = dE (s ^ 2) (si ^ 2) m * claspXbar hsi m := by
  have hR := rCheckInv_homE hsi m hu hfact
  have h := (rotL_homE hsi m (hm_of_hfact m hu hfact) (hR.comp hR)).1
  rw [ekVV_E] at h
  exact h

theorem claspXbar_dF :
    claspXbar hsi m * dF (s ^ 2) (si ^ 2) m = dF (s ^ 2) (si ^ 2) m * claspXbar hsi m := by
  have hR := (isUnit_twist_hom hsi m hu hfact).2
  have h := (rotL_hom hsi m (hm_of_hfact m hu hfact) (hR.comp hR)).1
  rw [fkVV_F] at h
  exact h

/-- The clasp scalar on `w_j`, read at `v_0 ⊗ v_j`. -/
noncomputable abbrev claspEig (j : ℕ) : R := hwEig (s ^ 2) (si ^ 2) m (claspX hsi m) j

/-- The mirror clasp scalar on `w_j`. -/
noncomputable abbrev claspBarEig (j : ℕ) : R := hwEig (s ^ 2) (si ^ 2) m (claspXbar hsi m) j

/-- **`X` acts by `ζ_j` on the whole string `Δ(F)^i w_j`.** -/
theorem claspX_str (j i : ℕ) (hj : j ≤ m) :
    claspX hsi m (str (s ^ 2) (si ^ 2) m j i) = claspEig hsi m j • str (s ^ 2) (si ^ 2) m j i := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  exact str_eig hqi (gradeP_claspX hsi m) (claspX_dE hsi m hu hfact) (claspX_dF hsi m hu hfact)
    j i hj (hint_hw m hu hfact j hj)

/-- **`X̄` acts by `ζ̄_j` on the whole string `Δ(F)^i w_j`.** -/
theorem claspXbar_str (j i : ℕ) (hj : j ≤ m) :
    claspXbar hsi m (str (s ^ 2) (si ^ 2) m j i)
      = claspBarEig hsi m j • str (s ^ 2) (si ^ 2) m j i := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  exact str_eig hqi (gradeP_claspXbar hsi m hu hfact) (claspXbar_dE hsi m hu hfact)
    (claspXbar_dF hsi m hu hfact) j i hj (hint_hw m hu hfact j hj)

end Clasp

end QOU.Mass.QuantumSl2.Alg
