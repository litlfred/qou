import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic

/-!
# The nearly Kähler algebra of the square of a Lie algebra

Let `L` be a module over a commutative ring `R` with a skew bilinear product `c` and a symmetric
form `B` for which `B (c x y) z` is cyclic, for example a Lie algebra with an invariant form. Let
`t` satisfy `3 t² = 1`. On `L × L` put

  `g ((x, y), (x', y')) = 2 B x x' − B x y' − B y x' + 2 B y y'`, `J (x, y) = t (x − 2 y, 2 x − y)`.

These are the metric and the almost complex structure of the nearly Kähler structure of `G × G`,
where `G` has Lie algebra `L`; for `G = SU(2)` this is the structure of `S³ × S³`. Then `J² = −1`,
`J` is orthogonal, and the derivative of `J` for the Levi-Civita connection is `nab` (`koszul`):
the Koszul formula, in a left-invariant coframe with structure map `θ = −c`. It satisfies
`nab X X = 0` (`nab_self`) and `nab X (J v) = −J (nab X v)` (`nab_J`).

The metric printed in §2 of Butruille is `B (y − x) (y' − x') + B x x'`, with `B y y'` in place of
`2 B y y'`. The structure `J` is not orthogonal for that form; the metric of the 3-symmetric space
is `g`, which is `B (y − x) (y' − x') + B x x' + B y y'`.

The Jacobi identity is not used. The number `t` is needed: over `ℝ` it is `1/√3`.

-- Ref: [arxiv-math-0612655v1] Butruille, "Homogeneous nearly Kähler manifolds", §2
-/

namespace MathlibExt.SquareNK

variable {R L : Type*} [CommRing R] [AddCommGroup L] [Module R L]

/-- The metric on `L × L`. -/
def met (B : L →ₗ[R] L →ₗ[R] R) (v w : L × L) : R :=
  2 * B v.1 w.1 - B v.1 w.2 - B v.2 w.1 + 2 * B v.2 w.2

/-- The almost complex structure on `L × L`. -/
def cpx (t : R) (v : L × L) : L × L := (t • (v.1 - (2 : R) • v.2), t • ((2 : R) • v.1 - v.2))

/-- The derivative at the base point of the left-invariant coframe. -/
def tht (c : L →ₗ[R] L →ₗ[R] L) (a v : L × L) : L × L := (-c a.1 v.1, -c a.2 v.2)

/-- The derivative of the metric at the base point. -/
def dmet (B : L →ₗ[R] L →ₗ[R] R) (c : L →ₗ[R] L →ₗ[R] L) (a v w : L × L) : R :=
  met B (tht c a v) w + met B v (tht c a w)

/-- The covariant derivative of the almost complex structure. -/
def nab (t : R) (c : L →ₗ[R] L →ₗ[R] L) (X v : L × L) : L × L :=
  ((-(2 * t ^ 3)) • (c X.1 v.1 + c X.1 v.2 + c X.2 v.1 - (2 : R) • c X.2 v.2),
    (2 * t ^ 3) • (c X.1 v.2 + c X.2 v.1 + c X.2 v.2 - (2 : R) • c X.1 v.1))

theorem met_symm {B : L →ₗ[R] L →ₗ[R] R} (hB : ∀ x y, B x y = B y x) (v w : L × L) :
    met B v w = met B w v := by
  simp only [met, hB w.1, hB w.2]; ring

theorem met_sub (B : L →ₗ[R] L →ₗ[R] R) (a b w : L × L) :
    met B (a - b) w = met B a w - met B b w := by
  simp only [met, Prod.fst_sub, Prod.snd_sub, map_sub, LinearMap.sub_apply]
  ring

/-- Over an ordered ring, the metric of a positive definite form is positive definite. -/
theorem met_pos {K V : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [AddCommGroup V]
    [Module K V] {B : V →ₗ[K] V →ₗ[K] K} (hB : ∀ x, x ≠ 0 → 0 < B x x) {v : V × V} (hv : v ≠ 0) :
    0 < met B v v := by
  have h0 : ∀ x, 0 ≤ B x x := fun x => by
    by_cases h : x = 0
    · rw [h, map_zero]
    · exact (hB x h).le
  have h1 : met B v v = B v.1 v.1 + B v.2 v.2 + B (v.1 - v.2) (v.1 - v.2) := by
    simp only [met, map_sub, LinearMap.sub_apply]; ring
  rw [h1]
  by_cases h : v.1 = 0
  · have h2 : v.2 ≠ 0 := fun h' => hv (Prod.ext h h')
    linarith [h0 v.1, hB _ h2, h0 (v.1 - v.2)]
  · linarith [h0 v.2, hB _ h, h0 (v.1 - v.2)]

