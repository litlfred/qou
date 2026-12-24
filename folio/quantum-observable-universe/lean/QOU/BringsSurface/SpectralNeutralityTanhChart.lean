/-!
# RGB neutrality in the tanh / arctan chart (core-only)

Three spectral coordinates with additive sum zero (u_R+u_G+u_B = 0) become, in the projective
chart (a,b) = o = tanh u, the single cubic condition
  E(p,q,r) = a1 b2 b3 + a2 b1 b3 + a3 b1 b2 + e * a1 a2 a3 = 0,   (e = +1 tanh, e = -1 tan)
which is exactly "the first component of the triple product vanishes" (product = identity).
In o-terms (b = 1) the tanh case reads  o_R + o_G + o_B + o_R o_G o_B = 0.
Scope: algebra only. Does not identify colour tubes, Bring or SU(2) with anything.
-/
namespace QOU.BringsSurface.SpectralNeutrality

def E (e : Int) (p q r : Int × Int) : Int :=
  p.1 * q.2 * r.2 + q.1 * p.2 * r.2 + r.1 * p.2 * q.2 + e * (p.1 * q.1 * r.1)

/-- E is the first component of the iterated chart product (neutral iff product has o = 0). -/
def mul (e : Int) (p q : Int × Int) : Int × Int :=
  (p.1 * q.2 + q.1 * p.2, p.2 * q.2 + e * (p.1 * q.1))

theorem E_is_triple_product (e : Int) (p q r : Int × Int) :
    (mul e (mul e p q) r).1 = E e p q r := by
  simp [mul, E]; grind

/-- the neutrality condition is S3-symmetric (all permutations of the three colours) -/
theorem E_swap12 (e : Int) (p q r : Int × Int) : E e p q r = E e q p r := by
  simp [E]; grind
theorem E_swap23 (e : Int) (p q r : Int × Int) : E e p q r = E e p r q := by
  simp [E]; grind

/-- hyperbolic chart: if one colour sits at the boundary o = +1, a second colour at o = -1
makes the triple neutral for EVERY value of the third: the neutral surface contains lines. -/
theorem boundary_line (r : Int × Int) : E 1 (1, 1) (-1, 1) r = 0 := by
  simp [E]; grind

/-- converse: with the first colour at o = +1 (b = a), neutrality forces
(1 + o_G)(1 + o_B) = 0, i.e. another colour at o = -1 (when denominators are 1). -/
theorem boundary_forces_partner (a2 a3 : Int) :
    E 1 (1, 1) (a2, 1) (a3, 1) = 0 ↔ (1 + a2) * (1 + a3) = 0 := by
  simp [E]; constructor <;> intro h <;> grind

/-- circular chart: with one colour at infinity (1,0) (theta = pi/2) neutrality reads
q.b r.b = q.a r.a, i.e. t_q t_r = 1: a genuine relation between the other two, no forced boundary. -/
theorem circular_infinity (q r : Int × Int) :
    E (-1) (1, 0) q r = q.2 * r.2 - q.1 * r.1 := by
  simp [E]; grind

end QOU.BringsSurface.SpectralNeutrality
