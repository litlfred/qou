import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Combinatorics.SimpleGraph.Trails
import Mathlib.Data.Fintype.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Counting a fold: telescoped Stokes, gauge, and Euler walks

Companion of `docs/audits/2027-01-02-fold-stokes-count.md`.

* `telescope_stokes`: in any ring, for a unit `s` with inverse `s'` and
  `s - s' = h` central, `sⁿ - s'ⁿ = h · Σ_{i<n} sⁱ s'^{n-1-i}`. This is the
  ordered Stokes sum of `n` crossings of one pair of strands (the scalar case
  is `QOU.MassTheory.MTower.sub_mul_qIntSym`).
* `antisymmetric_telescope`: on the eigenvalue `-q⁻¹` the same sum is
  `(-1)ⁿ` times the one on `q`, for `n + 1` crossings.
* `zpow_prod_of_sum_zero`: letters that are powers of one element, with
  exponents summing to `0`, multiply to `1`.
* `gauge_holonomy`: for a pure-gauge connection `U v w = g v * (g w)⁻¹` in a
  group, the holonomy of a path is `g (first) * (g last)⁻¹`; a closed path
  has holonomy `1`.
* The graph `joined e`: two simplices joined along `e` rim corners. Tips have
  degree `e`, rim corners `e + 1`; after the 2-3 move every corner has
  degree `e + 1`. With Mathlib's `IsEulerian.even_degree_iff`: for `e` odd an
  Euler walk runs from tip to tip, and after the move it is closed.
-/

open Finset

namespace QOU.BraidsAndKnots.FoldStokesCount

section Telescope

variable {A : Type*} [Ring A]

/-- The ordered Stokes sum of `n` stacked crossings. -/
theorem telescope_stokes (s s' h : A) (hs : s * s' = 1) (hs' : s' * s = 1)
    (hh : s - s' = h) (hc : ∀ x : A, h * x = x * h) (n : ℕ) :
    s ^ n - s' ^ n = h * ∑ i ∈ range n, s ^ i * s' ^ (n - 1 - i) := by
  have hcomm : Commute s s' := by unfold Commute SemiconjBy; rw [hs, hs']
  rw [← hcomm.geom_sum₂_mul n, hh, hc]

end Telescope

section Eigen

variable {R : Type*} [CommRing R]

/-- The quantum integer `[n] = Σ_{i<n} qⁱ tⁿ⁻¹⁻ⁱ`. -/
def qint (q t : R) (n : ℕ) : R := ∑ i ∈ range n, q ^ i * t ^ (n - 1 - i)

theorem symmetric_telescope (q t : R) (n : ℕ) :
    q ^ n - t ^ n = (q - t) * qint q t n := by
  unfold qint; rw [mul_comm]; exact ((Commute.all q t).geom_sum₂_mul n).symm

/-- On the antisymmetric eigenvalue, `n + 1` stacked crossings give `(-1)ⁿ h [n+1]`. -/
theorem antisymmetric_telescope (q t : R) (n : ℕ) :
    (-t) ^ (n + 1) - (-q) ^ (n + 1) = (-1) ^ n * ((q - t) * qint q t (n + 1)) := by
  rw [← symmetric_telescope, neg_pow t, neg_pow q, pow_succ (-1 : R) n]; ring

end Eigen

section Letters

variable {G : Type*} [Group G]

/-- Letters that are powers of one element multiply to the power of the sum. -/
theorem zpow_prod (σ : G) (l : List ℤ) : (l.map (σ ^ ·)).prod = σ ^ l.sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp [List.prod_cons, ih, zpow_add]

/-- If every edge enters once with each orientation, the exponents sum to `0` and
the product of the letters is `1`: no crossing is left stacked. -/
theorem zpow_prod_of_sum_zero (σ : G) (l : List ℤ) (h : l.sum = 0) :
    (l.map (σ ^ ·)).prod = 1 := by rw [zpow_prod, h, zpow_zero]

/-- Holonomy of a path (a list of corners) for edge transports `U`. -/
def hol {V : Type*} (U : V → V → G) : List V → G
  | [] => 1
  | [_] => 1
  | v :: w :: rest => U v w * hol U (w :: rest)

/-- For a pure-gauge (flat, simply connected) connection the holonomy telescopes. -/
theorem gauge_holonomy {V : Type*} (g : V → G) (v : V) (rest : List V) :
    hol (fun a b => g a * (g b)⁻¹) (v :: rest) = g v * (g ((v :: rest).getLast (by simp)))⁻¹ := by
  induction rest generalizing v with
  | nil => simp [hol]
  | cons w rest ih =>
    simp only [hol]; rw [ih w]
    simp only [List.getLast_cons_cons]; rw [mul_assoc, inv_mul_cancel_left]

