import MathlibExt.ThreeSymmetricSchur

/-!
# Uniqueness of the nearly Kähler structure of `Sp(2)/U(1)Sp(1)`

The strict nearly Kähler structure of the complex projective space `ℂP³ = Sp(2)/U(1)Sp(1)` is unique
up to a scale and a sign. The proof is the one for the flag manifold, because the same torus works.

* `TorusParts.of_weights`, `TorusParts.strict_nearlyKahler_unique`: the general argument. If a
  torus separates three parts of `𝔪`, then a strict nearly Kähler structure that the torus
  preserves is standard.
* `TwistorTorus`: the idempotents `e + f = 1` with a primitive cube root of unity `w` in `e A e` and
  another one, `v`, in `f A f`. For the quaternionic `2 × 2` matrices these are `diag(ω, 0)` and
  `diag(0, ω)`.
* `TwistorTorus.part`: the three parts. The first one is in the corner `e A e`. In the corner
  `e A f`, left multiplication by `w` equals right multiplication by `v` on the second part, and by
  `v²` on the third part.
* `TwistorTorus.torusParts`: the elements `w - w²` and `v - v²` of the isotropy algebra generate a
  torus that separates the parts.
* `TwistorTorus.strict_nearlyKahler_unique`: the result. It uses only the torus, not the whole
  isotropy algebra.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3 (the twistor spaces).
-/

namespace MathlibExt.ThreeSymmetric

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section Abstract

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- Three operators with weights `0, -1, 1` on three parts separate the parts. -/
theorem TorusParts.of_weights [Invertible (3 : R)] {s : M →ₗ[R] M} {b : M →ₗ[R] M →ₗ[R] M}
    {m : Fin 3 → Submodule R M} {Z : Fin 3 → M →ₗ[R] M} (hT : Torsion s b)
    (hstab : ∀ k, ∀ X ∈ m k, twice s X ∈ m k)
    (hsum : ∀ X, ∃ x : Fin 3 → M, (∀ k, x k ∈ m k) ∧ X = x 0 + x 1 + x 2)
    (h0 : ∀ k, ∀ X ∈ m k, Z k X = 0) (h1 : ∀ k, ∀ X ∈ m k, Z (k + 1) X = -twice s X)
    (h2 : ∀ k, ∀ X ∈ m k, Z (k + 2) X = twice s X) : TorusParts s m Z := by
  have hsq : ∀ k l, l ≠ k → ∀ X ∈ m l, Z k (Z k X) = -((3 : R) • X) := fun k l hl X hX => by
    have h3 : k = l + 1 ∨ k = l + 2 := by omega
    rcases h3 with rfl | rfl
    · rw [h1 l X hX, map_neg, h1 l _ (hstab l X hX), neg_neg, hT.twice_twice]
    · rw [h2 l X hX, h2 l _ (hstab l X hX), hT.twice_twice]
  refine ⟨eq_top_iff.mpr fun X _ => ?_, fun k X => ⟨h0 k X, fun hX => ?_⟩, h1, hsq⟩
  · obtain ⟨x, hx, rfl⟩ := hsum X
    exact add_mem (add_mem (Submodule.mem_iSup_of_mem 0 (hx 0))
      (Submodule.mem_iSup_of_mem 1 (hx 1))) (Submodule.mem_iSup_of_mem 2 (hx 2))
  · obtain ⟨x, hx, hXx⟩ := hsum X
    have h3 : X = x k + (x (k + 1) + x (k + 2)) := by
      rw [hXx]; fin_cases k
      · exact add_assoc _ _ _
      · change x 0 + x 1 + x 2 = x 1 + (x 2 + x 0); abel
      · change x 0 + x 1 + x 2 = x 2 + (x 0 + x 1); abel
    have h4 : Z k (Z k X) = -((3 : R) • (x (k + 1) + x (k + 2))) := by
      rw [h3, map_add, map_add, h0 k _ (hx k), map_zero, zero_add, map_add, map_add,
        hsq k (k + 1) (by omega) _ (hx _), hsq k (k + 2) (by omega) _ (hx _), smul_add, neg_add]
    rw [hX, map_zero, eq_comm, neg_eq_zero, (isUnit_of_invertible (3 : R)).smul_eq_zero] at h4
    rw [h3, h4, add_zero]
    exact hx k

