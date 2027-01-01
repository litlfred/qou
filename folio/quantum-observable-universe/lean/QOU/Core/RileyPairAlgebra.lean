import Mathlib.Algebra.Quaternion
import QOU.Core.RileyKnotGroups

/-!
# Riley pairs: Riley's meridians in any ring, with no basis

Riley's parabolic meridians of a two-bridge knot are transvections `x ↦ x + f(x) v`,
`f(v) = 0`, of a rank-two module. What the knot group sees of them is only this: their
nilpotent parts `n = X − 1`, `p = Y − 1` satisfy

    n² = 0,   p² = 0,   n p + p n = c          (`c` central).

We call such `(n, p)` a **Riley pair** with parameter `c`. For the transvections
`n = v ⊗ f`, `p = w ⊗ g` one has `c = f(w) g(v)`; in Riley's coordinates `c = −ω`.

* The universal Riley pair lives in Mathlib's split quaternion algebra `ℍ[R, 0, 1, c]`
  (`i² = i`, `j² = c`, `ij = k`, `ji = j − k`): `n = k`, `p = j − k` (`model`).
* When `c` is a unit, every Riley pair in an `R`-algebra `A` is the image of the universal one
  under a unique algebra map `ℍ[R, 0, 1, c] → A` (`toBasis`, `lift_n`, `lift_p`).
* `1 + n` and `1 + p` are units, and at a root of `c² − c + 1` they satisfy Riley's `4₁`
  relation in every such `A` (`figureEight_relation`), so they define a holonomy of the
  figure-eight knot group into `Aˣ` (`holonomy₄₁`).
* The reduced norm `nrd q = (q q̄).re` is multiplicative (`nrd`), and the meridians have
  reduced norm `1` (`nrd_one_add_k`, `nrd_one_add_jk`).

Everything here is ring theory: no module, no matrix, no order, no limit.

-- Ref: [riley1972] (parabolic representations of two-bridge knot groups)
-/

open Quaternion QOU.Core.RileyKnotGroups

namespace QOU.Core.RileyPairAlgebra

variable {R : Type*} [CommRing R]

/-- A quaternion basis of `ℍ[R, c₁, c₂, c₃]` inside an `R`-algebra `A`, giving the universal
`AlgHom` out of `ℍ[R, c₁, c₂, c₃]` using only `Mathlib.Algebra.Quaternion`. -/
structure SplitQuatBasis (A : Type*) [Ring A] [Algebra R A] (c₁ c₂ c₃ : R) where
  i : A
  j : A
  k : A
  i_mul_i : i * i = c₁ • (1 : A) + c₂ • i
  j_mul_j : j * j = c₃ • (1 : A)
  i_mul_j : i * j = k
  j_mul_i : j * i = c₂ • j - k

namespace SplitQuatBasis

variable {A : Type*} [Ring A] [Algebra R A] {c₁ c₂ c₃ : R} (q : SplitQuatBasis A c₁ c₂ c₃)

theorem i_mul_k : q.i * q.k = c₁ • q.j + c₂ • q.k := by
  rw [← q.i_mul_j, ← mul_assoc, q.i_mul_i, add_mul, smul_mul_assoc, one_mul, smul_mul_assoc]

theorem k_mul_i : q.k * q.i = -c₁ • q.j := by
  rw [← q.i_mul_j, mul_assoc, q.j_mul_i, mul_sub, q.i_mul_k, neg_smul, mul_smul_comm, q.i_mul_j]
  linear_combination (norm := module)

theorem k_mul_j : q.k * q.j = c₃ • q.i := by
  rw [← q.i_mul_j, mul_assoc, q.j_mul_j, mul_smul_comm, mul_one]

theorem j_mul_k : q.j * q.k = (c₂ * c₃) • 1 - c₃ • q.i := by
  rw [← q.i_mul_j, ← mul_assoc, q.j_mul_i, sub_mul, smul_mul_assoc, q.j_mul_j, ← smul_assoc,
    q.k_mul_j]
  rfl

