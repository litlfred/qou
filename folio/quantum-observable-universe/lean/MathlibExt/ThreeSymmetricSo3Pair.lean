import MathlibExt.ThreeSymmetricEinstein

/-!
# The equations of a nearly Kähler structure on `𝔰𝔬(3) ⊕ 𝔰𝔬(3)`

Let `e i` and `f i` be the standard bases of two commuting copies of `𝔰𝔬(3)`, and let `w` be a
two-form that is zero on `e i`, `f j` for `i ≠ j`. Let `J` preserve the plane of `e i` and `f i` for
each `i`, with `J (e i) = p i • e i + q i • f i`. Two conditions relate `w` and `J`: the
differential of `w` has type `(3,0) + (0,3)`, and the Nijenhuis tensor of `J` is cyclic
(`PairCoefficients`).

* `PairCoefficients.equations`: the equations for the coefficients.
* `PairCoefficients.solution`: over a domain in which `2` is not zero, all `p i` are equal to one
  `p` with `3 p ^ 2 = 1`, all `w (e i) (f i)` agree up to sign, and `w` is zero on each copy.

With `Q = q i * w (e i) (f i)`, which does not depend on `i`, the equations say that
`(p 0 + p 1) l 0 l 1 = Q l 2` and its cyclic permutations. The Nijenhuis tensor adds
`p 1 (p 0 - p 2) = 0` and its cyclic permutations. If some `p i` is zero, then a second one is zero,
and the first equations give `Q = 0`. So no `p i` is zero and all of them agree.
-/

set_option linter.unusedSimpArgs false
namespace MathlibExt.ThreeSymmetric

section Core

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The differential of the two-form `w`, up to sign. -/
def bracketForm (br : M →ₗ[R] M →ₗ[R] M) (w : LinearMap.BilinForm R M) (x y z : M) : R :=
  w (br x y) z + w (br y z) x + w (br z x) y

/-- The Nijenhuis tensor of `J`. -/
def nijenhuis (br : M →ₗ[R] M →ₗ[R] M) (J : Module.End R M) (x y : M) : M :=
  br (J x) (J y) - J (br (J x) y) - J (br x (J y)) - br x y

/-- A basis of two commuting copies of `𝔰𝔬(3)`. -/
structure IsSo3Pair (br : M →ₗ[R] M →ₗ[R] M) (e f : Fin 3 → M) : Prop where
  anti : ∀ x y, br x y = -br y x
  e01 : br (e 0) (e 1) = e 2
  e12 : br (e 1) (e 2) = e 0
  e20 : br (e 2) (e 0) = e 1
  f01 : br (f 0) (f 1) = f 2
  f12 : br (f 1) (f 2) = f 0
  f20 : br (f 2) (f 0) = f 1
  comm : ∀ i j, br (e i) (f j) = 0

variable {br : M →ₗ[R] M →ₗ[R] M} {w : LinearMap.BilinForm R M} {J : Module.End R M}
  {e f : Fin 3 → M}

theorem IsSo3Pair.rotate (h : IsSo3Pair br e f) :
    IsSo3Pair br (fun i => e (i + 1)) fun i => f (i + 1) :=
  ⟨h.anti, h.e12, h.e20, h.e01, h.f12, h.f20, h.f01, fun _ _ => h.comm _ _⟩

/-- Reversing two of the three vectors keeps the bracket relations. -/
theorem IsSo3Pair.flip (h : IsSo3Pair br e f) (k : Fin 3) :
    IsSo3Pair br (fun i => (if i = k then (1 : R) else -1) • e i) f := by
  refine ⟨h.anti, ?_, ?_, ?_, h.f01, h.f12, h.f20, fun i j => by
    rw [map_smul, LinearMap.smul_apply, h.comm, smul_zero]⟩ <;>
  fin_cases k <;> simp [h.e01, h.e12, h.e20]

/-- The coefficients of `J` in the basis, and the equations for them. -/
structure PairCoefficients (br : M →ₗ[R] M →ₗ[R] M) (w : LinearMap.BilinForm R M)
    (J : Module.End R M) (e f : Fin 3 → M) (p q r s l : Fin 3 → R) : Prop where
  pair : IsSo3Pair br e f
  self : ∀ x, br x x = 0
  skew : ∀ x y, w x y = -w y x
  alt : ∀ x, w x x = 0
  J_sq : ∀ x, J (J x) = -x
  form_J : ∀ x y, w (J x) y = -w x (J y)
  type : ∀ x y z, bracketForm br w (J x) y z = bracketForm br w x (J y) z
  tensor : ∀ x y z, w (nijenhuis br J x y) (J z) = w (nijenhuis br J y z) (J x)
  J_e : ∀ i, J (e i) = p i • e i + q i • f i
  J_f : ∀ i, J (f i) = r i • e i + s i • f i
  form_ef : ∀ i, w (e i) (f i) = l i
  form_ne : ∀ i j, i ≠ j → w (e i) (f j) = 0

