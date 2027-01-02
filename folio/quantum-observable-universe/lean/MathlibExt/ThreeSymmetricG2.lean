import MathlibExt.ThreeSymmetricSphereUnique
import Mathlib.Algebra.Lie.Subalgebra
import Mathlib.Algebra.Lie.OfAssociative

/-!
# The Lie algebra of `G₂` behind the six-sphere

`MathlibExt.ThreeSymmetricSphere` starts from the tensors of `S⁶ = G₂/SU(3)` on the tangent space
`S³`, for a commutative ring `S` with an involution and a cube root of unity `ω`. This file builds
the Lie algebra behind them, over any such ring.

* `g2Isotropy`: the isotropy algebra. By `mem_g2Isotropy_iff_trace` it is `𝔰𝔲(3)`: the maps that are
  skew for the Hermitian product and have trace `0`.
* `G2`: the sum of the isotropy algebra and `S³`, with the bracket
  `[(A, X), (B, Y)] = ([A, B] + D(X, Y), A Y - B X + 2 (X × Y)*)`. The map `D(X, Y)` (`sphereDer`)
  has integer coefficients, so no division is needed. The Jacobi identity for `X, Y, Z` in `S³` is
  the vector identity `(X × Y) × Z = (X · Z) Y - (Y · Z) X`, used twice.
* `G2.shift`: the automorphism `(A, X) ↦ (A, ω X)` of order `3`. Its fixed subalgebra is `𝔰𝔲(3)`
  (`G2.mem_fixed_shift`), its complement is `S³` (`G2.tangent`), and the bracket on the complement
  is twice the bracket of the six-sphere (`G2.bracket_tangent`).
* `sphere_isotropy_unique`: the metric and the almost complex structure that `𝔰𝔲(3)` preserves are
  unique, up to a scale and a sign.

`MathlibExt.ThreeSymmetricOctonion` shows that `G2` is the algebra of derivations of the octonions.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4 (the sphere `S⁶`).
-/

namespace MathlibExt.ThreeSymmetric

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section G2

variable (R : Type*) {S : Type*} [CommRing R] [CommRing S] [Algebra R S] [StarRing S] [Star R]
  [TrivialStar R] [StarModule R S]

/-- The Hermitian product `∑ Xᵢ Yᵢ*`. -/
def herm (X Y : Fin 3 → S) : S := ∑ i, X i * star (Y i)

omit [CommRing R] [Algebra R S] [Star R] [TrivialStar R] [StarModule R S] in
theorem herm_eq (X Y : Fin 3 → S) :
    herm X Y = X 0 * star (Y 0) + X 1 * star (Y 1) + X 2 * star (Y 2) := Fin.sum_univ_three _

/-- The isotropy algebra: the `S`-linear maps that are skew for the Hermitian product and are
derivations of the conjugate cross product. For `ℂ³` it is `𝔰𝔲(3)`. -/
def g2Isotropy (S : Type*) [CommRing S] [Algebra R S] [StarRing S] [StarModule R S] :
    LieSubalgebra R (Module.End S (Fin 3 → S)) where
  carrier := {A | (∀ X Y, herm (A X) Y = -herm X (A Y)) ∧
    ∀ X Y, A (crossStar R X Y) = crossStar R (A X) Y + crossStar R X (A Y)}
  add_mem' {A B} hA hB := by
    refine ⟨fun X Y => ?_, fun X Y => ?_⟩
    · have h1 := hA.1 X Y
      have h2 := hB.1 X Y
      simp only [herm_eq, LinearMap.add_apply, Pi.add_apply, star_add] at h1 h2 ⊢
      linear_combination h1 + h2
    · simp only [LinearMap.add_apply, hA.2, hB.2, map_add]
      abel
  zero_mem' := ⟨fun X Y => by simp [herm_eq], fun X Y => by simp⟩
  smul_mem' c A hA := by
    refine ⟨fun X Y => ?_, fun X Y => ?_⟩
    · have h1 := hA.1 X Y
      simp only [herm_eq, LinearMap.smul_apply, Pi.smul_apply, star_smul, star_trivial,
        smul_mul_assoc, mul_smul_comm, ← smul_add, ← smul_neg] at h1 ⊢
      rw [h1]
    · simp only [LinearMap.smul_apply, hA.2, map_smul, smul_add]
  lie_mem' {A B} hA hB := by
    refine ⟨fun X Y => ?_, fun X Y => ?_⟩
    · have h1 := hA.1 (B X) Y
      have h2 := hB.1 (A X) Y
      have h3 := hA.1 X (B Y)
      have h4 := hB.1 X (A Y)
      simp only [herm_eq, Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply, Pi.sub_apply,
        star_sub] at h1 h2 h3 h4 ⊢
      linear_combination h1 - h2 + h3 - h4
    · simp only [Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply, hA.2, hB.2, map_add,
        map_sub]
      abel

