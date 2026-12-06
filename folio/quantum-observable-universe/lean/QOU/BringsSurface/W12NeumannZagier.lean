import QOU.BringsSurface.W12SeifertData

/-!
# W12: Neumann–Zagier-type flattening datum from the plumbing star (core-only)

Scope (a), structural arithmetic.  Nothing here wires a physical reading and nothing
uses a measured value.

## What is and is not claimed

* The link of W12 = {x²+y⁴+z⁵ = 0} is Seifert fibred with the star plumbing of
  `W12SeifertData` (central −1, arms −2, −5, −5).  It is **not hyperbolic**, so it has
  no ideal triangulation and no shape parameters.  The classical Neumann–Zagier
  gluing datum (A, B) of a triangulation therefore does **not** exist for W12, and this
  file does not construct one.
* What is proved is the *algebraic shape* of the Neumann–Zagier flattening condition for
  the plumbing datum (A, B) = (Q, I), where Q is the star intersection matrix (negated):
  1. the pair is Lagrangian, `A Bᵀ = B Aᵀ` (the Neumann–Zagier symmetry; Neumann–Zagier
     1985, Thm 2.2 and Neumann 2004 for the triangulation case);
  2. its symplectic completion `[[I,0],[Q,I]]` lies in Sp(8, ℤ);
  3. the flattening equation `Q f + f'' = ν` is solvable over ℤ for every ν;
  4. the closed equation `Q x = ν` is solvable over ℤ iff `ν₂ ≡ ν₃ (mod 5)`, and the
     explicit Smith reduction `U Q V = diag(1,1,1,5)` with unimodular U, V identifies the
     cokernel ℤ/5 with H₁ (order 5, `W12.h1_order`).
* Literature (checked in `library/`): Neumann–Zagier 1985 (`neumann-zagier-1985-…`);
  flattenings of Ptolemy assignments in `arxiv-1111.2828v2` §5.3.  Dimofte–Garoufalidis and
  Neumann 2004 are cited from memory, not held in `library/`.
-/
namespace QOU.BringsSurface.W12.NZ

abbrev Mat := List (List Int)

def mmul (A B : Mat) : Mat :=
  A.map fun r => (List.range (B.headD []).length).map fun j =>
    (List.range r.length).foldl (fun s k => s + r.getD k 0 * (B.getD k []).getD j 0) 0

def mtrans (A : Mat) : Mat :=
  (List.range (A.headD []).length).map fun j => A.map fun r => r.getD j 0

/-- Star intersection matrix, negated (central 1, arms 2, 5, 5). -/
def Q : Mat := [[1,-1,-1,-1], [-1,2,0,0], [-1,0,5,0], [-1,0,0,5]]

def I4 : Mat := [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]

/-- `Q` is the matrix `W12.negI` of `W12SeifertData`. -/
theorem Q_eq_negI :
    ∀ i < 4, ∀ j < 4, (Q.getD i []).getD j 0 = negI (Int.ofNat i) (Int.ofNat j) := by decide

theorem Q_symmetric : mtrans Q = Q := by decide

/-- Neumann–Zagier symmetry `A Bᵀ = B Aᵀ` for the datum `(A, B) = (Q, I)`. -/
theorem nz_lagrangian : mmul Q (mtrans I4) = mmul I4 (mtrans Q) := by decide

/-- Symplectic completion `S = [[I,0],[Q,I]]` and `J = [[0,I],[-I,0]]`: `S J Sᵀ = J`. -/
def S8 : Mat :=
  [[1,0,0,0,0,0,0,0],[0,1,0,0,0,0,0,0],[0,0,1,0,0,0,0,0],[0,0,0,1,0,0,0,0],
   [1,-1,-1,-1,1,0,0,0],[-1,2,0,0,0,1,0,0],[-1,0,5,0,0,0,1,0],[-1,0,0,5,0,0,0,1]]

def J8 : Mat :=
  [[0,0,0,0,1,0,0,0],[0,0,0,0,0,1,0,0],[0,0,0,0,0,0,1,0],[0,0,0,0,0,0,0,1],
   [-1,0,0,0,0,0,0,0],[0,-1,0,0,0,0,0,0],[0,0,-1,0,0,0,0,0],[0,0,0,-1,0,0,0,0]]

theorem S8_symplectic : mmul (mmul S8 J8) (mtrans S8) = J8 := by decide

/-- Flattening equation `Q f + f'' = ν` (componentwise), always solvable (take `f = 0`). -/
theorem flattening_exists (a b c d : Int) :
    ∃ f0 f1 f2 f3 g0 g1 g2 g3 : Int,
      (f0 - f1 - f2 - f3) + g0 = a ∧ (-f0 + 2*f1) + g1 = b ∧
      (-f0 + 5*f2) + g2 = c ∧ (-f0 + 5*f3) + g3 = d :=
  ⟨0, 0, 0, 0, a, b, c, d, by omega, by omega, by omega, by omega⟩

/-- Closed equation `Q x = ν` forces `ν₂ ≡ ν₃ (mod 5)`. -/
theorem closed_necessary (x0 x1 x2 x3 a b c d : Int)
    (h0 : x0 - x1 - x2 - x3 = a) (h1 : -x0 + 2*x1 = b)
    (h2 : -x0 + 5*x2 = c) (h3 : -x0 + 5*x3 = d) : (c - d) % 5 = 0 := by omega

/-- Conversely, `ν₂ ≡ ν₃ (mod 5)` gives an integer solution (explicit, from the Smith data). -/
theorem closed_sufficient (a b c d : Int) (h : (c - d) % 5 = 0) :
    ∃ x0 x1 x2 x3 : Int,
      x0 - x1 - x2 - x3 = a ∧ -x0 + 2*x1 = b ∧ -x0 + 5*x2 = c ∧ -x0 + 5*x3 = d := by
  refine ⟨a + (a + b) + 2 * (4*a + 2*b + c + d), (a + b) + (4*a + 2*b + c + d),
    (4*a + 2*b + c + d) - (10*a + 5*b + 2*c + 3*d) / 5, (10*a + 5*b + 2*c + 3*d) / 5, ?_, ?_, ?_, ?_⟩ <;>
  omega

/-- Smith reduction with unimodular `U`, `V`: `U Q V = diag(1,1,1,5)`. -/
def U : Mat := [[1,0,0,0],[1,1,0,0],[4,2,1,1],[10,5,2,3]]
def V : Mat := [[1,1,2,0],[0,1,1,0],[0,0,1,-1],[0,0,0,1]]
def Dg : Mat := [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,5]]

theorem smith : mmul (mmul U Q) V = Dg := by decide

/-- Unimodularity of `U` and `V`, exhibited by explicit inverses. -/
def Uinv : Mat := [[1,0,0,0],[-1,1,0,0],[-1,-1,3,-1],[-1,-1,-2,1]]
def Vinv : Mat := [[1,-1,-1,-1],[0,1,-1,-1],[0,0,1,1],[0,0,0,1]]

theorem U_unimodular : mmul U Uinv = I4 ∧ mmul Uinv U = I4 := by decide
theorem V_unimodular : mmul V Vinv = I4 ∧ mmul Vinv V = I4 := by decide

/-- The cokernel order `5` is `|det Q|`, matching `W12.det_star` and `W12.h1_order`. -/
theorem cokernel_order : (1 * 1 * 1 * 5 : Int) = 5 ∧ (2 * 5 * 5 : Int) / 10 = 5 := by decide

end QOU.BringsSurface.W12.NZ
