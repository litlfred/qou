import QOU.BringsSurface.BringLiftedTriangulation
import MathlibExt.Electrical.StellarAll

/-!
# Kennelly refinement of the 60-triangle triangulation of Bring's surface

The 1-skeleton of `QOU.Brings.LiftedTriangulation` (24 vertices, 90 edges, 60 triangles) as a
network over `ℚ` with unit conductance per edge (`liftNet`; two vertices are joined when some
triangle contains both). Every edge lies in exactly two triangles, so moving `w = 1/4` from each
side into each triangle leaves `1/2` on every old edge (`share_le`). The stellar refinement of all
60 triangles at once (84 vertices) is then undone exactly by one Kron reduction
(`lift_stellar_exact`), and keeps every effective resistance between the 24 old vertices
(`lift_stellar_effRes`).

* `triFL_eq`: the triangle list is the one of `LiftedTriangulation.triangles`.
* `liftNet_connected`: the network is connected (breadth-first parent table, by `decide`).
-/

namespace QOU.Brings.LiftedTriangulation

open MathlibExt.Electrical Finset

/-- A vertex label as an element of `Fin 24`. -/
def toF (n : ℕ) : Fin 24 := ⟨n % 24, Nat.mod_lt _ (by norm_num)⟩

/-- The 60 triangles as triples in `Fin 24`. -/
def triFL : List (Fin 24 × Fin 24 × Fin 24) :=
  [(12, 2, 1), (14, 1, 0), (13, 0, 2), (12, 1, 7), (13, 7, 0), (19, 0, 1),
   (12, 6, 2), (18, 2, 0), (14, 0, 6), (12, 5, 6), (17, 6, 0), (18, 0, 5),
   (12, 7, 5), (19, 5, 0), (17, 0, 7), (13, 2, 8), (14, 8, 1), (20, 1, 2),
   (13, 3, 7), (15, 7, 1), (19, 1, 3), (13, 8, 3), (20, 3, 1), (15, 1, 8),
   (14, 6, 4), (18, 4, 2), (16, 2, 6), (14, 4, 8), (16, 8, 2), (20, 2, 4),
   (15, 11, 7), (23, 7, 3), (19, 3, 11), (15, 8, 9), (20, 9, 3), (21, 3, 8),
   (15, 9, 11), (21, 11, 3), (23, 3, 9), (16, 6, 10), (18, 10, 4), (22, 4, 6),
   (16, 9, 8), (21, 8, 4), (20, 4, 9), (16, 10, 9), (22, 9, 4), (21, 4, 10),
   (17, 10, 6), (22, 6, 5), (18, 5, 10), (17, 7, 11), (19, 11, 5), (23, 5, 7),
   (17, 11, 10), (23, 10, 5), (22, 5, 11), (21, 10, 11), (22, 11, 9), (23, 9, 10)]

theorem triFL_eq :
    triFL = triangles.map fun t => (toF (t.getD 0 0), toF (t.getD 1 0), toF (t.getD 2 0)) := by
  decide +kernel

/-- Adjacency on `Fin 24`: distinct corners of a common triangle. -/
def adjF (i j : Fin 24) : Bool := i ≠ j && triFL.any fun t => InTri i t ∧ InTri j t

theorem adjF_symm : ∀ i j : Fin 24, adjF i j = adjF j i := by
  unfold adjF InTri; decide +kernel

/-- The 1-skeleton with unit conductance per edge. -/
def liftNet : Network (Fin 24) ℚ where
  c i j := if adjF i j then 1 else 0
  symm i j := by rw [adjF_symm]
  nonneg i j := by split_ifs <;> norm_num

theorem liftNet_loop (i : Fin 24) : liftNet.c i i = 0 := by simp [liftNet, adjF]

/-- Breadth-first distance from vertex `0`. -/
def distT : Fin 24 → ℕ := ![0, 1, 1, 2, 2, 1, 1, 1, 2, 3, 2, 2, 2, 1, 1, 2, 2, 1, 1, 1, 2, 3, 2, 2]

/-- A breadth-first parent. -/
def parT : Fin 24 → Fin 24 := ![0, 0, 0, 1, 2, 0, 0, 0, 1, 3, 5, 5, 1, 0, 0, 1, 2, 0, 0, 0, 1, 3, 5, 5]

theorem par_spec : ∀ v : Fin 24, v ≠ 0 → adjF v (parT v) = true ∧ distT (parT v) < distT v := by
  unfold adjF InTri; decide +kernel

