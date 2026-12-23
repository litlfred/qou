import Mathlib.Topology.UnitInterval
import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Topology.Order.Lattice
import MathlibExt.Electrical.ElectricalResponse

/-!
# The electrical group acts on planar electrical networks (Lam–Pylyavskyy, Theorem 4.3)

A network with boundary vertices `0, …, n` is *circular planar* if it can be drawn in a disk with the
boundary vertices in this order on the circle. We take the closed upper half plane in place of the
disk (they differ by the point at infinity of the circle), with the boundary vertex `k` at `(k, 0)`
(`Drawing`). Adjoining a boundary spike, or an edge between two neighbouring boundary vertices, keeps
the network circular planar: push the drawing up by a function `φ` of the first coordinate, and draw
the new edge in the strip `0 ≤ y ≤ φ(x)` that has become free (`Drawing.addSpike`,
`Drawing.addEdge`).

`theorem_4_3` is Theorem 4.3 of the source: the nonnegative part of the electrical group acts on the
set `planarResponse K n` of the response matrices of circular planar networks, and `uᵢ(t)` acts as
the operation `vᵢ(t)`. In matrix entries this is `spikeResponse_entry` and `edgeResponse_entry`, the
formula (1) of the source.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Theorem 4.3. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Response

open ExpBraid Cells Set unitInterval

variable {K V E : Type*} {n : ℕ}

/-- A drawing of a network in the closed upper half plane, with the boundary vertex `k` at `(k, 0)`.
The edges are arcs (closed curves for loops) that meet each other and the vertices only at their
ends. -/
structure Drawing (N : Net K (Fin (n + 1)) V E) where
  /-- The place of a vertex. -/
  pos : V → ℝ × ℝ
  /-- The curve of an edge. -/
  arc : E → C(I, ℝ × ℝ)
  pos_injective : Function.Injective pos
  pos_bd : ∀ k, pos (N.bd k) = (((k : ℕ) : ℝ), 0)
  pos_interior : ∀ v, v ∉ range N.bd → 0 < (pos v).2
  arc_zero : ∀ e, arc e 0 = pos (N.src e)
  arc_one : ∀ e, arc e 1 = pos (N.tgt e)
  arc_injOn : ∀ e, InjOn (arc e) (Ioo 0 1)
  arc_interior : ∀ e, ∀ s ∈ Ioo (0 : I) 1, 0 < (arc e s).2
  arc_ne_pos : ∀ e v, ∀ s ∈ Ioo (0 : I) 1, arc e s ≠ pos v
  arc_disjoint : ∀ e e', e ≠ e' → ∀ s ∈ Ioo (0 : I) 1, ∀ s' ∈ Ioo (0 : I) 1, arc e s ≠ arc e' s'

namespace Drawing

variable {N : Net K (Fin (n + 1)) V E}

theorem pos_nonneg (D : Drawing N) (v : V) : 0 ≤ (D.pos v).2 := by
  by_cases h : v ∈ range N.bd
  · obtain ⟨k, rfl⟩ := h; rw [D.pos_bd]
  · exact (D.pos_interior v h).le

/-- The map `(x, y) ↦ (x, y + φ(x))`. -/
def push (φ : C(ℝ, ℝ)) : C(ℝ × ℝ, ℝ × ℝ) :=
  ⟨fun p => (p.1, p.2 + φ p.1), by fun_prop⟩

theorem push_apply (φ : C(ℝ, ℝ)) (p : ℝ × ℝ) : push φ p = (p.1, p.2 + φ p.1) := rfl

theorem push_injective (φ : C(ℝ, ℝ)) : Function.Injective (push φ) := fun p q h => by
  rw [push_apply, push_apply] at h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only at h1 h2
  rw [h1] at h2
  exact Prod.ext h1 (add_right_cancel h2)

