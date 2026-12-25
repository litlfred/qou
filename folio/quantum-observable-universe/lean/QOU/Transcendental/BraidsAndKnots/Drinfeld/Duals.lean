import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import QOU.Transcendental.BraidsAndKnots.ZigZag
import QOU.MassTheory.BraidedStrands
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import MathlibExt.RigidTensorDual

/-!
# Duals in `D_ℏ`: the exact pairing `(V, V)` for every associator

Stage S4 of bean `qou-zoyv`. Let `Ψ` be any Drinfeld associator (`DrinfeldAssociator.Associator`)
and `ℏ` transcendental. After relabelling the legs of `(V ⊗ V) ⊗ V` as `Fin 3`, the associator of
`D_ℏ` is `Φ = Ψ(ℏ P₁₂, ℏ P₂₃)` (`αmat_VVV`). With `η = e₀ ⊗ e₁ − e₁ ⊗ e₀` and `ε` the invariant
form, the zigzag composite `(1 ⊗ ε) Φ (η ⊗ 1)` is a scalar `ν` (`zigΨ_scalar`: `Φ` is
`SL₂`-equivariant), and the other zigzag equals it (`zagΨ_eq_zigΨ`: conjugation by `P₁₃`).

**`ν ≠ 0` for every associator** (`νΨ_ne_zero`), by the braid relation alone. If `ν = 0`, then
`(1 ⊗ ε) Φ (η ⊗ 1) = 0`, so `Φ (η ⊗ 1)` lies in the `Sym²`-part of the last two legs and
`α⁻¹ (1 ⊗ β) α` acts on `η ⊗ 1` by `s`, while `β ⊗ 1` acts on it by `−t`. A common eigenvector
of the two braid generators with eigenvalues `−t` and `s` forces `s t (s + t) = 0` by
`σ₁σ₂σ₁ = σ₂σ₁σ₂`, and `s + t ≠ 0` for transcendental `ℏ` (`sV_add_tV_ne_zero`). No norm bound on
`ℏ` and no property of `Ψ` beyond the class laws is used.

So `(η, ν⁻¹ ε)` is an exact pairing and `D_ℏ` is right rigid for every associator and every
transcendental `ℏ`. This replaces the earlier KZ-only small-`ℏ` route
(`ZigZag.zig_ne_zero`, `‖ℏ‖ ≤ 1/12`). Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S4)
-- Ref: [kassel1995] Kassel, *Quantum Groups*, Thm XIII.1.3 (braided category ⇒ braid group action)
-/



noncomputable section

namespace QOU.KZ.Drinfeld

open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal
  QOU.KZ.BlockResidues QOU.KZ.KZPentagon QOU.KZ.GLnKZ QOU.KZ.ZigZag Obj

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-! ### Relabelling the legs of `(V ⊗ V) ⊗ V` -/

/-! ### The associator on `(V ⊗ V) ⊗ V` -/