theorem k_mul_k : q.k * q.k = -((c₁ * c₃) • (1 : A)) := by
  rw [← q.i_mul_j, mul_assoc, ← mul_assoc q.j _ _, q.j_mul_i, ← q.i_mul_j, ← mul_assoc, mul_sub,
    ← mul_assoc, q.i_mul_i, add_mul, smul_mul_assoc, one_mul, sub_mul, smul_mul_assoc,
    mul_smul_comm, smul_mul_assoc, mul_assoc, q.j_mul_j, add_mul, smul_mul_assoc, q.j_mul_j,
    smul_smul, smul_mul_assoc, mul_assoc, q.j_mul_j]
  linear_combination (norm := module)

/-- Underlying map `ℍ[R, c₁, c₂, c₃] → A` of a quaternion basis. -/
def lift (x : ℍ[R,c₁,c₂,c₃]) : A :=
  algebraMap R _ x.re + x.imI • q.i + x.imJ • q.j + x.imK • q.k

theorem lift_zero : q.lift (0 : ℍ[R,c₁,c₂,c₃]) = 0 := by simp [lift]

theorem lift_one : q.lift (1 : ℍ[R,c₁,c₂,c₃]) = 1 := by simp [lift]

theorem lift_add (x y : ℍ[R,c₁,c₂,c₃]) : q.lift (x + y) = q.lift x + q.lift y := by
  simp only [lift, QuaternionAlgebra.re_add, map_add, QuaternionAlgebra.imI_add, add_smul,
    QuaternionAlgebra.imJ_add, QuaternionAlgebra.imK_add]
  abel

