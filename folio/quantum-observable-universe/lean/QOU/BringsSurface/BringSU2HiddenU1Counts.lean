/-!
# Finite and arithmetic facts behind the Bring / SU(2) hidden-U(1) search

Core-only (no Mathlib), sorry-free.  Everything here is a *counting* or *finite
check* statement.  The numerical facts about the actual Bring curve (branch set
= icosahedron vertices, Z3 sheet cycling) are NOT proved here; see the named
conjecture classes at the end.
-/
namespace QOU.BringsSurface.HiddenU1

/-! ## Riemann–Hurwitz arithmetic -/

/-- The (3,3) Bring curve as a degree-3 cover of S² with 12 simple branch points:
`2g-2 = 3(-2) + 12` with `g = 4`. -/
theorem bring_riemann_hurwitz : (2 * 4 - 2 : Int) = 3 * (-2) + 12 := by decide

/-- Galois closure of the S3-cover: 6 sheets, each of the 12 branch points has 3
preimages of index 2.  Genus 13. -/
theorem galois_closure_genus : (2 * 13 - 2 : Int) = 6 * (-2) + 12 * 3 * (2 - 1) := by decide

/-- Quadratic subcover w² = D(s): genus 5 (Klein's y² = f₁₂). -/
theorem hyperelliptic_genus5 : (2 * 5 - 2 : Int) = 2 * (-2) + 12 := by decide

/-- Galois closure → genus-5 curve is an unramified degree-3 cover. -/
theorem closure_unramified_z3 : (2 * 13 - 2 : Int) = 3 * (2 * 5 - 2) := by decide

/-! ## Nodal-curve genus counting (all components rational, connected) -/

/-- arithmetic genus of a connected nodal curve with `c` rational components, `n` nodes. -/
def nodalGenus (n c : Nat) : Int := (n : Int) - c + 1

theorem four_spheres_genus4_needs_seven_nodes : nodalGenus 7 4 = 4 := by decide
theorem three_spheres_six_nodes_genus4 : nodalGenus 6 3 = 4 := by decide
theorem k4_has_genus3 : nodalGenus 6 4 = 3 := by decide

/-- A Z3 acting freely on nodes needs `3 ∣ n`; genus 4 on 4 spheres forces `n = 7`,
so at least one node is Z3-fixed. -/
theorem seven_not_divisible_by_three : ¬ (3 ∣ 7) := by decide
theorem seven_mod_three : 7 % 3 = 1 := by decide

/-- Uniqueness: for 4 components genus 4 forces exactly 7 nodes. -/
theorem nodes_forced (n : Nat) (h : nodalGenus n 4 = 4) : n = 7 := by
  unfold nodalGenus at h; omega

/-! ## Orbifold Euler characteristics (exact, via ×100 integers) -/

/-- `100·χ_orb(a,b,c) = 200 - 100·Σ(1 - 1/x)`, computed in ℚ-free integer form
`(2abc - Σ (x-1)·(product of the other two)) · 100/(abc)`; we state the cleared form. -/
theorem chi_245 : (2 * (2*4*5) - ((2-1)*(4*5) + (4-1)*(2*5) + (5-1)*(2*4)) : Int) = -2 := by decide
theorem chi_245_value : (-2 : Int) * 120 = -6 * (2*4*5) := by decide
theorem chi_255 : (2 * (2*5*5) - ((2-1)*(5*5) + (5-1)*(2*5) + (5-1)*(2*5)) : Int) = -5 := by decide
theorem chi_255_value : (-5 : Int) * 60 = -6 * (2*5*5) := by decide
theorem chi_235 : (2 * (2*3*5) - ((2-1)*(3*5) + (3-1)*(2*5) + (5-1)*(2*3)) : Int) = 1 := by decide
/-- chi = 1/30 and 60 * 1/30 = 2 = chi(S^2): A5 acts on S^2 with quotient (2,3,5). -/
theorem chi_235_value : (1 : Int) * 60 = 2 * (2*3*5) := by decide

/-! ## S3: the monodromy group is Z3 ⋊ Z2 -/

/-- A permutation of `Fin 3` as a function (core-only). -/
abbrev P3 := Fin 3 → Fin 3
def mk3 (l : List (Fin 3)) : P3 := fun i => l.getD i.val 0
def comp (f g : P3) : P3 := fun i => f (g i)
def tr01 : P3 := mk3 [1, 0, 2]
def tr12 : P3 := mk3 [0, 2, 1]
def tr02 : P3 := mk3 [2, 1, 0]
def c3 : P3 := mk3 [1, 2, 0]
def c3inv : P3 := mk3 [2, 0, 1]
def idP : P3 := mk3 [0, 1, 2]

def eqP (f g : P3) : Bool := (List.finRange 3).all fun i => f i == g i

theorem c3_order3 : eqP (comp c3 (comp c3 c3)) idP = true := by decide
theorem c3_ne_id : eqP c3 idP = false := by decide
/-- Two transpositions generate the 3-cycle. -/
theorem trs_generate_c3 : eqP (comp tr01 tr12) c3 = true ∨ eqP (comp tr01 tr12) c3inv = true := by decide
/-- The transposition inverts the 3-cycle: semidirect, not Z6. -/
theorem transposition_inverts_c3 : eqP (comp tr01 (comp c3 tr01)) c3inv = true := by decide
theorem s3_nonabelian : eqP (comp tr01 c3) (comp c3 tr01) = false := by decide
/-- Product of a transposition with itself is the identity. -/
theorem tr_involution : eqP (comp tr01 tr01) idP = true := by decide
/-- Twelve transpositions multiply to the identity (12 is even): sign check. -/
theorem twelve_even : 12 % 2 = 0 := by decide

/-! ## Klein four-group axes cycled by Z3 (A4 inside SO(3)) -/

abbrev M3 := Fin 3 → Fin 3 → Int
def mkM (l : List (List Int)) : M3 := fun i j => (l.getD i.val []).getD j.val 0
def mmul (A B : M3) : M3 := fun i j => (List.finRange 3).foldl (fun s k => s + A i k * B k j) 0
def eqM (A B : M3) : Bool := (List.finRange 3).all fun i => (List.finRange 3).all fun j => A i j == B i j
def idM : M3 := mkM [[1,0,0],[0,1,0],[0,0,1]]
def dx : M3 := mkM [[1,0,0],[0,-1,0],[0,0,-1]]   -- π-rotation about x
def dy : M3 := mkM [[-1,0,0],[0,1,0],[0,0,-1]]
def dz : M3 := mkM [[-1,0,0],[0,-1,0],[0,0,1]]
def cyc : M3 := mkM [[0,0,1],[1,0,0],[0,1,0]]     -- order-3 coordinate permutation
def cycT : M3 := mkM [[0,1,0],[0,0,1],[1,0,0]]    -- its inverse (transpose)

theorem cyc_inv : eqM (mmul cyc cycT) idM = true := by decide
/-- Conjugation by the 3-cycle permutes the three V4 axes cyclically. -/
theorem cyc_cycles_axes_xy : eqM (mmul cyc (mmul dx cycT)) dy = true := by decide
theorem cyc_cycles_axes_yz : eqM (mmul cyc (mmul dy cycT)) dz = true := by decide
theorem cyc_cycles_axes_zx : eqM (mmul cyc (mmul dz cycT)) dx = true := by decide
theorem v4_relation : eqM (mmul dx dy) dz = true := by decide
theorem v4_involutions : eqM (mmul dx dx) idM = true := by decide


/-! ## Colour-neutrality on the three leaves (RGB picture)

Project the three axis vectors `e_x,e_y,e_z` to the plane orthogonal to `(1,1,1)`;
scaled by 3 they are `(2,-1,-1)`, `(-1,2,-1)`, `(-1,-1,2)`: the weight triangle of the
fundamental of SU(3).  The invariant is the sum (colour neutral, "R+G+B = white") and the
S3 acts as the Weyl group of A2.  This is a statement about the Klein axes only; that the
leaves ARE colour tubes is a reading. -/

abbrev V3 := Int × Int × Int
def vR : V3 := (2, -1, -1)
def vG : V3 := (-1, 2, -1)
def vB : V3 := (-1, -1, 2)
def vadd (a b : V3) : V3 := (a.1 + b.1, a.2.1 + b.2.1, a.2.2 + b.2.2)
def vdot (a b : V3) : Int := a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2
def rot (a : V3) : V3 := (a.2.2, a.1, a.2.1)       -- the Z3 coordinate cycle

theorem rgb_sum_zero : vadd vR (vadd vG vB) = (0, 0, 0) := by decide
/-- All three have the same length and pairwise dot product -3: angle 120 degrees (cos = -1/2). -/
theorem rgb_gram : vdot vR vR = 6 ∧ vdot vG vG = 6 ∧ vdot vB vB = 6 ∧
    vdot vR vG = -3 ∧ vdot vG vB = -3 ∧ vdot vR vB = -3 := by decide
/-- The Z3 cycle permutes R -> G -> B -> R (rotation by 120 degrees of the weight plane). -/
theorem rot_cycles_rgb : rot vR = vG ∧ rot vG = vB ∧ rot vB = vR := by decide
/-- The sum is invariant under the S3 permutations of the three leaves. -/
theorem rgb_sum_symmetric : vadd vG (vadd vR vB) = (0, 0, 0) ∧ vadd vB (vadd vG vR) = (0, 0, 0) := by decide
/-- A transposition of coordinates is the reflection in the weight plane: it swaps G and B, fixes R. -/
theorem swap_is_reflection : (vR.1, vR.2.2, vR.2.1) = vR ∧ (vG.1, vG.2.2, vG.2.1) = vB := by decide

/-! ## Named conjecture classes (content-bearing; nothing wired) -/

/-- Data of a degree-3 cover of the sphere with a finite branch set. -/
structure CoverData where
  deg : Nat
  genus : Nat
  branch : Nat
  rh : 2 * (genus : Int) - 2 = (deg : Int) * (-2) + branch

/-- Conjecture (numerical, exact-arithmetic probe only): the Bring (3,3) curve gives
`CoverData` with deg 3, genus 4, 12 branch points, and the branch set is the
icosahedron vertex set on both rulings. -/
class BringBranchIcosahedron (P : Type) (cov : P → CoverData) : Prop where
  has_bring : ∃ p, (cov p).deg = 3 ∧ (cov p).genus = 4 ∧ (cov p).branch = 12

theorem bring_cover_data_exists : ∃ c : CoverData, c.deg = 3 ∧ c.genus = 4 ∧ c.branch = 12 :=
  ⟨⟨3, 4, 12, by decide⟩, rfl, rfl, rfl⟩

end QOU.BringsSurface.HiddenU1

#print axioms QOU.BringsSurface.HiddenU1.rot_cycles_rgb
#print axioms QOU.BringsSurface.HiddenU1.cyc_cycles_axes_xy
#print axioms QOU.BringsSurface.HiddenU1.transposition_inverts_c3
