import QOU.BraidsAndKnots.ZigZagAlgebra
import QOU.Transcendental.BraidsAndKnots.SmallHbar
import QOU.Transcendental.BraidsAndKnots.KZFunctorial
import QOU.Transcendental.BraidsAndKnots.KZFunctorial.MapΦ
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral.HexagonRearranged
import QOU.Transcendental.BraidsAndKnots.GLnKZ

/-!
# The zigzag scalar of `D_ℏ` on `V = ℂ²` is nonzero for `|ℏ| ≤ 1/12`

Stage S4 of bean `qou-zoyv` (duals of the Drinfeld category), small-`ℏ` route.

Let `ε : V ⊗ V → ℂ` be the `SL₂`-invariant form `ε(e₀ ⊗ e₁) = 1 = −ε(e₁ ⊗ e₀)`, and
`η : ℂ → V ⊗ V` the invariant vector `e₀ ⊗ e₁ − e₁ ⊗ e₀`. In `D_ℏ` the associator on `V^{⊗3}` is
`Φ = Φ_KZ(ℏ P₁₂, ℏ P₂₃)`, so the two zigzags are

* `zig(Φ) = (1 ⊗ ε) ∘ Φ ∘ (η ⊗ 1)` (matrices `E1 · Φ · E2`), and
* `zag(Φ⁻¹) = (ε ⊗ 1) ∘ Φ⁻¹ ∘ (1 ⊗ η)` (matrices `E1' · Φ(B, A) · E2'`).

Proved here, for `|ℏ| ≤ 1/12`:

* `zig_scalar`: `zig(Φ) = ν · 1`. `Φ` commutes with `g^{⊗3}`, and `ε`, `η` are `SL₂`-invariant,
  so `zig(Φ)` commutes with the two unipotent generators of `SL₂`.
* `zag_eq_zig`: the second zigzag equals the first. Conjugation by the flip `P₁₃` exchanges
  `Φ(A, B)` and `Φ(B, A)` (`KZFunctorial.map_Φ`), and turns `E1, E2` into `−E1', −E2'`.
* `zig_ne_zero`: `ν ≠ 0`. `zig(1) = −1` and `‖zig(Φ) − zig(1)‖ ≤ 2 ‖Φ − 1‖ < 1`
  (`SmallHbar.norm_Φ_sub_one_lt_half`).

Hence `(η, ν⁻¹ ε)` satisfies both zigzag identities. The radius `1/12` is explicit; for
comparison (not used in any proof) the framework pin `q₀ ≈ 1.10998` corresponds to
`|ℏ₀| = log q₀ / π ≈ 0.0332 < 1/12`. Non-resonance of the residues is automatic for
`|ℏ| < 1/2` (`nonResonant_of_norm_lt`), so no arithmetic condition on `ℏ` is needed. Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S4)

The matrices `ε`, `E1`, `E2`, `E1'`, `E2'`, the zigzags, `SL₂`-invariance (`zig_mul_comm`), the
flip conjugation `conj13` and its values are algebraic and live in
`QOU/BraidsAndKnots/ZigZagAlgebra.lean` (bean `qou-tnz5`).

