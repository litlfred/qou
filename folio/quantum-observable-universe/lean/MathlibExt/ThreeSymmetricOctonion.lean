import MathlibExt.ThreeSymmetricG2

/-!
# `G₂` is the derivation algebra of the octonions

The octonions over a commutative ring `S` with an involution are `S × S³` with the product
`(a, X) (b, Y) = (a b - ⟨X, Y⟩, a Y + b* X + (X × Y)*)` (`octMul`). The norm `a a* + ⟨X, X⟩` is
multiplicative (`octNorm_mul`). For `S = ℂ` this is the real division algebra of dimension `8`.

The Lie algebra `G2` of `MathlibExt.ThreeSymmetricG2` acts on them by derivations (`G2.actHom`), and
every derivation arises once (`G2.equivOctDer`). The proof that every derivation `D` arises has
three steps. The value of `D` at `ω - ω²` lies in `S³`, because `(ω - ω²)² = -3` and `D` kills the
scalars. Subtracting the action of a multiple of this value gives a derivation that kills `S`. Such
a derivation is `S`-linear on `S³` and preserves both parts of the product, so it is in `𝔰𝔲(3)`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4 (the sphere `S⁶`).
* J. C. Baez, *The octonions*, Bull. Amer. Math. Soc. 39 (2002), §4.1 (`G₂`).
-/

namespace MathlibExt.ThreeSymmetric

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section Octonion

variable (R : Type*) {S : Type*} [CommRing R] [CommRing S] [Algebra R S] [StarRing S] [Star R]
  [TrivialStar R] [StarModule R S]

/-- The octonion product on `S × S³`:
`(a, X) (b, Y) = (a b - ⟨X, Y⟩, a Y + b* X + (X × Y)*)`. -/
def octMul : (S × (Fin 3 → S)) →ₗ[R] (S × (Fin 3 → S)) →ₗ[R] (S × (Fin 3 → S)) :=
  LinearMap.mk₂ R
    (fun u v => (u.1 * v.1 - herm u.2 v.2, u.1 • v.2 + star v.1 • u.2 + crossStar R u.2 v.2))
    (fun u u' v => Prod.ext
      (by simp only [Prod.fst_add, Prod.snd_add, herm_eq, Pi.add_apply]; ring)
      (by simp only [Prod.fst_add, Prod.snd_add, map_add, LinearMap.add_apply]; module))
    (fun c u v => Prod.ext
      (by
        simp only [Prod.smul_fst, Prod.smul_snd, herm_eq, Pi.smul_apply]
        simp only [Algebra.smul_def]; ring)
      (by
        simp only [Prod.smul_fst, Prod.smul_snd, map_smul, LinearMap.smul_apply, smul_add,
          smul_assoc, smul_comm (star v.1) c]))
    (fun u v v' => Prod.ext
      (by simp only [Prod.fst_add, Prod.snd_add, herm_eq, Pi.add_apply, star_add]; ring)
      (by simp only [Prod.fst_add, Prod.snd_add, map_add, star_add]; module))
    (fun c u v => Prod.ext
      (by
        simp only [Prod.smul_fst, Prod.smul_snd, herm_eq, Pi.smul_apply, star_smul, star_trivial]
        simp only [Algebra.smul_def]; ring)
      (by
        simp only [Prod.smul_fst, Prod.smul_snd, map_smul, smul_add, star_smul, star_trivial,
          smul_assoc, smul_comm u.1 c]))

theorem octMul_apply (u v : S × (Fin 3 → S)) : octMul R u v =
    (u.1 * v.1 - herm u.2 v.2, u.1 • v.2 + star v.1 • u.2 + crossStar R u.2 v.2) := rfl

/-- The octonion norm `a a* + ⟨X, X⟩`. -/
def octNorm (u : S × (Fin 3 → S)) : S := u.1 * star u.1 + herm u.2 u.2

