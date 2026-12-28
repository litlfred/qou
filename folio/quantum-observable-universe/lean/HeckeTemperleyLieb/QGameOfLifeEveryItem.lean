import MathlibExt.ReversibleGates.BinaryCounter
import MathlibExt.ReversibleGates.Statements
import MathlibExt.ReversibleGates.TypedCrossing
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

/-- **No combination of braids carries out Conway's rule on any cell**, also with further strands that are returned unchanged. The cell
is the strand `z`, its neighbours are the strands of `N`, which may be few or none: a live cell without live neighbours dies. -/
theorem rule_not_braided_of_wires {R : Type*} [CommRing R] {n : ℕ} (z : Fin n) (N : Finset (Fin n)) {q p c : R} (hc : c ≠ 0) :
    ¬ FlipAndPart.Braided q p fun s t : Fin n → Bool =>
      if t = Function.update s z (next (s z) ((N.erase z).filter fun i => s i = true).card) then c else 0 := by
  let u : Fin n → Bool := Function.update (fun _ => false) z true
  refine FlipAndPart.not_braided_of_changes_number hc _ u ?_
  have h0 : ((N.erase z).filter fun i => u i = true) = ∅ := by
    refine Finset.filter_eq_empty_iff.2 fun i hi => ?_
    simp [u, Function.update_of_ne (Finset.ne_of_mem_erase hi)]
  have h1 : u z = true := Function.update_self ..
  have h2 : Function.update u z false = fun _ => false := by
    funext i; by_cases h : i = z
    · subst h; simp
    · simp [u, h]
  rw [h0, h1, show next true (∅ : Finset (Fin n)).card = false from rfl, h2, FlipAndPart.protons_update_true _ z rfl]
  exact Nat.succ_ne_self _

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
      -- no combination of braids carries out the rule on the cell `z` with the neighbours `N`, for any `q`; strands outside `N`
      -- are returned unchanged
      ∀ (n : ℕ) (z : Fin n) (N : Finset (Fin n)) (c : R), c ≠ 0 →
        ¬ FlipAndPart.Braided (q : R) ((q⁻¹ : Rˣ) : R) fun s t : Fin n → Bool =>
          if t = Function.update s z (next (s z) ((N.erase z).filter fun i => s i = true).card) then c else 0) ∧
    -- 4. reversibility
    (∀ gates : List A, (∀ g ∈ gates, g ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • g + 1) →
        gates.prod * ((gates.map (heckeCrossingInv q)).reverse).prod = 1 ∧ IsUnit gates.prod) ∧
    (∀ σ : A, heckeCrossingInv q σ = σ ↔ (q : R) = ((q⁻¹ : Rˣ) : R)) ∧
    -- the typed crossings `σ + d` with `d = 0`, `-h / 2`, `-h` are units, and so is every product of them
    (∀ c : R, 2 * c = 1 →
      (typeShift c ((q : R) - ((q⁻¹ : Rˣ) : R)) true true = 0 ∧
        typeShift c ((q : R) - ((q⁻¹ : Rˣ) : R)) true false = -(c * ((q : R) - ((q⁻¹ : Rˣ) : R))) ∧
        typeShift c ((q : R) - ((q⁻¹ : Rˣ) : R)) false true = -(c * ((q : R) - ((q⁻¹ : Rˣ) : R))) ∧
        typeShift c ((q : R) - ((q⁻¹ : Rˣ) : R)) false false = -((q : R) - ((q⁻¹ : Rˣ) : R))) ∧
      (∀ gates : List A, (∀ g ∈ gates, ∃ (σ : A) (a b : Bool), σ ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1 ∧
        g = σ + algebraMap R A (typeShift c ((q : R) - ((q⁻¹ : Rˣ) : R)) a b)) → IsUnit gates.prod) ∧
      -- no gate with three typed crossings is unitary for `q ≠ 1`, for a form that is positive on the two one-dimensional
      -- representations of the Hecke algebra
      ∀ {V : Type} [AddCommGroup V] [Module R V] (σ₀ σ₁ : Module.End R V) (B : V →ₗ[R] V →ₗ[R] R) (v w : V),
        0 < B v v → 0 < B w w → σ₀ v = (q : R) • v → σ₁ v = (q : R) • v →
        σ₀ w = -((q⁻¹ : Rˣ) : R) • w → σ₁ w = -((q⁻¹ : Rˣ) : R) • w → ∀ k₁ k₂ k₃ : Bool,
        let d := fun a b => algebraMap R (Module.End R V) (typeShift c ((q : R) - ((q⁻¹ : Rˣ) : R)) a b)
        let G := (σ₀ + d k₁ k₂) * (σ₀ + d k₁ k₃) * (σ₁ + d k₂ k₃)
        (∀ x, B (G x) (G x) = B x x) → (q : R) = 1) ∧
    -- the algebra of three strands contains both one-dimensional representations
    (∀ σ₀ σ₁ : A, σ₀ ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ₀ + 1 → σ₁ ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ₁ + 1 →
      σ₀ * σ₁ * σ₀ = σ₁ * σ₀ * σ₁ → ∀ r : R, r = q ∨ r = -((q⁻¹ : Rˣ) : R) →
        σ₀ * wordSum r σ₀ σ₁ = r • wordSum r σ₀ σ₁ ∧ σ₁ * wordSum r σ₀ σ₁ = r • wordSum r σ₀ σ₁) ∧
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
      fun n z N c hc => rule_not_braided_of_wires z N hc⟩,
    fun gates h => (qGameOfLife_reversible_and_well_defined q hq gates h hinj).1,
    fun σ => heckeCrossing_involutive_iff_classical hinj q σ,
    fun c hc => ⟨⟨rfl, rfl, rfl, rfl⟩, fun gates h => List.prod_isUnit fun g hg => ?_,
      fun σ₀ σ₁ B v w hv hw v0 v1 w0 w1 k₁ k₂ k₃ => toffoli_not_unitary hq hqi hc σ₀ σ₁ B hv hw v0 v1 w0 w1 k₁ k₂ k₃⟩,
    fun σ₀ σ₁ h0 h1 hb r hr => eigen_left ?_ h0 h1 hb, fun sched h => ?_, d7, d6, ?_, ?_⟩
  · rw [← pow_two, h, add_mul, one_mul, smul_mul_assoc, add_comm]
  · obtain ⟨a, -, ha⟩ := List.mem_flatMap.1 hg
    exact inc_toffoli a m g ha
  · obtain ⟨σ, a, b, hσ, rfl⟩ := h g hg
    exact typed_crossing_isUnit hqi hdi hc hσ a b
  · rcases hr with rfl | rfl
    · linear_combination hqi
    · linear_combination hqi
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
