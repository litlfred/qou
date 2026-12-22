import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep.ContinuousOnGenCoeff
import MathlibExt.KZHolonomy.EquivariantResidues
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.IsTransportCompPerm
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathCompMem
import HeckeTemperleyLieb.BraidGroup
import QOU.Core.KZHolonomyBraidRep
import QOU.Core.CutLimit

/-!
# The KZ holonomy representation of the braid group

Fix a complete normed `ℂ`-algebra `A`, a representation `ρ : S_{m+1} →* A` of the symmetric
group, and complex numbers `κ, c`.  The KZ form

    ω(z)(u) = κ Σ_{a,b} (u_a − u_b)/(z_a − z_b) · (ρ(s_ab) − c)

is flat on configuration space (`kzForm_isFlatOn`), hence on the star-shaped region
`D = kzRegion (m+1)`.  Write `Φ(z)` for the transport of `ω` along the segment from the
centre of `D` to `z`, and for a permutation `σ` put

    Ψ(σ) = ρ(σ) Φ(p_σ),     p_σ = (σ 0, …, σ m) ∈ ℝ^{m+1}.

Let `T_j` be the transport of `ω` along the half-turn `γ_j` exchanging the points at
positions `j, j+1`, and `g_j = ρ(s_j) T_j`.

**Key identity** (`gen_mul_psi`).  If `σ⁻¹ j < σ⁻¹ (j+1)` then `g_j Ψ(σ) = Ψ(s_j σ)`.
The permuted half-turn `γ_j ∘ σ` runs inside `D` from `p_σ` to `p_{s_j σ}`, its transport is
`ρ(σ)⁻¹ T_j ρ(σ)` by equivariance of `ω`, and transport inside the star-shaped flat region
depends only on endpoints (`flat_transport_eq`).

**Braid relations.**  Applying both sides of `σ_j σ_{j+1} σ_j = σ_{j+1} σ_j σ_{j+1}`
(resp. `σ_i σ_j = σ_j σ_i`, `|i − j| ≥ 2`) to `Ψ(1)` and using the key identity three
(resp. two) times, each order condition being checked on the strands, both sides send `Ψ(1)`
to `Ψ` of the same permutation.  Since `Ψ(1) = Φ(p_1)` is a unit, the relations hold in `A`.
This yields

    kzBraidRep ρ κ c : BraidGroup m →* Aˣ,     σ_j ↦ ρ(s_j) T_j,

and at `κ = 0` the transport is trivial, so `σ_j ↦ ρ(s_j)` (`kzBraidRep_zero_σ`).

Since step 2a of the higher-spin Drinfeld–Kohno plan, the construction is carried out first for
any 4T residues `Ω` permuted equivariantly by a representation `P` (section `General`,
`kzBraidRepOf`); the declarations above are its case `P = ρ`, `Ω = resid ρ c`
(`kzResidue_fourT`, `General.permResid_equivariant`), with the same names and statements as
before. For spin `j`, `kzBraidRepBlock` takes the block residues of a cabled representation.