/-- **The norm is multiplicative**: the product is a composition algebra of rank `4` over `S`. -/
theorem octNorm_mul (u v : S × (Fin 3 → S)) :
    octNorm (octMul R u v) = octNorm u * octNorm v := by
  simp only [octNorm, octMul_apply, herm_eq, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    crossStar_apply, Fin.isValue, zero_add, Fin.reduceAdd, star_add, star_sub, star_mul, star_star]
  ring

variable (S) in
/-- The derivations of the octonions. -/
def octDer : LieSubalgebra R (Module.End R (S × (Fin 3 → S))) where
  carrier := {D | ∀ u v, D (octMul R u v) = octMul R (D u) v + octMul R u (D v)}
  add_mem' {D E} hD hE u v := by
    simp only [LinearMap.add_apply, hD u v, hE u v, map_add]; abel
  zero_mem' u v := by simp
  smul_mem' c D hD u v := by
    simp only [LinearMap.smul_apply, hD u v, map_smul, smul_add]
  lie_mem' {D E} hD hE u v := by
    simp only [Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply, hD _ _, hE _ _, map_add,
      map_sub]
    abel

variable {R}

theorem mem_octDer {D : Module.End R (S × (Fin 3 → S))} :
    D ∈ octDer R S ↔ ∀ u v, D (octMul R u v) = octMul R (D u) v + octMul R u (D v) := Iff.rfl

namespace G2

/-- The action of `(A, X)` on the octonions:
`(b, Y) ↦ (⟨Y, X⟩ - ⟨X, Y⟩, A Y + (b* - b) X - (X × Y)*)`. -/
def act (x : G2 R S) : Module.End R (S × (Fin 3 → S)) where
  toFun u := (herm u.2 x.2 - herm x.2 u.2, x.1.1 u.2 + (star u.1 - u.1) • x.2 - crossStar R x.2 u.2)
  map_add' u v := Prod.ext
    (by simp only [Prod.snd_add, Prod.fst_add, herm_eq, Pi.add_apply, star_add]; ring)
    (by simp only [Prod.snd_add, Prod.fst_add, map_add, star_add]; module)
  map_smul' c u := Prod.ext
    (by
      simp only [Prod.smul_snd, Prod.smul_fst, herm_eq, Pi.smul_apply, star_smul, star_trivial,
        RingHom.id_apply]
      simp only [Algebra.smul_def]; ring)
    (by
      simp only [Prod.smul_snd, Prod.smul_fst, LinearMap.map_smul_of_tower, map_smul, star_smul,
        star_trivial, ← smul_sub, smul_assoc, RingHom.id_apply]
      rw [smul_sub, smul_add])

theorem act_apply (x : G2 R S) (u : S × (Fin 3 → S)) : act x u =
    (herm u.2 x.2 - herm x.2 u.2,
      x.1.1 u.2 + (star u.1 - u.1) • x.2 - crossStar R x.2 u.2) := rfl

/-- `act_apply` for a pair, with the two members as separate arguments. -/
theorem act_mk (A : g2Isotropy R S) (X : Fin 3 → S) (u : S × (Fin 3 → S)) :
    act ((A, X) : G2 R S) u =
      (herm u.2 X - herm X u.2, A.1 u.2 + (star u.1 - u.1) • X - crossStar R X u.2) := rfl

theorem act_tangent_mem (X : Fin 3 → S) : act (R := R) ((0, X) : G2 R S) ∈ octDer R S := by
  intro u v
  have h : ∀ Y, (0 : g2Isotropy R S).1 Y = 0 := fun _ => rfl
  refine Prod.ext ?_ (funext fun i => ?_)
  · simp only [act_mk, octMul_apply, h, Prod.fst_add, herm_eq, zero_add, Pi.add_apply,
      Pi.sub_apply, Pi.smul_apply, smul_eq_mul, crossStar_apply, Fin.isValue, Fin.reduceAdd,
      star_add, star_sub, star_mul, star_star]
    ring
  · simp only [act_mk, octMul_apply, h, Prod.snd_add, herm_eq, zero_add, Pi.add_apply,
      Pi.sub_apply, Pi.smul_apply, smul_eq_mul, crossStar_apply, Fin.isValue, Fin.reduceAdd,
      star_add, star_sub, star_mul, star_star]
    fin_cases i <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add, Fin.reduceAdd] <;>
    ring