variable {R}

theorem mem_g2Isotropy {A : Module.End S (Fin 3 → S)} :
    A ∈ g2Isotropy R S ↔ (∀ X Y, herm (A X) Y = -herm X (A Y)) ∧
      ∀ X Y, A (crossStar R X Y) = crossStar R (A X) Y + crossStar R X (A Y) := Iff.rfl

/-- The map `Z ↦ 3 ⟨Z, X⟩ Y - 3 ⟨Z, Y⟩ X + (⟨X, Y⟩ - ⟨Y, X⟩) Z`. -/
def sphereDer (X Y : Fin 3 → S) : Module.End S (Fin 3 → S) where
  toFun Z i := 3 * herm Z X * Y i - 3 * herm Z Y * X i + (herm X Y - herm Y X) * Z i
  map_add' Z W := funext fun i => by simp only [herm_eq, Pi.add_apply]; ring
  map_smul' c Z := funext fun i => by
    simp only [herm_eq, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem sphereDer_apply (X Y Z : Fin 3 → S) (i : Fin 3) : sphereDer X Y Z i =
    3 * herm Z X * Y i - 3 * herm Z Y * X i + (herm X Y - herm Y X) * Z i := rfl

theorem sphereDer_mem (X Y : Fin 3 → S) : sphereDer X Y ∈ g2Isotropy R S := by
  refine ⟨fun Z W => ?_, fun Z W => funext fun i => ?_⟩
  · simp only [herm_eq, sphereDer_apply, star_add, star_sub, star_mul, star_star, star_ofNat]
    ring
  · simp only [Pi.add_apply, crossStar_apply, sphereDer_apply, herm_eq]
    fin_cases i <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add, Fin.reduceAdd,
      star_add, star_sub, star_mul, star_star, star_ofNat] <;> ring

/-- The part of the Jacobi identity with values in the tangent space. -/
theorem sphereDer_jacobi (X Y Z : Fin 3 → S) :
    (4 : R) • crossStar R X (crossStar R Y Z) - sphereDer Y Z X =
      sphereDer X Y Z + (4 : R) • crossStar R (crossStar R X Y) Z +
        ((4 : R) • crossStar R Y (crossStar R X Z) - sphereDer X Z Y) := by
  refine funext fun i => ?_
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, crossStar_apply]
  simp only [Algebra.smul_def, map_ofNat, sphereDer_apply, herm_eq]
  fin_cases i <;>
  simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add, Fin.reduceAdd,
      star_sub, star_mul, star_star] <;> ring

/-- The part of the Jacobi identity with values in the isotropy algebra. -/
theorem sphereDer_cross (X Y Z : Fin 3 → S) : sphereDer X (crossStar R Y Z) =
    sphereDer (crossStar R X Y) Z + sphereDer Y (crossStar R X Z) := by
  refine LinearMap.ext fun W => funext fun i => ?_
  simp only [LinearMap.add_apply, Pi.add_apply, crossStar_apply, sphereDer_apply, herm_eq]
  fin_cases i <;>
  simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add, Fin.reduceAdd,
      star_sub, star_mul, star_star] <;> ring

theorem lie_sphereDer {A : Module.End S (Fin 3 → S)}
    (hA : ∀ X Y, herm (A X) Y = -herm X (A Y)) (X Y : Fin 3 → S) :
    ⁅A, sphereDer X Y⁆ = sphereDer (A X) Y + sphereDer X (A Y) := by
  refine LinearMap.ext fun Z => funext fun i => ?_
  have h1 : A (sphereDer X Y Z) =
      (3 * herm Z X) • A Y - (3 * herm Z Y) • A X + (herm X Y - herm Y X) • A Z := by
    rw [← map_smul, ← map_smul, ← map_smul, ← map_sub, ← map_add]; rfl
  rw [Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, h1]
  simp only [LinearMap.add_apply, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    sphereDer_apply, hA]
  ring

