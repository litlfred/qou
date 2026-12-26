import MathlibExt.QuantumKoszul.Complex
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Data.Finsupp.Basic

/-!
# Regular triples along a free algebra map

Let `δ : A → E` be a homomorphism of `R`-algebras. If `E` is free as a right `A`-module along `δ`, then `δ` carries
right regular triples of `A` to right regular triples of `E` (`RightRegular.map`); the mirror statement holds for
left modules (`LeftRegular.map`). Freeness is given by additive coordinates `ψ : E ≃ (ι →₀ A)`.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumKoszul

variable {R A E ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Ring E] [Algebra R E]

theorem QTriple.map {q : Rˣ} {b c a : A} (h : QTriple q b c a) (δ : A →ₐ[R] E) : QTriple q (δ b) (δ c) (δ a) where
  bc := by rw [← map_mul, h.bc, map_mul]
  ab := by rw [← map_mul, h.ab, map_smul, map_mul]
  ac := by rw [← map_mul, h.ac, map_smul, map_mul]

/-- A function on `A` that picks coefficients `z` with `P u z`, and `0` at `u = 0`. -/
theorem exists_coeff {B : Type*} [Zero B] (P : A → B → Prop) (h0 : P 0 0) :
    ∃ f : A → B, f 0 = 0 ∧ ∀ u, (∃ z, P u z) → P u (f u) := by
  have : ∀ u, ∃ z, (u = 0 → z = 0) ∧ ((∃ z, P u z) → P u z) := by
    intro u
    by_cases hu : u = 0
    · subst hu; exact ⟨0, fun _ => rfl, fun _ => h0⟩
    · by_cases hz : ∃ z, P u z
      · obtain ⟨z, hz⟩ := hz; exact ⟨z, fun h => absurd h hu, fun _ => hz⟩
      · exact ⟨0, fun _ => rfl, fun h => absurd h hz⟩
  choose f hf using this
  exact ⟨f, (hf 0).1 rfl, fun u => (hf u).2⟩

theorem RightRegular.map {l : R} {b c a : A} (h : RightRegular l b c a) (δ : A →ₐ[R] E) (ψ : E ≃+ (ι →₀ A))
    (hψ : ∀ e x i, ψ (e * δ x) i = ψ e i * x) : RightRegular l (δ b) (δ c) (δ a) where
  reg₁ x hx := ψ.injective (Finsupp.ext fun i => by
    rw [map_zero]; exact h.reg₁ _ (by rw [← hψ, hx, map_zero]; rfl))
  reg₂ x y hxy := by
    obtain ⟨f, hf0, hf⟩ := exists_coeff (A := A) (fun u z => u = z * b) (zero_mul b).symm
    refine ⟨ψ.symm ((ψ x).mapRange f hf0), ψ.injective (Finsupp.ext fun i => ?_)⟩
    rw [hψ, AddEquiv.apply_symm_apply, Finsupp.mapRange_apply]
    exact hf _ (h.reg₂ _ (ψ y i) (by rw [← hψ, ← hψ, hxy]))
  reg₃ x y z hxyz := by
    obtain ⟨f, hf0, hf⟩ := exists_coeff (A := A) (B := A × A) (fun u z => u = z.1 * b + z.2 * c)
      (by
        change (0 : A) = (0 : A) * b + (0 : A) * c
        rw [zero_mul, zero_mul, add_zero])
    refine ⟨ψ.symm ((ψ x).mapRange (fun u => (f u).1) (congrArg Prod.fst hf0)),
      ψ.symm ((ψ x).mapRange (fun u => (f u).2) (congrArg Prod.snd hf0)), ψ.injective (Finsupp.ext fun i => ?_)⟩
    rw [map_add, Finsupp.add_apply, hψ, hψ, AddEquiv.apply_symm_apply, AddEquiv.apply_symm_apply,
      Finsupp.mapRange_apply, Finsupp.mapRange_apply]
    refine hf _ ?_
    obtain ⟨y', z', h'⟩ := h.reg₃ (ψ x i) (ψ y i) (ψ z i) (by
      rw [← hψ, ← hψ, ← hψ, map_sub, AlgHom.commutes, hxyz, map_add, Finsupp.add_apply])
    exact ⟨(y', z'), h'⟩

theorem LeftRegular.map {l : R} {b c a : A} (h : LeftRegular l b c a) (δ : A →ₐ[R] E) (ψ : E ≃+ (ι →₀ A))
    (hψ : ∀ e x i, ψ (δ x * e) i = x * ψ e i) : LeftRegular l (δ b) (δ c) (δ a) where
  reg₁ x hx := ψ.injective (Finsupp.ext fun i => by
    rw [map_zero]; exact h.reg₁ _ (by rw [← hψ, hx, map_zero]; rfl))
  reg₂ x y hxy := by
    obtain ⟨f, hf0, hf⟩ := exists_coeff (A := A) (fun u z => u = b * z) (mul_zero b).symm
    refine ⟨ψ.symm ((ψ x).mapRange f hf0), ψ.injective (Finsupp.ext fun i => ?_)⟩
    rw [hψ, AddEquiv.apply_symm_apply, Finsupp.mapRange_apply]
    exact hf _ (h.reg₂ _ (ψ y i) (by rw [← hψ, ← hψ, hxy]))
  reg₃ x y z hxyz := by
    obtain ⟨f, hf0, hf⟩ := exists_coeff (A := A) (B := A × A) (fun u z => u = b * z.1 + c * z.2)
      (by
        change (0 : A) = b * (0 : A) + c * (0 : A)
        rw [mul_zero, mul_zero, add_zero])
    refine ⟨ψ.symm ((ψ x).mapRange (fun u => (f u).1) (congrArg Prod.fst hf0)),
      ψ.symm ((ψ x).mapRange (fun u => (f u).2) (congrArg Prod.snd hf0)), ψ.injective (Finsupp.ext fun i => ?_)⟩
    rw [map_add, Finsupp.add_apply, hψ, hψ, AddEquiv.apply_symm_apply, AddEquiv.apply_symm_apply,
      Finsupp.mapRange_apply, Finsupp.mapRange_apply]
    refine hf _ ?_
    obtain ⟨y', z', h'⟩ := h.reg₃ (ψ x i) (ψ y i) (ψ z i) (by
      rw [← hψ, ← hψ, ← hψ, map_sub, AlgHom.commutes, hxyz, map_add, Finsupp.add_apply])
    exact ⟨(y', z'), h'⟩

end MathlibExt.QuantumKoszul