theorem act_isotropy_mem (A : g2Isotropy R S) : act ((A, 0) : G2 R S) ∈ octDer R S := by
  intro u v
  have h1 := (mem_g2Isotropy (R := R)).mp A.2
  have h2 : ∀ u, act ((A, 0) : G2 R S) u = (0, A.1 u.2) := fun u => by
    rw [act_mk]
    simp [herm_eq]
  rw [h2, h2, h2]
  refine Prod.ext ?_ ?_
  · simp only [octMul_apply, Prod.fst_add, zero_mul, star_zero, mul_zero, h1.1]
    ring
  · simp only [octMul_apply, Prod.snd_add, map_add, map_smul, h1.2, zero_smul, star_zero]
    abel

theorem act_mem (x : G2 R S) : act x ∈ octDer R S := by
  have h : act x = act ((x.1, 0) : G2 R S) + act (R := R) ((0, x.2) : G2 R S) := by
    refine LinearMap.ext fun u => ?_
    have h : (0 : g2Isotropy R S).1 u.2 = 0 := rfl
    rw [LinearMap.add_apply, act_apply, act_mk, act_mk, h]
    refine Prod.ext ?_ ?_
    · simp [herm_eq]
    · simp [add_sub_assoc]
  rw [h]
  exact add_mem (act_isotropy_mem _) (act_tangent_mem _)

theorem lie_act (x y : G2 R S) : act ⁅x, y⁆ = ⁅act x, act y⁆ := by
  have hx := ((mem_g2Isotropy (R := R)).mp x.1.2).1
  have hy := ((mem_g2Isotropy (R := R)).mp y.1.2).1
  have hx' := ((mem_g2Isotropy (R := R)).mp x.1.2).2
  have hy' := ((mem_g2Isotropy (R := R)).mp y.1.2).2
  refine LinearMap.ext fun u => Prod.ext ?_ ?_
  · have e1 := hx y.2 u.2
    have e2 := hx u.2 y.2
    have e3 := hy x.2 u.2
    have e4 := hy u.2 x.2
    simp only [Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply, act_apply, lie_snd,
      Prod.fst_sub]
    simp only [herm_eq, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, crossStar_apply,
      star_add, star_sub, star_smul, star_trivial, star_mul, star_star, Fin.isValue, zero_add,
      Fin.reduceAdd] at e1 e2 e3 e4 ⊢
    simp only [Algebra.smul_def, map_ofNat]
    linear_combination -e1 + e2 + e3 - e4
  · have h1 : ∀ A : g2Isotropy R S, ∀ (c : S) X, A.1 (c • X) = c • A.1 X :=
      fun A c X => map_smul A.1 c X
    simp only [Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply, act_apply, lie_snd,
      lie_fst, Prod.snd_sub, coe_add', LieSubalgebra.coe_bracket, LinearMap.add_apply,
      coe_isotropyDer, map_add, map_sub, h1, hx', hy']
    refine funext fun i => ?_
    simp only [herm_eq, sphereDer_apply, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
      crossStar_apply]
    simp only [Algebra.smul_def, map_ofNat]
    fin_cases i <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add, Fin.reduceAdd,
      star_add, star_sub, star_mul, star_star, star_ofNat] <;> ring

