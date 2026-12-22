import BraidKnotOctonion.QuantumSl2ClaspValueEnd

/-!
# The belt on `V ⊗ V`, over a commutative ring

Stage G5b of the ring-first redo of van der Veen's Lemma 1. A belt coloured `V = V_{m+1}` around
the two parallel strands of a Whitehead-chain component is the partial quantum trace, over the
belt strand, of the monodromy `c_{V,W} c_{W,V}` with `W = V ⊗ V`; through the hexagon legs this
is `beltM = leg₂₃ Ř · leg₁₂ Ř · leg₁₂ Ř · leg₂₃ Ř` on `(V ⊗ V) ⊗ V`.

* `trRW`: the right partial quantum trace over a last factor `V`, for any module `W`; it
  preserves `F, K`-intertwiners (`trRW_hom`) and has the coordinate form `trRW_apply`.
* `cross1_hwV`: by the hexagon `(Δ ⊗ 1) R = R₁₃ R₂₃` (`hexagon_13_23`), `c_{W,V}` acts on
  `w_j ⊗ v_p` through the Cartan part alone, because `Δ(E) w_j = 0`.
* `ctr_cross2`: contracted at the belt index `p`, `c_{V,W}` keeps only the `n = 0` terms.
* `beltT_hwV`, `beltT_str`: the belt acts on the string through `w_j` by
  `β_j = Σ_p q^{(2n+1) wt p}`, `n = m − j`.
* `beltEig_value`: `[2n+1] β_j = [(2n+1)(m+1)]`, van der Veen's `B(n) = [N(2n+1)]/[2n+1]`
  with no division.

Hypotheses: `s · si = 1`, `s² − si²` and `[2m]!` units.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1 and its proof
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XIV
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 200000

variable {R : Type*} [CommRing R]

section TrW

variable {s si : R} (hsi : s * si = 1) (m : ℕ)
variable {W : Type*} [AddCommGroup W] [Module R W]

/-- The right partial quantum trace over a last factor `V`: `(1 ⊗ cap)(Z ⊗ 1)(1 ⊗ cup)`. -/
noncomputable def trRW (Z : W ⊗[R] V R m →ₗ[R] W ⊗[R] V R m) : W →ₗ[R] W :=
  (TensorProduct.rid R W).toLinearMap
    ∘ₗ TensorProduct.map LinearMap.id (capL hsi m)
    ∘ₗ (TensorProduct.assoc R W (V R m) (V R m)).toLinearMap
    ∘ₗ TensorProduct.map Z LinearMap.id
    ∘ₗ (TensorProduct.assoc R W (V R m) (V R m)).symm.toLinearMap
    ∘ₗ TensorProduct.map LinearMap.id (cupL hsi m)
    ∘ₗ (TensorProduct.rid R W).symm.toLinearMap

theorem trRW_hom (hm : IsUnit (qfactOf (s ^ 2) (si ^ 2) m)) (A : FK (R := R) W)
    {Z : W ⊗[R] V R m →ₗ[R] W ⊗[R] V R m}
    (hZ : FK.Hom (A.tensor (fkV s si m)) (A.tensor (fkV s si m)) Z) :
    FK.Hom A A (trRW hsi m Z) := by
  have hW := FK.Hom.id A
  have hV := FK.Hom.id (fkV s si m)
  unfold trRW
  refine (FK.Hom.rid _).comp ?_
  refine (FK.Hom.tensorMap hW (capL_hom hsi m hm)).comp ?_
  refine (FK.Hom.assoc _ _ _).comp ?_
  refine (FK.Hom.tensorMap hZ hV).comp ?_
  refine (FK.Hom.symm (FK.Hom.assoc _ _ _)).comp ?_
  refine (FK.Hom.tensorMap hW (cupL_hom hsi m)).comp ?_
  exact FK.Hom.symm (FK.Hom.rid _)

/-- Contraction of the last factor against the coordinate `p`. -/
noncomputable def ctr (p : Fin (m + 1)) : W ⊗[R] V R m →ₗ[R] W :=
  (TensorProduct.rid R W).toLinearMap ∘ₗ TensorProduct.map LinearMap.id (LinearMap.proj p)

theorem ctr_tmul (p : Fin (m + 1)) (w : W) (x : V R m) : ctr m p (w ⊗ₜ x) = x p • w := by
  simp [ctr]

