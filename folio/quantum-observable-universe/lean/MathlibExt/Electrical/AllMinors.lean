import MathlibExt.Electrical.MatrixTree

/-!
# The all-minors matrix-tree theorem over a commutative ring

`c x y` is a conductance from `x` to `y` on a finite set `V`, in a commutative ring `R`. The row of
the Laplacian at `x` is `rowLap c x = ∑ y, c x y • (e_x - e_y)`. Fix a set `A` of vertices and a map
`b : V → V`, and replace the row of each `a ∈ A` by the unit vector `e_{b a}`. If `b` is injective on
`A`, the determinant of these rows is, up to sign, the minor of the Laplacian with the rows `A` and
the columns `b(A)` removed.

* `det_rows`: this determinant is the sum, over all maps `f` that fix every vertex of `A` and lead
  every vertex to `A`, of `∏ x ∉ A, c x (f x)` times the determinant of the map `a ↦ root f (b a)`
  on `A`: the sign of a permutation of `A`, or `0`.
* `D_block`: a determinant whose rows outside the image of an injection are unit vectors is the
  determinant of the rows inside.

The case of one removed row is the matrix-tree theorem of `MatrixTree.lean`. The proof uses only
that the determinant is multilinear and alternating.

## References

* S. Chaiken, *A combinatorial proof of the all minors matrix tree theorem*, SIAM J. Algebraic
  Discrete Methods 3 (1982) 319–329.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical.AllMinors

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]

/-- The unit vector at `x`. -/
def e (R : Type*) [CommRing R] (x : V) : V → R := fun y => if x = y then 1 else 0

/-- The determinant of a family of rows. -/
noncomputable def D : (V → R) [⋀^V]→ₗ[R] R := (Pi.basisFun R V).det

theorem basis_eq : (fun x : V => e R x) = Pi.basisFun R V := by
  funext x y; simp [e, Pi.single_apply, eq_comm]

theorem D_e : D (fun x : V => e R x) = 1 := by
  rw [basis_eq]; exact (Pi.basisFun R V).det_self

theorem expand (v : V → R) : v = ∑ x, v x • e R x := by
  funext y; simp [e]

/-- `D` of the images of a family under a linear map. -/
theorem D_comp (φ : Module.End R (V → R)) (m : V → V → R) :
    D (fun x => φ (m x)) = D (fun x => φ (e R x)) * D m := by
  have h1 := (Pi.basisFun R V).det_comp φ m
  have h2 := (Pi.basisFun R V).det_comp φ (Pi.basisFun R V)
  rw [(Pi.basisFun R V).det_self, mul_one] at h2
  have h3 : (φ ∘ ⇑(Pi.basisFun R V)) = fun x => φ (e R x) := by
    rw [← basis_eq]; rfl
  rw [h3] at h2
  change D (φ ∘ m) = _
  rw [D, h1, ← h2]

/-- The linear map with given values on the unit vectors. -/
noncomputable def lin (m : V → V → R) : Module.End R (V → R) := (Pi.basisFun R V).constr R m

theorem lin_e (m : V → V → R) (x : V) : lin m (e R x) = m x := by
  rw [show e R x = Pi.basisFun R V x from congrFun basis_eq x]
  exact (Pi.basisFun R V).constr_basis R _ x

/-- Composition of rows: if `w x = ∑ y, m x y • q y` then `D w = D q * D m`. -/
theorem D_mul (q m : V → V → R) : D (fun x => ∑ y, m x y • q y) = D q * D m := by
  have h := D_comp (lin q) m
  have h1 : ∀ x, lin q (m x) = ∑ y, m x y • q y := by
    intro x
    conv_lhs => rw [expand (m x)]
    simp only [map_sum, map_smul, lin_e]
  simp only [h1, lin_e] at h
  exact h

/-! ## Row operations and rows that are unit vectors -/

