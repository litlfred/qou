import MassEndomorphism.MarkovTraceHeckeFunctional
import Mathlib.Data.List.Rotate
import Mathlib.Tactic.LinearCombination

/-!
# The Markov trace of a generator-monotone braid word is a product over the generators

A braid word is a list of letters `(i, ε)`, standing for `σ_i` (`ε = true`) or `σ_i⁻¹` (`ε = false`), in the
tower of Hecke algebras `σ_i² = h σ_i + 1` over a commutative ring `R`, with its Markov trace `tr` of parameter
`z`. A word in the letters of one generator reduces to `a σ_i + b`; the pair `(a, b)` is `red`, a recursion in the
signs alone.

* `trace_of_rotated`: if a word is a cyclic rotation of `w_0 w_1 ⋯ w_{n-1}`, with `w_i` a word in `σ_i^{±1}`,
  then its trace is `∏_i (z a_i + b_i)`, where `(a_i, b_i)` comes from the letters of the word at `σ_i`.
* `trace_interleaved`: for `σ_0 σ_1 σ_0 σ_1` the trace and the product differ by `z² - h z - 1`.
-/

namespace QOU.BraidKnot.MonotoneMarkov

open QOU.BraidKnot.HeckeFunctional QOU.MathlibExt.HeckeTowerWitness

variable {R : Type*} [CommRing R] (z h : R)

/-! ### Words at one generator -/

/-- Multiplication of `a σ + b` and `c σ + d` with `σ² = h σ + 1`. -/
def pmul (x y : R × R) : R × R := (x.1 * y.1 * h + x.1 * y.2 + x.2 * y.1, x.1 * y.1 + x.2 * y.2)

theorem pmul_comm (x y : R × R) : pmul h x y = pmul h y x := Prod.ext (by simp only [pmul]; ring) (by simp only [pmul]; ring)

theorem pmul_assoc (x y w : R × R) : pmul h (pmul h x y) w = pmul h x (pmul h y w) :=
  Prod.ext (by simp only [pmul]; ring) (by simp only [pmul]; ring)

theorem pmul_one (x : R × R) : pmul h (0, 1) x = x := Prod.ext (by simp [pmul]) (by simp [pmul])

/-- The pair of a letter: `σ = 1 σ + 0` and `σ⁻¹ = 1 σ - h`. -/
def letter (ε : Bool) : R × R := (1, if ε then 0 else -h)

/-- **The Hecke reduction** `(a, b)` of a word in one generator. -/
def red (l : List Bool) : R × R := l.foldr (fun ε x => pmul h (letter h ε) x) (0, 1)

theorem red_cons (ε : Bool) (l : List Bool) : red h (ε :: l) = pmul h (letter h ε) (red h l) := rfl