The file is one link of a chain of 5 modules under `BraidRep/` (one archimedean step per module, per the precedent of #15725); this one is step 5. Import `QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep` for all of them.
-/

set_option autoImplicit false

open Set
namespace KZHolonomy
open QOU.MathlibExt.Braid
variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
/-! ## General residues

The construction for any residue family `Ω` with the 4T relations (`General.FourT Ω`: the form
is flat, `kz_isFlatOn_region`) and a representation `P : S_{m+1} →* A` that permutes the
residues with the points (`General.Equivariant P Ω`: the permuted transport is
`P(π)⁻¹ U P(π)`, `IsTransport.comp_permOf`). Nothing else in the proof uses `P` or `Ω`. Step 2a
of the higher-spin Drinfeld–Kohno plan (`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`,
bean `qou-86jb`). The permutation case `P = ρ`, `Ω = resid ρ c` follows in the next section, with
the names and statements the file always had; the spin-`j` case is `kzBraidRepBlock`. -/

section General

variable (P : Equiv.Perm (Fin (m + 1)) →* A) {Ω : Fin (m + 1) → Fin (m + 1) → A}
  (hΩ : General.FourT Ω) (κ : ℂ)

/-- The transport of the KZ connection along the half-turn `γ_j`, as a function of time. -/
noncomputable def genFundOf (j : Fin m) : ℝ → A :=
  Classical.choose (exists_isFundSol (continuousOn_genCoeffOf hΩ κ j))

lemma genFundOf_spec (j : Fin m) :
    IsTransport (kzFormOf Ω κ) (genPath j) (genPath' j) (genFundOf hΩ κ j) :=
  Classical.choose_spec (exists_isFundSol (continuousOn_genCoeffOf hΩ κ j))

/-- Located-cut certificate routing `genFundOf`: for any rational functional `φ : A → ℚ`, the
initial-time evaluation `φ (genFundOf hΩ κ j 0)` converges as a constant rational sequence cut
(`QOU.Core.CutLimit.ConvergesTo`) to `φ 1`. -/
def genFundOf_start_convergesTo (φ : A → ℚ) (j : Fin m) :
    PLift (QOU.Core.CutLimit.ConvergesTo (fun _ : ℕ => φ (genFundOf hΩ κ j 0)) (φ 1)) :=
  ⟨QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
    rw [(genFundOf_spec hΩ κ j).1, sub_self, abs_zero, zero_div]⟩

/-- The image `g_j = P(s_j) T_j` of the `j`-th Artin generator. -/
noncomputable def genImageOf (j : Fin m) : A := P (adjSwap j) * genFundOf hΩ κ j 1

/-- `Ψ(σ) = P(σ) Φ(p_σ)`. -/
noncomputable def psiOf (Ω : Fin (m + 1) → Fin (m + 1) → A) (κ : ℂ) (σ : Equiv.Perm (Fin (m + 1))) :
    A :=
  P σ * radialTransport (kzFormOf Ω κ) (kzCenter (m + 1)) (basePt σ)

variable {P}

/-- **Key identity.** If `σ⁻¹ j < σ⁻¹ (j+1)` then `g_j Ψ(σ) = Ψ(s_j σ)`. -/
theorem gen_mul_psiOf (hP : General.Equivariant P Ω) (j : Fin m) (σ : Equiv.Perm (Fin (m + 1)))
    (hσ : σ⁻¹ j.castSucc < σ⁻¹ j.succ) :
    genImageOf P hΩ κ j * psiOf P Ω κ σ = psiOf P Ω κ (adjSwap j * σ) := by
  have hV := (genFundOf_spec hΩ κ j).comp_permOf hP σ
  have key := flat_transport_eq (isOpen_kzRegion (m + 1)) (starConvex_kzRegion (m + 1))
    (kz_isFlatOn_region hΩ κ) (fun t ht => genPath_comp_mem j σ hσ ht)
    (fun t _ => (hasDerivAt_genPath_comp j σ t).hasDerivWithinAt)
    (continuous_genPath'_comp j σ).continuousOn hV
  simp only [genPath_zero, genPath_one, basePt_comp, one_mul] at key
  unfold genImageOf psiOf
  rw [map_mul, adjSwap, ← key]
  calc P (Equiv.swap j.castSucc j.succ) * genFundOf hΩ κ j 1 *
        (P σ * radialTransport (kzFormOf Ω κ) (kzCenter (m + 1)) (basePt σ))
      = P (Equiv.swap j.castSucc j.succ) * (P σ * P σ⁻¹) * genFundOf hΩ κ j 1 *
          (P σ * radialTransport (kzFormOf Ω κ) (kzCenter (m + 1)) (basePt σ)) := by
        rw [rho_mul_inv, mul_one]
    _ = _ := by simp only [mul_assoc]

variable (P)

lemma isUnit_genImageOf (j : Fin m) : IsUnit (genImageOf P hΩ κ j) :=
  (isUnit_rho_adjSwap P j).mul
    (IsFundSol.isUnit (continuousOn_genCoeffOf hΩ κ j) (genFundOf_spec hΩ κ j) 1
      ⟨zero_le_one, le_rfl⟩)

include hΩ in
lemma isUnit_psiOf_one : IsUnit (psiOf P Ω κ 1) := by
  unfold psiOf
  rw [map_one, one_mul]
  exact isUnit_radialTransport (starConvex_kzRegion (m + 1)) (kz_isFlatOn_region hΩ κ)
    (basePt_mem 1)

/-! ### The representation -/

include hΩ in
lemma psiOf_cancel {x y : A} (h : x * psiOf P Ω κ 1 = y * psiOf P Ω κ 1) : x = y :=
  (isUnit_psiOf_one P hΩ κ).mul_right_cancel h

variable {P}

lemma gen_braidOf (hP : General.Equivariant P Ω) (i k : Fin m) (hk : (k : ℕ) = i + 1) :
    genImageOf P hΩ κ i * genImageOf P hΩ κ k * genImageOf P hΩ κ i =
      genImageOf P hΩ κ k * genImageOf P hΩ κ i * genImageOf P hΩ κ k := by
  refine psiOf_cancel P hΩ κ ?_
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hck : ((k.castSucc : Fin (m + 1)) : ℕ) = k := rfl
  have hsk : ((k.succ : Fin (m + 1)) : ℕ) = k + 1 := rfl
  have L1 := gen_mul_psiOf hΩ κ hP i 1 (by simp)
  have L2 := gen_mul_psiOf hΩ κ hP k (adjSwap i * 1) (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hck, hsk]
    split_ifs <;> omega)
  have L3 := gen_mul_psiOf hΩ κ hP i (adjSwap k * (adjSwap i * 1)) (by
    apply order_of_val
    simp only [mul_one, mul_inv_rev, adjSwap_inv, Equiv.Perm.coe_mul, Function.comp_apply,
      adjSwap_val, hci, hsi]
    split_ifs <;> omega)
  have R1 := gen_mul_psiOf hΩ κ hP k 1 (by simp)
  have R2 := gen_mul_psiOf hΩ κ hP i (adjSwap k * 1) (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hci, hsi]
    split_ifs <;> omega)
  have R3 := gen_mul_psiOf hΩ κ hP k (adjSwap i * (adjSwap k * 1)) (by
    apply order_of_val
    simp only [mul_one, mul_inv_rev, adjSwap_inv, Equiv.Perm.coe_mul, Function.comp_apply,
      adjSwap_val, hck, hsk]
    split_ifs <;> omega)
  calc genImageOf P hΩ κ i * genImageOf P hΩ κ k * genImageOf P hΩ κ i * psiOf P Ω κ 1
      = genImageOf P hΩ κ i * (genImageOf P hΩ κ k * (genImageOf P hΩ κ i * psiOf P Ω κ 1)) := by
        simp only [mul_assoc]
    _ = psiOf P Ω κ (adjSwap i * (adjSwap k * (adjSwap i * 1))) := by rw [L1, L2, L3]
    _ = psiOf P Ω κ (adjSwap k * (adjSwap i * (adjSwap k * 1))) := by
        simp only [mul_one, ← mul_assoc, adjSwap_braid i k hk]
    _ = genImageOf P hΩ κ k * (genImageOf P hΩ κ i * (genImageOf P hΩ κ k * psiOf P Ω κ 1)) := by
        rw [R1, R2, R3]
    _ = _ := by simp only [mul_assoc]

lemma gen_commOf (hP : General.Equivariant P Ω) (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) :
    genImageOf P hΩ κ i * genImageOf P hΩ κ j = genImageOf P hΩ κ j * genImageOf P hΩ κ i := by
  refine psiOf_cancel P hΩ κ ?_
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hcj : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsj : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  have L1 := gen_mul_psiOf hΩ κ hP j 1 (by simp)
  have L2 := gen_mul_psiOf hΩ κ hP i (adjSwap j * 1) (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hci, hsi]
    split_ifs <;> omega)
  have R1 := gen_mul_psiOf hΩ κ hP i 1 (by simp)
  have R2 := gen_mul_psiOf hΩ κ hP j (adjSwap i * 1) (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hcj, hsj]
    split_ifs <;> omega)
  calc genImageOf P hΩ κ i * genImageOf P hΩ κ j * psiOf P Ω κ 1
      = genImageOf P hΩ κ i * (genImageOf P hΩ κ j * psiOf P Ω κ 1) := mul_assoc _ _ _
    _ = psiOf P Ω κ (adjSwap i * (adjSwap j * 1)) := by rw [L1, L2]
    _ = psiOf P Ω κ (adjSwap j * (adjSwap i * 1)) := by
        simp only [mul_one, adjSwap_comm i j h]
    _ = genImageOf P hΩ κ j * (genImageOf P hΩ κ i * psiOf P Ω κ 1) := by rw [R1, R2]
    _ = _ := (mul_assoc _ _ _).symm