theorem capL_tmul_vb (x : V R m) (k : Fin (m + 1)) :
    capL hsi m (x ⊗ₜ vb m k) = x k.rev * capB hsi m k.rev := by
  conv_lhs => rw [show x = ∑ i, x i • vb m i from by
    ext c; simp [vb_apply, Finset.sum_apply, Pi.smul_apply]]
  rw [TensorProduct.sum_tmul, map_sum]
  simp only [← TensorProduct.smul_tmul', LinearMap.map_smul, capL_vb, smul_eq_mul]
  rw [Finset.sum_eq_single k.rev]
  · rw [if_pos (by simp)]
  · intro b _ hb; rw [if_neg (fun h => hb (by rw [h, Fin.rev_rev])), mul_zero]
  · intro h; exact absurd (Finset.mem_univ _) h

theorem capTail (p : Fin (m + 1)) (t : W ⊗[R] V R m) :
    (TensorProduct.rid R W) ((TensorProduct.map LinearMap.id (capL hsi m))
      ((TensorProduct.assoc R W (V R m) (V R m)) (t ⊗ₜ vb m p.rev))) = capB hsi m p • ctr m p t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul w x =>
    rw [TensorProduct.assoc_tmul, TensorProduct.map_tmul, LinearMap.id_apply, TensorProduct.rid_tmul,
      capL_tmul_vb, Fin.rev_rev, ctr_tmul, smul_smul, mul_comm]
  | add u v hu hv => simp only [TensorProduct.add_tmul, map_add, smul_add, hu, hv]

/-- **The partial trace in coordinates**: `tr_R Z y = Σ_p a_p b_p · ctr_p (Z (y ⊗ v_p))`. -/
theorem trRW_apply (Z : W ⊗[R] V R m →ₗ[R] W ⊗[R] V R m) (y : W) :
    trRW hsi m Z y = ∑ p : Fin (m + 1), (cupA hsi m p * capB hsi m p) • ctr m p (Z (y ⊗ₜ vb m p)) := by
  have h1 : (TensorProduct.rid R W).symm y = y ⊗ₜ (1 : R) := rfl
  simp only [trRW, LinearMap.comp_apply, LinearEquiv.coe_coe, h1, TensorProduct.map_tmul,
    LinearMap.id_apply, cupL, LinearMap.toSpanSingleton_apply, one_smul, cupV_fin,
    TensorProduct.tmul_sum, map_sum, TensorProduct.tmul_smul, LinearMap.map_smul,
    TensorProduct.assoc_symm_tmul]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [capTail, smul_smul]

end TrW

section Crossings

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "R₀" => rMat s si hsi m m
local notation "Θ" => cartanTheta s si hsi m m

theorem T3_apply_tmul (a b c : Module.End R (V R m)) (w : V R m ⊗[R] V R m) (z : V R m) :
    T3 m a b c (w ⊗ₜ z) = emb m m (a ⊗ₜ b) w ⊗ₜ c z := rfl

/-- `Δ(E) ⊗ F` on `W ⊗ V`. -/
theorem dEF_apply (w : V R m ⊗[R] V R m) (z : V R m) :
    (T3 m (irrepE (s ^ 2) (si ^ 2) m) (irrepKp (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m)
      + T3 m 1 (irrepE (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m)) (w ⊗ₜ z)
      = dE (s ^ 2) (si ^ 2) m w ⊗ₜ irrepF (s ^ 2) (si ^ 2) m z := by
  rw [LinearMap.add_apply, T3_apply_tmul, T3_apply_tmul, ← TensorProduct.add_tmul, dE,
    emb_add, LinearMap.add_apply]

include hsi in
theorem psum_hwV (j : ℕ) (hj : j ≤ m) (z : V R m) :
    (∑ n ∈ Finset.range (2 * m + 1), rcoefOf s si n
      • (T3 m (irrepE (s ^ 2) (si ^ 2) m) (irrepKp (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m)
        + T3 m 1 (irrepE (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m)) ^ n)
      (hwV (s ^ 2) (si ^ 2) m j ⊗ₜ z) = hwV (s ^ 2) (si ^ 2) m j ⊗ₜ z := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  rw [LinearMap.coeFn_sum, Finset.sum_apply, Finset.sum_range_succ', Finset.sum_eq_zero,
    zero_add, rcoefOf_zero, one_smul, pow_zero, Module.End.one_apply]
  intro n _
  rw [LinearMap.smul_apply, pow_succ, Module.End.mul_apply, dEF_apply, dE_hwV _ _ m hqi j hj,
    TensorProduct.zero_tmul, LinearMap.map_zero, smul_zero]

/-- The two Cartan legs on `v_c ⊗ v_r ⊗ v_p`. -/
theorem theta1323_vbN (c r : ℕ) (hc : c ≤ m) (hr : r ≤ m) (p : Fin (m + 1)) :
    (leg13 m Θ * leg23 m Θ) ((vbN m c ⊗ₜ vbN m r) ⊗ₜ vb m p)
      = zpowOf s si hsi ((wt m c + wt m r) * wt m p) • ((vbN m c ⊗ₜ vbN m r) ⊗ₜ vb m p) := by
  rw [vbN_of_le m hc, vbN_of_le m hr, Module.End.mul_apply, leg23_theta_tb, LinearMap.map_smul,
    leg13_theta_tb, smul_smul, ← zpowOf_add, add_mul]
  simp only
  congr 2
  ring

/-- **The first crossing on `w_j ⊗ v_p`**: by the hexagon, `Ř_{W,V}` acts on `w_j ⊗ v_p` through
`Θ` alone, since `Δ(E) w_j = 0`. -/
theorem cross1_hwV (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) (j : ℕ) (hj : j ≤ m)
    (p : Fin (m + 1)) :
    (leg12 m Ř * leg23 m Ř) (hwV (s ^ 2) (si ^ 2) m j ⊗ₜ vb m p)
      = zpowOf s si hsi ((2 * (m : ℤ) - 2 * j) * wt m p)
        • ∑ c ∈ Finset.range (j + 1), hwB (s ^ 2) (si ^ 2) m j c
          • ((vb m p ⊗ₜ vbN m c) ⊗ₜ vbN m (j - c)) := by
  have e1 : leg12 m Ř = (swap12 (R := R) m).toLinearMap * leg12 m R₀ := by
    rw [rCheck, map_mul, leg12_flip]
  have e2 : leg23 m Ř = (swap23 (R := R) m).toLinearMap * leg23 m R₀ := by
    rw [rCheck, map_mul, leg23_flip]
  have hM : leg12 m Ř * leg23 m Ř = (swap12 (R := R) m).toLinearMap
      * (swap23 (R := R) m).toLinearMap * (leg13 m Θ * leg23 m Θ
        * ∑ n ∈ Finset.range (2 * m + 1), rcoefOf s si n
          • (T3 m (irrepE (s ^ 2) (si ^ 2) m) (irrepKp (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m)
            + T3 m 1 (irrepE (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m)) ^ n) := by
    rw [← hexagon_13_23 hsi m hfact, e1, e2, mul_assoc, ← mul_assoc (leg12 m R₀),
      ← swap23_leg13]
    simp only [mul_assoc]
  rw [hM]
  simp only [Module.End.mul_apply]
  rw [psum_hwV hsi m j hj, hwV, gv, TensorProduct.sum_tmul, map_sum, map_sum, map_sum, map_sum,
    Finset.smul_sum]
  refine Finset.sum_congr rfl fun c hc => ?_
  have hc' := Finset.mem_range.mp hc
  rw [← TensorProduct.smul_tmul', LinearMap.map_smul, LinearMap.map_smul,
    ← Module.End.mul_apply (leg13 m Θ), theta1323_vbN hsi m c (j - c) (by omega) (by omega),
    LinearMap.map_smul, LinearMap.map_smul, LinearEquiv.coe_coe, LinearEquiv.coe_coe,
    LinearEquiv.map_smul, LinearEquiv.map_smul, swap23_tmul, swap12_tmul, smul_smul, smul_smul,
    mul_comm]
  congr 2
  congr 1; unfold wt; push_cast [Nat.cast_sub (by omega : c ≤ j)]; ring

/-- Every vector of `V ⊗ V` is the sum of its coordinates. -/
theorem sum_crd (t : V R m ⊗[R] V R m) :
    t = ∑ a : Fin (m + 1), ∑ b : Fin (m + 1), crd m t a b • (vb m a ⊗ₜ vb m b) := by
  conv_lhs => rw [← (tbasis m m).sum_repr t]
  rw [Fintype.sum_prod_type]
  simp only [crd_fin, tbasis_apply]

theorem vec_sum (x : V R m) : x = ∑ u : Fin (m + 1), x u • vb m u := by
  ext c; simp [vb_apply, Finset.sum_apply, Pi.smul_apply]

theorem ctr_V (p : Fin (m + 1)) (t : V R m ⊗[R] V R m) :
    ctr m p t = ∑ u : Fin (m + 1), crd m t u p • vb m u := by
  induction t using TensorProduct.induction_on with
  | zero => simp [crd]
  | tmul x y =>
    rw [ctr_tmul]
    conv_lhs => rw [vec_sum m x]
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [crd_tmul, dif_pos ⟨Nat.lt_succ_iff.mp u.isLt, Nat.lt_succ_iff.mp p.isLt⟩, smul_smul, mul_comm]
  | add u v hu hv =>
    rw [map_add, hu, hv, ← Finset.sum_add_distrib]
    simp only [crd_add, add_smul]

theorem ctr_assoc (p : Fin (m + 1)) (x : V R m) (t : V R m ⊗[R] V R m) :
    ctr m p ((assocV m).symm (x ⊗ₜ t)) = x ⊗ₜ ctr m p t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul y z => simp [ctr_tmul, TensorProduct.tmul_smul]
  | add u v hu hv =>
    rw [TensorProduct.tmul_add, LinearEquiv.map_add, LinearMap.map_add, hu, hv, LinearMap.map_add,
      TensorProduct.tmul_add]

theorem vb_eq_vbN (a : Fin (m + 1)) : (vb m a : V R m) = vbN m a :=
  (vbN_of_le m (Nat.lt_succ_iff.mp a.isLt)).symm

/-- **The second crossing, contracted at `p`**: only the `n = 0` terms of both `Ř`s survive. -/
theorem ctr_cross2 (p : Fin (m + 1)) (c r : ℕ) (hc : c ≤ m) (hr : r ≤ m) :
    ctr m p ((leg23 m Ř * leg12 m Ř) ((vb m p ⊗ₜ vbN m c) ⊗ₜ vbN m r))
      = zpowOf s si hsi (wt m p * wt m c + wt m p * wt m r) • (vbN m c ⊗ₜ vbN m r) := by
  have hp := Nat.lt_succ_iff.mp p.isLt
  rw [Module.End.mul_apply, leg12_apply, sum_crd m (Ř (vb m p ⊗ₜ vbN m c))]
  simp only [TensorProduct.sum_tmul, map_sum, ← TensorProduct.smul_tmul', LinearMap.map_smul,
    leg23_apply, ctr_assoc, ctr_V, TensorProduct.tmul_sum, TensorProduct.tmul_smul]
  rw [Fintype.sum_eq_single (⟨c, by omega⟩ : Fin (m + 1))]
  · rw [Fintype.sum_eq_single p]
    · rw [Fintype.sum_eq_single (⟨r, by omega⟩ : Fin (m + 1))]
      · simp only [vb_eq_vbN]
        rw [crd_rCheck_gen hsi m _ _ _ _ hp hc hp, crd_rCheck_gen hsi m _ _ _ _ hp hr hp,
          if_pos ⟨le_rfl, by simp⟩, if_pos ⟨le_rfl, by simp⟩, smul_smul, Nat.sub_self]
        simp only [rcoefOf_zero, Finset.range_zero, Finset.prod_empty, mul_one]
        rw [← zpowOf_add]
      · intro u hu
        simp only [vb_eq_vbN]
        rw [crd_rCheck_gen hsi m _ _ _ _ hp (Nat.lt_succ_iff.mp u.isLt) hp, if_neg, zero_smul]
        intro h; apply hu; ext; simp at h ⊢; omega
    · intro b hb
      simp only [vb_eq_vbN]
      rcases Nat.lt_or_gt_of_ne (fun h : (b : ℕ) = p => hb (Fin.ext h)) with h | h
      · rw [Finset.sum_eq_zero fun u _ => by
          rw [crd_rCheck_gen hsi m _ _ _ _ (Nat.lt_succ_iff.mp b.isLt)
            (Nat.lt_succ_iff.mp u.isLt) hp, if_neg (by omega), zero_smul],
          smul_zero]
      · rw [crd_rCheck_gen hsi m _ _ _ _ hp (by omega) (Nat.lt_succ_iff.mp b.isLt), if_neg (by omega),
          zero_smul]
  · intro a ha
    refine Finset.sum_eq_zero fun b _ => ?_
    simp only [vb_eq_vbN]
    have hb' := Nat.lt_succ_iff.mp b.isLt
    rcases lt_trichotomy (b : ℕ) p with h | h | h
    · rw [Finset.sum_eq_zero fun u _ => by
          rw [crd_rCheck_gen hsi m _ _ _ _ hb' (Nat.lt_succ_iff.mp u.isLt) hp, if_neg (by omega),
            zero_smul],
        smul_zero]
    · rw [crd_rCheck_gen hsi m _ _ _ _ hp (Nat.lt_succ_iff.mp a.isLt) hb',
        if_neg (fun h' => ha (Fin.ext (by simp only; omega))), zero_smul]
    · rw [crd_rCheck_gen hsi m _ _ _ _ hp (Nat.lt_succ_iff.mp a.isLt) hb', if_neg (by omega),
        zero_smul]

end Crossings


section Belt

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- The monodromy of a belt strand `V` around the pair `V ⊗ V`: `c_{V,W} c_{W,V}` on `W ⊗ V`,
`W = V ⊗ V`, through the hexagon legs. -/
noncomputable def beltM : Module.End R (V3 R m) := leg23 m Ř * leg12 m Ř * (leg12 m Ř * leg23 m Ř)

/-- **The belt on `V ⊗ V`**: the partial quantum trace of `beltM` over the belt strand, with the
sign `(−1)^m` of the cup and cap removed. -/
noncomputable def beltT : Module.End R (V R m ⊗[R] V R m) := (-1 : R) ^ m • trRW hsi m (beltM hsi m)

/-- The belt scalar on the string through `w_j`: `Σ_p q^{(2n+1) wt p}`, `n = m − j`. -/
noncomputable def beltEig (j : ℕ) : R :=
  ∑ p : Fin (m + 1), zpowOf s si hsi (2 * (2 * ((m : ℤ) - j) + 1) * wt m p)

theorem leg12_eq (f : Module.End R (V R m ⊗[R] V R m)) :
    (leg12 m f : V3 R m →ₗ[R] V3 R m) = TensorProduct.map f LinearMap.id :=
  ext3 m fun _ _ _ => rfl

theorem leg23_eq (f : Module.End R (V R m ⊗[R] V R m)) :
    (leg23 m f : V3 R m →ₗ[R] V3 R m) = (assocV m).symm.toLinearMap
      ∘ₗ TensorProduct.map LinearMap.id f ∘ₗ (assocV m).toLinearMap :=
  ext3 m fun _ _ _ => rfl

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

theorem beltM_hom : FK.Hom ((fkVV s si m).tensor (fkV s si m)) ((fkVV s si m).tensor (fkV s si m))
    (beltM hsi m) := by
  have hR := (isUnit_twist_hom hsi m hu hfact).1
  have hV := FK.Hom.id (fkV s si m)
  have h12 : FK.Hom ((fkVV s si m).tensor (fkV s si m)) ((fkVV s si m).tensor (fkV s si m))
      (leg12 m Ř) := by
    rw [leg12_eq]; exact FK.Hom.tensorMap hR hV
  have h23 : FK.Hom ((fkVV s si m).tensor (fkV s si m)) ((fkVV s si m).tensor (fkV s si m))
      (leg23 m Ř) := by
    rw [leg23_eq]
    exact (FK.Hom.symm (FK.Hom.assoc _ _ _)).comp
      ((FK.Hom.tensorMap hV hR).comp (FK.Hom.assoc _ _ _))
  unfold beltM
  simp only [Module.End.mul_eq_comp]
  exact (h23.comp h12).comp (h12.comp h23)

theorem beltT_dF : beltT hsi m * dF (s ^ 2) (si ^ 2) m = dF (s ^ 2) (si ^ 2) m * beltT hsi m := by
  have h := (trRW_hom hsi m (hm_of_hfact m hu hfact) (fkVV s si m) (beltM_hom hsi m hu hfact)).1
  rw [fkVV_F] at h
  unfold beltT
  rw [smul_mul_assoc, mul_smul_comm, Module.End.mul_eq_comp, Module.End.mul_eq_comp, h]

/-- **The belt scales the highest-weight vector**: `B w_j = β_j w_j`. -/
theorem beltT_hwV (j : ℕ) (hj : j ≤ m) :
    beltT hsi m (hwV (s ^ 2) (si ^ 2) m j) = beltEig hsi m j • hwV (s ^ 2) (si ^ 2) m j := by
  unfold beltT beltEig
  rw [LinearMap.smul_apply, trRW_apply, Finset.smul_sum, Finset.sum_smul]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [beltM, Module.End.mul_apply, cross1_hwV hsi m hfact j hj, LinearMap.map_smul,
    LinearMap.map_smul, map_sum, map_sum, cupA_mul_capB hsi m hu hfact]
  rw [Finset.sum_congr rfl (fun c hc => by
    rw [LinearMap.map_smul, LinearMap.map_smul,
      ctr_cross2 hsi m p c (j - c) (by have := Finset.mem_range.mp hc; omega) (by omega)])]
  rw [hwV, gv, Finset.smul_sum, Finset.smul_sum, Finset.smul_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun c hc => ?_
  have hc' := Finset.mem_range.mp hc
  simp only [smul_smul]
  congr 1
  have hz : zpowOf s si hsi (2 * wt m p) * zpowOf s si hsi ((2 * (m : ℤ) - 2 * j) * wt m p)
      * zpowOf s si hsi (wt m p * wt m c + wt m p * wt m (j - c))
      = zpowOf s si hsi (2 * (2 * ((m : ℤ) - j) + 1) * wt m p) := by
    rw [← zpowOf_add, ← zpowOf_add]; congr 1
    unfold wt; push_cast [Nat.cast_sub (by omega : c ≤ j)]; ring
  have hs : ((-1 : R) ^ m) * (-1) ^ m = 1 := by
    rw [← pow_add, ← two_mul, pow_mul, neg_one_sq, one_pow]
  linear_combination (hwB (s ^ 2) (si ^ 2) m j c * zpowOf s si hsi (2 * wt m p)
      * zpowOf s si hsi ((2 * (m : ℤ) - 2 * j) * wt m p)
      * zpowOf s si hsi (wt m p * wt m c + wt m p * wt m (j - c))) * hs
    + hwB (s ^ 2) (si ^ 2) m j c * hz

/-- **The belt acts by `β_j` on the whole string** `Δ(F)^i w_j`. -/
theorem beltT_str (j i : ℕ) (hj : j ≤ m) :
    beltT hsi m (str (s ^ 2) (si ^ 2) m j i) = beltEig hsi m j • str (s ^ 2) (si ^ 2) m j i :=
  str_eig_of_comm _ _ m _ (beltT_dF hsi m hu hfact) (beltEig hsi m) j i (beltT_hwV hsi m hu hfact j hj)

end Belt


section BeltValue

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

/-- The telescoping identity `(x − x⁻¹) Σ_{i ≤ m} x^{m−2i} = x^{m+1} − x^{−(m+1)}` at `x = s^{2a}`. -/
theorem belt_telescope_gen (a : ℤ) :
    (zpowOf s si hsi (2 * a) - zpowOf s si hsi (-(2 * a)))
        * ∑ i : Fin (m + 1), zpowOf s si hsi (2 * a * wt m i)
      = zpowOf s si hsi (2 * (a * ((m : ℤ) + 1))) - zpowOf s si hsi (-(2 * (a * ((m : ℤ) + 1)))) := by
  set f : ℕ → R := fun i => zpowOf s si hsi (2 * (a * ((m : ℤ) - 2 * i + 1)))
  have key : ∀ i ∈ Finset.range (m + 1),
      (zpowOf s si hsi (2 * a) - zpowOf s si hsi (-(2 * a)))
        * zpowOf s si hsi (2 * a * wt m i) = f i - f (i + 1) := by
    intro i _
    simp only [f, sub_mul, ← zpowOf_add]
    congr 2 <;> (unfold wt; push_cast; ring)
  rw [Fin.sum_univ_eq_sum_range (fun i => zpowOf s si hsi (2 * a * wt m i)),
    Finset.mul_sum, Finset.sum_congr rfl key, Finset.sum_range_sub']
  simp only [f]
  congr 2
  push_cast
  ring

/-- **The belt value on `V ⊗ V`**: `[2n+1] β_j = [(2n+1)(m+1)]`, `n = m − j`, with no division. -/
theorem beltEig_value (hu : IsUnit (s ^ 2 - si ^ 2)) (j : ℕ) (hj : j ≤ m) :
    qintOf (s ^ 2) (si ^ 2) (2 * (m - j) + 1) * beltEig hsi m j
      = qintOf (s ^ 2) (si ^ 2) ((2 * (m - j) + 1) * (m + 1)) := by
  refine (hu.mul_left_inj).mp ?_
  rw [qintOf_mul_sub, mul_right_comm, qintOf_mul_sub, sq_pow_zpowOf hsi, sqi_pow_zpowOf hsi,
    sq_pow_zpowOf hsi, sqi_pow_zpowOf hsi, beltEig]
  have h := belt_telescope_gen hsi m (2 * ((m : ℤ) - j) + 1)
  push_cast [Nat.cast_sub hj] at h ⊢
  convert h using 3

end BeltValue

end QOU.Mass.QuantumSl2.Alg
