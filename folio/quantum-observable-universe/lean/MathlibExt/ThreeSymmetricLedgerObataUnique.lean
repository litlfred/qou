import MathlibExt.ThreeSymmetricSchur

/-!
# Uniqueness of the invariant nearly Kähler structure of `S³ × S³`

The space `S³ × S³` is `SU(2)³/SU(2)`, with the diagonal as isotropy group. This file proves that
its nearly Kähler structure is unique up to a scale and a sign among the structures that `SU(2)³`
preserves. Structures that only `SU(2) × SU(2)` preserves are not treated here.

* `PairParts`: the tangent space is the sum of two copies `u` and `v` of the Lie algebra `𝔤`, with
  `v = (2s + 1) u` (`pairParts`).
* `pair_coefficients`: by Schur's lemma an invariant structure has seven coefficients. The nearly
  Kähler identity gives two equations between them (`PairValues.equations`). With `J'² = -3` and the
  skew symmetry of `J'` they have only the standard solutions.
* `ledgerObata_unique`: the result for every Lie algebra `𝔤` that satisfies Schur's lemma.
* `So3.nearlyKahler_unique`: the result for `𝔤 = 𝔰𝔲(2)`, with Schur's lemma proved
  (`So3.form_eq`, `So3.map_eq`).

The proof does not assume that the structure is strict.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §2 (the space `S³ × S³`).
-/

namespace MathlibExt.ThreeSymmetric

section Pair

variable {R M 𝔤 : Type*} [CommRing R] [AddCommGroup M] [Module R M] [LieRing 𝔤] [LieAlgebra R 𝔤]

/-- Two copies `u` and `v` of `𝔤` that span `𝔪`, with `v = (2s + 1) u`, and with the bracket of
the space `(𝔤 ⊕ 𝔤 ⊕ 𝔤)/𝔤`. -/
structure PairParts (s : M →ₗ[R] M) (b : M →ₗ[R] M →ₗ[R] M) (u v : 𝔤 →ₗ[R] M) : Prop where
  span : ∀ X, ∃ x y, X = u x + v y
  indep : ∀ x y, u x + v y = 0 → x = 0 ∧ y = 0
  uu : ∀ x y, b (u x) (u y) = u ⁅x, y⁆
  uv : ∀ x y, b (u x) (v y) = -v ⁅x, y⁆
  vv : ∀ x y, b (v x) (v y) = -((3 : R) • u ⁅x, y⁆)
  twice_u : ∀ x, twice s (u x) = v x

/-- The values of an invariant structure on the two copies. -/
structure PairValues (q : LinearMap.BilinForm R 𝔤) (u v : 𝔤 →ₗ[R] M)
    (g' : LinearMap.BilinForm R M) (J' : M →ₗ[R] M) (P Q T a b' c d : R) : Prop where
  uu : ∀ x y, g' (u x) (u y) = P * q x y
  uv : ∀ x y, g' (u x) (v y) = Q * q x y
  vu : ∀ x y, g' (v x) (u y) = Q * q x y
  vv : ∀ x y, g' (v x) (v y) = T * q x y
  Ju : ∀ x, J' (u x) = a • u x + c • v x
  Jv : ∀ x, J' (v x) = b' • u x + d • v x

variable {s J' : M →ₗ[R] M} {b Λ' : M →ₗ[R] M →ₗ[R] M} {g' : LinearMap.BilinForm R M}
  {u v : 𝔤 →ₗ[R] M} {q : LinearMap.BilinForm R 𝔤} {P Q T a b' c d : R}

/-- The nearly Kähler identity, paired with a vector `Z`. -/
theorem nearlyKahler_form (hsymm : ∀ X Y, g' X Y = g' Y X)
    (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y)) (hself : ∀ X, b X X = 0)
    (hΛ' : IsLeviCivita g' b Λ') (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X)) (X Z : M) :
    g' (b X (J' X)) Z + g' (b Z X) (J' X) + g' (b Z (J' X)) X + 2 * g' (b (J' Z) X) X = 0 := by
  have h1 := hΛ'.koszul hsymm X (J' X) Z
  have h2 := hΛ'.koszul hsymm X X (J' Z)
  rw [hnk, hskew] at h1
  rw [hself, map_zero, LinearMap.zero_apply] at h2
  linear_combination -h1 - h2