theorem coe_add' (A B : g2Isotropy R S) : (A + B).1 = A.1 + B.1 := rfl

theorem coe_smul' (c : R) (A : g2Isotropy R S) : (c • A).1 = c • A.1 := rfl

/-- `sphereDer` as a bilinear map to the isotropy algebra. -/
def isotropyDer : (Fin 3 → S) →ₗ[R] (Fin 3 → S) →ₗ[R] g2Isotropy R S :=
  LinearMap.mk₂ R (fun X Y => ⟨sphereDer X Y, sphereDer_mem X Y⟩)
    (fun X X' Y => Subtype.ext <| LinearMap.ext fun Z => funext fun i => by
      simp only [coe_add', LinearMap.add_apply, Pi.add_apply, sphereDer_apply,
        herm_eq, star_add]
      ring)
    (fun c X Y => Subtype.ext <| LinearMap.ext fun Z => funext fun i => by
      simp only [coe_smul', LinearMap.smul_apply, Pi.smul_apply, sphereDer_apply,
        herm_eq, star_smul, star_trivial]
      simp only [Algebra.smul_def]
      ring)
    (fun X Y Y' => Subtype.ext <| LinearMap.ext fun Z => funext fun i => by
      simp only [coe_add', LinearMap.add_apply, Pi.add_apply, sphereDer_apply,
        herm_eq, star_add]
      ring)
    (fun c X Y => Subtype.ext <| LinearMap.ext fun Z => funext fun i => by
      simp only [coe_smul', LinearMap.smul_apply, Pi.smul_apply, sphereDer_apply,
        herm_eq, star_smul, star_trivial]
      simp only [Algebra.smul_def]
      ring)

theorem coe_isotropyDer (X Y : Fin 3 → S) :
    (isotropyDer (R := R) X Y : Module.End S (Fin 3 → S)) = sphereDer X Y := rfl

variable (R S) in
/-- The Lie algebra of `G₂`: the isotropy algebra plus the tangent space `S³`. For `ℂ³` this is
the compact form. -/
def G2 : Type _ := g2Isotropy R S × (Fin 3 → S)

namespace G2

instance : AddCommGroup (G2 R S) := inferInstanceAs (AddCommGroup (g2Isotropy R S × (Fin 3 → S)))

instance : Module R (G2 R S) := inferInstanceAs (Module R (g2Isotropy R S × (Fin 3 → S)))

@[ext] theorem ext {x y : G2 R S} (h1 : ∀ X, x.1.1 X = y.1.1 X) (h2 : x.2 = y.2) : x = y :=
  Prod.ext (Subtype.ext (LinearMap.ext h1)) h2

/-- `[(A, X), (B, Y)] = ([A, B] + D(X, Y), A Y - B X + 2 X × Y)`. -/
instance : Bracket (G2 R S) (G2 R S) where
  bracket x y := (⁅x.1, y.1⁆ + isotropyDer x.2 y.2,
    x.1.1 y.2 - y.1.1 x.2 + (2 : R) • crossStar R x.2 y.2)

theorem lie_fst (x y : G2 R S) : ⁅x, y⁆.1 = ⁅x.1, y.1⁆ + isotropyDer x.2 y.2 := rfl

theorem lie_snd (x y : G2 R S) :
    ⁅x, y⁆.2 = x.1.1 y.2 - y.1.1 x.2 + (2 : R) • crossStar R x.2 y.2 := rfl

theorem add_fst (x y : G2 R S) : (x + y).1 = x.1 + y.1 := rfl

theorem add_snd (x y : G2 R S) : (x + y).2 = x.2 + y.2 := rfl

theorem smul_fst (c : R) (x : G2 R S) : (c • x).1 = c • x.1 := rfl

theorem smul_snd (c : R) (x : G2 R S) : (c • x).2 = c • x.2 := rfl

theorem isotropyDer_self (X : Fin 3 → S) : isotropyDer (R := R) X X = 0 :=
  Subtype.ext <| LinearMap.ext fun Z => funext fun i => by
    rw [coe_isotropyDer, sphereDer_apply]; simp

theorem crossStar_self (X : Fin 3 → S) : crossStar R X X = 0 := funext fun i => by
  rw [crossStar_apply, mul_comm, sub_self, star_zero]; rfl