/-- Adding combinations of the rows outside `A` to the rows in `A` keeps the determinant. -/
theorem D_addRows (A : Finset V) (q : V → V → R) (u : V → V → R) :
    D (fun x => if x ∈ A then q x + ∑ y ∈ univ.filter (· ∉ A), u x y • q y else q x) = D q := by
  have hU : ∀ B ⊆ A, D (fun x => if x ∈ B then
      q x + ∑ y ∈ univ.filter (· ∉ A), u x y • q y else q x) = D q := by
    intro B
    induction B using Finset.induction_on with
    | empty => intro _; simp
    | insert a B ha ih =>
      intro hB
      have haA : a ∈ A := hB (mem_insert_self _ _)
      set F : V → V → R := fun x => if x ∈ B then
        q x + ∑ y ∈ univ.filter (· ∉ A), u x y • q y else q x with hF
      have h1 : (fun x => if x ∈ insert a B then
          q x + ∑ y ∈ univ.filter (· ∉ A), u x y • q y else q x)
          = Function.update F a (q a + ∑ y ∈ univ.filter (· ∉ A), u a y • q y) := by
        funext x
        by_cases hx : x = a
        · subst hx; rw [Function.update_self, if_pos (mem_insert_self _ _)]
        · rw [Function.update_of_ne hx, hF]; simp [hx]
      have h2 : Function.update F a (q a) = F := by
        rw [Function.update_eq_self_iff]; simp [hF, ha]
      rw [h1, AlternatingMap.map_update_add, h2, ih ((subset_insert _ _).trans hB),
        AlternatingMap.map_update_sum, sum_eq_zero, add_zero]
      intro y hy
      have hyA : y ∉ A := by simpa using hy
      have hya : a ≠ y := fun h => hyA (h ▸ haA)
      have hyF : F y = q y := by
        simp [hF, show y ∉ B from fun h => hyA (hB (mem_insert_of_mem h))]
      rw [AlternatingMap.map_update_smul, ← hyF, AlternatingMap.map_update_self _ _ hya, smul_zero]
  exact hU A Subset.rfl

