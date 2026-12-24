/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.CharacterBound
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable

/-!
# Products of normalised irreducible characters

For an irreducible complex representation of a finite group with normalised character
`χ(g) = tr ρ(g) / dim`, Schur's lemma gives `χ(h) χ(g) = |G|⁻¹ Σ_τ χ(h τ g τ⁻¹)`. Together with
`χ(g⁻¹) = conj χ(g)` this expresses the second moment of `χ(g)` over any mixture of irreducible
characters through the mixture itself.
-/

set_option autoImplicit false

namespace MathlibExt.CharacterSecondMoment

open Finset Module

variable {G : Type} [Group G] [Fintype G] {V : Type} [AddCommGroup V] [Module ℂ V]
  [FiniteDimensional ℂ V]

/-- The normalised character. -/
noncomputable def nchar (ρ : Representation ℂ G V) (g : G) : ℂ :=
  LinearMap.trace ℂ V (ρ g) / finrank ℂ V

omit [Fintype G] in
theorem nchar_one (ρ : Representation ℂ G V) [Nontrivial V] : nchar ρ 1 = 1 := by
  have h : (finrank ℂ V : ℂ) ≠ 0 := Nat.cast_ne_zero.2 finrank_pos.ne'
  rw [nchar, map_one, LinearMap.trace_one, div_self h]

omit [Fintype G] [FiniteDimensional ℂ V] in
theorem nchar_conj (ρ : Representation ℂ G V) (g τ : G) : nchar ρ (τ * g * τ⁻¹) = nchar ρ g := by
  rw [nchar, nchar, map_mul, LinearMap.trace_mul_comm, ← map_mul, inv_mul_cancel_left]

theorem nchar_inv (ρ : Representation ℂ G V) (g : G) : nchar ρ g⁻¹ = star (nchar ρ g) := by
  have h := QOU.BringsSurface.CharacterBound.character_inv_eq_conj (FDRep.of ρ) g
  have h1 : LinearMap.trace ℂ V (ρ g⁻¹) = star (LinearMap.trace ℂ V (ρ g)) := h
  rw [nchar, nchar, h1, star_div₀, star_natCast]

