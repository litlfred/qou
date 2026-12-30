import Mathlib.Tactic.LinearCombination
import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import QOU.MassTheory.Backing.H3MarkovWenzlWeights

/-!
# Ranks of the torus-knot evaluation matrix

A torus knot `T(r,s)` with `r < s` has genus `(r-1)(s-1)/2`, and it is the closure of the `s`-th power of the Coxeter braid on `r`
strands. `torus_evaluation_every_item` computes the rank of the matrix of the irreducible characters of `H₂` and `H₃` at the knots
with `r ≤ 3`, for every genus, and it decides at which genus the knots span all irreducibles of the algebras that occur.
-/

namespace QOU.BraidKnot.TorusEvaluation

open QOU.MassTheory.Backing.H3MarkovWenzlWeights

/-- The strand lengths `s > r` of the torus knots `T(r,s)` of genus at most `g`. -/
def S (r g : ℕ) : Finset ℕ := (Finset.range (2 * g + 2)).filter fun s => r < s ∧ Nat.Coprime r s ∧ (r - 1) * (s - 1) ≤ 2 * g

theorem mem_S {r g s : ℕ} (hr : 2 ≤ r) : s ∈ S r g ↔ r < s ∧ Nat.Coprime r s ∧ (r - 1) * (s - 1) ≤ 2 * g := by
  rw [S, Finset.mem_filter, Finset.mem_range, and_iff_right_iff_imp]
  rintro ⟨h, -, h2⟩
  have : 1 * (s - 1) ≤ (r - 1) * (s - 1) := Nat.mul_le_mul_right _ (by omega)
  omega

section ring
variable {K : Type*} [CommRing K]

/-- The two characters of `H₂` at `σ^s`. -/
def a (q qi : K) (s : ℕ) : Fin 2 → K := ![q ^ s, (-qi) ^ s]

/-- The three characters of `H₃` at `(σ₀ σ₁)^s`. -/
def b (q qi u : K) (s : ℕ) : Fin 3 → K := ![(q * q) ^ s, ((S0 q qi * S1 q qi u) ^ s).trace, (-qi * -qi) ^ s]