/-- **Uniqueness from a torus.** Suppose that a torus separates three parts of `𝔪`, that each part
is spanned by `v` and `(2s + 1) v`, and that the bracket of each part with itself is `0` in `𝔪`.
Then a strict nearly Kähler structure that the torus preserves is a multiple of the given metric
with the complex structure `± (2s + 1)`. -/
theorem TorusParts.strict_nearlyKahler_unique [Invertible (2 : R)] [Invertible (3 : R)]
    [IsDomain R] {s J' : M →ₗ[R] M} {b Λ' : M →ₗ[R] M →ₗ[R] M} {g g' : LinearMap.BilinForm R M}
    {m : Fin 3 → Submodule R M} {Z : Fin 3 → M →ₗ[R] M} (h : TorusParts s m Z) (hT : Torsion s b)
    (hg : IsMetric s g) (hr : IsNaturallyReductive g b) (hstab : ∀ k, ∀ X ∈ m k, s X ∈ m k)
    (hb : ∀ k, ∀ X ∈ m k, ∀ Y ∈ m k, b X Y = 0)
    (hZ : ∀ k X Y, g (Z k X) Y = -g X (Z k Y)) {v : Fin 3 → M} (hv : ∀ k, v k ∈ m k)
    (hspan : ∀ k, ∀ X ∈ m k, ∃ p q : R, X = p • v k + q • twice s (v k))
    (hunit : ∀ k, IsUnit (g (v k) (v k))) (hsymm : ∀ X Y, g' X Y = g' Y X)
    (hn' : ∀ X, (∀ Y, g' X Y = 0) → X = 0) (hginv : ∀ k X Y, g' (Z k X) Y = -g' X (Z k Y))
    (hJinv : ∀ k X, J' (Z k X) = Z k (J' X))
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' b Λ') (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X))
    (hst : ∃ X Y, Λ' X (J' Y) ≠ J' (Λ' X Y)) :
    (∃ c : R, g' = c • g) ∧ (J' = twice s ∨ J' = -twice s) := by
  have h2 : ∀ r : R, 2 * r = 0 → r = 0 := fun r =>
    (isUnit_of_invertible (2 : R)).mul_right_eq_zero.mp
  have h3 : ∀ r : R, 3 * r = 0 → r = 0 := fun r =>
    (isUnit_of_invertible (3 : R)).mul_right_eq_zero.mp
  have hstab' : ∀ k, ∀ X ∈ m k, twice s X ∈ m k :=
    fun k X hX => add_mem (Submodule.smul_mem _ _ (hstab k X hX)) hX
  have hc : ∀ k, ∀ X ∈ m k, ∀ Y, g' X Y = ↑(hunit k).unit⁻¹ * g' (v k) (v k) * g X Y :=
    fun k X hX Y => by
      refine (hunit k).mul_left_cancel
        ((h.metric_eq hT h2 h3 hstab' hg.symm hZ hsymm hginv hv hspan k hX Y).trans ?_)
      rw [mul_assoc, ← mul_assoc (g (v k) (v k)), IsUnit.mul_val_inv, one_mul]
  have hvv : ∀ k, g' (v k) (v k) ≠ 0 := fun k h0 => by
    have h4 : v k = 0 := hn' _ fun Y => by rw [hc k _ (hv k), h0, mul_zero, zero_mul]
    have h5 := hunit k
    rw [h4, map_zero] at h5
    exact not_isUnit_zero h5
  choose ε hε hεJ using fun k => h.complex_eq hT (isUnit_of_invertible (2 : R)).ne_zero
    (isUnit_of_invertible (3 : R)).ne_zero hstab' hsymm hginv hJinv hJ hskew hv hspan k (hvv k)
  obtain ⟨r1, r2⟩ := IsThreePart.eq_smul_of_strict_nearlyKahler h3
    (isUnit_of_invertible (2 : R)).ne_zero
    { iSup_eq := h.iSup_eq
      stable := hstab
      bracket_eq := hb
      metric := hc
      symm := hsymm
      complex := hεJ
      skew := hskew } hε hT hg hr hΛ' hn' hnk hst
  refine ⟨⟨_, r1⟩, ?_⟩
  rcases mul_self_eq_one_iff.mp (hε 0) with h6 | h6
  · left; rw [r2, h6, one_smul]
  · right; rw [r2, h6]; module

variable {L : Type*} [LieRing L] [LieAlgebra R L] {σ : L →ₗ⁅R⁆ L}

theorem isotropy_smul_add (c : R) (a b : fixed σ) (X : compl σ) :
    isotropy (c • (a + b)) X = c • (isotropy a X + isotropy b X) := Subtype.ext (by
  change ⁅c • ((a : L) + (b : L)), (X : L)⁆ = c • (⁅(a : L), (X : L)⁆ + ⁅(b : L), (X : L)⁆)
  rw [smul_lie, add_lie])

theorem isotropy_neg (a : fixed σ) (X : compl σ) : isotropy (-a) X = -isotropy a X :=
  Subtype.ext (neg_lie (a : L) (X : L))

end Abstract

/-! ## The torus of the twistor space -/

section Twistor

variable {A : Type*} [Ring A]

/-- A twistor system with a primitive cube root of unity `v` in the second corner `f A f`. For the
quaternionic `2 × 2` matrices, `w = diag(ω, 0)` and `v = diag(0, ω)`. -/
structure TwistorTorus (e f w v : A) : Prop extends Twistor e f w where
  fv : f * v = v
  vf : v * f = v
  root' : v * v + v + f = 0

namespace TwistorTorus

variable {e f w v : A} (h : TwistorTorus e f w v)
include h

theorem ww : w * w = -w - e := by rw [← sub_eq_zero, ← h.root]; abel

theorem vv : v * v = -v - f := by rw [← sub_eq_zero, ← h.root']; abel

theorem ev : e * v = 0 := by rw [← h.fv, ← mul_assoc, h.ef, zero_mul]

theorem ve : v * e = 0 := by rw [← h.vf, mul_assoc, h.fe, mul_zero]

theorem wv : w * v = 0 := by rw [← h.fv, ← mul_assoc, h.wf, zero_mul]

theorem vw : v * w = 0 := by rw [← h.vf, mul_assoc, h.fw, mul_zero]

/-- The products of two of `e, f, w, v`. -/
theorem words :
    e * e = e ∧ e * f = 0 ∧ e * w = w ∧ e * v = 0 ∧ f * e = 0 ∧ f * f = f ∧ f * w = 0 ∧
    f * v = v ∧ w * e = w ∧ w * f = 0 ∧ w * w = -w - e ∧ w * v = 0 ∧ v * e = 0 ∧ v * f = v ∧
    v * w = 0 ∧ v * v = -v - f :=
  ⟨h.ee, h.ef, h.ew, h.ev, h.fe, h.ff, h.fw, h.fv, h.we, h.wf, h.ww, h.wv, h.ve, h.vf, h.vw, h.vv⟩

/-- The products of two of `e, f, w, v` in front of a factor `z`. -/
theorem words_assoc (z : A) :
    e * (e * z) = e * z ∧ e * (f * z) = 0 ∧ e * (w * z) = w * z ∧ e * (v * z) = 0 ∧
    f * (e * z) = 0 ∧ f * (f * z) = f * z ∧ f * (w * z) = 0 ∧ f * (v * z) = v * z ∧
    w * (e * z) = w * z ∧ w * (f * z) = 0 ∧ w * (w * z) = (-w - e) * z ∧ w * (v * z) = 0 ∧
    v * (e * z) = 0 ∧ v * (f * z) = v * z ∧ v * (w * z) = 0 ∧ v * (v * z) = (-v - f) * z := by
  simp only [← mul_assoc, h.words, zero_mul, and_self]

/-- Two elements with the same four corners are equal. -/
theorem ext_corner {x y : A} (h1 : e * (x * e) = e * (y * e)) (h2 : e * (x * f) = e * (y * f))
    (h3 : f * (x * e) = f * (y * e)) (h4 : f * (x * f) = f * (y * f)) : x = y := by
  rw [h.decomp x, h.decomp y]
  simp only [mul_assoc, h1, h2, h3, h4]

variable (R : Type*) [CommRing R] [Algebra R A] [StarRing A] [Star R] [TrivialStar R]
  [StarModule R A] [Invertible (3 : R)] (hf : star f = f) (hw : star w = w * w)
  (hv : star v = v * v)

/-- The three parts of `𝔪`. -/
def part (k : Fin 3) : Submodule R (compl (skewConj R h.unit (h.star_unit hf hw))) where
  carrier := {X | ![e * (((X : skew R A) : A) * f) = 0,
    e * (((X : skew R A) : A) * e) = 0 ∧
      w * (((X : skew R A) : A) * f) = e * (((X : skew R A) : A) * v),
    e * (((X : skew R A) : A) * e) = 0 ∧
      w * (((X : skew R A) : A) * f) = e * (((X : skew R A) : A) * (v * v))] k}
  add_mem' {X Y} hX hY := by
    have hc : (((X + Y : compl (skewConj R h.unit (h.star_unit hf hw))) : skew R A) : A) =
      ((X : skew R A) : A) + ((Y : skew R A) : A) := rfl
    fin_cases k
    · change _ = _ at hX; change _ = _ at hY; change _ = _
      rw [hc, add_mul, mul_add, hX, hY, add_zero]
    all_goals
      change _ ∧ _ at hX; change _ ∧ _ at hY; change _ ∧ _
      simp only [hc, add_mul, mul_add, hX.1, hX.2, hY.1, hY.2, add_zero, true_and]
  zero_mem' := by
    fin_cases k
    · change e * ((0 : A) * f) = 0; simp
    · change e * ((0 : A) * e) = 0 ∧ w * ((0 : A) * f) = e * ((0 : A) * v); simp
    · change e * ((0 : A) * e) = 0 ∧ w * ((0 : A) * f) = e * ((0 : A) * (v * v)); simp
  smul_mem' c X hX := by
    have hc : (((c • X : compl (skewConj R h.unit (h.star_unit hf hw))) : skew R A) : A) =
      c • ((X : skew R A) : A) := rfl
    fin_cases k
    · change _ = _ at hX; change _ = _
      rw [hc, smul_mul_assoc, mul_smul_comm, hX, smul_zero]
    all_goals
      change _ ∧ _ at hX; change _ ∧ _
      simp only [hc, smul_mul_assoc, mul_smul_comm, hX.1, hX.2, smul_zero, true_and]

variable {R}

omit [Invertible (3 : R)] in
theorem mem_part_zero {X : compl (skewConj R h.unit (h.star_unit hf hw))} :
    X ∈ h.part R hf hw 0 ↔ e * (((X : skew R A) : A) * f) = 0 := Iff.rfl

omit [Invertible (3 : R)] in
theorem mem_part_one {X : compl (skewConj R h.unit (h.star_unit hf hw))} :
    X ∈ h.part R hf hw 1 ↔ e * (((X : skew R A) : A) * e) = 0 ∧
      w * (((X : skew R A) : A) * f) = e * (((X : skew R A) : A) * v) := Iff.rfl

omit [Invertible (3 : R)] in
theorem mem_part_two {X : compl (skewConj R h.unit (h.star_unit hf hw))} :
    X ∈ h.part R hf hw 2 ↔ e * (((X : skew R A) : A) * e) = 0 ∧
      w * (((X : skew R A) : A) * f) = e * (((X : skew R A) : A) * (v * v)) := Iff.rfl

omit [StarRing A] [Star R] [TrivialStar R] [StarModule R A] in
include R in
variable (R) in
/-- On the first corner of `𝔪`, left multiplication by `w` is right multiplication by `w²`. -/
theorem corner_eq {x : A} (hx : e * x * e + w * x * (w * w) + w * w * x * w = 0) :
    w * (x * e) = -(e * (x * w)) - e * (x * e) := by
  have h1 := congrArg (· * w) hx
  simp only [h.ww, mul_assoc, add_mul, mul_sub, sub_mul, neg_mul, mul_neg, h.ew, zero_mul] at hx h1
  have h2 : (3 : R) • (w * (x * e) + e * (x * w) + e * (x * e)) = 0 := by
    linear_combination (norm := module) hx + (2 : R) • h1
  have h3 := (isUnit_of_invertible (3 : R)).smul_eq_zero.mp h2
  rw [← sub_eq_zero, ← h3]; abel

/-- The rules for the words `a x b` with `x` in `𝔪`. -/
theorem compl_rules (X : compl (skewConj R h.unit (h.star_unit hf hw))) :
    f * (((X : skew R A) : A) * f) = 0 ∧
      w * (((X : skew R A) : A) * e) =
        -(e * (((X : skew R A) : A) * w)) - e * (((X : skew R A) : A) * e) := by
  obtain ⟨h1, h2⟩ := (h.mem_compl_iff R).mp ((mem_compl_skewConj _).mp X.2)
  exact ⟨by rw [← mul_assoc, h1], h.corner_eq R h2⟩

include hf in
theorem star_e : star e = e := by
  have h1 : e = 1 - f := by rw [← h.sum_eq, add_sub_cancel_right]
  rw [h1, star_sub, star_one, hf]

omit h [StarRing A] in
/-- A left factor in a product `a (b z)`. -/
theorem assoc_rule {a b c : A} (h : a * b = c) (z : A) : a * (b * z) = c * z := by
  rw [← mul_assoc, h]

omit [StarRing A] in
/-- The words `a x b` with `x` in the second corner of `𝔪` vanish. -/
theorem corner_ff {x : A} (h1 : f * (x * f) = 0) :
    f * (x * v) = 0 ∧ v * (x * f) = 0 ∧ v * (x * v) = 0 := by
  have h2 : f * (x * v) = 0 := by rw [← h.fv, ← mul_assoc x, ← mul_assoc, h1, zero_mul]
  refine ⟨h2, ?_, ?_⟩
  · simpa only [← mul_assoc, h.vf, mul_zero] using congrArg (v * ·) h1
  · simpa only [← mul_assoc, h.vf, mul_zero] using congrArg (v * ·) h2

omit [StarRing A] in
theorem corner_ww {x : A} (h1 : w * (x * e) = -(e * (x * w)) - e * (x * e)) :
    w * (x * w) = e * (x * e) := by
  have h2 := congrArg (· * w) h1
  simp only [sub_mul, neg_mul, mul_assoc, h.ew, h.ww, mul_sub, mul_neg] at h2
  rw [h2]; abel

/-- The words `a x b` for `x` in the first part. -/
structure PartZero (e f w v x : A) : Prop where
  exf : e * (x * f) = 0
  exv : e * (x * v) = 0
  wxf : w * (x * f) = 0
  wxv : w * (x * v) = 0
  fxe : f * (x * e) = 0
  fxw : f * (x * w) = 0
  vxe : v * (x * e) = 0
  vxw : v * (x * w) = 0
  fxf : f * (x * f) = 0
  fxv : f * (x * v) = 0
  vxf : v * (x * f) = 0
  vxv : v * (x * v) = 0
  wxe : w * (x * e) = -(e * (x * w)) - e * (x * e)
  wxw : w * (x * w) = e * (x * e)

/-- The words `a x b` for `x` in the second part, where `w x f = e x v`. -/
structure PartOne (e f w v x : A) : Prop where
  exe : e * (x * e) = 0
  exw : e * (x * w) = 0
  wxe : w * (x * e) = 0
  wxw : w * (x * w) = 0
  fxf : f * (x * f) = 0
  fxv : f * (x * v) = 0
  vxf : v * (x * f) = 0
  vxv : v * (x * v) = 0
  wxf : w * (x * f) = e * (x * v)
  wxv : w * (x * v) = -(e * (x * v)) - e * (x * f)
  fxw : f * (x * w) = v * (x * e)
  vxw : v * (x * w) = -(v * (x * e)) - f * (x * e)

/-- The words `a x b` for `x` in the third part, where `w x f = e x v²`. -/
structure PartTwo (e f w v x : A) : Prop where
  exe : e * (x * e) = 0
  exw : e * (x * w) = 0
  wxe : w * (x * e) = 0
  wxw : w * (x * w) = 0
  fxf : f * (x * f) = 0
  fxv : f * (x * v) = 0
  vxf : v * (x * f) = 0
  vxv : v * (x * v) = 0
  wxf : w * (x * f) = -(e * (x * v)) - e * (x * f)
  wxv : w * (x * v) = e * (x * f)
  fxw : f * (x * w) = -(v * (x * e)) - f * (x * e)
  vxw : v * (x * w) = f * (x * e)

/-- The rules for the first part. -/
theorem rules_zero {X : compl (skewConj R h.unit (h.star_unit hf hw))}
    (hX : X ∈ h.part R hf hw 0) : PartZero e f w v ((X : skew R A) : A) := by
  obtain ⟨a1, a2⟩ := h.compl_rules hf hw X
  have hs := mem_skew.mp (X : skew R A).2
  replace hX : e * (((X : skew R A) : A) * f) = 0 := hX
  generalize ((X : skew R A) : A) = x at *
  have h1 : e * (x * v) = 0 := by rw [← h.fv, ← mul_assoc x, ← mul_assoc, hX, zero_mul]
  have h2 : f * (x * e) = 0 := by
    have h3 := congrArg star hX
    rw [star_mul, star_mul, hs, hf, h.star_e hf, star_zero, mul_neg, neg_mul, neg_eq_zero,
      mul_assoc] at h3
    exact h3
  have h3 : f * (x * w) = 0 := by rw [← h.ew, ← mul_assoc x, ← mul_assoc, h2, zero_mul]
  have hl : ∀ y, e * y = 0 → w * y = 0 := fun y hy => by
    simpa only [← mul_assoc, h.we, mul_zero] using congrArg (w * ·) hy
  have hl' : ∀ y, f * y = 0 → v * y = 0 := fun y hy => by
    simpa only [← mul_assoc, h.vf, mul_zero] using congrArg (v * ·) hy
  obtain ⟨a3, a4, a5⟩ := h.corner_ff a1
  exact ⟨hX, h1, hl _ hX, hl _ h1, h2, h3, hl' _ h2, hl' _ h3, a1, a3, a4, a5, a2, h.corner_ww a2⟩

omit [StarRing A] [Star R] [TrivialStar R] [StarModule R A] [Algebra R A] [Invertible (3 : R)] in
theorem corner_ee {x : A} (h1 : e * (x * e) = 0) :
    e * (x * w) = 0 ∧ w * (x * e) = 0 ∧ w * (x * w) = 0 := by
  have h2 : e * (x * w) = 0 := by rw [← h.ew, ← mul_assoc x, ← mul_assoc, h1, zero_mul]
  refine ⟨h2, ?_, ?_⟩
  · simpa only [← mul_assoc, h.we, mul_zero] using congrArg (w * ·) h1
  · simpa only [← mul_assoc, h.we, mul_zero] using congrArg (w * ·) h2

include hv in
/-- The rules for the second part. -/
theorem rules_one {X : compl (skewConj R h.unit (h.star_unit hf hw))}
    (hX : X ∈ h.part R hf hw 1) : PartOne e f w v ((X : skew R A) : A) := by
  obtain ⟨a1, -⟩ := h.compl_rules hf hw X
  have hs := mem_skew.mp (X : skew R A).2
  obtain ⟨c1, h1⟩ := (h.mem_part_one hf hw).mp hX
  generalize ((X : skew R A) : A) = x at *
  have h2 : w * (x * v) = e * (x * (v * v)) := by
    have h3 := congrArg (· * v) h1
    simpa only [mul_assoc, h.fv] using h3
  have h3 : f * (x * (w * w)) = v * v * (x * e) := by
    have h4 := congrArg star h1
    simp only [star_mul, hs, hf, hw, hv, h.star_e hf, mul_neg, neg_mul, neg_inj, mul_assoc] at h4
    rw [mul_assoc]; exact h4
  have h4 : f * (x * w) = v * (x * e) := by
    simp only [h.ww, h.vv, mul_sub, mul_neg, sub_mul, neg_mul] at h3
    rw [← neg_inj, ← sub_left_inj, h3]
  obtain ⟨a3, a4, a5⟩ := h.corner_ff a1
  obtain ⟨c2, c3, c4⟩ := h.corner_ee c1
  refine ⟨c1, c2, c3, c4, a1, a3, a4, a5, h1, by rw [h2, h.vv]; simp only [mul_sub, mul_neg], h4,
    ?_⟩
  have h5 := congrArg (v * ·) h4
  simp only [← mul_assoc, h.vf, h.vv] at h5
  simp only [mul_assoc, sub_mul, neg_mul] at h5
  exact h5

include hv in
/-- The rules for the third part. -/
theorem rules_two {X : compl (skewConj R h.unit (h.star_unit hf hw))}
    (hX : X ∈ h.part R hf hw 2) : PartTwo e f w v ((X : skew R A) : A) := by
  obtain ⟨a1, -⟩ := h.compl_rules hf hw X
  have hs := mem_skew.mp (X : skew R A).2
  obtain ⟨c1, h1⟩ := (h.mem_part_two hf hw).mp hX
  generalize ((X : skew R A) : A) = x at *
  have h2 : w * (x * f) = -(e * (x * v)) - e * (x * f) := by
    rw [h1, h.vv]; simp only [mul_sub, mul_neg]
  have h3 : w * (x * v) = e * (x * f) := by
    have h3 := congrArg (· * v) h2
    simp only [mul_assoc, sub_mul, neg_mul, h.fv, h.vv, mul_sub, mul_neg] at h3
    rw [h3]; abel
  have h4 : f * (x * (w * w)) = v * (x * e) := by
    have h5 := congrArg star h1
    simp only [star_mul, hs, hf, hw, hv, h.star_e hf, mul_neg, neg_mul, neg_inj, mul_assoc] at h5
    rw [h5]
    simp only [assoc_rule h.vv, assoc_rule h.vf, sub_mul, neg_mul, mul_sub, mul_neg]
    abel
  have h5 : f * (x * w) = -(v * (x * e)) - f * (x * e) := by
    rw [← h4, h.ww]; simp only [mul_sub, mul_neg]; abel
  obtain ⟨a3, a4, a5⟩ := h.corner_ff a1
  obtain ⟨c2, c3, c4⟩ := h.corner_ee c1
  refine ⟨c1, c2, c3, c4, a1, a3, a4, a5, h2, h3, h5, ?_⟩
  have h6 := congrArg (v * ·) h5
  simp only [mul_sub, mul_neg, ← mul_assoc, h.vf, h.vv] at h6
  simp only [mul_assoc, sub_mul, neg_mul] at h6
  rw [h6]; abel

omit [StarRing A] [Star R] [TrivialStar R] [StarModule R A] [Invertible (3 : R)] in
/-- The action of the generators on the first part, in the ring `A`. -/
theorem act_zero {x : A} (hx : PartZero e f w v x) :
    (w - w * w) * x - x * (w - w * w) =
        -((2 : R) • ((2 : R) • ((w + f) * x * (w * w + f)) + x)) ∧
      (v - v * v) * x - x * (v - v * v) = 0 := by
  constructor <;> refine h.ext_corner ?_ ?_ ?_ ?_ <;>
  simp only [h.words, h.words_assoc, hx.exf, hx.exv, hx.wxf, hx.fxe, hx.fxw, hx.vxe,
    hx.fxf, hx.fxv, hx.vxf, hx.wxe, hx.wxw, mul_add, add_mul, mul_sub, sub_mul,
    mul_neg, neg_mul, mul_assoc, mul_smul_comm, smul_mul_assoc, mul_zero, zero_mul] <;> module

omit [StarRing A] [Star R] [TrivialStar R] [StarModule R A] [Invertible (3 : R)] in
/-- The action of the generators on the second part, in the ring `A`. -/
theorem act_one {x : A} (hx : PartOne e f w v x) :
    (w - w * w) * x - x * (w - w * w) = (2 : R) • ((w + f) * x * (w * w + f)) + x ∧
      (v - v * v) * x - x * (v - v * v) = -((2 : R) • ((w + f) * x * (w * w + f)) + x) := by
  constructor <;> refine h.ext_corner ?_ ?_ ?_ ?_ <;>
  simp only [h.words, h.words_assoc, hx.exe, hx.exw, hx.wxe, hx.wxw, hx.fxf, hx.fxv, hx.vxf,
    hx.wxf, hx.fxw, mul_add, add_mul, mul_sub, sub_mul,
    mul_neg, neg_mul, mul_assoc, mul_smul_comm, smul_mul_assoc, mul_zero, zero_mul] <;> module

omit [StarRing A] [Star R] [TrivialStar R] [StarModule R A] [Invertible (3 : R)] in
/-- The action of the generators on the third part, in the ring `A`. -/
theorem act_two {x : A} (hx : PartTwo e f w v x) :
    (w - w * w) * x - x * (w - w * w) = (2 : R) • ((w + f) * x * (w * w + f)) + x ∧
      (v - v * v) * x - x * (v - v * v) = (2 : R) • ((w + f) * x * (w * w + f)) + x := by
  constructor <;> refine h.ext_corner ?_ ?_ ?_ ?_ <;>
  simp only [h.words, h.words_assoc, hx.exe, hx.exw, hx.wxe, hx.wxw, hx.fxf, hx.fxv, hx.vxf,
    hx.wxf, hx.fxw, mul_add, add_mul, mul_sub, sub_mul,
    mul_neg, neg_mul, mul_assoc, mul_smul_comm, smul_mul_assoc, mul_zero, zero_mul] <;> module

omit [StarRing A] in
/-- Insert `1 = e + f` between two factors. -/
theorem insert_one (a x y b : A) :
    a * (x * (y * b)) = a * (x * (e * (y * b))) + a * (x * (f * (y * b))) := by
  rw [← mul_add, ← mul_add, ← add_mul, h.sum_eq, one_mul]

omit [StarRing A] in
/-- A product of two elements of the same part preserves the two corners and commutes with `w`. -/
theorem mul_part {x y : A} (hxy : PartZero e f w v x ∧ PartZero e f w v y ∨
    PartOne e f w v x ∧ PartOne e f w v y ∨ PartTwo e f w v x ∧ PartTwo e f w v y) :
    e * (x * (y * f)) = 0 ∧ f * (x * (y * e)) = 0 ∧ w * (x * (y * e)) = e * (x * (y * w)) := by
  have ha : ∀ {a b c : A} (_ : a * (x * b) = c) (z : A), a * (x * (b * z)) = c * z :=
    fun h1 z => by rw [← h1]; simp only [mul_assoc]
  rw [h.insert_one e x y f, h.insert_one f x y e, h.insert_one w x y e, h.insert_one e x y w]
  rcases hxy with ⟨hx, hy⟩ | ⟨hx, hy⟩ | ⟨hx, hy⟩
  · rw [ha hx.wxe, ha hx.wxf]
    simp only [hy.exf, hy.fxf, hy.fxw, ha hx.fxe, hy.fxe, sub_mul, neg_mul, mul_assoc,
      hy.wxe, mul_sub, mul_neg,
      mul_zero, zero_mul, add_zero, true_and]
    abel
  · rw [ha hx.wxe, ha hx.wxf]
    simp only [hy.exe, hy.exw, hy.fxf, hy.fxw, ha hx.exe, ha hx.fxf, mul_assoc, mul_zero, zero_mul,
      add_zero, true_and]
  · rw [ha hx.wxe, ha hx.wxf]
    simp only [hy.exe, hy.exw, hy.fxf, hy.fxw, ha hx.exe, ha hx.fxf, mul_assoc, sub_mul, neg_mul,
      mul_sub, mul_neg, mul_zero, zero_mul, zero_add, add_zero, true_and]

/-! ### The two generators of the torus -/

omit h [Invertible (3 : R)] in
theorem theta_mem {u : A} (hu : star u = u * u) (hu3 : u * u * (u * u) = u) :
    u - u * u ∈ skew R A := by
  rw [mem_skew, star_sub, star_mul, hu, hu3, neg_sub]

/-- The generator `w - w²`. -/
def thetaW : fixed (skewConj R h.unit (h.star_unit hf hw)) :=
  ⟨⟨w - w * w, theta_mem hw (by rw [mul_assoc, h.cube, h.we])⟩, by
    rw [mem_fixed_skewConj, h.mem_fixed_iff R]
    change e * (w - w * w) * f = 0 ∧ f * (w - w * w) * e = 0 ∧
      w * (w - w * w) * e = e * (w - w * w) * w
    simp only [mul_sub, sub_mul, mul_assoc, h.wf, h.we, h.fw, assoc_rule h.fw, assoc_rule h.ew,
      mul_zero, zero_mul, sub_self, and_self]⟩

/-- The generator `v - v²`. -/
def thetaV : fixed (skewConj R h.unit (h.star_unit hf hw)) :=
  ⟨⟨v - v * v, theta_mem hv (by
      simp only [h.vv, mul_sub, sub_mul, mul_neg, neg_mul, h.vf, h.fv, h.ff]; abel)⟩, by
    rw [mem_fixed_skewConj, h.mem_fixed_iff R]
    change e * (v - v * v) * f = 0 ∧ f * (v - v * v) * e = 0 ∧
      w * (v - v * v) * e = e * (v - v * v) * w
    simp only [mul_sub, sub_mul, mul_assoc, h.ve, assoc_rule h.ev, assoc_rule h.wv, mul_zero,
      zero_mul, sub_self, and_self]⟩

theorem coe_thetaW (X : compl (skewConj R h.unit (h.star_unit hf hw))) :
    ((isotropy (h.thetaW hf hw) X : skew R A) : A) =
      (w - w * w) * ((X : skew R A) : A) - ((X : skew R A) : A) * (w - w * w) := rfl

theorem coe_thetaV (X : compl (skewConj R h.unit (h.star_unit hf hw))) :
    ((isotropy (h.thetaV hf hw hv) X : skew R A) : A) =
      (v - v * v) * ((X : skew R A) : A) - ((X : skew R A) : A) * (v - v * v) := rfl

variable (hσ : ∀ x, skewConj R h.unit (h.star_unit hf hw)
      (skewConj R h.unit (h.star_unit hf hw) (skewConj R h.unit (h.star_unit hf hw) x)) = x)

omit [Invertible (3 : R)] in
theorem coe_twice (X : compl (skewConj R h.unit (h.star_unit hf hw))) :
    ((twice (shiftCompl hσ) X : skew R A) : A) =
      (2 : R) • ((w + f) * ((X : skew R A) : A) * (w * w + f)) + ((X : skew R A) : A) := rfl

/-- The three elements of the torus: `v² - v`, `(w - w² + v - v²) / 2`, `(v - v² - w + w²) / 2`. -/
def torus [Invertible (2 : R)] : Fin 3 → fixed (skewConj R h.unit (h.star_unit hf hw)) :=
  ![-h.thetaV hf hw hv, ⅟(2 : R) • (h.thetaW hf hw + h.thetaV hf hw hv),
    ⅟(2 : R) • (h.thetaV hf hw hv - h.thetaW hf hw)]

theorem torus_zero [Invertible (2 : R)] :
    h.torus (R := R) hf hw hv 0 = -h.thetaV hf hw hv := rfl

theorem torus_one [Invertible (2 : R)] : h.torus (R := R) hf hw hv 1 =
    ⅟(2 : R) • (h.thetaW hf hw + h.thetaV hf hw hv) := rfl

theorem torus_two [Invertible (2 : R)] : h.torus (R := R) hf hw hv 2 =
    ⅟(2 : R) • (h.thetaV hf hw hv - h.thetaW hf hw) := rfl

include hv in
theorem shift_mem_part {k : Fin 3} {X : compl (skewConj R h.unit (h.star_unit hf hw))}
    (hX : X ∈ h.part R hf hw k) : shiftCompl hσ X ∈ h.part R hf hw k := by
  have hc : ((shiftCompl hσ X : skew R A) : A) = (w + f) * ((X : skew R A) : A) * (w * w + f) := rfl
  fin_cases k
  · have hx := h.rules_zero hf hw hX
    change e * (((shiftCompl hσ X : skew R A) : A) * f) = 0
    rw [hc]
    generalize ((X : skew R A) : A) = x at hx
    simp only [h.words, mul_add, add_mul, mul_sub, sub_mul, mul_neg, neg_mul,
      mul_assoc, hx.wxf, hx.fxf, mul_zero, add_zero, neg_zero, sub_zero]
  · have hx := h.rules_one hf hw hv hX
    change e * (((shiftCompl hσ X : skew R A) : A) * e) = 0 ∧
      w * (((shiftCompl hσ X : skew R A) : A) * f) = e * (((shiftCompl hσ X : skew R A) : A) * v)
    rw [hc]
    generalize ((X : skew R A) : A) = x at hx
    constructor <;>
    simp only [h.words, h.words_assoc, mul_add, add_mul, mul_sub, sub_mul, mul_neg, neg_mul,
      mul_assoc, hx.wxe, hx.wxw, hx.wxf, hx.wxv, mul_zero, add_zero,
      neg_zero, sub_zero, zero_add]
  · have hx := h.rules_two hf hw hv hX
    change e * (((shiftCompl hσ X : skew R A) : A) * e) = 0 ∧
      w * (((shiftCompl hσ X : skew R A) : A) * f) =
        e * (((shiftCompl hσ X : skew R A) : A) * (v * v))
    rw [hc]
    generalize ((X : skew R A) : A) = x at hx
    constructor <;>
    simp only [h.words, h.words_assoc, mul_add, add_mul, mul_sub, sub_mul, mul_neg, neg_mul,
      mul_assoc, hx.wxe, hx.wxw, hx.wxf, hx.wxv, mul_zero, add_zero,
      neg_zero, sub_zero, zero_add]
    abel

include hv in
/-- The bracket of a part with itself is `0` in `𝔪`. -/
theorem bracket_part {k : Fin 3} {X Y : compl (skewConj R h.unit (h.star_unit hf hw))}
    (hX : X ∈ h.part R hf hw k) (hY : Y ∈ h.part R hf hw k) : bracket hσ X Y = 0 := by
  have key : ∀ X Y : compl (skewConj R h.unit (h.star_unit hf hw)), X ∈ h.part R hf hw k →
      Y ∈ h.part R hf hw k →
      PartZero e f w v ((X : skew R A) : A) ∧ PartZero e f w v ((Y : skew R A) : A) ∨
      PartOne e f w v ((X : skew R A) : A) ∧ PartOne e f w v ((Y : skew R A) : A) ∨
      PartTwo e f w v ((X : skew R A) : A) ∧ PartTwo e f w v ((Y : skew R A) : A) := by
    intro X Y hX hY
    fin_cases k
    · exact Or.inl ⟨h.rules_zero hf hw hX, h.rules_zero hf hw hY⟩
    · exact Or.inr (Or.inl ⟨h.rules_one hf hw hv hX, h.rules_one hf hw hv hY⟩)
    · exact Or.inr (Or.inr ⟨h.rules_two hf hw hv hX, h.rules_two hf hw hv hY⟩)
  obtain ⟨a1, a2, a3⟩ := h.mul_part (key X Y hX hY)
  obtain ⟨b1, b2, b3⟩ := h.mul_part (key Y X hY hX)
  rw [bracket_apply, proj_eq_zero_iff, mem_fixed_skewConj, h.mem_fixed_iff R,
    LieSubalgebra.coe_bracket, Ring.lie_def]
  generalize ((X : skew R A) : A) = x at *
  generalize ((Y : skew R A) : A) = y at *
  simp only [mul_sub, sub_mul, mul_assoc, a1, a2, a3, b1, b2, b3, sub_self, and_self]

/-- The element `y - y*` of `𝔪`, for `y` in the corner `e A f`. -/
def offDiag {y : A} (h1 : e * y = y) (h2 : y * f = y) :
    compl (skewConj R h.unit (h.star_unit hf hw)) :=
  ⟨⟨y - star y, sub_star_mem_skew y⟩, by
    rw [mem_compl_skewConj, h.mem_compl_iff R]
    change f * (y - star y) * f = 0 ∧ e * (y - star y) * e + w * (y - star y) * (w * w) +
      w * w * (y - star y) * w = 0
    have h3 : f * star y = star y := by
      have := congrArg star h2; rwa [star_mul, hf] at this
    have h4 : star y * e = star y := by
      have := congrArg star h1; rwa [star_mul, h.star_e hf] at this
    have h5 : f * y = 0 := by rw [← h1, ← mul_assoc, h.fe, zero_mul]
    have h6 : star y * f = 0 := by rw [← h4, mul_assoc, h.ef, mul_zero]
    have h7 : y * w = 0 := by rw [← h2, mul_assoc, h.fw, mul_zero]
    have h8 : w * star y = 0 := by rw [← h3, ← mul_assoc, h.wf, zero_mul]
    have h9 : y * e = 0 := by rw [← h2, mul_assoc, h.fe, mul_zero]
    have h10 : e * star y = 0 := by rw [← h3, ← mul_assoc, h.ef, zero_mul]
    simp only [mul_sub, sub_mul, mul_assoc, h5, h6, h8, h10, assoc_rule h7, h7, h9, mul_zero,
      zero_mul, sub_self, add_zero, and_self]⟩

theorem coe_offDiag {y : A} (h1 : e * y = y) (h2 : y * f = y) :
    ((h.offDiag hf hw (R := R) h1 h2 : skew R A) : A) = y - star y := rfl

include hf in
/-- The corners of `y - y*`. -/
theorem offDiag_corners {y : A} (h1 : e * y = y) (h2 : y * f = y) :
    star y * e = star y ∧ e * star y = 0 ∧ star y * f = 0 ∧ w * star y = 0 ∧ e * star y = 0 := by
  have h3 : f * star y = star y := by
    have := congrArg star h2; rwa [star_mul, hf] at this
  have h4 : star y * e = star y := by
    have := congrArg star h1; rwa [star_mul, h.star_e hf] at this
  have h5 : e * star y = 0 := by rw [← h3, ← mul_assoc, h.ef, zero_mul]
  exact ⟨h4, h5, by rw [← h4, mul_assoc, h.ef, mul_zero],
    by rw [← h3, ← mul_assoc, h.wf, zero_mul], h5⟩

/-- `𝔪` is the sum of the three parts. -/
theorem exists_sum (X : compl (skewConj R h.unit (h.star_unit hf hw))) :
    ∃ x : Fin 3 → compl (skewConj R h.unit (h.star_unit hf hw)),
      (∀ k, x k ∈ h.part R hf hw k) ∧ X = x 0 + x 1 + x 2 := by
  -- the two eigenvectors in the corner `e A f`
  let x : A := ((X : skew R A) : A)
  let y : A := ⅟(3 : R) • (e * (x * f) - (2 : R) • (w * (x * v)) - w * (x * f) - e * (x * v))
  let z : A := ⅟(3 : R) • ((2 : R) • (e * (x * f)) + (2 : R) • (w * (x * v)) + w * (x * f) +
    e * (x * v))
  have hyz : e * (x * f) = y + z := by
    calc e * (x * f) = (⅟(3 : R) * 3) • (e * (x * f)) := by rw [invOf_mul_self, one_smul]
      _ = y + z := by simp only [y, z]; module
  have y1 : e * y = y := by
    simp only [y, mul_smul_comm, mul_sub, h.words_assoc]
  have y2 : y * f = y := by
    simp only [y, smul_mul_assoc, sub_mul, mul_assoc, h.words]
  have z1 : e * z = z := by
    simp only [z, mul_smul_comm, mul_add, h.words_assoc]
  have z2 : z * f = z := by
    simp only [z, smul_mul_assoc, add_mul, mul_assoc, h.words]
  have y3 : w * y = y * v := by
    simp only [y, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_assoc, h.words,
      h.words_assoc, neg_mul, mul_neg]
    module
  have z3 : w * z = z * (v * v) := by
    simp only [z, mul_smul_comm, smul_mul_assoc, mul_add, add_mul, mul_sub, sub_mul, mul_assoc,
      h.words, h.words_assoc, neg_mul, mul_neg]
    module
  obtain ⟨a1, a2, a3, a4, a5⟩ := h.offDiag_corners hf y1 y2
  obtain ⟨b1, b2, b3, b4, b5⟩ := h.offDiag_corners hf z1 z2
  have y4 : y * e = 0 := by rw [← y2, mul_assoc, h.fe, mul_zero]
  have z4 : z * e = 0 := by rw [← z2, mul_assoc, h.fe, mul_zero]
  have a6 : ∀ t, star y * (v * t) = 0 := fun t => by
    rw [← a1, mul_assoc, assoc_rule h.ev, zero_mul, mul_zero]
  have b6 : ∀ t, star z * (v * t) = 0 := fun t => by
    rw [← b1, mul_assoc, assoc_rule h.ev, zero_mul, mul_zero]
  let Y := h.offDiag hf hw (R := R) y1 y2
  let Z := h.offDiag hf hw (R := R) z1 z2
  refine ⟨![X - Y - Z, Y, Z], fun k => ?_, by
    change X = X - Y - Z + Y + Z; abel⟩
  fin_cases k
  · change e * ((x - (y - star y) - (z - star z)) * f) = 0
    simp only [sub_mul, mul_sub, y2, z2, a3, b3, y1, z1, mul_zero, hyz]
    abel
  · change e * ((y - star y) * e) = 0 ∧ w * ((y - star y) * f) = e * ((y - star y) * v)
    have a7 : star y * v = 0 := by simpa only [h.vf] using a6 f
    simp only [sub_mul, mul_sub, y4, a1, a2, a3, y2, a7, y3, ← mul_assoc, y1, mul_zero, sub_zero,
      and_self]
  · change e * ((z - star z) * e) = 0 ∧ w * ((z - star z) * f) = e * ((z - star z) * (v * v))
    have b7 := b6 v
    rw [sub_mul, sub_mul, sub_mul, b7, z4, b1, b3, z2, sub_zero, sub_zero, z3, ← mul_assoc e, z1,
      zero_sub, mul_neg, b2, neg_zero]
    exact ⟨rfl, rfl⟩

/-! The action of the two generators on the three parts of `𝔪`. -/

theorem isotropy_zero {X : compl (skewConj R h.unit (h.star_unit hf hw))}
    (hX : X ∈ h.part R hf hw 0) :
    isotropy (h.thetaW hf hw) X = -((2 : R) • twice (shiftCompl hσ) X) ∧
      isotropy (h.thetaV hf hw hv) X = 0 := by
  obtain ⟨a1, a2⟩ := h.act_zero (R := R) (h.rules_zero hf hw hX)
  constructor
  · refine Subtype.ext (Subtype.ext ?_)
    rw [coe_thetaW]
    change _ = -((2 : R) • ((twice (shiftCompl hσ) X : skew R A) : A))
    rw [h.coe_twice hf hw hσ]
    exact a1
  · refine Subtype.ext (Subtype.ext ?_)
    rw [coe_thetaV]
    change _ = (0 : A)
    exact a2

theorem isotropy_one {X : compl (skewConj R h.unit (h.star_unit hf hw))}
    (hX : X ∈ h.part R hf hw 1) : isotropy (h.thetaW hf hw) X = twice (shiftCompl hσ) X ∧
      isotropy (h.thetaV hf hw hv) X = -twice (shiftCompl hσ) X := by
  obtain ⟨a1, a2⟩ := h.act_one (R := R) (h.rules_one hf hw hv hX)
  constructor
  · refine Subtype.ext (Subtype.ext ?_)
    rw [coe_thetaW]
    rw [h.coe_twice hf hw hσ]
    exact a1
  · refine Subtype.ext (Subtype.ext ?_)
    rw [coe_thetaV]
    change _ = -((twice (shiftCompl hσ) X : skew R A) : A)
    rw [h.coe_twice hf hw hσ]
    exact a2

theorem isotropy_two {X : compl (skewConj R h.unit (h.star_unit hf hw))}
    (hX : X ∈ h.part R hf hw 2) : isotropy (h.thetaW hf hw) X = twice (shiftCompl hσ) X ∧
      isotropy (h.thetaV hf hw hv) X = twice (shiftCompl hσ) X := by
  obtain ⟨a1, a2⟩ := h.act_two (R := R) (h.rules_two hf hw hv hX)
  constructor
  · refine Subtype.ext (Subtype.ext ?_)
    rw [coe_thetaW]
    rw [h.coe_twice hf hw hσ]
    exact a1
  · refine Subtype.ext (Subtype.ext ?_)
    rw [coe_thetaV]
    rw [h.coe_twice hf hw hσ]
    exact a2

/-- **The torus separates the three parts.** -/
theorem torusParts [Invertible (2 : R)] : TorusParts (shiftCompl hσ) (h.part R hf hw)
    fun k => isotropy (h.torus hf hw hv k) := by
  have hhalf : ∀ Y : compl (skewConj R h.unit (h.star_unit hf hw)),
      ⅟(2 : R) • ((2 : R) • Y) = Y := fun Y => by rw [smul_smul, invOf_mul_self, one_smul]
  have h1 : ∀ X, isotropy (h.torus hf hw hv 0) X = -isotropy (h.thetaV hf hw hv) X :=
    fun X => by
      rw [h.torus_zero (R := R) hf hw hv, isotropy_neg]
  have h2 : ∀ X, isotropy (h.torus hf hw hv 1) X =
      ⅟(2 : R) • (isotropy (h.thetaW hf hw) X + isotropy (h.thetaV hf hw hv) X) :=
    fun X => by
      rw [h.torus_one (R := R) hf hw hv, isotropy_smul_add]
  have h3 : ∀ X, isotropy (h.torus hf hw hv 2) X =
      ⅟(2 : R) • (isotropy (h.thetaV hf hw hv) X - isotropy (h.thetaW hf hw) X) := fun X => by
    rw [h.torus_two (R := R) hf hw hv, sub_eq_add_neg, isotropy_smul_add, isotropy_neg, ← sub_eq_add_neg]
  have p0 := fun X hX => h.isotropy_zero hf hw hv hσ (X := X) hX
  have p1 := fun X hX => h.isotropy_one hf hw hv hσ (X := X) hX
  have p2 := fun X hX => h.isotropy_two hf hw hv hσ (X := X) hX
  refine TorusParts.of_weights (torsion_bracket hσ)
    (fun k X hX => add_mem (Submodule.smul_mem _ _ (h.shift_mem_part hf hw hv hσ hX)) hX)
    (h.exists_sum hf hw) (fun k X hX => ?_) (fun k X hX => ?_) (fun k X hX => ?_)
  · fin_cases k
    · exact (h1 X).trans (by rw [(p0 X hX).2, neg_zero])
    · exact (h2 X).trans (by rw [(p1 X hX).1, (p1 X hX).2, add_neg_cancel, smul_zero])
    · exact (h3 X).trans (by rw [(p2 X hX).1, (p2 X hX).2, sub_self, smul_zero])
  · fin_cases k
    · exact (h2 X).trans (by rw [(p0 X hX).1, (p0 X hX).2, add_zero, smul_neg, hhalf])
    · refine (h3 X).trans ?_
      rw [(p1 X hX).1, (p1 X hX).2, ← neg_add', ← two_smul R, smul_neg, hhalf]
    · exact (h1 X).trans (by rw [(p2 X hX).2])
  · fin_cases k
    · exact (h3 X).trans (by rw [(p0 X hX).1, (p0 X hX).2, zero_sub, neg_neg, hhalf])
    · exact (h1 X).trans (by rw [(p1 X hX).2, neg_neg])
    · refine (h2 X).trans ?_
      rw [(p2 X hX).1, (p2 X hX).2, ← two_smul R, hhalf]

include hv in
/-- **The strict nearly Kähler structure of `Sp(2)/U(1)Sp(1)` is unique.** Let `g'` be a metric on
`𝔪` and `J'` an operator with square `-3` that is skew for `g'`, both preserved by the isotropy
algebra. If the structure is nearly Kähler and strict, then `g'` is a multiple of the trace form
and `J' = ± (2s + 1)`.

Each part is spanned by `u` and `(2s + 1) u` for one `u` whose square length is a unit. -/
theorem strict_nearlyKahler_unique [Invertible (2 : R)] [IsDomain R] {τ : A →ₗ[R] R}
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hs : ∀ x, τ (star x) = τ x)
    (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0)
    {u : Fin 3 → compl (skewConj R h.unit (h.star_unit hf hw))}
    (hu : ∀ k, u k ∈ h.part R hf hw k)
    (hspan : ∀ k, ∀ X ∈ h.part R hf hw k,
      ∃ p q : R, X = p • u k + q • twice (shiftCompl hσ) (u k))
    (hunit : ∀ k, IsUnit (traceForm R A τ (u k) (u k)))
    {g' : LinearMap.BilinForm R (compl (skewConj R h.unit (h.star_unit hf hw)))}
    {J' : compl (skewConj R h.unit (h.star_unit hf hw)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit hf hw))}
    {Λ' : compl (skewConj R h.unit (h.star_unit hf hw)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit hf hw)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit hf hw))}
    (hsymm : ∀ X Y, g' X Y = g' Y X) (hn' : ∀ X, (∀ Y, g' X Y = 0) → X = 0)
    (hginv : ∀ z X Y, g' (isotropy z X) Y = -g' X (isotropy z Y))
    (hJinv : ∀ z X, J' (isotropy z X) = isotropy z (J' X))
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' (bracket hσ) Λ') (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X))
    (hst : ∃ X Y, Λ' X (J' Y) ≠ J' (Λ' X Y)) :
    (∃ c : R, ∀ X Y, g' X Y = c * traceForm R A τ X Y) ∧
      (J' = twice (shiftCompl hσ) ∨ J' = -twice (shiftCompl hσ)) := by
  have hnd := traceForm_nondegenerate (R := R) (A := A) (τ := τ)
    (fun x hx => (isUnit_of_invertible (2 : R)).smul_eq_zero.mp hx) hτ hs hn
  have hB := traceForm_skewConj (R := R) (h.star_unit hf hw) hτ
  obtain ⟨⟨c, hc⟩, hJ''⟩ := (h.torusParts hf hw hv hσ).strict_nearlyKahler_unique
    (g := (traceForm R A τ).restrict (compl (skewConj R h.unit (h.star_unit hf hw))))
    (torsion_bracket hσ) (isMetric_restrict hσ hB (traceForm_symm hτ) hnd)
    (isNaturallyReductive_restrict hσ hB (traceForm_symm hτ) (traceForm_lie hτ))
    (fun k X hX => h.shift_mem_part hf hw hv hσ hX)
    (fun k X hX Y hY => h.bracket_part hf hw hv hσ hX hY)
    (fun k X Y => traceForm_lie hτ _ _ _) hu hspan hunit hsymm hn' (fun k => hginv _)
    (fun k => hJinv _) hJ hskew hΛ' hnk hst
  exact ⟨⟨c, fun X Y => by rw [hc]; rfl⟩, hJ''⟩

end TwistorTorus

end Twistor

end MathlibExt.ThreeSymmetric