theorem cpx_sq {t : R} (ht : 3 * t ^ 2 = 1) (v : L × L) : cpx t (cpx t v) = -v := by
  have h : ∀ x : L, x = (3 * t ^ 2) • x := fun x => by rw [ht, one_smul]
  refine Prod.ext ?_ ?_
  · rw [Prod.fst_neg, h v.1]; simp only [cpx]; module
  · rw [Prod.snd_neg, h v.2]; simp only [cpx]; module

theorem met_cpx {t : R} (ht : 3 * t ^ 2 = 1) (B : L →ₗ[R] L →ₗ[R] R) (v w : L × L) :
    met B (cpx t v) (cpx t w) = met B v w := by
  simp only [met, cpx, map_smul, map_sub, LinearMap.smul_apply, LinearMap.sub_apply, smul_eq_mul]
  linear_combination (2 * B v.1 w.1 - B v.1 w.2 - B v.2 w.1 + 2 * B v.2 w.2) * ht

theorem nab_self (t : R) {c : L →ₗ[R] L →ₗ[R] L} (hc : ∀ x, c x x = 0) (X : L × L) :
    nab t c X X = 0 := by
  have h : c X.2 X.1 = -c X.1 X.2 := by
    have h1 := hc (X.1 + X.2)
    simp only [map_add, LinearMap.add_apply, hc, zero_add, add_zero] at h1
    exact eq_neg_of_add_eq_zero_left h1
  simp [nab, hc, h]

theorem nab_cpx (t : R) (c : L →ₗ[R] L →ₗ[R] L) (X v : L × L) :
    nab t c X (cpx t v) = -cpx t (nab t c X v) := by
  refine Prod.ext ?_ ?_ <;>
    simp only [nab, cpx, map_smul, map_sub, Prod.fst_neg, Prod.snd_neg] <;> module

/-- **The Koszul formula**: `nab` is the derivative of the almost complex structure for the
Levi-Civita connection of the metric. -/
theorem koszul {t : R} (ht : 3 * t ^ 2 = 1) {B : L →ₗ[R] L →ₗ[R] R} (hB : ∀ x y, B x y = B y x)
    {c : L →ₗ[R] L →ₗ[R] L} (hc : ∀ x y, c x y = -c y x) (hBc : ∀ x y z, B (c x y) z = B (c y z) x)
    (X v w : L × L) :
    2 * met B (nab t c X v) w =
      2 * met B (cpx t (tht c X v) - tht c X (cpx t v)) w +
        (dmet B c X (cpx t v) w + dmet B c (cpx t v) X w - dmet B c w X (cpx t v)) +
        (dmet B c X v (cpx t w) + dmet B c v X (cpx t w) - dmet B c (cpx t w) X v) := by
  have f : ∀ x y z, B (c y x) z = -B (c x y) z ∧ B z (c x y) = B (c x y) z ∧
      B z (c y x) = -B (c x y) z ∧ B x (c y z) = B (c x y) z ∧ B x (c z y) = -B (c x y) z ∧
      B y (c x z) = -B (c x y) z ∧ B y (c z x) = B (c x y) z ∧ B (c z x) y = B (c x y) z ∧
      B (c x z) y = -B (c x y) z := fun x y z => by
    have n : ∀ a b d, B (c b a) d = -B (c a b) d := fun a b d => by
      rw [hc b a, map_neg, LinearMap.neg_apply]
    have e1 := hBc x y z
    have e2 := hBc z x y
    refine ⟨n x y z, hB _ _, by rw [hB, n], by rw [hB, ← e1], by rw [hB, n y z, ← e1],
      by rw [hB, n z x, e2], by rw [hB, e2], e2, by rw [n z x, e2]⟩
  simp only [met, dmet, nab, cpx, tht, map_smul, map_sub, map_add, map_neg, LinearMap.smul_apply,
    LinearMap.sub_apply, LinearMap.add_apply, LinearMap.neg_apply, smul_eq_mul, Prod.fst_sub,
    Prod.snd_sub]
  simp only [f X.1 v.1 w.1, f X.1 v.1 w.2, f X.1 v.2 w.1, f X.1 v.2 w.2, f X.2 v.1 w.1,
    f X.2 v.1 w.2, f X.2 v.2 w.1, f X.2 v.2 w.2]
  linear_combination (4 * t * (B (c X.1 v.2) w.2 + B (c X.2 v.1) w.2 - B (c X.1 v.1) w.2 -
    B (c X.1 v.2) w.1 - B (c X.2 v.1) w.1 + B (c X.2 v.2) w.1)) * ht

end MathlibExt.SquareNK