variable {p q r s l : Fin 3 → R}

theorem PairCoefficients.rotate (h : PairCoefficients br w J e f p q r s l) :
    PairCoefficients br w J (fun i => e (i + 1)) (fun i => f (i + 1)) (fun i => p (i + 1))
      (fun i => q (i + 1)) (fun i => r (i + 1)) (fun i => s (i + 1)) fun i => l (i + 1) :=
  { h with
    pair := h.pair.rotate
    J_e := fun _ => h.J_e _
    J_f := fun _ => h.J_f _
    form_ef := fun _ => h.form_ef _
    form_ne := fun _ _ hij => h.form_ne _ _ fun e => hij (add_right_cancel e) }

/-- The equations that involve one cyclic order of the indices. -/
theorem PairCoefficients.equations [IsDomain R] (H : PairCoefficients br w J e f p q r s l)
    (hl0 : ∀ i, l i ≠ 0) :
    q 0 * l 0 = q 1 * l 1 ∧ s 0 = -p 0 ∧ (p 1 + p 2) * l 2 = q 1 * l 0 ∧ r 1 = -q 1 ∧
      p 0 ^ 2 + q 0 * r 0 = -1 ∧
      q 2 * l 2 * (p 0 * p 1) - p 2 * (q 0 * q 1 * l 2) =
        q 0 * l 0 * (p 1 * p 2) - p 0 * (q 1 * q 2 * l 0) ∧
      (p 0 + p 1) * w (e 0) (e 1) = 0 ∧ q 0 * w (f 0) (f 1) = -(r 1 * w (e 0) (e 1)) := by
  obtain ⟨h, hs, hw, hw0, hJ, hJw, hσ, hN, hJe, hJf, hl, hij⟩ := H
  have fe : ∀ i j, br (f i) (e j) = 0 := fun i j => by rw [h.anti, h.comm, neg_zero]
  have e10 : br (e 1) (e 0) = -e 2 := by rw [h.anti, h.e01]
  have e21 : br (e 2) (e 1) = -e 0 := by rw [h.anti, h.e12]
  have e02 : br (e 0) (e 2) = -e 1 := by rw [h.anti, h.e20]
  have f10 : br (f 1) (f 0) = -f 2 := by rw [h.anti, h.f01]
  have f21 : br (f 2) (f 1) = -f 0 := by rw [h.anti, h.f12]
  have f02 : br (f 0) (f 2) = -f 1 := by rw [h.anti, h.f20]
  have o01 := hij 0 1 (by decide)
  have o02 := hij 0 2 (by decide)
  have o10 := hij 1 0 (by decide)
  have o12 := hij 1 2 (by decide)
  have o20 := hij 2 0 (by decide)
  have o21 := hij 2 1 (by decide)
  have hfe : ∀ i j, w (f i) (e j) = -w (e j) (f i) := fun i j => hw _ _
  have we10 : w (e 1) (e 0) = -w (e 0) (e 1) := hw _ _
  have we21 : w (e 2) (e 1) = -w (e 1) (e 2) := hw _ _
  have we02 : w (e 0) (e 2) = -w (e 2) (e 0) := hw _ _
  have wf10 : w (f 1) (f 0) = -w (f 0) (f 1) := hw _ _
  have wf21 : w (f 2) (f 1) = -w (f 1) (f 2) := hw _ _
  have wf02 : w (f 0) (f 2) = -w (f 2) (f 0) := hw _ _
  have a1 := hσ (e 0) (e 1) (e 2)
  have a2 := hσ (e 1) (e 2) (e 0)
  have a3 := hσ (e 0) (e 1) (f 2)
  have a4 := hσ (e 1) (f 2) (e 0)
  have a5 := hσ (e 1) (e 2) (f 0)
  have a9 := hσ (f 1) (e 2) (f 0)
  have a10 := hσ (f 1) (f 0) (e 2)
  have b1 := hN (e 0) (e 1) (e 2)
  have c1 := hJw (e 0) (e 1)
  have c2 := hJw (e 0) (f 0)
  have c5 := hJw (e 1) (f 1)
  have c6 := hJw (e 2) (f 2)
  have c4 := hJw (e 0) (f 1)
  have d := congrArg (fun x => w x (f 0)) (hJ (e 0))
  simp only [bracketForm, nijenhuis, hJe, hJf, map_add, map_sub, map_neg, map_smul, map_zero,
    LinearMap.add_apply, LinearMap.sub_apply, LinearMap.neg_apply, LinearMap.smul_apply,
    LinearMap.zero_apply, h.e01, h.e12, h.e20, h.f01, h.f12, h.f20, h.comm, fe, e10, e21, e02, f10,
    f21, f02, smul_zero, add_zero, zero_add, hs, hw0, o01, o02, o10, o12, o20, o21, hfe, hl, we10,
    we21, we02, wf10, wf21, wf02, smul_eq_mul, mul_zero, neg_zero, sub_zero]
    at a1 a2 a3 a4 a5 a9 a10 b1 c1 c2 c4 c5 c6 d
  have s0 : s 0 = -p 0 := mul_right_cancel₀ (hl0 0) (by linear_combination c2)
  have s1 : s 1 = -p 1 := mul_right_cancel₀ (hl0 1) (by linear_combination c5)
  have s2 : s 2 = -p 2 := mul_right_cancel₀ (hl0 2) (by linear_combination c6)
  rw [s2] at a4
  rw [s1] at a9
  refine ⟨a1, s0, by linear_combination a4, mul_right_cancel₀ (hl0 0) ?_,
    mul_right_cancel₀ (hl0 0) ?_, ?_, by linear_combination c1, c4⟩
  · linear_combination a9 - a4
  · linear_combination d
  · linear_combination b1 - a1 - a2

