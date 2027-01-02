import MathlibExt.QuantumCoordinate.HighestWeight
import MathlibExt.PBWCrystal.Tools

/-!
# The lowering operators of a Verma module from Kashiwara's operators

* `serre_inv`: the quantum Serre element is the same for `q` and `q⁻¹`;
* `toInv`: the algebra isomorphism `U_q^- → U_{q⁻¹}^-`, `F_i ↦ F_i`;
* `LowOps.of`: if Kashiwara's operators `e'_i` exist for `q` and for `q⁻¹`, then the operators `E_i` of the Verma modules exist.

*Idea.* Kashiwara's operators satisfy `e'_i(F_j x) = δ_{ij} x + q^{−(α_i,α_j)} F_j e'_i(x)`, and `e''_i(F_j x) = δ_{ij} x + q^{(α_i,α_j)} F_j e''_i(x)` for `q⁻¹`.
Then `E_i x = (K_i e''_i(x) − K_i⁻¹ e'_i(x))/(q_i − q_i⁻¹)`.

*Ring.* `K` is a commutative ring and `q` a unit of `K`.

-- Ref: [kashiwara1991] §3.3–3.4
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod Finset
open QuantumWeight.PBWCrystal.Lusztig (chiU scal kO lO hV)

variable {I : Type*} [DecidableEq I] {K : Type*} [CommRing K]

theorem qBinom_inv (q : Kˣ) (n r : ℕ) : qBinom q⁻¹ n r = qBinom q n r := by
  induction n generalizing r with
  | zero => cases r <;> rfl
  | succ n ih =>
    rcases r with _ | r
    · rfl
    by_cases h : r ≤ n
    · rw [pascal n r h, qBinom, ih, ih, pz_neg_nat, show (n : ℤ) - r = ((n - r : ℕ) : ℤ) by omega, pz_nat, inv_inv]
    · rw [qBinom_eq_zero _ (by omega), qBinom_eq_zero _ (by omega)]

theorem serre_inv {A : Type*} [Ring A] [Algebra K A] (q : Kˣ) (n : ℕ) (x y : A) : serre q⁻¹ n x y = serre q n x y := by
  simp only [serre, qBinom_inv]

variable {C : SymmCartan I} {q : Kˣ}

local notation "𝐅" => UqMinus.F C q
local notation "U" => UqMinus C q

omit [DecidableEq I] in
theorem serreElt_inv {A : Type*} [Ring A] [Algebra K A] (i j : I) (x y : A) : serreElt C q⁻¹ i j x y = serreElt C q i j x y := by
  rw [serreElt, serreElt, inv_pow, serre_inv]

variable (C q) in
/-- `U_q^- → U_{q⁻¹}^-`, `F_i ↦ F_i`. -/
noncomputable def toInv : UqMinus C q →ₐ[K] UqMinus C q⁻¹ :=
  UqMinus.lift C q (UqMinus.F C q⁻¹) fun i j h => by rw [← serreElt_inv]; exact UqMinus.serre C q⁻¹ h

variable (C q) in
/-- `U_{q⁻¹}^- → U_q^-`, `F_i ↦ F_i`. -/
noncomputable def ofInv : UqMinus C q⁻¹ →ₐ[K] UqMinus C q :=
  UqMinus.lift C q⁻¹ (UqMinus.F C q) fun i j h => by rw [serreElt_inv]; exact UqMinus.serre C q h

omit [DecidableEq I] in
theorem toInv_F (i : I) : toInv C q (𝐅 i) = UqMinus.F C q⁻¹ i := UqMinus.lift_F ..
omit [DecidableEq I] in
theorem ofInv_F (i : I) : ofInv C q (UqMinus.F C q⁻¹ i) = 𝐅 i := UqMinus.lift_F ..
omit [DecidableEq I] in
theorem ofInv_toInv (x : U) : ofInv C q (toInv C q x) = x := by
  have : (ofInv C q).comp (toInv C q) = AlgHom.id K _ := UqMinus.hom_ext C q fun i => by rw [AlgHom.comp_apply, toInv_F, ofInv_F]; rfl
  exact AlgHom.congr_fun this x

/-- The data of the operators `e'_i`: the Serre relations of the operators `x ↦ (χ F_j x + δ_{ij} y, F_j y)`. -/
def SerreBos (C : SymmCartan I) (q : Kˣ) : Prop := ∀ i j k : I, j ≠ k →
  serreElt C q j k (bos (chi C q i j) (if i = j then 1 else 0) (UqMinus.F C q j)) (bos (chi C q i k) (if i = k then 1 else 0) (UqMinus.F C q k)) = 0

/-- `e''_i`, the operator `e'_i` for `q⁻¹`. -/
noncomputable def ePart' (hs : SerreBos C q⁻¹) (i : I) : Module.End K U :=
  (ofInv C q).toLinearMap ∘ₗ ePart C q⁻¹ (i := i) (hs i) ∘ₗ (toInv C q).toLinearMap

theorem ePart'_one (hs : SerreBos C q⁻¹) (i : I) : ePart' hs i 1 = 0 := by
  change ofInv C q (ePart C q⁻¹ (hs i) (toInv C q 1)) = 0
  rw [map_one, ePart_one, map_zero]

theorem ePart'_F_mul (hs : SerreBos C q⁻¹) (i j : I) (x : U) :
    ePart' hs i (𝐅 j * x) = (if i = j then x else 0) + (((chiU C q i j)⁻¹ : Kˣ) : K) • (𝐅 j * ePart' hs i x) := by
  change ofInv C q (ePart C q⁻¹ (hs i) (toInv C q _)) = _ + _ • (_ * ofInv C q (ePart C q⁻¹ (hs i) (toInv C q x)))
  have h : chi C q⁻¹ i j = (((chiU C q i j)⁻¹ : Kˣ) : K) := by rw [chi, chiU, inv_zpow]
  rw [map_mul, toInv_F, ePart_F_mul, map_add, map_smul, map_mul, ofInv_F, h]
  split_ifs
  · rw [ofInv_toInv]
  · rw [map_zero]

