import MathlibExt.Electrical.ForestExpansion

/-!
# The vector of a network

Let `N` be a network with positive weights and response matrix `L`. The product of the operators
`1 + w(e) D e` over the edges that are joined to the boundary is applied to the product of the unit
voltages of all vertices. The elimination of the interior vertices gives a vector that is annihilated by
the graph of `L` and is a multiple of the product of a basis of the graph (`exists_vector_of_network`). If the
network does not join interlaced pairs of boundary vertices, the vector is a good vector plus a positive
multiple of the vector of the empty network.
-/

namespace MathlibExt.Electrical.Response

open ExteriorAlgebra Contraction

section Powers

variable {R M M' : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']

theorem map_mem_pow {Λ : Submodule R M} {d : ℕ} {x : ExteriorAlgebra R M} (h : x ∈ Λ.map (ι R) ^ d)
    (g : M →ₗ[R] M') : map g x ∈ (Λ.map g).map (ι R) ^ d := by
  have h1 : (Λ.map g).map (ι R) = (Λ.map (ι R)).map (map g).toLinearMap := by
    rw [← Submodule.map_comp, ← Submodule.map_comp, map_comp_ι]
  rw [h1, ← Submodule.map_pow]
  exact Submodule.mem_map_of_mem h

theorem mem_pow_mono {Λ Λ' : Submodule R M} (h : Λ ≤ Λ') {d : ℕ} {x : ExteriorAlgebra R M}
    (hx : x ∈ Λ.map (ι R) ^ d) : x ∈ Λ'.map (ι R) ^ d :=
  pow_le_pow_left' (Submodule.map_mono h) d hx

theorem wedge_mem_pow {Λ : Submodule R M} : ∀ {l : List M}, (∀ x ∈ l, x ∈ Λ) →
    wedge (R := R) l ∈ Λ.map (ι R) ^ l.length
  | [], _ => Submodule.one_le.mp le_rfl
  | x :: l, h => by
    rw [wedge_cons, List.length_cons, pow_succ']
    exact Submodule.mul_mem_mul (Submodule.mem_map_of_mem (h x List.mem_cons_self))
      (wedge_mem_pow fun y hy => h y (List.mem_cons_of_mem _ hy))

/-- An element that is annihilated by vectors `e i` with dual forms `φ i` is a multiple of their
product. -/
theorem exists_eq_wedge_mul {J : Type*} {e : J → M} {φ : J → Module.Dual R M} (h1 : ∀ i, φ i (e i) = 1)
    (h2 : ∀ i j, i ≠ j → φ i (e j) = 0) : ∀ {l : List J} {d : ℕ} {x : ExteriorAlgebra R M}, l.Nodup →
      x ∈ (⊤ : Submodule R M).map (ι R) ^ (d + l.length) → (∀ i ∈ l, ι R (e i) * x = 0) →
        ∃ y ∈ (⊤ : Submodule R M).map (ι R) ^ d, x = wedge (R := R) (l.map e) * y
  | [], _, x, _, hx, _ => ⟨x, hx, (one_mul x).symm⟩
  | i :: l, d, x, hl, hx, h => by
    obtain ⟨hi, hl⟩ := List.nodup_cons.mp hl
    have hc : ∀ j, ι R (e j) * x = 0 → φ i (e j) • x = ι R (e j) * ctr (φ i) x := fun j hj => by
      have := ctr_ι_mul (φ i) (e j) x
      rw [hj, map_zero, eq_comm, sub_eq_zero] at this
      exact this
    have hx' : x = ι R (e i) * ctr (φ i) x := by
      rw [← hc i (h i List.mem_cons_self), h1, one_smul]
    obtain ⟨y, hy, hxy⟩ := exists_eq_wedge_mul h1 h2 (d := d) (x := ctr (φ i) x) hl (ctr_mem_pow _ hx)
      fun j hj => by
        rw [← hc j (h j (List.mem_cons_of_mem _ hj)), h2 i j (fun hij => hi (hij ▸ hj)), zero_smul]
    exact ⟨y, hy, by rw [List.map_cons, wedge_cons, mul_assoc, ← hxy]; exact hx'⟩

end Powers

section Vector

variable {K : Type*} [CommRing K] {V E : Type*} [DecidableEq V] {n : ℕ}
  {N : Net K (Fin (n + 1)) V E}

theorem edge_eq_map (e : E) (z : ExteriorAlgebra K (State K V)) :
    (1 + N.wt e • D K (N.src e) (N.tgt e)) z
      = map (trans (dc K (N.src e) (N.tgt e)) (dv K (N.src e) (N.tgt e)) (N.wt e)) z :=
  (map_trans _ _ _ z).symm

/-- The currents of the potential `u` in the edges of the list. -/
def flow (N : Net K (Fin (n + 1)) V E) (u : V → K) (L : List E) : V → K :=
  (L.map fun e => (N.wt e * (u (N.src e) - u (N.tgt e))) • (unitVec K (N.src e) - unitVec K (N.tgt e))).sum

theorem ι_mul_edges (u : V → K) : ∀ (L : List E) (c : V → K) (z : ExteriorAlgebra K (State K V)),
    ι K ((u, c) : State K V) * z = 0 → ι K ((u, c + flow N u L) : State K V) * edges N L z = 0
  | [], c, z, h => by
    rw [flow, List.map_nil, List.sum_nil, add_zero]; exact h
  | e :: L, c, z, h => by
    have h1 := congrArg (map (trans (dc K (N.src e) (N.tgt e)) (dv K (N.src e) (N.tgt e)) (N.wt e))) h
    rw [map_mul, map_apply_ι, map_zero, ← edge_eq_map] at h1
    have h2 : trans (dc K (N.src e) (N.tgt e)) (dv K (N.src e) (N.tgt e)) (N.wt e) ((u, c) : State K V)
        = (u, c + (N.wt e * (u (N.src e) - u (N.tgt e))) • (unitVec K (N.src e) - unitVec K (N.tgt e))) := by
      rw [trans_apply, smul_smul]
      refine Prod.ext ?_ rfl
      change u + _ • (0 : V → K) = u
      rw [smul_zero, add_zero]
    rw [h2] at h1
    have := ι_mul_edges u L _ _ h1
    rwa [add_assoc] at this

theorem ι_mul_bas [Fintype V] (u : V → K) {l : List V} (hl : ∀ x, x ∈ l) :
    ι K ((u, 0) : State K V) * bas K l = 0 := by
  have : ((u, 0) : State K V) = ∑ x, u x • ((unitVec K x, 0) : State K V) := by
    refine Prod.ext ?_ ?_
    · funext i; simp [Prod.fst_sum, Finset.sum_apply, Pi.single_apply]
    · simp [Prod.snd_sum]
  rw [this, map_sum, Finset.sum_mul]
  refine Finset.sum_eq_zero fun x _ => ?_
  rw [map_smul, smul_mul_assoc, bas,
    ι_mul_wedge (List.mem_map_of_mem (f := fun x : V => ((unitVec K x, 0) : State K V)) (hl x)), smul_zero]

theorem edges_mem_pow {d : ℕ} : ∀ (L : List E) {z : ExteriorAlgebra K (State K V)},
    z ∈ (⊤ : Submodule K (State K V)).map (ι K) ^ d →
      edges N L z ∈ (⊤ : Submodule K (State K V)).map (ι K) ^ d
  | [], _, h => h
  | e :: L, z, h => edges_mem_pow L (z := (1 + N.wt e • D K (N.src e) (N.tgt e)) z) (by
      rw [edge_eq_map]; exact mem_pow_mono le_top (map_mem_pow h _))

theorem flow_apply (u : V → K) (L : List E) (v : V) :
    flow N u L v = (L.map fun e => N.wt e * (u (N.src e) - u (N.tgt e)) *
      ((if v = N.src e then 1 else 0) - if v = N.tgt e then 1 else 0)).sum := by
  induction L with
  | nil => rfl
  | cons e L ih =>
    rw [flow, List.map_cons, List.sum_cons, Pi.add_apply, List.map_cons, List.sum_cons, ← ih]
    simp only [Pi.smul_apply, Pi.sub_apply, Pi.single_apply, smul_eq_mul, flow]

variable [Fintype E]

/-- The edges that are not joined to the boundary do not contribute. -/
theorem flow_eq_kirchhoff {s : Finset E} (hs : ∀ e, e ∈ s ↔ Att N (N.src e)) {u u₀ : V → K}
    (hu : ∀ x, Att N x → u₀ x = u x) {v : V} (hv : Att N v) :
    flow N u₀ s.toList v = N.kirchhoff u v := by
  have hjoin : ∀ e, Joined N Set.univ (N.src e) (N.tgt e) := fun e =>
    Relation.EqvGen.rel _ _ ⟨e, trivial, rfl, rfl⟩
  rw [flow_apply, Finset.sum_map_toList, Net.kirchhoff_apply]
  have h1 : ∀ e ∈ s, N.wt e * (u₀ (N.src e) - u₀ (N.tgt e)) *
      ((if v = N.src e then 1 else 0) - if v = N.tgt e then 1 else 0)
      = N.wt e * (u (N.src e) - u (N.tgt e)) *
      ((if v = N.src e then 1 else 0) - if v = N.tgt e then 1 else 0) := fun e he => by
    have h := (hs e).mp he
    rw [hu _ h, hu _ (h.of_joined N (hjoin e))]
  rw [Finset.sum_congr rfl h1]
  refine Finset.sum_subset (Finset.subset_univ s) fun e _ he => ?_
  have h2 : ¬ Att N (N.src e) := fun h => he ((hs e).mpr h)
  rw [if_neg fun h : v = N.src e => h2 (h ▸ hv),
    if_neg fun h : v = N.tgt e => h2 (Att.of_joined N ((hjoin e).symm _ _) (h ▸ hv)),
    sub_zero, mul_zero]

omit [DecidableEq V] [Fintype E] in
theorem exists_isElim [Finite V] (N : Net K (Fin (n + 1)) V E) : ∃ θ li, IsElim N θ li := by
  have h : ∀ x : V, ∃ φ : Module.Dual K (State K V), (Att N x → φ = curr K x) ∧ (¬ Att N x → φ = volt K x) :=
    fun x => by
      by_cases hx : Att N x
      · exact ⟨_, fun _ => rfl, fun h => absurd hx h⟩
      · exact ⟨_, fun h => absurd h hx, fun _ => rfl⟩
  choose θ h1 h2 using h
  refine ⟨θ, (Set.toFinite (Set.range N.bd)ᶜ).toFinset.toList, N.bd.injective, Finset.nodup_toList _,
    fun x => ?_, fun x _ => h1 x, fun x _ => h2 x⟩
  rw [Finset.mem_toList, Set.Finite.mem_toFinset, Set.mem_compl_iff]

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **The vector of a network.** -/
theorem exists_vector_of_network [Fintype V] (hpos : ∀ a : K, 0 < a → IsUnit a) (hN : IsNoncrossing N)
    (hw : ∀ e, 0 < N.wt e) {L : Module.End K (Fin (n + 1) → K)} (hL : N.HasResponse L) :
    ∃ x, Rep (graph L) (n + 1) x ∧ Big x := by
  obtain ⟨θ, li, h⟩ := exists_isElim N
  obtain ⟨s, hs⟩ : ∃ s : Finset E, ∀ e, e ∈ s ↔ Att N (N.src e) :=
    ⟨(Set.toFinite {e | Att N (N.src e)}).toFinset, fun e => Set.Finite.mem_toFinset _⟩
  set ω := edges N s.toList (bas K (verts N li))
  -- the vector is annihilated by the graph
  have hann : ∀ w ∈ graph L, ι K w * red N θ li ω = 0 := by
    intro w hw'
    have : w ∈ N.behaviour := by rw [hL]; exact hw'
    obtain ⟨u, hu, h1, h2⟩ := this
    have hu₀ : ∀ x : V, ∃ r : K, (Att N x → r = u x) ∧ (¬ Att N x → r = 0) := fun x => by
      by_cases hx : Att N x
      · exact ⟨_, fun _ => rfl, fun h => absurd hx h⟩
      · exact ⟨_, fun h => absurd h hx, fun _ => rfl⟩
    choose u₀ h3 h4 using hu₀
    have hbd : ∀ k, Att N (N.bd k) := fun k => ⟨k, Relation.EqvGen.refl _⟩
    have h5 : ι K ((u₀, flow N u₀ s.toList) : State K V) * ω = 0 := by
      have := ι_mul_edges (N := N) u₀ s.toList 0 _ (ι_mul_bas u₀ h.mem_verts)
      rwa [zero_add] at this
    have h6 := elim_ι_mul θ (w := (u₀, flow N u₀ s.toList)) li (fun x hx => by
      by_cases hx' : Att N x
      · rw [h.att x hx hx']
        exact (flow_eq_kirchhoff hs h3 hx').trans (hu x ((h.mem x).mp hx))
      · rw [h.stray x hx hx']; exact h4 x hx') ω
    rw [h5, map_zero] at h6
    have h7 := eq_zero_of_neg_one_pow_smul h6.symm
    have h8 : bdr N.bd ((u₀, flow N u₀ s.toList) : State K V) = w := by
      refine Prod.ext ?_ ?_
      · rw [h1]; exact funext fun k => h3 _ (hbd k)
      · rw [h2]; exact funext fun k => flow_eq_kirchhoff hs h3 (hbd k)
    have h9 := congrArg (map (bdr N.bd)) h7
    rw [map_mul, map_apply_ι, h8, map_zero] at h9
    exact h9
  have hdeg : red N θ li ω ∈ (⊤ : Submodule K (State K (Fin (n + 1)))).map (ι K) ^ (n + 1) := by
    refine mem_pow_mono le_top (map_mem_pow (elim_mem_pow θ li (edges_mem_pow _ ?_)) _)
    have := wedge_mem_pow (R := K) (Λ := ⊤) (l := (verts N li).map fun x => ((unitVec K x, 0) : State K V))
      fun _ _ => trivial
    rw [List.length_map, verts, List.length_append, List.length_map, List.length_finRange, add_comm] at this
    exact this
  refine ⟨red N θ li ω, ⟨?_, hann⟩, ?_⟩
  · let e : Fin (n + 1) → State K (Fin (n + 1)) := fun j => (unitVec K j, L (unitVec K j))
    have he : ∀ j, e j ∈ graph L := fun j => mem_graph.mpr rfl
    obtain ⟨y, hy, hxy⟩ := exists_eq_wedge_mul (R := K) (e := e) (φ := volt K) (fun i => Pi.single_eq_same _ _)
      (fun i j hij => Pi.single_eq_of_ne hij _) (l := List.finRange (n + 1)) (d := 0) (List.nodup_finRange _)
      (by rwa [List.length_finRange, zero_add]) fun i _ => hann _ (he i)
    rw [pow_zero] at hy
    obtain ⟨r, rfl⟩ := Submodule.mem_one.mp hy
    rw [hxy, ← Algebra.commutes, ← Algebra.smul_def]
    refine Submodule.smul_mem _ _ ?_
    have := wedge_mem_pow (R := K) (Λ := graph L) (l := (List.finRange (n + 1)).map e) fun x hx => by
      obtain ⟨j, _, rfl⟩ := List.mem_map.mp hx; exact he j
    rwa [List.length_map, List.length_finRange] at this
  · have hid : ∀ l : List V, can K id l = 1 := fun l => by
      induction l with
      | nil => rfl
      | cons x l ih => rw [can_cons, ih, Response.E, if_pos (id_eq x), one_mul]
    have := big_red hpos h hN s.toList (fun e he => ⟨(hs e).mp (Finset.mem_toList.mp he), hw e⟩) ∅ id
      isPart_id (fun _ => rfl) fun e he => Or.inl (Finset.mem_toList.mpr ((hs e).mpr he))
    rwa [hid] at this

end Vector

/-! ## The graph of a response matrix is a level -/

section Level

variable {K : Type*} [CommRing K] {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E] {n : ℕ}
  {N : Net K (Fin (n + 1)) V E}

/-- The graph of a response matrix is isotropic and contains the constant voltages. -/
theorem isLevel_graph {L : Module.End K (Fin (n + 1) → K)} (hL : N.HasResponse L) : IsLevel n (graph L) where
  iso p hp q hq := by
    have hp' : p ∈ N.behaviour := by rw [hL]; exact hp
    have hq' : q ∈ N.behaviour := by rw [hL]; exact hq
    obtain ⟨u, hu, h1, h2⟩ := hp'
    obtain ⟨w, hw, h3, h4⟩ := hq'
    have key : ∀ a b : V → K, N.Harmonic b →
        (a ∘ N.bd) ⬝ᵥ (N.kirchhoff b ∘ N.bd) = ∑ v, a v * N.kirchhoff b v := fun a b hb =>
      Fintype.sum_of_injective N.bd N.bd.injective _ _ (fun v hv => by rw [hb v hv, mul_zero]) fun _ => rfl
    rw [stateForm_apply, h1, h2, h3, h4, dotProduct_comm (N.kirchhoff u ∘ N.bd), key _ _ hw, key _ _ hu, N.kirchhoff_symm, sub_self]
  tail j hj h := by
    obtain rfl : j = 0 := by omega
    have h1 : tail K n 0 ∈ N.behaviour := by
      have h0 : N.kirchhoff (fun _ => 1) = 0 := funext fun v => by
        rw [Net.kirchhoff_apply]
        exact Finset.sum_eq_zero fun e _ => by rw [sub_self, mul_zero, zero_mul]
      refine ⟨fun _ => 1, fun v _ => by rw [h0]; rfl, funext fun k => if_pos (Nat.zero_le _), ?_⟩
      rw [h0]; rfl
    rwa [hL] at h1

end Level

end MathlibExt.Electrical.Response
