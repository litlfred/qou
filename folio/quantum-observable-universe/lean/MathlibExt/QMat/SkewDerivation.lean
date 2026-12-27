import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.Module
import MathlibExt.QMat.Basic

/-!
# Skew derivations of the algebra of a quantum matrix

`scale s` is the algebra endomorphism `X_ij ↦ s_i X_ij`. Let `Z_ij` be given such that the upper
triangular `2 × 2` blocks

  `(s_i X_ij, Z_ij ; 0, t_i X_ij)`

form a quantum matrix (`tri`). The upper right corner of the resulting algebra map is a linear map
`E` with (`skew_mul`, `skew_X`)

  `E(x y) = E(x) · scale t y + scale s x · E(y)`, `E(X_ij) = Z_ij`.

* `eq_zero_of_skew`: a linear map with such a rule that vanishes at `1` and at the entries is `0`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §5.
-/

set_option autoImplicit false

namespace QMat

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

theorem isQMat_scale (s : I → R) : IsQMat q qi fun (i : I) (j : J) => s i • X R q qi i j :=
  fun i k j l => by
    have h := congrArg ((s i * s k) • ·) (isQMat_X (R := R) (q := q) (qi := qi) i k j l)
    simp only [smul_mul_smul_comm, smul_add, smul_smul] at h ⊢
    refine Eq.trans ?_ (h.trans ?_) <;> congr 2 <;> ring

variable (J) in
/-- `X_ij ↦ s_i X_ij`. -/
noncomputable def scale (s : I → R) : Alg R q qi I J →ₐ[R] Alg R q qi I J := lift (isQMat_scale s)

theorem scale_X (s : I → R) (i : I) (j : J) :
    scale J s (X R q qi i j) = s i • X R q qi i j := lift_X _ _ _

theorem scale_scale (s t : I → R) (x : Alg R q qi I J) :
    scale J s (scale J t x) = scale J (fun i => s i * t i) x := by
  have h : (scale J s).comp (scale J t) = scale (q := q) (qi := qi) J fun i => s i * t i :=
    algHom_ext fun i j => by
      rw [AlgHom.comp_apply, scale_X, map_smul, scale_X, scale_X, smul_smul, mul_comm]
  exact DFunLike.congr_fun h x

theorem scale_one (x : Alg R q qi I J) : scale J (fun _ => 1) x = x := by
  have h : scale (q := q) (qi := qi) J (fun _ : I => (1 : R)) = AlgHom.id R _ :=
    algHom_ext fun i j => by rw [scale_X, one_smul]; rfl
  exact DFunLike.congr_fun h x

/-- The upper triangular blocks, as operators on pairs. -/
noncomputable def tri (s t : I → R) (Z : I → J → Alg R q qi I J) (i : I) (j : J) :
    Module.End R (Alg R q qi I J × Alg R q qi I J) :=
  LinearMap.prod
    ((LinearMap.mulLeft R (s i • X R q qi i j)).comp (LinearMap.fst R _ _) +
      (LinearMap.mulLeft R (Z i j)).comp (LinearMap.snd R _ _))
    ((LinearMap.mulLeft R (t i • X R q qi i j)).comp (LinearMap.snd R _ _))

theorem tri_apply (s t : I → R) (Z : I → J → Alg R q qi I J) (i : I) (j : J)
    (u : Alg R q qi I J × Alg R q qi I J) : tri s t Z i j u =
      (s i • X R q qi i j * u.1 + Z i j * u.2, t i • X R q qi i j * u.2) := rfl

section Skew

variable {s t : I → R} {Z : I → J → Alg R q qi I J} (h : IsQMat q qi (tri s t Z))

/-- The upper right corner. -/
noncomputable def skew : Module.End R (Alg R q qi I J) :=
  (LinearMap.fst R _ _).comp ((LinearMap.applyₗ (0, 1)).comp (lift h).toLinearMap)

theorem skew_apply (x : Alg R q qi I J) : skew h x = (lift h x (0, 1)).1 := rfl

theorem lift_tri (x : Alg R q qi I J) : ∀ u, lift h x u =
    (scale J s x * u.1 + skew h x * u.2, scale J t x * u.2) := by
  refine induction (R := R) (q := q) (qi := qi) (p := fun x => ∀ u, lift h x u =
    (scale J s x * u.1 + skew h x * u.2, scale J t x * u.2)) ?_ ?_ ?_ ?_ x
  · intro u
    rw [skew_apply, map_one, map_one, map_one]
    simp
  · intro c a ha u
    rw [map_smul, map_smul, map_smul, map_smul, LinearMap.smul_apply, ha u]
    simp only [Prod.smul_mk, smul_add, smul_mul_assoc]
  · intro a b ha hb u
    rw [map_add, map_add, map_add, map_add, LinearMap.add_apply, ha u, hb u]
    simp only [Prod.mk_add_mk, add_mul]
    congr 1; abel
  · intro i j a ha u
    rw [skew_apply, map_mul, map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, ha u,
      ha (0, 1), lift_X, tri_apply, tri_apply, scale_X, scale_X]
    simp only [mul_zero, zero_add, mul_one, add_mul, mul_add, mul_assoc, add_assoc]

/-- **The product rule.** -/
theorem skew_mul (x y : Alg R q qi I J) :
    skew h (x * y) = skew h x * scale J t y + scale J s x * skew h y := by
  rw [skew_apply, map_mul, Module.End.mul_apply, lift_tri h x, lift_tri h y]
  simp only [mul_zero, zero_add, mul_one]
  exact add_comm _ _

theorem skew_X (i : I) (j : J) : skew h (X R q qi i j) = Z i j := by
  rw [skew_apply, lift_X, tri_apply, mul_zero, zero_add, mul_one]

theorem skew_one : skew h 1 = 0 := by rw [skew_apply, map_one]; rfl

end Skew

/-- A linear map with a skew product rule that vanishes at `1` and at the entries is `0`. -/
theorem eq_zero_of_skew {Z : Module.End R (Alg R q qi I J)}
    (P Q : Module.End R (Alg R q qi I J)) (h : ∀ x y, Z (x * y) = Z x * P y + Q x * Z y)
    (h1 : Z 1 = 0) (hX : ∀ i j, Z (X R q qi i j) = 0) : Z = 0 := by
  refine LinearMap.ext fun x => ?_
  refine induction (R := R) (q := q) (qi := qi) (p := fun x => Z x = 0) h1 ?_ ?_ ?_ x
  · intro c a ha; rw [map_smul, ha, smul_zero]
  · intro a b ha hb; rw [map_add, ha, hb, add_zero]
  · intro i j a ha; rw [h, hX, ha, zero_mul, mul_zero, add_zero]

end QMat
