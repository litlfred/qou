import Mathlib.Tactic

set_option autoImplicit false

/-!
# Cells of the closed layers `L_n`

`L_n` is the set of points of the lattice `x + y + z` even with
`|2x-1| + |2y-1| + |2z-1| ≤ 2n + 1`. Its tetrahedra are inscribed in unit cubes, its octahedra are
centred at the points with odd coordinate sum.

In the coordinates `x = m₁ + m₂ + 1`, `y = m₁ + m₃ + 1`, `z = m₁ + m₄ + 1` with `∑ mᵢ = -1`, the
layer is `-(n+1) ≤ 2 mᵢ ≤ n` and the edges change one `mᵢ` by `1` and another by `-1`. The lemmas
`tet_ij`, `oct_ij` give the number of cells at such an edge.
-/

namespace QOU.Nuclear.ClosedLayer

/-- Points of `ℤ³`; the lattice consists of those with even coordinate sum. -/
abbrev Pt := ℤ × ℤ × ℤ
/-- `P` is a lattice point of the closed layer `L_n`. -/
def InL (n : ℕ) (P : Pt) : Prop :=
  (P.1 + P.2.1 + P.2.2) % 2 = 0 ∧ |2 * P.1 - 1| + |2 * P.2.1 - 1| + |2 * P.2.2 - 1| ≤ 2 * n + 1
instance (n : ℕ) (P : Pt) : Decidable (InL n P) := by unfold InL; infer_instance
/-- The twelve differences of adjacent lattice points. -/
def dirs : List Pt := [(1,1,0),(1,-1,0),(-1,1,0),(-1,-1,0),(1,0,1),(1,0,-1),(-1,0,1),(-1,0,-1),
  (0,1,1),(0,1,-1),(0,-1,1),(0,-1,-1)]