variable (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

include Ψ hc in
theorem nonResonant_P (i j : Fin 3) : NonResonant (c • P 2 i j) := by
  have h := nonResonant_tB Ψ hc ({i} : Finset (Fin 3)) {j}
  rwa [tB_single] at h

/-- `Φ = Ψ(ℏ P₁₂, ℏ P₂₃)` on `V^{⊗3}`, legs `Fin 3`. -/
def assocΨ : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ :=
  Ψ.ΦN (c • P 2 (0 : Fin 3) 1) (c • P 2 1 2) (nonResonant_P Ψ hc 0 1) (nonResonant_P Ψ hc 1 2)

/-- Its inverse `Ψ(ℏ P₂₃, ℏ P₁₂)`. -/
def assocInvΨ : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ :=
  Ψ.ΦN (c • P 2 (1 : Fin 3) 2) (c • P 2 0 1) (nonResonant_P Ψ hc 1 2) (nonResonant_P Ψ hc 0 1)

theorem assocΨ_mul_assocInvΨ : assocΨ Ψ hc * assocInvΨ Ψ hc = 1 ∧ assocInvΨ Ψ hc * assocΨ Ψ hc = 1 :=
  ⟨(Ψ.ΦN_swap_mul _ _ _ _).2, (Ψ.ΦN_swap_mul _ _ _ _).1⟩

theorem ΦB_fin3 : ΦB Ψ hc ({0} : Finset (Fin 3)) {1} {2} = assocΨ Ψ hc :=
  Ψ.ΦN_congr (by rw [tB_single]) (by rw [tB_single]) _ _ _ _

/-- The associator on `(V ⊗ V) ⊗ V` is `assocΨ`, relabelled. -/
theorem αmat_VVV :
    αmat Ψ hc V V V = reidx (assocLegs V V V) * (reidx e3L.symm * assocΨ Ψ hc * reidx e3L) := by
  have h := reidx_ΦB Ψ hc e3L (blkX V V V) (blkY V V V) (blkZ V V V)
  rw [e3_blkX, e3_blkY, e3_blkZ, ΦB_fin3] at h
  have hΦ : ΦB Ψ hc (blkX V V V) (blkY V V V) (blkZ V V V) =
      reidx e3L.symm * (assocΨ Ψ hc * reidx e3L) := by
    rw [← h, ← Matrix.mul_assoc, reidx_mul, Equiv.self_trans_symm, reidx_refl, Matrix.one_mul]
  rw [αmat, hΦ, Matrix.mul_assoc (reidx e3L.symm)]

theorem αinv_VVV :
    αinv Ψ hc V V V =
      reidx e3L.symm * assocInvΨ Ψ hc * reidx e3L * reidx (assocLegs V V V).symm := by
  set R := reidx e3L.symm * assocInvΨ Ψ hc * reidx e3L * reidx (assocLegs V V V).symm
  have hR : αmat Ψ hc V V V * R = 1 := by
    rw [αmat_VVV]
    simp only [R, Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (reidx e3L) (reidx e3L.symm), reidx_mul, Equiv.symm_trans_self,
      reidx_refl, Matrix.one_mul, ← Matrix.mul_assoc (assocΨ Ψ hc),
      (assocΨ_mul_assocInvΨ Ψ hc).1, Matrix.one_mul,
      ← Matrix.mul_assoc (reidx e3L.symm) (reidx e3L), reidx_mul, Equiv.self_trans_symm,
      reidx_refl, Matrix.one_mul, reidx_mul, Equiv.symm_trans_self, reidx_refl]
  calc αinv Ψ hc V V V = αinv Ψ hc V V V * (αmat Ψ hc V V V * R) := by rw [hR, Matrix.mul_one]
    _ = R := by rw [← Matrix.mul_assoc, αinv_mul_αmat, Matrix.one_mul]

/-! ### The zigzag scalar -/

/-- **The first zigzag is a scalar**: `Φ` commutes with `g^{⊗3}` (class law `commute`). -/
theorem zigΨ_scalar : zig (assocΨ Ψ hc) = zig (assocΨ Ψ hc) 0 0 • 1 := by
  have hcomm : ∀ g : Matrix (Fin 2) (Fin 2) ℂ, Commute (G3 g) (assocΨ Ψ hc) := fun g =>
    Ψ.commute_ΦN _ _ ((commute_permP_G3 _ g).symm.smul_right c)
      ((commute_permP_G3 _ g).symm.smul_right c)
  exact eq_smul_one_of_commute _
    (zig_mul_comm _ _ (by simp) (hcomm _)) (zig_mul_comm _ _ (by simp) (hcomm _))

/-- Conjugation by `P₁₃` exchanges `Ψ(A, B)` and `Ψ(B, A)` (class law `map`). -/
theorem conj13_assocΨ : conj13 (assocΨ Ψ hc) = assocInvΨ Ψ hc := by
  unfold assocΨ assocInvΨ
  rw [Ψ.map_ΦN conj13 continuous_conj13 _ _ _ _
    (by rw [conj13_A]; exact nonResonant_P Ψ hc 1 2)
    (by rw [conj13_B]; exact nonResonant_P Ψ hc 0 1)]
  exact Ψ.ΦN_congr conj13_A conj13_B _ _ _ _

/-- **The second zigzag equals the first.** -/
theorem zagΨ_eq_zigΨ : zag (assocInvΨ Ψ hc) = zig (assocΨ Ψ hc) := by
  rw [← conj13_assocΨ]
  show E1' * (P 2 (0 : Fin 3) 2 * assocΨ Ψ hc * P 2 0 2) * E2' = E1 * assocΨ Ψ hc * E2
  calc E1' * (P 2 (0 : Fin 3) 2 * assocΨ Ψ hc * P 2 0 2) * E2'
      = (E1' * P 2 (0 : Fin 3) 2) * assocΨ Ψ hc * (P 2 0 2 * E2') := by
        simp only [Matrix.mul_assoc]
    _ = _ := by rw [E1'_P, P_E2']; simp [Matrix.neg_mul, Matrix.mul_neg]

/-- The zigzag scalar `ν(Ψ, ℏ) = zig(Φ)₀₀`. -/
def νΨ : ℂ := zig (assocΨ Ψ hc) 0 0

/-! ### The pairing matrices -/

/-! ### The zigzag composites in matrix form -/

theorem zig_eps_eta (r : ℂ) :
    kron (1 : EndL (Leaves V)) (epsL r) * αmat Ψ hc V V V * kron etaL (1 : EndL (Leaves V)) =
      (r * νΨ Ψ hc) • (Uout * Uin) := by
  rw [αmat_VVV]
  calc kron (1 : EndL (Leaves V)) (epsL r) *
        (reidx (assocLegs V V V) * (reidx e3L.symm * assocΨ Ψ hc * reidx e3L)) *
          kron etaL (1 : EndL (Leaves V))
      = (kron (1 : EndL (Leaves V)) (epsL r) * reidx (assocLegs V V V) *
          reidx e3L.symm) * assocΨ Ψ hc * (reidx e3L * kron etaL (1 : EndL (Leaves V))) := by
        simp only [Matrix.mul_assoc]
    _ = (r • (Uout * E1)) * assocΨ Ψ hc * (E2 * Uin) := by rw [zig_left, zig_right]
    _ = r • (Uout * zig (assocΨ Ψ hc) * Uin) := by
        simp only [zig, Matrix.smul_mul, Matrix.mul_assoc]
    _ = (r * νΨ Ψ hc) • (Uout * Uin) := by
        rw [zigΨ_scalar, Matrix.mul_smul, Matrix.smul_mul, smul_smul, Matrix.mul_one]; rfl

theorem zig_mat (hν : νΨ Ψ hc ≠ 0) :
    kron (1 : EndL (Leaves V)) (epsL (νΨ Ψ hc)⁻¹) * αmat Ψ hc V V V *
        kron etaL (1 : EndL (Leaves V)) =
      reidx (rightLegs V).symm * reidx (leftLegs V) := by
  rw [zig_eps_eta, inv_mul_cancel₀ hν, one_smul, Uout_mul_Uin]

theorem zag_mat (hν : νΨ Ψ hc ≠ 0) :
    kron (epsL (νΨ Ψ hc)⁻¹) (1 : EndL (Leaves V)) * αinv Ψ hc V V V *
        kron (1 : EndL (Leaves V)) etaL =
      reidx (leftLegs V).symm * reidx (rightLegs V) := by
  rw [αinv_VVV, ← Uin'_mul_Uout']
  calc kron (epsL (νΨ Ψ hc)⁻¹) (1 : EndL (Leaves V)) *
        (reidx e3L.symm * assocInvΨ Ψ hc * reidx e3L * reidx (assocLegs V V V).symm) *
          kron (1 : EndL (Leaves V)) etaL
      = (kron (epsL (νΨ Ψ hc)⁻¹) (1 : EndL (Leaves V)) * reidx e3L.symm) * assocInvΨ Ψ hc *
          (reidx e3L * reidx (assocLegs V V V).symm * kron (1 : EndL (Leaves V)) etaL) := by
        simp only [Matrix.mul_assoc]
    _ = ((νΨ Ψ hc)⁻¹ • (Uin' * E1')) * assocInvΨ Ψ hc * (E2' * Uout') := by
        rw [zag_left, zag_right]
    _ = (νΨ Ψ hc)⁻¹ • (Uin' * zag (assocInvΨ Ψ hc) * Uout') := by
        simp only [zag, Matrix.smul_mul, Matrix.mul_assoc]
    _ = Uin' * Uout' := by
        rw [zagΨ_eq_zigΨ, zigΨ_scalar, show zig (assocΨ Ψ hc) 0 0 = νΨ Ψ hc from rfl,
          Matrix.mul_smul, Matrix.smul_mul, smul_smul, inv_mul_cancel₀ hν, one_smul,
          Matrix.mul_one]

/-! ### `η` and the flip on `V ⊗ V` -/

theorem βmat_VV_mul_etaL (c : ℂ) : βmat c V V * etaL = (-tV c) • etaL := by
  have hp : Pp * etaL = 0 := by
    rw [show Pp = 1 - Pm by rw [← Pp_add_Pm, add_sub_cancel_right], Matrix.sub_mul,
      Pm_mul_etaL, Matrix.one_mul, sub_self]
  rw [βmat_VV, Matrix.sub_mul, Matrix.smul_mul, Matrix.smul_mul, hp, Pm_mul_etaL, smul_zero,
    zero_sub, neg_smul]

/-! ### `ν ≠ 0` for every associator, from the braid relation -/

section BraidRelation

variable (c) [hcF : Fact (Transcendental ℚ c)]

/-- The braid relation on `(V ⊗ V) ⊗ V` in matrix form: `σ₁ = β ⊗ 1`,
`σ₂ = α⁻¹ (1 ⊗ β) α`, `σ₁σ₂σ₁ = σ₂σ₁σ₂` (`isYB_braiding`, from the hexagons). -/
theorem yb_mat :
    kron (βmat c V V) (1 : EndL (Leaves V)) *
        (αinv Ψ hcF.out V V V * kron (1 : EndL (Leaves V)) (βmat c V V) * αmat Ψ hcF.out V V V) *
        kron (βmat c V V) (1 : EndL (Leaves V)) =
      (αinv Ψ hcF.out V V V * kron (1 : EndL (Leaves V)) (βmat c V V) * αmat Ψ hcF.out V V V) *
        kron (βmat c V V) (1 : EndL (Leaves V)) *
        (αinv Ψ hcF.out V V V * kron (1 : EndL (Leaves V)) (βmat c V V) * αmat Ψ hcF.out V V V) :=
  congrArg Subtype.val (QOU.Mass.BraidedStrands.isYB_braiding (C := DH Ψ c) (Obj.V : DH Ψ c))

/-- **The zigzag scalar is nonzero for every associator `Ψ` and transcendental `ℏ`.** -/
theorem νΨ_ne_zero : νΨ Ψ hcF.out ≠ 0 := by
  intro hν
  set T1 := kron (βmat c V V) (1 : EndL (Leaves V)) with hT1
  set T2 := αinv Ψ hcF.out V V V * kron (1 : EndL (Leaves V)) (βmat c V V) * αmat Ψ hcF.out V V V
    with hT2
  set N := kron etaL (1 : EndL (Leaves V)) with hN
  have h1 : T1 * N = (-tV c) • N := by
    rw [hT1, hN, kron_mul, βmat_VV_mul_etaL, Matrix.one_mul, kron_smul_left]
  -- `(1 ⊗ ε) α N = 0`, so `(1 ⊗ P₋) α N = 0`.
  have hε : kron (1 : EndL (Leaves V)) (epsL 1) * (αmat Ψ hcF.out V V V * N) = 0 := by
    rw [← Matrix.mul_assoc, hN, zig_eps_eta, hν, mul_zero, zero_smul]
  have hβ : kron (1 : EndL (Leaves V)) (βmat c V V) =
      sV c • 1 - (sV c + tV c) • kron (1 : EndL (Leaves V)) Pm := by
    rw [βmat_VV, show Pp = 1 - Pm by rw [← Pp_add_Pm, add_sub_cancel_right], kron_sub_right,
      kron_smul_right, kron_smul_right, kron_sub_right, kron_one]
    module
  have hPm : kron (1 : EndL (Leaves V)) Pm * (αmat Ψ hcF.out V V V * N) = 0 := by
    rw [Pm_eq_etaL_epsL, kron_smul_right, Matrix.smul_mul,
      show kron (1 : EndL (Leaves V)) (etaL * epsL 1) =
        kron (1 : EndL (Leaves V)) etaL * kron (1 : EndL (Leaves V)) (epsL 1) by
          rw [kron_mul, Matrix.one_mul],
      Matrix.mul_assoc, hε, Matrix.mul_zero, smul_zero]
  have h2 : T2 * N = sV c • N := by
    rw [hT2, Matrix.mul_assoc, Matrix.mul_assoc, hβ, Matrix.sub_mul, Matrix.smul_mul,
      Matrix.smul_mul, hPm, smul_zero, sub_zero, Matrix.one_mul, Matrix.mul_smul,
      ← Matrix.mul_assoc, αinv_mul_αmat, Matrix.one_mul]
  have e := congrArg (· * N) (yb_mat Ψ c)
  simp only [← hT1, ← hT2] at e
  simp only [Matrix.mul_assoc, h1, h2, Matrix.mul_smul, smul_smul] at e
  have hs := sV_ne_zero c
  have ht := tV_ne_zero c
  have hst := sV_add_tV_ne_zero c hcF.out
  have e2 := sub_eq_zero.2 e
  rw [← sub_smul] at e2
  have hk := (eq_zero_or_eq_zero_of_smul_eq_zero e2).resolve_right etaL_ne_zero_kron
  apply mul_ne_zero (mul_ne_zero hs ht) hst
  linear_combination hk

end BraidRelation

/-! ### `V` is self-dual in `D_ℏ` -/

section Pairing

variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

/-- **`V` is self-dual in `D_ℏ`** for every associator and transcendental `ℏ`:
`η = e₀ ⊗ e₁ − e₁ ⊗ e₀`, `ε' = ν⁻¹ ε`, `ν ≠ 0` by `νΨ_ne_zero`. -/
instance exactPairingV : ExactPairing (C := DH Ψ c) Obj.V Obj.V where
  coevaluation' := ⟨etaL, equivariant_etaL⟩
  evaluation' := ⟨epsL (νΨ Ψ hc.out)⁻¹, equivariant_epsL _⟩
  coevaluation_evaluation' := hom_ext (by
    show kron (epsL (νΨ Ψ hc.out)⁻¹) (1 : EndL (Leaves V)) *
        αinv Ψ hc.out V V V * kron (1 : EndL (Leaves V)) etaL =
      reidx (leftLegs V).symm * reidx (rightLegs V)
    exact zag_mat Ψ hc.out (νΨ_ne_zero Ψ c))
  evaluation_coevaluation' := hom_ext (by
    show kron (1 : EndL (Leaves V)) (epsL (νΨ Ψ hc.out)⁻¹) *
        αmat Ψ hc.out V V V * kron etaL (1 : EndL (Leaves V)) =
      reidx (rightLegs V).symm * reidx (leftLegs V)
    exact zig_mat Ψ hc.out (νΨ_ne_zero Ψ c))