/-- **The operators `E_i` of the Verma modules**, from `e'_i` and `e''_i`. -/
noncomputable def LowOps.of (hs : SerreBos C q) (hs' : SerreBos C q⁻¹) (n : I → ℕ) : LowOps C q n where
  e i := rr C q i • ((hw C q n i : K) • ((scal (chiU C q i)).toLinearMap ∘ₗ ePart' hs' i) -
    (((hw C q n i)⁻¹ : Kˣ) : K) • ((scal fun j => (chiU C q i j)⁻¹).toLinearMap ∘ₗ ePart C q (i := i) (hs i)))
  one i := by
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.comp_apply, ePart'_one, ePart_one, map_zero, smul_zero, sub_zero]
  F_mul i j x := by
    have h1 : (((chiU C q i j)⁻¹ : Kˣ) : K) * chiU C q i j = 1 := Units.inv_mul _
    have s1 : ∀ c : I → Kˣ, scal (C := C) (q := q) c (𝐅 j) = (c j : K) • 𝐅 j := fun c => UqMinus.lift_F ..
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.comp_apply, ePart'_F_mul, ePart_F_mul, AlgHom.toLinearMap_apply, map_add,
      map_smul, map_mul, s1, smul_mul_assoc, mul_smul_comm, mul_sub]
    rw [show chi C q i j = (chiU C q i j : K) from rfl]
    have h2 := congrArg (fun t : K => (rr C q i * hw C q n i * t) • (𝐅 j * scal (chiU C q i) (ePart' hs' i x))) h1
    have h3 := congrArg (fun t : K => (rr C q i * (((hw C q n i)⁻¹ : Kˣ) : K) * t) • (𝐅 j * scal (fun j => (chiU C q i j)⁻¹) (ePart C q (hs i) x))) h1
    beta_reduce at h2 h3
    split_ifs with h
    · simp only [hV, kO, lO, LinearMap.smul_apply, LinearMap.sub_apply, AlgHom.toLinearMap_apply]
      linear_combination (norm := module) h2 - h3
    · rw [map_zero, map_zero]; linear_combination (norm := module) h2 - h3

end MathlibExt.QuantumCoordinate