variable (R S) in
/-- The action as a homomorphism of Lie algebras. -/
def actHom : G2 R S →ₗ⁅R⁆ octDer R S where
  toFun x := ⟨act x, act_mem x⟩
  map_add' x y := Subtype.ext <| LinearMap.ext fun u => Prod.ext
    (by
      change herm u.2 (x.2 + y.2) - herm (x.2 + y.2) u.2 =
        herm u.2 x.2 - herm x.2 u.2 + (herm u.2 y.2 - herm y.2 u.2)
      simp only [herm_eq, Pi.add_apply, star_add]; ring)
    (by
      change x.1.1 u.2 + y.1.1 u.2 + (star u.1 - u.1) • (x.2 + y.2) - crossStar R (x.2 + y.2) u.2 =
        x.1.1 u.2 + (star u.1 - u.1) • x.2 - crossStar R x.2 u.2 +
          (y.1.1 u.2 + (star u.1 - u.1) • y.2 - crossStar R y.2 u.2)
      rw [map_add, LinearMap.add_apply]; module)
  map_smul' c x := Subtype.ext <| LinearMap.ext fun u => Prod.ext
    (by
      change herm u.2 (c • x.2) - herm (c • x.2) u.2 = c • (herm u.2 x.2 - herm x.2 u.2)
      simp only [herm_eq, Pi.smul_apply, star_smul, star_trivial]
      simp only [Algebra.smul_def]; ring)
    (by
      change c • x.1.1 u.2 + (star u.1 - u.1) • (c • x.2) - crossStar R (c • x.2) u.2 =
        c • (x.1.1 u.2 + (star u.1 - u.1) • x.2 - crossStar R x.2 u.2)
      rw [map_smul, LinearMap.smul_apply, smul_sub, smul_add, smul_comm c])
  map_lie' {x y} := Subtype.ext (lie_act x y)

theorem actHom_apply (x : G2 R S) (u : S × (Fin 3 → S)) : (actHom R S x).1 u = act x u := rfl

variable {ω : S}

omit [StarRing S] [Star R] [TrivialStar R] [StarModule R S] in
theorem unit_theta [Invertible (3 : R)] (hω : ω * ω + ω + 1 = 0) : IsUnit (ω - ω * ω) :=
  isUnit_iff_exists_inv.mpr ⟨-algebraMap R S ⅟3 * (ω - ω * ω), by
    have h : algebraMap R S ⅟3 * 3 = 1 := by
      rw [← map_ofNat (algebraMap R S) 3, ← map_mul, invOf_mul_self, map_one]
    linear_combination -algebraMap R S ⅟3 * theta_sq hω + h⟩

theorem actHom_injective [Invertible (3 : R)] (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω) :
    Function.Injective (actHom R S) := by
  refine (injective_iff_map_eq_zero (actHom R S : G2 R S →ₗ[R] octDer R S)).mpr fun x hx => ?_
  replace hx : actHom R S x = 0 := hx
  have h : ∀ u, act x u = 0 := fun u => by rw [← actHom_apply, hx]; rfl
  have h1 : x.2 = 0 := by
    have h2 := congrArg Prod.snd (h (ω, 0))
    rw [act_apply] at h2
    simp only [map_zero, zero_add, hstar] at h2
    refine (unit_theta (R := R) hω).smul_eq_zero.mp ?_
    have h3 : (ω * ω - ω) • x.2 = 0 := (sub_zero _).symm.trans h2
    rw [← neg_sub, neg_smul, h3, neg_zero]
  refine ext (fun X => ?_) h1
  have h2 := congrArg Prod.snd (h (0, X))
  rw [act_apply, h1] at h2
  have h3 : x.1.1 X = 0 := by simpa using h2
  exact h3

