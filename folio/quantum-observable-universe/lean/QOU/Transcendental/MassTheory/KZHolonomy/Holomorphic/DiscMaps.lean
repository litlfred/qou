import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsClosedDiscAlgebra
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMap
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.GenFundOfSmul

/-!
# The KZ monodromy as one element of the disc algebra

Let `Ω` be residues in a Banach algebra `A`. In the Banach algebra of the functions of `κ`, `|κ| ≤ r`, with values in `A`, that are holomorphic inside the disc,
take the residues `κ ↦ κ Ω_{ab}` and the coupling `1`. Evaluation at `κ` is a continuous homomorphism.

`kz_disc`: evaluation at `κ` carries the monodromy of these residues to the monodromy of `Ω` with the coupling `κ`. So the latter is holomorphic in `κ`.

Archimedean step: T3 `kz_disc`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric KZHolonomy.General QOU.MathlibExt.Braid

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] {r : ℝ}

variable (A) in
/-- The disc algebra as a type of its own, so that its instances stay closed. -/
def Disc (r : ℝ) : Type _ := discAlgebra A r

noncomputable instance : NormedRing (Disc A r) := inferInstanceAs (NormedRing (discAlgebra A r))

noncomputable instance : NormedAlgebra ℂ (Disc A r) := inferInstanceAs (NormedAlgebra ℂ (discAlgebra A r))

instance [CompleteSpace A] : CompleteSpace (Disc A r) := (isClosed_discAlgebra r).completeSpace_coe

/-- The function `κ ↦ κ X`. -/
noncomputable def discLin (r : ℝ) : A →ₗ[ℂ] Disc A r where
  toFun X := ⟨⟨fun κ => (κ : ℂ) • X, continuous_subtype_val.smul continuous_const⟩,
    (differentiableOn_id.smul_const X).congr fun _ hz => extendZero_apply _ (ball_subset_closedBall hz)⟩
  map_add' X Y := Subtype.ext (ContinuousMap.ext fun _ => smul_add _ X Y)
  map_smul' c X := Subtype.ext (ContinuousMap.ext fun _ => smul_comm _ c X)

/-- The constant functions. -/
noncomputable def discConst (r : ℝ) : A →ₐ[ℂ] Disc A r where
  toFun X := ⟨⟨fun _ => X, continuous_const⟩, (differentiableOn_const X).congr fun _ hz => extendZero_apply _ (ball_subset_closedBall hz)⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

/-- Evaluation at `κ`. -/
noncomputable def discEval (κ : closedBall (0 : ℂ) r) : Disc A r →ₐ[ℂ] A where
  toFun f := f.1 κ
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

theorem disc_ext {f g : Disc A r} (h : ∀ κ, discEval (A := A) κ f = discEval (A := A) κ g) : f = g := Subtype.ext (ContinuousMap.ext h)

theorem continuous_discEval (κ : closedBall (0 : ℂ) r) : Continuous (discEval (A := A) κ) :=
  (continuous_eval_const κ).comp continuous_subtype_val

theorem discEval_lin (κ : closedBall (0 : ℂ) r) (X : A) : discEval (A := A) κ (discLin (A := A) r X) = (κ : ℂ) • X := rfl

theorem discEval_const (κ : closedBall (0 : ℂ) r) (X : A) : discEval (A := A) κ (discConst (A := A) r X) = X := rfl

/-- An element of the disc algebra as a function on `ℂ`. -/
theorem disc_differentiableOn (f : Disc A r) : DifferentiableOn ℂ (extendZero f.1) (ball 0 r) := f.2

theorem commute_discLin {X Y : A} (h : Commute X Y) : Commute (discLin (A := A) r X) (discLin (A := A) r Y) := disc_ext fun κ => by
  rw [map_mul, map_mul, discEval_lin, discEval_lin]; exact ((h.smul_left _).smul_right _).eq

theorem fourT_disc {n : ℕ} {Ω : Fin n → Fin n → A} (h : FourT Ω) : FourT fun a b => discLin (A := A) r (Ω a b) :=
  ⟨fun a b => congrArg _ (h.symm a b), fun a b c d h1 h2 h3 h4 => commute_discLin (h.disj a b c d h1 h2 h3 h4), fun a b d h1 h2 h3 => by
    rw [← map_add]; exact commute_discLin (h.tri a b d h1 h2 h3)⟩