theorem lift_mul (x y : ℍ[R,c₁,c₂,c₃]) : q.lift (x * y) = q.lift x * q.lift y := by
  simp only [lift, Algebra.algebraMap_eq_smul_one]
  simp_rw [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
  simp only [q.i_mul_i, q.j_mul_j, q.i_mul_j, q.j_mul_i, q.i_mul_k, q.k_mul_i, q.k_mul_j,
    q.j_mul_k, q.k_mul_k]
  simp only [smul_smul, smul_neg, sub_eq_add_neg, ← add_assoc, neg_smul]
  simp only [mul_right_comm _ _ (c₁ * c₃), mul_comm _ (c₁ * c₃)]
  simp only [mul_comm _ c₁]
  simp only [mul_right_comm _ _ c₃]
  simp only [← mul_assoc]
  simp only [QuaternionAlgebra.re_mul, sub_eq_add_neg, add_smul, neg_smul,
    QuaternionAlgebra.imI_mul, ← add_assoc, QuaternionAlgebra.imJ_mul, QuaternionAlgebra.imK_mul]
  linear_combination (norm := module)

theorem lift_smul (r : R) (x : ℍ[R,c₁,c₂,c₃]) : q.lift (r • x) = r • q.lift x := by
  simp [lift, mul_smul, ← Algebra.smul_def]

/-- The `R`-algebra homomorphism `ℍ[R, c₁, c₂, c₃] →ₐ[R] A` induced by a quaternion basis. -/
@[simps!]
def liftHom : ℍ[R,c₁,c₂,c₃] →ₐ[R] A :=
  AlgHom.mk'
    { toFun := q.lift
      map_zero' := q.lift_zero
      map_one' := q.lift_one
      map_add' := q.lift_add
      map_mul' := q.lift_mul } q.lift_smul

end SplitQuatBasis

/-- A **Riley pair** with parameter `c` in an `R`-algebra `A`: square-zero `n`, `p` with
`n p + p n = c`. -/
structure RileyPair (A : Type*) [Ring A] [Algebra R A] (c : R) where
  /-- The nilpotent part `X − 1` of the first meridian. -/
  n : A
  /-- The nilpotent part `Y − 1` of the second meridian. -/
  p : A
  n_mul_n : n * n = 0
  p_mul_p : p * p = 0
  anticomm : n * p + p * n = algebraMap R A c

section Pair

variable {A : Type*} [Ring A] [Algebra R A] {c : R} (P : RileyPair A c)

namespace RileyPair

theorem p_mul_n : P.p * P.n = algebraMap R A c - P.n * P.p := by
  rw [← P.anticomm]; abel

theorem npn : P.n * P.p * P.n = c • P.n := by
  rw [mul_assoc, p_mul_n, mul_sub, ← mul_assoc P.n P.n, P.n_mul_n, zero_mul, sub_zero,
    ← Algebra.commutes, Algebra.smul_def]

theorem pnp : P.p * P.n * P.p = c • P.p := by
  rw [p_mul_n, sub_mul, mul_assoc P.n, P.p_mul_p, mul_zero, sub_zero, Algebra.smul_def]

theorem npnp : P.n * P.p * (P.n * P.p) = c • (P.n * P.p) := by
  rw [← mul_assoc, npn, smul_mul_assoc]

/-- `1 + n` is a unit with inverse `1 − n`. -/
def xU : Aˣ where
  val := 1 + P.n
  inv := 1 - P.n
  val_inv := by rw [mul_sub, mul_one, add_mul, one_mul, P.n_mul_n]; abel
  inv_val := by rw [sub_mul, one_mul, mul_add, mul_one, P.n_mul_n]; abel

/-- `1 + p` is a unit with inverse `1 − p`. -/
def yU : Aˣ where
  val := 1 + P.p
  inv := 1 - P.p
  val_inv := by rw [mul_sub, mul_one, add_mul, one_mul, P.p_mul_p]; abel
  inv_val := by rw [sub_mul, one_mul, mul_add, mul_one, P.p_mul_p]; abel

/-- **A Riley pair with unit parameter is a quaternion basis** `i = c⁻¹ n p`, `j = n + p`,
`k = n` of `ℍ[R, 0, 1, c]`. -/
def toBasis {ci : R} (hci : c * ci = 1) : SplitQuatBasis A 0 1 c where
  i := ci • (P.n * P.p)
  j := P.n + P.p
  k := P.n
  i_mul_i := by
    rw [smul_mul_smul_comm, npnp, smul_smul, zero_smul, zero_add, one_smul,
      show ci * ci * c = ci by rw [mul_assoc, mul_comm ci c, hci, mul_one]]
  j_mul_j := by
    rw [add_mul, mul_add, mul_add, P.n_mul_n, P.p_mul_p, zero_add, add_zero, P.anticomm,
      Algebra.algebraMap_eq_smul_one]
  i_mul_j := by
    rw [smul_mul_assoc, mul_add, P.npn, mul_assoc, P.p_mul_p, mul_zero, add_zero,
      smul_smul, mul_comm, hci, one_smul]
  j_mul_i := by
    rw [mul_smul_comm, add_mul, ← mul_assoc, ← mul_assoc, P.n_mul_n, zero_mul, zero_add, P.pnp,
      smul_smul, mul_comm, hci, one_smul, one_smul, add_sub_cancel_left]

end RileyPair

end Pair

/-! ## The universal Riley pair in the split quaternion algebra -/

section Model

variable (c : R)

/-- **The universal Riley pair**: `n = k`, `p = j − k` in `ℍ[R, 0, 1, c]`. -/
def model : RileyPair ℍ[R,0,1,c] c where
  n := ⟨0, 0, 0, 1⟩
  p := ⟨0, 0, 1, -1⟩
  n_mul_n := by ext <;> simp
  p_mul_p := by ext <;> simp
  anticomm := by
    ext <;> simp [QuaternionAlgebra.algebraMap_eq]

variable {c}

theorem model_n : (model c).n = ⟨0, 0, 0, 1⟩ := rfl
theorem model_p : (model c).p = ⟨0, 0, 1, -1⟩ := rfl

variable {A : Type*} [Ring A] [Algebra R A] (P : RileyPair A c) {ci : R} (hci : c * ci = 1)

/-- The universal property: the algebra map sends `n ↦ n`. -/
theorem lift_n : (P.toBasis hci).liftHom (model c).n = P.n := by
  simp [model, SplitQuatBasis.lift, RileyPair.toBasis]

/-- The universal property: the algebra map sends `p ↦ p`. -/
theorem lift_p : (P.toBasis hci).liftHom (model c).p = P.p := by
  simp [model, SplitQuatBasis.lift, RileyPair.toBasis]

/-- **Riley's `4₁` relation** `W X = Y W`, `W = X⁻¹ Y X Y⁻¹`, for the universal pair at a
root of `c² − c + 1`. -/
theorem model_relation (hc : c ^ 2 - c + 1 = 0) :
    let X : ℍ[R,0,1,c] := 1 + (model c).n
    let Y : ℍ[R,0,1,c] := 1 + (model c).p
    let W := (1 - (model c).n) * Y * X * (1 - (model c).p)
    W * X = Y * W := by
  intro X Y W
  simp only [X, Y, W, model]
  ext <;> simp <;> ring_nf <;> first | linear_combination -hc | linear_combination 2 * hc

end Model

/-! ## Riley's relation and the holonomy in any algebra -/

section Holonomy

variable {c : R} {A : Type*} [Ring A] [Algebra R A] (P : RileyPair A c)

/-- `c(1 − c) = 1` at a root of `c² − c + 1`, so `c` is a unit. -/
theorem mul_one_sub_eq (hc : c ^ 2 - c + 1 = 0) : c * (1 - c) = 1 := by
  linear_combination -hc

/-- **Riley's `4₁` relation in any algebra with a Riley pair.** -/
theorem figureEight_relation (hc : c ^ 2 - c + 1 = 0) :
    ((P.xU⁻¹ * P.yU * P.xU * P.yU⁻¹) * P.xU : Aˣ) = P.yU * (P.xU⁻¹ * P.yU * P.xU * P.yU⁻¹) := by
  apply Units.ext
  have h := congrArg (P.toBasis (mul_one_sub_eq hc)).liftHom (model_relation hc)
  simp only [map_mul, map_add, map_sub, map_one, lift_n, lift_p] at h
  simpa [RileyPair.xU, RileyPair.yU, mul_assoc] using h

/-- **Riley's holonomy of `4₁` into `Aˣ`**: `x ↦ 1 + n`, `y ↦ 1 + p`. -/
def holonomy₄₁ (hc : c ^ 2 - c + 1 = 0) : figureEightKnotGroup →* Aˣ :=
  PresentedGroup.toGroup (f := ![P.xU, P.yU]) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [figureEightRelator, map_mul, map_inv, FreeGroup.lift_apply_of]
    exact relator_eq_one (figureEight_relation P hc))

theorem holonomy₄₁_of0 (hc : c ^ 2 - c + 1 = 0) :
    holonomy₄₁ P hc (PresentedGroup.of 0) = P.xU := by
  simp [holonomy₄₁]

theorem holonomy₄₁_of1 (hc : c ^ 2 - c + 1 = 0) :
    holonomy₄₁ P hc (PresentedGroup.of 1) = P.yU := by
  simp [holonomy₄₁]

end Holonomy

/-! ## The reduced norm -/

section Norm

variable {c : R}

/-- **The reduced norm** `nrd q = (q q̄).re` of `ℍ[R, 0, 1, c]`; it is multiplicative. -/
def nrd : ℍ[R,0,1,c] →* R where
  toFun a := (a * star a).re
  map_one' := by simp
  map_mul' x y := QuaternionAlgebra.coe_injective <| by
    conv_lhs => rw [← QuaternionAlgebra.mul_star_eq_coe, star_mul, mul_assoc, ← mul_assoc y,
      QuaternionAlgebra.mul_star_eq_coe y, QuaternionAlgebra.coe_commutes, ← mul_assoc,
      QuaternionAlgebra.mul_star_eq_coe x,
      ← QuaternionAlgebra.coe_mul]

theorem nrd_apply (a : ℍ[R,0,1,c]) :
    nrd a = a.re * a.re + a.re * a.imI - c * a.imJ * a.imJ - c * a.imJ * a.imK := by
  simp [nrd]; ring

theorem mul_star_eq_nrd (a : ℍ[R,0,1,c]) : a * star a = ((nrd a : R) : ℍ[R,0,1,c]) :=
  QuaternionAlgebra.mul_star_eq_coe a

theorem star_mul_eq_nrd (a : ℍ[R,0,1,c]) : star a * a = ((nrd a : R) : ℍ[R,0,1,c]) := by
  rw [QuaternionAlgebra.star_mul_eq_coe]; congr 1; show _ = (a * star a).re; simp; ring

theorem nrd_one_add_k : nrd (1 + (model c).n) = 1 := by
  rw [nrd_apply]; simp [model]

theorem nrd_one_add_jk : nrd (1 + (model c).p) = 1 := by
  rw [nrd_apply]; simp [model]

end Norm

/-! ## The norm-one group and the holonomy into it -/

section NormOne

variable {c : R}

/-- **The corner functional**: `n q n = (c · q.imJ) n`. Under `ℍ[R, 0, 1, c] ≅ M₂(R)` this is
the lower-left entry, read without a basis. -/
theorem model_corner (q : ℍ[R,0,1,c]) :
    (model c).n * q * (model c).n = (c * q.imJ) • (model c).n := by
  ext <;> simp [model]

/-- A quaternion is unitary for the canonical involution iff its reduced norm is `1`. -/
theorem mem_unitary_iff (a : ℍ[R,0,1,c]) : a ∈ unitary ℍ[R,0,1,c] ↔ nrd a = 1 := by
  rw [Unitary.mem_iff, star_mul_eq_nrd, mul_star_eq_nrd]
  constructor
  · rintro ⟨h, -⟩
    exact QuaternionAlgebra.coe_injective (h.trans QuaternionAlgebra.coe_one.symm)
  · intro h
    rw [h, QuaternionAlgebra.coe_one]
    exact ⟨rfl, rfl⟩

theorem star_one_add_n : star (1 + (model c).n) = 1 - (model c).n := by
  ext <;> simp [model]

theorem star_one_add_p : star (1 + (model c).p) = 1 - (model c).p := by
  ext <;> simp [model]

/-- Riley's meridian `x ↦ 1 + k` in the norm-one group. -/
def xS : unitary ℍ[R,0,1,c] := ⟨1 + (model c).n, (mem_unitary_iff _).2 nrd_one_add_k⟩

/-- Riley's meridian `y ↦ 1 + j − k` in the norm-one group. -/
def yS : unitary ℍ[R,0,1,c] := ⟨1 + (model c).p, (mem_unitary_iff _).2 nrd_one_add_jk⟩

theorem toUnits_xS : Unitary.toUnits (xS (c := c)) = (model c).xU := Units.ext rfl

theorem toUnits_yS : Unitary.toUnits (yS (c := c)) = (model c).yU := Units.ext rfl

/-- **Riley's `4₁` relation in the norm-one group.** -/
theorem figureEight_relation_U (hc : c ^ 2 - c + 1 = 0) :
    ((xS⁻¹ * yS * xS * yS⁻¹) * xS : unitary ℍ[R,0,1,c]) = yS * (xS⁻¹ * yS * xS * yS⁻¹) := by
  apply Subtype.ext
  have h := model_relation hc
  simp only at h
  have hx : ((xS : unitary ℍ[R,0,1,c]) : ℍ[R,0,1,c]) = 1 + (model c).n := rfl
  have hy : ((yS : unitary ℍ[R,0,1,c]) : ℍ[R,0,1,c]) = 1 + (model c).p := rfl
  simp only [← Unitary.star_eq_inv, Submonoid.coe_mul, Unitary.coe_star, hx, hy,
    star_one_add_n, star_one_add_p]
  exact h

/-- **Riley's holonomy of `4₁` into the norm-one group of `ℍ[R, 0, 1, c]`**, at a root of
`c² − c + 1`. -/
def holonomyU (hc : c ^ 2 - c + 1 = 0) : figureEightKnotGroup →* unitary ℍ[R,0,1,c] :=
  PresentedGroup.toGroup (f := ![xS, yS]) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [figureEightRelator, map_mul, map_inv, FreeGroup.lift_apply_of]
    have h0 : (![xS, yS] : Fin 2 → unitary ℍ[R,0,1,c]) 0 = xS := rfl
    have h1 : (![xS, yS] : Fin 2 → unitary ℍ[R,0,1,c]) 1 = yS := rfl
    rw [h0, h1]
    rw [relator_eq_one (figureEight_relation_U hc)])

