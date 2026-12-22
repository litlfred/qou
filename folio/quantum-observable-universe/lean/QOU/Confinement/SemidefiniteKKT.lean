import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Star.SelfAdjoint
import Mathlib.Order.Bounds.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing

/-!
# The optimality system of a semidefinite program, in a star algebra

The confinement program has positive semidefinite variables in a sum of matrix blocks. Here the sum
of blocks is any star algebra `E` over an ordered commutative ring `R`, with a trace `τ` for which
`τ (star x * x)` is non-negative and vanishes only at `x = 0` (`IsPositiveTrace`). A positive element
is a square `a * a` of a self-adjoint `a`, so an optimal pair is written `X = a * a`, `Z = b * b`
with complementarity `a * b = 0` (`IsOptimalPair`). No basis and no spectral theorem are used.

* `IsOptimalPair.isSDPValue`: weak duality. Such a pair attains the primal minimum and the dual
  maximum, with the same value.
* `IsNondegenerate`: strict complementarity (`a + b` is the square of an invertible self-adjoint
  element), and primal and dual non-degeneracy, as in Alizadeh, Haeberly and Overton (1997).
* `IsOptimalPair.linearised_eq_zero`: at a non-degenerate optimal pair the linearised optimality
  system in `(a, y, b)` has only the zero solution.

Why the last result holds. Put `u = a + b`. In the splitting given by `a` and `b`, the linearised
equation `a β + α b + β a + b α = 0` gives `a β a = 0`, `b α b = 0`, and one relation between the
mixed parts `K = a β b` and `a α b`. The pairing of the primal and dual directions is zero by
feasibility, and it equals minus the sum of two squares of `K u⁻¹`. Positivity of the trace gives
`K = 0`. Then the non-degeneracy hypotheses remove what is left. The analytic consequence is
`QOU.Transcendental.Confinement.StabilityIndexAnalytic`.
-/

namespace QOU.Confinement