theorem pairFourT_disc {ι : Type*} {Ω : ι → ι → A} (h : PairFourT Ω) : PairFourT fun a b => discLin (A := A) r (Ω a b) :=
  ⟨fun a b => congrArg _ (h.symm a b), fun a b c d h1 h2 h3 h4 => commute_discLin (h.disj a b c d h1 h2 h3 h4), fun a b d h1 h2 h3 => by
    rw [← map_add]; exact commute_discLin (h.tri a b d h1 h2 h3)⟩

theorem equivariant_disc {ι : Type*} {P : Equiv.Perm ι →* A} {Ω : ι → ι → A} (h : Equivariant P Ω) :
    Equivariant ((discConst (A := A) r : A →* Disc A r).comp P) fun a b => discLin (A := A) r (Ω a b) := ⟨fun π a b => disc_ext fun κ => by
  rw [map_mul, map_mul, discEval_lin, discEval_lin]
  change P π * _ = _ * P π
  rw [mul_smul_comm, h.comm, smul_mul_assoc]⟩

/-- A continuous homomorphism that carries `Ω'` to `c Ω` carries the monodromy with the coupling `1` to that with the coupling `c`. -/
theorem kz_map_smul [CompleteSpace A] {B : Type*} [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B] (f : B →ₐ[ℂ] A) (hf : Continuous f) (c : ℂ)
    {m : ℕ} {Ω : Fin (m + 1) → Fin (m + 1) → A} {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω' : Fin (m + 1) → Fin (m + 1) → B}
    {P' : Equiv.Perm (Fin (m + 1)) →* B} (hΩ : FourT Ω) (hP : Equivariant P Ω) (hΩ' : FourT Ω') (hP' : Equivariant P' Ω')
    (h1 : ∀ a b, f (Ω' a b) = c • Ω a b) (h2 : ∀ π, f (P' π) = P π) (β : BraidGroup m) :
    f (kzBraidRepOf hΩ' 1 hP' β : B) = kzBraidRepOf hΩ c hP β := by
  have h3 : FourT fun a b => c • Ω a b :=
    ⟨fun a b => congrArg _ (hΩ.symm a b), fun a b c d e1 e2 e3 e4 => ((hΩ.disj a b c d e1 e2 e3 e4).smul_left _).smul_right _, fun a b d e1 e2 e3 => by
      rw [← smul_add]; exact ((hΩ.tri a b d e1 e2 e3).smul_left _).smul_right _⟩
  have h4 : Equivariant P fun a b => c • Ω a b := ⟨fun π a b => by rw [mul_smul_comm, hP.comm, smul_mul_assoc]⟩
  have key : kzBraidRepOf h3 1 h4 = kzBraidRepOf hΩ c hP :=
    PresentedGroup.ext fun j => Units.ext (by
      refine (kzBraidRepOf_σ _ _ _ j).trans (Eq.trans ?_ (kzBraidRepOf_σ _ _ _ j).symm)
      rw [genFundOf_smul (fun _ _ _ => rfl) hΩ h3 1 j, mul_one])
  rw [← key]
  exact (kzBraidRepOf_map f hf (fun a b => (h1 a b).symm) (fun π => (h2 π).symm) hΩ' h3 hP' h4 1 β).symm

/-- **The monodromy is holomorphic in the coupling.** -/
theorem kz_disc [CompleteSpace A] {m : ℕ} {Ω : Fin (m + 1) → Fin (m + 1) → A} {P : Equiv.Perm (Fin (m + 1)) →* A} (hΩ : FourT Ω)
    (hP : Equivariant P Ω) (h1 : FourT fun a b => discLin (A := A) r (Ω a b)) {P' : Equiv.Perm (Fin (m + 1)) →* Disc A r}
    (hP' : ∀ π, P' π = discConst (A := A) r (P π)) (h2 : Equivariant P' fun a b => discLin (A := A) r (Ω a b)) (κ : closedBall (0 : ℂ) r) (β : BraidGroup m) :
    discEval (A := A) κ (kzBraidRepOf h1 1 h2 β : Disc A r) = kzBraidRepOf hΩ κ hP β :=
  kz_map_smul (discEval (A := A) κ) (continuous_discEval (A := A) κ) κ hΩ hP h1 h2 (fun _ _ => rfl) (fun π => by rw [hP', discEval_const]) β

end KZHolonomy.Cabling