/-- The two equations for the coefficients. -/
theorem PairValues.equations (h : PairParts s b u v) (hP : PairValues q u v g' J' P Q T a b' c d)
    (hT : Torsion s b) (hq : ∀ x y z : 𝔤, q ⁅x, y⁆ z = -q y ⁅x, z⁆) (hqs : ∀ x y, q x y = q y x)
    (hsymm : ∀ X Y, g' X Y = g' Y X) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' b Λ') (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X)) (x y z : 𝔤) :
    (P * b' + 9 * P * c + 7 * Q * a + Q * d - 2 * T * c) * q ⁅x, y⁆ z = 0 ∧
      (3 * P * a + 9 * P * d + 5 * Q * b' + 3 * Q * c - 4 * T * d) * q ⁅x, y⁆ z = 0 := by
  have hvu : ∀ x y, b (v x) (u y) = -v ⁅x, y⁆ := fun x y => by
    rw [hT.swap, h.uv, ← lie_skew x y, map_neg, neg_neg]
  -- the values of `q` on the permutations of `x, y, z`
  have r1 : q ⁅y, x⁆ z = -q ⁅x, y⁆ z := by rw [← lie_skew, map_neg, LinearMap.neg_apply]
  have r2 : ∀ x z, q ⁅z, x⁆ x = 0 := fun x z => by
    have := hq x z x
    rw [lie_self, map_zero, neg_zero, ← lie_skew, map_neg, LinearMap.neg_apply, neg_eq_zero] at this
    exact this
  have r3 : ∀ x y z, q ⁅z, x⁆ y = q ⁅x, y⁆ z := fun x y z => by
    rw [← lie_skew, map_neg, LinearMap.neg_apply, hq, neg_neg, hqs]
  have r4 : q ⁅z, y⁆ x = -q ⁅x, y⁆ z := by rw [r3 y x z, r1]
  constructor
  · have h1 := nearlyKahler_form hsymm hskew hT.self hΛ' hnk (u x + v y) (u z)
    simp only [map_add, LinearMap.add_apply, hP.Ju, hP.Jv, map_smul, LinearMap.smul_apply,
      smul_eq_mul, h.uu, h.uv, h.vv, hvu, map_neg, LinearMap.neg_apply, hP.uu, hP.uv, hP.vu, hP.vv,
      lie_self, map_zero, LinearMap.zero_apply, r1, r2, r3 x y z, r4] at h1
    linear_combination h1
  · have h1 := nearlyKahler_form hsymm hskew hT.self hΛ' hnk (u x + v y) (v z)
    simp only [map_add, LinearMap.add_apply, hP.Ju, hP.Jv, map_smul, LinearMap.smul_apply,
      smul_eq_mul, h.uu, h.uv, h.vv, hvu, map_neg, LinearMap.neg_apply, hP.uu, hP.uv, hP.vu, hP.vv,
      lie_self, map_zero, LinearMap.zero_apply, r1, r2, r3 x y z, r4] at h1
    linear_combination h1

/-- The solution of the equations for the coefficients. -/
theorem pair_coefficients [IsDomain R] (h2 : (2 : R) ≠ 0) (h3 : (3 : R) ≠ 0)
    (hne : ¬(P = 0 ∧ Q = 0 ∧ T = 0))
    (e1 : P * b' + 9 * P * c + 7 * Q * a + Q * d - 2 * T * c = 0)
    (e2 : 3 * P * a + 9 * P * d + 5 * Q * b' + 3 * Q * c - 4 * T * d = 0)
    (j1 : a * a + b' * c = -3) (j2 : (a + d) * c = 0) (j3 : (a + d) * b' = 0)
    (j4 : b' * c + d * d = -3) (k1 : a * P + c * Q = 0) (k2 : b' * Q + d * T = 0)
    (k3 : a * Q + c * T + (b' * P + d * Q) = 0) :
    a = 0 ∧ d = 0 ∧ b' = -(3 * c) ∧ c * c = 1 ∧ Q = 0 ∧ T = 3 * P := by
  have h9 : (9 : R) ≠ 0 := by
    rw [show (9 : R) = 3 * 3 by norm_num]; exact mul_ne_zero h3 h3
  have c3 : ∀ t : R, 3 * t = 0 → t = 0 := fun t ht => (mul_eq_zero.mp ht).resolve_left h3
  have c9 : ∀ t : R, 9 * t = 0 → t = 0 := fun t ht => (mul_eq_zero.mp ht).resolve_left h9
  -- the trace of `J'` is zero
  have hd : d = -a := by
    by_contra hda
    have h0 : a + d ≠ 0 := fun h0 => hda (by linear_combination h0)
    have hc := (mul_eq_zero.mp j2).resolve_left h0
    have hb := (mul_eq_zero.mp j3).resolve_left h0
    rw [hc, mul_zero, add_zero] at j1
    rw [hc, mul_zero, zero_add] at j4
    have ha : a ≠ 0 := fun ha => h3 (by rw [ha, zero_mul] at j1; linear_combination j1)
    have hda' : d = a := by
      have h4 : (a + d) * (d - a) = 0 := by linear_combination j4 - j1
      exact sub_eq_zero.mp ((mul_eq_zero.mp h4).resolve_left h0)
    rw [hc, zero_mul, add_zero] at k1
    rw [hb, hda', zero_mul, zero_add] at k2
    have hP := (mul_eq_zero.mp k1).resolve_left ha
    have hT := (mul_eq_zero.mp k2).resolve_left ha
    rw [hc, hb, hda', hP] at k3
    have hQ : 2 * a * Q = 0 := by linear_combination k3
    exact hne ⟨hP, (mul_eq_zero.mp hQ).resolve_left (mul_ne_zero h2 ha), hT⟩
  subst hd
  have hA : P * b' + 3 * (P * c) + 2 * (Q * a) = 0 := by
    refine c3 _ ?_
    linear_combination e1 + 2 * k3
  have hB : Q * (b' + c) = 0 := by
    refine c9 _ ?_
    linear_combination e2 + 6 * k1 + 4 * k2
  have hC : P * (b' * c + 3 * (c * c) - 2 * (a * a)) = 0 := by
    linear_combination c * hA - 2 * a * k1
  have hP : P ≠ 0 := fun hP => by
    rw [hP] at hA k1
    have hcQ : c * Q = 0 := by linear_combination k1
    have haQ : 2 * (a * Q) = 0 := by linear_combination hA
    have haQ' := (mul_eq_zero.mp haQ).resolve_left h2
    have hQ : Q = 0 := by
      refine c3 _ ?_
      linear_combination -(a * haQ') - b' * hcQ + Q * j1
    rw [hQ] at k2 k3
    have hT : T = 0 := by
      refine c3 _ ?_
      linear_combination a * k2 - b' * k3 + T * j1 + b' * b' * hP
    exact hne ⟨hP, hQ, hT⟩
  have hC' := (mul_eq_zero.mp hC).resolve_left hP
  have hQ : Q = 0 := by
    refine (mul_eq_zero.mp hB).resolve_right fun hb => ?_
    refine mul_ne_zero h2 h3 ?_
    linear_combination 2 * j1 + hC' - 3 * c * hb
  have ha : a = 0 := by
    rw [hQ, mul_zero, add_zero] at k1
    exact (mul_eq_zero.mp k1).resolve_right hP
  subst ha
  have hc : c ≠ 0 := fun hc => h3 (by rw [hc] at j1; linear_combination j1)
  have hb : b' = -(3 * c) := by
    have h4 : c * (b' + 3 * c) = 0 := by linear_combination hC'
    linear_combination (mul_eq_zero.mp h4).resolve_left hc
  refine ⟨rfl, neg_zero, hb, ?_, hQ, ?_⟩
  · have h4 : 3 * (c * c - 1) = 0 := by linear_combination -j1 + c * hb
    exact sub_eq_zero.mp ((mul_eq_zero.mp h4).resolve_left h3)
  · have h4 : c * (T - 3 * P) = 0 := by linear_combination k3 - P * hb
    exact sub_eq_zero.mp ((mul_eq_zero.mp h4).resolve_left hc)

/-- **Uniqueness for two copies of `𝔤`.** -/
theorem PairValues.unique [IsDomain R] (h2 : (2 : R) ≠ 0) (h3 : (3 : R) ≠ 0)
    (h : PairParts s b u v) (hP : PairValues q u v g' J' P Q T a b' c d) (hT : Torsion s b)
    (hq : ∀ x y z : 𝔤, q ⁅x, y⁆ z = -q y ⁅x, z⁆) (hqs : ∀ x y, q x y = q y x)
    (hne : ∃ x y z : 𝔤, q ⁅x, y⁆ z ≠ 0) (hsymm : ∀ X Y, g' X Y = g' Y X) (hg0 : g' ≠ 0)
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' b Λ') (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X)) :
    (∀ x y x' y', g' (u x + v y) (u x' + v y') = P * (q x x' + 3 * q y y')) ∧
      (J' = twice s ∨ J' = -twice s) := by
  obtain ⟨x, y, z, hr⟩ := hne
  obtain ⟨e1, e2⟩ := hP.equations h hT hq hqs hsymm hskew hΛ' hnk x y z
  have hs : ∀ r : R, r • ⁅x, y⁆ = 0 → r = 0 := fun r hr' => by
    have h4 : r * q ⁅x, y⁆ z = 0 := by
      rw [← smul_eq_mul, ← LinearMap.smul_apply, ← map_smul, hr', map_zero, LinearMap.zero_apply]
    exact (mul_eq_zero.mp h4).resolve_right hr
  have hJu := h.indep ((a * a + b' * c + 3) • ⁅x, y⁆) (((a + d) * c) • ⁅x, y⁆) (by
    have h4 := hJ (u ⁅x, y⁆)
    simp only [hP.Ju, hP.Jv, map_add, map_smul] at h4 ⊢
    linear_combination (norm := module) h4)
  have hJv := h.indep (((a + d) * b') • ⁅x, y⁆) ((b' * c + d * d + 3) • ⁅x, y⁆) (by
    have h4 := hJ (v ⁅x, y⁆)
    simp only [hP.Ju, hP.Jv, map_add, map_smul] at h4 ⊢
    linear_combination (norm := module) h4)
  have k1 := hskew (u ⁅x, y⁆) (u z)
  have k2 := hskew (v ⁅x, y⁆) (v z)
  have k3 := hskew (u ⁅x, y⁆) (v z)
  simp only [hP.Ju, hP.Jv, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, hP.uu,
    hP.uv, hP.vu, hP.vv, smul_eq_mul] at k1 k2 k3
  have hcan : ∀ t : R, t * q ⁅x, y⁆ z = 0 → t = 0 := fun t ht =>
    (mul_eq_zero.mp ht).resolve_right hr
  have hcan2 : ∀ t : R, 2 * t * q ⁅x, y⁆ z = 0 → t = 0 := fun t ht =>
    (mul_eq_zero.mp (hcan _ ht)).resolve_left h2
  have hform : ∀ x y x' y', g' (u x + v y) (u x' + v y') =
      P * q x x' + Q * (q x y' + q y x') + T * q y y' := fun x y x' y' => by
    simp only [map_add, LinearMap.add_apply, hP.uu, hP.uv, hP.vu, hP.vv]; ring
  obtain ⟨ha, hd, hb, hc, hQ, hT'⟩ := pair_coefficients h2 h3 (P := P) (Q := Q) (T := T) (a := a)
    (b' := b') (c := c) (d := d) (fun ⟨hP0, hQ0, hT0⟩ => hg0 (LinearMap.ext₂ fun X Y => by
      obtain ⟨x, y, rfl⟩ := h.span X
      obtain ⟨x', y', rfl⟩ := h.span Y
      rw [hform, hP0, hQ0, hT0]; simp))
    (hcan _ e1) (hcan _ e2) (by linear_combination hs _ hJu.1) (hs _ hJu.2) (hs _ hJv.1)
    (by linear_combination hs _ hJv.2) (hcan2 _ (by linear_combination k1))
    (hcan2 _ (by linear_combination k2)) (hcan _ (by linear_combination k3))
  refine ⟨fun x y x' y' => by rw [hform, hQ, hT']; ring, ?_⟩
  have hJc : J' = c • twice s := by
    have h4 : ∀ x, twice s (v x) = -((3 : R) • u x) := fun x => by
      rw [← h.twice_u, hT.twice_twice]
    refine LinearMap.ext fun X => ?_
    obtain ⟨x, y, rfl⟩ := h.span X
    rw [LinearMap.smul_apply, map_add, map_add, hP.Ju, hP.Jv, h.twice_u, h4, ha, hd, hb]
    module
  rcases mul_self_eq_one_iff.mp hc with h6 | h6
  · left; rw [hJc, h6, one_smul]
  · right; rw [hJc, h6]; module

end Pair

/-! ## The space `(𝔤 ⊕ 𝔤 ⊕ 𝔤)/𝔤` -/

section LedgerObata

variable (R : Type*) [CommRing R] {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra R 𝔤]

/-- The first copy `x ↦ (2x, -x, -x)`. -/
def copyU : 𝔤 →ₗ[R] compl (cyclic R 𝔤) where
  toFun x := ⟨(![(2 : R) • x, -x, -x] : Fin 3 → 𝔤), (mem_compl_cyclic R).mpr (by
    change (2 : R) • x + -x + -x = 0; module)⟩
  map_add' x y := Subtype.ext (funext fun i => by
    fin_cases i
    · exact smul_add _ _ _
    · exact neg_add _ _
    · exact neg_add _ _)
  map_smul' c x := Subtype.ext (funext fun i => by
    fin_cases i
    · exact smul_comm _ _ _
    · exact (smul_neg _ _).symm
    · exact (smul_neg _ _).symm)

/-- The second copy `x ↦ (0, -3x, 3x)`. -/
def copyV : 𝔤 →ₗ[R] compl (cyclic R 𝔤) where
  toFun x := ⟨(![0, -((3 : R) • x), (3 : R) • x] : Fin 3 → 𝔤), (mem_compl_cyclic R).mpr (by
    change 0 + -((3 : R) • x) + (3 : R) • x = 0; module)⟩
  map_add' x y := Subtype.ext (funext fun i => by
    fin_cases i
    · exact (add_zero _).symm
    · change -((3 : R) • (x + y)) = -((3 : R) • x) + -((3 : R) • y); module
    · exact smul_add _ _ _)
  map_smul' c x := Subtype.ext (funext fun i => by
    fin_cases i
    · exact (smul_zero c).symm
    · change -((3 : R) • (c • x)) = c • -((3 : R) • x); module
    · exact smul_comm _ _ _)

theorem ext_compl {X Y : compl (cyclic R 𝔤)} (h0 : (X : Triple 𝔤) 0 = (Y : Triple 𝔤) 0)
    (h1 : (X : Triple 𝔤) 1 = (Y : Triple 𝔤) 1) (h2 : (X : Triple 𝔤) 2 = (Y : Triple 𝔤) 2) :
    X = Y := Subtype.ext (funext fun i => by fin_cases i; exacts [h0, h1, h2])

variable [Invertible (3 : R)]

theorem bracket_cyclic (X Y : compl (cyclic R 𝔤)) (i : Fin 3) :
    (bracket (cyclic_cube R) X Y : Triple 𝔤) i = ⁅(X : Triple 𝔤) i, (Y : Triple 𝔤) i⁆ -
      ⅟(3 : R) • (⁅(X : Triple 𝔤) (i + 1 + 1), (Y : Triple 𝔤) (i + 1 + 1)⁆ +
        ⁅(X : Triple 𝔤) (i + 1), (Y : Triple 𝔤) (i + 1)⁆ +
        ⁅(X : Triple 𝔤) i, (Y : Triple 𝔤) i⁆) := rfl

theorem third_smul (x : 𝔤) : ⅟(3 : R) • ((3 : R) • x) = x := by
  rw [smul_smul, invOf_mul_self, one_smul]

theorem eq_add_copies [Invertible (2 : R)] (X : compl (cyclic R 𝔤)) :
    X = copyU R (⅟(2 : R) • (X : Triple 𝔤) 0) + copyV R
      (⅟(3 : R) • (⅟(2 : R) • ((X : Triple 𝔤) 2 - (X : Triple 𝔤) 1))) := by
  have h := (mem_compl_cyclic R).mp X.2
  have h2 : ∀ x : 𝔤, (2 : R) • ⅟(2 : R) • x = x := fun x => by
    rw [smul_smul, mul_invOf_self, one_smul]
  have h3 : ∀ x : 𝔤, (3 : R) • ⅟(3 : R) • x = x := fun x => by
    rw [smul_smul, mul_invOf_self, one_smul]
  have h0 : (X : Triple 𝔤) 0 = -((X : Triple 𝔤) 1) - (X : Triple 𝔤) 2 := by
    rw [← sub_eq_zero, ← h]; abel
  refine ext_compl R ?_ ?_ ?_
  · change _ = (2 : R) • ⅟(2 : R) • (X : Triple 𝔤) 0 + 0
    rw [h2, add_zero]
  · change _ = -(⅟(2 : R) • (X : Triple 𝔤) 0) + -((3 : R) • ⅟(3 : R) • _)
    rw [h3, h0]
    conv_lhs => rw [← h2 ((X : Triple 𝔤) 1), smul_comm]
    module
  · change _ = -(⅟(2 : R) • (X : Triple 𝔤) 0) + (3 : R) • ⅟(3 : R) • _
    rw [h3, h0]
    conv_lhs => rw [← h2 ((X : Triple 𝔤) 2), smul_comm]
    module

/-- The space `(𝔤 ⊕ 𝔤 ⊕ 𝔤)/𝔤` is spanned by two copies of `𝔤`. -/
theorem pairParts [Invertible (2 : R)] : PairParts (shiftCompl (cyclic_cube (𝔤 := 𝔤) R))
    (bracket (cyclic_cube R)) (copyU R) (copyV R) where
  span X := ⟨_, _, eq_add_copies R X⟩
  indep x y h := by
    have h0 : (2 : R) • x + 0 = 0 := congrFun (congrArg Subtype.val h) 0
    have h1 : -x + (3 : R) • y = 0 := congrFun (congrArg Subtype.val h) 2
    rw [add_zero] at h0
    have hx := (isUnit_of_invertible (2 : R)).smul_eq_zero.mp h0
    rw [hx, neg_zero, zero_add] at h1
    exact ⟨hx, (isUnit_of_invertible (3 : R)).smul_eq_zero.mp h1⟩
  uu x y := by
    refine ext_compl R ?_ ?_ ?_ <;> rw [bracket_cyclic]
    · change ⁅(2 : R) • x, (2 : R) • y⁆ - ⅟(3 : R) • (⁅-x, -y⁆ + ⁅-x, -y⁆ +
        ⁅(2 : R) • x, (2 : R) • y⁆) = (2 : R) • ⁅x, y⁆
      simp only [smul_lie, lie_smul, neg_lie, lie_neg, neg_neg]
      rw [show ⁅x, y⁆ + ⁅x, y⁆ + (2 : R) • (2 : R) • ⁅x, y⁆ = (3 : R) • ((2 : R) • ⁅x, y⁆) by
        module, third_smul]
      module
    · change ⁅-x, -y⁆ - ⅟(3 : R) • (⁅(2 : R) • x, (2 : R) • y⁆ + ⁅-x, -y⁆ + ⁅-x, -y⁆) = -⁅x, y⁆
      simp only [smul_lie, lie_smul, neg_lie, lie_neg, neg_neg]
      rw [show (2 : R) • (2 : R) • ⁅x, y⁆ + ⁅x, y⁆ + ⁅x, y⁆ = (3 : R) • ((2 : R) • ⁅x, y⁆) by
        module, third_smul]
      module
    · change ⁅-x, -y⁆ - ⅟(3 : R) • (⁅-x, -y⁆ + ⁅(2 : R) • x, (2 : R) • y⁆ + ⁅-x, -y⁆) = -⁅x, y⁆
      simp only [smul_lie, lie_smul, neg_lie, lie_neg, neg_neg]
      rw [show ⁅x, y⁆ + (2 : R) • (2 : R) • ⁅x, y⁆ + ⁅x, y⁆ = (3 : R) • ((2 : R) • ⁅x, y⁆) by
        module, third_smul]
      module
  uv x y := by
    refine ext_compl R ?_ ?_ ?_ <;> rw [bracket_cyclic]
    · change ⁅(2 : R) • x, (0 : 𝔤)⁆ - ⅟(3 : R) • (⁅-x, (3 : R) • y⁆ + ⁅-x, -((3 : R) • y)⁆ +
        ⁅(2 : R) • x, (0 : 𝔤)⁆) = -(0 : 𝔤)
      simp only [lie_smul, neg_lie, lie_neg, lie_zero]
      module
    · change ⁅-x, -((3 : R) • y)⁆ - ⅟(3 : R) • (⁅(2 : R) • x, (0 : 𝔤)⁆ + ⁅-x, (3 : R) • y⁆ +
        ⁅-x, -((3 : R) • y)⁆) = -(-((3 : R) • ⁅x, y⁆))
      simp only [lie_smul, neg_lie, lie_neg, neg_neg, lie_zero]
      module
    · change ⁅-x, (3 : R) • y⁆ - ⅟(3 : R) • (⁅-x, -((3 : R) • y)⁆ + ⁅(2 : R) • x, (0 : 𝔤)⁆ +
        ⁅-x, (3 : R) • y⁆) = -((3 : R) • ⁅x, y⁆)
      simp only [lie_smul, neg_lie, lie_neg, lie_zero]
      module
  vv x y := by
    have h : ⁅(3 : R) • x, (3 : R) • y⁆ = (3 : R) • ((3 : R) • ⁅x, y⁆) := by
      rw [smul_lie, lie_smul]
    refine ext_compl R ?_ ?_ ?_ <;> rw [bracket_cyclic]
    · change ⁅(0 : 𝔤), (0 : 𝔤)⁆ - ⅟(3 : R) • (⁅(3 : R) • x, (3 : R) • y⁆ +
        ⁅-((3 : R) • x), -((3 : R) • y)⁆ + ⁅(0 : 𝔤), (0 : 𝔤)⁆) = -((3 : R) • ((2 : R) • ⁅x, y⁆))
      rw [neg_lie, lie_neg, neg_neg, lie_self, h, add_zero, smul_add, third_smul]
      module
    · change ⁅-((3 : R) • x), -((3 : R) • y)⁆ - ⅟(3 : R) • (⁅(0 : 𝔤), (0 : 𝔤)⁆ +
        ⁅(3 : R) • x, (3 : R) • y⁆ + ⁅-((3 : R) • x), -((3 : R) • y)⁆) = -((3 : R) • -⁅x, y⁆)
      rw [neg_lie, lie_neg, neg_neg, lie_self, h, zero_add, smul_add, third_smul]
      module
    · change ⁅(3 : R) • x, (3 : R) • y⁆ - ⅟(3 : R) • (⁅-((3 : R) • x), -((3 : R) • y)⁆ +
        ⁅(0 : 𝔤), (0 : 𝔤)⁆ + ⁅(3 : R) • x, (3 : R) • y⁆) = -((3 : R) • -⁅x, y⁆)
      rw [neg_lie, lie_neg, neg_neg, lie_self, h, add_zero, smul_add, third_smul]
      module
  twice_u x := by
    refine ext_compl R ?_ ?_ ?_
    · change (2 : R) • -x + (2 : R) • x = 0; module
    · change (2 : R) • -x + -x = -((3 : R) • x); module
    · change (2 : R) • ((2 : R) • x) + -x = (3 : R) • x; module

/-- The diagonal element `(z, z, z)` of the isotropy algebra. -/
def diagonal (z : 𝔤) : fixed (cyclic R 𝔤) := ⟨fun _ => z, (mem_fixed_cyclic R).mpr fun _ => rfl⟩

omit [Invertible (3 : R)] in
theorem isotropy_copyU (z x : 𝔤) : isotropy (diagonal R z) (copyU R x) = copyU R ⁅z, x⁆ :=
  ext_compl R (lie_smul (2 : R) z x) (lie_neg z x) (lie_neg z x)

omit [Invertible (3 : R)] in
theorem isotropy_copyV (z x : 𝔤) : isotropy (diagonal R z) (copyV R x) = copyV R ⁅z, x⁆ := by
  refine ext_compl R (lie_zero z) ?_ (lie_smul (3 : R) z x)
  change ⁅z, -((3 : R) • x)⁆ = -((3 : R) • ⁅z, x⁆)
  rw [lie_neg, lie_smul]

/-- **The invariant nearly Kähler structure of `(𝔤 ⊕ 𝔤 ⊕ 𝔤)/𝔤` is unique.** Suppose that every
invariant bilinear form on `𝔤` is a multiple of `q`, and that every endomorphism that commutes with
the adjoint action is a scalar. Let `g'` be a symmetric form on `𝔪`, not `0`, and `J'` an operator
with square `-3` that is skew for `g'`, both preserved by the diagonal. If the structure is nearly
Kähler, then `g'` is a multiple of the standard metric and `J' = ± (2s + 1)`. -/
theorem ledgerObata_unique [Invertible (2 : R)] [IsDomain R] {q : LinearMap.BilinForm R 𝔤}
    (hform : ∀ β : LinearMap.BilinForm R 𝔤, (∀ z x y : 𝔤, β ⁅z, x⁆ y = -β x ⁅z, y⁆) →
      ∃ c : R, ∀ x y, β x y = c * q x y)
    (hend : ∀ φ : 𝔤 →ₗ[R] 𝔤, (∀ z x : 𝔤, φ ⁅z, x⁆ = ⁅z, φ x⁆) →
      ∃ c : R, ∀ x, φ x = c • x)
    (hq : ∀ x y z : 𝔤, q ⁅x, y⁆ z = -q y ⁅x, z⁆) (hqs : ∀ x y, q x y = q y x)
    (hne : ∃ x y z : 𝔤, q ⁅x, y⁆ z ≠ 0)
    {g' : LinearMap.BilinForm R (compl (cyclic R 𝔤))}
    {J' : compl (cyclic R 𝔤) →ₗ[R] compl (cyclic R 𝔤)}
    {Λ' : compl (cyclic R 𝔤) →ₗ[R] compl (cyclic R 𝔤) →ₗ[R] compl (cyclic R 𝔤)}
    (hsymm : ∀ X Y, g' X Y = g' Y X) (hg0 : g' ≠ 0)
    (hginv : ∀ z X Y, g' (isotropy (diagonal R z) X) Y = -g' X (isotropy (diagonal R z) Y))
    (hJinv : ∀ z X, J' (isotropy (diagonal R z) X) = isotropy (diagonal R z) (J' X))
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' (bracket (cyclic_cube R)) Λ')
    (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X)) :
    (∃ c : R, ∀ X Y : compl (cyclic R 𝔤), g' X Y = c * sumForm q X Y) ∧
      (J' = twice (shiftCompl (cyclic_cube R)) ∨ J' = -twice (shiftCompl (cyclic_cube R))) := by
  have hp := pairParts (𝔤 := 𝔤) R
  -- the values of the form
  obtain ⟨P, hPuu⟩ := hform (g'.compl₁₂ (copyU R) (copyU R)) fun z x y => by
    change g' (copyU R ⁅z, x⁆) (copyU R y) = -g' (copyU R x) (copyU R ⁅z, y⁆)
    rw [← isotropy_copyU, hginv, isotropy_copyU]
  obtain ⟨Q, hPuv⟩ := hform (g'.compl₁₂ (copyU R) (copyV R)) fun z x y => by
    change g' (copyU R ⁅z, x⁆) (copyV R y) = -g' (copyU R x) (copyV R ⁅z, y⁆)
    rw [← isotropy_copyU, hginv, isotropy_copyV]
  obtain ⟨T, hPvv⟩ := hform (g'.compl₁₂ (copyV R) (copyV R)) fun z x y => by
    change g' (copyV R ⁅z, x⁆) (copyV R y) = -g' (copyV R x) (copyV R ⁅z, y⁆)
    rw [← isotropy_copyV, hginv, isotropy_copyV]
  -- the coordinates on the two copies
  let prU : compl (cyclic R 𝔤) →ₗ[R] 𝔤 :=
    { toFun := fun X => ⅟(2 : R) • (X : Triple 𝔤) 0
      map_add' := fun X Y => smul_add _ _ _
      map_smul' := fun c X => smul_comm _ _ _ }
  let prV : compl (cyclic R 𝔤) →ₗ[R] 𝔤 :=
    { toFun := fun X => ⅟(3 : R) • (⅟(2 : R) • ((X : Triple 𝔤) 2 - (X : Triple 𝔤) 1))
      map_add' := fun X Y => by
        change ⅟(3 : R) • (⅟(2 : R) • ((X : Triple 𝔤) 2 + (Y : Triple 𝔤) 2 -
          ((X : Triple 𝔤) 1 + (Y : Triple 𝔤) 1))) = _
        module
      map_smul' := fun c X => by
        change ⅟(3 : R) • (⅟(2 : R) • (c • (X : Triple 𝔤) 2 - c • (X : Triple 𝔤) 1)) =
          c • (⅟(3 : R) • (⅟(2 : R) • ((X : Triple 𝔤) 2 - (X : Triple 𝔤) 1)))
        module }
  have hpr : ∀ X, X = copyU R (prU X) + copyV R (prV X) := eq_add_copies R
  have hprU : ∀ z X, prU (isotropy (diagonal R z) X) = ⁅z, prU X⁆ := fun z X =>
    (lie_smul (⅟(2 : R)) z ((X : Triple 𝔤) 0)).symm
  have hprV : ∀ z X, prV (isotropy (diagonal R z) X) = ⁅z, prV X⁆ := fun z X => by
    change ⅟(3 : R) • (⅟(2 : R) • (⁅z, (X : Triple 𝔤) 2⁆ - ⁅z, (X : Triple 𝔤) 1⁆)) =
      ⁅z, ⅟(3 : R) • (⅟(2 : R) • ((X : Triple 𝔤) 2 - (X : Triple 𝔤) 1))⁆
    rw [lie_smul, lie_smul, lie_sub]
  obtain ⟨a, ha⟩ := hend (prU ∘ₗ J' ∘ₗ copyU R) fun z x => by
    change prU (J' (copyU R ⁅z, x⁆)) = ⁅z, prU (J' (copyU R x))⁆
    rw [← isotropy_copyU, hJinv, hprU]
  obtain ⟨c, hc⟩ := hend (prV ∘ₗ J' ∘ₗ copyU R) fun z x => by
    change prV (J' (copyU R ⁅z, x⁆)) = ⁅z, prV (J' (copyU R x))⁆
    rw [← isotropy_copyU, hJinv, hprV]
  obtain ⟨b, hb⟩ := hend (prU ∘ₗ J' ∘ₗ copyV R) fun z x => by
    change prU (J' (copyV R ⁅z, x⁆)) = ⁅z, prU (J' (copyV R x))⁆
    rw [← isotropy_copyV, hJinv, hprU]
  obtain ⟨d, hd⟩ := hend (prV ∘ₗ J' ∘ₗ copyV R) fun z x => by
    change prV (J' (copyV R ⁅z, x⁆)) = ⁅z, prV (J' (copyV R x))⁆
    rw [← isotropy_copyV, hJinv, hprV]
  have hP : PairValues q (copyU R) (copyV R) g' J' P Q T a b c d :=
    { uu := hPuu
      uv := hPuv
      vu := fun x y => by rw [hsymm, hqs]; exact hPuv y x
      vv := hPvv
      Ju := fun x => by
        rw [hpr (J' (copyU R x))]
        exact congrArg₂ _ ((congrArg _ (ha x)).trans (map_smul _ _ _))
          ((congrArg _ (hc x)).trans (map_smul _ _ _))
      Jv := fun x => by
        rw [hpr (J' (copyV R x))]
        exact congrArg₂ _ ((congrArg _ (hb x)).trans (map_smul _ _ _))
          ((congrArg _ (hd x)).trans (map_smul _ _ _)) }
  obtain ⟨h1, h2⟩ := hP.unique (isUnit_of_invertible (2 : R)).ne_zero
    (isUnit_of_invertible (3 : R)).ne_zero hp (torsion_bracket (cyclic_cube R)) hq hqs hne hsymm hg0
    hJ hskew hΛ' hnk
  refine ⟨⟨⅟(2 : R) * ⅟(3 : R) * P, fun X Y => ?_⟩, h2⟩
  obtain ⟨x, y, rfl⟩ := hp.span X
  obtain ⟨x', y', rfl⟩ := hp.span Y
  rw [h1, sumForm_apply]
  change _ = _ * (q ((2 : R) • x + 0) ((2 : R) • x' + 0) +
    q (-x + -((3 : R) • y)) (-x' + -((3 : R) • y')) + q (-x + (3 : R) • y) (-x' + (3 : R) • y'))
  simp only [map_add, map_neg, map_smul, LinearMap.add_apply, LinearMap.neg_apply,
    LinearMap.smul_apply, smul_eq_mul, map_zero, LinearMap.zero_apply]
  linear_combination -(P * (q x x' + 3 * q y y')) * (⅟(2 : R) * 2 * invOf_mul_self (3 : R) +
    invOf_mul_self (2 : R))

end LedgerObata

/-! ## The Lie algebra `𝔰𝔲(2)` -/

/-- The Lie algebra `𝔰𝔲(2) = 𝔰𝔬(3)`: the space `R³` with the cross product. -/
def So3 (R : Type*) : Type _ := Fin 3 → R

namespace So3

variable {R : Type*} [CommRing R]

instance : AddCommGroup (So3 R) := inferInstanceAs (AddCommGroup (Fin 3 → R))

instance : Module R (So3 R) := inferInstanceAs (Module R (Fin 3 → R))

instance : Bracket (So3 R) (So3 R) where
  bracket x y i := x (i + 1) * y (i + 2) - x (i + 2) * y (i + 1)

theorem lie_apply (x y : So3 R) (i : Fin 3) :
    ⁅x, y⁆ i = x (i + 1) * y (i + 2) - x (i + 2) * y (i + 1) := rfl

theorem add_apply (x y : So3 R) (i : Fin 3) : (x + y) i = x i + y i := rfl

theorem smul_apply (c : R) (x : So3 R) (i : Fin 3) : (c • x) i = c * x i := rfl

instance : LieRing (So3 R) where
  add_lie x y z := funext fun i => by simp only [lie_apply, add_apply]; ring
  lie_add x y z := funext fun i => by simp only [lie_apply, add_apply]; ring
  lie_self x := funext fun i => by rw [lie_apply, mul_comm, sub_self]; rfl
  leibniz_lie x y z := funext fun i => by
    simp only [lie_apply, add_apply]
    fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, zero_add,
      Fin.reduceAdd] <;> ring

instance : LieAlgebra R (So3 R) where
  lie_smul c x y := funext fun i => by simp only [lie_apply, smul_apply]; ring

variable (R) in
/-- The scalar product `∑ xᵢ yᵢ`. -/
def dot : LinearMap.BilinForm R (So3 R) :=
  LinearMap.mk₂ R (fun x y => x 0 * y 0 + x 1 * y 1 + x 2 * y 2)
    (fun x x' y => by simp only [add_apply]; ring)
    (fun c x y => by simp only [smul_apply, smul_eq_mul]; ring)
    (fun x y y' => by simp only [add_apply]; ring)
    fun c x y => by simp only [smul_apply, smul_eq_mul]; ring

theorem dot_apply (x y : So3 R) : dot R x y = x 0 * y 0 + x 1 * y 1 + x 2 * y 2 := rfl

theorem dot_symm (x y : So3 R) : dot R x y = dot R y x := by simp only [dot_apply]; ring

theorem dot_lie (x y z : So3 R) : dot R ⁅x, y⁆ z = -dot R y ⁅x, z⁆ := by
  simp only [dot_apply, lie_apply, Fin.isValue, zero_add, Fin.reduceAdd]; ring

variable (R) in
/-- The standard basis. -/
def e (k : Fin 3) : So3 R := fun i => if i = k then 1 else 0

theorem eq_sum (x : So3 R) : x = x 0 • e R 0 + x 1 • e R 1 + x 2 • e R 2 := funext fun i => by
  simp only [add_apply, smul_apply, e]
  fin_cases i <;> simp

theorem lie_e (k : Fin 3) : ⁅e R k, e R (k + 1)⁆ = e R (k + 2) := funext fun i => by
  simp only [lie_apply, e]
  fin_cases k <;> fin_cases i <;> simp

theorem lie_e' (k : Fin 3) : ⁅e R k, e R (k + 2)⁆ = -e R (k + 1) := by
  rw [← lie_skew]
  congr 1
  have := lie_e (R := R) (k + 2)
  rwa [show k + 2 + 1 = k by omega, show k + 2 + 2 = k + 1 by omega] at this

/-- **Schur's lemma for forms**: every invariant bilinear form is a multiple of the scalar
product. -/
theorem form_eq (β : LinearMap.BilinForm R (So3 R))
    (hβ : ∀ z x y : So3 R, β ⁅z, x⁆ y = -β x ⁅z, y⁆) : ∃ c : R, ∀ x y, β x y = c * dot R x y := by
  have h1 : ∀ k, β (e R k) (e R (k + 2)) = 0 := fun k => by
    have h := hβ (e R k) (e R k) (e R (k + 1))
    rw [lie_self, map_zero, LinearMap.zero_apply, lie_e, eq_comm, neg_eq_zero] at h
    exact h
  have h2 : ∀ k, β (e R k) (e R (k + 1)) = 0 := fun k => by
    have h := hβ (e R k) (e R k) (e R (k + 2))
    rw [lie_self, map_zero, LinearMap.zero_apply, lie_e', map_neg, neg_neg, eq_comm] at h
    exact h
  have h3 : ∀ k, β (e R (k + 2)) (e R (k + 2)) = β (e R (k + 1)) (e R (k + 1)) := fun k => by
    have h := hβ (e R k) (e R (k + 1)) (e R (k + 2))
    rwa [lie_e, lie_e', map_neg, neg_neg] at h
  refine ⟨β (e R 0) (e R 0), fun x y => ?_⟩
  have a01 : β (e R 0) (e R 1) = 0 := h2 0
  have a12 : β (e R 1) (e R 2) = 0 := h2 1
  have a20 : β (e R 2) (e R 0) = 0 := h2 2
  have a02 : β (e R 0) (e R 2) = 0 := h1 0
  have a10 : β (e R 1) (e R 0) = 0 := h1 1
  have a21 : β (e R 2) (e R 1) = 0 := h1 2
  have a22 : β (e R 2) (e R 2) = β (e R 1) (e R 1) := h3 0
  have a11 : β (e R 1) (e R 1) = β (e R 0) (e R 0) := h3 2
  conv_lhs => rw [eq_sum x, eq_sum y]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, a01, a12,
    a20, a02, a10, a21, a22, a11, dot_apply]
  ring

/-- **Schur's lemma for maps**: every map that commutes with the adjoint action is a scalar. -/
theorem map_eq (φ : So3 R →ₗ[R] So3 R) (hφ : ∀ z x : So3 R, φ ⁅z, x⁆ = ⁅z, φ x⁆) :
    ∃ c : R, ∀ x, φ x = c • x := by
  obtain ⟨c, hc⟩ := form_eq ((dot R).comp φ LinearMap.id) fun z x y => by
    change dot R (φ ⁅z, x⁆) y = -dot R (φ x) ⁅z, y⁆
    rw [hφ, dot_lie]
  refine ⟨c, fun x => funext fun i => ?_⟩
  have h : dot R (φ x) (e R i) = c * dot R x (e R i) := hc x (e R i)
  have h1 : ∀ (y : So3 R) i, dot R y (e R i) = y i := fun y i => by
    simp only [dot_apply, e]
    fin_cases i <;> simp
  rwa [h1, h1] at h

/-- **The homogeneous nearly Kähler structure of `S³ × S³` that `SU(2)³` preserves is unique.** -/
theorem nearlyKahler_unique [Invertible (2 : R)] [Invertible (3 : R)] [IsDomain R]
    {g' : LinearMap.BilinForm R (compl (cyclic R (So3 R)))}
    {J' : compl (cyclic R (So3 R)) →ₗ[R] compl (cyclic R (So3 R))}
    {Λ' : compl (cyclic R (So3 R)) →ₗ[R] compl (cyclic R (So3 R)) →ₗ[R] compl (cyclic R (So3 R))}
    (hsymm : ∀ X Y, g' X Y = g' Y X) (hg0 : g' ≠ 0)
    (hginv : ∀ z X Y, g' (isotropy (diagonal R z) X) Y = -g' X (isotropy (diagonal R z) Y))
    (hJinv : ∀ z X, J' (isotropy (diagonal R z) X) = isotropy (diagonal R z) (J' X))
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' (bracket (cyclic_cube R)) Λ')
    (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X)) :
    (∃ c : R, ∀ X Y : compl (cyclic R (So3 R)), g' X Y = c * sumForm (dot R) X Y) ∧
      (J' = twice (shiftCompl (cyclic_cube R)) ∨ J' = -twice (shiftCompl (cyclic_cube R))) :=
  ledgerObata_unique R form_eq map_eq dot_lie dot_symm
    ⟨e R 0, e R 1, e R 2, by rw [show ⁅e R 0, e R 1⁆ = e R 2 from lie_e 0]; simp [dot_apply, e]⟩
    hsymm hg0 hginv hJinv hJ hskew hΛ' hnk

end So3

end MathlibExt.ThreeSymmetric