/-- The function with a peak of height `1` at `k` that vanishes at the other integers. -/
def peak (k : ℕ) : C(ℝ, ℝ) := ⟨fun x => max 0 (1 - 2 * |x - k|), by fun_prop⟩

theorem peak_nonneg (k : ℕ) (x : ℝ) : 0 ≤ peak k x := le_max_left _ _

theorem peak_self (k : ℕ) : peak k k = 1 := by simp [peak]

theorem peak_of_ne {k j : ℕ} (h : j ≠ k) : peak k j = 0 := by
  refine max_eq_left ?_
  have h1 : (1 : ℝ) ≤ |(j : ℝ) - k| := by
    have : (1 : ℤ) ≤ |(j : ℤ) - k| := Int.one_le_abs (sub_ne_zero.mpr (by exact_mod_cast h))
    exact_mod_cast this
  linarith

/-- The function with a peak between `k` and `k + 1` that vanishes outside this interval. -/
def bump (k : ℕ) : C(ℝ, ℝ) := ⟨fun x => max 0 (min (x - k) (k + 1 - x)), by fun_prop⟩

theorem bump_nonneg (k : ℕ) (x : ℝ) : 0 ≤ bump k x := le_max_left _ _

theorem bump_nat (k j : ℕ) : bump k j = 0 := by
  refine max_eq_left ?_
  rcases Nat.lt_or_ge k j with h | h
  · refine (min_le_right _ _).trans ?_
    have : (k : ℝ) + 1 ≤ j := by exact_mod_cast h
    linarith
  · refine (min_le_left _ _).trans ?_
    have : (j : ℝ) ≤ k := by exact_mod_cast h
    linarith

theorem bump_pos (k : ℕ) {s : ℝ} (h0 : 0 < s) (h1 : s < 1) : 0 < bump k (k + s) :=
  lt_max_of_lt_right (lt_min (by linarith) (by linarith))

