import QOU.MassTheory.QuantumSl2LinkDiagramInvariant
import BraidKnotOctonion.QuantumSl2RMatrixRing
import BraidKnotOctonion.WenzlRingTransfer

/-!
# The coloured `U_q(sl₂)` link-diagram model over a commutative ring

`QuantumSl2LinkDiagram` builds the coloured model `rModel s d` (crossings `Ř`, `Ř⁻¹` on
`V_{d+1} ⊗ V_{d+1}`, turn weights `K = s^{2H}`) over a field, and `QuantumSl2LinkDiagramInvariant`
proves it Reidemeister invariant with framing factor `θ = s^{d(d+2)}` (`rModel_invariant`).

This file gives the same model over any commutative ring `R`, with `s` a unit with inverse `si`:

* `isUnit_rCheckMatOf`: `Ř = P (Θ S)` is invertible over any commutative ring (`Θ` is a diagonal
  of units and `S = 1 + (E ⊗ F)·(…)` is unipotent, since `E^{d+1} = 0`), so
  `rCheckInvOf := Ř⁻¹` is defined with no division;
* `rModelOf s si hsi d : Model R (Fin (d + 1))` and the framing unit `thetaUOf`;
* `rModelOf_invariant`: when `s` is a unit and every `1 − s^m` (`m ≠ 0`) is a unit
  (`GenericUnits s`), `rModelOf` is Reidemeister invariant with framing factor `thetaUOf`.

At the generic point the ring model at `si = s⁻¹` is the field model (`rModelOf_inv_eq_rModel`);
over a field `GenericUnits s` is `s` not a root of unity.

## The argument: the generic point

The invariance identities are polynomial equations in the entries of `Ř`, `Ř⁻¹` and the turn
weights.  Every definition here commutes with ring homomorphisms (`map_rCheckMatOf`,
`map_rCheckInvOf`, `mapModel_rModelOf`), and invariance is transported forward along any ring
map and backward along an injective one (`Invariant.map`, `Invariant.of_map`).  In the universal
ring `U = ℤ[X][X⁻¹, (1 − X^{m+1})⁻¹]` of `WenzlRingTransfer` (a domain), the identities hold
because they hold in its fraction field, where `X` is not a root of unity and the field theorem
`rModel_invariant` applies.  They then hold in `R` along `U → R`, `X ↦ s`
(`WenzlRingTransfer.lift`).

## Base ring (§7c)

Generic `[CommRing R]`.  The only field is the fraction field of the universal ring, a concrete
type, and the field bridge (stated there) reuses the existing field statement.  No ordering, no `ℝ`.
-/

namespace QOU.Mass.QuantumSl2.LinkDiagramRing

open Matrix PLDiagram
open scoped Kronecker
open QOU.Mass.QuantumSl2
open QOU.SchurWeyl.GenericParameter (GenericUnits)

/-! ## `Ř` is invertible over any commutative ring -/

section Unit

variable {R : Type*} [CommRing R]

private theorem kron_pow' {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    (B : Matrix ι ι R) (C : Matrix κ κ R) (n : ℕ) : (B ⊗ₖ C) ^ n = (B ^ n) ⊗ₖ (C ^ n) := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, ih, ← mul_kronecker_mul, ← pow_succ, ← pow_succ]

theorem rcoefOf_zero (s si : R) : rcoefOf s si 0 = 1 := by
  simp [rcoefOf, qfactOf]

