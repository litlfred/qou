import QOU.Core.AngledGluingCorner
import MathlibExt.FiniteGeneratingSubset

/-!
# The holonomy of normal curves and the homology of the vertex links

The values `x` at the corners of a gluing of tetrahedra lie in an additive commutative group; they have sum `ω` in every
tetrahedron and `2 ω` around every edge. For logarithms of shape parameters `ω = π i`.

A closed normal curve in the vertex links has a chain `crossings`, the sum of the sides through which it leaves the
triangles. The chains of the curves around the vertices, and the sums of a side and the same side seen from the other
triangle, generate the subgroup `boundaries`. So the class of the chain modulo `boundaries` is the class of the curve in the
first homology of the links. `Spans G S` says that a set `S` of curves spans that homology.

* `holonomy_mem`: modulo `2 ω`, the holonomy of a closed curve depends only on its chain, and it is a homomorphism.
* `holonomy_mem_of_spans`: if the holonomy of the curves in a spanning set is a multiple of `2 ω`, so is that of every closed
  curve.
* `exists_spans_holonomy_eq_zero`: if the holonomy of every closed curve is a multiple of `2 ω`, then finitely many closed
  curves with holonomy zero span the homology.

## Why

Modulo `2 ω` there is a function `turnValue` on the sides of a triangle such that a segment from the side `d` to the side `e`
has the value `f e - f d + ω`. So the holonomy of a closed curve is a sum over the sides that it crosses. For the last
statement let the holonomy of `c` be `2 m ω`. Add `|m|` turns around a vertex to `c`, in the direction that subtracts. The new
curve has holonomy zero, and its chain differs from that of `c` by a boundary.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.3, 2.4.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles

variable {n : ℕ} {G : Gluing n} {M : Type*} [AddCommGroup M]

/-- The side through which a segment leaves its triangle. -/
def Seg.out (s : Seg n) : Side n := (s.tet, s.v, s.exit)

/-- **The chain of a curve**: the sum of the sides through which its `N` segments leave. -/
def crossings (s : ℕ → Seg n) (N : ℕ) : Side n → ℤ :=
  ∑ j ∈ Finset.range N, Pi.single (s j).out 1

variable (G) in
/-- The chains that are zero in the homology of the links: a side and the same side seen from the other triangle, and the
curves that turn always to the same hand, which go around a vertex. -/
def boundaries : AddSubgroup (Side n → ℤ) :=
  AddSubgroup.closure ({c | ∃ d : Side n, d.2.1 ≠ d.2.2 ∧ c = Pi.single d 1 + Pi.single (cross G d) 1} ∪
    {c | ∃ (s : ℕ → Seg n) (N : ℕ), IsClosedCurve G s N ∧ (∀ j, (s j).turn = (s 0).turn) ∧ c = crossings s N})

variable (G) in
/-- **The curves in `S` span the first homology of the links.** -/
def Spans (S : Set ((ℕ → Seg n) × ℕ)) : Prop :=
  ∀ (s : ℕ → Seg n) (N : ℕ), IsClosedCurve G s N →
    crossings s N ∈ AddSubgroup.closure ((fun c : (ℕ → Seg n) × ℕ => crossings c.1 c.2) '' S) ⊔ boundaries G

/-! ## The holonomy modulo `2 ω` -/

section value

variable (x : Fin n × Fin 3 → M) (ω : M)

/-- The value of a side of a triangle. -/
def turnValue (d : Side n) : M :=
  ![0, x (d.1, 0) + x (d.1, 1) + 2 • ω, x (d.1, 1) + ω] (sideKey d).2

/-- The value of the crossing of a side. -/
def crossValue (G : Gluing n) (d : Side n) : M := turnValue x ω d - turnValue x ω (cross G d) + ω

/-- The value of a chain. -/
def chainValue (G : Gluing n) : (Side n → ℤ) →+ M where
  toFun c := ∑ d, c d • crossValue x ω G d
  map_zero' := by simp
  map_add' c c' := by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]