variable (P)

/-- The generator images as units. -/
noncomputable def genUnitOf (j : Fin m) : Aˣ := (isUnit_genImageOf P hΩ κ j).unit

lemma genUnitOf_val (j : Fin m) : (genUnitOf P hΩ κ j : A) = genImageOf P hΩ κ j := rfl

variable {P}

lemma lift_genUnitOf_relators (hP : General.Equivariant P Ω) :
    ∀ r ∈ braidRelators m, FreeGroup.lift (genUnitOf P hΩ κ) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · have hc : genUnitOf P hΩ κ i * genUnitOf P hΩ κ j = genUnitOf P hΩ κ j * genUnitOf P hΩ κ i :=
      Units.ext (by simpa [genUnitOf_val] using gen_commOf hΩ κ hP i j hij)
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [hc]; group
  · set k : Fin m := ⟨(i : ℕ) + 1, h⟩
    have hb : genUnitOf P hΩ κ i * genUnitOf P hΩ κ k * genUnitOf P hΩ κ i =
        genUnitOf P hΩ κ k * genUnitOf P hΩ κ i * genUnitOf P hΩ κ k :=
      Units.ext (by simpa [genUnitOf_val] using gen_braidOf hΩ κ hP i k rfl)
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [hb, mul_inv_cancel]