/-- **Schur's lemma for a class sum**: it acts by a scalar. -/
theorem sum_conj_eq_smul (ρ : Representation ℂ G V) [Nontrivial V]
    (hirr : ∀ p : Submodule ℂ V, (∀ g v, v ∈ p → ρ g v ∈ p) → p = ⊥ ∨ p = ⊤) (g : G) :
    ∑ τ : G, ρ (τ * g * τ⁻¹) = ((Fintype.card G : ℂ) * nchar ρ g) • 1 := by
  set A : End ℂ V := ∑ τ : G, ρ (τ * g * τ⁻¹) with hA
  have hcomm : ∀ x : G, ρ x * A = A * ρ x := fun x => by
    rw [hA, mul_sum, sum_mul]
    refine Fintype.sum_equiv (Equiv.mulLeft x) _ _ fun τ => ?_
    rw [← map_mul, ← map_mul, Equiv.coe_mulLeft]
    congr 1; group
  obtain ⟨c, hc⟩ := End.exists_eigenvalue A
  have htop : A.eigenspace c = ⊤ := by
    refine (hirr _ fun x v hv => ?_).resolve_left hc
    rw [End.mem_eigenspace_iff] at hv ⊢
    have := congrArg (fun f : End ℂ V => f v) (hcomm x)
    simp only [End.mul_apply] at this
    rw [← this, hv, map_smul]
  have hAc : A = c • 1 := LinearMap.ext fun v => by
    have : v ∈ A.eigenspace c := htop ▸ Submodule.mem_top
    simpa using End.mem_eigenspace_iff.1 this
  have h0 : (finrank ℂ V : ℂ) ≠ 0 := Nat.cast_ne_zero.2 finrank_pos.ne'
  have htr : LinearMap.trace ℂ V A = c * finrank ℂ V := by
    rw [hAc, map_smul, LinearMap.trace_one, smul_eq_mul]
  have htr' : LinearMap.trace ℂ V A = (Fintype.card G : ℂ) * nchar ρ g * finrank ℂ V := by
    have : ∀ τ : G, LinearMap.trace ℂ V (ρ (τ * g * τ⁻¹)) = nchar ρ g * finrank ℂ V := fun τ => by
      rw [← nchar_conj ρ g τ, nchar, div_mul_cancel₀ _ h0]
    rw [hA, map_sum, sum_congr rfl fun τ _ => this τ, sum_const, card_univ, nsmul_eq_mul, mul_assoc]
  rw [hAc, mul_right_cancel₀ h0 (htr.symm.trans htr')]

/-- **Product formula** for normalised irreducible characters. -/
theorem nchar_mul (ρ : Representation ℂ G V) [Nontrivial V]
    (hirr : ∀ p : Submodule ℂ V, (∀ g v, v ∈ p → ρ g v ∈ p) → p = ⊥ ∨ p = ⊤) (h g : G) :
    (Fintype.card G : ℂ) * (nchar ρ h * nchar ρ g) = ∑ τ : G, nchar ρ (h * (τ * g * τ⁻¹)) := by
  have h1 := congrArg (fun A => LinearMap.trace ℂ V (ρ h * A)) (sum_conj_eq_smul ρ hirr g)
  simp only [mul_sum, map_sum, ← map_mul, mul_smul_comm, mul_one, map_smul, smul_eq_mul] at h1
  simp only [nchar]
  rw [← sum_div, h1, nchar]
  ring

/-- **Second moment.** For a mixture `ψ = Σ pᵢ χᵢ` of normalised irreducible characters, the mean
square deviation of `χᵢ(g)` from `ψ(g)` is `|G|⁻¹ Σ_τ ψ(g⁻¹ τ g τ⁻¹) - |ψ(g)|²`. -/
theorem sum_normSq_sub {ι : Type*} (s : Finset ι) (p : ι → ℝ) (χ : ι → G → ℂ) (ψ : G → ℂ)
    (hp : ∑ i ∈ s, p i = 1) (hψ : ∀ g, ψ g = ∑ i ∈ s, (p i : ℂ) * χ i g)
    (hinv : ∀ i ∈ s, ∀ g, χ i g⁻¹ = star (χ i g))
    (hmul : ∀ i ∈ s, ∀ h g, (Fintype.card G : ℂ) * (χ i h * χ i g) =
      ∑ τ : G, χ i (h * (τ * g * τ⁻¹))) (g : G) :
    (((Fintype.card G : ℝ) * ∑ i ∈ s, p i * Complex.normSq (χ i g - ψ g) : ℝ) : ℂ) =
      ∑ τ : G, (ψ (g⁻¹ * (τ * g * τ⁻¹)) - star (ψ g) * ψ g) := by
  have h1 : ∑ τ : G, ψ (g⁻¹ * (τ * g * τ⁻¹)) =
      (Fintype.card G : ℂ) * ∑ i ∈ s, (p i : ℂ) * (star (χ i g) * χ i g) := by
    simp only [hψ]
    rw [sum_comm, mul_sum]
    refine sum_congr rfl fun i hi => ?_
    rw [← mul_sum, ← hmul i hi, hinv i hi]; ring
  have hstar : star (ψ g) = ∑ i ∈ s, (p i : ℂ) * star (χ i g) := by
    rw [hψ g, star_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [star_mul', ← Complex.conj_ofReal (p i)]
    simp
  have hp' : ∑ i ∈ s, (p i : ℂ) = 1 := by exact_mod_cast congrArg (fun x : ℝ => (x : ℂ)) hp
  rw [sum_sub_distrib, h1, sum_const, card_univ, nsmul_eq_mul, ← mul_sub]
  push_cast
  congr 1
  have h2 : ∀ i, (Complex.normSq (χ i g - ψ g) : ℂ) =
      star (χ i g) * χ i g - star (χ i g) * ψ g - star (ψ g) * χ i g + star (ψ g) * ψ g := fun i => by
    rw [Complex.normSq_eq_conj_mul_self, map_sub]
    simp only [← starRingEnd_apply]
    ring
  simp only [h2, mul_add, mul_sub, sum_add_distrib, sum_sub_distrib]
  have h3 : ∑ i ∈ s, (p i : ℂ) * (star (χ i g) * ψ g) = star (ψ g) * ψ g := by
    rw [hstar, sum_mul]; exact sum_congr rfl fun i _ => by ring
  have h4 : ∑ i ∈ s, (p i : ℂ) * (star (ψ g) * χ i g) = star (ψ g) * ψ g := by
    calc _ = star (ψ g) * ∑ i ∈ s, (p i : ℂ) * χ i g := by
          rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
      _ = _ := by rw [← hψ g]
  have h5 : ∑ i ∈ s, (p i : ℂ) * (star (ψ g) * ψ g) = star (ψ g) * ψ g := by
    rw [← sum_mul, hp', one_mul]
  rw [h3, h4, h5]; ring

end MathlibExt.CharacterSecondMoment