theorem red_append (l l' : List Bool) : red h (l ++ l') = pmul h (red h l) (red h l') := by
  induction l with
  | nil => exact (pmul_one h _).symm
  | cons ε l ih => rw [List.cons_append, red_cons, ih, red_cons, pmul_assoc]

theorem red_rotated {l l' : List Bool} (H : l ~r l') : red h l = red h l' := by
  obtain ⟨n, rfl⟩ := H
  rw [List.rotate_eq_drop_append_take_mod, red_append, pmul_comm, ← red_append, List.take_append_drop]

/-- The reduction only uses the integers and `h`. -/
theorem red_map {S : Type*} [CommRing S] (f : R →+* S) (l : List Bool) :
    red (f h) l = (f (red h l).1, f (red h l).2) := by
  induction l with
  | nil => simp [red]
  | cons ε l ih => rw [red_cons, red_cons, ih]; cases ε <;> simp [pmul, letter]

/-- The vertex volume `V̂ = z a + b`. -/
def vol (l : List Bool) : R := z * (red h l).1 + (red h l).2

/-! ### Words in the tower -/

/-- The element `a σ_i + b`. -/
noncomputable def lin (i : ℕ) (x : R × R) : HeckeTower R h := x.1 • twGen h i + x.2 • 1

theorem lin_pmul (i : ℕ) (x y : R × R) : lin h i (pmul h x y) = lin h i x * lin h i y := by
  have e : lin h i x * lin h i y = (x.1 * y.1) • (twGen h i * twGen h i) + (x.1 * y.2 + x.2 * y.1) • twGen h i + (x.2 * y.2) • 1 := by
    simp only [lin, add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one, add_smul, mul_comm x.2 y.1]; abel
  rw [e, twGen_quad]
  simp only [lin, pmul, smul_add, smul_smul, add_smul]; abel

/-- A letter `σ_i^{±1}` in the tower. -/
noncomputable def rhoL (x : ℕ × Bool) : HeckeTower R h := lin h x.1 (letter h x.2)

theorem rhoL_true (i : ℕ) : rhoL h (i, true) = twGen h i := by simp [rhoL, lin, letter]

/-- The two letters of a generator are inverse to each other. -/
theorem rhoL_inv (i : ℕ) : rhoL h (i, true) * rhoL h (i, false) = 1 ∧ rhoL h (i, false) * rhoL h (i, true) = 1 := by
  constructor <;> rw [rhoL, rhoL, ← lin_pmul] <;> simp [lin, pmul, letter]

/-- **The image `ρ(β)` of a word.** -/
noncomputable def rho (β : List (ℕ × Bool)) : HeckeTower R h := (β.map (rhoL h)).prod

theorem rho_append (β γ : List (ℕ × Bool)) : rho h (β ++ γ) = rho h β * rho h γ := by simp [rho]

/-- A word at one generator is `a σ_i + b`. -/
theorem rho_one_gen (i : ℕ) (l : List Bool) : rho h (l.map fun ε => (i, ε)) = lin h i (red h l) := by
  induction l with
  | nil => simp [rho, red, lin]
  | cons ε l ih =>
    rw [red_cons, lin_pmul, ← ih]; rfl

/-- The signs of the letters at the generator `i`. -/
def lettersAt (i : ℕ) (β : List (ℕ × Bool)) : List Bool := (β.filter fun x => x.1 = i).map Prod.snd

theorem lettersAt_append (i : ℕ) (β γ : List (ℕ × Bool)) : lettersAt i (β ++ γ) = lettersAt i β ++ lettersAt i γ := by
  simp [lettersAt]

theorem lettersAt_rotated (i : ℕ) {β γ : List (ℕ × Bool)} (H : β ~r γ) : lettersAt i β ~r lettersAt i γ := by
  obtain ⟨n, rfl⟩ := H
  rw [List.rotate_eq_drop_append_take_mod, lettersAt_append]
  have := List.isRotated_append (l := lettersAt i (β.take (n % β.length))) (l' := lettersAt i (β.drop (n % β.length)))
  rwa [← lettersAt_append, List.take_append_drop] at this

/-- **The generator-monotone word** `w_0 w_1 ⋯ w_{n-1}`, with `w_i` a word in `σ_i^{±1}`. -/
def mono (w : ℕ → List Bool) : ℕ → List (ℕ × Bool)
  | 0 => []
  | n + 1 => mono w n ++ (w n).map fun ε => (n, ε)

theorem mono_lt (w : ℕ → List Bool) (n : ℕ) : ∀ x ∈ mono w n, x.1 < n := by
  induction n with
  | zero => simp [mono]
  | succ n ih =>
    intro x hx
    rcases List.mem_append.1 hx with hx | hx
    · exact (ih x hx).trans (Nat.lt_succ_self n)
    · obtain ⟨ε, -, rfl⟩ := List.mem_map.1 hx
      exact Nat.lt_succ_self n

theorem mono_sorted (w : ℕ → List Bool) (n : ℕ) : (mono w n).Pairwise fun x y => x.1 ≤ y.1 := by
  induction n with
  | zero => simp [mono]
  | succ n ih =>
    refine List.pairwise_append.2 ⟨ih, ?_, fun x hx y hy => ?_⟩
    · exact List.pairwise_map.2 (List.pairwise_of_forall fun _ _ => le_refl n)
    · obtain ⟨ε, -, rfl⟩ := List.mem_map.1 hy
      exact (mono_lt w n x hx).le

theorem lettersAt_mono (w : ℕ → List Bool) (n i : ℕ) (hi : i < n) : lettersAt i (mono w n) = w i := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [mono, lettersAt_append]
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h1 | rfl
    · rw [ih h1]
      have : lettersAt i ((w n).map fun ε => (n, ε)) = [] := by
        simp only [lettersAt, List.map_eq_nil_iff, List.filter_eq_nil_iff, List.mem_map]
        rintro _ ⟨ε, -, rfl⟩
        simp; omega
      rw [this, List.append_nil]
    · have h0 : lettersAt i (mono w i) = [] := by
        simp only [lettersAt, List.map_eq_nil_iff, List.filter_eq_nil_iff]
        intro x hx
        have := mono_lt w i x hx
        simp; omega
      rw [h0, List.nil_append]
      simp [lettersAt, List.filter_map, Function.comp_def]

theorem lin_mem (i n : ℕ) (hi : i < n) (x : R × R) : lin h i x ∈ twH h n :=
  Subalgebra.add_mem _ (Subalgebra.smul_mem _ (twH_mono h (Nat.succ_le_of_lt hi) (twGen_mem h i)) _)
    (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)

theorem rho_mem {n : ℕ} {β : List (ℕ × Bool)} (H : ∀ x ∈ β, x.1 < n) : rho h β ∈ twH h n := by
  refine Subalgebra.list_prod_mem _ fun y hy => ?_
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
  exact lin_mem h _ _ (H x hx) _

/-- Adding a word at the next generator multiplies the trace by its vertex volume. -/
theorem trace_step (n : ℕ) {X : HeckeTower R h} (hX : X ∈ twH h n) (l : List Bool) :
    towerTr z h (X * rho h (l.map fun ε => (n, ε))) = vol z h l * towerTr z h X := by
  rw [rho_one_gen, lin, mul_add, mul_smul_comm, mul_smul_comm, mul_one, map_add, map_smul, map_smul, towerTr_markov z h n hX, vol,
    smul_eq_mul, smul_eq_mul]
  ring

theorem trace_mono (w : ℕ → List Bool) (n : ℕ) : towerTr z h (rho h (mono w n)) = ∏ i ∈ Finset.range n, vol z h (w i) := by
  induction n with
  | zero => simp [mono, rho, towerTr_one]
  | succ n ih => rw [mono, rho_append, trace_step z h n (rho_mem h (mono_lt w n)), ih, Finset.prod_range_succ, mul_comm]

theorem trace_rotated {β γ : List (ℕ × Bool)} (H : β ~r γ) : towerTr z h (rho h β) = towerTr z h (rho h γ) := by
  obtain ⟨n, rfl⟩ := H
  rw [List.rotate_eq_drop_append_take_mod, rho_append, towerTr_mul_comm, ← rho_append, List.take_append_drop]

/-- **The product formula** for every cyclic rotation of a generator-monotone word, with the vertex volumes read off from the
letters of the word itself. -/
theorem trace_of_rotated {β : List (ℕ × Bool)} (w : ℕ → List Bool) (n : ℕ) (H : β ~r mono w n) :
    towerTr z h (rho h β) = ∏ i ∈ Finset.range n, vol z h (lettersAt i β) := by
  rw [trace_rotated z h H, trace_mono]
  refine Finset.prod_congr rfl fun i hi => ?_
  rw [vol, vol, red_rotated h (lettersAt_rotated i H), lettersAt_mono w n i (Finset.mem_range.1 hi)]

/-! ### The interleaved word -/

/-- `σ_0 σ_1 σ_0 σ_1`. -/
def interleaved : List (ℕ × Bool) := [(0, true), (1, true), (0, true), (1, true)]

theorem interleaved_not_rotated (w : ℕ → List Bool) (n : ℕ) : ¬ interleaved ~r mono w n := by
  rintro ⟨k, hk⟩
  have hs := mono_sorted w n
  rw [← hk, ← List.rotate_mod] at hs
  have hk4 : k % interleaved.length < 4 := Nat.mod_lt _ (by decide)
  generalize k % interleaved.length = m at hs hk4
  revert hs
  interval_cases m <;> decide

theorem trace_three : towerTr z h (rho h [(0, true), (1, true), (0, true)]) = h * z ^ 2 + z := by
  have H : ([(0, true), (1, true), (0, true)] : List (ℕ × Bool)) ~r
      mono (fun i => if i = 0 then [true, true] else [true]) 2 := ⟨2, by decide⟩
  rw [trace_rotated z h H, trace_mono]
  simp [Finset.prod_range_succ, vol, red, pmul, letter]; ring

/-- **The trace of `σ_0 σ_1 σ_0 σ_1`.** -/
theorem trace_interleaved : towerTr z h (rho h interleaved) = h ^ 2 * z ^ 2 + h * z + z ^ 2 := by
  have e : rho h interleaved = h • rho h [(0, true), (1, true), (0, true)] + rho h [(1, true), (0, true)] := by
    simp only [rho, interleaved, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, rhoL_true]
    have b : twGen h 1 * (twGen h 0 * twGen h 1) = twGen h 0 * (twGen h 1 * twGen h 0) := by
      have := twGen_braid h 0
      simpa only [mul_assoc, zero_add] using this
    rw [b, ← mul_assoc, twGen_quad, add_mul, smul_mul_assoc, one_mul]
  have H : ([(1, true), (0, true)] : List (ℕ × Bool)) ~r mono (fun _ => [true]) 2 := ⟨1, by decide⟩
  have t : towerTr z h (rho h [(1, true), (0, true)]) = z ^ 2 := by
    rw [trace_rotated z h H, trace_mono]
    simp [vol, red, pmul, letter]
  rw [e, map_add, map_smul, trace_three, t, smul_eq_mul]; ring

theorem vol_interleaved : ∏ i ∈ Finset.range 2, vol z h (lettersAt i interleaved) = (h * z + 1) ^ 2 := by
  simp [Finset.prod_range_succ, vol, lettersAt, interleaved, red, pmul, letter]; ring

/-- **Every item of the two pages.** `q v = 1` makes `q` a unit, `(q² + 1) w = 1` makes `z = q³ / (q² + 1)` defined. -/
theorem monotone_markov_every_item :
    -- the letters of one generator reduce to `a σ_i + b`, with `a, b` polynomials in `h` with integer coefficients
    (∀ (i : ℕ) (l : List Bool), rho h (l.map fun ε => (i, ε)) = (red h l).1 • twGen h i + (red h l).2 • 1) ∧
    (∀ (S : Type) [CommRing S] (f : S →+* R) (x : S), f x = h → ∀ l : List Bool, red h l = (f (red x l).1, f (red x l).2)) ∧
    (∀ i, rhoL h (i, true) * rhoL h (i, false) = 1 ∧ rhoL h (i, false) * rhoL h (i, true) = 1) ∧
    -- the product formula for a monotone word and for every rotation of it, for every Markov parameter
    (∀ (w : ℕ → List Bool) (n : ℕ), towerTr z h (rho h (mono w n)) = ∏ i ∈ Finset.range n, vol z h (w i)) ∧
    (∀ (β : List (ℕ × Bool)) (w : ℕ → List Bool) (n : ℕ), β ~r mono w n →
      towerTr z h (rho h β) = ∏ i ∈ Finset.range n, vol z h (lettersAt i β)) ∧
    -- `σ_0 σ_1 σ_0` is a rotation of a monotone word, `σ_0 σ_1 σ_0 σ_1` is not, and the formula fails for it
    towerTr z h (rho h [(0, true), (1, true), (0, true)]) = h * z ^ 2 + z ∧
    (∀ (w : ℕ → List Bool) (n : ℕ), ¬ interleaved ~r mono w n) ∧
    towerTr z h (rho h interleaved) = h ^ 2 * z ^ 2 + h * z + z ^ 2 ∧
    ∏ i ∈ Finset.range 2, vol z h (lettersAt i interleaved) = (h * z + 1) ^ 2 ∧
    ∀ q v w : R, q * v = 1 → (q ^ 2 + 1) * w = 1 → h = q - v → z = q ^ 3 * w →
      towerTr z h (rho h interleaved) - ∏ i ∈ Finset.range 2, vol z h (lettersAt i interleaved) = -((q ^ 4 + q ^ 2 + 1) * w ^ 2) := by
  refine ⟨rho_one_gen h, fun S _ f x hx l => by rw [← hx, red_map], rhoL_inv h, trace_mono z h, fun β w n H => trace_of_rotated z h w n H,
    trace_three z h, interleaved_not_rotated, trace_interleaved z h, vol_interleaved z h, fun q v w hv hw hh hz => ?_⟩
  rw [trace_interleaved, vol_interleaved]
  have e1 : z - q = -(q * w) := by rw [hz]; linear_combination q * hw
  have e2 : z + v = (q ^ 3 + q + v) * w := by rw [hz]; linear_combination (-v) * hw + q * w * hv
  have e3 : h ^ 2 * z ^ 2 + h * z + z ^ 2 - (h * z + 1) ^ 2 = (z - q) * (z + v) := by rw [hh]; linear_combination hv
  rw [e3, e1, e2]
  linear_combination (-(w ^ 2)) * hv

end QOU.BraidKnot.MonotoneMarkov