/-- **The KZ holonomy representation for general residues** `θ : B_{m+1} → Aˣ`,
`σ_j ↦ P(s_j) T_j`. -/
noncomputable def kzBraidRepOf (hP : General.Equivariant P Ω) : BraidGroup m →* Aˣ :=
  PresentedGroup.toGroup (lift_genUnitOf_relators hΩ κ hP)

@[simp] theorem kzBraidRepOf_σ (hP : General.Equivariant P Ω) (j : Fin m) :
    (kzBraidRepOf hΩ κ hP (σ j) : A) = P (adjSwap j) * genFundOf hΩ κ j 1 := by
  exact congrArg Units.val (PresentedGroup.toGroup.of (lift_genUnitOf_relators hΩ κ hP) (x := j))

/-- At `κ = 0` the connection vanishes, so the holonomy representation is `P` pulled back along
`σ_j ↦ s_j`. -/
theorem kzBraidRepOf_zero_σ (hP : General.Equivariant P Ω) (j : Fin m) :
    (kzBraidRepOf hΩ 0 hP (σ j) : A) = P (adjSwap j) := by
  rw [kzBraidRepOf_σ]
  have hU := genFundOf_spec hΩ 0 j
  have hX : ContinuousOn (fun t => kzFormOf Ω 0 (genPath j t) (genPath' j t)) (Icc 0 1) :=
    continuousOn_genCoeffOf hΩ 0 j
  have h1 := linear_eqOn_of_hasDerivWithinAt hX hU.2
    (W' := fun _ => (1 : A)) (fun t _ => by
      simpa [kzFormOf_apply] using (hasDerivWithinAt_const t (Icc (0:ℝ) 1) (1 : A)))
    hU.1 ⟨zero_le_one, le_rfl⟩
  rw [h1, mul_one]

/-! ### Spin `j`: block residues -/

/-- **The spin-`j` KZ holonomy representation.** For a representation `ρ` of the symmetric
group on the strands `Fin (m+1) × Fin bl` (blocks of `bl = 2j` strands), the block residues
`B(P,Q) = Σ_{i,j} (ρ(s_{(P,i),(Q,j)}) − c)` satisfy 4T and are permuted by the block
permutations, so they give a braid group representation on `m + 1` blocks. -/
noncomputable def kzBraidRepBlock {bl : ℕ} (ρ : Equiv.Perm (Fin (m + 1) × Fin bl) →* A)
    (c κ : ℂ) : BraidGroup m →* Aˣ :=
  kzBraidRepOf (General.blockSum_fourT (General.permResid_pairFourT ρ c)) κ
    (General.blockSum_equivariant (General.permResid_equivariant ρ c))

end General

/-! ## Permutation residues -/

variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (κ c : ℂ)


/-- The permutation residues satisfy 4T. -/
private lemma residFourT : General.FourT (resid ρ c) := kzResidue_fourT ρ c

/-- The permutation residues are permuted by `ρ`. -/
private lemma residEquiv : General.Equivariant ρ (resid ρ c) :=
  General.permResid_equivariant ρ c

/-- The transport of the KZ connection along the half-turn `γ_j`, as a function of time. -/
noncomputable def genFund (j : Fin m) : ℝ → A := genFundOf (residFourT ρ c) κ j

lemma genFund_spec (j : Fin m) :
    IsTransport (kzForm ρ κ c) (genPath j) (genPath' j) (genFund ρ κ c j) :=
  genFundOf_spec (residFourT ρ c) κ j

/-- The image `g_j = ρ(s_j) T_j` of the `j`-th Artin generator. -/
noncomputable def genImage (j : Fin m) : A := ρ (adjSwap j) * genFund ρ κ c j 1

/-- `Ψ(σ) = ρ(σ) Φ(p_σ)`. -/
noncomputable def psi (σ : Equiv.Perm (Fin (m + 1))) : A :=
  ρ σ * radialTransport (kzForm ρ κ c) (kzCenter (m + 1)) (basePt σ)

/-- **Key identity.** If `σ⁻¹ j < σ⁻¹ (j+1)` then `g_j Ψ(σ) = Ψ(s_j σ)`. -/
theorem gen_mul_psi (j : Fin m) (σ : Equiv.Perm (Fin (m + 1)))
    (hσ : σ⁻¹ j.castSucc < σ⁻¹ j.succ) :
    genImage ρ κ c j * psi ρ κ c σ = psi ρ κ c (adjSwap j * σ) :=
  gen_mul_psiOf (residFourT ρ c) κ (residEquiv ρ c) j σ hσ

lemma isUnit_genImage (j : Fin m) : IsUnit (genImage ρ κ c j) :=
  isUnit_genImageOf ρ (residFourT ρ c) κ j

lemma isUnit_psi_one : IsUnit (psi ρ κ c 1) :=
  isUnit_psiOf_one ρ (residFourT ρ c) κ

/-! ### The representation -/

lemma psi_cancel {x y : A} (h : x * psi ρ κ c 1 = y * psi ρ κ c 1) : x = y :=
  psiOf_cancel ρ (residFourT ρ c) κ h

lemma gen_braid (i k : Fin m) (hk : (k : ℕ) = i + 1) :
    genImage ρ κ c i * genImage ρ κ c k * genImage ρ κ c i =
      genImage ρ κ c k * genImage ρ κ c i * genImage ρ κ c k :=
  gen_braidOf (residFourT ρ c) κ (residEquiv ρ c) i k hk

lemma gen_comm (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) :
    genImage ρ κ c i * genImage ρ κ c j = genImage ρ κ c j * genImage ρ κ c i :=
  gen_commOf (residFourT ρ c) κ (residEquiv ρ c) i j h

/-- The generator images as units. -/
noncomputable def genUnit (j : Fin m) : Aˣ := (isUnit_genImage ρ κ c j).unit

lemma genUnit_val (j : Fin m) : (genUnit ρ κ c j : A) = genImage ρ κ c j := rfl

lemma lift_genUnit_relators :
    ∀ r ∈ braidRelators m, FreeGroup.lift (genUnit ρ κ c) r = 1 :=
  lift_genUnitOf_relators (residFourT ρ c) κ (residEquiv ρ c)

/-- **The KZ holonomy representation** `θ : B_{m+1} → Aˣ`, `σ_j ↦ ρ(s_j) T_j`. -/
noncomputable def kzBraidRep : BraidGroup m →* Aˣ :=
  PresentedGroup.toGroup (lift_genUnit_relators ρ κ c)

@[simp] theorem kzBraidRep_σ (j : Fin m) :
    (kzBraidRep ρ κ c (σ j) : A) = ρ (adjSwap j) * genFund ρ κ c j 1 := by
  exact congrArg Units.val (PresentedGroup.toGroup.of (lift_genUnit_relators ρ κ c) (x := j))

/-- At `κ = 0` the connection vanishes, so the holonomy representation is the
symmetric-group representation `ρ` pulled back along `σ_j ↦ s_j`. -/
theorem kzBraidRep_zero_σ (j : Fin m) :
    (kzBraidRep ρ 0 c (σ j) : A) = ρ (adjSwap j) := by
  rw [kzBraidRep_σ]
  exact (kzBraidRepOf_σ (residFourT ρ c) 0 (residEquiv ρ c) j).symm.trans
    (kzBraidRepOf_zero_σ (residFourT ρ c) (residEquiv ρ c) j)

/-- Located-cut certificate routing `genFund`: for any rational functional `φ : A → ℚ`, the
initial-time evaluation `φ (genFund ρ κ c j 0)` and the zero-coupling endpoint evaluation
`φ (genFund ρ 0 c j 1)` of the KZ fundamental transport `genFund` converge as constant rational
sequence cuts (`QOU.Core.CutLimit.ConvergesTo`) to `φ 1`. -/
def genFund_endpoint_convergesTo (φ : A → ℚ) (j : Fin m) :
    PLift (QOU.Core.CutLimit.ConvergesTo (fun _ : ℕ => φ (genFund ρ κ c j 0)) (φ 1) ∧
      QOU.Core.CutLimit.ConvergesTo (fun _ : ℕ => φ (genFund ρ 0 c j 1)) (φ 1)) :=
  ⟨⟨QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
      rw [(genFund_spec ρ κ c j).1, sub_self, abs_zero, zero_div],
    QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
      have hU := genFund_spec ρ 0 c j
      have hX : ContinuousOn (fun t => kzForm ρ 0 c (genPath j t) (genPath' j t)) (Icc 0 1) :=
        continuousOn_genCoeff ρ 0 c j
      have h1 := linear_eqOn_of_hasDerivWithinAt hX hU.2
        (W' := fun _ => (1 : A)) (fun t _ => by
          simpa [kzForm_zero] using (hasDerivWithinAt_const t (Icc (0:ℝ) 1) (1 : A)))
        hU.1 ⟨zero_le_one, le_rfl⟩
      rw [h1, sub_self, abs_zero, zero_div]⟩⟩

end KZHolonomy


