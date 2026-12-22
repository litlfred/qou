import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfIsFlatOn
import QOU.BraidsAndKnots.CasimirMonodromyData

/-!
# The monodromy representation of the Casimir connection

Let `D` be `BraidedResidues`: residues `Ω_ab` with the infinitesimal braid relations and units
`S_j` with the braid relations that relabel them. The connection form

  `ω(z)(u) = κ Σ_{a,b} (u_a − u_b)/(z_a − z_b) Ω_ab`

is flat on the configuration space of `m + 1` points of `ℂ` (`kzFormOf_isFlatOn`). Let `T_j` be
its parallel transport along the half-turn `γ_j` that exchanges the points at positions `j` and
`j + 1`. **`monodromyRep`** is the homomorphism

  `B_{m+1} → Aˣ`,  `σ_j ↦ S_j T_j`.

For `Ω_ab = x_ab x_ba + x_ba x_ab` in a `𝔤𝔩_{m+1}`-module and `S_j` the Tits lifts
(`casimirResidues`), this is the monodromy of the Casimir connection: the left side of Toledano
Laredo's theorem.

The proof is the one for the Knizhnik–Zamolodchikov connection (`KZHolonomy.BraidRep`), with one
change. There the permutation `σ` acts by `ρ(σ)`. Here it does not act; a word in the `S_j` over it
does. So the comparison vector `Ψ = S Φ(p_σ)` depends on a unit `S` that carries the residues by
`σ`, and the braid relations of the `S_j` make the two sides of a braid relation end at the same
`S`.

* `monodromyRep_zero_σ`: at `κ = 0` the representation is `σ_j ↦ S_j`.
* `commute_monodromyRep`: an element that commutes with the residues and the `S_j` commutes with
  the monodromy. So the monodromy preserves every such grading, and over `A[h]/h^N` it is
  `h`-linear.

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), §3.

Archimedean step: T3 `monodromyRep` (parallel transport along half-turns).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

section Form

variable {Ω : Fin (m + 1) → Fin (m + 1) → A} (κ : ℂ)

