import Mathlib.Tactic

/-!
# Fill-in: eliminating a path of new vertices joins its two ends

Bean `qou-g2ph`, gap 2 (the refinement no-go), the algebraic half. Pure algebra over `ℝ`.

A network is a non-negative symmetric conductance `N : V → V → ℝ`. Eliminating `v` (Kron, one
star–mesh step) gives `elim v N x y = N x y + N v x · N v y / deg v` off `v`.

* `elim_mono`: elimination never lowers a conductance.
* `elim_pos`: two neighbours of an eliminated vertex become joined.
* `path_fillin`: if `x`, `v₁, …, vₖ`, `y` is a path of positive conductances and the `vᵢ` are
  eliminated in order, the reduced `x – y` conductance is positive.

**Consequence (the no-go, stated in words).** Two tetrahedra sharing a face have apexes `A_L`,
`A_R` that are not joined. A refinement whose eliminated new vertices contain a path from `A_L`
to `A_R` leaves a positive `A_L – A_R` conductance after reduction, so it cannot be Kron-exact.
Any refinement that splits the shared face with vertices joined to both sides through new
vertices has such a path. The geometric half (shape regularity forces the shared face to be
split, and the fine mesh connects through it) is argued in the bean, not formalised; Kron
reduction being independent of elimination order is cited.
-/

namespace QOU.Brings.FillIn

variable {V : Type*} [Fintype V] [DecidableEq V]

def deg (N : V → V → ℝ) (v : V) : ℝ := ∑ z, N v z

noncomputable def elim (v : V) (N : V → V → ℝ) (x y : V) : ℝ :=
  if x = v ∨ y = v then 0 else N x y + N v x * N v y / deg N v

def Nonneg (N : V → V → ℝ) : Prop := ∀ x y, 0 ≤ N x y
def Symm (N : V → V → ℝ) : Prop := ∀ x y, N x y = N y x

theorem deg_nonneg {N : V → V → ℝ} (h : Nonneg N) (v : V) : 0 ≤ deg N v :=
  Finset.sum_nonneg fun z _ => h v z

theorem deg_pos {N : V → V → ℝ} (h : Nonneg N) {v x : V} (hx : 0 < N v x) : 0 < deg N v :=
  lt_of_lt_of_le hx (Finset.single_le_sum (f := fun z => N v z) (fun z _ => h v z)
    (Finset.mem_univ x))

theorem elim_nonneg {N : V → V → ℝ} (h : Nonneg N) (v : V) : Nonneg (elim v N) := by
  intro x y; unfold elim; split_ifs
  · exact le_rfl
  · exact add_nonneg (h x y) (div_nonneg (mul_nonneg (h v x) (h v y)) (deg_nonneg h v))

theorem elim_symm {N : V → V → ℝ} (h : Symm N) (v : V) : Symm (elim v N) := by
  intro x y; unfold elim
  by_cases hxy : x = v ∨ y = v
  · rw [if_pos hxy, if_pos hxy.symm]
  · rw [if_neg hxy, if_neg (fun h' => hxy h'.symm), h x y, mul_comm (N v x)]

theorem elim_mono {N : V → V → ℝ} (h : Nonneg N) {v x y : V} (hx : x ≠ v) (hy : y ≠ v) :
    N x y ≤ elim v N x y := by
  unfold elim; rw [if_neg (by tauto)]
  have := div_nonneg (mul_nonneg (h v x) (h v y)) (deg_nonneg h v)
  linarith

theorem elim_pos {N : V → V → ℝ} (h : Nonneg N) {v x y : V} (hx : x ≠ v) (hy : y ≠ v)
    (hvx : 0 < N v x) (hvy : 0 < N v y) : 0 < elim v N x y := by
  unfold elim; rw [if_neg (by tauto)]
  have := div_pos (mul_pos hvx hvy) (deg_pos h hvx)
  linarith [h x y]

/-- A path of positive conductances from `x` through the list to `y`. -/
def Chain (N : V → V → ℝ) : V → List V → V → Prop
  | x, [], y => 0 < N x y
  | x, v :: l, y => 0 < N x v ∧ Chain N v l y

theorem chain_mono {N : V → V → ℝ} (h : Nonneg N) (v : V) :
    ∀ (a : V) (l : List V) (y : V), a ≠ v → y ≠ v → v ∉ l → Chain N a l y →
      Chain (elim v N) a l y
  | a, [], y, ha, hy, _, hc => lt_of_lt_of_le hc (elim_mono h ha hy)
  | a, w :: l, y, ha, hy, hv, hc => by
    have hw : w ≠ v := fun e => hv (e ▸ List.mem_cons_self)
    exact ⟨lt_of_lt_of_le hc.1 (elim_mono h ha hw),
      chain_mono h v w l y hw hy (fun m => hv (List.mem_cons_of_mem w m)) hc.2⟩

theorem chain_step {N : V → V → ℝ} (h : Nonneg N) (hs : Symm N) {x v y : V} {l : List V}
    (hx : x ≠ v) (hy : y ≠ v) (hvl : v ∉ l) (hxv : 0 < N x v) (hc : Chain N v l y) :
    Chain (elim v N) x l y := by
  cases l with
  | nil => exact elim_pos h hx hy (by rw [hs]; exact hxv) hc
  | cons w l =>
    have hw : w ≠ v := fun e => hvl (e ▸ List.mem_cons_self)
    exact ⟨elim_pos h hx hw (by rw [hs]; exact hxv) hc.1,
      chain_mono h v w l y hw hy (fun m => hvl (List.mem_cons_of_mem w m)) hc.2⟩

/-- **Fill-in along a path.** -/
theorem path_fillin : ∀ (l : List V) (N : V → V → ℝ) (x y : V), Nonneg N → Symm N →
    l.Nodup → x ∉ l → y ∉ l → Chain N x l y → 0 < (l.foldl (fun M v => elim v M) N) x y
  | [], N, x, y, _, _, _, _, _, hc => hc
  | v :: l, N, x, y, h, hs, hnd, hx, hy, hc => by
    have hxv : x ≠ v := fun e => hx (e ▸ List.mem_cons_self)
    have hyv : y ≠ v := fun e => hy (e ▸ List.mem_cons_self)
    have hvl : v ∉ l := (List.nodup_cons.1 hnd).1
    exact path_fillin l (elim v N) x y (elim_nonneg h v) (elim_symm hs v)
      (List.nodup_cons.1 hnd).2 (fun m => hx (List.mem_cons_of_mem v m))
      (fun m => hy (List.mem_cons_of_mem v m)) (chain_step h hs hxv hyv hvl hc.1 hc.2)

end QOU.Brings.FillIn
