import MathlibExt.VoltageCells
import QOU.BringsSurface.S5EuclideanList

/-!
# `QOU.BringsSurface.S5HypermapGenus` — a connected `S₅`-hypermap cover of genus 1 is not planar

Thread "Close the Bring surface gaps", bean `qou-gu23`, stage 3 of the hypermap port.

A hypermap with voltages in `S₅` (`Sys S₅ E`) is a combinatorial `S₅`-surface: the lifted
hypermap on `S₅ × E` carries a free `S₅`-action with quotient the base hypermap. Write `g` for the
genus of the lift and `h` for the genus of the base, both connected.

* `egv_of_planar_genus_one`: if `g = 1` and `h = 0`, the product-one list of
  `genus0_product_one` is a Euclidean generating vector of `S₅`. This is the hypothesis `hMono`
  of `S5EuclideanSignatures.s5_least_genus_four_of_monodromy`, now proved for hypermaps.
* `s5_voltage_least_genus_four`: so `4 ≤ g`, keeping one hypothesis, `hTorus` (an unbranched
  genus-1 `S₅`-cover of a torus does not exist).

What this does not cover: the passage from a compact Riemann surface with an `S₅`-action to a
hypermap with voltages (a triangulation, M3) stays outside Lean.

No `sorry`, no axiom, no `native_decide` (the order bound on `S₅` is a kernel `decide`).
-/

set_option autoImplicit false

namespace QOU.BringsSurface.S5HypermapGenus

open Equiv QOU.RiemannSurface.VoltageMonodromy QOU.RiemannSurface.VoltageLift
open QOU.MathlibExt.HypermapEuler (numCycles numComp)
open QOU.BringsSurface.S5EuclideanSignatures QOU.BringsSurface.S5EuclideanList
open QOU.BringsSurface.IrreducibleH1ForcesGenusFour

local notation "S5" => Perm (Fin 5)

set_option maxRecDepth 100000 in
/-- Every element of `S₅` has order dividing 4, 5 or 6. -/
theorem s5_pow : ∀ x : S5, x ^ 4 = 1 ∨ x ^ 5 = 1 ∨ x ^ 6 = 1 := by decide

theorem orderOf_le_six (x : S5) : orderOf x ≤ 6 := by
  rcases s5_pow x with h | h | h
  · exact (orderOf_le_of_pow_eq_one (by norm_num) h).trans (by norm_num)
  · exact (orderOf_le_of_pow_eq_one (by norm_num) h).trans (by norm_num)
  · exact orderOf_le_of_pow_eq_one (by norm_num) h

theorem card_s5 : Fintype.card S5 = 120 := by rw [Fintype.card_perm, Fintype.card_fin]; rfl

theorem s5Branch_of (x : S5) : S5Branch (120 - 120 / orderOf x) := by
  have h1 := orderOf_pos x
  have h2 := orderOf_le_six x
  generalize orderOf x = m at h1 h2
  unfold S5Branch
  interval_cases m <;> simp

/-! ## Order bookkeeping -/

theorem sum_counts (O : List ℕ) (hO : ∀ m ∈ O, 2 ≤ m ∧ m ≤ 6) :
    (O.map (fun m => 120 - 120 / m)).sum = 60 * O.count 2 + 80 * O.count 3 + 90 * O.count 4 +
      96 * O.count 5 + 100 * O.count 6 := by
  induction O with
  | nil => simp
  | cons m O ih =>
    have h := ih (fun x hx => hO x (List.mem_cons_of_mem _ hx))
    obtain ⟨hm1, hm2⟩ := hO m (by simp)
    interval_cases m <;> simp [h] <;> omega

theorem perm_of_counts (O P : List ℕ) (hO : ∀ m ∈ O, 2 ≤ m ∧ m ≤ 6)
    (hP : ∀ m ∈ P, 2 ≤ m ∧ m ≤ 6) (h2 : O.count 2 = P.count 2) (h3 : O.count 3 = P.count 3)
    (h4 : O.count 4 = P.count 4) (h5 : O.count 5 = P.count 5) (h6 : O.count 6 = P.count 6) :
    O.Perm P := by
  rw [List.perm_iff_count]
  intro x
  by_cases hx : 2 ≤ x ∧ x ≤ 6
  · obtain ⟨hx1, hx2⟩ := hx
    interval_cases x <;> assumption
  · rw [List.count_eq_zero_of_not_mem (fun h => hx (hO x h)),
      List.count_eq_zero_of_not_mem (fun h => hx (hP x h))]