/-- The first consequence of the equations. -/
theorem PairCoefficients.mul_sub_eq_zero [IsDomain R] (H : PairCoefficients br w J e f p q r s l)
    (h2 : (2 : R) ≠ 0) (hl0 : ∀ i, l i ≠ 0) (hq : q 0 ≠ 0) : p 1 * (p 0 - p 2) = 0 := by
  obtain ⟨a1, -, a3, a4, a5, a6, a7, a8⟩ := H.equations hl0
  obtain ⟨b1, -⟩ := H.rotate.equations fun i => hl0 _
  obtain ⟨-, -, c3, -⟩ := H.rotate.rotate.equations fun i => hl0 _
  have e1 : (1 : Fin 3) + 1 = 2 := rfl
  have e2 : (2 : Fin 3) + 1 = 0 := rfl
  simp only [zero_add, e1, e2] at b1 c3
  obtain ⟨Q, hQ⟩ : ∃ Q, Q = q 0 * l 0 := ⟨_, rfl⟩
  have Q0 : Q ≠ 0 := hQ ▸ mul_ne_zero hq (hl0 0)
  have Q1 : q 1 * l 1 = Q := by rw [hQ, a1]
  have Q2 : q 2 * l 2 = Q := by rw [← Q1, b1]
  refine mul_left_cancel₀ (mul_ne_zero h2 Q0) ?_
  linear_combination a6 - p 0 * p 1 * Q2 - p 2 * q 1 * c3 + p 2 * (p 0 + p 1) * Q1 -
    p 1 * p 2 * hQ + p 0 * q 2 * a3 - p 0 * (p 1 + p 2) * Q2