/-- A closed path has holonomy `1` for a pure-gauge connection. -/
theorem gauge_holonomy_closed {V : Type*} (g : V → G) (v : V) (rest : List V)
    (hclosed : (v :: rest).getLast (by simp) = v) :
    hol (fun a b => g a * (g b)⁻¹) (v :: rest) = 1 := by
  rw [gauge_holonomy, hclosed, mul_inv_cancel]

end Letters

section Walks

/-- Two simplices joined along `e` rim corners `0, …, e-1`; tips `e` and `e+1`.
With `move = true` the tips are joined too (the 2-3 move). -/
def joined (e : ℕ) (move : Bool) : SimpleGraph (Fin (e + 2)) where
  Adj v w := v ≠ w ∧ (move = true ∨ ¬ (e ≤ v.val ∧ e ≤ w.val))
  symm := ⟨fun v w h => ⟨h.1.symm, by tauto⟩⟩
  loopless := ⟨fun v h => h.1 rfl⟩

instance (e : ℕ) (move : Bool) : DecidableRel (joined e move).Adj := by
  intro v w; unfold joined; infer_instance

theorem adj_iff (e : ℕ) (move : Bool) (v w : Fin (e + 2)) :
    (joined e move).Adj v w ↔ v ≠ w ∧ (move = true ∨ ¬ (e ≤ v.val ∧ e ≤ w.val)) := Iff.rfl

theorem degree_tip (e : ℕ) (v : Fin (e + 2)) (hv : e ≤ v.val) :
    (joined e false).degree v = e := by
  rw [← SimpleGraph.card_neighborFinset_eq_degree]
  have : (joined e false).neighborFinset v = univ.filter (fun w : Fin (e + 2) => w.val < e) := by
    ext w
    rw [SimpleGraph.mem_neighborFinset, adj_iff]; simp only [mem_filter, mem_univ, true_and]
    constructor
    · rintro ⟨h1, h2⟩
      rcases h2 with h2 | h2
      · exact absurd h2 (by decide)
      · by_contra hw; exact h2 ⟨hv, by omega⟩
    · intro hw
      refine ⟨fun h => ?_, Or.inr (fun h => by omega)⟩
      subst h; omega
  rw [this]
  rw [Fin.card_filter_val_lt]; omega

theorem degree_rim (e : ℕ) (v : Fin (e + 2)) (hv : v.val < e) :
    (joined e false).degree v = e + 1 := by
  rw [← SimpleGraph.card_neighborFinset_eq_degree]
  have : (joined e false).neighborFinset v = univ.erase v := by
    ext w
    rw [SimpleGraph.mem_neighborFinset, adj_iff]; simp only [mem_erase, mem_univ, and_true]
    constructor
    · rintro ⟨h1, _⟩; exact fun h => h1 h.symm
    · intro hw; exact ⟨fun h => hw h.symm, Or.inr (fun h => by omega)⟩
  rw [this, card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin]; omega

theorem degree_after_move (e : ℕ) (v : Fin (e + 2)) :
    (joined e true).degree v = e + 1 := by
  rw [← SimpleGraph.card_neighborFinset_eq_degree]
  have : (joined e true).neighborFinset v = univ.erase v := by
    ext w
    rw [SimpleGraph.mem_neighborFinset, adj_iff]; simp only [mem_erase, mem_univ, and_true]
    constructor
    · rintro ⟨h1, _⟩; exact fun h => h1 h.symm
    · intro hw; exact ⟨fun h => hw h.symm, Or.inl trivial⟩
  rw [this, card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin]; omega

/-- For `e` odd, every Euler walk before the move runs from one tip to the other. -/
theorem euler_tip_to_tip (e : ℕ) (he : Odd e) {u v : Fin (e + 2)}
    (p : (joined e false).Walk u v) (hp : p.IsEulerian) :
    u ≠ v ∧ e ≤ u.val ∧ e ≤ v.val := by
  have tipOdd : ∀ w : Fin (e + 2), e ≤ w.val → ¬ Even ((joined e false).degree w) := by
    intro w hw; rw [degree_tip e w hw, Nat.not_even_iff_odd]; exact he
  have rimEven : ∀ w : Fin (e + 2), w.val < e → Even ((joined e false).degree w) := by
    intro w hw; rw [degree_rim e w hw]; exact he.add_one
  have t1 := tipOdd ⟨e, by omega⟩ le_rfl
  rw [hp.even_degree_iff] at t1
  have huv : u ≠ v := by intro h; exact t1 (fun h' => absurd h h')
  refine ⟨huv, ?_, ?_⟩
  · by_contra hu; push Not at hu
    have := rimEven u hu; rw [hp.even_degree_iff] at this; exact (this huv).1 rfl
  · by_contra hv; push Not at hv
    have := rimEven v hv; rw [hp.even_degree_iff] at this; exact (this huv).2 rfl