/-- **The Lie algebra `G2` is the algebra of derivations of the octonions**, if `S` is spanned over
`R` by `1` and `ω - ω²`. -/
theorem actHom_surjective [Invertible (2 : R)] [Invertible (3 : R)] (hω : ω * ω + ω + 1 = 0)
    (hstar : star ω = ω * ω) (hspan : ∀ x : S, ∃ p q : R, x = p • 1 + q • (ω - ω * ω)) :
    Function.Surjective (actHom R S) := by
  intro D
  have hθ := unit_theta (R := R) hω
  have hsθ : star (ω - ω * ω) = -(ω - ω * ω) := by
    have h4 : star (ω * ω) = ω := by rw [← hstar, star_star]
    rw [star_sub, h4, hstar]; ring
  have h2 : ∀ r : S, 2 * r = 0 → r = 0 := fun r hr => by
    refine (isUnit_of_invertible (2 : R)).smul_eq_zero.mp ?_
    rw [Algebra.smul_def, map_ofNat, hr]
  -- a derivation kills `1`
  have hone : ∀ D ∈ octDer R S, D (1, 0) = 0 := fun D hD => by
    have h := mem_octDer.mp hD (1, 0) (1, 0)
    have h5 : ∀ u : S × (Fin 3 → S), octMul R (1, 0) u = u := fun u => by
      rw [octMul_apply]; simp [herm_eq]
    have h6 : ∀ u : S × (Fin 3 → S), octMul R u (1, 0) = u := fun u => by
      rw [octMul_apply]; simp [herm_eq]
    rw [h5, h5, h6] at h
    exact left_eq_add.mp h
  have hsplit : ∀ D ∈ octDer R S, ∀ b : S, ∃ q : R,
      D (b, 0) = q • D (ω - ω * ω, 0) := fun D hD b => by
    obtain ⟨p, q, hb⟩ := hspan b
    refine ⟨q, ?_⟩
    have h : ((b, 0) : S × (Fin 3 → S)) = p • (1, 0) + q • (ω - ω * ω, 0) :=
      Prod.ext hb (by simp)
    rw [h, map_add, map_smul, map_smul, hone D hD, smul_zero, zero_add]
  -- the value at `ω - ω²` has no component in `S`
  have h5 : (D.1 (ω - ω * ω, 0)).1 = 0 := by
    have h := mem_octDer.mp D.2 (ω - ω * ω, 0) (ω - ω * ω, 0)
    have h6 : octMul R (ω - ω * ω, 0) (ω - ω * ω, (0 : Fin 3 → S)) = (-3 : R) • (1, 0) := by
      rw [octMul_apply]
      refine Prod.ext ?_ (by simp)
      simp only [herm_eq, theta_sq hω, Algebra.smul_def]
      simp [map_ofNat]
    rw [h6, map_smul, hone D.1 D.2, smul_zero] at h
    have h7 := congrArg Prod.fst h
    simp only [octMul_apply, Prod.fst_add, herm_eq, Pi.zero_apply, star_zero, mul_zero, zero_mul,
      add_zero, sub_zero, Prod.fst_zero] at h7
    refine hθ.mul_right_eq_zero.mp (h2 _ ?_)
    linear_combination -h7
  obtain ⟨t, ht⟩ := hθ.exists_left_inv
  let X : Fin 3 → S := (-algebraMap R S ⅟2 * t) • (D.1 (ω - ω * ω, 0)).2
  -- subtract the action of `X`; what remains kills `S`
  let E : Module.End R (S × (Fin 3 → S)) := D.1 - act ((0, X) : G2 R S)
  have hE : E ∈ octDer R S := sub_mem D.2 (act_mem _)
  have hE1 : E (ω - ω * ω, 0) = 0 := by
    change D.1 _ - act _ _ = 0
    rw [act_mk, sub_eq_zero]
    refine Prod.ext (h5.trans (by simp [herm_eq])) ?_
    have h6 : (algebraMap R S ⅟2) * 2 = 1 := by
      rw [← map_ofNat (algebraMap R S) 2, ← map_mul, invOf_mul_self, map_one]
    simp only [map_zero, zero_add, hsθ, X, smul_smul]
    rw [show (-(ω - ω * ω) - (ω - ω * ω)) * (-algebraMap R S ⅟2 * t) = 1 by
      linear_combination (algebraMap R S ⅟2 * 2) * ht + h6, one_smul]
    exact (sub_zero _).symm
  have hE2 : ∀ b, E (b, 0) = 0 := fun b => by
    obtain ⟨q, h⟩ := hsplit E hE b
    rw [h, hE1, smul_zero]
  have hl : ∀ (b : S) (Y : Fin 3 → S), octMul R (b, 0) (0, Y) = (0, b • Y) := fun b Y => by
    rw [octMul_apply]; simp [herm_eq]
  have hlin : ∀ (b : S) Y, E (0, b • Y) = octMul R (b, 0) (E (0, Y)) := fun b Y => by
    have h := mem_octDer.mp hE (b, 0) (0, Y)
    rwa [hl, hE2, map_zero, LinearMap.zero_apply, zero_add] at h
  have hr : ∀ (b : S) Y, E (0, star b • Y) = octMul R (E (0, Y)) (b, 0) := fun b Y => by
    have h := mem_octDer.mp hE (0, Y) (b, 0)
    have h6 : octMul R (0, Y) (b, 0) = (0, star b • Y) := by rw [octMul_apply]; simp [herm_eq]
    rwa [h6, hE2, map_zero, add_zero] at h
  -- the remaining map has no component in `S`
  have hE3 : ∀ Y, (E (0, Y)).1 = 0 := fun Y => by
    have h := hr (ω - ω * ω) Y
    have h7 := congrArg Prod.fst h
    rw [hsθ, neg_smul, show ((0, -((ω - ω * ω) • Y)) : S × (Fin 3 → S)) =
      -(0, (ω - ω * ω) • Y) from Prod.ext neg_zero.symm rfl, map_neg, hlin] at h
    have h7 := congrArg Prod.fst h
    simp only [octMul_apply, Prod.fst_neg, herm_eq, Pi.zero_apply, star_zero, mul_zero, zero_mul,
      add_zero, sub_zero] at h7
    refine hθ.mul_right_eq_zero.mp (h2 _ ?_)
    linear_combination -h7
  let A : Module.End S (Fin 3 → S) :=
    { toFun := fun Y => (E (0, Y)).2
      map_add' := fun Y Z => by
        rw [show ((0, Y + Z) : S × (Fin 3 → S)) = (0, Y) + (0, Z) from
          Prod.ext (add_zero _).symm rfl, map_add]; rfl
      map_smul' := fun b Y => by
        rw [hlin, octMul_apply]; simp }
  have hEA : ∀ u, E u = (0, A u.2) := fun u => by
    rw [show u = (u.1, 0) + (0, u.2) from Prod.ext (add_zero _).symm (zero_add _).symm, map_add,
      hE2, zero_add]
    refine Prod.ext (hE3 _) ?_
    simp [A]
  have hA : A ∈ g2Isotropy R S := by
    have h : ∀ X Y, (0, A (crossStar R X Y)) = (-herm (A X) Y - herm X (A Y),
        crossStar R (A X) Y + crossStar R X (A Y)) := fun X Y => by
      have h := mem_octDer.mp hE (0, X) (0, Y)
      rw [hEA, hEA, hEA] at h
      simp only [octMul_apply, star_zero, zero_smul, zero_add] at h
      rw [h]
      exact Prod.ext (by simp only [Prod.fst_add]; ring) rfl
    refine mem_g2Isotropy.mpr ⟨fun X Y => ?_, fun X Y => congrArg Prod.snd (h X Y)⟩
    have h1 := congrArg Prod.fst (h X Y)
    linear_combination h1
  refine ⟨((⟨A, hA⟩, X) : G2 R S), Subtype.ext (LinearMap.ext fun u => ?_)⟩
  have h : D.1 u = E u + act ((0, X) : G2 R S) u := (sub_add_cancel _ _).symm
  rw [h, hEA]
  change act ((⟨A, hA⟩, X) : G2 R S) u = _
  rw [act_mk, act_mk]
  refine Prod.ext (zero_add _).symm ?_
  change A u.2 + _ - _ = A u.2 + ((0 : Fin 3 → S) + _ - _)
  rw [zero_add, add_sub_assoc]

/-- **`G₂` is the derivation algebra of the octonions.** -/
noncomputable def equivOctDer [Invertible (2 : R)] [Invertible (3 : R)] (hω : ω * ω + ω + 1 = 0)
    (hstar : star ω = ω * ω) (hspan : ∀ x : S, ∃ p q : R, x = p • 1 + q • (ω - ω * ω)) :
    G2 R S ≃ₗ⁅R⁆ octDer R S :=
  LieEquiv.ofBijective (actHom R S)
    ⟨actHom_injective hω hstar, actHom_surjective hω hstar hspan⟩

end G2

end Octonion

end MathlibExt.ThreeSymmetric