/-- The four Euclidean order patterns are the solutions of `Σ (120 − 120/m) = 240`. -/
theorem orders_euclidean (O : List ℕ) (hO : ∀ m ∈ O, 2 ≤ m ∧ m ≤ 6)
    (hs : (O.map (fun m => 120 - 120 / m)).sum = 240) :
    O.Perm [2, 2, 2, 2] ∨ O.Perm [3, 3, 3] ∨ O.Perm [2, 4, 4] ∨ O.Perm [2, 3, 6] := by
  rw [sum_counts O hO] at hs
  have hb : ∀ m ∈ ([2, 2, 2, 2] : List ℕ), 2 ≤ m ∧ m ≤ 6 := by decide
  have hb' : ∀ m ∈ ([3, 3, 3] : List ℕ), 2 ≤ m ∧ m ≤ 6 := by decide
  have hb'' : ∀ m ∈ ([2, 4, 4] : List ℕ), 2 ≤ m ∧ m ≤ 6 := by decide
  have hb''' : ∀ m ∈ ([2, 3, 6] : List ℕ), 2 ≤ m ∧ m ≤ 6 := by decide
  have key : (O.count 2 = 4 ∧ O.count 3 = 0 ∧ O.count 4 = 0 ∧ O.count 5 = 0 ∧ O.count 6 = 0) ∨
      (O.count 2 = 0 ∧ O.count 3 = 3 ∧ O.count 4 = 0 ∧ O.count 5 = 0 ∧ O.count 6 = 0) ∨
      (O.count 2 = 1 ∧ O.count 3 = 0 ∧ O.count 4 = 2 ∧ O.count 5 = 0 ∧ O.count 6 = 0) ∨
      (O.count 2 = 1 ∧ O.count 3 = 1 ∧ O.count 4 = 0 ∧ O.count 5 = 0 ∧ O.count 6 = 1) := by
    have hb3 : O.count 3 ≤ 3 := by omega
    have hc : O.count 4 ≤ 2 := by omega
    have hd : O.count 5 ≤ 2 := by omega
    have he : O.count 6 ≤ 2 := by omega
    generalize O.count 2 = a at *
    generalize O.count 3 = b at *
    generalize O.count 4 = c at *
    generalize O.count 5 = d at *
    generalize O.count 6 = e at *
    interval_cases e <;> interval_cases d <;> interval_cases c <;> interval_cases b <;> omega
  rcases key with ⟨h2, h3, h4, h5, h6⟩ | ⟨h2, h3, h4, h5, h6⟩ | ⟨h2, h3, h4, h5, h6⟩ |
    ⟨h2, h3, h4, h5, h6⟩
  · exact Or.inl (perm_of_counts O _ hO hb (by rw [h2]; decide) (by rw [h3]; decide)
      (by rw [h4]; decide) (by rw [h5]; decide) (by rw [h6]; decide))
  · exact Or.inr (Or.inl (perm_of_counts O _ hO hb' (by rw [h2]; decide) (by rw [h3]; decide)
      (by rw [h4]; decide) (by rw [h5]; decide) (by rw [h6]; decide)))
  · exact Or.inr (Or.inr (Or.inl (perm_of_counts O _ hO hb'' (by rw [h2]; decide)
      (by rw [h3]; decide) (by rw [h4]; decide) (by rw [h5]; decide) (by rw [h6]; decide))))
  · exact Or.inr (Or.inr (Or.inr (perm_of_counts O _ hO hb''' (by rw [h2]; decide)
      (by rw [h3]; decide) (by rw [h4]; decide) (by rw [h5]; decide) (by rw [h6]; decide))))

theorem sum_filter_ne_one (V : List S5) :
    (V.map (fun x => 120 - 120 / orderOf x)).sum =
      (((V.filter (· ≠ 1)).map orderOf).map (fun m => 120 - 120 / m)).sum := by
  induction V with
  | nil => rfl
  | cons x V ih =>
    by_cases hx : x = 1
    · subst hx
      rw [List.filter_cons_of_neg (by simp), List.map_cons, List.sum_cons, orderOf_one, ih]
      simp
    · rw [List.filter_cons_of_pos (by simpa using hx)]
      simp only [List.map_cons, List.sum_cons, ih]

