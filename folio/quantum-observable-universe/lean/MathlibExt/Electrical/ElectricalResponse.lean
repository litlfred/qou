import MathlibExt.Electrical.ElectricalRepresentation

/-!
# Response matrices and the electrical group (Lam–Pylyavskyy, Sections 2 and 4.2)

A network has a finite set of vertices, some of which form the boundary `B`, and edges with positive
weights (conductances) in an ordered commutative ring. A potential `u` on the vertices is *harmonic*
if no current leaves at the interior vertices. The pairs `(v, c)` of boundary voltages and boundary
currents of the harmonic potentials form the *behaviour* of the network, a submodule of
`(B → K) × (B → K)`. The response matrix `L` is given by `c = L v`: the behaviour is the graph of `L`
(`Net.HasResponse`). For an invertible interior block of the Kirchhoff matrix this is the Schur
complement (`Net.hasResponse_schur`).

The space `(B → K) × (B → K)` has the symplectic form `v · c' - c · v'`. For the boundary
`B = {0, …, n}` the vectors `(δ₀, 0), (0, δ₀ - δ₁), (δ₁, 0), …, (δₙ, 0)` form a path
(`isPath_statePath`). The operator `uᵢ(t)` of this path is the operation `vᵢ(t)` on networks of
Curtis, Ingerman and Morrow: adjoining a boundary spike of weight `1/t` or a boundary edge of weight
`t` (`Net.behaviour_spike`, `Net.behaviour_edge`). On response matrices it is given by formula (1) of
Lam and Pylyavskyy (`graph_spike`, `graph_edge`).

`exists_mulAction` is the algebraic part of Theorem 4.3: the nonnegative part of the electrical group
acts on every set of response matrices that is closed under the operations `vᵢ(t)`.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Theorem 4.3. [lam-pylyavskyy2015]
* E. Curtis, D. Ingerman, J. Morrow, *Circular planar graphs and resistor networks*, Linear Algebra
  Appl. 283 (1998), Section 8.
-/

namespace MathlibExt.Electrical.Response

open ExpBraid Cells

variable {K : Type*} [CommRing K] {B : Type*} [Fintype B] [DecidableEq B]

/-! ## Boundary voltages and currents -/

/-- Boundary voltages and boundary currents. -/
abbrev State (K B : Type*) := (B → K) × (B → K)