/-- The polynomial part `S = Σ_{n ≤ d} c_n Eⁿ ⊗ Fⁿ` is unipotent, hence invertible. -/
theorem isUnit_rSumOf (s si : R) (d : ℕ) :
    IsUnit (rSumOf s si (irrepEOf (s ^ 2) (si ^ 2) d) (irrepFOf (s ^ 2) (si ^ 2) d)
      (rOrder d d)) := by
  set X : Matrix (Fin (d + 1) × Fin (d + 1)) (Fin (d + 1) × Fin (d + 1)) R :=
    irrepEOf (s ^ 2) (si ^ 2) d ⊗ₖ irrepFOf (s ^ 2) (si ^ 2) d with hX
  have hterm : ∀ n, rcoefOf s si n •
      ((irrepEOf (s ^ 2) (si ^ 2) d ^ n) ⊗ₖ (irrepFOf (s ^ 2) (si ^ 2) d ^ n))
      = rcoefOf s si n • X ^ n := fun n => by rw [hX, kron_pow']
  unfold rSumOf rOrder
  rw [max_self]
  simp only [hterm]
  set P := ∑ n ∈ Finset.range d, rcoefOf s si (n + 1) • X ^ n with hP
  have hsplit : ∑ n ∈ Finset.range (d + 1), rcoefOf s si n • X ^ n = 1 + X * P := by
    rw [Finset.sum_range_succ', pow_zero, rcoefOf_zero, one_smul, hP, Finset.mul_sum,
      add_comm _ (1 : Matrix (Fin (d + 1) × Fin (d + 1)) (Fin (d + 1) × Fin (d + 1)) R)]
    congr 1
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [mul_smul_comm, pow_succ']
  rw [hsplit]
  refine IsNilpotent.isUnit_one_add ⟨d + 1, ?_⟩
  have hc : Commute X P := by
    rw [hP]
    exact Commute.sum_right _ _ _ fun n _ => (Commute.pow_right (Commute.refl X) n).smul_right _
  rw [hc.mul_pow, hX, kron_pow', irrepEOf_pow_nil, zero_kronecker, zero_mul]

private theorem isUnit_of_mul_eq_one' {κ : Type*} [Fintype κ] [DecidableEq κ]
    {A B : Matrix κ κ R} (h : A * B = 1) : IsUnit A :=
  ⟨⟨A, B, h, Matrix.mul_eq_one_comm.mp h⟩, rfl⟩

theorem isUnit_cartanThetaOf (s si : R) (hsi : s * si = 1) (m m' : ℕ) :
    IsUnit (cartanThetaOf s si hsi m m') := by
  refine isUnit_of_mul_eq_one'
    (B := Matrix.diagonal fun x => zpowOf s si hsi (-(wt m x.1 * wt m' x.2))) ?_
  rw [cartanThetaOf, diagonal_mul_diagonal, ← diagonal_one]
  congr 1
  funext x
  rw [← zpowOf_add, add_neg_cancel]
  simp [zpowOf]

theorem isUnit_rMatOf (s si : R) (hsi : s * si = 1) (d : ℕ) : IsUnit (rMatOf s si hsi d d) :=
  (isUnit_cartanThetaOf s si hsi d d).mul (isUnit_rSumOf s si d)

/-- **The braiding `Ř = P R` on `V_{d+1} ⊗ V_{d+1}` is invertible over any commutative ring.** -/
theorem isUnit_rCheckMatOf (s si : R) (hsi : s * si = 1) (d : ℕ) :
    IsUnit (rCheckMatOf s si hsi d d) := by
  obtain ⟨u, hu⟩ := isUnit_rMatOf s si hsi d
  refine isUnit_of_mul_eq_one'
    (B := ((u⁻¹ : (Matrix _ _ R)ˣ) : Matrix _ _ R).submatrix id Prod.swap) ?_
  rw [rCheckMatOf, ← hu, ← submatrix_mul _ _ _ _ _ Function.bijective_id, Units.mul_inv]
  exact submatrix_one_equiv (Equiv.prodComm _ _)

/-- `Ř⁻¹` on `V_{d+1} ⊗ V_{d+1}` over a commutative ring. -/
noncomputable def rCheckInvOf (s si : R) (hsi : s * si = 1) (d : ℕ) :
    Matrix (Fin (d + 1) × Fin (d + 1)) (Fin (d + 1) × Fin (d + 1)) R :=
  (((isUnit_rCheckMatOf s si hsi d).unit⁻¹ :
    (Matrix (Fin (d + 1) × Fin (d + 1)) (Fin (d + 1) × Fin (d + 1)) R)ˣ) : Matrix _ _ R)

theorem rCheckInvOf_mul (s si : R) (hsi : s * si = 1) (d : ℕ) :
    rCheckInvOf s si hsi d * rCheckMatOf s si hsi d d = 1 := by
  exact (isUnit_rCheckMatOf s si hsi d).val_inv_mul

/-- The unit `s` with inverse `si`. -/
def sUnit (s si : R) (hsi : s * si = 1) : Rˣ := Units.mkOfMulEqOne s si hsi

/-- The turn weight `K = s^{2H}` on `v_r`, as a unit. -/
def qWtUOf (s si : R) (hsi : s * si = 1) (d : ℕ) (r : Fin (d + 1)) : Rˣ :=
  sUnit s si hsi ^ (2 * wt d r)

/-- The framing factor `θ = s^{d(d+2)}`, as a unit. -/
def thetaUOf (s si : R) (hsi : s * si = 1) (d : ℕ) : Rˣ :=
  sUnit s si hsi ^ ((d : ℤ) * (d + 2))

/-- **The coloured `U_q(sl₂)` model over a commutative ring.** A positive crossing reads `Ř` from
`(oin, uin)` to `(uout, oout)`, a negative one reads `Ř⁻¹` from `(uin, oin)` to `(oout, uout)`. -/
noncomputable def rModelOf (s si : R) (hsi : s * si = 1) (d : ℕ) : Model R (Fin (d + 1)) where
  X b uin uout oin oout :=
    if b then rCheckMatOf s si hsi d d (oin, uin) (uout, oout)
    else rCheckInvOf s si hsi d (uin, oin) (oout, uout)
  K r := qWtUOf s si hsi d r
  base := 0

end Unit

/-! ## Ring maps commute with the definitions -/

section Maps

variable {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B)

theorem map_mul_eq_one {s si : A} (hsi : s * si = 1) : f s * f si = 1 := by
  rw [← map_mul, hsi, map_one]

theorem map_sUnit (s si : A) (hsi : s * si = 1) :
    Units.map f.toMonoidHom (sUnit s si hsi) = sUnit (f s) (f si) (map_mul_eq_one f hsi) :=
  Units.ext rfl

theorem map_zpowOf (s si : A) (hsi : s * si = 1) (n : ℤ) :
    f (zpowOf s si hsi n) = zpowOf (f s) (f si) (map_mul_eq_one f hsi) n := by
  unfold zpowOf
  have h := map_zpow (Units.map f.toMonoidHom) (Units.mkOfMulEqOne s si hsi) n
  have h2 : Units.map f.toMonoidHom (Units.mkOfMulEqOne s si hsi)
      = Units.mkOfMulEqOne (f s) (f si) (map_mul_eq_one f hsi) := Units.ext rfl
  rw [h2] at h
  rw [← h]
  rfl

theorem map_qintOf (q qi : A) (k : ℕ) : f (qintOf q qi k) = qintOf (f q) (f qi) k := by
  simp [qintOf, map_sum, map_mul, map_pow]

theorem map_qfactOf (q qi : A) (n : ℕ) : f (qfactOf q qi n) = qfactOf (f q) (f qi) n := by
  simp [qfactOf, map_prod, map_qintOf]

theorem map_rcoefOf (s si : A) (n : ℕ) (hu : IsUnit (qfactOf (s ^ 2) (si ^ 2) n)) :
    f (rcoefOf s si n) = rcoefOf (f s) (f si) n := by
  unfold rcoefOf
  rw [map_mul, map_mul, map_pow, map_pow, map_sub, map_pow, map_pow,
    QOU.SchurWeyl.WenzlRingTransfer.map_inverse_of_isUnit f hu, map_qfactOf, map_pow, map_pow]

theorem map_irrepEOf (q qi : A) (m : ℕ) :
    (irrepEOf q qi m).map f = irrepEOf (f q) (f qi) m := by
  ext i j
  simp only [Matrix.map_apply, irrepEOf]
  split_ifs <;> simp [map_qintOf]

theorem map_irrepFOf (q qi : A) (m : ℕ) :
    (irrepFOf q qi m).map f = irrepFOf (f q) (f qi) m := by
  ext i j
  simp only [Matrix.map_apply, irrepFOf]
  split_ifs <;> simp [map_qintOf]

theorem map_cartanThetaOf (s si : A) (hsi : s * si = 1) (m m' : ℕ) :
    (cartanThetaOf s si hsi m m').map f = cartanThetaOf (f s) (f si) (map_mul_eq_one f hsi) m m' := by
  ext x y
  simp only [Matrix.map_apply, cartanThetaOf, Matrix.diagonal_apply]
  split_ifs <;> simp [map_zpowOf]

theorem map_pow_matrix {ι : Type*} [Fintype ι] [DecidableEq ι] (M : Matrix ι ι A) (n : ℕ) :
    (M ^ n).map f = (M.map f) ^ n := by
  have := map_pow f.mapMatrix M n
  simpa only [RingHom.mapMatrix_apply] using this

theorem map_rSumOf (s si : A) (d : ℕ)
    (hu : ∀ n, n ≤ rOrder d d → IsUnit (qfactOf (s ^ 2) (si ^ 2) n)) :
    (rSumOf s si (irrepEOf (s ^ 2) (si ^ 2) d) (irrepFOf (s ^ 2) (si ^ 2) d) (rOrder d d)).map f
      = rSumOf (f s) (f si) (irrepEOf (f s ^ 2) (f si ^ 2) d) (irrepFOf (f s ^ 2) (f si ^ 2) d)
          (rOrder d d) := by
  ext x y
  simp only [Matrix.map_apply, rSumOf, Matrix.sum_apply, Matrix.smul_apply,
    Matrix.kroneckerMap_apply, smul_eq_mul, map_sum, map_mul]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' : n ≤ rOrder d d := Nat.lt_succ_iff.mp (Finset.mem_range.mp hn)
  rw [map_rcoefOf f s si n (hu n hn')]
  congr 2
  · have := congrFun (congrFun (map_pow_matrix f (irrepEOf (s ^ 2) (si ^ 2) d) n) x.1) y.1
    rw [Matrix.map_apply] at this
    rw [this, map_irrepEOf, map_pow, map_pow]
  · have := congrFun (congrFun (map_pow_matrix f (irrepFOf (s ^ 2) (si ^ 2) d) n) x.2) y.2
    rw [Matrix.map_apply] at this
    rw [this, map_irrepFOf, map_pow, map_pow]

theorem map_rMatOf (s si : A) (hsi : s * si = 1) (d : ℕ)
    (hu : ∀ n, n ≤ rOrder d d → IsUnit (qfactOf (s ^ 2) (si ^ 2) n)) :
    (rMatOf s si hsi d d).map f = rMatOf (f s) (f si) (map_mul_eq_one f hsi) d d := by
  have h := map_mul f.mapMatrix (cartanThetaOf s si hsi d d)
    (rSumOf s si (irrepEOf (s ^ 2) (si ^ 2) d) (irrepFOf (s ^ 2) (si ^ 2) d) (rOrder d d))
  simp only [RingHom.mapMatrix_apply] at h
  rw [rMatOf, h, map_cartanThetaOf, map_rSumOf f s si d hu, rMatOf]

theorem map_rCheckMatOf (s si : A) (hsi : s * si = 1) (d : ℕ)
    (hu : ∀ n, n ≤ rOrder d d → IsUnit (qfactOf (s ^ 2) (si ^ 2) n)) :
    (rCheckMatOf s si hsi d d).map f = rCheckMatOf (f s) (f si) (map_mul_eq_one f hsi) d d := by
  rw [rCheckMatOf, ← Matrix.submatrix_map, map_rMatOf f s si hsi d hu, rCheckMatOf]

theorem map_rCheckInvOf (s si : A) (hsi : s * si = 1) (d : ℕ)
    (hu : ∀ n, n ≤ rOrder d d → IsUnit (qfactOf (s ^ 2) (si ^ 2) n)) :
    (rCheckInvOf s si hsi d).map f = rCheckInvOf (f s) (f si) (map_mul_eq_one f hsi) d := by
  have hmul : (rCheckInvOf s si hsi d).map f * rCheckMatOf (f s) (f si) (map_mul_eq_one f hsi) d d
      = 1 := by
    rw [← map_rCheckMatOf f s si hsi d hu]
    have h := map_mul f.mapMatrix (rCheckInvOf s si hsi d) (rCheckMatOf s si hsi d d)
    simp only [RingHom.mapMatrix_apply] at h
    rw [← h, rCheckInvOf_mul, Matrix.map_one _ (map_zero f) (map_one f)]
  have hR := rCheckInvOf_mul (f s) (f si) (map_mul_eq_one f hsi) d
  set M := rCheckMatOf (f s) (f si) (map_mul_eq_one f hsi) d d
  have hM : IsUnit M := isUnit_rCheckMatOf _ _ _ d
  calc (rCheckInvOf s si hsi d).map f
      = (rCheckInvOf s si hsi d).map f * (M * rCheckInvOf (f s) (f si) (map_mul_eq_one f hsi) d) := by
        rw [Matrix.mul_eq_one_comm.mp hR, mul_one]
    _ = rCheckInvOf (f s) (f si) (map_mul_eq_one f hsi) d := by rw [← mul_assoc, hmul, one_mul]

/-- A model pushed along a ring map. -/
def mapModel {ι : Type*} (M : Model A ι) : Model B ι where
  X b a c e g := f (M.X b a c e g)
  K i := Units.map f.toMonoidHom (M.K i)
  base := M.base

theorem coe_mapModel_K_zpow {ι : Type*} (M : Model A ι) (i : ι) (t : ℤ) :
    (((mapModel f M).K i ^ t : Bˣ) : B) = f ((M.K i ^ t : Aˣ) : A) := by
  simp only [mapModel, ← map_zpow]
  rfl

theorem coe_map_zpow (θ : Aˣ) (t : ℤ) :
    ((Units.map f.toMonoidHom θ ^ t : Bˣ) : B) = f ((θ ^ t : Aˣ) : A) := by
  rw [← map_zpow]
  rfl

theorem kinkW_mapModel {ι : Type*} (M : Model A ι) (u s : Bool) (x y i : ι) :
    kinkW (mapModel f M) u s x y i = f (kinkW M u s x y i) := by
  cases u <;> rfl

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **Invariance is transported along ring maps.** -/
theorem Invariant.map {M : Model A ι} {θ : Aˣ} (hM : M.Invariant θ) :
    (mapModel f M).Invariant (Units.map f.toMonoidHom θ) where
  r1 u s x y := by
    have h := congrArg f (hM.r1 u s x y)
    simp only [map_sum, map_mul, apply_ite f, map_one, map_zero] at h
    simp only [kinkW_mapModel, coe_mapModel_K_zpow, coe_map_zpow]
    exact h
  r2par s a b c e := by
    have h := congrArg f (hM.r2par s a b c e)
    simp only [map_sum, map_mul, apply_ite f, map_one, map_zero] at h
    exact h
  r2anti s a b c e := by
    have h := congrArg f (hM.r2anti s a b c e)
    simp only [map_sum, map_mul, apply_ite f, map_zero] at h
    simp only [coe_mapModel_K_zpow]
    exact h
  r3 a₀ a₂ b₀ b₂ c₀ c₂ := by
    have h := congrArg f (hM.r3 a₀ a₂ b₀ b₂ c₀ c₂)
    simp only [map_sum, map_mul] at h
    exact h
  slide s t a b c e := by
    have h := congrArg f (hM.slide s t a b c e)
    simp only [map_mul, Units.val_mul] at h
    simp only [Units.val_mul, coe_mapModel_K_zpow]
    exact h

/-- **Invariance is reflected along injective ring maps.** -/
theorem Invariant.of_map (hf : Function.Injective f) {M : Model A ι} {θ : Aˣ}
    (hM : (mapModel f M).Invariant (Units.map f.toMonoidHom θ)) : M.Invariant θ where
  r1 u s x y := hf <| by
    have h := hM.r1 u s x y
    simp only [kinkW_mapModel, coe_mapModel_K_zpow, coe_map_zpow] at h
    simp only [map_sum, map_mul, apply_ite f, map_one, map_zero]
    exact h
  r2par s a b c e := hf <| by
    have h := hM.r2par s a b c e
    simp only [map_sum, map_mul, apply_ite f, map_one, map_zero]
    exact h
  r2anti s a b c e := hf <| by
    have h := hM.r2anti s a b c e
    simp only [coe_mapModel_K_zpow] at h
    simp only [map_sum, map_mul, apply_ite f, map_zero]
    exact h
  r3 a₀ a₂ b₀ b₂ c₀ c₂ := hf <| by
    have h := hM.r3 a₀ a₂ b₀ b₂ c₀ c₂
    simp only [map_sum, map_mul]
    exact h
  slide s t a b c e := hf <| by
    have h := hM.slide s t a b c e
    simp only [Units.val_mul, coe_mapModel_K_zpow] at h
    simp only [map_mul, Units.val_mul]
    exact h

theorem map_thetaUOf (s si : A) (hsi : s * si = 1) (d : ℕ) :
    Units.map f.toMonoidHom (thetaUOf s si hsi d) = thetaUOf (f s) (f si) (map_mul_eq_one f hsi) d := by
  rw [thetaUOf, thetaUOf, map_zpow, map_sUnit]

theorem mapModel_rModelOf (s si : A) (hsi : s * si = 1) (d : ℕ)
    (hu : ∀ n, n ≤ rOrder d d → IsUnit (qfactOf (s ^ 2) (si ^ 2) n)) :
    mapModel f (rModelOf s si hsi d) = rModelOf (f s) (f si) (map_mul_eq_one f hsi) d := by
  unfold mapModel rModelOf
  congr 1
  · funext b uin uout oin oout
    cases b
    · simp only [Bool.false_eq_true, ↓reduceIte]
      rw [← map_rCheckInvOf f s si hsi d hu, Matrix.map_apply]
    · simp only [↓reduceIte]
      rw [← map_rCheckMatOf f s si hsi d hu, Matrix.map_apply]
  · funext r
    simp only [qWtUOf, map_zpow, map_sUnit]

end Maps

/-! ## The field bridge at the generic point

The ring model at `si = xK⁻¹` in the fraction field `Kf` of the universal ring is the field model
of `QuantumSl2LinkDiagram`.  (Any field works the same way; the generic point is the only one
needed here.) -/

section Field

open QOU.SchurWeyl.WenzlRingTransfer
open QOU.Mass.QuantumSl2.MarkovTrace (thetaU qWt)
open QOU.Mass.QuantumSl2.Markov (rCheckInv rCheckInv_mul theta)

theorem rModelOf_inv_eq_rModel {s : Kf} (hs : s ≠ 0) (hq2 : s ^ 2 - (s ^ 2)⁻¹ ≠ 0) (d : ℕ) :
    rModelOf s s⁻¹ (mul_inv_cancel₀ hs) d = LinkDiagram.rModel s hs d := by
  have hX : rCheckMat s hs d d = rCheckMatOf s s⁻¹ (mul_inv_cancel₀ hs) d d :=
    rCheckMat_eq_rCheckMatOf hs hq2 d d
  have hI : rCheckInv s hs d = rCheckInvOf s s⁻¹ (mul_inv_cancel₀ hs) d := by
    have h1 := rCheckInv_mul s hs d
    have h2 := rCheckInvOf_mul s s⁻¹ (mul_inv_cancel₀ hs) d
    rw [hX] at h1
    have h3 := Matrix.mul_eq_one_comm.mp h2
    calc rCheckInv s hs d
        = rCheckInv s hs d * (rCheckMatOf s s⁻¹ (mul_inv_cancel₀ hs) d d
            * rCheckInvOf s s⁻¹ (mul_inv_cancel₀ hs) d) := by rw [h3, mul_one]
      _ = rCheckInvOf s s⁻¹ (mul_inv_cancel₀ hs) d := by rw [← mul_assoc, h1, one_mul]
  unfold rModelOf LinkDiagram.rModel
  congr 1
  · funext b uin uout oin oout
    rw [hX, hI]
  · funext r
    refine Units.ext ?_
    simp only [qWtUOf, sUnit, Units.val_zpow_eq_zpow_val, Units.val_mkOfMulEqOne, Units.val_mk0,
      qWt]

theorem thetaUOf_inv_eq_thetaU {s : Kf} (hs : s ≠ 0) (d : ℕ) :
    thetaUOf s s⁻¹ (mul_inv_cancel₀ hs) d = thetaU s hs d := by
  refine Units.ext ?_
  simp only [thetaUOf, sUnit, Units.val_zpow_eq_zpow_val, Units.val_mkOfMulEqOne, thetaU,
    Units.val_mk0, theta]

end Field

/-! ## The generic point -/

section Generic

open QOU.SchurWeyl.WenzlRingTransfer

/-- `Ring.inverse` of the generic parameter. -/
noncomputable def siU : U := Ring.inverse xU

theorem xU_mul_siU : xU * siU = 1 := Ring.mul_inverse_cancel _ isUnit_xU

theorem isUnit_qintOf_U {k : ℕ} (hk : 0 < k) : IsUnit (qintOf (xU ^ 2) (siU ^ 2) k) := by
  have hm := qintOf_mul_sub (xU ^ 2) (siU ^ 2) k
  -- `Q^k − Qi^k = −Qi^k (1 − X^{4k})` and `Q − Qi = −Qi (1 − X^4)`, both units.
  have hp : ∀ j : ℕ, (xU ^ 2) ^ j - (siU ^ 2) ^ j = -((siU ^ 2) ^ j) * (1 - xU ^ (4 * j)) := by
    intro j
    have e : (xU * siU) ^ (2 * j) = 1 := by rw [xU_mul_siU, one_pow]
    have e' : xU ^ (4 * j) * (siU ^ 2) ^ j = (xU ^ 2) ^ j := by
      rw [← pow_mul, show 4 * j = 2 * j + 2 * j by ring, pow_add, mul_assoc, ← pow_mul,
        show 2 * j = 2 * j from rfl, ← mul_pow, e, mul_one, pow_mul]
    linear_combination -e'
  have hunit : ∀ j : ℕ, 0 < j → IsUnit ((xU ^ 2) ^ j - (siU ^ 2) ^ j) := by
    intro j hj
    rw [hp j]
    obtain ⟨i, hi⟩ : ∃ i, 4 * j = i + 1 := ⟨4 * j - 1, by omega⟩
    rw [hi]
    exact ((isUnit_xU.ringInverse.pow 2).pow j).neg.mul (isUnit_one_sub_xU_pow i)
  have h1 := hunit k hk
  rw [← hm] at h1
  exact isUnit_of_mul_isUnit_left h1

theorem isUnit_qfactOf_U (n : ℕ) : IsUnit (qfactOf (xU ^ 2) (siU ^ 2) n) := by
  induction n with
  | zero => simp [qfactOf]
  | succ n ih =>
    rw [qfactOf_succ]
    exact ih.mul (isUnit_qintOf_U (by omega))

/-- The generic parameter in the fraction field is the image of `xU`; its inverse is `xK⁻¹`. -/
theorem algebraMap_siU : algebraMap U Kf siU = xK⁻¹ := by
  rw [siU, map_inverse_of_isUnit _ isUnit_xU, Ring.inverse_eq_inv']
  rfl

theorem hq2K : xK ^ 2 - (xK ^ 2)⁻¹ ≠ 0 := by
  intro h
  have hx : xK ^ 2 ≠ 0 := pow_ne_zero 2 xK_ne_zero
  have : (xK ^ 2) * (xK ^ 2) = 1 := by
    have h' : xK ^ 2 = (xK ^ 2)⁻¹ := sub_eq_zero.mp h
    calc (xK ^ 2) * (xK ^ 2) = (xK ^ 2) * (xK ^ 2)⁻¹ := by rw [← h']
      _ = 1 := mul_inv_cancel₀ hx
  exact xK_pow_ne_one (n := 4) (by norm_num) (by rw [← this]; ring)

theorem hintK (d : ℕ) : ∀ k, 0 < k → k ≤ 2 * d → qint (xK ^ 2) k ≠ 0 := by
  intro k hk _ h
  have hQ : xK ^ 2 - (xK ^ 2)⁻¹ ≠ 0 := hq2K
  rw [qint, div_eq_zero_iff, or_iff_left hQ, sub_eq_zero] at h
  have hx : xK ^ 2 ≠ 0 := pow_ne_zero 2 xK_ne_zero
  have : ((xK ^ 2) ^ k) * ((xK ^ 2) ^ k) = 1 := by
    calc ((xK ^ 2) ^ k) * ((xK ^ 2) ^ k) = ((xK ^ 2) ^ k) * ((xK ^ 2)⁻¹ ^ k) := by rw [h]
      _ = 1 := by rw [← mul_pow, mul_inv_cancel₀ hx, one_pow]
  exact xK_pow_ne_one (n := 4 * k) (by omega) (by rw [← this]; ring)

/-- **Invariance at the generic point** of `U`. -/
theorem rModelOf_invariant_U (d : ℕ) :
    (rModelOf xU siU xU_mul_siU d).Invariant (thetaUOf xU siU xU_mul_siU d) := by
  have hu : ∀ n, n ≤ rOrder d d → IsUnit (qfactOf (xU ^ 2) (siU ^ 2) n) :=
    fun n _ => isUnit_qfactOf_U n
  refine Invariant.of_map (algebraMap U Kf) algebraMap_injective ?_
  rw [mapModel_rModelOf _ _ _ _ d hu, map_thetaUOf]
  have hx : algebraMap U Kf xU = xK := rfl
  have hsK := algebraMap_siU
  -- rewrite the parameters to `xK`, `xK⁻¹`
  have key : ∀ (a b : Kf) (h : a * b = 1), a = xK → b = xK⁻¹ →
      (rModelOf a b h d).Invariant (thetaUOf a b h d) := by
    rintro a b h rfl rfl
    rw [rModelOf_inv_eq_rModel xK_ne_zero hq2K d, thetaUOf_inv_eq_thetaU xK_ne_zero d]
    exact LinkDiagram.rModel_invariant xK xK_ne_zero d hq2K (hintK d)
  exact key _ _ _ hx hsK

end Generic

/-! ## Invariance over a commutative ring -/

section Main

open QOU.SchurWeyl.WenzlRingTransfer

variable {R : Type*} [CommRing R]

/-- **The coloured `U_q(sl₂)` model is Reidemeister invariant over any commutative ring** in which
`s` is a unit (inverse `si`) and every `1 − s^m`, `m ≠ 0`, is a unit, with framing factor
`θ = s^{d(d+2)}`. -/
theorem rModelOf_invariant (s si : R) (hsi : s * si = 1) (hg : GenericUnits s) (d : ℕ) :
    (rModelOf s si hsi d).Invariant (thetaUOf s si hsi d) := by
  have hs : IsUnit s := isUnit_of_mul_eq_one s si hsi
  set g := lift s hs hg
  have hgx : g xU = s := lift_xU s hs hg
  have hgs : g siU = si := by
    rw [siU, map_inverse_of_isUnit g isUnit_xU, hgx]
    exact QOU.SchurWeyl.GenericParameter.inverse_eq_of_mul_eq_one hsi
  have hu : ∀ n, n ≤ rOrder d d → IsUnit (qfactOf (xU ^ 2) (siU ^ 2) n) :=
    fun n _ => isUnit_qfactOf_U n
  have h := Invariant.map g (rModelOf_invariant_U d)
  rw [mapModel_rModelOf g _ _ _ d hu, map_thetaUOf] at h
  have key : ∀ (a b : R) (h : a * b = 1), a = s → b = si →
      (rModelOf a b h d).Invariant (thetaUOf a b h d) →
        (rModelOf s si hsi d).Invariant (thetaUOf s si hsi d) := by
    rintro a b h rfl rfl hh
    exact hh
  exact key _ _ _ hgx hgs h

end Main

end QOU.Mass.QuantumSl2.LinkDiagramRing