/-- Vertices of the unit cube. -/
def cube : List Pt := [(0,0,0),(0,0,1),(0,1,0),(0,1,1),(1,0,0),(1,0,1),(1,1,0),(1,1,1)]
/-- Vertices of the octahedron around the origin. -/
def units : List Pt := [(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
/-- The tetrahedron inscribed in the unit cube at `r` lies in `L_n`. -/
def TetIn (n : ℕ) (r : Pt) : Prop :=
  ∀ v ∈ cube, (r.1 + v.1 + (r.2.1 + v.2.1) + (r.2.2 + v.2.2)) % 2 = 0 → InL n (r + v)
instance (n : ℕ) (r : Pt) : Decidable (TetIn n r) := by unfold TetIn; infer_instance
/-- The octahedron with centre `c` lies in `L_n`. -/
def OctIn (n : ℕ) (c : Pt) : Prop := ∀ v ∈ units, InL n (c + v)
instance (n : ℕ) (r : Pt) : Decidable (OctIn n r) := by unfold OctIn; infer_instance
/-- Number of tetrahedra of `L_n` with the edge `P, P + d`. -/
def tet (n : ℕ) (P d : Pt) : ℕ := (cube.map fun s => if d + s ∈ cube ∧ TetIn n (P - s) then 1 else 0).sum
/-- Number of octahedra of `L_n` with the edge `P, P + d`. -/
def oct (n : ℕ) (P d : Pt) : ℕ := (units.map fun s => if d + s ∈ units ∧ OctIn n (P - s) then 1 else 0).sum
theorem abs3 (a b c N : ℤ) : |a| + |b| + |c| ≤ N ↔ a+b+c ≤ N ∧ a+b-c ≤ N ∧ a-b+c ≤ N ∧ a-b-c ≤ N ∧
   -a+b+c ≤ N ∧ -a+b-c ≤ N ∧ -a-b+c ≤ N ∧ -a-b-c ≤ N := by
  rcases abs_cases a with h | h <;> rcases abs_cases b with h' | h' <;> rcases abs_cases c with h'' | h'' <;>
    constructor <;> intro H <;> (try refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩) <;> omega
theorem inL_iff (n : ℕ) (x y z : ℤ) : InL n (x,y,z) ↔ (x+y+z)%2 = 0 ∧
   x+y+z ≤ n+2 ∧ x+y-z ≤ n+1 ∧ x-y+z ≤ n+1 ∧ x-y-z ≤ n ∧ -x+y+z ≤ n+1 ∧ -x+y-z ≤ n ∧ -x-y+z ≤ n ∧ -x-y-z ≤ (n:ℤ)-1 := by
  simp only [InL, abs3]; omega
set_option maxHeartbeats 1600000 in
theorem tetIn_even (n : ℕ) (x y z : ℤ) (h : (x+y+z)%2 = 0) : TetIn n (x,y,z) ↔
  x + y + z ≤ (n:ℤ) + (0) ∧ x + y - z ≤ (n:ℤ) + (-1) ∧ x - y + z ≤ (n:ℤ) + (-1) ∧ x - y - z ≤ (n:ℤ) + (0) ∧ -x + y + z ≤ (n:ℤ) + (-1) ∧ -x + y - z ≤ (n:ℤ) + (0) ∧ -x - y + z ≤ (n:ℤ) + (0) ∧ -x - y - z ≤ (n:ℤ) + (-1) := by
  simp only [TetIn, cube, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true, Prod.mk_add_mk, inL_iff]
  omega
set_option maxHeartbeats 1600000 in
theorem tetIn_odd (n : ℕ) (x y z : ℤ) (h : (x+y+z)%2 = 1) : TetIn n (x,y,z) ↔
  x + y + z ≤ (n:ℤ) + (-1) ∧ x + y - z ≤ (n:ℤ) + (0) ∧ x - y + z ≤ (n:ℤ) + (0) ∧ x - y - z ≤ (n:ℤ) + (-1) ∧ -x + y + z ≤ (n:ℤ) + (0) ∧ -x + y - z ≤ (n:ℤ) + (-1) ∧ -x - y + z ≤ (n:ℤ) + (-1) ∧ -x - y - z ≤ (n:ℤ) + (0) := by
  simp only [TetIn, cube, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true, Prod.mk_add_mk, inL_iff]
  omega
set_option maxHeartbeats 1600000 in
theorem octIn_iff (n : ℕ) (x y z : ℤ) (h : (x+y+z)%2 = 1) : OctIn n (x,y,z) ↔
  x + y + z ≤ (n:ℤ) + (1) ∧ x + y - z ≤ (n:ℤ) + (0) ∧ x - y + z ≤ (n:ℤ) + (0) ∧ x - y - z ≤ (n:ℤ) + (-1) ∧ -x + y + z ≤ (n:ℤ) + (0) ∧ -x + y - z ≤ (n:ℤ) + (-1) ∧ -x - y + z ≤ (n:ℤ) + (-1) ∧ -x - y - z ≤ (n:ℤ) + (-2) := by
  simp only [OctIn, units, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true, Prod.mk_add_mk, inL_iff]
  omega
/-- A box that contains `L_n`. -/
def box (n : ℕ) : Finset Pt := (Finset.Icc (-(n:ℤ)) (n+1))
  ×ˢ (Finset.Icc (-(n:ℤ)) (n+1))
  ×ˢ (Finset.Icc (-(n:ℤ)) (n+1))

variable {M : Type*} [AddCommMonoid M]
/-- Sum of `f t o` over the edges of `L_n` in direction `d`, where `t`, `o` are the numbers of
tetrahedra and octahedra of `L_n` at the edge. -/
def dirSum (n : ℕ) (f : ℕ → ℕ → M) (d : Pt) : M :=
  ∑ P ∈ (box n).filter fun P => InL n P ∧ InL n (P + d), f (tet n P d) (oct n P d)
theorem tet_01 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n ((u+1)+w+1, (u+1)+a+1, (u+1)+b+1) (0,-1,-1) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_01 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n ((u+1)+w+1, (u+1)+a+1, (u+1)+b+1) (0,-1,-1) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_02 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n ((u+1)+a+1, (u+1)+w+1, (u+1)+b+1) (-1,0,-1) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_02 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n ((u+1)+a+1, (u+1)+w+1, (u+1)+b+1) (-1,0,-1) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_03 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n ((u+1)+a+1, (u+1)+b+1, (u+1)+w+1) (-1,-1,0) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_03 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n ((u+1)+a+1, (u+1)+b+1, (u+1)+w+1) (-1,-1,0) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_10 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n (w+(u+1)+1, w+a+1, w+b+1) (0,1,1) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_10 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n (w+(u+1)+1, w+a+1, w+b+1) (0,1,1) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_12 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n (a+(u+1)+1, a+w+1, a+b+1) (-1,1,0) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_12 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n (a+(u+1)+1, a+w+1, a+b+1) (-1,1,0) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_13 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n (a+(u+1)+1, a+b+1, a+w+1) (-1,0,1) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_13 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n (a+(u+1)+1, a+b+1, a+w+1) (-1,0,1) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_20 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n (w+a+1, w+(u+1)+1, w+b+1) (1,0,1) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_20 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n (w+a+1, w+(u+1)+1, w+b+1) (1,0,1) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_21 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n (a+w+1, a+(u+1)+1, a+b+1) (1,-1,0) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_21 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n (a+w+1, a+(u+1)+1, a+b+1) (1,-1,0) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_23 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n (a+b+1, a+(u+1)+1, a+w+1) (0,-1,1) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_23 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n (a+b+1, a+(u+1)+1, a+w+1) (0,-1,1) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_30 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n (w+a+1, w+b+1, w+(u+1)+1) (1,1,0) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_30 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n (w+a+1, w+b+1, w+(u+1)+1) (1,1,0) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_31 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n (a+w+1, a+b+1, a+(u+1)+1) (1,0,-1) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_31 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n (a+w+1, a+b+1, a+(u+1)+1) (1,0,-1) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega
theorem tet_32 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   tet n (a+b+1, a+w+1, a+(u+1)+1) (0,1,-1) = (if 2*a+2 ≤ n ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*a ∧ -(n:ℤ)+1 ≤ 2*b then 1 else 0) := by
  simp only [tet, cube, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  congr 1 <;> refine if_congr ?_ rfl rfl
  · rw [tetIn_odd _ _ _ _ (by omega)]; omega
  · rw [tetIn_even _ _ _ _ (by omega)]; omega
theorem oct_32 (n : ℕ) (u w a b : ℤ) (h : u+w+a+b = -2) (hu : -(n:ℤ)-1 ≤ 2*u ∧ 2*u+2 ≤ n) (hw : -(n:ℤ)-1 ≤ 2*w ∧ 2*w+2 ≤ n)
   (ha : -(n:ℤ)-1 ≤ 2*a ∧ 2*a ≤ n) (hb : -(n:ℤ)-1 ≤ 2*b ∧ 2*b ≤ n) :
   oct n (a+b+1, a+w+1, a+(u+1)+1) (0,1,-1) = (if -(n:ℤ)+1 ≤ 2*a ∧ 2*b+2 ≤ n then 1 else 0) + (if -(n:ℤ)+1 ≤ 2*b ∧ 2*a+2 ≤ n then 1 else 0) := by
  simp only [oct, units, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
  norm_num
  rw [add_comm]
  congr 1 <;> refine if_congr ?_ rfl rfl
  all_goals rw [octIn_iff _ _ _ _ (by omega)]; omega

end QOU.Nuclear.ClosedLayer
