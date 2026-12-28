import MathlibExt.ReversibleGates.BinaryCounter
import MathlibExt.ReversibleGates.Statements
import QOU.InformationTheory.QGameOfLife
import QOU.InformationTheory.ToffoliFlipAndPart
import QOU.InformationTheory.ToffoliTransferAmplitudes

/-!
# The q-Game of Life: every item

Conway's rule from Toffoli gates (item 3), with the counter of `MathlibExt.ReversibleGates.BinaryCounter`, and one theorem for all
items of the page `q-game-of-life`.
-/

namespace QOU.Information.GameOfLife

open MathlibExt.ReversibleGates MathlibExt.ReversibleGates.Counter QOU.InformationTheory

/-- Conway's rule: a cell is live in the next generation if it has three live neighbours, or if it is live and has two. -/
def next (live : Bool) (k : ℕ) : Bool := decide (k = 3 ∨ live = true ∧ k = 2)

/-- With at most nine neighbours the rule needs only the three lowest binary digits of the number of live neighbours. -/
theorem next_digits (live : Bool) : ∀ k ≤ 9, next live k = (k.testBit 1 && !k.testBit 2 && (k.testBit 0 || live)) := by
  cases live <;> decide

/-- **Conway's rule from Toffoli gates.** Start the counter of three digits with all digits and carries `0`. After `6` Toffoli gates
for each neighbour the digits hold the number of live neighbours modulo `8`, and they determine the next state of the cell. -/
theorem next_from_counter {α : Type*} [DecidableEq α] (l : List α) (hl : l.Nodup) (h9 : l.length ≤ 9) (live : Bool)
    (x : Wire α → Bool) (h1 : x .one = true) (hd : ∀ i < 3, x (.digit i) = false) (hc : ∀ a ∈ l, ∀ i < 3, x (.carry a i) = false) :
    let y := run (count l 3) x
    next live (l.countP fun a => x (.cell a)) = (y (.digit 1) && !y (.digit 2) && (y (.digit 0) || live)) := by
  intro y
  obtain ⟨h, -, -⟩ := count_digits l hl 3 x h1 hd hc
  rw [next_digits live _ (List.countP_le_length.trans h9), ← h 0 (by decide), ← h 1 (by decide), ← h 2 (by decide)]

/-- The braids do not carry out Conway's rule: a birth changes the number of live cells. Strand `0` is the cell and the other `n ≥ 3`
strands are its neighbours. -/
theorem rule_not_braided {R : Type*} [CommRing R] {n : ℕ} (hn : 3 ≤ n) {q p c : R} (hc : c ≠ 0) :
    ¬ FlipAndPart.Braided q p fun s t : Fin (n + 1) → Bool =>
      if t = Function.update s 0 (next (s 0) (Finset.univ.filter fun i : Fin n => s i.succ = true).card) then c else 0 := by
  obtain ⟨T, -, hT⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin n))) (n := 3) (by rwa [Finset.card_fin])
  let s : Fin (n + 1) → Bool := Fin.cons false fun i => decide (i ∈ T)
  refine FlipAndPart.not_braided_of_changes_number hc _ s ?_
  have hs : (Finset.univ.filter fun i : Fin n => s i.succ = true) = T := by
    ext i; simp [s]
  have h0 : s 0 = false := rfl
  rw [hs, hT, h0, show next false 3 = true from rfl, FlipAndPart.protons_update_true s 0 h0]
  exact (Nat.succ_ne_self _).symm

