/-
# The one-sided flavour vertex is a non-letter element, and it is (almost) forced

Bean `qou-hlx7` (epic `qou-qs0e`). Follows `HelicityCommonSource.lean` (bean `qou-hlx6`),
whose `no_one_sided_letter` proves that a flavour flip acting on ONE eigenline only is a
Hecke letter at no parameter (unless `q² = 1`). This file asks the next question: is
there a NON-letter element of the algebra that does it, and is it canonical?

Fix one letter `s` (`s² = h s + 1`, `h = q − q⁻¹`, `q ≠ 0`, `[2] := q + q⁻¹ ≠ 0`) in a
`K`-algebra `A`, with eigenprojectors `P₊` (eigenvalue `q`) and `P₋` (eigenvalue `−q⁻¹`).

## What this file proves

* `J := P₊ − P₋` satisfies `J² = 1` (`grading_sq`), commutes with `s` (`grading_comm`),
  and `[2]·J = s + s⁻¹` (`two_smul_grading`). It is bar-invariant: the orientation flip
  fixes it (`grading_flip`).
* The **L-only flip** `W_L := P₊ s⁻¹ P₊ + P₋ s P₋` equals `q⁻¹ J` (`oneSidedL_eq`); the
  **R-only flip** `W_R := P₊ s P₊ + P₋ s⁻¹ P₋` equals `q J` (`oneSidedR_eq`). Each acts as
  required on the two eigenlines (`oneSidedL_mul_Pp`, `oneSidedL_mul_Pm`, …), so by
  `no_one_sided_letter` neither is a letter (`oneSidedL_not_letter`).
* **Uniqueness** (`eq_of_eigen_action`): ANY `x ∈ A` with `x P₊ = a P₊`, `x P₋ = b P₋`
  equals `a P₊ + b P₋`. So once "which line, and to which eigenvalue" is fixed, the vertex
  is forced — but the choice of line is not: there are exactly two one-sided flips
  (L-only, R-only), they are mutually inverse (`oneSidedL_mul_oneSidedR`), and the bar
  involution exchanges them (`oneSidedL_flip`). That two-element family is the finding.
* **The corpus already carries `J`.** The mixed `ud` crossing letter `s − h/2` of the
  nucleon word equals `([2]/2)·J` (`ud_letter_eq_grading`). OBSERVATION, not an
  identification: nothing here says this letter IS a weak vertex.