theorem chainValue_single (d : Side n) : chainValue x ω G (Pi.single d 1) = crossValue x ω G d := by
  change ∑ e, (Pi.single d 1 : Side n → ℤ) e • _ = _
  rw [Finset.sum_eq_single d (fun e _ he => by rw [Pi.single_eq_of_ne he, zero_smul])
    (fun h => absurd (Finset.mem_univ d) h), Pi.single_eq_same, one_smul]

variable {x ω}

/-- The multiples of `2 ω`. -/
abbrev periods (ω : M) : AddSubgroup M := AddSubgroup.zmultiples (2 • ω)

theorem segment_mem (hx : ∀ i, ∑ c, x (i, c) = ω) (b : Bool) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    sgn b • x (sideKey (exitSide (!b) d)) -
      (turnValue x ω (exitSide b d) - turnValue x ω d + ω) ∈ periods ω := by
  have h := hx d.1
  rw [Fin.sum_univ_three] at h
  have k1 := sideKey_rot hd
  have k2 := sideKey_rot_rot hd
  have hd1 : (rot d).1 = d.1 := rfl
  have hd2 : (rot (rot d)).1 = d.1 := rfl
  have hs : (sideKey d).1 = d.1 := rfl
  obtain ⟨c, hc⟩ : ∃ c, c = (sideKey d).2 := ⟨_, rfl⟩
  cases b
  · simp only [sgn, exitSide, Bool.not_false, if_true, Bool.false_eq_true, if_false, turnValue, k1, k2, hs, hd2, ← hc]
    fin_cases c
    · refine ⟨-2, ?_⟩
      change (-2 : ℤ) • (2 • ω) = (-1 : ℤ) • x (d.1, 2) - (x (d.1, 0) + x (d.1, 1) + 2 • ω - 0 + ω)
      rw [← h]; abel
    · refine ⟨0, ?_⟩
      change (0 : ℤ) • (2 • ω) = (-1 : ℤ) • x (d.1, 0) -
        (x (d.1, 1) + ω - (x (d.1, 0) + x (d.1, 1) + 2 • ω) + ω)
      rw [zero_smul]; abel
    · refine ⟨0, ?_⟩
      change (0 : ℤ) • (2 • ω) = (-1 : ℤ) • x (d.1, 1) - (0 - (x (d.1, 1) + ω) + ω)
      rw [zero_smul]; abel
  · simp only [sgn, exitSide, Bool.not_true, if_true, Bool.false_eq_true, if_false, turnValue, k1, k2, hs, hd1, ← hc]
    fin_cases c
    · refine ⟨-1, ?_⟩
      change (-1 : ℤ) • (2 • ω) = (1 : ℤ) • x (d.1, 1) - (x (d.1, 1) + ω - 0 + ω)
      abel
    · refine ⟨1, ?_⟩
      change (1 : ℤ) • (2 • ω) = (1 : ℤ) • x (d.1, 2) - (0 - (x (d.1, 0) + x (d.1, 1) + 2 • ω) + ω)
      rw [← h]; abel
    · refine ⟨-1, ?_⟩
      change (-1 : ℤ) • (2 • ω) = (1 : ℤ) • x (d.1, 0) -
        (x (d.1, 0) + x (d.1, 1) + 2 • ω - (x (d.1, 1) + ω) + ω)
      abel

theorem segOf_out (b : Bool) (d : Side n) (hd : d.2.1 ≠ d.2.2) : (segOf b d hd).out = exitSide b d := by
  cases b <;> rfl