/-- The Coxeter element has order three in the two-dimensional block. -/
theorem coxeter {q qi u : K} (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    S0 q qi * S1 q qi u * (S0 q qi * S1 q qi u) = -(S0 q qi * S1 q qi u) - 1 ∧ (S0 q qi * S1 q qi u).trace = -1 := by
  have t : (S0 q qi * S1 q qi u).trace = -1 := by
    rw [(S0 q qi * S1 q qi u).trace_fin_two]
    simp [S0, S1]
    linear_combination (-qi * u - q * u) * hq - hu
  refine ⟨?_, t⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [S0, S1] <;> grind

/-- On the two-dimensional block the character is `-1` at every power prime to `3`. -/
theorem trace_pow {q qi u : K} (hq : q * qi = 1) (hu : (q + qi) * u = 1) {s : ℕ} (hs : Nat.Coprime 3 s) :
    ((S0 q qi * S1 q qi u) ^ s).trace = -1 := by
  obtain ⟨h, t⟩ := coxeter hq hu
  set c := S0 q qi * S1 q qi u
  have h3 : c ^ 3 = 1 := by
    rw [pow_succ, sq, h, sub_mul, neg_mul, h, one_mul]; abel
  have h2 : (c ^ 2).trace = -1 := by
    rw [sq, h]; simp [t]; norm_num
  have hm : s % 3 = 1 ∨ s % 3 = 2 := by
    have : ¬ 3 ∣ s := fun h => by have := Nat.Coprime.eq_one_of_dvd hs h; omega
    omega
  rw [← Nat.div_add_mod s 3, pow_add, pow_mul, h3, one_pow, one_mul]
  rcases hm with e | e <;> rw [e]
  · rw [pow_one, t]
  · exact h2
end ring


/-- A finite family spans at most as many dimensions as it has members, over every nontrivial commutative ring. -/
theorem image_le {K : Type*} [CommRing K] [Nontrivial K] {M : Type*} [AddCommGroup M] [Module K M] (z : ℕ → M) (s : Finset ℕ) :
    Module.finrank K (Submodule.span K (z '' s)) ≤ s.card := by
  have h := finrank_range_le_card (R := K) (fun i : s => z i)
  rwa [Fintype.card_coe, Set.finrank, show (Set.range fun i : s => z i) = z '' s by ext v; simp] at h

section field
variable {K : Type*} [CommRing K]

/-- A product of submodules has the sum of the ranks. -/
theorem finrank_prod' (hK : IsField K) {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N] [Module.Finite K M]
    [Module.Finite K N] (p : Submodule K M) (r : Submodule K N) :
    Module.finrank K (p.prod r) = Module.finrank K p + Module.finrank K r := by
  letI := hK.toField
  let e : p.prod r ≃ₗ[K] p × r :=
    { toFun := fun x => (⟨x.1.1, x.2.1⟩, ⟨x.1.2, x.2.2⟩)
      invFun := fun x => ⟨(x.1.1, x.2.1), x.1.2, x.2.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [e.finrank_eq, Module.finrank_prod]

/-- The rows of the evaluation matrix at genus `g`, for the knots with at most three strands. -/
def rows (x : ℕ → Fin 2 → K) (y : ℕ → Fin 3 → K) (g : ℕ) : Set ((Fin 2 → K) × (Fin 3 → K)) :=
  {v | (∃ s ∈ S 2 g, v = (x s, 0)) ∨ ∃ s ∈ S 3 g, v = (0, y s)}

theorem rank_split (hK : IsField K) (x : ℕ → Fin 2 → K) (y : ℕ → Fin 3 → K) (g : ℕ) :
    Module.finrank K (Submodule.span K (rows x y g)) =
      Module.finrank K (Submodule.span K (x '' S 2 g)) + Module.finrank K (Submodule.span K (y '' S 3 g)) := by
  haveI := hK.nontrivial
  rw [← finrank_prod' hK, ← LinearMap.span_inl_union_inr]
  have e : rows x y g = LinearMap.inl K (Fin 2 → K) (Fin 3 → K) '' (x '' S 2 g) ∪
      LinearMap.inr K (Fin 2 → K) (Fin 3 → K) '' (y '' S 3 g) := ?_
  · rw [e]
  ext v
  constructor
  · rintro (⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩)
    · exact Or.inl ⟨x s, ⟨s, hs, rfl⟩, rfl⟩
    · exact Or.inr ⟨y s, ⟨s, hs, rfl⟩, rfl⟩
  · rintro (⟨-, ⟨s, hs, rfl⟩, rfl⟩ | ⟨-, ⟨s, hs, rfl⟩, rfl⟩)
    · exact Or.inl ⟨s, hs, rfl⟩
    · exact Or.inr ⟨s, hs, rfl⟩

/-- The support bound, for arbitrary entries. -/
theorem rank_le (hK : IsField K) (x : ℕ → Fin 2 → K) (y : ℕ → Fin 3 → K) (g : ℕ) :
    Module.finrank K (Submodule.span K (rows x y g)) ≤ min (S 2 g).card 2 + min (S 3 g).card 3 := by
  letI := hK.toField
  have k : ∀ {n : ℕ} (z : ℕ → Fin n → K) (s : Finset ℕ), Module.finrank K (Submodule.span K (z '' s)) ≤ min s.card n :=
      fun {n} z s => by
    refine le_min ?_ ?_
    · exact image_le z s
    · exact (Submodule.finrank_le _).trans_eq (Module.finrank_fin_fun K)
  rw [rank_split hK]
  exact Nat.add_le_add (k x _) (k y _)

/-- Two rows with nonzero determinant span the plane. -/
theorem span_two (hK : IsField K) {s : Set (Fin 2 → K)} {v w : Fin 2 → K} (hv : v ∈ s) (hw : w ∈ s)
    (h : v 0 * w 1 - v 1 * w 0 ≠ 0) : Submodule.span K s = ⊤ := by
  obtain ⟨d, hd⟩ := hK.mul_inv_cancel h
  rw [eq_top_iff]
  rintro x -
  have e : x = (d * (x 0 * w 1 - x 1 * w 0)) • v + (d * (v 0 * x 1 - v 1 * x 0)) • w := by
    funext i
    fin_cases i
    · simp; linear_combination -x 0 * hd
    · simp; linear_combination -x 1 * hd
  rw [e]
  exact add_mem (Submodule.smul_mem _ _ (Submodule.subset_span hv)) (Submodule.smul_mem _ _ (Submodule.subset_span hw))

/-- Three rows with nonzero determinant span the space. -/
theorem span_three (hK : IsField K) {s : Set (Fin 3 → K)} {v w x : Fin 3 → K} (hv : v ∈ s) (hw : w ∈ s) (hx : x ∈ s)
    (h : v 0 * (w 1 * x 2 - w 2 * x 1) - v 1 * (w 0 * x 2 - w 2 * x 0) + v 2 * (w 0 * x 1 - w 1 * x 0) ≠ 0) :
    Submodule.span K s = ⊤ := by
  obtain ⟨d, hd⟩ := hK.mul_inv_cancel h
  rw [eq_top_iff]
  rintro y -
  have e : y = (d * (y 0 * (w 1 * x 2 - w 2 * x 1) - y 1 * (w 0 * x 2 - w 2 * x 0) + y 2 * (w 0 * x 1 - w 1 * x 0))) • v +
      (d * (v 0 * (y 1 * x 2 - y 2 * x 1) - v 1 * (y 0 * x 2 - y 2 * x 0) + v 2 * (y 0 * x 1 - y 1 * x 0))) • w +
      (d * (v 0 * (w 1 * y 2 - w 2 * y 1) - v 1 * (w 0 * y 2 - w 2 * y 0) + v 2 * (w 0 * y 1 - w 1 * y 0))) • x := by
    funext i
    fin_cases i
    · simp; linear_combination -y 0 * hd
    · simp; linear_combination -y 1 * hd
    · simp; linear_combination -y 2 * hd
  rw [e]
  exact add_mem (add_mem (Submodule.smul_mem _ _ (Submodule.subset_span hv)) (Submodule.smul_mem _ _ (Submodule.subset_span hw)))
    (Submodule.smul_mem _ _ (Submodule.subset_span hx))

/-- The rank of the `H₂` block. -/
theorem rank_two (hK : IsField K) {q qi : K} (hq : q * qi = 1) (h4 : q ^ 4 ≠ 1) {g : ℕ} (hg : 1 ≤ g) :
    Module.finrank K (Submodule.span K (a q qi '' S 2 g)) = min g 2 := by
  letI := hK.toField
  obtain rfl | hg2 := hg.eq_or_lt
  · rw [show S 2 1 = {3} by decide, Finset.coe_singleton, Set.image_singleton, finrank_span_singleton]; · rfl
    intro h
    have h0 := congrFun h 0
    simp [a] at h0
    rw [h0, zero_mul] at hq
    exact zero_ne_one hq
  · rw [span_two hK (v := a q qi 3) (w := a q qi 5)
      (Set.mem_image_of_mem _ (Finset.mem_coe.2 ((mem_S le_rfl).2 ⟨by omega, by decide, by omega⟩)))
      (Set.mem_image_of_mem _ (Finset.mem_coe.2 ((mem_S le_rfl).2 ⟨by omega, by decide, by omega⟩))) ?_,
      finrank_top, Module.finrank_fin_fun, min_eq_right hg2]
    intro h
    change q ^ 3 * (-qi) ^ 5 - (-qi) ^ 3 * q ^ 5 = 0 at h
    refine h4 ?_
    have e : q ^ 2 * (q ^ 3 * (-qi) ^ 5 - (-qi) ^ 3 * q ^ 5) = q ^ 4 - 1 := by
      have k3 : (q * qi) ^ 3 = 1 := by rw [hq, one_pow]
      have k5 : (q * qi) ^ 5 = 1 := by rw [hq, one_pow]
      linear_combination q ^ 4 * k3 - k5
    rw [h, mul_zero] at e
    exact (sub_eq_zero.1 e.symm)

/-- The three characters at a power prime to `3`. -/
theorem b_eq {q qi u : K} (hq : q * qi = 1) (hu : (q + qi) * u = 1) {s : ℕ} (hs : Nat.Coprime 3 s) :
    b q qi u s = ![(q ^ 2) ^ s, -1, (qi ^ 2) ^ s] := by
  unfold b; rw [trace_pow hq hu hs, neg_mul_neg, ← sq, ← sq]

/-- The rank of the `H₃` block. -/
theorem rank_three (hK : IsField K) {q qi u : K} (hq : q * qi = 1) (hu : (q + qi) * u = 1) (h4 : q ^ 4 ≠ 1) (h6 : q ^ 6 ≠ 1) (g : ℕ) :
    Module.finrank K (Submodule.span K (b q qi u '' S 3 g)) = if g ≤ 2 then 0 else if g = 3 then 1 else if g ≤ 5 then 2 else 3 := by
  letI := hK.toField
  have m : ∀ s, s ∈ S 3 g ↔ 3 < s ∧ Nat.Coprime 3 s ∧ (3 - 1) * (s - 1) ≤ 2 * g := fun s => mem_S (by omega)
  have tri : ∀ s : Set (Fin 3 → K), b q qi u 4 ∈ s → b q qi u 5 ∈ s → b q qi u 7 ∈ s → Submodule.span K s = ⊤ :=
      fun s s4 s5 s7 => by
    refine span_three hK s4 s5 s7 ?_
    rw [b_eq hq hu (by decide), b_eq hq hu (by decide), b_eq hq hu (by decide)]
    have hX : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
    intro h
    change (q ^ 2) ^ 4 * (-1 * (qi ^ 2) ^ 7 - (qi ^ 2) ^ 5 * -1) - -1 * ((q ^ 2) ^ 5 * (qi ^ 2) ^ 7 - (qi ^ 2) ^ 5 * (q ^ 2) ^ 7) +
      (qi ^ 2) ^ 4 * ((q ^ 2) ^ 5 * -1 - -1 * (q ^ 2) ^ 7) = 0 at h
    generalize hX' : q ^ 2 = x at *
    generalize qi ^ 2 = y at *
    have e : ((x - 1) ^ 3 * (x + 1) * (x ^ 2 + x + 1)) = 0 := by
      linear_combination x ^ 3 * h - (-x ^ 9*y ^ 4 + x ^ 9*y ^ 3 - x ^ 8*y ^ 3 + x ^ 8*y ^ 2 + x ^ 7*y ^ 6 - x ^ 7*y ^ 3 - x ^
        7*y ^ 2 + x ^ 7*y - x ^ 6*y ^ 6 + x ^ 6*y ^ 5 + x ^ 6*y ^ 4 - x ^ 6*y ^ 2 - x ^ 6*y + x ^ 6 - x ^ 5*y ^ 5 + x ^
        5*y ^ 4 + x ^ 5*y ^ 3 - x ^ 5*y - x ^ 5 - x ^ 4*y ^ 4 + x ^ 4*y ^ 3 + x ^ 4*y ^ 2 - x ^ 4 - x ^ 3*y ^ 3 + x ^
        3*y ^ 2 + x ^ 3*y - x ^ 2*y ^ 2 + x ^ 2*y + x ^ 2 - x*y + x - 1) * hX
    have x1 : x - 1 ≠ 0 := fun h => h4 (by rw [show q ^ 4 = (q ^ 2) ^ 2 by ring, hX', sub_eq_zero.1 h, one_pow])
    have x2 : x + 1 ≠ 0 := fun h => h4 (by rw [show q ^ 4 = (q ^ 2) ^ 2 by ring, hX', eq_neg_of_add_eq_zero_left h]; ring)
    have x3 : x ^ 2 + x + 1 ≠ 0 := fun h => h6 (by
      rw [show q ^ 6 = (q ^ 2) ^ 3 by ring, hX']; linear_combination (x - 1) * h)
    simp only [mul_eq_zero, pow_eq_zero_iff three_ne_zero, x1, x2, x3, or_self] at e
  have card : Module.finrank K (Submodule.span K (b q qi u '' S 3 g)) ≤ (S 3 g).card := image_le _ _
  split_ifs with g2 g3 g5
  · have : S 3 g = ∅ := Finset.eq_empty_of_forall_notMem fun s hs => by have := (m s).1 hs; omega
    rw [this]; simp
  · subst g3
    rw [show S 3 3 = {4} by decide, Finset.coe_singleton, Set.image_singleton, finrank_span_singleton]
    rw [b_eq hq hu (by decide)]
    intro h
    exact neg_ne_zero.2 one_ne_zero (congrFun h 1)
  · have hS : S 3 g = {4, 5} := by
      rcases (by omega : g = 4 ∨ g = 5) with rfl | rfl <;> decide
    refine le_antisymm (card.trans (by rw [hS]; decide)) ?_
    have top : Submodule.span K (b q qi u '' S 3 g) ⊔ Submodule.span K {b q qi u 7} = ⊤ := by
      rw [← Submodule.span_union]
      refine tri _ (Or.inl ?_) (Or.inl ?_) (Or.inr rfl) <;> rw [hS]
      · exact ⟨4, by simp, rfl⟩
      · exact ⟨5, by simp, rfl⟩
    have h := Submodule.finrank_add_le_finrank_add_finrank (Submodule.span K (b q qi u '' S 3 g)) (Submodule.span K {b q qi u 7})
    rw [top, finrank_top, Module.finrank_fin_fun] at h
    have h1 : Module.finrank K (Submodule.span K {b q qi u 7}) ≤ 1 := by
      have := finrank_span_le_card (R := K) ({b q qi u 7} : Set (Fin 3 → K)); simpa using this
    omega
  · rw [tri _ (Set.mem_image_of_mem _ (Finset.mem_coe.2 ((m 4).2 ⟨by omega, by decide, by omega⟩)))
      (Set.mem_image_of_mem _ (Finset.mem_coe.2 ((m 5).2 ⟨by omega, by decide, by omega⟩)))
      (Set.mem_image_of_mem _ (Finset.mem_coe.2 ((m 7).2 ⟨by omega, by decide, by omega⟩))), finrank_top, Module.finrank_fin_fun]
end field

/-! ### The self-consistent criterion -/

/-- The strand numbers of the torus knots of genus at most `g`. -/
def strands (g : ℕ) : Finset ℕ := (Finset.range (2 * g + 2)).filter fun r => 2 ≤ r ∧ r * (r - 1) ≤ 2 * g

theorem mem_strands {g r : ℕ} (hr : 2 ≤ r) : r ∈ strands g ↔ r * (r - 1) ≤ 2 * g := by
  rw [strands, Finset.mem_filter, Finset.mem_range]
  refine ⟨fun h => h.2.2, fun h => ⟨?_, hr, h⟩⟩
  have : r * 1 ≤ r * (r - 1) := Nat.mul_le_mul_left _ (by omega)
  omega

/-- A strand number occurs exactly when some torus knot of the allowed genus has it. -/
theorem strands_iff {g r : ℕ} (hr : 2 ≤ r) : r ∈ strands g ↔ (S r g).Nonempty := by
  rw [mem_strands hr]
  constructor
  · intro h
    refine ⟨r + 1, (mem_S hr).2 ⟨by omega, by simp, ?_⟩⟩
    rwa [Nat.add_sub_cancel, mul_comm]
  · rintro ⟨s, hs⟩
    obtain ⟨h1, -, h2⟩ := (mem_S hr).1 hs
    exact (mul_comm r (r - 1) ▸ Nat.mul_le_mul_left (r - 1) (by omega : r ≤ s - 1)).trans h2

/-- The irreducibles of all Hecke algebras that occur at genus `g`: a strand number and a partition of it. -/
abbrev Col (g : ℕ) : Type := Σ r : strands g, Nat.Partition r

/-- The row of the knot `T(r,s)`: it vanishes outside the block of `r`. -/
def row {K : Type*} [CommRing K] {g : ℕ} (χ : ∀ r : ℕ, ℕ → Nat.Partition r → K) (r : strands g) (s : ℕ) : Col g → K :=
  fun c => if h : c.1 = r then χ r s (h ▸ c.2) else 0

/-- All rows at genus `g`. -/
def allRows {K : Type*} [CommRing K] (χ : ∀ r : ℕ, ℕ → Nat.Partition r → K) (g : ℕ) : Set (Col g → K) :=
  {v | ∃ r : strands g, ∃ s ∈ S r g, v = row χ r s}

/-- If the rows span everything, each block has at least as many knots as irreducibles. -/
theorem block_count {K : Type*} [CommRing K] [Nontrivial K] {g : ℕ} {χ : ∀ r : ℕ, ℕ → Nat.Partition r → K}
    (h : Submodule.span K (allRows χ g) = ⊤) (r : strands g) : Fintype.card (Nat.Partition r) ≤ (S r g).card := by
  let f : (Col g → K) →ₗ[K] (Nat.Partition r → K) := LinearMap.funLeft K K fun p => ⟨r, p⟩
  have hf : Function.Surjective f := LinearMap.funLeft_surjective_of_injective K K _
    (sigma_mk_injective (β := fun r : strands g => Nat.Partition r) (i := r))
  have e : Submodule.span K (χ r '' S r g) = ⊤ := by
    rw [eq_top_iff, ← LinearMap.range_eq_top.2 hf, LinearMap.range_eq_map, ← h, Submodule.map_span, Submodule.span_le]
    rintro - ⟨-, ⟨r', s, hs, rfl⟩, rfl⟩
    by_cases k : r = r'
    · subst k
      refine Submodule.subset_span ⟨s, hs, ?_⟩
      funext p
      simp [f, row, LinearMap.funLeft_apply]
    · have : f (row χ r' s) = 0 := by
        funext p
        simp [f, row, LinearMap.funLeft_apply, k]
      rw [this]; exact Submodule.zero_mem _
  have := image_le (K := K) (χ r) (S r g)
  rwa [e, finrank_top, Module.finrank_fintype_fun_eq_card] at this

/-- The partitions of a number are among the sub-multisets of any `M` that holds each `i` at least `n / i` times. -/
theorem card_partition_eq {n : ℕ} (M : Multiset ℕ) (hM : ∀ i, 1 ≤ i → i ≤ n → n / i ≤ M.count i) :
    Fintype.card (Nat.Partition n) = (M.powerset.toFinset.filter fun m => (∀ i ∈ m, 0 < i) ∧ m.sum = n).card := by
  let e : Nat.Partition n ≃ {m : Multiset ℕ // (∀ i ∈ m, 0 < i) ∧ m.sum = n} :=
    { toFun := fun p => ⟨p.parts, fun _ h => p.parts_pos h, p.parts_sum⟩
      invFun := fun m => ⟨m.1, fun h => m.2.1 _ h, m.2.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  letI := Fintype.ofEquiv _ e
  rw [Fintype.card_congr e]
  refine Fintype.card_of_subtype _ fun m => ?_
  rw [Finset.mem_filter, and_iff_right_iff_imp, Multiset.mem_toFinset, Multiset.mem_powerset, Multiset.le_iff_count]
  rintro ⟨h0, hs⟩ i
  by_cases hi : i ∈ m
  · have c : m.count i * i ≤ n := by
      obtain ⟨w, hw⟩ := Multiset.le_iff_exists_add.1 (Multiset.le_count_iff_replicate_le.1 (le_refl (m.count i)))
      have := congrArg Multiset.sum hw
      rw [Multiset.sum_add, Multiset.sum_replicate, smul_eq_mul, hs] at this
      omega
    have p := h0 i hi
    have one := Multiset.one_le_count_iff_mem.2 hi
    exact ((Nat.le_div_iff_mul_le p).2 c).trans (hM i p ((Nat.le_mul_of_pos_left i one).trans c))
  · rw [Multiset.count_eq_zero_of_notMem hi]; exact Nat.zero_le _

/-- The numbers of irreducibles of `H₂`, `H₃` and `H₄`. -/
theorem card_partitions : Fintype.card (Nat.Partition 2) = 2 ∧ Fintype.card (Nat.Partition 3) = 3 ∧ Fintype.card (Nat.Partition 4) = 5 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [card_partition_eq {1, 1, 2} (by intro i h1 h2; interval_cases i <;> decide)]; decide
  · rw [card_partition_eq {1, 1, 1, 2, 3} (by intro i h1 h2; interval_cases i <;> decide)]; decide
  · rw [card_partition_eq {1, 1, 1, 1, 2, 2, 3, 4} (by intro i h1 h2; interval_cases i <;> decide)]; decide +kernel

/-- From four on, a number has at least four partitions. -/
theorem four_le_partitions {n : ℕ} (hn : 4 ≤ n) : 4 ≤ Fintype.card (Nat.Partition n) := by
  let p1 : Nat.Partition n := ⟨{n}, by simp; omega, by simp⟩
  let p2 : Nat.Partition n := ⟨{n - 1, 1}, by simp; omega, by simp; omega⟩
  let p3 : Nat.Partition n := ⟨{n - 2, 2}, by simp; omega, by simp; omega⟩
  let p4 : Nat.Partition n := ⟨{n - 2, 1, 1}, by simp; omega, by simp; omega⟩
  have c : ∀ {p q : Nat.Partition n}, p = q → p.parts.card = q.parts.card ∧ (1 ∈ p.parts ↔ 1 ∈ q.parts) := by rintro p _ rfl; simp
  have h : Function.Injective ![p1, p2, p3, p4] := by
    intro i j hij
    have := c hij
    fin_cases i <;> fin_cases j <;> first | rfl | (exfalso; simp [p1, p2, p3, p4] at this; try omega)
  simpa using Fintype.card_le_of_injective _ h

/-- At every genus except two some block has more irreducibles than knots, whatever the characters are. -/
theorem not_span {K : Type*} [CommRing K] [Nontrivial K] {g : ℕ} (hg : 1 ≤ g) (h2 : g ≠ 2) (χ : ∀ r : ℕ, ℕ → Nat.Partition r → K) :
    Submodule.span K (allRows χ g) ≠ ⊤ := by
  intro h
  obtain rfl | hg3 : g = 1 ∨ 3 ≤ g := by omega
  · have := block_count h ⟨2, by decide⟩
    have k := card_partitions.1.ge.trans this
    revert k; decide
  have hne : (strands g).Nonempty := ⟨3, (mem_strands (by omega)).2 (by omega)⟩
  obtain ⟨R, hR, hmax⟩ := (strands g).exists_max_image id hne
  have R3 : 3 ≤ R := hmax 3 ((mem_strands (by omega)).2 (by omega))
  have up : 2 * g < (R + 1) * R := by
    by_contra k
    have := hmax (R + 1) ((mem_strands (by omega)).2 (by simpa using k))
    simp at this
  have hb := block_count h ⟨R, hR⟩
  simp only at hb
  obtain rfl | R4 := R3.eq_or_lt
  · have : S 3 g ⊆ {4, 5} := fun s hs => by
      obtain ⟨a1, a2, a3⟩ := (mem_S (by omega)).1 hs
      have : s ≠ 6 := by rintro rfl; revert a2; decide
      simp; omega
    have k := card_partitions.2.1.ge.trans (hb.trans (Finset.card_le_card this))
    revert k; decide
  · have : S R g ⊆ Finset.Icc (R + 1) (R + 3) := fun s hs => by
      obtain ⟨a1, -, a3⟩ := (mem_S (by omega)).1 hs
      rw [Finset.mem_Icc]
      refine ⟨a1, ?_⟩
      by_contra k
      obtain ⟨m, rfl⟩ : ∃ m, R = m + 4 := ⟨R - 4, by omega⟩
      have : (m + 4 - 1) * (m + 4 + 3) ≤ (m + 4 - 1) * (s - 1) := Nat.mul_le_mul_left _ (by omega)
      rw [show m + 4 - 1 = m + 3 by omega] at *
      nlinarith
    have k := (four_le_partitions R4).trans (hb.trans (Finset.card_le_card this))
    rw [Nat.card_Icc] at k; omega

/-- At genus two only the two-strand block occurs, and its two knots span it. -/
theorem span_two_genus {K : Type*} [CommRing K] (hK : IsField K) {q qi : K} (hq : q * qi = 1) (h4 : q ^ 4 ≠ 1)
    (χ : ∀ r : ℕ, ℕ → Nat.Partition r → K) (e : Fin 2 ≃ Nat.Partition 2) (he : ∀ s i, χ 2 s (e i) = a q qi s i) :
    Submodule.span K (allRows χ 2) = ⊤ := by
  haveI := hK.nontrivial
  have h2 : ∀ r : strands 2, r = ⟨2, by decide⟩ := by decide
  let f : (Fin 2 → K) →ₗ[K] (Col 2 → K) := LinearMap.funLeft K K fun c => e.symm (cast (by rw [h2 c.1]) c.2)
  have hf : Function.Surjective f := by
    refine LinearMap.funLeft_surjective_of_injective K K _ ?_
    rintro ⟨r, p⟩ ⟨r', p'⟩ h
    obtain rfl := h2 r
    obtain rfl := h2 r'
    exact congrArg _ (e.symm.injective h)
  have ha : Submodule.span K (a q qi '' S 2 2) = ⊤ := by
    letI := hK.toField
    refine Submodule.eq_top_of_finrank_eq ?_
    rw [rank_two hK hq h4 (by omega), Module.finrank_fin_fun, min_self]
  rw [eq_top_iff, ← LinearMap.range_eq_top.2 hf, LinearMap.range_eq_map, ← ha, Submodule.map_span, Submodule.span_le]
  rintro - ⟨-, ⟨s, hs, rfl⟩, rfl⟩
  refine Submodule.subset_span ⟨⟨2, by decide⟩, s, hs, ?_⟩
  funext ⟨r, p⟩
  obtain rfl := h2 r
  simp [f, row, LinearMap.funLeft_apply, ← he]

/-- **Every item of the page.** `K` is a field, `q` is a unit with `q + q⁻¹` invertible, `q⁴ ≠ 1` and `q⁶ ≠ 1`.

1. The generators of the three-strand algebra satisfy its relations in the two-dimensional block, which has no common eigenvector,
   and its character at the Coxeter braid to a power prime to `3` is `-1`.
2. For arbitrary entries the rank is the sum of the ranks of the two blocks, and it is at most
   `min(#{r = 2}, 2) + min(#{r = 3}, 3)`.
3. At genus four there are four knots with two strands and two with three, so the rank is at most four, whatever the entries are.
4. For the characters the rank at every genus `g ≥ 1` is `min(g, 2)` plus `0, 0, 1, 2, 2` for `g = 1, …, 5` and `3` from `g = 6`.
   So it is `1, 2, 3, 4, 4, 5, 5` for `g = 1, …, 7`, and it is five exactly when `g ≥ 6`.
5. The knots with three strands and genus at most `g` number at least three exactly when `g ≥ 6`; the first three are
   `T(3,4)`, `T(3,5)`, `T(3,7)`.
6. The strand number `r` occurs at genus `g` exactly when `r(r-1) ≤ 2g`. So four strands first occur at genus six, with `T(4,5)`. The
   irreducibles of all algebras that occur number five at genus four and ten at genus six.
7. With every strand number that occurs, the knots of genus at most `g ≥ 1` do not span the functions on all irreducibles when
   `g ≠ 2`, whatever the characters are; at `g = 2` they span. -/
theorem torus_evaluation_every_item {K : Type*} [CommRing K] (hK : IsField K) {q qi u : K} (hq : q * qi = 1)
    (hu : (q + qi) * u = 1) (h4 : q ^ 4 ≠ 1) (h6 : q ^ 6 ≠ 1) :
    ((S0 q qi * S0 q qi = (q - qi) • S0 q qi + 1 ∧ S1 q qi u * S1 q qi u = (q - qi) • S1 q qi u + 1 ∧
        S0 q qi * S1 q qi u * S0 q qi = S1 q qi u * S0 q qi * S1 q qi u) ∧
      (∀ (v : Fin 2 → K) (c d : K), (S0 q qi).mulVec v = c • v → (S1 q qi u).mulVec v = d • v → v = 0) ∧
      ∀ s, Nat.Coprime 3 s → ((S0 q qi * S1 q qi u) ^ s).trace = -1) ∧
    (∀ (x : ℕ → Fin 2 → K) (y : ℕ → Fin 3 → K) (g : ℕ),
      Module.finrank K (Submodule.span K (rows x y g)) =
        Module.finrank K (Submodule.span K (x '' S 2 g)) + Module.finrank K (Submodule.span K (y '' S 3 g)) ∧
      Module.finrank K (Submodule.span K (rows x y g)) ≤ min (S 2 g).card 2 + min (S 3 g).card 3) ∧
    ((S 2 4).card = 4 ∧ (S 3 4).card = 2 ∧ ∀ (x : ℕ → Fin 2 → K) (y : ℕ → Fin 3 → K),
      Module.finrank K (Submodule.span K (rows x y 4)) ≤ 4) ∧
    ((∀ g, 1 ≤ g → Module.finrank K (Submodule.span K (rows (a q qi) (b q qi u) g)) =
        min g 2 + if g ≤ 2 then 0 else if g = 3 then 1 else if g ≤ 5 then 2 else 3) ∧
      (∀ i : Fin 7, Module.finrank K (Submodule.span K (rows (a q qi) (b q qi u) (i + 1))) = ![1, 2, 3, 4, 4, 5, 5] i) ∧
      ∀ g, 1 ≤ g → (Module.finrank K (Submodule.span K (rows (a q qi) (b q qi u) g)) = 5 ↔ 6 ≤ g)) ∧
    ((∀ g, 3 ≤ (S 3 g).card ↔ 6 ≤ g) ∧ S 3 3 = {4} ∧ S 3 4 = {4, 5} ∧ S 3 5 = {4, 5} ∧ S 3 6 = {4, 5, 7}) ∧
    ((∀ g r, 2 ≤ r → ((S r g).Nonempty ↔ r * (r - 1) ≤ 2 * g)) ∧ S 4 6 = {5} ∧ (∀ g, (S 4 g).Nonempty ↔ 6 ≤ g) ∧
      Fintype.card (Col 4) = 5 ∧ Fintype.card (Col 6) = 10) ∧
    (∀ (g : ℕ) (χ : ∀ r : ℕ, ℕ → Nat.Partition r → K), 1 ≤ g → g ≠ 2 → Submodule.span K (allRows χ g) ≠ ⊤) ∧
    ∀ (χ : ∀ r : ℕ, ℕ → Nat.Partition r → K) (e : Fin 2 ≃ Nat.Partition 2), (∀ s i, χ 2 s (e i) = a q qi s i) →
      Submodule.span K (allRows χ 2) = ⊤ := by
  haveI := hK.nontrivial
  have R : ∀ g, 1 ≤ g → Module.finrank K (Submodule.span K (rows (a q qi) (b q qi u) g)) =
      min g 2 + if g ≤ 2 then 0 else if g = 3 then 1 else if g ≤ 5 then 2 else 3 := fun g hg => by
    rw [rank_split hK, rank_two hK hq h4 hg, rank_three hK hq hu h4 h6]
  have N : ∀ g r, 2 ≤ r → ((S r g).Nonempty ↔ r * (r - 1) ≤ 2 * g) := fun g r hr => by rw [← strands_iff hr, mem_strands hr]
  refine ⟨⟨rho21_relations q qi u hq hu, ?_, fun s hs => trace_pow hq hu hs⟩, fun x y g => ⟨rank_split hK x y g, rank_le hK x y g⟩,
    ⟨by decide, by decide, fun x y => rank_le hK x y 4⟩, ⟨R, ?_, ?_⟩, ⟨?_, by decide, by decide, by decide, by decide⟩,
    ⟨N, by decide, fun g => (N g 4 (by omega)).trans (by omega), ?_, ?_⟩, fun g χ hg h2 => not_span hg h2 χ, fun χ e he =>
      span_two_genus hK hq h4 χ e he⟩
  · intro v c d hc hd
    letI := hK.toField
    have c0 : ∑ j, S0 q qi 0 j * v j = c * v 0 := congrFun hc 0
    have c1 : ∑ j, S0 q qi 1 j * v j = c * v 1 := congrFun hc 1
    have d0 : ∑ j, S1 q qi u 0 j * v j = d * v 0 := congrFun hd 0
    have d1 : ∑ j, S1 q qi u 1 j * v j = d * v 1 := congrFun hd 1
    rw [Fin.sum_univ_two] at c0 c1 d0 d1
    change q * v 0 + 0 * v 1 = _ at c0
    change 0 * v 0 + -qi * v 1 = _ at c1
    change -qi ^ 2 * u * v 0 + 1 * v 1 = _ at d0
    change (1 - u ^ 2) * v 0 + q ^ 2 * u * v 1 = _ at d1
    have k : v 0 = 0 ∨ v 1 = 0 := by
      by_contra k
      push_neg at k
      have e0 : q = c := mul_right_cancel₀ k.1 (by linear_combination c0)
      have e1 : -qi = c := mul_right_cancel₀ k.2 (by linear_combination c1)
      rw [show q + qi = 0 by linear_combination e0 - e1, zero_mul] at hu
      exact zero_ne_one hu
    have v0 : v 0 = 0 := by
      rcases k with k | k1
      · exact k
      rw [k1] at d1
      refine (mul_eq_zero.1 (show (1 - u ^ 2) * v 0 = 0 by linear_combination d1)).resolve_left fun e => h6 ?_
      have e2 : (q + qi) ^ 2 = 1 := by linear_combination (q + qi) ^ 2 * e + ((q + qi) * u + 1) * hu
      linear_combination (q ^ 2 - 1) * q ^ 2 * e2 - (q ^ 2 - 1) * (2 * q ^ 2 + q * qi + 1) * hq
    have v1 : v 1 = 0 := by rw [v0] at d0; linear_combination d0
    funext i
    fin_cases i
    · exact v0
    · exact v1
  · intro i
    rw [R _ (by omega)]
    fin_cases i <;> rfl
  · intro g hg
    rw [R g hg]
    split_ifs <;> omega
  · intro g
    constructor
    · intro h
      by_contra k
      have : S 3 g ⊆ {4, 5} := fun s hs => by
        obtain ⟨a1, a2, a3⟩ := (mem_S (by omega)).1 hs
        have : s ≠ 6 := by rintro rfl; revert a2; decide
        simp; omega
      have := h.trans (Finset.card_le_card this)
      revert this; decide
    · intro h
      have : ({4, 5, 7} : Finset ℕ) ⊆ S 3 g := fun s hs => by
        rw [mem_S (by omega)]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hs
        rcases hs with rfl | rfl | rfl <;> exact ⟨by omega, by decide, by omega⟩
      exact Finset.card_le_card this
  · rw [Fintype.card_sigma, Finset.sum_coe_sort (strands 4) fun r => Fintype.card (Nat.Partition r), show strands 4 = {2, 3} by decide,
      Finset.sum_pair (by decide), card_partitions.1, card_partitions.2.1]
  · rw [Fintype.card_sigma, Finset.sum_coe_sort (strands 6) fun r => Fintype.card (Nat.Partition r), show strands 6 = {2, 3, 4} by decide,
      Finset.sum_insert (by decide), Finset.sum_pair (by decide)]
    simp only [card_partitions]
    rfl

end QOU.BraidKnot.TorusEvaluation
