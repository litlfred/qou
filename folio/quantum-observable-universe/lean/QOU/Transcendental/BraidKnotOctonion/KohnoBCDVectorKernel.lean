import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorKzBMW
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorParameterMatch
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorCups
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDFirstStrands
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Relations of the KZ monodromy hold for the `R`-matrix

For small `κ ≠ 0` on the imaginary axis, where `s = e^{πiκ/2}` is real, every polynomial relation
between the KZ monodromy operators of a vector family and their tangle generators also holds for the
`R`-matrix. The proof uses the monodromy on `3(n+2)` strands, where the product of `n + 2` disjoint
tangle generators is not zero, and the kernel theorem `IsVectorFamily.ker`.

Archimedean step: T3 `eventually_ker`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open Filter Topology KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid Equiv
open TensorProduct PairExtension RMatrixBraid HeckeTemperleyLieb.YangBaxterBraidAction

/-- **Relations of the KZ monodromy hold for the `R`-matrix**, at small imaginary `κ ≠ 0`. -/
theorem eventually_ker {N : ℕ} {ε : ℤˣ} {d : ℂˣ → Fin N → ℂˣ} (h : IsVectorFamily ε d)
    {dR : ℝˣ → Fin N → ℝˣ} (hR : IsVectorFamily ε dR)
    (hd : ∀ s i, d (Units.map (algebraMap ℝ ℂ).toMonoidHom s) i =
      Units.map (algebraMap ℝ ℂ).toMonoidHom (dR s i)) (n : ℕ) :
    ∀ᶠ y : ℝ in 𝓝[≠] 0, ∀ x : FreeAlgebra ℂ (Fin (n + 1) ⊕ Fin (n + 1)),
      FreeAlgebra.lift ℂ (Sum.elim (fun j => (kzVec h n (y * Complex.I) (σ j) : Op N n)) fun j =>
        tangle (zPar (y * Complex.I)) (rPar (sgn ℂ ε : ℂ) N (y * Complex.I))
          (kzVec h n (y * Complex.I) (σ j) : Op N n)) x = 0 →
      vecRep (sPar (y * Complex.I) ^ 2 : ℂˣ).1 ((sPar (y * Complex.I) ^ 2)⁻¹ : ℂˣ).1
        (d (sPar (y * Complex.I))) n x = 0 := by
  cases N with
  | zero =>
    have := subsingleton_TPow_zero (K := ℂ) n
    exact .of_forall fun y x _ => LinearMap.ext fun _ => Subsingleton.elim _ _
  | succ N =>
  -- the imaginary axis
  have axis : Tendsto (fun y : ℝ => (y * Complex.I : ℂ)) (𝓝[≠] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Continuous fun y : ℝ => (y * Complex.I : ℂ) := by fun_prop
      have h0 := this.tendsto 0
      rw [Complex.ofReal_zero, zero_mul] at h0
      exact h0.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with y hy
      exact mul_ne_zero (Complex.ofReal_ne_zero.2 hy) Complex.I_ne_zero
  obtain ⟨M, hM⟩ : ∃ M, M = 3 * n + 4 := ⟨_, rfl⟩
  have hnM : n ≤ M := by omega
  have hnM' : n + 1 ≤ M + 1 := by omega
  obtain ⟨F, hF, hFs, hFp⟩ := exists_incl_op N hnM
  have hB₁ := h.isBrauer (opA (N + 1) n)
  have hB := h.isBrauer (opA (N + 1) M)
  have nr := (Cabling.eventually_nonResonant (clusterSum
    (fun x : Fin (M + 2) => (x : ℕ) / (n + 1 + 1)) (brauerRes (permIn (opA (N + 1) M))
      ((sgn ℂ ε : ℂ) • opA (N + 1) M (strand (capCup (cupT (d 1)) (capT (d 1))) M 0))
      (2 : ℂ)⁻¹))).filter_mono (nhdsWithin_le_nhds (s := {0}ᶜ))
  filter_upwards [axis.eventually (eventually_isBMWRep_kzVec h (n := M) (by omega)),
    axis.eventually (eventually_cups_ne_zero h (by omega : 2 * (n + 1) ≤ M)), axis.eventually nr,
    axis.eventually (tendsto_loopPar (ε := (sgn ℂ ε : ℂ)) (nN := (N + 1 : ℕ))
      (by rw [← Units.val_mul, sgn_mul_self, Units.val_one])).2] with y bmw hcups nr hz x hx
  -- the parameters
  set κ : ℂ := y * Complex.I with hκ
  obtain ⟨mz, mr⟩ := par_match ε (N + 1) κ
  have hs : sPar κ = Units.map (algebraMap ℝ ℂ).toMonoidHom
      (Units.mk0 (Real.exp (-(Real.pi * y / 2))) (Real.exp_ne_zero _)) := by
    refine Units.ext ?_
    change Complex.exp (κ * (Real.pi * Complex.I / 2)) = ((Real.exp _ : ℝ) : ℂ)
    rw [Complex.ofReal_exp]
    congr 1
    push_cast
    linear_combination (y * Real.pi / 2 : ℂ) * Complex.I_mul_I
  have hloop := (h.bmw (sPar κ)).loop
  have mr' : (rPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ)⁻¹ = ((rUnit ε (N + 1) (sPar κ))⁻¹ : ℂˣ).1 := by
    rw [mr, Units.val_inv_eq_inv_val]
  have hδ : loopPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ = capT (d (sPar κ)) (cupT (d (sPar κ))) := by
    rw [← mz, ← mr, ← mr'] at hloop
    refine mul_left_cancel₀ hz (Eq.trans ?_ hloop.symm)
    rw [loopPar, mul_add, mul_one, mul_div_cancel₀ _ hz, add_sub_assoc]
  have mt {A B : Type} [Ring A] [Algebra ℂ A] [Ring B] [Algebra ℂ B] (G : A →ₐ[ℂ] B) (z r : ℂ)
      (a : A) : G (tangle z r a) = tangle z r (G a) := by
    simp only [tangle, map_smul, map_sub, map_add, map_mul, map_one]
  -- the monodromy of the first strands
  have hfΩ (a b : Fin (n + 2)) : F (brauerRes (permIn (opA (N + 1) n)) ((sgn ℂ ε : ℂ) •
      opA (N + 1) n (strand (capCup (cupT (d 1)) (capT (d 1))) n 0)) (2 : ℂ)⁻¹ a b) =
      brauerRes (permIn (opA (N + 1) M)) ((sgn ℂ ε : ℂ) •
        opA (N + 1) M (strand (capCup (cupT (d 1)) (capT (d 1))) M 0)) (2 : ℂ)⁻¹
        (a.castLE (Nat.succ_le_succ hnM')) (b.castLE (Nat.succ_le_succ hnM')) := by
    have hε : (sgn ℂ ε : ℂ) * (sgn ℂ ε : ℂ) = 1 := hB.εε
    have hBn := IsBrauer.of_bmw hε (((h.isBMWRep_one M).map (opA (N + 1) M)).castLE hnM')
      (P := (permIn (opA (N + 1) M)).comp (extPerm (Nat.succ_le_succ hnM'))) (fun j => by
        rw [MonoidHom.comp_apply, extPerm_adjSwap hnM']; exact permIn_adjSwap _ _)
    rw [sgn_mul_sgn_mul] at hBn
    exact (map_brauerRes (F : Op (N + 1) n →ₐ[ℂ] Op (N + 1) M)
      (Q := (permIn (opA (N + 1) M)).comp (extPerm (Nat.succ_le_succ hnM'))) hFp
      ((map_smul F _ _).trans (congrArg _ (hFs _ 0 (Nat.zero_le _)))) _ a b).trans
        (brauerRes_extPerm _ hB hBn _ a b)
  obtain ⟨G, hG⟩ := exists_algHom_first (k := n + 1) (L := M + 1) (m := 2)
    (by simp only [QOU.HeckeTemperleyLieb.CableBraid.len]; omega) hnM'
    (hB₁.brauerRes_fourT (2 : ℂ)⁻¹) (hB₁.brauerRes_equivariant _)
    (hB.brauerRes_fourT (2 : ℂ)⁻¹) (hB.brauerRes_equivariant _) F hfΩ
    (fun j => (hFp _).trans (congrArg _ (extPerm_adjSwap hnM' j))) κ nr
  have hG' (j : Fin (n + 1)) : G (kzVec h n κ (σ j) : Op (N + 1) n) =
      (kzVec h M κ (σ (j.castLE hnM')) : Op (N + 1) M) := hG j
  refine hR.transfer Complex.basisOneI h _ hs (fun i => by rw [hs]; exact hd _ i) hnM' (by omega)
    (Θ := fun j => (kzVec h M κ (σ j) : Op (N + 1) M)) (E := fun j => tangle (zPar κ)
      (rPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ) (kzVec h M κ (σ j) : Op (N + 1) M))
    (by rw [← mz, ← mr', ← mr, ← hδ]; exact bmw)
    (fun c hc => (eq_zero_or_eq_zero_of_smul_eq_zero hc).resolve_right hcups) G hG' (fun j => ?_) hx
  exact (mt G _ _ _).trans (congrArg _ (hG' j))

end QOU.KohnoBCD.BMWTensor