theorem liftNet_connected : liftNet.Connected := by
  have hadj : ∀ v : Fin 24, v ≠ 0 → liftNet.Adj v (parT v) := fun v hv => by
    show (0 : ℚ) < if adjF v (parT v) then 1 else 0
    rw [if_pos (par_spec v hv).1]; norm_num
  have hto0 : ∀ n, ∀ v : Fin 24, distT v = n → Relation.ReflTransGen liftNet.Adj v 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro v hv
      by_cases h0 : v = 0
      · subst h0; exact .refl
      · exact .head (hadj v h0) (ih _ (hv ▸ (par_spec v h0).2) _ rfl)
  have hsym : Symmetric liftNet.Adj := fun a b h => by
    unfold Network.Adj at *; rwa [liftNet.symm]
  intro x y
  haveI : Std.Symm liftNet.Adj := ⟨fun _ _ h => hsym h⟩
  exact (hto0 _ x rfl).trans (Std.Symm.symm _ _ (hto0 _ y rfl))

/-- The triangles as a finset. -/
def triF : Finset (Fin 24 × Fin 24 × Fin 24) := triFL.toFinset

theorem triFL_distinct_bool :
    triFL.all (fun t => decide (t.1 ≠ t.2.1) && decide (t.2.1 ≠ t.2.2) && decide (t.1 ≠ t.2.2))
      = true := by
  decide +kernel

theorem triFL_distinct : ∀ t ∈ triFL, Distinct3 t := by
  intro t ht
  have := List.all_eq_true.1 triFL_distinct_bool t ht
  simp only [Bool.and_eq_true, decide_eq_true_eq] at this
  exact ⟨this.1.1, this.1.2, this.2⟩

theorem triF_distinct : ∀ t ∈ triF, Distinct3 t :=
  fun t ht => triFL_distinct t (List.mem_toFinset.1 ht)

/-- Each pair of distinct vertices lies in at most two triangles, and in none unless adjacent. -/
theorem tri_count : ∀ a b : Fin 24, a ≠ b →
    triFL.countP (fun t => InTri a t ∧ InTri b t) ≤ if adjF a b then 2 else 0 := by
  unfold adjF InTri; decide +kernel

/-- The equal share `1/4` per side of every triangle. -/
def w (_ : Fin 24 × Fin 24 × Fin 24) : ℚ := 1 / 4

theorem w_pos : ∀ t ∈ triF, 0 < w t := fun _ _ => by norm_num [w]

theorem card_le_countP (a b : Fin 24) :
    (triF.filter fun t => InTri a t ∧ InTri b t).card
      ≤ triFL.countP (fun t => InTri a t ∧ InTri b t) := by
  rw [triF, List.countP_eq_length_filter]
  have := List.toFinset_card_le (triFL.filter fun t => decide (InTri a t ∧ InTri b t))
  rw [List.toFinset_filter] at this
  simpa using this

theorem share_le : ∀ a b : Fin 24, a ≠ b → Network.share triF w a b ≤ liftNet.c a b := by
  intro a b hab
  have hs : Network.share triF w a b
      = ((triF.filter fun t => InTri a t ∧ InTri b t).card : ℚ) / 4 := by
    unfold Network.share
    rw [← sum_filter]; simp only [w, sum_const, nsmul_eq_mul]; ring
  rw [hs]
  have h := (card_le_countP a b).trans (tri_count a b hab)
  show _ ≤ if adjF a b then (1 : ℚ) else 0
  split_ifs at h ⊢ with hadj
  · have : ((triF.filter fun t => InTri a t ∧ InTri b t).card : ℚ) ≤ 2 := by exact_mod_cast h
    linarith
  · have h0 : (triF.filter fun t => InTri a t ∧ InTri b t).card = 0 := by omega
    rw [h0]; norm_num

/-- **The stellar refinement of all 60 triangles is undone by one Kron reduction.** -/
theorem lift_stellar_exact (x y : Fin 24) :
    ((liftNet.stellar triF w w_pos share_le).kron
      ((liftNet.stellar triF w w_pos share_le).liouville_of_connected
        (liftNet.stellar_connected triF w w_pos share_le liftNet_connected))
      (Network.oldT_nonempty triF)
      (liftNet.stellar_connected triF w w_pos share_le liftNet_connected)).c
        (Network.oldTEquiv triF x) (Network.oldTEquiv triF y) = liftNet.c x y :=
  liftNet.stellarAll_exact triF w triF_distinct w_pos share_le liftNet_connected liftNet_loop x y

/-- **The refinement keeps every effective resistance between the 24 old vertices.** -/
theorem lift_stellar_effRes (a b : Fin 24) :
    (liftNet.stellar triF w w_pos share_le).effRes (Sum.inl a) (Sum.inl b) = liftNet.effRes a b :=
  liftNet.stellarAll_effRes triF w triF_distinct w_pos share_le liftNet_connected liftNet_loop a b

end QOU.Brings.LiftedTriangulation