/-- For `e` odd, every Euler walk after the move is closed. -/
theorem euler_closed_after_move (e : ℕ) (he : Odd e) {u v : Fin (e + 2)}
    (p : (joined e true).Walk u v) (hp : p.IsEulerian) : u = v := by
  by_contra huv
  have := (hp.even_degree_iff (w := u)).1 (by rw [degree_after_move]; exact he.add_one)
  exact (this huv).1 rfl

/-- For `e` even and positive, no Euler walk after the move exists. -/
theorem no_euler_after_move_even (e : ℕ) (he : Even e) (he0 : 0 < e) {u v : Fin (e + 2)}
    (p : (joined e true).Walk u v) : ¬ p.IsEulerian := by
  intro hp
  have odd_all : ∀ w : Fin (e + 2), ¬ Even ((joined e true).degree w) := by
    intro w; rw [degree_after_move, Nat.not_even_iff_odd]; exact he.add_one
  have hu := odd_all u; rw [hp.even_degree_iff] at hu
  have huv : u ≠ v := by intro h; exact hu (fun h' => absurd h h')
  push Not at hu
  -- a third corner is odd too, and must be an end: impossible
  obtain ⟨w, hwu, hwv⟩ : ∃ w : Fin (e + 2), w ≠ u ∧ w ≠ v := by
    by_contra hc; push Not at hc
    have : (univ : Finset (Fin (e + 2))) ⊆ {u, v} := by
      intro x _; by_cases h : x = u
      · simp [h]
      · simp [hc x h]
    have h1 := card_le_card this
    rw [card_univ, Fintype.card_fin] at h1
    have h2 := card_insert_le u ({v} : Finset (Fin (e + 2)))
    rw [card_singleton] at h2
    omega
  have := odd_all w; rw [hp.even_degree_iff] at this; push Not at this
  exact hwv (this.2 hwu)

/-- Two tetrahedra (`e = 3`): an Euler walk from tip `3` to tip `4`. -/
def tipWalk : (joined 3 false).Walk 3 4 :=
  SimpleGraph.Walk.cons (u := 3) (v := 0) (by decide) (SimpleGraph.Walk.cons (u := 0) (v := 1) (by decide) (SimpleGraph.Walk.cons (u := 1) (v := 3) (by decide) (SimpleGraph.Walk.cons (u := 3) (v := 2) (by decide) (SimpleGraph.Walk.cons (u := 2) (v := 0) (by decide) (SimpleGraph.Walk.cons (u := 0) (v := 4) (by decide) (SimpleGraph.Walk.cons (u := 4) (v := 1) (by decide) (SimpleGraph.Walk.cons (u := 1) (v := 2) (by decide) (SimpleGraph.Walk.cons (u := 2) (v := 4) (by decide) (SimpleGraph.Walk.nil)))))))))

theorem tipWalk_eulerian : tipWalk.IsEulerian := by
  refine SimpleGraph.Walk.IsTrail.isEulerian_of_forall_mem ?_ ?_
  · rw [SimpleGraph.Walk.isTrail_def]; decide
  · intro x hx
    induction x using Sym2.ind with
    | _ a b =>
      rw [SimpleGraph.mem_edgeSet] at hx
      revert hx; revert a b; decide

/-- After the 2-3 move: a closed Euler walk on the complete graph on five corners. -/
def closedWalk : (joined 3 true).Walk 0 0 :=
  SimpleGraph.Walk.cons (u := 0) (v := 1) (by decide) (SimpleGraph.Walk.cons (u := 1) (v := 2) (by decide) (SimpleGraph.Walk.cons (u := 2) (v := 3) (by decide) (SimpleGraph.Walk.cons (u := 3) (v := 4) (by decide) (SimpleGraph.Walk.cons (u := 4) (v := 0) (by decide) (SimpleGraph.Walk.cons (u := 0) (v := 2) (by decide) (SimpleGraph.Walk.cons (u := 2) (v := 4) (by decide) (SimpleGraph.Walk.cons (u := 4) (v := 1) (by decide) (SimpleGraph.Walk.cons (u := 1) (v := 3) (by decide) (SimpleGraph.Walk.cons (u := 3) (v := 0) (by decide) (SimpleGraph.Walk.nil))))))))))

theorem closedWalk_eulerian : closedWalk.IsEulerian := by
  refine SimpleGraph.Walk.IsTrail.isEulerian_of_forall_mem ?_ ?_
  · rw [SimpleGraph.Walk.isTrail_def]; decide
  · intro x hx
    induction x using Sym2.ind with
    | _ a b =>
      rw [SimpleGraph.mem_edgeSet] at hx
      revert hx; revert a b; decide

end Walks

end QOU.BraidsAndKnots.FoldStokesCount