/-- **The equations have only the standard solution.** The vector `J e i` is `p (e i) + q i (f i)`
with one `p`, and `3 p ^ 2 = 1`. All `l i ^ 2` are equal, and the form `w` vanishes on each of the
two copies. -/
theorem PairCoefficients.solution [IsDomain R] (H : PairCoefficients br w J e f p q r s l)
    (h2 : (2 : R) ≠ 0) (hl0 : ∀ i, l i ≠ 0) (hq : q 0 ≠ 0) :
    p 1 = p 0 ∧ p 2 = p 0 ∧ 3 * p 0 ^ 2 = 1 ∧ l 1 ^ 2 = l 0 ^ 2 ∧ l 2 ^ 2 = l 0 ^ 2 ∧
      (∀ i, r i = -q i ∧ s i = -p i) ∧ q 0 * l 2 = 2 * p 0 * l 1 ∧ q 1 * l 0 = 2 * p 0 * l 2 ∧
      q 2 * l 1 = 2 * p 0 * l 0 ∧ (∀ i j, w (e i) (e j) = 0) ∧ ∀ i j, w (f i) (f j) = 0 := by
  obtain ⟨a1, a2, a3, a4, a5, -, a7, a8⟩ := H.equations hl0
  obtain ⟨b1, b2, b3, b4, b5, -, b7, b8⟩ := H.rotate.equations fun i => hl0 _
  obtain ⟨c1, c2, c3, c4, c5, -, c7, c8⟩ := H.rotate.rotate.equations fun i => hl0 _
  have u1 := H.mul_sub_eq_zero h2 hl0 hq
  have e1 : (1 : Fin 3) + 1 = 2 := rfl
  have e2 : (2 : Fin 3) + 1 = 0 := rfl
  have hq1 : q 1 ≠ 0 := fun e => mul_ne_zero hq (hl0 0) (by rw [a1, e, zero_mul])
  have u2 := H.rotate.mul_sub_eq_zero h2 (fun i => hl0 _) hq1
  simp only [zero_add, e1, e2] at b1 b2 b3 b4 b5 b7 b8 c1 c2 c3 c4 c5 c7 c8 u2
  have hq2 : q 2 ≠ 0 := fun e => mul_ne_zero hq (hl0 0) (by rw [← c1, e, zero_mul])
  have p0 : p 0 ≠ 0 := fun e => by
    rw [e, zero_sub, mul_neg, neg_eq_zero, mul_eq_zero] at u1
    rcases u1 with k | k
    · rw [e, k, add_zero, zero_mul] at c3
      exact mul_ne_zero hq (hl0 2) c3.symm
    · rw [e, k, add_zero, zero_mul] at b3
      exact mul_ne_zero hq2 (hl0 1) b3.symm
  have p1 : p 1 ≠ 0 := fun e => by
    rw [e, zero_sub, mul_neg, neg_eq_zero, mul_eq_zero] at u2
    have k := u2.resolve_right p0
    rw [e, k, add_zero, zero_mul] at a3
    exact mul_ne_zero hq1 (hl0 0) a3.symm
  have k2 : p 2 = p 0 := (sub_eq_zero.1 ((mul_eq_zero.1 u1).resolve_left p1)).symm
  have k1 : p 1 = p 0 := sub_eq_zero.1 ((mul_eq_zero.1 u2).resolve_left (k2 ▸ p0))
  have two : ∀ x : R, x + x = 2 * x := fun x => (two_mul x).symm
  rw [k1, k2, two] at a3
  rw [k2, two] at b3 c7
  rw [k1, two] at c3 a7
  rw [k1, k2, two] at b7
  have Q0 : q 0 * l 0 ≠ 0 := mul_ne_zero hq (hl0 0)
  have m1 : l 1 ^ 2 = l 0 ^ 2 := mul_left_cancel₀ Q0 (by
    linear_combination (l 1 ^ 2 - l 0 ^ 2) * a1 + l 1 ^ 2 * b1 - l 1 * l 2 * b3 + l 0 * l 1 * a3)
  have m2 : l 2 ^ 2 = l 0 ^ 2 := mul_left_cancel₀ Q0 (by
    linear_combination -(l 0 ^ 2) * a1 - l 0 * l 2 * c3 + l 0 * l 1 * a3)
  have m3 : q 0 ^ 2 = 4 * p 0 ^ 2 := mul_right_cancel₀ (pow_ne_zero 2 (hl0 0)) (by
    linear_combination -(2 * p 0 * l 1 + q 0 * l 2) * c3 - q 0 ^ 2 * m2 + 4 * p 0 ^ 2 * m1)
  have t0 : 2 * p 0 ≠ 0 := mul_ne_zero h2 p0
  have we : w (e 0) (e 1) = 0 ∧ w (e 1) (e 2) = 0 ∧ w (e 2) (e 0) = 0 :=
    ⟨(mul_eq_zero.1 a7).resolve_left t0, (mul_eq_zero.1 b7).resolve_left t0,
      (mul_eq_zero.1 c7).resolve_left t0⟩
  rw [we.1, mul_zero, neg_zero] at a8
  rw [we.2.1, mul_zero, neg_zero] at b8
  rw [we.2.2, mul_zero, neg_zero] at c8
  have wf : w (f 0) (f 1) = 0 ∧ w (f 1) (f 2) = 0 ∧ w (f 2) (f 0) = 0 :=
    ⟨(mul_eq_zero.1 a8).resolve_left hq, (mul_eq_zero.1 b8).resolve_left hq1,
      (mul_eq_zero.1 c8).resolve_left hq2⟩
  have all : ∀ u : Fin 3 → M, w (u 0) (u 1) = 0 ∧ w (u 1) (u 2) = 0 ∧ w (u 2) (u 0) = 0 →
      ∀ i j, w (u i) (u j) = 0 := fun u hu i j => by
    fin_cases i <;> fin_cases j
    · exact H.alt _
    · exact hu.1
    · exact (H.skew _ _).trans (neg_eq_zero.2 hu.2.2)
    · exact (H.skew _ _).trans (neg_eq_zero.2 hu.1)
    · exact H.alt _
    · exact hu.2.1
    · exact hu.2.2
    · exact (H.skew _ _).trans (neg_eq_zero.2 hu.2.1)
    · exact H.alt _
  refine ⟨k1, k2, ?_, m1, m2, fun i => ?_, c3.symm, a3.symm, b3.symm, all e we, all f wf⟩
  · rw [c4] at a5
    linear_combination -a5 - m3
  · fin_cases i
    · exact ⟨c4, a2⟩
    · exact ⟨a4, b2⟩
    · exact ⟨b4, c2⟩

end Core
end MathlibExt.ThreeSymmetric
