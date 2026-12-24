import QOU.Transcendental.BraidKnotOctonion.KohnoBCDKzBMW
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorMonodromy

/-!
# The KZ monodromy of `so(N)` and `sp(N)` satisfies the BMW relations

For `κ ≠ 0` near `0`, on `n + 2 ≥ 3` strands (`eventually_isBMWRep`).

Archimedean step: T3 `eventually_isBMWRep_kzVec`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open Filter Topology KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid Equiv
open TensorProduct PairExtension RMatrixBraid HeckeTemperleyLieb.YangBaxterBraidAction

/-- **The KZ monodromy of a vector family satisfies the BMW relations near zero coupling.** -/
theorem eventually_isBMWRep_kzVec {N : ℕ} {ε : ℤˣ} {d : ℂˣ → Fin (N + 1) → ℂˣ}
    (h : IsVectorFamily ε d) {n : ℕ} (hn : 1 ≤ n) :
    ∀ᶠ κ in 𝓝[≠] (0 : ℂ),
      IsBMWRep (n + 1) (zPar κ) (rPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ)
        (rPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ)⁻¹ (loopPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ)
        (fun j => (kzVec h n κ (σ j) : Op (N + 1) n)) fun j =>
          tangle (zPar κ) (rPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ)
            (kzVec h n κ (σ j) : Op (N + 1) n) := by
  obtain ⟨l, hl⟩ : ∃ l, l = 3 * n + 4 := ⟨_, rfl⟩
  have hnl : n ≤ l := by omega
  obtain ⟨G, hG, hGs, hGp⟩ := exists_incl_op N hnl
  have hε : (sgn ℂ ε : ℂ) * (sgn ℂ ε : ℂ) = 1 := by
    rw [← Units.val_mul, sgn_mul_self, Units.val_one]
  have hNN := sgn_mul_sgn_mul (K := ℂ) ε ((N + 1 : ℕ) : ℂ)
  obtain ⟨φ, hφ⟩ := exists_strandHom (K := ℂ) (V := Fin (N + 1) → ℂ) l 0
  have hadm : Admissible (opA (N + 1) l (strand (TensorProduct.comm ℂ _ _).toLinearMap l 0))
      ((sgn ℂ ε : ℂ) • opA (N + 1) l (strand (capCup (cupT (d 1)) (capT (d 1))) l 0))
      (sgn ℂ ε : ℂ) ((N + 1 : ℕ) : ℂ) := by
    have a := h.adm.map ((opA (N + 1) l).comp φ).toRingHom
    have e1 (c) : ((opA (N + 1) l).comp φ).toRingHom c = opA (N + 1) l (strand c l 0) :=
      congrArg (opA (N + 1) l) (hφ c)
    have e2 (a : ℂ) (c) : ((opA (N + 1) l).comp φ).toRingHom (a • c) =
        a • opA (N + 1) l (strand c l 0) :=
      (map_smul ((opA (N + 1) l).comp φ) a c).trans (congrArg (a • ·) (e1 c))
    rwa [e1, e2] at a
  have h₁ := h.isBrauer (opA (N + 1) n)
  have hE : (opA (N + 1) l (strand (capCup (cupT (d 1)) (capT (d 1))) l 0)) ≠ 0 := by
    intro h0
    have h1 := (map_eq_zero_iff (opE (N + 1) (l + 2)) (opE (N + 1) (l + 2)).injective).1 h0
    exact cups_capCup_ne_zero (n := l) (k := 0) (d 1) (Nat.zero_le _)
      ((eN_strand _ (Nat.zero_le l)).trans h1)
  have key := eventually_isBMWRep (l := l) (n := n)
    (by simp only [QOU.HeckeTemperleyLieb.CableBraid.len]; omega) hn hnl hε
    (mul_ne_zero (Units.ne_zero (sgn ℂ ε)) (Nat.cast_ne_zero.2 (Nat.succ_ne_zero N)))
    ((h.isBMWRep_one l).map (opA (N + 1) l)) (permIn_adjSwap _) hE (hNN.symm ▸ hadm) G hG
    (hNN.symm ▸ h₁) hGp ((map_smul G _ _).trans (congrArg _ (hGs _ 0 (Nat.zero_le _))))
  refine key.mono fun κ hκ => ?_
  have a := hκ (fun j => (kzVec h n κ (σ j) : Op (N + 1) n)) fun j => rfl
  rwa [hNN] at a

end QOU.KohnoBCD.BMWTensor