/-- **The holonomy modulo `2 ω` is a homomorphism of the chain.** -/
theorem holonomy_mem (h : G.WellFormed) (hx : ∀ i, ∑ c, x (i, c) = ω) {s : ℕ → Seg n} {N : ℕ}
    (hs : IsClosedCurve G s N) : holonomy x s N - chainValue x ω G (crossings s N) ∈ periods ω := by
  obtain ⟨d, hd, b, hN, hj⟩ := exists_walk h hs
  have e : holonomy x s N - chainValue x ω G (crossings s N) = ∑ j ∈ Finset.range N,
      (sgn (b j) • x (sideKey (exitSide (!b j) (walk (step G) d b j))) -
        (turnValue x ω (exitSide (b j) (walk (step G) d b j)) - turnValue x ω (walk (step G) d b j) + ω)) := by
    have t := Finset.sum_range_sub (fun j => turnValue x ω (walk (step G) d b j)) N
    rw [hN] at t
    change _ = turnValue x ω d - turnValue x ω d at t
    rw [sub_self, Finset.sum_sub_distrib] at t
    rw [holonomy, crossings, map_sum, ← Finset.sum_sub_distrib, ← sub_eq_zero, ← Finset.sum_sub_distrib, ← t,
      ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hj j, segOf_turn, segOf_corner, segOf_out, chainValue_single, crossValue]
    change _ = turnValue x ω (cross G (exitSide (b j) (walk (step G) d b j))) - _
    abel
  rw [e]
  exact sum_mem fun j _ => segment_mem hx (b j) (walk_ne h hd b j)

end value

/-! ## Curves around a vertex -/

/-- The walk that turns always to the same hand. -/
theorem walk_const (b : Bool) (d : Side n) (j : ℕ) : walk (step G) d (fun _ => b) j = (step G b)^[j] d := by
  induction j with
  | zero => rfl
  | succ j ih => rw [walk, ih, Function.iterate_succ_apply']

/-- The curve that turns always to the same hand. -/
def loop (h : G.WellFormed) (b : Bool) {d : Side n} (hd : d.2.1 ≠ d.2.2) (j : ℕ) : Seg n :=
  segOf b ((step G b)^[j] d) (by rw [← walk_const]; exact walk_ne h hd _ _)

theorem loop_isClosedCurve (h : G.WellFormed) (b : Bool) {d : Side n} (hd : d.2.1 ≠ d.2.2) {N : ℕ}
    (hN : (step G b)^[N] d = d) : IsClosedCurve G (loop h b hd) N where
  follows j := (follows_segOf _ _).2 (Function.iterate_succ_apply' _ _ _)
  closed := by simp only [loop, hN, Function.iterate_zero, id_eq]

/-- A sum over several periods. -/
theorem sum_periods {A : Type*} (f : A → A) (g : A → M) {a : A} {p : ℕ} (hp : f^[p] a = a) (m : ℕ) :
    ∑ j ∈ Finset.range (p * m), g (f^[j] a) = m • ∑ j ∈ Finset.range p, g (f^[j] a) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.mul_succ, Finset.sum_range_add, ih, succ_nsmul]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    have hm : f^[p * m] a = a := by
      rw [Function.iterate_mul]
      exact Function.iterate_fixed hp m
    rw [Nat.add_comm, Function.iterate_add_apply, hm]

theorem iterate_inverse {A : Type*} {f f' : A → A} (hf : ∀ a, f' (f a) = a) (k : ℕ) (a : A) :
    f'^[k] (f^[k] a) = a := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Function.iterate_succ_apply, Function.iterate_succ_apply', hf, ih]