Archimedean step: T2 zig_ne_zero (the zigzag scalar of `Φ_KZ` is nonzero, from the norm bound
`‖Φ_KZ − 1‖ < 1/2` for `|ℏ| ≤ 1/12`; the KZ associator is the family's T2 step).
-/



noncomputable section

namespace QOU.KZ.ZigZag

open Finset QOU.KZ.FuchsianFormal QOU.KZ.GLnResidues QOU.KZ.GLnKZ

/-! ### Norms and small-residue non-resonance -/

section Norms

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
  Matrix.linfty_opNormOneClass Matrix.linftyOpNormedAddCommGroup Matrix.linftyOpNormedSpace

theorem norm_permP_le {m n : ℕ} (σ : Equiv.Perm (Fin m)) : ‖permP ℂ n σ‖ ≤ 1 := by
  rw [Matrix.linfty_opNorm_def]
  have : (Finset.univ.sup fun i : Fin m → Fin n => ∑ j, ‖permP ℂ n σ i j‖₊) ≤ 1 := by
    refine Finset.sup_le fun i _ => ?_
    have h1 : ∀ j : Fin m → Fin n, (j ∘ σ = i ↔ j = i ∘ σ.symm) := fun j => by
      constructor
      · rintro rfl; funext t; simp
      · rintro rfl; funext t; simp
    simp only [permP, permMat, Matrix.of_apply, h1]
    rw [Finset.sum_congr rfl fun j _ => (apply_ite (fun x : ℂ => ‖x‖₊) _ _ _)]
    simp
  exact_mod_cast this

/-- **Small residues are non-resonant.** If `2‖A‖ < 1` then every `k − ad_A` (`k ≥ 1`) is
bijective: injective by the norm estimate, surjective by finite dimension. -/
theorem nonResonant_of_norm_lt {ι : Type*} [Fintype ι] [DecidableEq ι] (A : Matrix ι ι ℂ)
    (h : 2 * ‖A‖ < 1) : NonResonant A := by
  intro k hk
  let L : Matrix ι ι ℂ →ₗ[ℂ] Matrix ι ι ℂ :=
    { toFun := indicial A k
      map_add' := fun X Y => by simp only [indicial, ad]; noncomm_ring
      map_smul' := fun c X => by
        simp only [indicial, ad, RingHom.id_apply, smul_sub, Matrix.mul_smul, Matrix.smul_mul] }
  have hinj : Function.Injective L := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro X hX
    have hX' : indicial A k X = 0 := hX
    have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
    have e : (k : Matrix ι ι ℂ) * X = (k : ℂ) • X := by
      rw [← nsmul_eq_mul, ← Nat.cast_smul_eq_nsmul ℂ]
    have h1 : ‖(k : Matrix ι ι ℂ) * X‖ = k * ‖X‖ := by
      rw [e, norm_smul, Complex.norm_natCast]
    have h2 : (k : Matrix ι ι ℂ) * X = ad A X := by
      have := hX'; simp only [indicial] at this; exact sub_eq_zero.1 this
    have h3 := FuchsianConvergence.norm_ad_le A X
    have : (k : ℝ) * ‖X‖ ≤ 2 * ‖A‖ * ‖X‖ := by rw [← h1, h2]; exact h3
    have hXn := norm_nonneg X
    have : ‖X‖ = 0 := by nlinarith
    exact norm_eq_zero.1 this
  exact ⟨hinj, LinearMap.injective_iff_surjective.1 hinj⟩

theorem norm_E1_le : ‖E1‖ ≤ 2 := by
  rw [Matrix.linfty_opNorm_def]
  have : (Finset.univ.sup fun a : Fin 2 => ∑ x, ‖E1 a x‖₊) ≤ 2 := by
    refine Finset.sup_le fun a _ => ?_
    rw [sum3]
    fin_cases a <;> simp [E1, eps, Fin.sum_univ_two] <;> norm_num
  exact_mod_cast this

theorem norm_E2_le : ‖E2‖ ≤ 1 := by
  rw [Matrix.linfty_opNorm_def]
  have : (Finset.univ.sup fun y : Fin 3 → Fin 2 => ∑ b, ‖E2 y b‖₊) ≤ 1 := by
    refine Finset.sup_le fun y _ => ?_
    revert y
    refine forall3 fun i j k => ?_
    fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [E2, eps, Fin.sum_univ_two]
  exact_mod_cast this

/-- `‖zig M − zig 1‖ ≤ 2 ‖M − 1‖`. -/
theorem norm_zig_sub_le (M : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ) :
    ‖zig M - zig 1‖ ≤ 2 * ‖M - 1‖ := by
  have e : zig M - zig 1 = E1 * (M - 1) * E2 := by
    simp only [zig, Matrix.mul_sub, Matrix.sub_mul]
  rw [e]
  calc ‖E1 * (M - 1) * E2‖ ≤ ‖E1 * (M - 1)‖ * ‖E2‖ := Matrix.linfty_opNorm_mul _ _
    _ ≤ (‖E1‖ * ‖M - 1‖) * 1 := by
        gcongr
        · exact Matrix.linfty_opNorm_mul _ _
        · exact norm_E2_le
    _ ≤ 2 * ‖M - 1‖ := by rw [mul_one]; gcongr; exact norm_E1_le

end Norms

/-! ### The zigzag scalar of the KZ associator -/

section Main

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
  Matrix.linfty_opNormOneClass

variable {c : ℂ}

theorem norm_smul_P_le {m : ℕ} (i j : Fin m) : ‖c • P 2 i j‖ ≤ ‖c‖ := by
  rw [norm_smul]
  exact mul_le_of_le_one_right (norm_nonneg _) (norm_permP_le _)

/-- The residues are non-resonant for `|ℏ| < 1/2`. -/
theorem nonResonant_smul_P_small {m : ℕ} (i j : Fin m) (hc : ‖c‖ < 1 / 2) :
    NonResonant (c • P 2 i j) :=
  nonResonant_of_norm_lt _ (by linarith [norm_smul_P_le (c := c) i j])

/-- The associator `Φ = Φ_KZ(ℏ P₁₂, ℏ P₂₃)` of `D_ℏ` on `V^{⊗3}`, `V = ℂ²`, for `|ℏ| < 1/2`. -/
def assoc (hc : ‖c‖ < 1 / 2) : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ :=
  KZPentagon.Φ (c • P 2 (0 : Fin 3) 1) (c • P 2 1 2) (nonResonant_smul_P_small 0 1 hc)
    (nonResonant_smul_P_small 1 2 hc)

/-- Its inverse `Φ(ℏ P₂₃, ℏ P₁₂)`. -/
def assocInv (hc : ‖c‖ < 1 / 2) : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ :=
  KZPentagon.Φ (c • P 2 (1 : Fin 3) 2) (c • P 2 0 1) (nonResonant_smul_P_small 1 2 hc)
    (nonResonant_smul_P_small 0 1 hc)

theorem assoc_mul_assocInv (hc : ‖c‖ < 1 / 2) :
    assoc hc * assocInv hc = 1 ∧ assocInv hc * assoc hc = 1 :=
  ⟨(KZShiftPhi.Φ_swap_mul _ _ _ _).2, (KZShiftPhi.Φ_swap_mul _ _ _ _).1⟩

/-- **The first zigzag is a scalar**: `zig(Φ) = ν · 1`, `ν = zig(Φ)₀₀`. -/
theorem zig_scalar (hc : ‖c‖ < 1 / 2) : zig (assoc hc) = zig (assoc hc) 0 0 • 1 := by
  have hcomm : ∀ g : Matrix (Fin 2) (Fin 2) ℂ, Commute (G3 g) (assoc hc) := fun g =>
    KZHexagonCentral.commute_Φ _ _ ((commute_permP_G3 _ g).symm.smul_right c)
      ((commute_permP_G3 _ g).symm.smul_right c)
  exact eq_smul_one_of_commute _
    (zig_mul_comm _ _ (by simp) (hcomm _)) (zig_mul_comm _ _ (by simp) (hcomm _))

/-- **The zigzag scalar is nonzero for `|ℏ| ≤ 1/12`.** -/
theorem zig_ne_zero (hc : ‖c‖ ≤ 1 / 12) :
    zig (assoc (c := c) (by linarith)) 0 0 ≠ 0 := by
  have hc' : ‖c‖ < 1 / 2 := by linarith
  have hΦ : ‖assoc hc' - 1‖ < 1 / 2 :=
    SmallHbar.norm_Φ_sub_one_lt_half _ _ _ _ (norm_smul_P_le 0 1) (norm_smul_P_le 1 2) hc
  have hb := (norm_zig_sub_le (assoc hc')).trans_lt (by linarith : 2 * ‖assoc hc' - 1‖ < 1)
  rw [zig_scalar hc', zig_one, sub_neg_eq_add] at hb
  intro hν
  have hν' : zig (assoc hc') 0 0 = 0 := hν
  rw [hν', zero_smul, zero_add, norm_one] at hb
  exact lt_irrefl _ hb

theorem continuous_conj13 : Continuous conj13 :=
  LinearMap.continuous_of_finiteDimensional conj13.toLinearMap

/-- Conjugation by `P₁₃` exchanges `Φ(A, B)` and `Φ(B, A)`. -/
theorem conj13_assoc (hc : ‖c‖ < 1 / 2) : conj13 (assoc hc) = assocInv hc := by
  unfold assoc assocInv
  rw [KZFunctorial.map_Φ conj13 continuous_conj13 _ _ _ _
    (by rw [conj13_A]; exact nonResonant_smul_P_small 1 2 hc)
    (by rw [conj13_B]; exact nonResonant_smul_P_small 0 1 hc)]
  exact KZShiftPhi.Φ_congr conj13_A conj13_B _ _ _ _

/-- **The second zigzag equals the first**: `(ε ⊗ 1) Φ⁻¹ (1 ⊗ η) = (1 ⊗ ε) Φ (η ⊗ 1)`. -/
theorem zag_eq_zig (hc : ‖c‖ < 1 / 2) : zag (assocInv hc) = zig (assoc hc) := by
  rw [← conj13_assoc hc]
  show E1' * (P 2 (0 : Fin 3) 2 * assoc hc * P 2 0 2) * E2' = E1 * assoc hc * E2
  calc E1' * (P 2 (0 : Fin 3) 2 * assoc hc * P 2 0 2) * E2'
      = (E1' * P 2 (0 : Fin 3) 2) * assoc hc * (P 2 0 2 * E2') := by
        simp only [Matrix.mul_assoc]
    _ = _ := by rw [E1'_P, P_E2']; simp [Matrix.neg_mul, Matrix.mul_neg]

/-- **The corrected duality data satisfy both zigzag identities** (`|ℏ| ≤ 1/12`). With
`ν = zig(Φ)₀₀ ≠ 0` and `ε' = ν⁻¹ ε`:
`(1 ⊗ ε') Φ (η ⊗ 1) = 1_V` and `(ε' ⊗ 1) Φ⁻¹ (1 ⊗ η) = 1_V`. -/
theorem zigzag_identities (hc : ‖c‖ ≤ 1 / 12) :
    ∃ ν : ℂ, ν ≠ 0 ∧
      (ν⁻¹ • E1) * assoc (c := c) (by linarith) * E2 = 1 ∧
      (ν⁻¹ • E1') * assocInv (c := c) (by linarith) * E2' = 1 := by
  have hc' : ‖c‖ < 1 / 2 := by linarith
  obtain ⟨ν, hν⟩ : ∃ ν, ν = zig (assoc hc') 0 0 := ⟨_, rfl⟩
  have h : zig (assoc hc') = ν • 1 := hν ▸ zig_scalar hc'
  have hν0 : ν ≠ 0 := hν ▸ zig_ne_zero hc
  refine ⟨ν, hν0, ?_, ?_⟩
  · rw [Matrix.smul_mul, Matrix.smul_mul]
    show ν⁻¹ • zig (assoc hc') = 1
    rw [h, smul_smul, inv_mul_cancel₀ hν0, one_smul]
  · rw [Matrix.smul_mul, Matrix.smul_mul]
    show ν⁻¹ • zag (assocInv hc') = 1
    rw [zag_eq_zig hc', h, smul_smul, inv_mul_cancel₀ hν0, one_smul]

end Main

end QOU.KZ.ZigZag

end