/-! ## The planar genus-one case -/

variable {E : Type*} [Fintype E] [DecidableEq E]

omit [Fintype E] [DecidableEq E] in
theorem comp_all (s : Sys S5 E) (hconn : numComp s.σ s.τ = 1) (e₀ e : E) : s.comp e₀ e := by
  rw [numComp, Nat.card_eq_one_iff_unique] at hconn
  exact Quotient.exact (hconn.1.elim (Quotient.mk _ _) (Quotient.mk _ _))

/-- **`hMono` for hypermaps.** A connected `S₅`-cover of genus 1 of a connected planar hypermap
gives a Euclidean generating vector. -/
theorem egv_of_planar_genus_one (s : Sys S5 E) (e₀ : E)
    (hconn : numComp s.σ s.τ = 1) (hliftc : numComp (s.lift .P) (s.lift .T) = 1)
    (hh : numCycles s.σ + numCycles s.τ + numCycles (s.σ * s.τ) = Nat.card E + 2)
    (hg : numCycles (s.lift .P) + numCycles (s.lift .T) + numCycles (s.lift .P * s.lift .T) =
      Nat.card (Lift S5 E)) :
    EuclideanGeneratingVector := by
  have hG0 : s.G0 := by unfold Sys.G0; rw [hconn]; omega
  have hrh := s.rh 1 0 (by omega) (by omega)
  rw [card_s5] at hrh
  have hsum : s.branches.sum = 240 := by omega
  obtain ⟨L, -, hcov, hprod, hhol⟩ := s.genus0_product_one hG0 e₀
  have hLs := s.sum_list_eq_branches e₀ (comp_all s hconn e₀) L hcov
  rw [card_s5, hsum] at hLs
  have hV : ((L.map s.val).map (fun x => 120 - 120 / orderOf x)).sum = 240 := by
    rw [List.map_map]; exact hLs
  have htop : Subgroup.closure {g | g ∈ L.map s.val} = ⊤ := by
    rw [← s.hol_eq_top e₀ hliftc, hhol]
    congr 1; ext g; simp
  rw [sum_filter_ne_one] at hV
  refine egv_of_list (L.map s.val) hprod htop (orders_euclidean _ ?_ hV)
  intro m hm
  simp only [List.mem_map, List.mem_filter] at hm
  obtain ⟨x, ⟨_, hx⟩, rfl⟩ := hm
  have hx1 : x ≠ 1 := by simpa using hx
  have hpos := orderOf_pos x
  have hne : orderOf x ≠ 1 := fun h => hx1 (orderOf_eq_one_iff.1 h)
  exact ⟨by omega, orderOf_le_six x⟩

/-- **Least genus of a combinatorial `S₅`-surface.** For a hypermap with voltages in `S₅`,
connected base of genus `h` and connected lift of genus `g`, `4 ≤ g`, provided there is no
unbranched genus-1 `S₅`-cover of a torus (`hTorus`). -/
theorem s5_voltage_least_genus_four (s : Sys S5 E) (e₀ : E) (g h : ℕ)
    (hconn : numComp s.σ s.τ = 1) (hliftc : numComp (s.lift .P) (s.lift .T) = 1)
    (hg : numCycles (s.lift .P) + numCycles (s.lift .T) + numCycles (s.lift .P * s.lift .T) +
      2 * g = Nat.card (Lift S5 E) + 2)
    (hh : numCycles s.σ + numCycles s.τ + numCycles (s.σ * s.τ) + 2 * h = Nat.card E + 2)
    (hTorus : g = 1 → h = 1 → False) : 4 ≤ g := by
  have hrh := s.rh g h hg hh
  rw [card_s5] at hrh
  refine s5_least_genus_four_of_monodromy g h s.branches ?_ hrh ?_ hTorus
  · intro t ht
    simp only [Sys.branches, List.mem_append, Sys.branch, List.mem_map] at ht
    rcases ht with ((⟨q, -, rfl⟩ | ⟨q, -, rfl⟩) | ⟨q, -, rfl⟩) <;> rw [card_s5] <;>
      exact s5Branch_of _
  · rintro rfl rfl
    exact egv_of_planar_genus_one s e₀ hconn hliftc (by omega) (by omega)

end QOU.BringsSurface.S5HypermapGenus
