/-!
# Projective tanh / arctan chart: group law, norm, and where the law degenerates (core-only)

Chart coordinate `o = a/b` on `P^1`, written as the pair `(a,b)`. The tanh law `(o+o')/(1+oo')`
(hyperbolic, eps = +1) and the arctan law `(t+t')/(1-tt')` (circular, eps = -1) are one formula
`(a,b)*(a',b') = (ab' + a'b, bb' + eps*a a')`, i.e. multiplication in `Z[x]/(x^2 - eps)`
acting on `(b + a x)`. Scope: pure algebra of the chart. It does NOT show that the
Bring surface or SU(2) sits at any point of it; that identification is a reading.
Corpus anchor: docs/audits/2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md (P1, P2).
-/
namespace QOU.BringsSurface.TanhChart

theorem sq_nn (a : Int) : 0 ≤ a * a := by
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h h
  · have := Int.neg_nonneg_of_nonpos h
    have := Int.mul_nonneg this this
    simpa [Int.neg_mul_neg] using this
theorem sq_z (a : Int) (h : a * a = 0) : a = 0 := by
  rcases Int.mul_eq_zero.mp h with h | h <;> exact h

/-- projective product, eps = +1 hyperbolic (tanh), eps = -1 circular (arctan) -/
def mul (e : Int) (p q : Int × Int) : Int × Int :=
  (p.1 * q.2 + q.1 * p.2, p.2 * q.2 + e * (p.1 * q.1))

/-- identity is o = 0, i.e. (0,1) -/
theorem mul_one_right (e : Int) (p : Int × Int) : mul e p (0, 1) = p := by
  simp [mul]

theorem mul_comm (e : Int) (p q : Int × Int) : mul e p q = mul e q p := by
  simp [mul]; constructor <;> grind

theorem mul_assoc (e : Int) (p q r : Int × Int) :
    mul e (mul e p q) r = mul e p (mul e q r) := by
  simp [mul]; constructor <;> grind

/-- the norm b^2 - e a^2 is multiplicative -/
def nrm (e : Int) (p : Int × Int) : Int := p.2 * p.2 - e * (p.1 * p.1)

theorem nrm_mul (e : Int) (p q : Int × Int) : nrm e (mul e p q) = nrm e p * nrm e q := by
  simp [nrm, mul]; grind

/-- hyperbolic chart: the boundary points o = +1 (a=b) and o = -1 (a=-b) have norm 0 -/
theorem boundary_norm_zero (b : Int) : nrm 1 (b, b) = 0 ∧ nrm 1 (-b, b) = 0 := by
  simp [nrm]; grind

/-- the law is absorbing at the boundary: (1,1) * (a,b) = (a+b) * (1,1) -/
theorem boundary_absorbs (a b : Int) : mul 1 (1, 1) (a, b) = (a + b, a + b) := by
  simp [mul]; grind

/-- and it collapses to the undefined pair 0/0 exactly at (o=+1) * (o=-1): the 0 * infinity of G_m -/
theorem boundary_indeterminate : mul 1 (1, 1) (-1, 1) = (0, 0) := by
  simp [mul]

/-- circular chart: norm b^2 + a^2 vanishes only at (0,0); in particular the point at infinity
(1,0) (t = infinity, theta = pi/2) is an honest invertible group element. -/
theorem circular_infinity_invertible : nrm (-1) (1, 0) = 1 := by
  simp [nrm]

theorem circular_norm_zero_iff (a b : Int) : nrm (-1) (a, b) = 0 ↔ a = 0 ∧ b = 0 := by
  simp [nrm]; constructor
  · intro h
    have h1 := sq_nn a
    have h2 := sq_nn b
    have ha : a * a = 0 := by omega
    have hb : b * b = 0 := by omega
    exact ⟨sq_z a ha, sq_z b hb⟩
  · rintro ⟨rfl, rfl⟩; rfl

end QOU.BringsSurface.TanhChart
