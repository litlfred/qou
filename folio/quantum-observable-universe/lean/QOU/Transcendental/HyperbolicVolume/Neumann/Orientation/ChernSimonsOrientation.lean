/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation

/-!
# Bundled orientation transformation of complex volume and Chern–Simons (`prop:chern-simons-orientation`)

Packages all three numbered claims of `prop:chern-simons-orientation`:
1. Complex volume under reflection `ℍ³/Γ̄` gives `V̄` (`IsComplexVolume.mirror`) and under
   conjugation `ℍ³/(g Γ g⁻¹)` gives `V` (`IsComplexVolume.translate`), for every subgroup
   `Γ ≤ SL(2, ℂ)`;
2. Under an orientation-reversing isometry between finite-volume hyperbolic 3-manifolds,
   `CS(M') = -CS(M) (mod π²)` (`IsChernSimons.exists_add_eq`);
3. For an amphichiral finite-volume hyperbolic 3-manifold, `2 CS(M) = 0 (mod π²)`
   (`IsChernSimons.amphichiral`), hence `CS(M)` is `0` or `π²/2` modulo `π²`.

Archimedean step: T3 chern_simons_orientation

-- Ref: [meyerhoff1986] Meyerhoff, *Density of the Chern–Simons invariant for hyperbolic 3-manifolds*, §§3, 4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume
open QOU.Archimedean.HyperbolicManifoldVolume

/-- **Bundled orientation law of complex volume and the Chern–Simons invariant**
(`prop:chern-simons-orientation`):
1. For any subgroup `Γ ≤ SL(2, ℂ)`, if a special singular frame field on `ℍ³/Γ` gives complex
   volume `V`, then one on `ℍ³/Γ̄` gives `star V` and one on `ℍ³/(g Γ g⁻¹)` gives `V`;
2. If `Γ` acts freely on `ℍ³` with finite covolume and `g Γ'̄ g⁻¹ = Γ`, then the Chern–Simons
   invariants `x` of `ℍ³/Γ` and `y` of `ℍ³/Γ'` satisfy `x + y = n π²` for some `n : ℤ`;
3. If `g Γ̄ g⁻¹ = Γ` (amphichirality), then `2 x = n π²` for some `n : ℤ`, so `x = k π²` or
   `x = π² / 2 + k π²` for some `k : ℤ`. -/
theorem chern_simons_orientation :
    (∀ (Γ : Subgroup SL2C) {V : ℂ},
      IsComplexVolume Γ V →
      IsComplexVolume (Γ.map bar.toMonoidHom) (star V) ∧
        ∀ g : SL2C, IsComplexVolume (conjGroup g Γ) V) ∧
    (∀ (Γ : Subgroup SL2C) [Countable Γ],
      (∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1) →
      quotientVolume Γ ≠ ⊤ →
      ∀ {Γ' : Subgroup SL2C} {g : SL2C},
        conjGroup g (Γ'.map bar.toMonoidHom) = Γ →
        ∀ {x y : ℝ}, IsChernSimons Γ x → IsChernSimons Γ' y →
          ∃ n : ℤ, x + y = n * Real.pi ^ 2) ∧
    (∀ (Γ : Subgroup SL2C) [Countable Γ],
      (∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1) →
      quotientVolume Γ ≠ ⊤ →
      ∀ {g : SL2C}, conjGroup g (Γ.map bar.toMonoidHom) = Γ →
        ∀ {x : ℝ}, IsChernSimons Γ x →
          (∃ n : ℤ, 2 * x = n * Real.pi ^ 2) ∧
          ((∃ k : ℤ, x = k * Real.pi ^ 2) ∨
            (∃ k : ℤ, x = Real.pi ^ 2 / 2 + k * Real.pi ^ 2))) := by
  refine ⟨fun Γ V hV => ⟨hV.mirror, hV.translate⟩,
    fun Γ _ hfree hvol Γ' g hg x y hx hy =>
      IsChernSimons.exists_add_eq hfree hvol hg hx hy,
    fun Γ _ hfree hvol g hg x hx => ?_⟩
  obtain ⟨n, hn⟩ := IsChernSimons.amphichiral hfree hvol hg hx
  refine ⟨⟨n, hn⟩, ?_⟩
  rcases Int.even_or_odd n with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · left
    refine ⟨k, ?_⟩
    push_cast at hn
    linarith
  · right
    refine ⟨k, ?_⟩
    push_cast at hn
    linarith

end QOU.HyperbolicVolume.Neumann
