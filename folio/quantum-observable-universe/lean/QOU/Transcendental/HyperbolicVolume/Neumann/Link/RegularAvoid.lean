import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.RegularValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid.RotationHalfCircleNeg

/-!
# A regular value that is not on the tori around finitely many curves

Archimedean step: T3 exists_regular_avoid
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **A regular value away from the tori.** -/
theorem exists_regular_avoid {Ω : Set (Fin 3 → ℝ)} (hΩ : IsOpen Ω) {u : (Fin 3 → ℝ) → SL2C} (hlift : ∀ p ∈ Ω, ∃ β, IsLift u p β)
    (hu : ∀ p ∈ Ω, IsUnitary (u p)) {ι ι' : Type*} [Countable ι] [Countable ι'] {G : ι → ℝ → SL2C} (hG : ∀ j a b, ContDiff ℝ 2 fun x => G j x a b)
    (hGu : ∀ j x, IsUnitary (G j x)) {G' : ι' → ℝ → SL2C} (hG' : ∀ j a b, ContDiff ℝ 2 fun x => G' j x a b) (hGu' : ∀ j x, IsUnitary (G' j x))
    {E : Set SL2C} (hE : E.Countable) : ∃ e₀, IsUnitary e₀ ∧ (∀ p ∈ Ω, SameFrame (u p) e₀ → ∀ β, IsLift u p β → density β p ≠ 0) ∧
      (∀ j x, (e₀⁻¹ * G j x) 0 1 ≠ 0) ∧ (∀ j x, (e₀ * G' j x) 0 1 ≠ 0) ∧ ∀ e ∈ E, ¬ SameFrame e e₀ := by
  let E' : Set SL2C := {e | e ∈ E ∧ IsUnitary e}
  haveI : Countable E' := (hE.mono fun e he => he.1).to_subtype
  -- the maps
  let F : ι → (Fin 3 → ℝ) → SL2C := fun j y => G j (y 0) * rotation (halfCircle (y 1))
  let F' : ι' → (Fin 3 → ℝ) → SL2C := fun j y => (G' j (y 0) * rotation (halfCircle (y 1)))⁻¹
  have hc : ∀ {f : ℝ → ℂ} (i : Fin 3), ContDiff ℝ 2 f → ContDiff ℝ 2 fun y : Fin 3 → ℝ => f (y i) := fun i h => h.comp (contDiff_apply ℝ (fun _ : Fin 3 => ℝ) i)
  have hprod : ∀ {G : ℝ → SL2C}, (∀ a b, ContDiff ℝ 2 fun x => G x a b) → ∀ a b, ContDiff ℝ 2 fun y : Fin 3 → ℝ =>
      (G (y 0) * rotation (halfCircle (y 1))) a b := fun h a b => by
    simp only [mul_entry]
    exact ((hc 0 (h a 0)).mul (hc 1 (contDiff_rotation 0 b))).add ((hc 0 (h a 1)).mul (hc 1 (contDiff_rotation 1 b)))
  have hF : ∀ j a b, ContDiff ℝ 2 fun y => F j y a b := fun j => hprod (hG j)
  have hF' : ∀ j a b, ContDiff ℝ 2 fun y => F' j y a b := fun j a b => by
    have h4 : ∀ i : Fin 2, i = 0 ∨ i = 1 := by decide
    have h5 := hprod (hG' j)
    rcases h4 a with rfl | rfl <;> rcases h4 b with rfl | rfl <;> simp only [F', inv_entries]
    exacts [h5 1 1, (h5 0 1).neg, (h5 1 0).neg, h5 0 0]
  have hself : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiff ℝ 2 fun q => β q i j) → ∀ y, IsLift β y β := fun h y =>
    ⟨fun i j => (h i j).contDiffAt, Eventually.of_forall fun _ => Or.inl rfl⟩
  have hzero : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiff ℝ 2 fun q => β q i j) → (∀ (y : Fin 3 → ℝ) (t : ℝ), β (y + t • (Pi.single 2 1 : Fin 3 → ℝ)) = β y) →
      ∀ y, density β y = 0 := fun h1 h2 y =>
    density_eq_zero_of_const (fun i j => (h1 i j).contDiffAt.differentiableAt (by norm_num)) (h2 y)
  have h01 : ∀ (y : Fin 3 → ℝ) (t : ℝ), (y + t • (Pi.single 2 1 : Fin 3 → ℝ)) 0 = y 0 ∧ (y + t • (Pi.single 2 1 : Fin 3 → ℝ)) 1 = y 1 := fun y t => by simp
  let V : Option (ι ⊕ ι' ⊕ E') → (Fin 3 → ℝ) → SL2C := fun i => i.elim u (Sum.elim F (Sum.elim F' fun e _ => e))
  obtain ⟨e₀, he, h⟩ := exists_regularValue_family (Ω := fun i : Option (ι ⊕ ι' ⊕ E') => i.elim Ω fun _ => univ) (u := V)
    (by rintro (_ | _); exacts [hΩ, isOpen_univ])
    (by
      rintro (_ | j | j | e) p hp
      · exact hlift p hp
      · exact ⟨_, hself (hF j) p⟩
      · exact ⟨_, hself (hF' j) p⟩
      · exact ⟨_, IsLift.const (Eventually.of_forall fun _ => Or.inl rfl)⟩)
    (by
      rintro (_ | j | j | e) p hp
      · exact hu p hp
      · exact (hGu j _).mul (isUnitary_rotation _)
      · exact ((hGu' j _).mul (isUnitary_rotation _)).inv
      · exact e.2.2)
  refine ⟨e₀, he, h none, fun j x h0 => ?_, fun j x h0 => ?_, fun e h1 h2 => ?_⟩
  · obtain ⟨θ, e⟩ := (he.inv.mul (hGu j x)).exists_rotation h0
    have h1 : F j ![x, -θ, 0] = e₀ := by
      show G j x * rotation (halfCircle (-θ)) = e₀
      rw [rotation_halfCircle_neg, ← e]; group
    exact h (some (Sum.inl j)) ![x, -θ, 0] (mem_univ _) (Or.inl h1) _ (hself (hF j) _)
      (hzero (hF j) (fun y t => by simp only [F, h01]) _)
  · obtain ⟨θ, e⟩ := (he.mul (hGu' j x)).exists_rotation h0
    have h1 : F' j ![x, -θ, 0] = e₀ := by
      show (G' j x * rotation (halfCircle (-θ)))⁻¹ = e₀
      rw [rotation_halfCircle_neg, ← e]; group
    exact h (some (Sum.inr (Sum.inl j))) ![x, -θ, 0] (mem_univ _) (Or.inl h1) _ (hself (hF' j) _)
      (hzero (hF' j) (fun y t => by simp only [F', h01]) _)
  · refine h (some (Sum.inr (Sum.inr ⟨e, h1, he.of_sameFrame h2⟩))) 0 (mem_univ _) h2 (fun _ => e) (IsLift.const (Eventually.of_forall fun _ => Or.inl rfl)) ?_
    rw [density_eq_tri, logDeriv_const]
    simp [tri]

end QOU.HyperbolicVolume.Neumann