/-- The symplectic form `v · c' - c · v'`. -/
def stateForm (K B : Type*) [CommRing K] [Fintype B] : LinearMap.BilinForm K (State K B) :=
  LinearMap.mk₂ K (fun p q => p.1 ⬝ᵥ q.2 - p.2 ⬝ᵥ q.1)
    (fun p p' q => by simp only [Prod.fst_add, Prod.snd_add, add_dotProduct]; ring)
    (fun a p q => by simp only [Prod.smul_fst, Prod.smul_snd, smul_dotProduct, smul_sub])
    (fun p q q' => by simp only [Prod.fst_add, Prod.snd_add, dotProduct_add]; ring)
    (fun a p q => by simp only [Prod.smul_fst, Prod.smul_snd, dotProduct_smul, smul_sub])

omit [DecidableEq B] in
theorem stateForm_apply (p q : State K B) : stateForm K B p q = p.1 ⬝ᵥ q.2 - p.2 ⬝ᵥ q.1 := rfl

omit [DecidableEq B] in
theorem stateForm_isAlt : (stateForm K B).IsAlt := fun p => by
  rw [stateForm_apply, dotProduct_comm, sub_self]

/-- The voltage or current at a vertex, as a linear form. -/
abbrev coord (K : Type*) [CommRing K] {B : Type*} (k : B) : (B → K) →ₗ[K] K := LinearMap.proj k

/-- The unit vector of a vertex. -/
abbrev unitVec (K : Type*) [CommRing K] {B : Type*} [DecidableEq B] (k : B) : B → K := Pi.single k 1

/-- The operation on states of a boundary spike at `k`, of resistance `t`. -/
def spikeOp (k : B) (t : K) : Module.End K (State K B) :=
  1 + t • ((coord K k ∘ₗ LinearMap.snd K _ _).smulRight ((unitVec K k, 0) : State K B))

/-- The operation on states of a boundary edge between `k` and `k'`, of conductance `t`. -/
def edgeOp (k k' : B) (t : K) : Module.End K (State K B) :=
  1 + t • (((coord K k - coord K k') ∘ₗ LinearMap.fst K _ _).smulRight
    ((0, unitVec K k - unitVec K k') : State K B))

omit [Fintype B] in
theorem spikeOp_apply (k : B) (t : K) (p : State K B) :
    spikeOp k t p = (p.1 + (t * p.2 k) • unitVec K k, p.2) := by
  refine Prod.ext ?_ ?_ <;>
  simp [spikeOp, smul_smul]

omit [Fintype B] in
theorem edgeOp_apply (k k' : B) (t : K) (p : State K B) :
    edgeOp k k' t p = (p.1, p.2 + (t * (p.1 k - p.1 k')) • (unitVec K k - unitVec K k')) := by
  refine Prod.ext ?_ ?_ <;>
  simp [edgeOp, smul_smul]

omit [Fintype B] in
theorem spikeOp_zero (k : B) : spikeOp k (0 : K) = 1 := by simp [spikeOp]

omit [Fintype B] in
theorem edgeOp_zero (k k' : B) : edgeOp k k' (0 : K) = 1 := by simp [edgeOp]

/-! ## The path of the boundary `{0, …, n}` -/

section Path

variable {n : ℕ}

/-- The path `(δ₀, 0), (0, δ₀ - δ₁), (δ₁, 0), …, (δₙ, 0)`. -/
def statePath (K : Type*) [CommRing K] (n : ℕ) (i : Fin (2 * n + 1)) : State K (Fin (n + 1)) :=
  if h : (i : ℕ) % 2 = 0 then (Pi.single ⟨i / 2, by omega⟩ 1, 0)
  else (0, Pi.single ⟨i / 2, by omega⟩ 1 - Pi.single ⟨i / 2 + 1, by omega⟩ 1)

theorem isPath_statePath : IsPath (stateForm K (Fin (n + 1))) (statePath K n) where
  next i j hij := by
    rcases Nat.mod_two_eq_zero_or_one (i : ℕ) with hi | hi
    · have hj : (j : ℕ) % 2 ≠ 0 := by omega
      rw [statePath, dif_pos hi, statePath, dif_neg hj, stateForm_apply]
      simp only [single_dotProduct, one_mul, zero_dotProduct, sub_zero, Pi.sub_apply]
      rw [Pi.single_apply, Pi.single_apply, if_pos (Fin.ext (by simp only; omega)),
        if_neg (fun h => by have := congrArg Fin.val h; simp only at this; omega), sub_zero]
    · have hj : (j : ℕ) % 2 = 0 := by omega
      have hi' : (i : ℕ) % 2 ≠ 0 := by omega
      rw [statePath, dif_neg hi', statePath, dif_pos hj, stateForm_apply]
      simp only [dotProduct_single, mul_one, zero_dotProduct, zero_sub, Pi.sub_apply]
      rw [Pi.single_apply, Pi.single_apply, if_neg (fun h => by
          have := congrArg Fin.val h; simp only at this; omega), if_pos (Fin.ext (by simp only; omega))]
      ring
  far i j hij := by
    rcases Nat.mod_two_eq_zero_or_one (i : ℕ) with hi | hi <;>
    rcases Nat.mod_two_eq_zero_or_one (j : ℕ) with hj | hj
    · rw [statePath, dif_pos hi, statePath, dif_pos hj, stateForm_apply]
      simp
    · rw [statePath, dif_pos hi, statePath, dif_neg (by omega), stateForm_apply]
      simp only [single_dotProduct, one_mul, zero_dotProduct, sub_zero, Pi.sub_apply]
      rw [Pi.single_apply, Pi.single_apply, if_neg (fun h => by
          have := congrArg Fin.val h; simp only at this; omega),
        if_neg (fun h => by have := congrArg Fin.val h; simp only at this; omega), sub_zero]
    · rw [statePath, dif_neg (by omega), statePath, dif_pos hj, stateForm_apply]
      simp only [dotProduct_single, mul_one, zero_dotProduct, zero_sub, Pi.sub_apply]
      rw [Pi.single_apply, Pi.single_apply, if_neg (fun h => by
          have := congrArg Fin.val h; simp only at this; omega),
        if_neg (fun h => by have := congrArg Fin.val h; simp only at this; omega), sub_zero, neg_zero]
    · rw [statePath, dif_neg (by omega), statePath, dif_neg (by omega), stateForm_apply]
      simp

/-- The operation `vᵢ(t)` of Section 2.2: a spike at the boundary vertex `i / 2` for even `i`, an edge
between the boundary vertices `i / 2` and `i / 2 + 1` for odd `i`. Indices start at `0`, so even and
odd are exchanged with respect to the source. -/
def vOp (i : Fin (2 * n + 1)) (t : K) : Module.End K (State K (Fin (n + 1))) :=
  if h : (i : ℕ) % 2 = 0 then spikeOp ⟨i / 2, by omega⟩ t
  else edgeOp ⟨i / 2, by omega⟩ ⟨i / 2 + 1, by omega⟩ t

/-- The operations `vᵢ(t)` are the one-parameter groups `exp(t eᵢ)` of the path. -/
theorem expGen_statePath (i : Fin (2 * n + 1)) (t : K) :
    expGen stateForm_isAlt (statePath K n) i t = vOp i t := by
  refine LinearMap.ext fun p => ?_
  rw [expGen_eq]
  simp only [gen, LinearMap.add_apply, Module.End.one_apply, LinearMap.smul_apply,
    ExpBraid.trans_apply, smul_smul]
  rcases Nat.mod_two_eq_zero_or_one (i : ℕ) with hi | hi
  · rw [vOp, dif_pos hi, statePath, dif_pos hi, spikeOp_apply, stateForm_apply,
      (Nat.even_iff.mpr hi).neg_one_pow]
    refine Prod.ext ?_ ?_ <;> simp
  · rw [vOp, dif_neg (by omega), statePath, dif_neg (by omega), edgeOp_apply, stateForm_apply,
      (Nat.odd_iff.mpr hi).neg_one_pow]
    refine Prod.ext (by simp) ?_
    simp only [zero_dotProduct, zero_sub, sub_dotProduct, single_dotProduct, one_mul, Prod.snd_add,
      Prod.smul_snd]
    module

end Path

/-! ## Graphs of response matrices -/

/-- The graph `{(v, L v)}`. -/
def graph (L : Module.End K (B → K)) : Submodule K (State K B) := LinearMap.graph L

omit [Fintype B] [DecidableEq B] in
theorem mem_graph {L : Module.End K (B → K)} {p : State K B} : p ∈ graph L ↔ p.2 = L p.1 :=
  LinearMap.mem_graph_iff _ _

omit [Fintype B] [DecidableEq B] in
theorem graph_injective : Function.Injective (graph : Module.End K (B → K) → _) := fun L L' h =>
  LinearMap.ext fun v => mem_graph.mp (h ▸ mem_graph.mpr rfl : (v, L v) ∈ graph L')

/-- Formula (1) for a spike: `L v - t (L v)_k / (1 + t L_kk) · L δ_k`, where `r (1 + t L_kk) = 1`. -/
def spikeResponse (L : Module.End K (B → K)) (k : B) (t r : K) : Module.End K (B → K) :=
  L - (t * r) • (coord K k ∘ₗ L).smulRight (L (unitVec K k))

/-- Formula (1) for an edge: `L v + t (v_k - v_k') (δ_k - δ_k')`. -/
def edgeResponse (L : Module.End K (B → K)) (k k' : B) (t : K) : Module.End K (B → K) :=
  L + t • (coord K k - coord K k').smulRight (unitVec K k - unitVec K k')

omit [Fintype B] in
/-- **Formula (1)** in matrix entries, for a spike:
`x_ij ↦ x_ij - t x_ik x_kj / (t x_kk + 1)`. -/
theorem spikeResponse_entry (L : Module.End K (B → K)) (k : B) (t r : K) (i j : B) :
    spikeResponse L k t r (unitVec K j) i
      = L (unitVec K j) i - t * L (unitVec K k) i * L (unitVec K j) k * r := by
  simp [spikeResponse]; ring

omit [Fintype B] in
/-- **Formula (1)** in matrix entries, for an edge:
`x_ij ↦ x_ij + (δ_ik - δ_ik') (δ_jk - δ_jk') t`. -/
theorem edgeResponse_entry (L : Module.End K (B → K)) (k k' : B) (t : K) (i j : B) :
    edgeResponse L k k' t (unitVec K j) i = L (unitVec K j) i +
      ((if i = k then 1 else 0) - if i = k' then 1 else 0) *
        ((if k = j then 1 else 0) - if k' = j then 1 else 0) * t := by
  simp only [edgeResponse, LinearMap.add_apply, Pi.add_apply, LinearMap.smul_apply, Pi.smul_apply,
    LinearMap.smulRight_apply, LinearMap.sub_apply, LinearMap.proj_apply, Pi.sub_apply,
    Pi.single_apply, smul_eq_mul]
  ring

omit [Fintype B] in
theorem graph_spike (L : Module.End K (B → K)) (k : B) {t r : K}
    (hr : (1 + t * L (unitVec K k) k) * r = 1) :
    (graph L).map (spikeOp k t) = graph (spikeResponse L k t r) := by
  ext ⟨v, c⟩
  rw [Submodule.mem_map, mem_graph]
  constructor
  · rintro ⟨⟨v₀, c₀⟩, h, he⟩
    rw [mem_graph] at h
    simp only at h
    subst h
    rw [spikeOp_apply] at he
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp he
    simp only [spikeResponse, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smulRight_apply,
      LinearMap.comp_apply, LinearMap.proj_apply, map_add, map_smul, smul_smul]
    have h5 : ∀ (a b c : K) (x y : B → K), x - a • y + b • (y - c • y) = x + (b - (a + b * c)) • y :=
      fun a b c x y => by module
    rw [h5]
    have : t * L v₀ k - (t * r * L v₀ k + t * L v₀ k * (t * r * L (unitVec K k) k)) = 0 := by
      linear_combination (-t * L v₀ k) * hr
    rw [this, zero_smul, add_zero]
  · intro h
    simp only at h
    subst h
    refine ⟨(v - (t * r * L v k) • unitVec K k, spikeResponse L k t r v), ?_, ?_⟩
    · rw [mem_graph]
      simp only [spikeResponse, LinearMap.sub_apply, LinearMap.smul_apply,
        LinearMap.smulRight_apply, LinearMap.comp_apply, LinearMap.proj_apply, map_sub, map_smul,
        smul_smul]
    · rw [spikeOp_apply]
      refine Prod.ext ?_ rfl
      simp only [spikeResponse, LinearMap.sub_apply, LinearMap.smul_apply,
        LinearMap.smulRight_apply, LinearMap.comp_apply, LinearMap.proj_apply, Pi.sub_apply,
        Pi.smul_apply, smul_eq_mul, smul_smul]
      rw [sub_add_eq_add_sub, add_sub_assoc, ← sub_smul]
      have : t * (L v k - t * r * L v k * L (unitVec K k) k) - t * r * L v k = 0 := by
        linear_combination (-t * L v k) * hr
      rw [this, zero_smul, add_zero]

omit [Fintype B] in
theorem graph_edge (L : Module.End K (B → K)) (k k' : B) (t : K) :
    (graph L).map (edgeOp k k' t) = graph (edgeResponse L k k' t) := by
  ext ⟨v, c⟩
  rw [Submodule.mem_map, mem_graph]
  have h : ∀ v, edgeResponse L k k' t v
      = L v + (t * (v k - v k')) • (unitVec K k - unitVec K k') := fun v => by
    simp only [edgeResponse, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smulRight_apply,
      LinearMap.sub_apply, LinearMap.proj_apply, smul_smul]
  constructor
  · rintro ⟨⟨v₀, c₀⟩, h0, he⟩
    rw [mem_graph] at h0
    simp only at h0
    subst h0
    rw [edgeOp_apply] at he
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp he
    exact (h _).symm
  · intro h0
    simp only at h0
    subst h0
    exact ⟨(v, L v), mem_graph.mpr rfl, by rw [edgeOp_apply, h]⟩

/-! ## Networks -/

section Networks

/-- A network with boundary `B`, vertices `V` and edges `E`. Loops and parallel edges are allowed.
An edge from `v` to `w` of weight `c` carries the current `c (u v - u w)`. -/
structure Net (K B V E : Type*) where
  /-- The boundary vertices. -/
  bd : B ↪ V
  /-- The first end of an edge. -/
  src : E → V
  /-- The second end of an edge. -/
  tgt : E → V
  /-- The weight (conductance) of an edge. -/
  wt : E → K

variable {V E : Type*} [Fintype E] [DecidableEq V]

namespace Net

/-- The Kirchhoff matrix `K(N)`, as an operator: the current that leaves the vertex `v`. -/
def kirchhoff (N : Net K B V E) : Module.End K (V → K) :=
  ∑ e, N.wt e • (coord K (N.src e) - coord K (N.tgt e)).smulRight
    (unitVec K (N.src e) - unitVec K (N.tgt e))

omit [Fintype B] [DecidableEq B] in
theorem kirchhoff_apply (N : Net K B V E) (u : V → K) (v : V) :
    N.kirchhoff u v = ∑ e, N.wt e * (u (N.src e) - u (N.tgt e)) *
      ((if v = N.src e then 1 else 0) - if v = N.tgt e then 1 else 0) := by
  simp only [kirchhoff, LinearMap.sum_apply, Finset.sum_apply]
  refine Finset.sum_congr rfl fun e _ => ?_
  simp only [LinearMap.smul_apply, LinearMap.smulRight_apply, LinearMap.sub_apply,
    LinearMap.proj_apply, Pi.smul_apply, Pi.sub_apply, Pi.single_apply, smul_eq_mul]
  ring

omit [Fintype B] [DecidableEq B] in
/-- The entries of the Kirchhoff matrix off the diagonal: `-Σ w(e)` over the edges between `v` and
`v'`. -/
theorem kirchhoff_entry (N : Net K B V E) {v v' : V} (h : v ≠ v') :
    N.kirchhoff (unitVec K v') v = -∑ e, if (N.src e = v ∧ N.tgt e = v') ∨
      (N.src e = v' ∧ N.tgt e = v) then N.wt e else 0 := by
  rw [kirchhoff_apply, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun e _ => ?_
  simp only [Pi.single_apply]
  by_cases h1 : N.src e = v <;> by_cases h2 : N.tgt e = v <;> by_cases h3 : N.src e = v' <;>
    by_cases h4 : N.tgt e = v' <;> simp_all [eq_comm]

/-- The potential `u` is harmonic: no current leaves at the interior vertices. -/
def Harmonic (N : Net K B V E) (u : V → K) : Prop := ∀ v, v ∉ Set.range N.bd → N.kirchhoff u v = 0

/-- The boundary voltages and currents of the harmonic potentials. -/
def behaviour (N : Net K B V E) : Set (State K B) :=
  {p | ∃ u, N.Harmonic u ∧ p.1 = u ∘ N.bd ∧ p.2 = N.kirchhoff u ∘ N.bd}

/-- `L` is the response matrix of `N`. -/
def HasResponse (N : Net K B V E) (L : Module.End K (B → K)) : Prop := N.behaviour = graph L

omit [Fintype B] [DecidableEq B] in
/-- A network has at most one response matrix. -/
theorem HasResponse.unique {N : Net K B V E} {L L' : Module.End K (B → K)} (h : N.HasResponse L)
    (h' : N.HasResponse L') : L = L' :=
  graph_injective (SetLike.coe_injective (h.symm.trans h'))

omit [Fintype B] [DecidableEq B] in
/-- **The Schur complement.** Let `ext v` be, for every boundary voltage `v`, a harmonic potential
that extends `v`, and suppose that harmonic potentials with boundary voltage `0` have boundary
current `0`. For an invertible interior block `K_I` of the Kirchhoff matrix, `ext v` is `v` on the
boundary and `-K_I⁻¹ K_IB v` in the interior. Then
`L v = (K(N) (ext v))|_B`, which is the Schur complement `K / K_I`, is the response matrix. -/
theorem hasResponse_schur (N : Net K B V E) (ext : (B → K) →ₗ[K] V → K)
    (h1 : ∀ v, ext v ∘ N.bd = v) (h2 : ∀ v, N.Harmonic (ext v))
    (h3 : ∀ u, N.Harmonic u → u ∘ N.bd = 0 → N.kirchhoff u ∘ N.bd = 0) :
    N.HasResponse (LinearMap.funLeft K K N.bd ∘ₗ N.kirchhoff ∘ₗ ext) := by
  ext ⟨v, c⟩
  rw [SetLike.mem_coe, mem_graph]
  constructor
  · rintro ⟨u, hu, hv, hc⟩
    simp only at hv hc
    subst hv hc
    have h4 := h3 (u - ext (u ∘ N.bd))
      (fun v hv => by rw [map_sub, Pi.sub_apply, hu v hv, h2 _ v hv, sub_zero])
      (funext fun b => by
        have := congrFun (h1 (u ∘ N.bd)) b
        simp only [Function.comp_apply] at this
        simp [this])
    funext b
    have h5 := congrFun h4 b
    rw [map_sub] at h5
    exact sub_eq_zero.mp h5
  · intro h
    exact ⟨ext v, h2 v, (h1 v).symm, h⟩

/-- The network with one more edge, between the boundary vertices `k` and `k'`, of weight `t`. -/
def addEdge (N : Net K B V E) (k k' : B) (t : K) : Net K B V (Option E) where
  bd := N.bd
  src := fun e => e.elim (N.bd k) N.src
  tgt := fun e => e.elim (N.bd k') N.tgt
  wt := fun e => e.elim t N.wt

omit [Fintype B] [DecidableEq B] in
theorem kirchhoff_addEdge (N : Net K B V E) (k k' : B) (t : K) (u : V → K) (v : V) :
    (N.addEdge k k' t).kirchhoff u v = N.kirchhoff u v + t * (u (N.bd k) - u (N.bd k')) *
      ((if v = N.bd k then 1 else 0) - if v = N.bd k' then 1 else 0) := by
  rw [kirchhoff_apply, Fintype.sum_option, kirchhoff_apply, add_comm]; rfl

omit [Fintype B] in
/-- **Adjoining a boundary edge** acts on voltages and currents as `edgeOp`. -/
theorem behaviour_edge (N : Net K B V E) (k k' : B) (t : K) :
    (N.addEdge k k' t).behaviour = edgeOp k k' t '' N.behaviour := by
  have hh : ∀ u, (N.addEdge k k' t).Harmonic u ↔ N.Harmonic u := fun u => by
    refine forall₂_congr fun v hv => ?_
    rw [kirchhoff_addEdge, if_neg fun h => hv ⟨k, h.symm⟩, if_neg fun h => hv ⟨k', h.symm⟩, sub_zero,
      mul_zero, add_zero]
  have hop : ∀ u, edgeOp k k' t (u ∘ N.bd, N.kirchhoff u ∘ N.bd)
      = (u ∘ N.bd, (N.addEdge k k' t).kirchhoff u ∘ N.bd) := fun u => by
    rw [edgeOp_apply]
    refine Prod.ext rfl (funext fun b => ?_)
    simp only [Function.comp_apply, kirchhoff_addEdge, Pi.add_apply, Pi.smul_apply, Pi.sub_apply,
      Pi.single_apply, smul_eq_mul, N.bd.injective.eq_iff]
  ext p
  constructor
  · rintro ⟨u, hu, h1, h2⟩
    exact ⟨_, ⟨u, (hh u).mp hu, rfl, rfl⟩, (hop u).trans (Prod.ext h1 h2).symm⟩
  · rintro ⟨q, ⟨u, hu, h1, h2⟩, rfl⟩
    rw [show q = (u ∘ N.bd, N.kirchhoff u ∘ N.bd) from Prod.ext h1 h2, hop]
    exact ⟨u, (hh u).mpr hu, rfl, rfl⟩

/-- The network with a spike at the boundary vertex `k`: a new vertex, joined to the old vertex `k`
by an edge of weight `s`, takes the place of `k` on the boundary. -/
def addSpike (N : Net K B V E) (k : B) (s : K) : Net K B (Option V) (Option E) where
  bd := ⟨fun b => if b = k then none else some (N.bd b), fun b b' h => by
    by_cases h1 : b = k <;> by_cases h2 : b' = k <;> simp_all⟩
  src := fun e => e.elim none fun e => some (N.src e)
  tgt := fun e => e.elim (some (N.bd k)) fun e => some (N.tgt e)
  wt := fun e => e.elim s N.wt

omit [CommRing K] [Fintype B] [Fintype E] [DecidableEq V] in
theorem addSpike_bd (N : Net K B V E) (k : B) (s : K) (b : B) :
    (N.addSpike k s).bd b = if b = k then none else some (N.bd b) := rfl

omit [Fintype B] in
theorem kirchhoff_addSpike_some (N : Net K B V E) (k : B) (s : K) (u : Option V → K) (v : V) :
    (N.addSpike k s).kirchhoff u (some v) = N.kirchhoff (fun v => u (some v)) v -
      if v = N.bd k then s * (u none - u (some (N.bd k))) else 0 := by
  rw [kirchhoff_apply, Fintype.sum_option, kirchhoff_apply]
  simp only [addSpike, Option.elim, reduceCtorEq, if_false, Option.some.injEq]
  split_ifs <;> ring

omit [Fintype B] in
theorem kirchhoff_addSpike_none (N : Net K B V E) (k : B) (s : K) (u : Option V → K) :
    (N.addSpike k s).kirchhoff u none = s * (u none - u (some (N.bd k))) := by
  rw [kirchhoff_apply, Fintype.sum_option]
  simp [addSpike]

omit [Fintype B] in
/-- **Adjoining a boundary spike** of weight `s = 1/t` acts on voltages and currents as
`spikeOp`. -/
theorem behaviour_spike (N : Net K B V E) (k : B) {s t : K} (hst : s * t = 1) :
    (N.addSpike k s).behaviour = spikeOp k t '' N.behaviour := by
  -- a harmonic potential on the new network is determined by its restriction to the old one
  have hh : ∀ u, (N.addSpike k s).Harmonic u ↔ N.Harmonic (fun v => u (some v)) ∧
      N.kirchhoff (fun v => u (some v)) (N.bd k) = s * (u none - u (some (N.bd k))) := fun u => by
    constructor
    · refine fun h => ⟨fun v hv => ?_, ?_⟩
      · have h1 := h (some v) (by
          rintro ⟨b, hb⟩
          rw [addSpike_bd] at hb
          split_ifs at hb
          exact hv ⟨b, Option.some_injective _ hb⟩)
        rwa [kirchhoff_addSpike_some, if_neg fun h => hv ⟨k, h.symm⟩, sub_zero] at h1
      · have h1 := h (some (N.bd k)) (by
          rintro ⟨b, hb⟩
          rw [addSpike_bd] at hb
          split_ifs at hb with hbk
          exact hbk (N.bd.injective (Option.some_injective _ hb)))
        rwa [kirchhoff_addSpike_some, if_pos rfl, sub_eq_zero] at h1
    · rintro ⟨h1, h2⟩ v hv
      cases v with
      | none => exact absurd ⟨k, by rw [addSpike_bd, if_pos rfl]⟩ hv
      | some v =>
        rw [kirchhoff_addSpike_some]
        by_cases hvk : v = N.bd k
        · rw [if_pos hvk, hvk, h2, sub_self]
        · rw [if_neg hvk, sub_zero]
          refine h1 v ?_
          rintro ⟨b, rfl⟩
          exact hv ⟨b, by rw [addSpike_bd, if_neg fun h : b = k => hvk (congrArg N.bd h)]⟩
  have hop : ∀ u, (N.addSpike k s).Harmonic u →
      spikeOp k t ((fun v => u (some v)) ∘ N.bd, N.kirchhoff (fun v => u (some v)) ∘ N.bd)
        = (u ∘ (N.addSpike k s).bd, (N.addSpike k s).kirchhoff u ∘ (N.addSpike k s).bd) := by
    intro u hu
    have h2 := ((hh u).mp hu).2
    rw [spikeOp_apply]
    refine Prod.ext (funext fun b => ?_) (funext fun b => ?_)
    · simp only [Function.comp_apply, Pi.add_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul,
        addSpike_bd, h2]
      split_ifs with hb
      · subst hb; linear_combination (u none - u (some (N.bd b))) * hst
      · rw [mul_zero, add_zero]
    · simp only [Function.comp_apply, addSpike_bd]
      split_ifs with hb
      · subst hb; rw [kirchhoff_addSpike_none, h2]
      · rw [kirchhoff_addSpike_some, if_neg fun h => hb (N.bd.injective h), sub_zero]
  ext p
  constructor
  · rintro ⟨u, hu, h1, h2⟩
    exact ⟨_, ⟨_, ((hh u).mp hu).1, rfl, rfl⟩, (hop u hu).trans (Prod.ext h1 h2).symm⟩
  · rintro ⟨q, ⟨u, hu, h1, h2⟩, rfl⟩
    let u' : Option V → K := fun v => v.elim (u (N.bd k) + t * N.kirchhoff u (N.bd k)) u
    have hu' : (N.addSpike k s).Harmonic u' := (hh u').mpr ⟨hu, by
      change N.kirchhoff u (N.bd k) = s * (u (N.bd k) + t * N.kirchhoff u (N.bd k) - u (N.bd k))
      linear_combination (-N.kirchhoff u (N.bd k)) * hst⟩
    rw [show q = ((fun v => u' (some v)) ∘ N.bd, N.kirchhoff (fun v => u' (some v)) ∘ N.bd) from
      Prod.ext h1 h2, hop u' hu']
    exact ⟨u', hu', rfl, rfl⟩

omit [Fintype B] [DecidableEq B] in
/-- The energy form `Σ_v w_v (K u)_v = Σ_e c_e (w_s - w_t) (u_s - u_t)`. -/
theorem sum_mul_kirchhoff [Fintype V] (N : Net K B V E) (w u : V → K) :
    ∑ v, w v * N.kirchhoff u v
      = ∑ e, N.wt e * (w (N.src e) - w (N.tgt e)) * (u (N.src e) - u (N.tgt e)) := by
  simp only [kirchhoff_apply, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun e _ => ?_
  have h3 : ∀ v, w v * (N.wt e * (u (N.src e) - u (N.tgt e)) *
      ((if v = N.src e then 1 else 0) - if v = N.tgt e then 1 else 0))
      = N.wt e * (u (N.src e) - u (N.tgt e)) *
        ((if v = N.src e then w v else 0) - if v = N.tgt e then w v else 0) := fun v => by
    split_ifs <;> ring
  simp only [h3, ← Finset.mul_sum, Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.mem_univ,
    if_true]
  ring

omit [Fintype B] [DecidableEq B] in
/-- The Kirchhoff matrix is symmetric. -/
theorem kirchhoff_symm [Fintype V] (N : Net K B V E) (w u : V → K) :
    ∑ v, w v * N.kirchhoff u v = ∑ v, u v * N.kirchhoff w v := by
  rw [sum_mul_kirchhoff, sum_mul_kirchhoff]
  exact Finset.sum_congr rfl fun e _ => by ring

variable [LinearOrder K] [IsStrictOrderedRing K]

omit [Fintype B] [DecidableEq B] in
/-- A potential that is `0` or without current at every vertex has no current at all. -/
theorem kirchhoff_eq_zero [Fintype V] {N : Net K B V E} (hN : ∀ e, 0 ≤ N.wt e) {u : V → K}
    (h : ∀ v, u v = 0 ∨ N.kirchhoff u v = 0) : N.kirchhoff u = 0 := by
  have h1 : ∑ e, N.wt e * (u (N.src e) - u (N.tgt e)) * (u (N.src e) - u (N.tgt e)) = 0 := by
    rw [← N.sum_mul_kirchhoff]
    exact Finset.sum_eq_zero fun v _ => (h v).elim (fun h => by rw [h, zero_mul])
      fun h => by rw [h, mul_zero]
  have h2 := (Finset.sum_eq_zero_iff_of_nonneg fun e _ => by
    rw [mul_assoc, ← sq]; exact mul_nonneg (hN e) (sq_nonneg _)).mp h1
  funext v
  rw [kirchhoff_apply]
  refine Finset.sum_eq_zero fun e he => ?_
  have h3 : N.wt e * (u (N.src e) - u (N.tgt e)) = 0 := by
    rcases mul_eq_zero.mp (h2 e he) with h | h
    · exact h
    · rw [h, mul_zero]
  rw [h3, zero_mul]

/-- **Every finite network with nonnegative weights has a response matrix**, over an ordered ring in
which the positive elements are units. The interior block need not be invertible: a component without
boundary vertices carries no current. -/
theorem exists_hasResponse [Fintype V] (hpos : ∀ a : K, 0 < a → IsUnit a) {N : Net K B V E}
    (hN : ∀ e, 0 ≤ N.wt e) : ∃ L, N.HasResponse L := by
  letI : Field K := IsField.toField
    { exists_pair_ne := exists_pair_ne K
      mul_comm := mul_comm
      mul_inv_cancel := fun {a} ha => by
        rcases lt_or_gt_of_ne ha with h | h
        · obtain ⟨b, hb⟩ := (hpos (-a) (neg_pos.mpr h)).exists_right_inv
          exact ⟨-b, by linear_combination hb⟩
        · exact (hpos a h).exists_right_inv }
  -- harmonic extension of a boundary voltage
  have hext : ∀ v₀ : V → K, ∃ u, N.Harmonic u ∧ u ∘ N.bd = v₀ ∘ N.bd := by
    intro v₀
    let I : V → K := fun v => if v ∈ Finset.univ.image N.bd then 0 else 1
    have hI : ∀ v, I v = 0 ∨ I v = 1 := fun v => by
      by_cases h : v ∈ Finset.univ.image N.bd
      · exact Or.inl (if_pos h)
      · exact Or.inr (if_neg h)
    have hIb : ∀ b, I (N.bd b) = 0 := fun b =>
      if_pos (Finset.mem_image_of_mem _ (Finset.mem_univ b))
    have hIi : ∀ v, v ∉ Set.range N.bd → I v = 1 := fun v hv => if_neg fun h => by
      obtain ⟨b, -, hb⟩ := Finset.mem_image.mp h
      exact hv ⟨b, hb⟩
    let J : Module.End K (V → K) := LinearMap.pi fun v => I v • LinearMap.proj v
    have hJ : ∀ u v, J u v = I v * u v := fun u v => by simp [J]
    let T : Module.End K (V → K) := J ∘ₗ N.kirchhoff ∘ₗ J + (1 - J)
    have hT : ∀ u v, T u v = I v * N.kirchhoff (J u) v + (1 - I v) * u v := fun u v => by
      simp only [T, LinearMap.add_apply, Pi.add_apply, LinearMap.comp_apply, hJ, LinearMap.sub_apply,
        Module.End.one_apply, Pi.sub_apply]
      ring
    have hmem : (v₀ - J v₀) - J (N.kirchhoff (v₀ - J v₀)) ∈ LinearMap.range T := by
      by_contra hn
      obtain ⟨f, hf, hfT⟩ := Submodule.exists_le_ker_of_notMem hn
      let w : V → K := fun v => f (Pi.single v 1)
      have hfw : ∀ u, f u = ∑ v, w v * u v := fun u => by
        conv_lhs => rw [pi_eq_sum_univ' u, map_sum]
        exact Finset.sum_congr rfl fun v _ => by
          rw [map_smul, smul_eq_mul, mul_comm]
      -- `w` is orthogonal to the range, so `T w = 0`
      have hTw : ∀ v, T w v = 0 := by
        intro v
        have h1 : f (T (Pi.single v 1)) = 0 := hfT ⟨_, rfl⟩
        rw [hfw] at h1
        have h2 : ∑ x, w x * T (Pi.single v 1) x = ∑ x, (Pi.single v 1 : V → K) x * T w x := by
          have h3 : ∀ a b : V → K, ∑ x, a x * T b x
              = ∑ x, J a x * N.kirchhoff (J b) x + ∑ x, (1 - I x) * (a x * b x) := fun a b => by
            rw [← Finset.sum_add_distrib]
            exact Finset.sum_congr rfl fun x _ => by rw [hT, hJ]; ring
          rw [h3, h3, N.kirchhoff_symm]
          congr 1
          exact Finset.sum_congr rfl fun x _ => by ring
        rw [h2, Finset.sum_eq_single v (fun x _ hx => by rw [Pi.single_eq_of_ne hx, zero_mul])
          (fun h => absurd (Finset.mem_univ _) h), Pi.single_eq_same, one_mul] at h1
        exact h1
      have hwJ : J w = w := funext fun v => by
        rw [hJ]
        rcases hI v with h | h
        · have := hTw v
          rw [hT, h] at this
          rw [h, zero_mul]
          linear_combination -this
        · rw [h, one_mul]
      have hK : N.kirchhoff w = 0 := kirchhoff_eq_zero hN fun v => by
        have := hTw v
        rw [hT, hwJ] at this
        rcases hI v with h | h
        · left; rw [h] at this; linear_combination this
        · right; rw [h] at this; linear_combination this
      apply hf
      rw [hfw]
      have h4 : ∀ v, w v * ((v₀ - J v₀) - J (N.kirchhoff (v₀ - J v₀))) v
          = -(w v * N.kirchhoff (v₀ - J v₀) v) := fun v => by
        rw [Pi.sub_apply, Pi.sub_apply, hJ, hJ, ← congrFun hwJ v, hJ]
        rcases hI v with h | h <;> rw [h] <;> ring
      rw [Finset.sum_congr rfl fun v _ => h4 v, Finset.sum_neg_distrib, N.kirchhoff_symm, hK]
      simp
    obtain ⟨u, hu⟩ := hmem
    refine ⟨J u + (v₀ - J v₀), fun v hv => ?_, funext fun b => ?_⟩
    · have h1 := congrFun hu v
      rw [hT, Pi.sub_apply, Pi.sub_apply, hJ, hJ, hIi v hv] at h1
      rw [map_add, Pi.add_apply]
      linear_combination h1
    · simp only [Function.comp_apply, Pi.add_apply, Pi.sub_apply, hJ, hIb]
      ring
  choose e he1 he2 using hext
  let ext : (B → K) →ₗ[K] V → K :=
    ∑ b, (coord K b).smulRight (e (Function.extend N.bd (unitVec K b) 0))
  have hex : ∀ v, ext v = ∑ b, v b • e (Function.extend N.bd (unitVec K b) 0) := fun v => by
    simp [ext]
  refine ⟨_, N.hasResponse_schur ext (fun v => ?_) (fun v x hx => ?_) fun u hu hb => ?_⟩
  · funext b
    rw [Function.comp_apply, hex, Finset.sum_apply, Finset.sum_eq_single b]
    · have := congrFun (he2 (Function.extend N.bd (unitVec K b) 0)) b
      rw [Function.comp_apply, Function.comp_apply, N.bd.injective.extend_apply] at this
      simp [this]
    · intro b' _ hb'
      have := congrFun (he2 (Function.extend N.bd (unitVec K b') 0)) b
      rw [Function.comp_apply, Function.comp_apply, N.bd.injective.extend_apply] at this
      simp [this, Pi.single_eq_of_ne hb'.symm]
    · exact fun h => absurd (Finset.mem_univ _) h
  · rw [hex, map_sum, Finset.sum_apply]
    exact Finset.sum_eq_zero fun b _ => by
      rw [map_smul, Pi.smul_apply, he1 _ x hx, smul_zero]
  · rw [kirchhoff_eq_zero hN fun v => ?_]
    · rfl
    · by_cases hv : v ∈ Set.range N.bd
      · obtain ⟨b, rfl⟩ := hv; exact Or.inl (congrFun hb b)
      · exact Or.inr (hu v hv)

/-- The diagonal entries of a response matrix are nonnegative: they are the energy of a potential. -/
theorem HasResponse.diag_nonneg [Fintype V] {N : Net K B V E} (hN : ∀ e, 0 ≤ N.wt e)
    {L : Module.End K (B → K)} (h : N.HasResponse L) (k : B) : 0 ≤ L (unitVec K k) k := by
  have hmem : ((unitVec K k, L (unitVec K k)) : State K B) ∈ N.behaviour := by
    rw [h]; exact mem_graph.mpr rfl
  obtain ⟨u, hu, h1, h2⟩ := hmem
  simp only at h1 h2
  have e1 : ∑ v, u v * N.kirchhoff u v = L (unitVec K k) k := by
    rw [Finset.sum_eq_single (N.bd k) (fun v _ hv => ?_) fun h => absurd (Finset.mem_univ _) h]
    · rw [h2, ← show unitVec K k k = u (N.bd k) from congrFun h1 k, unitVec, Pi.single_eq_same,
        one_mul]; rfl
    · by_cases hb : v ∈ Set.range N.bd
      · obtain ⟨b, rfl⟩ := hb
        rw [← show unitVec K k b = u (N.bd b) from congrFun h1 b, unitVec,
          Pi.single_eq_of_ne (fun h : b = k => hv (congrArg N.bd h)), zero_mul]
      · rw [hu v hb, mul_zero]
  rw [← e1, N.sum_mul_kirchhoff]
  exact Finset.sum_nonneg fun e _ => by
    rw [mul_assoc, ← sq]; exact mul_nonneg (hN e) (sq_nonneg _)

end Net

end Networks

/-! ## The action -/

section Action

variable [LinearOrder K] [IsStrictOrderedRing K] {n m : ℕ}

omit [IsStrictOrderedRing K] in
/-- **Theorem 4.3 of Lam–Pylyavskyy, algebraic part.** Let `P` be a set of matrices such that for
every `L` in `P`, every `i < m` and every `t ≥ 0`, the operation `vᵢ(t)` takes the graph of `L` to the
graph of an element of `P`. Then the nonnegative part of the electrical group on `m ≤ 2n + 1`
generators acts on `P`, and `uᵢ(t)` acts as `vᵢ(t)`. The group is given by any path of `m` linearly
independent vectors with a left end, for example the standard one in `Sp(2n)` for `m = 2n`. -/
theorem exists_mulAction {V : Type*} [AddCommGroup V] [Module K V] {ω : LinearMap.BilinForm K V}
    {x : Fin m → V} (hω : ω.IsAlt) (hx : IsPath ω x) (hli : LinearIndependent K x) {y : V}
    (hy : IsLeftEnd ω x y) (hm : m ≤ 2 * n + 1) (P : Set (Module.End K (Fin (n + 1) → K)))
    (hP : ∀ L ∈ P, ∀ (i : Fin m) (t : K), 0 ≤ t →
      ∃ L' ∈ P, (graph L).map (vOp (Fin.castLE hm i) t) = graph L') :
    ∃ act : MulAction (nonnegPart (expGen hω x)) P, ∀ (i : Fin m) (t : K) (ht : 0 ≤ t) (L : P),
      graph (act.smul ⟨expGen hω x i t, Submonoid.subset_closure ⟨i, t, ht, rfl⟩⟩ L).1
        = (graph L.1).map (vOp (Fin.castLE hm i) t) := by
  -- the homomorphism to the operators on boundary voltages and currents
  have hx' : IsPath (stateForm K (Fin (n + 1))) fun i => statePath K n (Fin.castLE hm i) :=
    ⟨fun i j hij => isPath_statePath.next _ _ hij, fun i j hij => isPath_statePath.far _ _ hij⟩
  obtain ⟨f, hf, -⟩ := exists_unique_hom hω hx stateForm_isAlt hx' hli hy
  have hf' : ∀ i t, f ⟨_, mem_generated _ i t⟩ = vOp (Fin.castLE hm i) t := fun i t => by
    rw [hf, ← expGen_statePath, expGen_eq, expGen_eq]; rfl
  have hle : nonnegPart (expGen hω x) ≤ generated (expGen hω x) :=
    Submonoid.closure_mono fun g ⟨i, a, _, h⟩ => ⟨i, a, h⟩
  let F : nonnegPart (expGen hω x) →* Module.End K (State K (Fin (n + 1))) :=
    f.comp (Submonoid.inclusion hle)
  have hF : ∀ (g : nonnegPart (expGen hω x)) (L : P), ∃ L' : P, (graph L.1).map (F g) = graph L'.1 := by
    rintro ⟨g, hg⟩
    induction hg using Submonoid.closure_induction with
    | mem g hg =>
      obtain ⟨i, t, ht, rfl⟩ := hg
      intro L
      obtain ⟨L', hL', h⟩ := hP L.1 L.2 i t ht
      exact ⟨⟨L', hL'⟩, by rw [← h, ← hf']; rfl⟩
    | one => exact fun L => ⟨L, by
        rw [show F ⟨1, _⟩ = 1 from map_one F]; exact Submodule.map_id _⟩
    | mul g h hg hh h1 h2 =>
      intro L
      obtain ⟨L₁, h3⟩ := h2 L
      obtain ⟨L₂, h4⟩ := h1 L₁
      refine ⟨L₂, ?_⟩
      rw [show F ⟨g * h, _⟩ = F ⟨g, hg⟩ * F ⟨h, hh⟩ from map_mul F ⟨g, hg⟩ ⟨h, hh⟩,
        Module.End.mul_eq_comp, Submodule.map_comp, h3, h4]
  choose act hact using hF
  have hinj : ∀ {L L' : P}, graph L.1 = graph L'.1 → L = L' := fun h =>
    Subtype.ext (graph_injective h)
  refine ⟨{ smul := act, one_smul := fun L => hinj ?_, mul_smul := fun g h L => hinj ?_ },
    fun i t ht L => ?_⟩
  · change graph (act 1 L).1 = _
    rw [← hact, map_one]; exact Submodule.map_id _
  · change graph (act (g * h) L).1 = graph (act g (act h L)).1
    rw [← hact, ← hact, ← hact, map_mul, Module.End.mul_eq_comp, Submodule.map_comp]
  · change graph (act _ L).1 = _
    rw [← hact, ← hf']; rfl

end Action

end MathlibExt.Electrical.Response