/-- A sum over a period is the same for a map and its inverse. -/
theorem sum_inverse {A : Type*} {f f' : A → A} (hf : ∀ a, f' (f a) = a) (g : A → M) {a : A} {p : ℕ}
    (hp : f^[p] a = a) : ∑ j ∈ Finset.range p, g (f'^[j] a) = ∑ j ∈ Finset.range p, g (f^[j] a) := by
  have hi : ∀ j k, f'^[k] (f^[j + k] a) = f^[j] a := fun j k => by
    rw [Nat.add_comm, Function.iterate_add_apply, iterate_inverse hf]
  cases p with
  | zero => rfl
  | succ q =>
    rw [Finset.sum_range_succ', Finset.sum_range_succ', ← Finset.sum_range_reflect]
    congr 1
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj := Finset.mem_range.1 hj
    have h1 := hi (j + 1) (q - 1 - j + 1)
    rw [show j + 1 + (q - 1 - j + 1) = q + 1 by omega, hp] at h1
    rw [h1]

variable {x : Fin n × Fin 3 → M} {ω : M}

/-- **Turning around a vertex.** From every side one comes back after `p` steps, the holonomy is then `± 2 ω`, and every
number of steps that leads back is a multiple of `p`. -/
theorem exists_turn (h : G.WellFormed) (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G x φ = 2 • ω) (b : Bool)
    {d : Side n} (hd : d.2.1 ≠ d.2.2) : ∃ p : ℕ, 0 < p ∧ (step G b)^[p] d = d ∧
      ∑ j ∈ Finset.range p, x (sideKey (exitSide (!b) ((step G b)^[j] d))) = 2 • ω ∧
        ∀ N, (step G b)^[N] d = d → p ∣ N := by
  have right : ∀ (e : ProperSide n) (j : ℕ),
      (step G false)^[j] (rot (rot e.1)) = rot (rot ((aroundSide h)^[j] e).1) := fun e j => by
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']
      simp only [step, exitSide, aroundSide, Bool.false_eq_true, if_false, rot_rot_rot]
  have sum : ∀ e : ProperSide n, ∑ j ∈ Finset.range (Function.minimalPeriod (aroundSide h) e),
      x (sideKey ((aroundSide h)^[j] e).1) = 2 • ω := fun e => by
    have : ∀ v k, v ≠ k → rotFace v k ≠ rotFace v (rotFace v k) := by decide
    rw [← edgeSum_cornerFlag h, he _ (this _ _ e.2)]
  have pos : ∀ e : ProperSide n, 0 < Function.minimalPeriod (aroundSide h) e := fun e => by
    rw [minimalPeriod_aroundSide]
    exact Function.minimalPeriod_pos_of_mem_periodicPts ((G.next_injective h).mem_periodicPts _)
  cases b
  · set e : ProperSide n := ⟨rot d, rot_ne hd⟩ with hedef
    have hde : rot (rot e.1) = d := rot_rot_rot d
    refine ⟨Function.minimalPeriod (aroundSide h) e, pos e, ?_, ?_, fun N hN => ?_⟩
    · rw [← hde, right, Function.iterate_minimalPeriod]
    · rw [← sum e]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← hde, right]
      simp only [exitSide, Bool.not_false, if_true, rot_rot_rot]
    · refine Function.IsPeriodicPt.minimalPeriod_dvd (Subtype.ext (rot_injective (rot_injective ?_)))
      rw [← right, hde, hN]
  · set e : ProperSide n := ⟨rot (rot d), rot_ne (rot_ne hd)⟩ with hedef
    let f' : ProperSide n → ProperSide n := fun e =>
      ⟨rot (rot (cross G (rot (rot e.1)))), rot_ne (rot_ne (cross_ne h (rot_ne (rot_ne e.2))))⟩
    have i1 : ∀ a, f' (aroundSide h a) = a := fun a => Subtype.ext (by
      simp only [f', aroundSide, rot_rot_rot]
      rw [cross_cross h, rot_rot_rot])
    have i2 : ∀ a, aroundSide h (f' a) = a := fun a => Subtype.ext (by
      simp only [f', aroundSide, rot_rot_rot]
      rw [cross_cross h, rot_rot_rot])
    have left : ∀ j : ℕ, (step G true)^[j] d = rot (f'^[j] e).1 := fun j => by
      induction j with
      | zero => exact (rot_rot_rot d).symm
      | succ j ih =>
        rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']
        simp only [step, exitSide, if_true, f', rot_rot_rot]
    have hp := Function.iterate_minimalPeriod (f := aroundSide h) (x := e)
    refine ⟨Function.minimalPeriod (aroundSide h) e, pos e, ?_, ?_, fun N hN => ?_⟩
    · have := iterate_inverse i1 (Function.minimalPeriod (aroundSide h) e) e
      rw [hp] at this
      rw [left, this, hedef, rot_rot_rot]
    · rw [← sum e, ← sum_inverse i1 (fun e => x (sideKey e.1)) hp]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [left]
      simp only [exitSide, Bool.not_true, Bool.false_eq_true, if_false, rot_rot_rot]
    · refine Function.IsPeriodicPt.minimalPeriod_dvd ?_
      have h1 : f'^[N] e = e := Subtype.ext (rot_injective (by rw [← left, hN, hedef, rot_rot_rot]))
      have := iterate_inverse i2 N e
      rwa [h1] at this

/-- The holonomy of a walk. -/
theorem holonomy_eq (h : G.WellFormed) {d : Side n} (hd : d.2.1 ≠ d.2.2) {b : ℕ → Bool} {N : ℕ} {s : ℕ → Seg n}
    (hs : ∀ j < N, s j = segOf (b j) (walk (step G) d b j) (walk_ne h hd b j)) :
    holonomy x s N = ∑ j ∈ Finset.range N, sgn (b j) • x (sideKey (exitSide (!b j) (walk (step G) d b j))) :=
  Finset.sum_congr rfl fun j hj => by rw [hs j (Finset.mem_range.1 hj), segOf_turn, segOf_corner]

/-- The chain of a walk. -/
theorem crossings_eq (h : G.WellFormed) {d : Side n} (hd : d.2.1 ≠ d.2.2) {b : ℕ → Bool} {N : ℕ} {s : ℕ → Seg n}
    (hs : ∀ j < N, s j = segOf (b j) (walk (step G) d b j) (walk_ne h hd b j)) :
    crossings s N = ∑ j ∈ Finset.range N, Pi.single (exitSide (b j) (walk (step G) d b j)) 1 :=
  Finset.sum_congr rfl fun j hj => by rw [hs j (Finset.mem_range.1 hj), segOf_out]

/-- A curve around a vertex has as holonomy a multiple of `2 ω`. -/
theorem holonomy_mem_of_turn (h : G.WellFormed) (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G x φ = 2 • ω)
    {s : ℕ → Seg n} {N : ℕ} (hs : IsClosedCurve G s N) (ht : ∀ j, (s j).turn = (s 0).turn) :
    holonomy x s N ∈ periods ω := by
  obtain ⟨d, hd, b, hN, hj⟩ := exists_walk h hs
  have hb : b = fun _ => b 0 := funext fun j => by
    have := ht j
    rw [hj j, hj 0, segOf_turn, segOf_turn] at this
    revert this
    cases b j <;> cases b 0 <;> decide
  rw [holonomy_eq h hd fun j _ => hj j]
  generalize b 0 = β at hb
  subst hb
  simp only [walk_const] at hN ⊢
  obtain ⟨p, -, hp, hsum, hdvd⟩ := exists_turn h he β hd
  obtain ⟨m, rfl⟩ := hdvd N hN
  rw [← Finset.smul_sum, sum_periods _ (fun d => x (sideKey (exitSide (!β) d))) hp, hsum]
  exact AddSubgroup.zsmul_mem _ (AddSubgroup.nsmul_mem _ (AddSubgroup.mem_zmultiples _) _) _

/-- The value of a boundary is a multiple of `2 ω`. -/
theorem chainValue_mem_of_boundary (h : G.WellFormed) (hx : ∀ i, ∑ c, x (i, c) = ω)
    (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G x φ = 2 • ω) {c : Side n → ℤ} (hc : c ∈ boundaries G) :
    chainValue x ω G c ∈ periods ω := by
  change c ∈ (periods ω).comap (chainValue x ω G)
  refine (AddSubgroup.closure_le _).2 ?_ hc
  rintro _ (⟨d, -, rfl⟩ | ⟨s, N, hs, ht, rfl⟩)
  · refine ⟨1, ?_⟩
    rw [map_add, chainValue_single, chainValue_single, crossValue, crossValue, cross_cross h]
    change (1 : ℤ) • (2 • ω) = _
    abel
  · have h1 := holonomy_mem h hx hs
    have h2 := holonomy_mem_of_turn h he hs ht
    have := sub_mem h2 h1
    rwa [sub_sub_cancel] at this

/-- **Curves that span are enough.** If the holonomy of the curves in a spanning set is a multiple of `2 ω`, so is the holonomy
of every closed curve. -/
theorem holonomy_mem_of_spans (h : G.WellFormed) (hx : ∀ i, ∑ c, x (i, c) = ω)
    (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G x φ = 2 • ω) {S : Set ((ℕ → Seg n) × ℕ)} (hS : Spans G S)
    (hc : ∀ c ∈ S, IsClosedCurve G c.1 c.2 ∧ holonomy x c.1 c.2 ∈ periods ω) {s : ℕ → Seg n} {N : ℕ}
    (hs : IsClosedCurve G s N) : holonomy x s N ∈ periods ω := by
  have h1 : AddSubgroup.closure ((fun c : (ℕ → Seg n) × ℕ => crossings c.1 c.2) '' S) ⊔ boundaries G ≤
      (periods ω).comap (chainValue x ω G) := by
    refine sup_le ((AddSubgroup.closure_le _).2 ?_) fun c hc => chainValue_mem_of_boundary h hx he hc
    rintro _ ⟨c, hcS, rfl⟩
    have := sub_mem (hc c hcS).2 (holonomy_mem h hx (hc c hcS).1)
    rwa [sub_sub_cancel] at this
  have h2 : chainValue x ω G (crossings s N) ∈ periods ω := h1 (hS s N hs)
  have := add_mem (holonomy_mem h hx hs) h2
  rwa [sub_add_cancel] at this

/-- Two walks that agree in the first `N` moves. -/
theorem walk_congr {D : Type*} (a : Bool → D → D) (d : D) {b b' : ℕ → Bool} {N : ℕ} (hb : ∀ j < N, b j = b' j) :
    ∀ j ≤ N, walk a d b j = walk a d b' j := fun j hj => by
  induction j with
  | zero => rfl
  | succ j ih => rw [walk, walk, ih (by omega), hb j (by omega)]

/-- **A closed curve can be changed by turns around a vertex.** Its holonomy changes by any multiple of `2 ω`, and its class
in the homology does not change. -/
theorem exists_add_turns (h : G.WellFormed) (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G x φ = 2 • ω)
    {s : ℕ → Seg n} {N : ℕ} (hs : IsClosedCurve G s N) (β : Bool) (m : ℕ) :
    ∃ (s' : ℕ → Seg n) (N' : ℕ), IsClosedCurve G s' N' ∧ holonomy x s' N' = holonomy x s N + m • sgn β • (2 • ω) ∧
      crossings s' N' - crossings s N ∈ boundaries G := by
  obtain rfl | hm := Nat.eq_zero_or_pos m
  · exact ⟨s, N, hs, by simp, by simp only [sub_self, zero_mem]⟩
  obtain ⟨d, hd, b, hN, hj⟩ := exists_walk h hs
  obtain ⟨p, hp0, hp, hsum, -⟩ := exists_turn h he β hd
  have hpm : (step G β)^[p * m] d = d := by
    rw [Function.iterate_mul]
    exact Function.iterate_fixed hp m
  let b' : ℕ → Bool := fun j => if j < N then b j else β
  have w1 : ∀ j ≤ N, walk (step G) d b' j = walk (step G) d b j :=
    walk_congr _ _ fun j hj => if_pos hj
  have w2 : ∀ j, walk (step G) d b' (N + j) = (step G β)^[j] d := fun j => by
    induction j with
    | zero => exact (w1 N le_rfl).trans hN
    | succ j ih =>
      rw [← Nat.add_assoc, walk, ih, Function.iterate_succ_apply', show b' (N + j) = β from if_neg (by omega)]
  have c1 : ∀ j < N, b' j = b j := fun j hj => if_pos hj
  have c2 : ∀ j, b' (N + j) = β := fun j => if_neg (by omega)
  obtain ⟨s', hs', hj'⟩ := exists_curve h hd (b := b') (N := N + p * m)
    (Nat.add_pos_right _ (Nat.mul_pos hp0 hm)) (by rw [w2, hpm])
  refine ⟨s', N + p * m, hs', ?_, ?_⟩
  · rw [holonomy_eq h hd hj', holonomy_eq h hd fun j _ => hj j, Finset.sum_range_add]
    congr 1
    · exact Finset.sum_congr rfl fun j hj => by
        rw [c1 j (Finset.mem_range.1 hj), w1 j (Finset.mem_range.1 hj).le]
    · simp only [c2, w2]
      rw [← Finset.smul_sum, sum_periods _ (fun d => x (sideKey (exitSide (!β) d))) hp, hsum, smul_comm]
  · have e : crossings s' (N + p * m) - crossings s N = crossings (loop h β hd) (p * m) := by
      rw [crossings_eq h hd hj', crossings_eq h hd fun j _ => hj j, Finset.sum_range_add, sub_eq_iff_eq_add,
        add_comm]
      congr 1
      · refine Finset.sum_congr rfl fun j _ => ?_
        rw [c2, w2, loop, segOf_out]
      · exact Finset.sum_congr rfl fun j hj => by
          rw [c1 j (Finset.mem_range.1 hj), w1 j (Finset.mem_range.1 hj).le]
    rw [e]
    exact AddSubgroup.subset_closure (.inr ⟨_, _, loop_isClosedCurve h β hd hpm,
      fun j => by rw [loop, loop, segOf_turn, segOf_turn], rfl⟩)

/-- **Finitely many of the curves that span are enough.** -/
theorem Spans.exists_finite {T : Set ((ℕ → Seg n) × ℕ)} (hT : Spans G T) : ∃ S ⊆ T, S.Finite ∧ Spans G S := by
  obtain ⟨S, hS, hSf, hSc⟩ := Set.exists_subset_image_finite_and.1
    (AddSubgroup.exists_finite_closure_eq ((fun c : (ℕ → Seg n) × ℕ => crossings c.1 c.2) '' T))
  exact ⟨S, hS, hSf, fun s N hs => hSc ▸ hT s N hs⟩

/-- **Curves with holonomy zero that span.** If the holonomy of every closed curve is a multiple of `2 ω`, finitely many
closed curves with holonomy zero span the homology of the links. -/
theorem exists_spans_holonomy_eq_zero (h : G.WellFormed)
    (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G x φ = 2 • ω)
    (hc : ∀ (s : ℕ → Seg n) (N : ℕ), IsClosedCurve G s N → holonomy x s N ∈ periods ω) :
    ∃ S : Set ((ℕ → Seg n) × ℕ), S.Finite ∧ (∀ c ∈ S, IsClosedCurve G c.1 c.2 ∧ holonomy x c.1 c.2 = 0) ∧
      Spans G S := by
  let T : Set ((ℕ → Seg n) × ℕ) := {c | IsClosedCurve G c.1 c.2 ∧ holonomy x c.1 c.2 = 0}
  have hT : Spans G T := fun s N hs => by
    obtain ⟨m, hm⟩ := hc s N hs
    have hm : m • (2 • ω) = holonomy x s N := hm
    obtain ⟨s', N', hs', e1, e2⟩ : ∃ (s' : ℕ → Seg n) (N' : ℕ), IsClosedCurve G s' N' ∧ holonomy x s' N' = 0 ∧
        crossings s' N' - crossings s N ∈ boundaries G := by
      obtain ⟨k, rfl | rfl⟩ := m.eq_nat_or_neg
      · obtain ⟨s', N', h1, h2, h3⟩ := exists_add_turns h he hs false k
        refine ⟨s', N', h1, ?_, h3⟩
        rw [h2, ← hm, sgn, if_neg Bool.false_ne_true, natCast_zsmul, neg_one_zsmul, smul_neg, add_neg_cancel]
      · obtain ⟨s', N', h1, h2, h3⟩ := exists_add_turns h he hs true k
        refine ⟨s', N', h1, ?_, h3⟩
        rw [h2, ← hm, sgn, if_pos rfl, neg_smul, natCast_zsmul, one_zsmul, neg_add_cancel]
    have h1 := sub_mem (AddSubgroup.mem_sup_left (T := boundaries G)
      (AddSubgroup.subset_closure (Set.mem_image_of_mem (fun c : (ℕ → Seg n) × ℕ => crossings c.1 c.2)
        (show (s', N') ∈ T from ⟨hs', e1⟩)))) (AddSubgroup.mem_sup_right e2)
    rwa [sub_sub_cancel] at h1
  obtain ⟨S, hS, hSf, hSs⟩ := hT.exists_finite
  exact ⟨S, hSf, fun c hc => hS hc, hSs⟩

end QOU.Core.AngledGluing
