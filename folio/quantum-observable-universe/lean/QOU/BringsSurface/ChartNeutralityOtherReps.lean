/-!
# Spectral neutrality in the tanh chart for other representations (core-only)

Chart product as in `TanhChartGroupLaw.lean`: (a,b)*(a',b') = (ab'+a'b, bb'+ea a'), o = a/b.
Neutrality (weights summing to zero) = first component of the iterated product vanishes.
Cases: doublet pair (SU(2) fundamental, isospin doublet), triplet {+,0,-} (SU(2) adjoint),
SU(3) fundamental (done in SpectralNeutralityTanhChart), SU(4) fundamental (n = 4), and the
boundary collapse. Algebra only; no identification with any physical channel is made here.
-/
namespace QOU.BringsSurface.OtherReps

def mul (e : Int) (p q : Int × Int) : Int × Int :=
  (p.1 * q.2 + q.1 * p.2, p.2 * q.2 + e * (p.1 * q.1))

/-- doublet: weights +u, -u are neutral: (a,b)*(-a,b) has o = 0 (first component 0). -/
theorem doublet_neutral (e a b : Int) : (mul e (a, b) (-a, b)).1 = 0 := by
  simp [mul]; grind

/-- adjoint of SU(2): weights +u, 0, -u are neutral -/
theorem triplet_neutral (e a b : Int) : (mul e (mul e (a, b) (0, 1)) (-a, b)).1 = 0 := by
  simp [mul]; grind

/-- neutral pair has norm b^2 - e a^2 on the second component -/
theorem doublet_second (e a b : Int) : (mul e (a, b) (-a, b)).2 = b * b - e * (a * a) := by
  simp [mul]; grind

/-- SU(4) fundamental, n = 4: first component of the 4-fold product is the odd elementary part
e1 + e3 (cleared of denominators), here written out in the chart coordinates. -/
def E4 (e : Int) (p q r s : Int × Int) : Int :=
  p.1*q.2*r.2*s.2 + q.1*p.2*r.2*s.2 + r.1*p.2*q.2*s.2 + s.1*p.2*q.2*r.2
  + e * (p.1*q.1*r.1*s.2 + p.1*q.1*s.1*r.2 + p.1*r.1*s.1*q.2 + q.1*r.1*s.1*p.2)

theorem E4_is_product (e : Int) (p q r s : Int × Int) :
    (mul e (mul e (mul e p q) r) s).1 = E4 e p q r s := by
  simp [mul, E4]; grind

/-- S4 generators: adjacent transpositions leave the n = 4 neutrality invariant -/
theorem E4_swap12 (e : Int) (p q r s : Int × Int) : E4 e p q r s = E4 e q p r s := by
  simp [E4]; grind
theorem E4_swap23 (e : Int) (p q r s : Int × Int) : E4 e p q r s = E4 e p r q s := by
  simp [E4]; grind
theorem E4_swap34 (e : Int) (p q r s : Int × Int) : E4 e p q r s = E4 e p q s r := by
  simp [E4]; grind

/-- hyperbolic boundary collapse: a boundary pair (o = +1 and o = -1) kills ANY further product
(the product is the undefined pair (0,0)), so every n >= 2 neutral locus contains the boundary strata. -/
theorem boundary_pair_kills (r : Int × Int) : mul 1 (mul 1 (1, 1) (-1, 1)) r = (0, 0) := by
  simp [mul]

/-- circular chart: the pair (1,0)*(-1,0)... infinity pair is the genuine element, norm 1*0-... :
(1,0) and (0,1)-type pairs never collapse: the product of (a,b) and (-a,b) has second component
b^2 + a^2, positive unless both vanish. -/
theorem circular_pair_norm (a b : Int) : (mul (-1) (a, b) (-a, b)).2 = b * b + a * a := by
  simp [mul]; grind

end QOU.BringsSurface.OtherReps