theorem lie_isotropyDer (A : g2Isotropy R S) (X Y : Fin 3 → S) :
    ⁅A, isotropyDer (R := R) X Y⁆ = isotropyDer (A.1 X) Y + isotropyDer X (A.1 Y) :=
  Subtype.ext (lie_sphereDer ((mem_g2Isotropy (R := R)).mp A.2).1 X Y)

theorem isotropyDer_cross (X Y Z : Fin 3 → S) : isotropyDer (R := R) X (crossStar R Y Z) =
    isotropyDer (crossStar R X Y) Z + isotropyDer Y (crossStar R X Z) :=
  Subtype.ext (sphereDer_cross X Y Z)

theorem isotropyDer_swap (X Y : Fin 3 → S) : isotropyDer (R := R) X Y = -isotropyDer Y X := by
  have h := isotropyDer_self (R := R) (X + Y)
  simp only [map_add, LinearMap.add_apply, isotropyDer_self, zero_add, add_zero] at h
  exact eq_neg_of_add_eq_zero_right h

theorem jacobi_aux {G : Type*} [AddCommGroup G] (a b d1 d2 d3 d4 d5 d6 e1 e2 : G) :
    a + b + (d1 + d2) + (d3 - d4 + (e1 + e2)) =
      a + -(d5 + d4) + (d1 - d6 + e1) + (b + (d6 + d3) + (d2 - -d5 + e2)) := by
  abel

theorem leibniz_fst (x y z : G2 R S) : ⁅x, ⁅y, z⁆⁆.1 = (⁅⁅x, y⁆, z⁆ + ⁅y, ⁅x, z⁆⁆).1 := by
  have h1 := lie_isotropyDer x.1 y.2 z.2
  have h2 := lie_isotropyDer y.1 x.2 z.2
  have h3 : ⁅isotropyDer (R := R) x.2 y.2, z.1⁆ = _ :=
    (lie_skew _ _).symm.trans (congrArg _ (lie_isotropyDer z.1 x.2 y.2))
  have h4 := isotropyDer_swap (R := R) y.2 (z.1.1 x.2)
  simp only [lie_fst, lie_snd, add_fst, lie_add, add_lie, map_add, map_sub, map_smul,
    LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
    isotropyDer_cross x.2 y.2 z.2, smul_add]
  rw [h1, h2, h3, h4, leibniz_lie x.1 y.1 z.1]
  exact jacobi_aux _ _ _ _ _ _ _ _ _ _

theorem leibniz_snd (x y z : G2 R S) : ⁅x, ⁅y, z⁆⁆.2 = (⁅⁅x, y⁆, z⁆ + ⁅y, ⁅x, z⁆⁆).2 := by
  have h := sphereDer_jacobi (R := R) x.2 y.2 z.2
  have h1 := ((mem_g2Isotropy (R := R)).mp x.1.2).2 y.2 z.2
  have h2 := ((mem_g2Isotropy (R := R)).mp y.1.2).2 x.2 z.2
  have h3 := ((mem_g2Isotropy (R := R)).mp z.1.2).2 x.2 y.2
  have h4 : ∀ X Y : Fin 3 → S, crossStar R X Y = -crossStar R Y X := fun X Y => by
    have h := crossStar_self (R := R) (X + Y)
    simp only [map_add, LinearMap.add_apply, crossStar_self, zero_add, add_zero] at h
    exact eq_neg_of_add_eq_zero_right h
  simp only [lie_fst, lie_snd, add_snd, coe_add', LieSubalgebra.coe_bracket, Ring.lie_def,
    LinearMap.sub_apply, LinearMap.add_apply, Module.End.mul_apply, coe_isotropyDer, map_add,
    map_sub, map_smul, LinearMap.map_smul_of_tower, LinearMap.smul_apply, smul_add,
    smul_sub, smul_smul,
    h1, h2, h3]
  rw [h4 (z.1.1 x.2) y.2]
  linear_combination (norm := module) h