* On the formal-`h` NF algebra (6a's `netFlavour`): `[2]J = σ + σ⁻¹` has net flavour
  `−1 = 0 + (−1)` (`netFlavour_grading`) — the grading reads as the SUM of the two
  flavours, not as either one.

Base ring (§7c): generic `[CommRing K] [Ring A] [Algebra K A]` with `q⁻¹ = Ring.inverse q`
(`IsUnit q`, `IsUnit (q + q⁻¹)`); the field statements are corollaries in section `Abstract`;
formal-`h` part over generic `[CommRing R]`. No `ℝ`.

-- Ref: [kazhdan-lusztig1979] https://doi.org/10.1007/BF01390031
-/
import QOU.Confinement.HelicityCommonSource

namespace QOU.QuarkState.OneSidedWeakVertex

open QOU.QuarkState.Helicity

section AbstractRing

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
variable {q : K} {s : A}

local notation "ri" => Ring.inverse

/-- The chirality grading `J = P₊ − P₋`. -/
noncomputable def grading (q : K) (s : A) : A := Pp q s - Pm q s

/-- The L-only flavour flip `P₊ s⁻¹ P₊ + P₋ s P₋`. -/
noncomputable def oneSidedL (q : K) (s : A) : A :=
  Pp q s * flip q s * Pp q s + Pm q s * s * Pm q s

/-- The R-only flavour flip `P₊ s P₊ + P₋ s⁻¹ P₋`. -/
noncomputable def oneSidedR (q : K) (s : A) : A :=
  Pp q s * s * Pp q s + Pm q s * flip q s * Pm q s

theorem Pm_mul_PpR (hq : IsUnit q) (hs : IsLetter q s) : Pm q s * Pp q s = 0 := by
  have e := eigen_plusR hq hs
  unfold Pm
  rw [smul_mul_assoc, sub_mul, e, smul_mul_assoc, one_mul, sub_self, smul_zero]

theorem Pm_idemR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    Pm q s * Pm q s = Pm q s := by
  have h1 : Pm q s * (Pp q s + Pm q s) = Pm q s := by rw [Pp_add_PmR hq2, mul_one]
  rwa [mul_add, Pm_mul_PpR hq hs, zero_add] at h1

theorem Pp_comm : s * Pp q s = Pp q s * s := by
  unfold Pp
  rw [mul_smul_comm, smul_mul_assoc, mul_add, add_mul, mul_smul_comm, smul_mul_assoc,
    mul_one, one_mul]

theorem Pm_comm : s * Pm q s = Pm q s * s := by
  unfold Pm
  rw [mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc,
    mul_one, one_mul]

theorem Pp_eigen_rightR (hq : IsUnit q) (hs : IsLetter q s) : Pp q s * s = q • Pp q s := by
  rw [← Pp_comm, eigen_plusR hq hs]

theorem Pm_eigen_rightR (hq : IsUnit q) (hs : IsLetter q s) :
    Pm q s * s = (-ri q) • Pm q s := by
  rw [← Pm_comm, eigen_minusR hq hs]

theorem eq_of_eigen_actionR (hq2 : IsUnit (q + ri q)) {x : A} {a b : K}
    (ha : x * Pp q s = a • Pp q s) (hb : x * Pm q s = b • Pm q s) :
    x = a • Pp q s + b • Pm q s := by
  calc x = x * (Pp q s + Pm q s) := by rw [Pp_add_PmR hq2, mul_one]
    _ = a • Pp q s + b • Pm q s := by rw [mul_add, ha, hb]

theorem grading_sqR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    grading q s * grading q s = 1 := by
  unfold grading
  rw [sub_mul, mul_sub, mul_sub, Pp_idemR hq hq2 hs, Pm_idemR hq hq2 hs, Pp_mul_PmR hq hs,
    Pm_mul_PpR hq hs, sub_zero, zero_sub, sub_neg_eq_add, Pp_add_PmR hq2]

theorem grading_comm : s * grading q s = grading q s * s := by
  unfold grading; rw [mul_sub, sub_mul, Pp_comm, Pm_comm]

theorem two_smul_gradingR (hq2 : IsUnit (q + ri q)) :
    (q + ri q) • grading q s = s + flip q s := by
  unfold grading Pp Pm Helicity.flip
  rw [← smul_sub, smul_smul, Ring.mul_inverse_cancel _ hq2, one_smul]
  module

theorem grading_flipR (hq : IsUnit q ∨ q = 0) : grading (ri q) (flip q s) = grading q s := by
  unfold grading; rw [flip_PpR hq, flip_PmR hq]

theorem grading_mul_PpR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    grading q s * Pp q s = Pp q s := by
  unfold grading; rw [sub_mul, Pp_idemR hq hq2 hs, Pm_mul_PpR hq hs, sub_zero]

theorem grading_mul_PmR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    grading q s * Pm q s = -Pm q s := by
  unfold grading; rw [sub_mul, Pm_idemR hq hq2 hs, Pp_mul_PmR hq hs, zero_sub]

theorem flip_mul_Pp_rightR (hq : IsUnit q) (hs : IsLetter q s) :
    Pp q s * flip q s = ri q • Pp q s := by
  unfold Helicity.flip
  rw [mul_sub, Pp_eigen_rightR hq hs, mul_smul_comm, mul_one, ← sub_smul]
  congr 1; ring

theorem flip_mul_Pm_rightR (hq : IsUnit q) (hs : IsLetter q s) :
    Pm q s * flip q s = (-q) • Pm q s := by
  unfold Helicity.flip
  rw [mul_sub, Pm_eigen_rightR hq hs, mul_smul_comm, mul_one, ← sub_smul]
  congr 1; ring

/-- **The L-only flip is `q⁻¹ J`.** -/
theorem oneSidedL_eqR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedL q s = ri q • grading q s := by
  unfold oneSidedL grading
  rw [flip_mul_Pp_rightR hq hs, smul_mul_assoc, Pp_idemR hq hq2 hs, Pm_eigen_rightR hq hs,
    smul_mul_assoc, Pm_idemR hq hq2 hs, smul_sub, neg_smul, sub_eq_add_neg]

/-- **The R-only flip is `q J`.** -/
theorem oneSidedR_eqR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedR q s = q • grading q s := by
  unfold oneSidedR grading
  rw [Pp_eigen_rightR hq hs, smul_mul_assoc, Pp_idemR hq hq2 hs, flip_mul_Pm_rightR hq hs,
    smul_mul_assoc, Pm_idemR hq hq2 hs, smul_sub, neg_smul, sub_eq_add_neg]

theorem oneSidedL_mul_PpR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedL q s * Pp q s = ri q • Pp q s := by
  rw [oneSidedL_eqR hq hq2 hs, smul_mul_assoc, grading_mul_PpR hq hq2 hs]

theorem oneSidedL_mul_PmR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedL q s * Pm q s = (-ri q) • Pm q s := by
  rw [oneSidedL_eqR hq hq2 hs, smul_mul_assoc, grading_mul_PmR hq hq2 hs, smul_neg, neg_smul]

theorem oneSidedR_mul_PpR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedR q s * Pp q s = q • Pp q s := by
  rw [oneSidedR_eqR hq hq2 hs, smul_mul_assoc, grading_mul_PpR hq hq2 hs]

theorem oneSidedR_mul_PmR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedR q s * Pm q s = (-q) • Pm q s := by
  rw [oneSidedR_eqR hq hq2 hs, smul_mul_assoc, grading_mul_PmR hq hq2 hs, smul_neg, neg_smul]

/-- The two one-sided flips are mutually inverse. -/
theorem oneSidedL_mul_oneSidedRR (hq : IsUnit q) (hq2 : IsUnit (q + ri q))
    (hs : IsLetter q s) : oneSidedL q s * oneSidedR q s = 1 := by
  rw [oneSidedL_eqR hq hq2 hs, oneSidedR_eqR hq hq2 hs, smul_mul_smul_comm,
    Ring.inverse_mul_cancel q hq, one_smul, grading_sqR hq hq2 hs]

/-- **The bar involution exchanges the two one-sided flips.** -/
theorem oneSidedL_flipR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedL (ri q) (flip q s) = oneSidedR q s := by
  have hq' : IsUnit (ri q) := hq.ringInverse
  have hq2' : IsUnit (ri q + ri (ri q)) := by
    rwa [inverse_inverse_of (Or.inl hq), add_comm]
  rw [oneSidedL_eqR hq' hq2' (flip_heckeR (Or.inl hq) hs), grading_flipR (Or.inl hq),
    inverse_inverse_of (Or.inl hq), oneSidedR_eqR hq hq2 hs]

/-- `[2]·W_L = [2]·s − (q s − q⁻¹ s⁻¹)`. -/
theorem two_smul_oneSidedL_eq_skeinR (hq : IsUnit q) (hq2 : IsUnit (q + ri q))
    (hs : IsLetter q s) :
    (q + ri q) • oneSidedL q s = (q + ri q) • s - (q • s - ri q • Helicity.flip q s) := by
  rw [oneSidedL_eqR hq hq2 hs, smul_smul, mul_comm, ← smul_smul, two_smul_gradingR hq2]
  unfold Helicity.flip
  module

/-- `[2]·W_R = [2]·s − (q⁻¹ s − q s⁻¹)`: the mirror weighting gives the other side. -/
theorem two_smul_oneSidedR_eq_mirrorR (hq : IsUnit q) (hq2 : IsUnit (q + ri q))
    (hs : IsLetter q s) :
    (q + ri q) • oneSidedR q s = (q + ri q) • s - (ri q • s - q • Helicity.flip q s) := by
  rw [oneSidedR_eqR hq hq2 hs, smul_smul, mul_comm, ← smul_smul, two_smul_gradingR hq2]
  unfold Helicity.flip
  module

end AbstractRing

/-! ### Ring forms (aliases matching the historical field names; `q ≠ 0` is `IsUnit q`) -/

section Abstract

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
variable {q : K} {s : A}

local notation "ri" => Ring.inverse

theorem Pm_mul_Pp (hq : IsUnit q) (hs : IsLetter q s) : Pm q s * Pp q s = 0 :=
  Pm_mul_PpR hq hs

theorem Pm_idem (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    Pm q s * Pm q s = Pm q s :=
  Pm_idemR hq hq2 hs

theorem Pp_eigen_right (hq : IsUnit q) (hs : IsLetter q s) : Pp q s * s = q • Pp q s :=
  Pp_eigen_rightR hq hs

theorem Pm_eigen_right (hq : IsUnit q) (hs : IsLetter q s) : Pm q s * s = (-ri q) • Pm q s :=
  Pm_eigen_rightR hq hs

/-- **Uniqueness.** An element is determined by its action on the two eigenlines. -/
theorem eq_of_eigen_action (hq2 : IsUnit (q + ri q)) {x : A} {a b : K}
    (ha : x * Pp q s = a • Pp q s) (hb : x * Pm q s = b • Pm q s) :
    x = a • Pp q s + b • Pm q s :=
  eq_of_eigen_actionR hq2 ha hb

theorem grading_sq (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    grading q s * grading q s = 1 :=
  grading_sqR hq hq2 hs

/-- `[2]·J = s + s⁻¹`. -/
theorem two_smul_grading (hq2 : IsUnit (q + ri q)) :
    (q + ri q) • grading q s = s + flip q s :=
  two_smul_gradingR hq2

/-- The grading is bar-invariant: the orientation flip fixes it. -/
theorem grading_flip (hq : IsUnit q ∨ q = 0) : grading (ri q) (flip q s) = grading q s :=
  grading_flipR hq

theorem grading_mul_Pp (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    grading q s * Pp q s = Pp q s :=
  grading_mul_PpR hq hq2 hs

theorem grading_mul_Pm (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    grading q s * Pm q s = -Pm q s :=
  grading_mul_PmR hq hq2 hs

theorem flip_mul_Pp_right (hq : IsUnit q) (hs : IsLetter q s) :
    Pp q s * flip q s = ri q • Pp q s :=
  flip_mul_Pp_rightR hq hs

theorem flip_mul_Pm_right (hq : IsUnit q) (hs : IsLetter q s) :
    Pm q s * flip q s = (-q) • Pm q s :=
  flip_mul_Pm_rightR hq hs

/-- **The L-only flip is `q⁻¹ J`.** -/
theorem oneSidedL_eq (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedL q s = ri q • grading q s :=
  oneSidedL_eqR hq hq2 hs

/-- **The R-only flip is `q J`.** -/
theorem oneSidedR_eq (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedR q s = q • grading q s :=
  oneSidedR_eqR hq hq2 hs

theorem oneSidedL_mul_Pp (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedL q s * Pp q s = ri q • Pp q s :=
  oneSidedL_mul_PpR hq hq2 hs

theorem oneSidedL_mul_Pm (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedL q s * Pm q s = (-ri q) • Pm q s :=
  oneSidedL_mul_PmR hq hq2 hs

theorem oneSidedR_mul_Pp (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedR q s * Pp q s = q • Pp q s :=
  oneSidedR_mul_PpR hq hq2 hs

theorem oneSidedR_mul_Pm (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedR q s * Pm q s = (-q) • Pm q s :=
  oneSidedR_mul_PmR hq hq2 hs

/-- **The L-only flip is not a letter** at any parameter, unless `q² = 1`. -/
theorem oneSidedL_not_letter [NoZeroSMulDivisors K A] (h2 : IsUnit (2 : K))
    (hq : IsUnit q) (hq2 : IsUnit (q + ri q))
    (hs : IsLetter q s) (hPp : Pp q s ≠ 0) (hPm : Pm q s ≠ 0) {p : K}
    (hx : IsLetter p (oneSidedL q s)) : q ^ 2 = 1 := by
  have hxp := oneSidedL_mul_Pp hq hq2 hs
  have hxm := oneSidedL_mul_Pm hq hq2 hs
  unfold IsLetter at hx
  have ep : (ri q * ri q - (p - ri p) * ri q - 1) • Pp q s = 0 := by
    have := congrArg (· * Pp q s) hx
    simp only [mul_assoc, hxp, mul_smul_comm, smul_mul_assoc, add_mul, one_mul, smul_smul]
      at this
    rw [sub_smul, sub_smul, this]; module
  have em : (ri q * ri q + (p - ri p) * ri q - 1) • Pm q s = 0 := by
    have := congrArg (· * Pm q s) hx
    simp only [mul_assoc, hxm, mul_smul_comm, smul_mul_assoc, add_mul, one_mul, smul_smul,
      neg_mul, mul_neg, neg_neg] at this
    rw [sub_smul, add_smul, this]; module
  have cp : ri q * ri q - (p - ri p) * ri q - 1 = 0 :=
    (NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero ep).resolve_right hPp
  have cm : ri q * ri q + (p - ri p) * ri q - 1 = 0 :=
    (NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero em).resolve_right hPm
  have c2 : (2 : K) * ri 2 = 1 := Ring.mul_inverse_cancel _ h2
  have cq : q * ri q = 1 := Ring.mul_inverse_cancel _ hq
  linear_combination (-q ^ 2 * ri 2) * (cp + cm)
    + (q ^ 2 * (ri q ^ 2 - 1)) * c2
    + (q * ri q + 1) * cq

/-- The two one-sided flips are mutually inverse. -/
theorem oneSidedL_mul_oneSidedR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedL q s * oneSidedR q s = 1 :=
  oneSidedL_mul_oneSidedRR hq hq2 hs

/-- **The bar involution exchanges the two one-sided flips**: the L-only flip of the
flipped letter (at `q⁻¹`) is the R-only flip of the original. -/
theorem oneSidedL_flip (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    oneSidedL (ri q) (flip q s) = oneSidedR q s :=
  oneSidedL_flipR hq hq2 hs

/-- **The mixed `ud` crossing letter of the nucleon word is `([2]/2)·J`.** -/
theorem ud_letter_eq_grading (h2 : IsUnit (2 : K)) (hq2 : IsUnit (q + ri q)) :
    s - ((q - ri q) * ri 2) • (1 : A) = ((q + ri q) * ri 2) • grading q s := by
  rw [mul_comm (q + ri q), ← smul_smul (ri (2 : K)), two_smul_grading hq2, mul_comm,
    ← smul_smul (ri (2 : K))]
  unfold Helicity.flip
  have hs : (s : A) = ri (2 : K) • ((2 : K) • s) := by
    rw [smul_smul, Ring.inverse_mul_cancel _ h2, one_smul]
  conv_lhs => rw [hs]
  rw [← smul_sub]
  congr 1
  rw [show (2 : K) • s = s + s by rw [two_smul]]
  abel

/-! ### The one-sided flip IS the letter corrected by the corpus skein difference

`HelicityCommonSource.skein_asym_eq`: `q s − q⁻¹ s⁻¹ = h·[2]·P₊`. So the L-only flip is the
letter minus the normalised skein difference, and the R-only flip is the letter minus the
normalised MIRROR difference. Which side is "one-sided" is exactly which crossing carries
the weight `q`: the L/R bit reduces to that weighting convention. -/

/-- `[2]·W_L = [2]·s − (q s − q⁻¹ s⁻¹)`. -/
theorem two_smul_oneSidedL_eq_skein (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    (q + ri q) • oneSidedL q s = (q + ri q) • s - (q • s - ri q • Helicity.flip q s) :=
  two_smul_oneSidedL_eq_skeinR hq hq2 hs

/-- `[2]·W_R = [2]·s − (q⁻¹ s − q s⁻¹)`: the mirror weighting gives the other side. -/
theorem two_smul_oneSidedR_eq_mirror (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    (q + ri q) • oneSidedR q s = (q + ri q) • s - (ri q • s - q • Helicity.flip q s) :=
  two_smul_oneSidedR_eq_mirrorR hq hq2 hs

end Abstract

/-! ## On 6a's formal-`h` NF algebra: net flavour of the grading -/

section Flavour

open Polynomial QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- `[2]·J = σ + σ⁻¹` reads net flavour `−1 = 0 + (−1)`: the SUM of the flavours. -/
theorem netFlavour_grading (g : Bool) :
    netFlavour (quarkLetter (R := R) g true + quarkLetter g false) = -1 := by
  rw [netFlavour_add, netFlavour_letter, netFlavour_letter]
  simp [flavourShift]

end Flavour

end QOU.QuarkState.OneSidedWeakVertex