/-- **The q-Game of Life, every item.** Here `q > 0` is a unit of an ordered commutative ring `R` and `di` is the inverse of `q² + 1`;
`σ₀`, `σ₁` and `gates` are elements of any `R`-algebra `A` with the quadratic relation of the Hecke algebra. -/
theorem q_game_of_life_every_item {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A] [Algebra R A]
    (q : Rˣ) (hq : 0 < (q : R)) (di : R) (hdi : ((q : R) ^ 2 + 1) * di = 1) (hinj : Function.Injective (algebraMap R A))
    {ι κ : Type*} [DecidableEq ι] [Fintype ι] [DecidableEq κ] [Fintype κ] :
    -- 1. the building block: three crossings for `q ≠ 1`, and the Toffoli gate at `q = 1`
    ((∀ σ₀ σ₁ : A, σ₀ ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ₀ + 1 →
        σ₁ + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (σ₀ * σ₁) = σ₀ * σ₀ * σ₁) ∧
      ∀ (a b t : ι), a ≠ t → b ≠ t → ∀ (x : ι → Bool) (u : ι),
        gate {a, b} t x u = if u = t then xor (x t) (x a && x b) else x u) ∧
    -- 2. at `q = 1` circuits of Toffoli gates compute every reversible function, with two wires that hold `1`
    (∀ f : Equiv.Perm (ι → Bool), ∃ G ∈ Toffoli (ι ⊕ Fin 2), ∀ x : ι → Bool,
      G (Sum.elim x fun _ => true) = Sum.elim (f x) fun _ => true) ∧
    -- 3. the Toffoli gates over all pairs of neighbours add the second binary digit of the number of live neighbours
    ((∀ (N : Finset ι) (t : ι), t ∉ N → ∀ L : List (Finset ι), L.Nodup → (∀ S, S ∈ L ↔ S ⊆ N ∧ S.card = 2) → ∀ x : ι → Bool,
        run (L.map fun S => (S, t)) x =
          fun u => if u = t then xor (x t) ((N.filter fun s => x s = true).card.testBit 1) else x u) ∧
      -- the counter of `m` digits: `2 m` Toffoli gates for each neighbour
      (∀ (l : List κ) (m : ℕ), l.Nodup → (count l m).length = 2 * m * l.length ∧ (∀ g ∈ count l m, g.2 ∉ g.1 ∧ g.1.card = 2) ∧
        ∀ x : Wire κ → Bool, x .one = true → (∀ i < m, x (.digit i) = false) → (∀ a ∈ l, ∀ i < m, x (.carry a i) = false) →
          (∀ i < m, run (count l m) x (.digit i) = (l.countP fun a => x (.cell a)).testBit i) ∧
            ∀ a, run (count l m) x (.cell a) = x (.cell a)) ∧
      -- the rule, read off from three digits for at most nine neighbours
      (∀ (live : Bool) (k : ℕ), (next live k = true ↔ k = 3 ∨ live = true ∧ k = 2) ∧
        (k ≤ 9 → next live k = (k.testBit 1 && !k.testBit 2 && (k.testBit 0 || live)))) ∧
      -- a circuit of Toffoli gates writes the next state for any finite neighbourhood `κ`
      (∃ G ∈ Toffoli ((Option κ ⊕ Unit) ⊕ Fin 2), ∀ x : Option κ → Bool,
        G (Sum.elim (Sum.elim x fun _ => false) fun _ => true) =
          Sum.elim (Sum.elim x fun _ => next (x none) (Finset.univ.filter fun a : κ => x (some a) = true).card) fun _ => true) ∧
      -- no combination of braids carries out the rule, for any `q`
      ∀ n : ℕ, 3 ≤ n → ∀ c : R, c ≠ 0 → ¬ FlipAndPart.Braided (q : R) ((q⁻¹ : Rˣ) : R) fun s t : Fin (n + 1) → Bool =>
        if t = Function.update s 0 (next (s 0) (Finset.univ.filter fun i : Fin n => s i.succ = true).card) then c else 0) ∧
    -- 4. reversibility
    (∀ gates : List A, (∀ g ∈ gates, g ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • g + 1) →
        gates.prod * ((gates.map (heckeCrossingInv q)).reverse).prod = 1 ∧ IsUnit gates.prod) ∧
    (∀ σ : A, heckeCrossingInv q σ = σ ↔ (q : R) = ((q⁻¹ : Rˣ) : R)) ∧
    -- 5. one gate of three steps at least for each site bounds the number `g` of generations by the bandwidth `B`
    (∀ sched : List κ, (∀ s, s ∈ sched) → 3 * Fintype.card κ ≤ 3 * sched.length ∧
      ∀ g B : R, 0 ≤ g → g * ((3 * sched.length : ℕ) : R) ≤ B → g * ((3 * Fintype.card κ : ℕ) : R) ≤ B) ∧
    -- the two amplitudes at `z = q³ / (q² + 1)`
    (diagTransfer8 true true true ((q : R) ^ 3 * di) (q - ((q⁻¹ : Rˣ) : R)) * ((q : R) ^ 2 + 1) ^ 2 =
        8 * ((q : R) ^ 3 * ((q : R) ^ 4 + 1)) ∧
      offDiagTransfer8 true true false true true true ((q : R) ^ 3 * di) (q - ((q⁻¹ : Rˣ) : R)) *
          (2 * (q : R) * ((q : R) ^ 2 + 1) ^ 2) =
        8 * -(((q : R) - 1) * (q + 1) * ((q : R) ^ 6 + (q : R) ^ 4 + 2 * (q : R) ^ 2 + 1)) ∧
      0 < diagTransfer8 true true true ((q : R) ^ 3 * di) (q - ((q⁻¹ : Rˣ) : R)) ∧
      (offDiagTransfer8 true true false true true true ((q : R) ^ 3 * di) (q - ((q⁻¹ : Rˣ) : R)) = 0 ↔ (q : R) = 1)) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have d7 := diag_77_cleared hqi hdi
  have d6 := offDiag_76_cleared hqi hdi
  have pos : (0 : R) < ((q : R) ^ 2 + 1) ^ 2 := by positivity
  have pos2 : (0 : R) < 2 * (q : R) * ((q : R) ^ 2 + 1) ^ 2 := by positivity
  refine ⟨⟨fun σ₀ σ₁ h => ?_, fun a b t ha hb x u => by rw [gate_apply, ctrl_pair ha hb]⟩,
    (toffoli_circuits (ι := ι) (κ := κ)).2.2.1.1,
    ⟨fun N t ht L hL hm x => subset_step N ht 1 hL hm x,
      fun l m hl => ⟨count_length l m, fun g hg => ?_, fun x h1 hd hc =>
        ⟨(count_digits l hl m x h1 hd hc).1, (count_digits l hl m x h1 hd hc).2.1⟩⟩,
      fun live k => ⟨decide_eq_true_iff, next_digits live k⟩,
      function_toffoli (ι := Option κ) (κ := Unit) fun x _ =>
        next (x none) (Finset.univ.filter fun a : κ => x (some a) = true).card,
      fun n hn c hc => rule_not_braided hn hc⟩,
    fun gates h => (qGameOfLife_reversible_and_well_defined q hq gates h hinj).1,
    fun σ => heckeCrossing_involutive_iff_classical hinj q σ, fun sched h => ?_, d7, d6, ?_, ?_⟩
  · rw [← pow_two, h, add_mul, one_mul, smul_mul_assoc, add_comm]
  · obtain ⟨a, -, ha⟩ := List.mem_flatMap.1 hg
    exact inc_toffoli a m g ha
  · have hle : Fintype.card κ ≤ sched.length := by
      rw [← Finset.card_univ]
      exact (Finset.card_le_card fun s _ => List.mem_toFinset.2 (h s)).trans sched.toFinset_card_le
    exact ⟨Nat.mul_le_mul_left 3 hle, fun g B hg hB =>
      (mul_le_mul_of_nonneg_left (Nat.cast_le.2 (Nat.mul_le_mul_left 3 hle)) hg).trans hB⟩
  · by_contra hn
    have hle := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 hn) pos.le
    rw [d7] at hle
    exact absurd hle (not_le.2 (by positivity))
  · have six : (0 : R) < (q : R) ^ 6 + (q : R) ^ 4 + 2 * (q : R) ^ 2 + 1 := by positivity
    have qp : (0 : R) < (q : R) + 1 := by positivity
    constructor
    · intro h
      rw [h, zero_mul] at d6
      have e : ((q : R) - 1) * ((q + 1) * ((q : R) ^ 6 + (q : R) ^ 4 + 2 * (q : R) ^ 2 + 1)) = 0 := by linarith
      rcases mul_eq_zero.1 e with e | e
      · exact sub_eq_zero.1 e
      · exact absurd e (mul_pos qp six).ne'
    · intro h
      rw [h, sub_self, zero_mul, zero_mul, neg_zero, mul_zero] at d6
      rw [h]
      rcases mul_eq_zero.1 d6 with e | e
      · exact e
      · rw [h] at pos2
        exact absurd e pos2.ne'

end QOU.Information.GameOfLife