/-- **The Lie algebra of `G₂`.** The Jacobi identity is `leibniz_fst` and `leibniz_snd`. -/
instance : LieRing (G2 R S) where
  add_lie x y z := Prod.ext
    (by simp only [lie_fst, add_fst, add_snd, add_lie, map_add, LinearMap.add_apply]; abel)
    (by
      simp only [lie_snd, add_fst, add_snd, coe_add', LinearMap.add_apply, map_add,
        smul_add]
      abel)
  lie_add x y z := Prod.ext
    (by simp only [lie_fst, add_fst, add_snd, lie_add, map_add]; abel)
    (by
      simp only [lie_snd, add_fst, add_snd, coe_add', LinearMap.add_apply, map_add,
        smul_add]
      abel)
  lie_self x := Prod.ext
    (by rw [lie_fst, lie_self, isotropyDer_self, add_zero]; rfl)
    (by rw [lie_snd, sub_self, crossStar_self, smul_zero, add_zero]; rfl)
  leibniz_lie x y z := Prod.ext (leibniz_fst x y z) (leibniz_snd x y z)

instance : LieAlgebra R (G2 R S) where
  lie_smul c x y := Prod.ext
    (by simp only [lie_fst, smul_fst, smul_snd, lie_smul, map_smul, smul_add])
    (by
      simp only [lie_snd, smul_fst, smul_snd, coe_smul', LinearMap.smul_apply, map_smul,
        LinearMap.map_smul_of_tower, smul_add, smul_sub]
      rw [smul_comm])

variable {ω : S}

variable (R) in
/-- The automorphism `(A, X) ↦ (A, ω X)`. -/
def shift (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω) : G2 R S →ₗ⁅R⁆ G2 R S where
  toFun x := (x.1, omegaMul R ω x.2)
  map_add' x y := Prod.ext rfl (map_add _ _ _)
  map_smul' c x := Prod.ext rfl (map_smul _ _ _)
  map_lie' {x y} := by
    have h1 : ∀ A : g2Isotropy R S, ∀ X, A.1 (omegaMul R ω X) = omegaMul R ω (A.1 X) :=
      fun A X => map_smul A.1 ω X
    refine Prod.ext ?_ ?_
    · change ⁅x, y⁆.1 = ⁅x.1, y.1⁆ + isotropyDer (omegaMul R ω x.2) (omegaMul R ω y.2)
      rw [lie_fst]
      congr 1
      refine Subtype.ext (LinearMap.ext fun Z => funext fun i => ?_)
      rw [coe_isotropyDer, coe_isotropyDer, sphereDer_apply, sphereDer_apply]
      simp only [herm_eq, omegaMul_apply, star_mul, hstar]
      have h : ω * ω * ω = 1 := by linear_combination (ω - 1) * hω
      linear_combination -(3 * (Z 0 * star (x.2 0) + Z 1 * star (x.2 1) + Z 2 * star (x.2 2)) *
        y.2 i - 3 * (Z 0 * star (y.2 0) + Z 1 * star (y.2 1) + Z 2 * star (y.2 2)) * x.2 i +
        (x.2 0 * star (y.2 0) + x.2 1 * star (y.2 1) + x.2 2 * star (y.2 2) -
          (y.2 0 * star (x.2 0) + y.2 1 * star (x.2 1) + y.2 2 * star (x.2 2))) * Z i) * h
    · change omegaMul R ω ⁅x, y⁆.2 = x.1.1 (omegaMul R ω y.2) - y.1.1 (omegaMul R ω x.2) +
        (2 : R) • crossStar R (omegaMul R ω x.2) (omegaMul R ω y.2)
      rw [lie_snd, h1, h1, (torsion_sphere (R := R) hω hstar).equivariant, map_add, map_sub,
        map_smul]

variable (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω)

theorem shift_apply (x : G2 R S) : shift R hω hstar x = (x.1, omegaMul R ω x.2) := rfl

theorem shift_cube (x : G2 R S) :
    shift R hω hstar (shift R hω hstar (shift R hω hstar x)) = x :=
  Prod.ext rfl (funext fun i => by
    change ω * (ω * (ω * x.2 i)) = x.2 i
    linear_combination (ω - 1) * x.2 i * hω)

/-- The fixed subalgebra is the isotropy algebra. -/
theorem mem_fixed_shift [Invertible (3 : R)] {x : G2 R S} :
    x ∈ fixed (shift R hω hstar) ↔ x.2 = 0 := by
  rw [mem_fixed]
  constructor
  · intro h
    refine funext fun i => (isUnit_of_invertible (3 : R)).smul_eq_zero.mp ?_
    have h1 : ω * x.2 i = x.2 i := congrFun (congrArg Prod.snd h) i
    rw [Algebra.smul_def, map_ofNat]
    linear_combination -(ω + 2) * h1 + x.2 i * hω
  · intro h
    refine Prod.ext rfl ?_
    change omegaMul R ω x.2 = x.2
    rw [h, map_zero]

