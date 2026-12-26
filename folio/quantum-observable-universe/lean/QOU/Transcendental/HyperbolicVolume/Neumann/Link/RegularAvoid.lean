import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.RegularValue

/-!
# A regular value that is not on the tori around finitely many curves

Archimedean step: T3 exists_regular_avoid
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The density of a map that does not depend on the third coordinate is zero. -/
theorem density_eq_zero_of_const {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p)
    (h : ∀ t : ℝ, β (p + t • (Pi.single 2 1 : Fin 3 → ℝ)) = β p) : density β p = 0 := by
  have h1 : ∀ i j, partialDeriv β p 2 i j = 0 := fun i j => by
    have h2 : HasDerivAt (fun t : ℝ => p + t • (Pi.single 2 1 : Fin 3 → ℝ)) (Pi.single 2 1) 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (Pi.single 2 1 : Fin 3 → ℝ)).const_add p
    have h3 : HasFDerivAt (fun q => β q i j) (fderiv ℝ (fun q => β q i j) p) (p + (0 : ℝ) • (Pi.single 2 1 : Fin 3 → ℝ)) := by
      rw [zero_smul, add_zero]; exact (hβ i j).hasFDerivAt
    exact (h3.comp_hasDerivAt (0 : ℝ) h2).unique ((hasDerivAt_const (0 : ℝ) (β p i j)).congr_of_eventuallyEq
      (Eventually.of_forall fun t => congrArg (fun g : SL2C => g i j) (h t)))
  simp [density, formH, formE, formF, h1]

/-- A unitary element whose second entry is zero is a rotation. -/
theorem IsUnitary.exists_rotation {g : SL2C} (h : IsUnitary g) (h0 : g 0 1 = 0) : ∃ θ : ℝ, g = rotation (halfCircle θ) := by
  have h1 : ‖g 0 0‖ = 1 := by
    have h2 := sl_det g
    rw [h0, zero_mul, sub_zero, h.2] at h2
    have h3 : ((‖g 0 0‖ ^ 2 : ℝ) : ℂ) = 1 := by
      refine Eq.trans ?_ h2
      push_cast; exact (Complex.mul_conj' _).symm
    have h4 : ‖g 0 0‖ ^ 2 = 1 := by exact_mod_cast h3
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h4
  have h2 : (halfCircle (2 * Complex.arg (g 0 0)) : ℂ) = g 0 0 := by
    rw [coe_halfCircle, halfTurn]
    have := Complex.norm_mul_exp_arg_mul_I (g 0 0)
    rw [h1, Complex.ofReal_one, one_mul] at this
    refine Eq.trans ?_ this
    congr 3; ring
  refine ⟨2 * Complex.arg (g 0 0), ?_⟩
  obtain ⟨e1, e2, e3, e4⟩ := rotation_entries (halfCircle (2 * Complex.arg (g 0 0)))
  apply Subtype.ext
  ext i j
  fin_cases i <;> fin_cases j
  · exact (h2.symm.trans e1.symm)
  · exact h0.trans e2.symm
  · exact (h.1.trans (by rw [h0, star_zero, neg_zero])).trans e3.symm
  · exact (h.2.trans (congrArg star h2.symm)).trans e4.symm

theorem contDiff_halfCircle : ContDiff ℝ 2 fun θ => (halfCircle θ : ℂ) := by
  simp only [coe_halfCircle, halfTurn]
  exact ((Complex.ofRealCLM.contDiff.comp (contDiff_id.div_const 2)).mul contDiff_const).cexp

theorem contDiff_rotation (i j : Fin 2) : ContDiff ℝ 2 fun θ => rotation (halfCircle θ) i j := by
  have h4 : ∀ i : Fin 2, i = 0 ∨ i = 1 := by decide
  have e := fun θ => rotation_entries (halfCircle θ)
  rcases h4 i with rfl | rfl <;> rcases h4 j with rfl | rfl
  · simp only [fun θ => (e θ).1]; exact contDiff_halfCircle
  · simp only [fun θ => (e θ).2.1]; exact contDiff_const
  · simp only [fun θ => (e θ).2.2.1]; exact contDiff_const
  · simp only [fun θ => (e θ).2.2.2]; exact Complex.conjCLE.contDiff.comp contDiff_halfCircle

/-- The inverse of a rotation. -/
theorem rotation_halfCircle_neg (θ : ℝ) : rotation (halfCircle (-θ)) = (rotation (halfCircle θ))⁻¹ := by
  refine eq_inv_of_mul_eq_one_left ?_
  obtain ⟨a1, a2, a3, a4⟩ := rotation_entries (halfCircle (-θ))
  have h3 : (halfCircle (-θ) : ℂ) * halfCircle θ = 1 := by
    rw [coe_halfCircle, coe_halfCircle, halfTurn, halfTurn, ← Complex.exp_add]
    rw [show ((-θ / 2 : ℝ) : ℂ) * Complex.I + ((θ / 2 : ℝ) : ℂ) * Complex.I = 0 by push_cast; ring, Complex.exp_zero]
  have h4 := fun i => mul_rotation_entry (rotation (halfCircle (-θ))) (halfCircle θ) i
  apply Subtype.ext
  ext i j
  fin_cases i <;> fin_cases j
  · exact ((h4 0).1.trans (by rw [a1, h3])).trans (by simp)
  · exact ((h4 0).2.trans (by rw [a2, zero_mul])).trans (by simp)
  · exact ((h4 1).1.trans (by rw [a3, zero_mul])).trans (by simp)
  · exact ((h4 1).2.trans (by rw [a4, ← star_mul', h3, star_one])).trans (by simp)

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
  have hc : ∀ {f : ℝ → ℂ} (i : Fin 3), ContDiff ℝ 2 f → ContDiff ℝ 2 fun y : Fin 3 → ℝ => f (y i) := fun i h => h.comp (contDiff_apply ℝ ℝ i)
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