/-- A spike at the boundary vertex `k` keeps a network circular planar. -/
def addSpike (D : Drawing N) (k : Fin (n + 1)) (s : K) : Drawing (N.addSpike k s) where
  pos v := v.elim (((k : ℕ) : ℝ), 0) fun v => push (peak k) (D.pos v)
  arc e := e.elim ⟨fun s => (((k : ℕ) : ℝ), (s : ℝ)), by fun_prop⟩ fun e => (push (peak k)).comp (D.arc e)
  pos_injective := by
    have h : ∀ v, push (peak k) (D.pos v) ≠ (((k : ℕ) : ℝ), 0) := fun v h => by
      have h1 := congrArg Prod.fst h
      have h2 := congrArg Prod.snd h
      simp only [push_apply] at h1 h2
      rw [h1, peak_self] at h2
      linarith [D.pos_nonneg v]
    rintro (_ | v) (_ | v') hv
    · rfl
    · exact absurd hv.symm (h v')
    · exact absurd hv (h v)
    · exact congrArg some (D.pos_injective (push_injective _ hv))
  pos_bd b := by
    rw [Net.addSpike_bd]
    split_ifs with hb
    · rw [hb]; rfl
    · change push _ (D.pos (N.bd b)) = _
      rw [D.pos_bd, push_apply, peak_of_ne fun h => hb (Fin.ext h), add_zero]
  pos_interior := by
    rintro (_ | v) hv
    · exact absurd ⟨k, by rw [Net.addSpike_bd, if_pos rfl]⟩ hv
    · change 0 < (D.pos v).2 + peak k (D.pos v).1
      by_cases h : v ∈ range N.bd
      · obtain ⟨b, rfl⟩ := h
        by_cases hb : b = k
        · rw [D.pos_bd, hb, peak_self]; norm_num
        · exact absurd ⟨b, by rw [Net.addSpike_bd, if_neg hb]⟩ hv
      · exact add_pos_of_pos_of_nonneg (D.pos_interior v h) (peak_nonneg _ _)
  arc_zero := by
    rintro (_ | e)
    · change (((k : ℕ) : ℝ), ((0 : I) : ℝ)) = (((k : ℕ) : ℝ), 0); simp
    · exact congrArg (push _) (D.arc_zero e)
  arc_one := by
    rintro (_ | e)
    · change (((k : ℕ) : ℝ), ((1 : I) : ℝ)) = push _ (D.pos (N.bd k))
      rw [D.pos_bd, push_apply, peak_self]; simp
    · exact congrArg (push _) (D.arc_one e)
  arc_injOn := by
    rintro (_ | e) s hs s' hs' h
    · exact Subtype.ext (congrArg Prod.snd h)
    · exact D.arc_injOn e hs hs' (push_injective _ h)
  arc_interior := by
    rintro (_ | e) s hs
    · exact hs.1
    · exact add_pos_of_pos_of_nonneg (D.arc_interior e s hs) (peak_nonneg _ _)
  arc_ne_pos := by
    rintro (_ | e) (_ | v) s hs h
    · exact hs.1.ne' (Subtype.ext (congrArg Prod.snd h))
    · have h1 : (((k : ℕ) : ℝ)) = (D.pos v).1 := congrArg Prod.fst h
      have h2 : (s : ℝ) = (D.pos v).2 + peak k (D.pos v).1 := congrArg Prod.snd h
      have h3 : (s : ℝ) < 1 := hs.2
      rw [← h1, peak_self] at h2
      linarith [D.pos_nonneg v]
    · have h2 : (D.arc e s).2 + peak k (D.arc e s).1 = 0 := congrArg Prod.snd h
      linarith [D.arc_interior e s hs, peak_nonneg k (D.arc e s).1]
    · exact D.arc_ne_pos e v s hs (push_injective _ h)
  arc_disjoint := by
    have key : ∀ e, ∀ s ∈ Ioo (0 : I) 1, ∀ s' ∈ Ioo (0 : I) 1,
        (((k : ℕ) : ℝ), (s : ℝ)) ≠ push (peak k) (D.arc e s') := fun e s hs s' hs' h => by
      have h1 : (((k : ℕ) : ℝ)) = (D.arc e s').1 := congrArg Prod.fst h
      have h2 : (s : ℝ) = (D.arc e s').2 + peak k (D.arc e s').1 := congrArg Prod.snd h
      have h3 : (s : ℝ) < 1 := hs.2
      rw [← h1, peak_self] at h2
      linarith [D.arc_interior e s' hs']
    rintro (_ | e) (_ | e') he s hs s' hs' h
    · exact he rfl
    · exact key e' s hs s' hs' h
    · exact key e s' hs' s hs h.symm
    · exact D.arc_disjoint e e' (fun h => he (congrArg some h)) s hs s' hs' (push_injective _ h)

/-- An edge between the boundary vertices `k` and `k + 1` keeps a network circular planar. -/
noncomputable def addEdge (D : Drawing N) {k k' : Fin (n + 1)} (hk : (k' : ℕ) = k + 1) (t : K) :
    Drawing (N.addEdge k k' t) where
  pos v := push (bump k) (D.pos v)
  arc e := e.elim ⟨fun s => (((k : ℕ) : ℝ) + (s : ℝ), bump k ((k : ℕ) + (s : ℝ)) / 2), by fun_prop⟩
    fun e => (push (bump k)).comp (D.arc e)
  pos_injective := (push_injective _).comp D.pos_injective
  pos_bd b := by
    change push _ (D.pos (N.bd b)) = _
    rw [D.pos_bd, push_apply, bump_nat, add_zero]
  pos_interior v hv := add_pos_of_pos_of_nonneg (D.pos_interior v hv) (bump_nonneg _ _)
  arc_zero := by
    rintro (_ | e)
    · change (((k : ℕ) : ℝ) + ((0 : I) : ℝ), bump k ((k : ℕ) + ((0 : I) : ℝ)) / 2)
        = push _ (D.pos (N.bd k))
      rw [D.pos_bd, push_apply, bump_nat, Set.Icc.coe_zero, add_zero, bump_nat]; simp
    · exact congrArg (push _) (D.arc_zero e)
  arc_one := by
    rintro (_ | e)
    · change (((k : ℕ) : ℝ) + ((1 : I) : ℝ), bump k ((k : ℕ) + ((1 : I) : ℝ)) / 2)
        = push _ (D.pos (N.bd k'))
      have h : ((k : ℕ) : ℝ) + 1 = ((k' : ℕ) : ℝ) := by rw [hk]; push_cast; rfl
      rw [D.pos_bd, push_apply, bump_nat, Set.Icc.coe_one, h, bump_nat]; simp
    · exact congrArg (push _) (D.arc_one e)
  arc_injOn := by
    rintro (_ | e) s hs s' hs' h
    · exact Subtype.ext (add_left_cancel (congrArg Prod.fst h))
    · exact D.arc_injOn e hs hs' (push_injective _ h)
  arc_interior := by
    rintro (_ | e) s hs
    · exact half_pos (bump_pos k hs.1 hs.2)
    · exact add_pos_of_pos_of_nonneg (D.arc_interior e s hs) (bump_nonneg _ _)
  arc_ne_pos := by
    rintro (_ | e) v s hs h
    · have h1 : ((k : ℕ) : ℝ) + s = (D.pos v).1 := congrArg Prod.fst h
      have h2 : bump k ((k : ℕ) + (s : ℝ)) / 2 = (D.pos v).2 + bump k (D.pos v).1 :=
        congrArg Prod.snd h
      rw [← h1] at h2
      linarith [D.pos_nonneg v, bump_pos k (s := s) hs.1 hs.2]
    · exact D.arc_ne_pos e v s hs (push_injective _ h)
  arc_disjoint := by
    have key : ∀ e, ∀ s ∈ Ioo (0 : I) 1, ∀ s' ∈ Ioo (0 : I) 1,
        (((k : ℕ) : ℝ) + (s : ℝ), bump k ((k : ℕ) + (s : ℝ)) / 2) ≠ push (bump k) (D.arc e s') :=
      fun e s hs s' hs' h => by
        have h1 : ((k : ℕ) : ℝ) + s = (D.arc e s').1 := congrArg Prod.fst h
        have h2 : bump k ((k : ℕ) + (s : ℝ)) / 2 = (D.arc e s').2 + bump k (D.arc e s').1 :=
          congrArg Prod.snd h
        rw [← h1] at h2
        linarith [D.arc_interior e s' hs', bump_pos k (s := s) hs.1 hs.2]
    rintro (_ | e) (_ | e') he s hs s' hs' h
    · exact he rfl
    · exact key e' s hs s' hs' h
    · exact key e s' hs' s hs h.symm
    · exact D.arc_disjoint e e' (fun h => he (congrArg some h)) s hs s' hs' (push_injective _ h)

end Drawing

variable [CommRing K] [LinearOrder K]

/-- The set `P(n + 1)` of the response matrices of finite circular planar networks with `n + 1`
boundary vertices and positive weights. -/
def planarResponse (K : Type*) [CommRing K] [LinearOrder K] (n : ℕ) :
    Set (Module.End K (Fin (n + 1) → K)) :=
  {L | ∃ (V E : Type) (_ : Fintype V) (_ : Fintype E) (_ : DecidableEq V)
    (N : Net K (Fin (n + 1)) V E), Nonempty (Drawing N) ∧ (∀ e, 0 < N.wt e) ∧ N.HasResponse L}

variable [IsStrictOrderedRing K]

/-- The response matrix of a circular planar network, after the operation `vᵢ(t)`, is the response
matrix of a circular planar network. -/
theorem planarResponse_vOp (hpos : ∀ a : K, 0 < a → IsUnit a) {L : Module.End K (Fin (n + 1) → K)}
    (hL : L ∈ planarResponse K n) (i : Fin (2 * n + 1)) {t : K} (ht : 0 ≤ t) :
    ∃ L' ∈ planarResponse K n, (graph L).map (vOp i t) = graph L' := by
  have hL' := hL
  obtain ⟨V, E, _, _, _, N, ⟨D⟩, hN, h⟩ := hL
  rcases ht.eq_or_lt with rfl | ht
  · refine ⟨L, hL', ?_⟩
    have : vOp i (0 : K) = 1 := by
      rw [vOp]; split_ifs
      · exact spikeOp_zero _
      · exact edgeOp_zero _ _
    rw [this]; exact Submodule.map_id _
  · rw [vOp]
    split_ifs with hi
    · obtain ⟨s, hs⟩ := (hpos t ht).exists_left_inv
      have hs0 : 0 < s := pos_of_mul_pos_left (hs ▸ one_pos) ht.le
      obtain ⟨r, hr⟩ := (hpos (1 + t * L (unitVec K ⟨i / 2, by omega⟩) ⟨i / 2, by omega⟩)
        (add_pos_of_pos_of_nonneg one_pos
          (mul_nonneg ht.le (h.diag_nonneg (fun e => (hN e).le) _)))).exists_right_inv
      refine ⟨_, ⟨Option V, Option E, inferInstance, inferInstance, inferInstance,
        N.addSpike ⟨i / 2, by omega⟩ s, ⟨D.addSpike _ s⟩, ?_, ?_⟩, graph_spike L _ hr⟩
      · rintro (_ | e)
        exacts [hs0, hN e]
      · rw [Net.HasResponse, Net.behaviour_spike N _ hs, h, ← graph_spike L _ hr]; rfl
    · refine ⟨_, ⟨V, Option E, inferInstance, inferInstance, inferInstance,
        N.addEdge ⟨i / 2, by omega⟩ ⟨i / 2 + 1, by omega⟩ t, ⟨D.addEdge rfl t⟩, ?_, ?_⟩,
        graph_edge L _ _ t⟩
      · rintro (_ | e)
        exacts [ht, hN e]
      · rw [Net.HasResponse, Net.behaviour_edge N, h, ← graph_edge L]; rfl

/-- **Theorem 4.3 of Lam–Pylyavskyy.** Let `m ≤ 2n + 1`. The nonnegative part of the electrical group
on `m` generators acts on the set `P(n + 1)` of the response matrices of circular planar networks,
and `uᵢ(t)` acts as the operation `vᵢ(t)`. The source has `m = 2n`, with the group in `Sp(2n)`; here
the group is given by any path of `m` linearly independent vectors with a left end.

Cited result: arxiv-1103.3475v3#theorem:4.3. -/
theorem theorem_4_3 (hpos : ∀ a : K, 0 < a → IsUnit a) {m : ℕ} (hm : m ≤ 2 * n + 1) {W : Type*}
    [AddCommGroup W] [Module K W] {ω : LinearMap.BilinForm K W} {x : Fin m → W} (hω : ω.IsAlt)
    (hx : IsPath ω x) (hli : LinearIndependent K x) {y : W} (hy : IsLeftEnd ω x y) :
    ∃ act : MulAction (nonnegPart (expGen hω x)) (planarResponse K n),
      ∀ (i : Fin m) (t : K) (ht : 0 ≤ t) (L : planarResponse K n),
        graph (act.smul ⟨expGen hω x i t, Submonoid.subset_closure ⟨i, t, ht, rfl⟩⟩ L).1
          = (graph L.1).map (vOp (Fin.castLE hm i) t) :=
  exists_mulAction hω hx hli hy hm _ fun _ hL i _ ht => planarResponse_vOp hpos hL (Fin.castLE hm i) ht

end MathlibExt.Electrical.Response