lemma kzFormOf_isFlatOn_region (hΩ : General.FourT Ω) :
    IsFlatOn (kzFormOf Ω κ) (kzForm'Of Ω κ) (kzRegion (m + 1)) :=
  (kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective _)

lemma continuousOn_coeffOf (hΩ : General.FourT Ω) (j : Fin m) :
    ContinuousOn (fun t => kzFormOf Ω κ (genPath j t) (genPath' j t)) (Icc 0 1) :=
  continuousOn_transportCoeff
    (fun _ ht => ((kzFormOf_isFlatOn_region κ hΩ).hasFDerivAt _
      (genPath_mem j ht)).continuousAt)
    (fun t _ => (hasDerivAt_genPath j t).continuousAt.continuousWithinAt)
    (continuous_genPath' j).continuousOn

/-- `S` carries the form at the relabelled point to the form at the point. -/
lemma Carries.kzFormOf {S : A} {π : Equiv.Perm (Fin (m + 1))} (hS : Carries Ω S π)
    (z u : Fin (m + 1) → ℂ) :
    S * kzFormOf Ω κ (z ∘ π) (u ∘ π) = kzFormOf Ω κ z u * S := by
  rw [kzFormOf_apply, kzFormOf_apply, mul_smul_comm, smul_mul_assoc, ← hS.kzOpOf]
  rfl

/-- Transport along the relabelled path is transport along the path, conjugated by `S`. -/
theorem IsTransport.conj_of_carries {S : Aˣ} {π : Equiv.Perm (Fin (m + 1))}
    (hS : Carries Ω (S : A) π) {γ γ' : ℝ → Fin (m + 1) → ℂ} {U : ℝ → A}
    (hU : IsTransport (KZHolonomy.kzFormOf Ω κ) γ γ' U) :
    IsTransport (KZHolonomy.kzFormOf Ω κ) (fun t => γ t ∘ π) (fun t => γ' t ∘ π)
      (fun t => ↑S⁻¹ * U t * S) := by
  refine ⟨by simp [hU.1], fun t ht => ?_⟩
  refine (((hU.2 t ht).const_mul (↑S⁻¹ : A)).mul_const (S : A)).congr_deriv ?_
  have h := hS.kzFormOf κ (γ t) (γ' t)
  show ↑S⁻¹ * (KZHolonomy.kzFormOf Ω κ (γ t) (γ' t) * U t) * S =
    KZHolonomy.kzFormOf Ω κ (γ t ∘ π) (γ' t ∘ π) * (↑S⁻¹ * U t * S)
  have h' : KZHolonomy.kzFormOf Ω κ (γ t ∘ π) (γ' t ∘ π) * ↑S⁻¹ =
      ↑S⁻¹ * KZHolonomy.kzFormOf Ω κ (γ t) (γ' t) := by
    rw [Units.eq_inv_mul_iff_mul_eq, ← mul_assoc, h, mul_assoc, Units.mul_inv, mul_one]
  simp only [← mul_assoc]
  rw [h']

end Form

namespace BraidedResidues

variable [CompleteSpace A] (D : BraidedResidues m A) (κ : ℂ)

lemma isUnit_radial (σ : Equiv.Perm (Fin (m + 1))) :
    IsUnit (radialTransport (kzFormOf D.Ω κ) (kzCenter (m + 1)) (basePt σ)) :=
  isUnit_radialTransport (starConvex_kzRegion (m + 1)) (kzFormOf_isFlatOn_region κ D.fourT)
    (basePt_mem σ)

/-- The transport `T_j` along the half-turn `γ_j`: out from `p_1` to the centre of the star-shaped
region, then to `p_{s_j}`. By flatness it is the transport along `γ_j` itself (`halfTurn_eq`). -/
noncomputable def halfTurn (j : Fin m) : Aˣ :=
  (D.isUnit_radial κ (adjSwap j)).unit * (D.isUnit_radial κ 1).unit⁻¹

/-- `T_j` is the end value of the solution of the transport equation along `γ_j`. -/
theorem halfTurn_eq (j : Fin m) {U : ℝ → A}
    (hU : IsTransport (kzFormOf D.Ω κ) (genPath j) (genPath' j) U) : U 1 = D.halfTurn κ j := by
  have key := flat_transport_eq (isOpen_kzRegion (m + 1)) (starConvex_kzRegion (m + 1))
    (kzFormOf_isFlatOn_region κ D.fourT) (fun t ht => genPath_mem j ht)
    (fun t _ => (hasDerivAt_genPath j t).hasDerivWithinAt)
    (continuous_genPath' j).continuousOn hU
  rw [genPath_zero, genPath_one] at key
  rw [halfTurn, Units.val_mul, Units.eq_mul_inv_iff_mul_eq]
  exact key

/-- The image `S_j T_j` of the `j`-th Artin generator. -/
noncomputable def gen (j : Fin m) : Aˣ := D.S j * D.halfTurn κ j

lemma gen_val (j : Fin m) : (D.gen κ j : A) = D.S j * D.halfTurn κ j := rfl

/-- `Ψ(S, σ) = S Φ(p_σ)`, for `Φ` the transport from the centre of the star-shaped region. -/
noncomputable def psi (S : A) (σ : Equiv.Perm (Fin (m + 1))) : A :=
  S * radialTransport (kzFormOf D.Ω κ) (kzCenter (m + 1)) (basePt σ)

/-- **Key identity.** If `S` carries the residues by `σ` and `σ⁻¹ j < σ⁻¹ (j+1)`, then
`S_j T_j Ψ(S, σ) = Ψ(S_j S, s_j σ)`. -/
theorem gen_mul_psi (j : Fin m) {S : Aˣ} {σ : Equiv.Perm (Fin (m + 1))}
    (hS : Carries D.Ω (S : A) σ) (hσ : σ⁻¹ j.castSucc < σ⁻¹ j.succ) :
    D.gen κ j * D.psi κ S σ = D.psi κ ↑(D.S j * S) (adjSwap j * σ) := by
  obtain ⟨U, hU⟩ := exists_isFundSol (continuousOn_coeffOf κ D.fourT j)
  have hV := IsTransport.conj_of_carries κ hS hU
  have key := flat_transport_eq (isOpen_kzRegion (m + 1)) (starConvex_kzRegion (m + 1))
    (kzFormOf_isFlatOn_region κ D.fourT) (fun t ht => genPath_comp_mem j σ hσ ht)
    (fun t _ => (hasDerivAt_genPath_comp j σ t).hasDerivWithinAt)
    (continuous_genPath'_comp j σ).continuousOn hV
  simp only [genPath_zero, genPath_one, basePt_comp, one_mul] at key
  rw [psi, psi, adjSwap, ← key, gen_val, ← D.halfTurn_eq κ j hU, Units.val_mul]
  simp only [mul_assoc, Units.mul_inv_cancel_left]

lemma isUnit_psi_one : IsUnit (D.psi κ 1 1) := by
  rw [psi, one_mul]
  exact D.isUnit_radial κ 1

lemma psi_cancel {x y : A} (h : x * D.psi κ 1 1 = y * D.psi κ 1 1) : x = y :=
  (D.isUnit_psi_one κ).mul_right_cancel h

lemma gen_braid (i k : Fin m) (hk : (k : ℕ) = i + 1) :
    D.gen κ i * D.gen κ k * D.gen κ i = D.gen κ k * D.gen κ i * D.gen κ k := by
  refine Units.ext (D.psi_cancel κ ?_)
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hck : ((k.castSucc : Fin (m + 1)) : ℕ) = k := rfl
  have hsk : ((k.succ : Fin (m + 1)) : ℕ) = k + 1 := rfl
  have h1 : Carries D.Ω ((1 : Aˣ) : A) 1 := Carries.one _
  have hi : Carries D.Ω ((D.S i * 1 : Aˣ) : A) (adjSwap i * 1) := (D.carries i).mul h1
  have hk' : Carries D.Ω ((D.S k * 1 : Aˣ) : A) (adjSwap k * 1) := (D.carries k).mul h1
  have L1 := D.gen_mul_psi κ i h1 (by simp)
  have L2 := D.gen_mul_psi κ k hi (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hck, hsk]
    split_ifs <;> omega)
  have L3 := D.gen_mul_psi κ i (S := D.S k * (D.S i * 1)) ((D.carries k).mul hi) (by
    apply order_of_val
    simp only [mul_one, mul_inv_rev, adjSwap_inv, Equiv.Perm.coe_mul, Function.comp_apply,
      adjSwap_val, hci, hsi]
    split_ifs <;> omega)
  have R1 := D.gen_mul_psi κ k h1 (by simp)
  have R2 := D.gen_mul_psi κ i hk' (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hci, hsi]
    split_ifs <;> omega)
  have R3 := D.gen_mul_psi κ k (S := D.S i * (D.S k * 1)) ((D.carries i).mul hk') (by
    apply order_of_val
    simp only [mul_one, mul_inv_rev, adjSwap_inv, Equiv.Perm.coe_mul, Function.comp_apply,
      adjSwap_val, hck, hsk]
    split_ifs <;> omega)
  rw [Units.val_one] at L1 R1
  simp only [Units.val_mul (D.gen κ _), mul_assoc]
  rw [L1, L2, L3, R1, R2, R3]
  simp only [mul_one, ← mul_assoc, adjSwap_braid i k hk, D.braid i k hk]

lemma gen_comm (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) :
    D.gen κ i * D.gen κ j = D.gen κ j * D.gen κ i := by
  refine Units.ext (D.psi_cancel κ ?_)
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hcj : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsj : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  have h1 : Carries D.Ω ((1 : Aˣ) : A) 1 := Carries.one _
  have L1 := D.gen_mul_psi κ j h1 (by simp)
  have L2 := D.gen_mul_psi κ i (S := D.S j * 1) ((D.carries j).mul h1) (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hci, hsi]
    split_ifs <;> omega)
  have R1 := D.gen_mul_psi κ i h1 (by simp)
  have R2 := D.gen_mul_psi κ j (S := D.S i * 1) ((D.carries i).mul h1) (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hcj, hsj]
    split_ifs <;> omega)
  rw [Units.val_one] at L1 R1
  simp only [Units.val_mul (D.gen κ _), mul_assoc]
  rw [L1, L2, R1, R2]
  simp only [mul_one, adjSwap_comm i j h, D.comm i j h]

lemma lift_gen_relators : ∀ r ∈ braidRelators m, FreeGroup.lift (D.gen κ) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [D.gen_comm κ i j hij]; group
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [D.gen_braid κ i ⟨(i : ℕ) + 1, h⟩ rfl, mul_inv_cancel]

/-- **The monodromy representation** `B_{m+1} → Aˣ`, `σ_j ↦ S_j T_j`. -/
noncomputable def monodromyRep : BraidGroup m →* Aˣ :=
  PresentedGroup.toGroup (D.lift_gen_relators κ)

@[simp] theorem monodromyRep_σ (j : Fin m) :
    (D.monodromyRep κ (σ j) : A) = D.S j * D.halfTurn κ j :=
  congrArg Units.val (PresentedGroup.toGroup.of (D.lift_gen_relators κ) (x := j))

/-- At `κ = 0` the monodromy is the braided lift `σ_j ↦ S_j`. -/
theorem monodromyRep_zero_σ (j : Fin m) : D.monodromyRep 0 (σ j) = D.S j := by
  ext
  rw [monodromyRep_σ, ← D.halfTurn_eq 0 j (U := fun _ => 1) ⟨rfl, fun t _ => by
    simpa [kzFormOf_apply] using (hasDerivWithinAt_const t (Icc (0:ℝ) 1) (1 : A))⟩, mul_one]

/-- What commutes with the residues commutes with the transport. -/
lemma commute_halfTurn {c : A} (hc : ∀ a b, Commute c (D.Ω a b)) (j : Fin m) :
    Commute c (D.halfTurn κ j : A) := by
  have hform : ∀ z u, Commute c (kzFormOf D.Ω κ z u) := fun z u => by
    rw [kzFormOf_apply]
    exact (Commute.sum_right _ _ _ fun a _ => Commute.sum_right _ _ _ fun b _ =>
      (hc a b).smul_right _).smul_right _
  obtain ⟨U, hU⟩ := exists_isFundSol (continuousOn_coeffOf κ D.fourT j)
  have hX := continuousOn_coeffOf κ D.fourT j
  -- `c U` and `U c` solve the same linear equation with the same initial value
  have h := linear_eqOn_of_hasDerivWithinAt hX
    (W := fun t => c * U t) (W' := fun t => U t * c)
    (fun t ht => ((hU.2 t ht).const_mul c).congr_deriv (by
      rw [← mul_assoc, (hform _ _).eq, mul_assoc]))
    (fun t ht => ((hU.2 t ht).mul_const c).congr_deriv (mul_assoc _ _ _))
    (by simp [hU.1])
  rw [← D.halfTurn_eq κ j hU]
  exact h ⟨zero_le_one, le_rfl⟩

/-- What commutes with the residues and the lifts `S_j` commutes with the monodromy. -/
theorem commute_monodromyRep {c : A} (hc : ∀ a b, Commute c (D.Ω a b))
    (hS : ∀ j, Commute c (D.S j : A)) (b : BraidGroup m) :
    Commute c (D.monodromyRep κ b : A) := by
  induction b using PresentedGroup.induction_on with
  | _ w =>
    induction w using FreeGroup.induction_on with
    | C1 => simp
    | of j =>
      show Commute c (D.monodromyRep κ (σ j) : A)
      rw [monodromyRep_σ]
      exact (hS j).mul_right (D.commute_halfTurn κ hc j)
    | inv_of j ih =>
      rw [map_inv, map_inv]
      exact ih.units_inv_right
    | mul x y hx hy =>
      rw [map_mul, map_mul, Units.val_mul]
      exact hx.mul_right hy

end BraidedResidues

end KZHolonomy