theorem holonomyU_of0 (hc : c ^ 2 - c + 1 = 0) :
    holonomyU hc (PresentedGroup.of 0) = xS :=
  PresentedGroup.toGroup.of _

theorem holonomyU_of1 (hc : c ^ 2 - c + 1 = 0) :
    holonomyU hc (PresentedGroup.of 1) = yS :=
  PresentedGroup.toGroup.of _

end NormOne

/-! ## Change of rings -/

section Map

variable {S : Type*} [CommRing S] (f : R →+* S) (c : R)

/-- `ℍ[R, 0, 1, c] → ℍ[S, 0, 1, f c]`, coordinatewise. -/
def mapQ : ℍ[R,0,1,c] →+* ℍ[S,0,1,f c] where
  toFun q := ⟨f q.re, f q.imI, f q.imJ, f q.imK⟩
  map_one' := by ext <;> simp
  map_mul' x y := by ext <;> simp
  map_zero' := by ext <;> simp
  map_add' x y := by ext <;> simp

variable {f c}

theorem mapQ_re (q : ℍ[R,0,1,c]) : (mapQ f c q).re = f q.re := rfl
theorem mapQ_imI (q : ℍ[R,0,1,c]) : (mapQ f c q).imI = f q.imI := rfl
theorem mapQ_imJ (q : ℍ[R,0,1,c]) : (mapQ f c q).imJ = f q.imJ := rfl
theorem mapQ_imK (q : ℍ[R,0,1,c]) : (mapQ f c q).imK = f q.imK := rfl

theorem nrd_mapQ (q : ℍ[R,0,1,c]) : nrd (mapQ f c q) = f (nrd q) := by
  rw [nrd_apply, nrd_apply]; simp [mapQ_re, mapQ_imI, mapQ_imJ, mapQ_imK]

theorem mapQ_injective (hf : Function.Injective f) : Function.Injective (mapQ f c) := by
  intro a b h
  have := QuaternionAlgebra.ext_iff.1 h
  exact QuaternionAlgebra.ext (hf this.1) (hf this.2.1) (hf this.2.2.1) (hf this.2.2.2)

theorem mapQ_model_n : mapQ f c (model c).n = (model (f c)).n := by
  ext <;> simp [mapQ_re, mapQ_imI, mapQ_imJ, mapQ_imK, model]

theorem mapQ_model_p : mapQ f c (model c).p = (model (f c)).p := by
  ext <;> simp [mapQ_re, mapQ_imI, mapQ_imJ, mapQ_imK, model]

end Map

end QOU.Core.RileyPairAlgebra