/-- The complement `𝔪` is the tangent space `S³`. -/
theorem mem_compl_shift [Invertible (3 : R)] {x : G2 R S} :
    x ∈ compl (shift R hω hstar) ↔ x.1 = 0 := by
  rw [mem_compl]
  constructor
  · intro h
    have h1 : x.1 + x.1 + x.1 = 0 := congrArg Prod.fst h
    refine (isUnit_of_invertible (3 : R)).smul_eq_zero.mp ?_
    rw [← h1]; module
  · intro h
    refine Prod.ext ?_ (funext fun i => ?_)
    · change x.1 + x.1 + x.1 = 0
      rw [h, add_zero, add_zero]
    · change ω * (ω * x.2 i) + ω * x.2 i + x.2 i = 0
      linear_combination x.2 i * hω

/-- The tangent space `S³` as the complement `𝔪` in the Lie algebra of `G₂`. -/
def tangent [Invertible (3 : R)] : (Fin 3 → S) ≃ₗ[R] compl (shift R hω hstar) where
  toFun X := ⟨(0, X), (mem_compl_shift hω hstar).mpr rfl⟩
  map_add' _ _ := Subtype.ext (Prod.ext (add_zero _).symm rfl)
  map_smul' c _ := Subtype.ext (Prod.ext (smul_zero c).symm rfl)
  invFun x := x.1.2
  left_inv _ := rfl
  right_inv x := Subtype.ext (Prod.ext ((mem_compl_shift hω hstar).mp x.2).symm rfl)

theorem shiftCompl_tangent [Invertible (3 : R)] (X : Fin 3 → S) :
    shiftCompl (shift_cube hω hstar) (tangent (R := R) hω hstar X) =
      tangent hω hstar (omegaMul R ω X) := rfl

/-- **The bracket of `G₂` gives the bracket of the six-sphere**, with the factor `2`. -/
theorem bracket_tangent [Invertible (3 : R)] (X Y : Fin 3 → S) :
    bracket (shift_cube hω hstar) (tangent (R := R) hω hstar X) (tangent hω hstar Y) =
      tangent hω hstar ((2 : R) • crossStar R X Y) := by
  have h1 := (mem_fixed_shift hω hstar).mp (sub_proj_mem (shift_cube hω hstar)
    ⁅(tangent (R := R) hω hstar X : G2 R S), (tangent (R := R) hω hstar Y : G2 R S)⁆)
  have h2 : (0 : g2Isotropy R S).1 Y - (0 : g2Isotropy R S).1 X + (2 : R) • crossStar R X Y -
      (bracket (shift_cube hω hstar) (tangent (R := R) hω hstar X) (tangent hω hstar Y)).1.2 = 0 :=
    h1
  refine (tangent (R := R) hω hstar).symm.injective ?_
  rw [LinearEquiv.symm_apply_apply]
  refine (sub_eq_zero.mp h2).symm.trans ?_
  change (0 : Fin 3 → S) - 0 + _ = _
  rw [sub_zero, zero_add]

end G2

/-! ### The isotropy algebra is `𝔰𝔲(3)` -/

