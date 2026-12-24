import QOU.Transcendental.MathlibExt.RothSiegelBound.HboundOfHeightFloor

/-!
# The two size estimates `hbound`'s cancellation rests on

`RothSelection` showed `Γ_m`'s last clause is not circular, and proved the half that carries the
argument (`hbound_mono`).  The other half was an asymptotic estimate the arc had not written down:
that `#box` and `‖auxMatrixInt‖` both grow like `exp(c·∑_h r_h)`, so that the `log N` on the two
sides of `b^{mq} ≤ H₀^{r₀p}` cancels.  This file writes it down.

Algebraic counting and house coordinate comparisons (`abs_basis_repr_le`,
`two_card_prod_le_card_idxBoxF`, `card_prod_pos`) live in `MathlibExt.RothHouseBound`;
the intermediate height estimates live one archimedean step per module under `RothSiegelBound/`.

Archimedean step: T3 exists_rothGammaFull_auxiliary
-/

open NumberField Finset
open scoped RothSiegelNorm

namespace MvPolynomial

variable {K : Type*} [Field K] [NumberField K] {m : ℕ}

section Integral

open private c from Mathlib.NumberTheory.NumberField.House in
/-- **All seven clauses of `Γ_m`, at the auxiliary polynomial's own height.**  Not an implication:
the height clause is discharged here, so what comes out is `RothGammaFull` itself, instantiated at
`b = ⌈siegelHeight r α μ⌉` — the very bound Siegel's lemma hands step 1. -/
theorem exists_rothGammaFull_auxiliary [DecidableEq (K →+* ℂ)] {S : Set ℕ}
    [DecidablePred (· ∈ S)]
    (hS : ∀ N, ∃ q ∈ S, N ≤ q) (p q F k : ℕ) (hp : 0 < p) (hq : 0 < q) (hF : 1 ≤ F)
    (hfloorExp : q * ((m - 1) * m * (2 * m + 1)) ≤ F * p)
    (α : Fin m → 𝓞 K) {ε : ℚ} (hε : 0 < ε)
    (hm2 : 2 * ((Module.finrank ℚ K : ℕ) : ℚ) < 4 * ε ^ 2 * (m : ℚ))
    {B : ℝ} (hB1 : 1 ≤ B) (hα : ∀ h, house ((algebraMap (𝓞 K) K) (α h)) ≤ B)
    {C₀ W : ℤ} (hC₀1 : 1 ≤ C₀) (hC₀ : c K ≤ (C₀ : ℝ)) (hW1 : 1 ≤ W) (hW : 4 * B ≤ (W : ℝ))
    (T : ℕ) (hT : C₀ ^ (m * q) * W ^ (2 * m * m * q) ≤ (T : ℤ)) :
    ∃ (H : Fin m → ℕ) (N : ℕ), (∀ h, H h ∈ S) ∧ N ≠ 0 ∧ (∀ h, 2 ≤ H h) ∧ (∀ h, T ≤ H h) ∧
      (∀ h : Fin m, rothDegrees H N h ≠ 0) ∧ (∀ h : Fin m, (H h) ^ k ≤ N) ∧
      (∀ j k : Fin m, (j : ℕ) ≤ (k : ℕ) → H j ≤ H k) ∧
      RothGammaFull (Equiv.refl (Fin m)) p q F (rothDegrees H N) (fun j => (H j : ℤ))
        ⌈siegelHeight (rothDegrees H N) α ((m : ℚ) / 2 - ε * (m : ℚ))⌉ := by
  obtain ⟨H, N, hmem, hN, hH2, hTle, hmono, hlarge, hkpow, himp⟩ :=
    exists_rothGammaFull_of_supply hS m p q F
      (fun H N => ⌈siegelHeight (rothDegrees H N) α ((m : ℚ) / 2 - ε * (m : ℚ))⌉) hp hq
      T k hF hfloorExp
  have hrne : ∀ h, rothDegrees H N h ≠ 0 := by
    intro h hcon
    have hh := hlarge h
    rw [hcon, Nat.mul_zero] at hh
    omega
  refine ⟨H, N, hmem, hN, hH2, hTle, hrne, hkpow, hmono, himp ?_⟩
  have hfloor : ∀ j : Fin m, (j : ℕ) = 0 →
      C₀ ^ (m * q) * W ^ (2 * m * m * q) ≤ (H j : ℤ) := by
    intro j _
    exact le_trans hT (Int.ofNat_le.mpr (hTle j))
  exact hbound_of_height_floor H N α ((m : ℚ) / 2 - ε * (m : ℚ)) hB1 hα
    (two_card_prod_le_card_idxBoxF (rothDegrees H N) hrne hε hm2)
    hC₀1 hC₀ hW1 hW hp hmono hH2 (fun j _ => Nat.one_le_iff_ne_zero.mpr (hrne j)) hfloor

end Integral

end MvPolynomial