/-- Only the part of `m a` on `A` matters, when the rows outside `A` are unit vectors. -/
theorem D_restrict (A : Finset V) (m : V → V → R) :
    D (fun x => if x ∈ A then m x else e R x) =
      D (fun x => if x ∈ A then (fun y => if y ∈ A then m x y else 0) else e R x) := by
  rw [← D_addRows A (fun x => if x ∈ A then (fun y => if y ∈ A then m x y else 0) else e R x) m]
  congr 1
  funext x
  by_cases hx : x ∈ A
  · simp only [if_pos hx]
    funext z
    have : ∀ y ∈ univ.filter (· ∉ A), (m x y • if y ∈ A then
        (fun z => if z ∈ A then m y z else 0) else e R y) = m x y • e R y := by
      intro y hy
      rw [if_neg (by simpa using hy)]
    rw [sum_congr rfl this]
    simp only [Pi.add_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, e, mul_ite,
      mul_one, mul_zero, sum_ite_eq', mem_filter, mem_univ, true_and]
    by_cases hz : z ∈ A <;> simp [hz]
  · simp only [if_neg hx]

section Block

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Vectors on `ι` pushed to `V` along `ν`. -/
def push (ν : ι → V) (w : ι → R) : V → R := ∑ i, w i • e R (ν i)

theorem push_apply (ν : ι ↪ V) (w : ι → R) (j : ι) : push ν w (ν j) = w j := by
  simp [push, e, ν.injective.eq_iff]

theorem extend_update (ν : ι ↪ V) (g : ι → V → R) (h : V → V → R) (i : ι) (v : V → R) :
    Function.extend ν (Function.update g i v) h
      = Function.update (Function.extend ν g h) (ν i) v := by
  funext x
  by_cases hx : ∃ j, ν j = x
  · obtain ⟨j, rfl⟩ := hx
    rw [ν.injective.extend_apply]
    by_cases hj : j = i
    · subst hj; simp
    · rw [Function.update_of_ne hj, Function.update_of_ne (ν.injective.ne hj),
        ν.injective.extend_apply]
  · have hxi : x ≠ ν i := fun h => hx ⟨i, h.symm⟩
    rw [Function.extend_apply' _ _ _ hx, Function.update_of_ne hxi, Function.extend_apply' _ _ _ hx]

/-- The rows at `ν i` are free, all other rows are unit vectors. -/
noncomputable def blockD (ν : ι ↪ V) : (ι → R) [⋀^ι]→ₗ[R] R where
  toFun w := D (Function.extend ν (fun i => push ν (w i)) (e R))
  map_update_add' := by
    intro _ w i v v'
    have h : ∀ v, (fun j => push ν (Function.update w i v j))
        = Function.update (fun j => push ν (w j)) i (push ν v) := by
      intro v; funext j
      by_cases hj : j = i
      · subst hj; simp
      · simp [hj]
    have hp : push ν (v + v') = push ν v + push ν v' := by
      simp [push, add_smul, sum_add_distrib]
    have hd : ‹DecidableEq ι› = ‹DecidableEq ι› := rfl
    convert (D (V := V) (R := R)).map_update_add (Function.extend ν (fun i => push ν (w i)) (e R))
      (ν i) (push ν v) (push ν v') using 2
    · rw [← hp, ← extend_update, ← h]
    · rw [← extend_update, ← h]
    · rw [← extend_update, ← h]
  map_update_smul' := by
    intro _ w i a v
    have h : ∀ v, (fun j => push ν (Function.update w i v j))
        = Function.update (fun j => push ν (w j)) i (push ν v) := by
      intro v; funext j
      by_cases hj : j = i
      · subst hj; simp
      · simp [hj]
    have hp : push ν (a • v) = a • push ν v := by
      simp [push, smul_sum, mul_smul]
    convert (D (V := V) (R := R)).map_update_smul (Function.extend ν (fun i => push ν (w i)) (e R))
      (ν i) a (push ν v) using 2
    · rw [← hp, ← extend_update, ← h]
    · rw [← extend_update, ← h]
  map_eq_zero_of_eq' := by
    intro w i j hw hij
    refine (D (V := V) (R := R)).map_eq_zero_of_eq _ ?_ (ν.injective.ne hij)
    rw [ν.injective.extend_apply, ν.injective.extend_apply, hw]

theorem blockD_eq (ν : ι ↪ V) (w : ι → ι → R) : blockD ν w = D w := by
  have h := (blockD (V := V) (R := R) ν).eq_smul_basis_det (Pi.basisFun R ι)
  have h1 : blockD ν (Pi.basisFun R ι) = (1 : R) := by
    rw [← basis_eq]
    refine Eq.trans (congrArg D ?_) (D_e (V := V) (R := R))
    funext x
    by_cases hx : ∃ j, ν j = x
    · obtain ⟨j, rfl⟩ := hx
      rw [ν.injective.extend_apply]
      simp [push, e]
    · rw [Function.extend_apply' _ _ _ hx]
  rw [h, h1, one_smul]; rfl

/-- **Block determinants.** If the rows outside the image of `ν` are unit vectors, the determinant
is that of the inner block. -/
theorem D_block (ν : ι ↪ V) (m : ι → V → R) :
    D (Function.extend ν m (e R)) = D (fun i j => m i (ν j)) := by
  set A : Finset V := univ.map ν
  have hA : ∀ x, x ∈ A ↔ ∃ i, ν i = x := by simp [A]
  have h := D_restrict A (Function.extend ν m (e R))
  have h1 : (fun x => if x ∈ A then Function.extend ν m (e R) x else e R x)
      = Function.extend ν m (e R) := by
    funext x
    split_ifs with hx
    · rfl
    · rw [Function.extend_apply' _ _ _ (fun h => hx ((hA x).2 h))]
  rw [h1] at h
  rw [h, ← blockD_eq ν]
  refine congrArg D ?_
  funext x
  by_cases hx : ∃ i, ν i = x
  · obtain ⟨i, rfl⟩ := hx
    rw [if_pos ((hA _).2 ⟨i, rfl⟩), ν.injective.extend_apply, ν.injective.extend_apply]
    funext y
    by_cases hy : ∃ j, ν j = y
    · obtain ⟨j, rfl⟩ := hy
      rw [if_pos ((hA _).2 ⟨j, rfl⟩), push_apply]
    · rw [if_neg (fun h => hy ((hA y).1 h)), push, Finset.sum_apply]
      refine (sum_eq_zero fun j _ => ?_).symm
      simp [e, show ν j ≠ y from fun h => hy ⟨j, h⟩]
  · rw [if_neg (fun h => hx ((hA x).1 h)), Function.extend_apply' _ _ _ hx]

end Block

/-! ## Maps that lead to `A` -/

/-- `f` fixes every vertex of `A` and leads every vertex to `A`. -/
def Leads (A : Finset V) (f : V → V) : Prop := (∀ a ∈ A, f a = a) ∧ ∀ x, f^[Fintype.card V] x ∈ A

instance (A : Finset V) : DecidablePred (Leads A) := fun f => by unfold Leads; infer_instance

/-- The vertex of `A` to which `f` leads `x`. -/
def root (f : V → V) (x : V) : V := f^[Fintype.card V] x

variable {A : Finset V} {f : V → V}

theorem Leads.root_mem (hf : Leads A f) (x : V) : root f x ∈ A := hf.2 x

theorem Leads.root_step (hf : Leads A f) (x : V) : root f (f x) = root f x := by
  rw [root, ← Function.iterate_succ_apply, Function.iterate_succ_apply']
  exact hf.1 _ (hf.2 x)

theorem iterate_fix (h : ∀ a ∈ A, f a = a) {a : V} (ha : a ∈ A) (n : ℕ) : f^[n] a = a :=
  Function.iterate_fixed (h a ha) n

theorem Leads.root_of_mem (hf : Leads A f) {a : V} (ha : a ∈ A) : root f a = a :=
  iterate_fix hf.1 ha _

/-- A map that fixes `A` leads to `A` as soon as every vertex reaches `A`. -/
theorem leads_of_reach (h : ∀ a ∈ A, f a = a) (hr : ∀ x, ∃ n : ℕ, f^[n] x ∈ A) : Leads A f := by
  refine ⟨h, fun x => ?_⟩
  obtain ⟨n, hn⟩ := hr x
  obtain ⟨k, hk, hk'⟩ := (MatrixTree.reach_iff f x (f^[n] x)).1 ⟨n, rfl⟩
  rw [show Fintype.card V = (Fintype.card V - k) + k by omega, Function.iterate_add_apply, hk',
    iterate_fix h hn]
  exact hn

/-- Induction along `f`. -/
theorem Leads.induction (hf : Leads A f) {P : V → Prop} (h0 : ∀ a ∈ A, P a)
    (h1 : ∀ x, x ∉ A → P (f x) → P x) (x : V) : P x := by
  have : ∀ (n : ℕ) x, f^[n] x ∈ A → P x := by
    intro n
    induction n with
    | zero => exact fun x hx => h0 x hx
    | succ n ih =>
      intro x hx
      by_cases hxA : x ∈ A
      · exact h0 x hxA
      · exact h1 x hxA (ih _ hx)
  exact this _ x (hf.2 x)

/-- The number of steps to `A`. -/
def depth (hf : Leads A f) (x : V) : ℕ := Nat.find (p := fun n => f^[n] x ∈ A) ⟨_, hf.2 x⟩

theorem depth_lt (hf : Leads A f) {x : V} (hx : x ∉ A) : depth hf (f x) < depth hf x := by
  have h : f^[depth hf x] x ∈ A := Nat.find_spec (p := fun n => f^[n] x ∈ A) ⟨_, hf.2 x⟩
  obtain ⟨n, hn⟩ : ∃ n, depth hf x = n + 1 := Nat.exists_eq_succ_of_ne_zero fun h0 => by
    rw [h0] at h; exact hx h
  rw [hn, Function.iterate_succ_apply] at h
  rw [hn]
  exact Nat.lt_succ_of_le (Nat.find_min' (p := fun n => f^[n] (f x) ∈ A) _ h)

/-- The rows `e_x - e_{f x}` for `x ∉ A`, unit vectors on `A`. -/
def stepRow (R : Type*) [CommRing R] (A : Finset V) (f : V → V) (x : V) : V → R :=
  if x ∈ A then e R x else e R x - e R (f x)

theorem D_stepRow (hf : Leads A f) : D (stepRow R A f) = 1 := by
  have h : stepRow R A f = (fun x => if x ∈ A then 0 else -e R (f x)) + fun x => e R x := by
    funext x
    simp only [stepRow, Pi.add_apply]
    split_ifs
    · rw [zero_add]
    · abel
  rw [h]
  refine ((D (V := V) (R := R)).toMultilinearMap.map_add_univ _ _).trans ?_
  rw [Finset.sum_eq_single ∅]
  · rw [Finset.piecewise_empty]; exact D_e
  · intro S _ hS
    obtain ⟨x, hx, hmin⟩ := S.exists_min_image (fun x => depth hf x)
      (Finset.nonempty_iff_ne_empty.mpr hS)
    by_cases hxA : x ∈ A
    · refine (D (V := V) (R := R)).toMultilinearMap.map_coord_zero x ?_
      rw [Finset.piecewise_eq_of_mem _ _ _ hx, if_pos hxA]
    · have hy : f x ∉ S := fun hy => absurd (hmin _ hy) (not_le.mpr (depth_lt hf hxA))
      have hne : x ≠ f x := fun h' => hy (h' ▸ hx)
      set m := S.piecewise (fun x => if x ∈ A then 0 else -e R (f x)) fun x => e R x
      have hm : m = Function.update m x (-(m (f x))) := by
        rw [eq_comm, Function.update_eq_self_iff]
        simp only [m, Finset.piecewise_eq_of_mem _ _ _ hx, Finset.piecewise_eq_of_notMem _ _ _ hy,
          if_neg hxA]
      change D m = 0
      rw [hm, AlternatingMap.map_update_neg, AlternatingMap.map_update_self _ _ hne, neg_zero]
  · simp

/-- **A map that leads to `A`.** The unit vectors at the points `b a` can be moved to their
roots. -/
theorem D_leads (hf : Leads A f) (b : V → V) :
    D (fun x => if x ∈ A then e R (b x) else e R x - e R (f x))
      = D (fun x => if x ∈ A then e R (root f (b x)) else e R x) := by
  -- `e_v` in terms of the step rows
  have hg : ∀ v, ∃ g : V → R, ∑ y, g y • stepRow R A f y = e R v ∧
      ∀ a ∈ A, g a = e R (root f v) a := by
    refine hf.induction (fun a ha => ?_) (fun x hx => ?_)
    · refine ⟨e R a, ?_, fun a' _ => by rw [hf.root_of_mem ha]⟩
      simp only [e, ite_smul, one_smul, zero_smul, sum_ite_eq, mem_univ, if_true, stepRow, if_pos ha]
    · rintro ⟨g, h1, h2⟩
      refine ⟨g + e R x, ?_, fun a ha => ?_⟩
      · simp only [Pi.add_apply, add_smul, sum_add_distrib, h1]
        have : ∑ y, e R x y • stepRow R A f y = e R x - e R (f x) := by
          simp only [e, ite_smul, one_smul, zero_smul, sum_ite_eq, mem_univ, if_true, stepRow,
            if_neg hx]
        rw [this]; abel
      · have : x ≠ a := fun h => hx (h ▸ ha)
        rw [Pi.add_apply, h2 a ha, hf.root_step]; simp [e, this]
  choose g h1 h2 using hg
  have h : (fun x => if x ∈ A then e R (b x) else e R x - e R (f x))
      = fun x => ∑ y, (if x ∈ A then g (b x) else e R x) y • stepRow R A f y := by
    funext x
    by_cases hx : x ∈ A
    · simp only [if_pos hx, h1]
    · simp only [if_neg hx, e, ite_smul, one_smul, zero_smul, sum_ite_eq, mem_univ, if_true,
        stepRow]
  rw [h, D_mul, D_stepRow hf, one_mul, D_restrict A (fun x => g (b x)),
    D_restrict A (fun x => e R (root f (b x)))]
  congr 1
  funext x
  split_ifs
  · funext y
    split_ifs with hy
    · exact h2 _ y hy
    · rfl
  · rfl

/-- **A map with a cycle outside `A` contributes nothing.** -/
theorem D_not_leads (hfix : ∀ a ∈ A, f a = a) (hf : ¬ Leads A f) (v : V → V → R) :
    D (fun x => if x ∈ A then v x else e R x - e R (f x)) = 0 := by
  obtain ⟨x₀, hx₀⟩ : ∃ x₀, ∀ n : ℕ, f^[n] x₀ ∉ A := by
    by_contra h
    push_neg at h
    exact hf (leads_of_reach hfix h)
  obtain ⟨i, j, hij, he⟩ := Finite.exists_ne_map_eq_of_infinite fun n : ℕ => f^[n] x₀
  wlog hlt : i < j generalizing i j
  · exact this j i hij.symm he.symm (lt_of_le_of_ne (not_lt.mp hlt) hij.symm)
  set y := f^[i] x₀ with hy
  have hper : Function.IsPeriodicPt f (j - i) y := by
    change f^[j - i] y = y
    rw [hy, ← Function.iterate_add_apply, Nat.sub_add_cancel hlt.le]; exact he.symm
  have hpos : 0 < Function.minimalPeriod f y := hper.minimalPeriod_pos (Nat.sub_pos_of_lt hlt)
  have hne : ∀ k : ℕ, f^[k] y ∉ A := fun k => by
    rw [hy, ← Function.iterate_add_apply]; exact hx₀ _
  set n := Function.minimalPeriod f y with hn
  set F : V → V → R := fun x => if x ∈ A then v x else e R x - e R (f x)
  have hsum : ∑ k ∈ range n, F (f^[k] y) = 0 := by
    have : ∀ k, F (f^[k] y) = e R (f^[k] y) - e R (f^[k + 1] y) := fun k => by
      simp only [F, if_neg (hne k)]
      rw [Function.iterate_succ_apply']
    rw [sum_congr rfl fun k _ => this k, sum_range_sub' fun k => e R (f^[k] y)]
    rw [hn, Function.iterate_minimalPeriod, Function.iterate_zero, id, sub_self]
  obtain ⟨l, hl⟩ := Nat.exists_eq_succ_of_ne_zero hpos.ne'
  rw [hl, sum_range_succ'] at hsum
  have h0 : F = Function.update F (f^[0] y) (-∑ k ∈ range l, F (f^[k + 1] y)) := by
    rw [eq_comm, Function.update_eq_self_iff]
    exact (eq_neg_of_add_eq_zero_right hsum).symm
  rw [h0, AlternatingMap.map_update_neg, AlternatingMap.map_update_sum, neg_eq_zero]
  refine sum_eq_zero fun k hk => AlternatingMap.map_update_self _ _ fun h => ?_
  have hk' : k + 1 < n := by rw [hl]; exact Nat.succ_lt_succ (mem_range.mp hk)
  have := (Function.iterate_injOn_Iio_minimalPeriod (f := f) (x := y)) (Set.mem_Iio.mpr hpos)
    (Set.mem_Iio.mpr hk') h
  exact absurd this (Nat.succ_ne_zero k).symm

/-- The row of the Laplacian at `x`. -/
def rowLap (c : V → V → R) (x : V) : V → R := ∑ z, c x z • (e R x - e R z)

/-- **The all-minors matrix-tree theorem.** -/
theorem det_rows (c : V → V → R) (A : Finset V) (b : V → V) :
    D (fun x => if x ∈ A then e R (b x) else rowLap c x) =
      ∑ f : V → V with Leads A f, (∏ x ∈ univ.filter (· ∉ A), c x (f x)) *
        D (fun x => if x ∈ A then e R (root f (b x)) else e R x) := by
  have h : (fun x => if x ∈ A then e R (b x) else rowLap c x) = fun x => ∑ z : V,
      (if x ∈ A then (if z = x then 1 else 0) else c x z) •
        (if x ∈ A then e R (b x) else e R x - e R z) := by
    funext x
    split_ifs <;> simp [rowLap, ite_smul]
  rw [h]
  refine ((D (V := V) (R := R)).toMultilinearMap.map_sum (fun x z =>
      (if x ∈ A then (if z = x then 1 else 0) else c x z) •
        (if x ∈ A then e R (b x) else e R x - e R z))).trans ?_
  rw [sum_filter]
  refine sum_congr rfl fun f _ => ?_
  rw [MultilinearMap.map_smul_univ, smul_eq_mul]
  by_cases hfix : ∀ a ∈ A, f a = a
  · have hp : ∏ x, (if x ∈ A then (if f x = x then (1 : R) else 0) else c x (f x))
        = ∏ x ∈ univ.filter (· ∉ A), c x (f x) := by
      rw [prod_filter]
      refine prod_congr rfl fun x _ => ?_
      by_cases hx : x ∈ A
      · simp [hx, hfix x hx]
      · simp [hx]
    rw [hp]
    split_ifs with hL
    · rw [← D_leads hL b]; rfl
    · exact mul_eq_zero_of_right _ (D_not_leads hfix hL fun x => e R (b x))
  · push_neg at hfix
    obtain ⟨a, ha, haf⟩ := hfix
    rw [if_neg (fun hL => haf (hL.1 a ha)), prod_eq_zero (mem_univ a) (by simp [ha, haf]), zero_mul]

end MathlibExt.Electrical.AllMinors
