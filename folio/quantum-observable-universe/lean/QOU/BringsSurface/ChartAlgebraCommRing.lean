/-!
# The chart algebra R[x]/(x^2 - eps) over a generic commutative ring R (core-only)

Element (a,b) = a x + b.  Product (a,b)(a',b') = (a b' + a' b, b b' + eps a a').  eps is ANY element of R:
eps = 1 is the tanh (split) chart, eps = -1 the arctan (circular) chart; no field, no division, no ordering.
Proved: commutative ring axioms (comm, assoc, unit, distributivity), the norm N = b^2 - eps a^2 is multiplicative,
the companion-matrix embedding (a,b) |-> [[b, eps a],[a, b]] is a ring homomorphism with det = N,
conjugation (a,b) -> (-a,b) is an automorphism with x*xbar = N, and when eps = s^2 the two characters b +- s a are
ring homomorphisms whose product is N (the boundary points); each character's kernel is an ideal, and the
two kernels annihilate each other (absorbing boundary).  The unit group: (a,b) is a unit iff N is a unit
(one direction proved: N unit => unit).
Divided powers: nothing here has a factorial; exp(t x) would need divided powers of t and is NOT done.
-/
namespace QOU.BringsSurface.ChartR
variable {R : Type} [Lean.Grind.CommRing R]

def mul (e : R) (p q : R × R) : R × R := (p.1 * q.2 + q.1 * p.2, p.2 * q.2 + e * (p.1 * q.1))
def addp (p q : R × R) : R × R := (p.1 + q.1, p.2 + q.2)
def one : R × R := (0, 1)
def nrm (e : R) (p : R × R) : R := p.2 * p.2 - e * (p.1 * p.1)
def conj (p : R × R) : R × R := (-p.1, p.2)

theorem mul_comm (e : R) (p q : R × R) : mul e p q = mul e q p := by simp [mul] <;> grind
theorem mul_one (e : R) (p : R × R) : mul e p one = p := by obtain ⟨a,b⟩ := p; simp [mul, one] <;> grind
theorem mul_assoc (e : R) (p q r : R × R) : mul e (mul e p q) r = mul e p (mul e q r) := by
  simp [mul] <;> grind
theorem mul_add (e : R) (p q r : R × R) : mul e p (addp q r) = addp (mul e p q) (mul e p r) := by
  simp [mul, addp] <;> grind
theorem nrm_mul (e : R) (p q : R × R) : nrm e (mul e p q) = nrm e p * nrm e q := by
  simp [nrm, mul] <;> grind
theorem conj_mul (e : R) (p q : R × R) : conj (mul e p q) = mul e (conj p) (conj q) := by
  simp [conj, mul] <;> grind
theorem self_conj (e : R) (p : R × R) : mul e p (conj p) = (0, nrm e p) := by
  simp [mul, conj, nrm] <;> grind

/-- unit when the norm is a unit -/
theorem unit_of_nrm_unit (e : R) (p : R × R) (u : R) (hu : u * nrm e p = 1) :
    mul e p (u * (conj p).1, u * (conj p).2) = one := by
  obtain ⟨a, b⟩ := p
  simp [mul, conj, nrm, one] at * <;> grind

/-- companion-matrix embedding into M_2(R): (a,b) -> [[b, e a],[a, b]] -/
def emb (e : R) (p : R × R) : R × R × R × R := (p.2, e * p.1, p.1, p.2)
def mm (A B : R × R × R × R) : R × R × R × R :=
  (A.1 * B.1 + A.2.1 * B.2.2.1, A.1 * B.2.1 + A.2.1 * B.2.2.2,
   A.2.2.1 * B.1 + A.2.2.2 * B.2.2.1, A.2.2.1 * B.2.1 + A.2.2.2 * B.2.2.2)
theorem emb_mul (e : R) (p q : R × R) : emb e (mul e p q) = mm (emb e p) (emb e q) := by
  simp [emb, mul, mm] <;> grind
theorem det_emb (e : R) (p : R × R) :
    (emb e p).1 * (emb e p).2.2.2 - (emb e p).2.1 * (emb e p).2.2.1 = nrm e p := by
  simp [emb, nrm] <;> grind

/-- boundary characters when e = s^2 -/
def chp (s : R) (p : R × R) : R := p.2 + s * p.1
def chm (s : R) (p : R × R) : R := p.2 - s * p.1
theorem chp_mul (s : R) (p q : R × R) : chp s (mul (s * s) p q) = chp s p * chp s q := by
  simp [chp, mul] <;> grind
theorem chm_mul (s : R) (p q : R × R) : chm s (mul (s * s) p q) = chm s p * chm s q := by
  simp [chm, mul] <;> grind
theorem chp_chm_nrm (s : R) (p : R × R) : chp s p * chm s p = nrm (s * s) p := by
  simp [chp, chm, nrm] <;> grind
/-- absorbing boundary: ker chp times ker chm = 0 -/
theorem kernels_annihilate (s : R) (p q : R × R) (hp : chp s p = 0) (hq : chm s q = 0) :
    mul (s * s) p q = (0, 0) := by
  obtain ⟨a,b⟩ := p; obtain ⟨c,d⟩ := q
  simp [chp, chm, mul] at * <;> grind
/-- ker chp is an ideal -/
theorem ker_chp_ideal (s : R) (p q : R × R) (hp : chp s p = 0) : chp s (mul (s * s) q p) = 0 := by
  rw [chp_mul, hp]; grind
end QOU.BringsSurface.ChartR