/-- **The isotropy algebra is `𝔰𝔲(3)`**: for a map that is skew for the Hermitian product, being a
derivation of the conjugate cross product is the same as having trace `0`. -/
theorem mem_g2Isotropy_iff_trace {A : Module.End S (Fin 3 → S)} :
    A ∈ g2Isotropy R S ↔ (∀ X Y, herm (A X) Y = -herm X (A Y)) ∧
      A (Pi.single 0 1) 0 + A (Pi.single 1 1) 1 + A (Pi.single 2 1) 2 = 0 := by
  rw [mem_g2Isotropy]
  refine and_congr_right fun hA => ?_
  have hcoe : ∀ X i, A X i = X 0 * A (Pi.single 0 1) i + X 1 * A (Pi.single 1 1) i +
      X 2 * A (Pi.single 2 1) i := fun X i => by
    have h : X = X 0 • (Pi.single 0 1 : Fin 3 → S) + X 1 • (Pi.single 1 1 : Fin 3 → S) +
        X 2 • (Pi.single 2 1 : Fin 3 → S) :=
      funext fun j => by fin_cases j <;> simp
    conv_lhs => rw [h]
    simp only [map_add, map_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  have hs : ∀ i j, star (A (Pi.single j 1) i) = -A (Pi.single i 1) j := fun i j => by
    have h := hA (Pi.single i 1) (Pi.single j 1)
    have h1 : ∀ (X : Fin 3 → S) k, herm X (Pi.single k 1) = X k := fun X k => by
      fin_cases k <;> simp [herm_eq]
    have h2 : ∀ (X : Fin 3 → S) k, herm (Pi.single k 1) X = star (X k) := fun X k => by
      fin_cases k <;> simp [herm_eq]
    rw [h1, h2] at h
    rw [h, neg_neg]
  have key : ∀ X Y i, A (crossStar R X Y) i - (crossStar R (A X) Y + crossStar R X (A Y)) i =
      (A (Pi.single 0 1) 0 + A (Pi.single 1 1) 1 + A (Pi.single 2 1) 2) * crossStar R X Y i :=
    fun X Y i => by
      rw [Pi.add_apply, crossStar_apply, crossStar_apply, crossStar_apply, hcoe (crossStar R X Y),
        hcoe X, hcoe X, hcoe Y, hcoe Y]
      simp only [crossStar_apply, star_add, star_sub, star_mul, hs]
      fin_cases i <;>
      simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add,
        Fin.reduceAdd] <;> ring
  constructor
  · intro h
    have h1 := key (Pi.single 1 1) (Pi.single 2 1) 0
    rw [← h, sub_self, crossStar_apply] at h1
    simpa using h1.symm
  · intro h X Y
    refine funext fun i => sub_eq_zero.mp ?_
    rw [key, h, zero_mul]

variable {ω : S}

theorem sphereTorus_mem (hstar : star ω = ω * ω) (k : Fin 3) :
    sphereTorus S ω k ∈ g2Isotropy R S := by
  have h4 : star (ω * ω) = ω := by rw [← hstar, star_star]
  refine mem_g2Isotropy_iff_trace.mpr ⟨fun X Y => ?_, ?_⟩
  · simp only [herm_eq, sphereTorus_apply, star_mul, star_sub, h4, hstar, apply_ite star, star_zero]
    fin_cases k <;> simp <;> ring
  · simp only [sphereTorus_apply]
    fin_cases k <;> simp

theorem sphereSwap_mem (k : Fin 3) : sphereSwap S k ∈ g2Isotropy R S := by
  refine mem_g2Isotropy_iff_trace.mpr ⟨fun X Y => ?_, ?_⟩
  · simp only [herm_eq, sphereSwap_apply, star_sub, apply_ite star, star_zero]
    fin_cases k <;> simp
  · simp only [sphereSwap_apply]
    fin_cases k <;> simp

/-- **Every structure on the six-sphere that `𝔰𝔲(3)` preserves is standard.** -/
theorem sphere_isotropy_unique [Invertible (2 : R)] [Invertible (3 : R)] [IsDomain R]
    {τ : S →ₗ[R] R} (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω)
    (hs : ∀ x, τ (star x) = τ x) (hspan : ∀ x : S, ∃ p q : R, x = p • 1 + q • (ω - ω * ω))
    (h1 : IsUnit (τ 1)) {g' : LinearMap.BilinForm R (Fin 3 → S)}
    {J' : (Fin 3 → S) →ₗ[R] (Fin 3 → S)} (hsymm : ∀ X Y, g' X Y = g' Y X) (hne : g' ≠ 0)
    (hg : ∀ A ∈ g2Isotropy R S, ∀ X Y, g' (A X) Y = -g' X (A Y))
    (hJA : ∀ A ∈ g2Isotropy R S, ∀ X, J' (A X) = A (J' X))
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y)) :
    (∃ c : R, g' = c • sphereForm τ) ∧
      (J' = twice (omegaMul R ω) ∨ J' = -twice (omegaMul R ω)) :=
  sphere_unique hω hstar hs hspan h1 hsymm hne (fun k => hg _ (sphereTorus_mem hstar k))
    (fun k => hg _ (sphereSwap_mem k)) (fun k => hJA _ (sphereTorus_mem hstar k))
    (fun k => hJA _ (sphereSwap_mem k)) hJ hskew

end G2

end MathlibExt.ThreeSymmetric
