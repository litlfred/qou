/-!
# Chart algebras as Cartan subalgebras of M_2, and one-sided ideals of M_2 (core-only)

2x2 integer matrices as quadruples (a,b,c,d) = [[a,b],[c,d]].
* The split chart algebra Z[x]/(x^2-1) (tanh chart) embeds multiplicatively as the diagonal
  (Cartan) subalgebra diag(b+a, b-a); its two characters b+a, b-a are the two boundary points o = -1, +1.
* The circular chart algebra (arctan) embeds as the rotation algebra [[b,-a],[a,b]].
* Left ideal L = {A : A*(0,1)^T = 0} (second column zero) is a left ideal and NOT a right ideal:
  one-sided asymmetry inside a ring with no nontrivial two-sided ideals (M_2 is simple; source: Wikipedia
  "Ideal (ring theory)", the simple-ring statement and the column/row example, read 2026-12-06).
Scope: algebra only. Identification of the Bring surface or colour tubes with any of this is a reading.
-/
namespace QOU.BringsSurface.CartanOneSided

abbrev M2 := Int × Int × Int × Int   -- (a,b,c,d) = [[a,b],[c,d]]

def mm (A B : M2) : M2 :=
  (A.1 * B.1 + A.2.1 * B.2.2.1, A.1 * B.2.1 + A.2.1 * B.2.2.2,
   A.2.2.1 * B.1 + A.2.2.2 * B.2.2.1, A.2.2.1 * B.2.1 + A.2.2.2 * B.2.2.2)

def cmul (e : Int) (p q : Int × Int) : Int × Int :=
  (p.1 * q.2 + q.1 * p.2, p.2 * q.2 + e * (p.1 * q.1))

/-- split chart algebra -> diagonal matrices -/
def diagEmb (p : Int × Int) : M2 := (p.2 + p.1, 0, 0, p.2 - p.1)

theorem diagEmb_mul (p q : Int × Int) : diagEmb (cmul 1 p q) = mm (diagEmb p) (diagEmb q) := by
  simp [diagEmb, cmul, mm]; grind

/-- the two characters of the split chart algebra are the two diagonal entries (boundary points) -/
theorem char_plus (p q : Int × Int) :
    (cmul 1 p q).2 + (cmul 1 p q).1 = (p.2 + p.1) * (q.2 + q.1) := by
  simp [cmul]; grind
theorem char_minus (p q : Int × Int) :
    (cmul 1 p q).2 - (cmul 1 p q).1 = (p.2 - p.1) * (q.2 - q.1) := by
  simp [cmul]; grind

/-- circular chart algebra -> rotation matrices -/
def rotEmb (p : Int × Int) : M2 := (p.2, -p.1, p.1, p.2)

theorem rotEmb_mul (p q : Int × Int) : rotEmb (cmul (-1) p q) = mm (rotEmb p) (rotEmb q) := by
  simp [rotEmb, cmul, mm]; grind

/-- left ideal: matrices with second column zero (A * e2 = 0) -/
def L (A : M2) : Prop := A.2.1 = 0 ∧ A.2.2.2 = 0

theorem L_left_ideal (B A : M2) (h : L A) : L (mm B A) := by
  obtain ⟨h1, h2⟩ := h
  simp [L, mm, h1, h2]

theorem L_add (A B : M2) (hA : L A) (hB : L B) :
    L (A.1 + B.1, A.2.1 + B.2.1, A.2.2.1 + B.2.2.1, A.2.2.2 + B.2.2.2) := by
  obtain ⟨a1, a2⟩ := hA; obtain ⟨b1, b2⟩ := hB
  simp [L, a1, a2, b1, b2]

/-- but L is NOT a right ideal: A = [[1,0],[0,0]] is in L, B = [[0,1],[0,0]], A*B = [[0,1],[0,0]] not in L -/
theorem L_not_right_ideal : ∃ A B : M2, L A ∧ ¬ L (mm A B) := by
  refine ⟨(1, 0, 0, 0), (0, 1, 0, 0), ?_, ?_⟩ <;> simp [L, mm]

end QOU.BringsSurface.CartanOneSided