/-- The dual word: `𝟙ᘁ = 𝟙`, `Vᘁ = V`, `(X ⊗ Y)ᘁ = Yᘁ ⊗ Xᘁ`. -/
def dualObj : Obj → Obj
  | .unit => .unit
  | .V => .V
  | .tensor X Y => .tensor (dualObj Y) (dualObj X)

/-- The exact pairing `(X, Xᘁ)`, built from `(V, V)` by `tensorExactPairing`. -/
def pairing : (X : Obj) → ExactPairing (C := DH Ψ c) X (dualObj X)
  | .unit => (exactPairingUnit : ExactPairing (C := DH Ψ c) (𝟙_ (DH Ψ c)) (𝟙_ (DH Ψ c)))
  | .V => exactPairingV Ψ c
  | .tensor X Y =>
      @MathlibExt.tensorExactPairing (DH Ψ c) _ _ X (dualObj X) Y (dualObj Y)
        (pairing X) (pairing Y)

/-- **`D_ℏ` is right rigid** for every associator `Ψ` and transcendental `ℏ`. -/
instance rightRigid : RightRigidCategory (DH Ψ c) where
  rightDual X := ({ rightDual := (dualObj X : DH Ψ c), exact := pairing Ψ c X } :
    HasRightDual (C := DH Ψ c) X)

end Pairing

end QOU.KZ.Drinfeld

end