variable {R E ι : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  [Ring E] [StarRing E] [Algebra R E] [Fintype ι]

/-- `τ` is a positive faithful `R`-valued trace on the star algebra `E`. -/
structure IsPositiveTrace (R : Type*) {E : Type*} [CommRing R] [LinearOrder R] [Ring E] [StarRing E]
    [Algebra R E] (τ : E → R) : Prop where
  /-- `τ` is additive. -/
  add : ∀ x y, τ (x + y) = τ x + τ y
  /-- `τ` is homogeneous. -/
  smul : ∀ (r : R) x, τ (r • x) = r * τ x
  /-- `τ` is a trace. -/
  comm : ∀ x y, τ (x * y) = τ (y * x)
  /-- `τ` is positive. -/
  nonneg : ∀ x, 0 ≤ τ (star x * x)
  /-- `τ` is faithful. -/
  faithful : ∀ x, τ (star x * x) = 0 → x = 0

namespace IsPositiveTrace
variable {τ : E → R}

omit [IsStrictOrderedRing R] in
/-- `τ` vanishes at `0`. -/
theorem zero (H : IsPositiveTrace R τ) : τ 0 = 0 := by simpa using H.smul 0 0

omit [IsStrictOrderedRing R] in
/-- `τ` respects negation. -/
theorem neg (H : IsPositiveTrace R τ) (x : E) : τ (-x) = -τ x := by simpa using H.smul (-1) x

omit [IsStrictOrderedRing R] in
/-- `τ` respects finite sums. -/
theorem sum (H : IsPositiveTrace R τ) (f : ι → E) : τ (∑ i, f i) = ∑ i, τ (f i) :=
  map_sum (AddMonoidHom.mk' τ H.add) f Finset.univ

omit [IsStrictOrderedRing R] in
/-- The pairing of two positive elements is non-negative. -/
theorem nonneg_sq_mul_sq (H : IsPositiveTrace R τ) {a b : E} (ha : star a = a) (hb : star b = b) :
    0 ≤ τ (a * a * (b * b)) := by
  have h := H.nonneg (a * b)
  rw [star_mul, ha, hb, H.comm] at h
  rwa [show a * a * (b * b) = a * (a * b * b) by noncomm_ring, H.comm,
    show a * b * b * a = a * b * (b * a) by noncomm_ring]

/-- Nothing but `0` anticommutes with the square of an invertible self-adjoint element. -/
theorem eq_zero_of_anticomm (H : IsPositiveTrace R τ) {c : E} (hc : star c = c) (hu : IsUnit c) {x : E}
    (h : c * c * x + x * (c * c) = 0) : x = 0 := by
  have h1 : τ (star (c * x) * (c * x)) + τ (star (x * c) * (x * c)) = 0 := by
    have e1 : star (c * x) * (c * x) = star x * (c * c * x) := by
      rw [star_mul, hc]; noncomm_ring
    have e2 : τ (star (x * c) * (x * c)) = τ (star x * (x * (c * c))) := by
      rw [star_mul, hc, show c * star x * (x * c) = c * (star x * (x * c)) by noncomm_ring, H.comm]
      congr 1; noncomm_ring
    rw [e1, e2, ← H.add, ← mul_add, h, mul_zero, H.zero]
  have h2 := H.faithful _ (le_antisymm (by linarith [H.nonneg (x * c)]) (H.nonneg (c * x)))
  exact hu.mul_right_eq_zero.1 h2

/-- **The linearised complementarity equation.** For a feasible direction, the primal direction is
annihilated by `b * b` and the dual one by `a * a`, and each direction determines its root. -/
theorem kkt_kernel (H : IsPositiveTrace R τ) {a b c α β : E} (ha : star a = a) (hb : star b = b)
    (hc : star c = c) (hu : IsUnit c) (hab : a * b = 0) (hs : a + b = c * c)
    (hα : star α = α) (hβ : star β = β)
    (h : a * β + α * b + β * a + b * α = 0)
    (ht : τ ((a * α + α * a) * (b * β + β * b)) = 0) :
    (a * α + α * a) * (b * b) = 0 ∧ (b * β + β * b) * (a * a) = 0 ∧
      (a * α + α * a = 0 → α = 0) ∧ (b * β + β * b = 0 → β = 0) := by
  have hba : b * a = 0 := by
    have := congrArg star hab
    rwa [star_mul, ha, hb, star_zero] at this
  have hab' : ∀ x, a * (b * x) = 0 := fun x => by rw [← mul_assoc, hab, zero_mul]
  have hba' : ∀ x, b * (a * x) = 0 := fun x => by rw [← mul_assoc, hba, zero_mul]
  have anti : ∀ x, (a + b) * x + x * (a + b) = 0 → x = 0 := fun x hx =>
    H.eq_zero_of_anticomm hc hu (hs ▸ hx)
  have hU : IsUnit (a + b) := hs ▸ hu.mul hu
  have ha1 : a * β * a = 0 := anti _ (by
    have := congrArg (fun x => a * x * a) h
    simp only [mul_add, add_mul, mul_assoc, hab, hba, hab', hba', mul_zero, zero_mul, add_zero,
      zero_add] at this ⊢
    exact this)
  have hb1 : b * α * b = 0 := anti _ (by
    have := congrArg (fun x => b * x * b) h
    simp only [mul_add, add_mul, mul_assoc, hab, hba, hab', hba', mul_zero, zero_mul, add_zero,
      zero_add] at this ⊢
    rw [add_comm]; exact this)
  obtain ⟨U, hUe⟩ := hU
  obtain ⟨v, hv⟩ : ∃ v : E, v = ↑U⁻¹ := ⟨_, rfl⟩
  have uv : (a + b) * v = 1 := by rw [hv, ← hUe]; exact U.mul_inv
  have vu : v * (a + b) = 1 := by rw [hv, ← hUe]; exact U.inv_mul
  have hsv : star v = v := by
    have h1 : star v * (a + b) = 1 := by
      have := congrArg star uv
      rwa [star_mul, star_add, ha, hb, star_one] at this
    calc star v = star v * ((a + b) * v) := by rw [uv, mul_one]
      _ = v := by rw [← mul_assoc, h1, one_mul]
  have comm_v : ∀ x, x * (a + b) = (a + b) * x → v * x = x * v := fun x hx => by
    calc v * x = v * (x * (a + b)) * v := by rw [mul_assoc, mul_assoc x, uv, mul_one]
      _ = x * v := by rw [hx, ← mul_assoc, vu, one_mul]
  have va : v * a = a * v := comm_v a (by simp [mul_add, add_mul, hab, hba])
  have vb : v * b = b * v := comm_v b (by simp [mul_add, add_mul, hab, hba])
  obtain ⟨K, hK⟩ : ∃ K, K = a * β * b := ⟨_, rfl⟩
  obtain ⟨G, hG⟩ : ∃ G, G = a * α * b := ⟨_, rfl⟩
  have hKs : star K = b * β * a := by rw [hK, star_mul, star_mul, ha, hb, hβ, mul_assoc]
  have hGs : star G = b * α * a := by rw [hG, star_mul, star_mul, ha, hb, hα, mul_assoc]
  have hKG : (a + b) * K + G * (a + b) = 0 := by
    have := congrArg (fun x => a * x * b) h
    rw [hK, hG]
    simp only [mul_add, add_mul, mul_assoc, hab, hba, hab', hba', mul_zero, zero_mul, add_zero,
      zero_add] at this ⊢
    exact this
  have hGv : G = -((a + b) * K * v) := by
    rw [eq_neg_iff_add_eq_zero, add_comm]
    have := congrArg (· * v) hKG
    simpa only [add_mul _ (G * _), mul_assoc G, uv, mul_one, zero_mul] using this
  have hGv' : v * G = -(K * v) := by
    rw [hGv, mul_neg, ← mul_assoc, ← mul_assoc, vu, one_mul]
  have hGv'' : star G * v = -(v * star K) := by
    have := congrArg star hGv'
    rwa [star_mul, star_neg, star_mul, hsv] at this
  -- the pairing is minus a sum of two squares
  have huu : (a + b) * β * (a + b) = K + star K + b * β * b := by
    rw [hKs, hK, mul_add, add_mul, add_mul, add_mul, ha1]; abel
  have t1 : τ (a * α * (b * β)) = -τ (star (star (K * v)) * star (K * v)) := by
    rw [star_star, star_mul, hsv]
    have e1 : τ (a * α * (b * β)) = τ (v * G * v * ((a + b) * β * (a + b))) := by
      rw [show a * α * (b * β) = G * β by rw [hG]; noncomm_ring]
      calc τ (G * β) = τ (((a + b) * v) * G * (v * (a + b)) * β) := by rw [uv, vu, one_mul, mul_one]
        _ = τ ((a + b) * (v * G * v * ((a + b) * β))) := by congr 1; noncomm_ring
        _ = _ := by rw [H.comm]; congr 1; noncomm_ring
    have e2 : v * G * v * K = 0 := by
      rw [show v * G * v * K = v * (a * α) * (b * v) * (a * β * b) by rw [hG, hK]; noncomm_ring, ← vb,
        show v * (a * α) * (v * b) * (a * β * b) = v * (a * α) * v * (b * a) * (β * b) by noncomm_ring,
        hba]; simp
    have e3 : τ (v * G * v * (b * β * b)) = 0 := by
      rw [show v * G * v * (b * β * b) = (v * G * v * (b * β)) * b by noncomm_ring, H.comm,
        show b * (v * G * v * (b * β)) = (b * v) * G * (v * (b * β)) by noncomm_ring, ← vb, hG,
        show v * b * (a * α * b) * (v * (b * β)) = v * (b * a) * (α * b * (v * (b * β))) by
          noncomm_ring, hba]
      simp [H.zero]
    rw [e1, huu, mul_add, mul_add, H.add, H.add, e2, e3, H.zero, zero_add, add_zero, hGv', ← H.neg]
    congr 1; noncomm_ring
  have t2 : τ (α * a * (β * b)) = -τ (star (K * v) * (K * v)) := by
    rw [star_mul, hsv]
    have e1 : τ (α * a * (β * b)) = τ (v * star G * v * ((a + b) * β * (a + b))) := by
      rw [show α * a * (β * b) = (α * a * β) * b by noncomm_ring, H.comm,
        show b * (α * a * β) = star G * β by rw [hGs]; noncomm_ring]
      calc τ (star G * β) = τ (((a + b) * v) * star G * (v * (a + b)) * β) := by
            rw [uv, vu, one_mul, mul_one]
        _ = τ ((a + b) * (v * star G * v * ((a + b) * β))) := by congr 1; noncomm_ring
        _ = _ := by rw [H.comm]; congr 1; noncomm_ring
    have e2 : v * star G * v * star K = 0 := by
      rw [show v * star G * v * star K = v * (b * α) * (a * v) * (b * β * a) by
          rw [hGs, hKs]; noncomm_ring, ← va,
        show v * (b * α) * (v * a) * (b * β * a) = v * (b * α) * v * (a * b) * (β * a) by noncomm_ring,
        hab]; simp
    have e3 : v * star G * v * (b * β * b) = 0 := by
      rw [show v * star G * v * (b * β * b) = v * (b * α) * (a * v) * (b * β * b) by
          rw [hGs]; noncomm_ring, ← va,
        show v * (b * α) * (v * a) * (b * β * b) = v * (b * α) * v * (a * b) * (β * b) by noncomm_ring,
        hab]; simp
    rw [e1, huu, mul_add, mul_add, H.add, H.add, e2, e3, H.zero, add_zero, add_zero,
      show v * star G * v * K = v * (star G * v) * K by noncomm_ring, hGv'',
      show v * star K * (K * v) = v * star K * K * v by noncomm_ring, H.comm (v * star K * K) v, ← H.neg]
    congr 1; noncomm_ring
  have hsum : τ (a * α * (b * β)) + τ (α * a * (β * b)) = 0 := by
    have e1 : τ (a * α * (β * b)) = 0 := by
      rw [show a * α * (β * b) = (a * α * β) * b by noncomm_ring, H.comm,
        show b * (a * α * β) = (b * a) * (α * β) by noncomm_ring, hba, zero_mul, H.zero]
    have e2 : τ (α * a * (b * β)) = 0 := by
      rw [show α * a * (b * β) = α * (a * b) * β by noncomm_ring, hab, mul_zero, zero_mul, H.zero]
    rw [add_mul, mul_add, mul_add, H.add, H.add, H.add, e1, e2] at ht
    simpa using ht
  have hK0 : K = 0 := by
    have h0 := H.faithful (K * v) (by
      have p1 := H.nonneg (star (K * v))
      have p2 := H.nonneg (K * v)
      rw [t1, t2] at hsum
      linarith)
    calc K = K * v * (a + b) := by rw [mul_assoc, vu, mul_one]
      _ = 0 := by rw [h0, zero_mul]
  have hG0 : G = 0 := by rw [hGv, hK0]; simp
  have hKs0 : b * β * a = 0 := by rw [← hKs, hK0, star_zero]
  have hGs0 : b * α * a = 0 := by rw [← hGs, hG0, star_zero]
  have cancel : ∀ x, (a + b) * x * (a + b) = 0 → x = 0 := fun x hx => by
    calc x = v * ((a + b) * x * (a + b)) * v := by
          rw [show v * ((a + b) * x * (a + b)) * v = (v * (a + b)) * x * ((a + b) * v) by
            noncomm_ring, uv, vu, one_mul, mul_one]
      _ = 0 := by rw [hx]; simp
  refine ⟨?_, ?_, fun hD => cancel _ ?_, fun hE => cancel _ ?_⟩
  · rw [show (a * α + α * a) * (b * b) = a * α * b * b + α * (a * b) * b by noncomm_ring, ← hG, hG0,
      hab]; simp
  · rw [show (b * β + β * b) * (a * a) = b * β * a * a + β * (b * a) * a by noncomm_ring, hKs0,
      hba]; simp
  · have hF : a * α * a = 0 := anti _ (by
      have := congrArg (fun x => a * x * a) hD
      simp only [mul_add, add_mul, mul_assoc, hab, hba, hab', hba', mul_zero, zero_mul, add_zero,
        zero_add] at this ⊢
      exact this)
    rw [mul_add, add_mul, add_mul, add_mul, hF, hGs0, hb1, ← hG, hG0]; simp
  · have hF : b * β * b = 0 := anti _ (by
      have := congrArg (fun x => b * x * b) hE
      simp only [mul_add, add_mul, mul_assoc, hab, hba, hab', hba', mul_zero, zero_mul, add_zero,
        zero_add] at this ⊢
      exact this)
    rw [mul_add, add_mul, add_mul, add_mul, hF, hKs0, ha1, ← hK, hK0]; simp

end IsPositiveTrace

/-- `x` is the square of a self-adjoint element: the positive cone. -/
def IsSelfAdjointSq (x : E) : Prop := ∃ a, star a = a ∧ x = a * a

/-- `X = a * a` and `(y, Z = b * b)` are primal and dual feasible for the data `(A, m, C)`, with
complementary slackness. -/
structure IsOptimalPair (τ : E → R) (A : ι → E) (m : ι → R) (C a : E) (y : ι → R) (b : E) : Prop where
  /-- The primal root is self-adjoint. -/
  star_a : star a = a
  /-- The dual root is self-adjoint. -/
  star_b : star b = b
  /-- Primal feasibility. -/
  primal : ∀ i, τ (A i * (a * a)) = m i
  /-- Dual feasibility. -/
  dual : ∑ i, y i • A i + b * b = C
  /-- Complementary slackness. -/
  compl : a * b = 0

/-- `v` is the attained primal minimum and the attained dual maximum. -/
def IsSDPValue (τ : E → R) (A : ι → E) (m : ι → R) (C : E) (v : R) : Prop :=
  IsLeast {t | ∃ X, IsSelfAdjointSq X ∧ (∀ i, τ (A i * X) = m i) ∧ t = τ (C * X)} v ∧
  IsGreatest {t | ∃ y : ι → R, IsSelfAdjointSq (C - ∑ i, y i • A i) ∧ t = ∑ i, y i * m i} v

/-- **Weak duality.** An optimal pair attains the optimal value on both sides. -/
theorem IsOptimalPair.isSDPValue {τ : E → R} (H : IsPositiveTrace R τ) {A : ι → E} {m : ι → R}
    {C a b : E} {y : ι → R} (h : IsOptimalPair τ A m C a y b) :
    IsSDPValue τ A m C (∑ i, y i * m i) := by
  have gap : ∀ (X : E) (z : ι → R), (∀ i, τ (A i * X) = m i) →
      τ (C * X) = ∑ i, z i * m i + τ ((C - ∑ i, z i • A i) * X) := fun X z hX => by
    have h1 : τ ((∑ i, z i • A i) * X) = ∑ i, z i * m i := by
      rw [Finset.sum_mul, H.sum]
      exact Finset.sum_congr rfl fun i _ => by rw [smul_mul_assoc, H.smul, hX]
    rw [← h1, ← H.add, ← add_mul, add_sub_cancel]
  have hZ : C - ∑ i, y i • A i = b * b := by rw [← h.dual]; abel
  have hv : τ (C * (a * a)) = ∑ i, y i * m i := by
    rw [gap _ y h.primal, hZ, H.comm, show a * a * (b * b) = a * (a * b) * b by noncomm_ring, h.compl]
    simp [H.zero]
  refine ⟨⟨⟨_, ⟨a, h.star_a, rfl⟩, h.primal, hv.symm⟩, ?_⟩,
    ⟨⟨y, ⟨b, h.star_b, hZ⟩, rfl⟩, ?_⟩⟩
  · rintro _ ⟨_, ⟨x, hx, rfl⟩, hp, rfl⟩
    rw [gap _ y hp, hZ]
    exact le_add_of_nonneg_right (H.nonneg_sq_mul_sq h.star_b hx)
  · rintro _ ⟨z, ⟨x, hx, hxe⟩, rfl⟩
    rw [← hv, gap _ z h.primal, hxe]
    exact le_add_of_nonneg_right (H.nonneg_sq_mul_sq hx h.star_a)

/-- Strict complementarity, and primal and dual non-degeneracy. -/
structure IsNondegenerate (τ : E → R) (A : ι → E) (a b : E) : Prop where
  /-- `a + b` is the square of an invertible self-adjoint element. -/
  strict : ∃ c, star c = c ∧ IsUnit c ∧ a + b = c * c
  /-- Primal non-degeneracy. -/
  primal : ∀ y : ι → R, (∑ i, y i • A i) * (a * a) = 0 → y = 0
  /-- Dual non-degeneracy. -/
  dual : ∀ D, star D = D → D * (b * b) = 0 → (∀ i, τ (A i * D) = 0) → D = 0

/-- **The linearised optimality system has only the zero solution.** -/
theorem IsOptimalPair.linearised_eq_zero {τ : E → R} (H : IsPositiveTrace R τ) {A : ι → E} {m : ι → R}
    {C a b : E} {y : ι → R} (h : IsOptimalPair τ A m C a y b) (hn : IsNondegenerate τ A a b)
    {α β : E} {η : ι → R} (hα : star α = α) (hβ : star β = β)
    (h1 : a * β + α * b + β * a + b * α = 0) (h2 : ∀ i, τ (A i * (a * α + α * a)) = 0)
    (h3 : ∑ i, η i • A i + (b * β + β * b) = 0) : α = 0 ∧ η = 0 ∧ β = 0 := by
  obtain ⟨c, hc, hu, hs⟩ := hn.strict
  have hE : b * β + β * b = -∑ i, η i • A i := eq_neg_of_add_eq_zero_right h3
  have ht : τ ((a * α + α * a) * (b * β + β * b)) = 0 := by
    rw [hE, H.comm, neg_mul, H.neg, Finset.sum_mul, H.sum]
    simp [H.smul, h2]
  obtain ⟨k1, k2, k3, k4⟩ := H.kkt_kernel h.star_a h.star_b hc hu h.compl hs hα hβ h1 ht
  have hD := hn.dual _ (by simp [h.star_a, hα, add_comm]) k1 h2
  have hη : η = 0 := hn.primal η (by rwa [hE, neg_mul, neg_eq_zero] at k2)
  exact ⟨k3 hD, hη, k4 (by rw [hE, hη]; simp)⟩

end QOU.Confinement
