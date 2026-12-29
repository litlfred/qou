import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.IndexNormal
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

open scoped commutatorElement

/-!
# Why degree five: four independent forcings of the number 5

Owner question (2026-12-04): the degree-five branch of the Bring-surface work "has to come from
something interesting and useful": solvability and Galois, the Drinfeld associator and the
pentagon, the pattern "2 commutative, 3 non-commutative, 5 associative", and the
Cayley–Dickson ladder `ℝ → ℂ → ℍ → 𝕆` in categorical form.

Each section proves one forcing over `ℕ`, `ℤ`, `ℚ` or an arbitrary field. No measured number
enters any statement.

1. **Galois.** `Sₙ` is solvable for `n ≤ 4` and not for `n = 5`
   (`least_nonsolvable_symmetric_degree`). `A₅` has no nontrivial action on fewer than five
   points (`alternating_five_hom_trivial`). So degree 5 is the least degree in which monodromy
   can be non-solvable, and five is the least degree of a faithful action of the simple group
   `A₅`.
2. **Bracketings.** Four objects have `catalan 3 = 5` bracketings, the vertices of Mac Lane's
   pentagon; two and three objects have 1 and 2 (`bracketings_low`).
3. **Spherical triangles.** `1/2 + 1/3 + 1/r > 1` iff `r ≤ 5` (`spherical_two_three_iff`), and
   `1/3 + 1/k > 1/2` iff `k ≤ 5` (`coxeter_braid_three_iff`, the inequality in Coxeter's
   finiteness theorem for `B₃/⟨⟨σ₁ᵏ⟩⟩`). The icosahedral `(2,3,5)` is the last spherical one.
4. **Pentagon forces `√5`.** For the fusion rule `τ ⊗ τ = 1 ⊕ τ`, the twelve pentagon equations
   are equivalent to `E = 1`, `A² + A = 1`, `D = −A`, `B C = A` (`fib_pentagon_iff`). Hence
   `(2A + 1)² = 5` (`fib_pentagon_sqrt_five`) and `d = A⁻¹` satisfies `d² = d + 1`
   (`fib_pentagon_golden`): the smallest non-pointed pentagon solution needs `√5` in the base
   field, and the two solutions are swapped by `√5 ↦ −√5` (`fib_galois_swap`).
5. **Cayley–Dickson ladder.** On the sign table of `e_x e_y = ± e_{x ⊕ y}` in dimension `2ⁿ`
   (`cdMul`, the doubling `(a,b)(c,d) = (ac − d̄b, da + bc̄)`): commutative iff `n ≤ 1`,
   associative iff `n ≤ 2`, alternative iff `n ≤ 3`, checked for `n ≤ 4` (`cd_ladder`). The
   octonion associator is the coboundary `dF` of the sign cochain, which satisfies the pentagon
   automatically (corpus `PentagonTwistAssociator.assoc_pentagon`); so the doubling never produces
   a cohomologically new pentagon solution. The first one that forces an irrational number is
   the Fibonacci solution of §4.

Classical recovery (remarks): §1 is the group theory in Abel–Ruffini (Mathlib
`Equiv.Perm.not_solvable`, `alternatingGroup.isSimpleGroup_five`); §3 is Klein's list of
finite rotation groups and Coxeter (1957); §4 is the Fibonacci (Yang–Lee) solution, and the
statement that no other rank-2 fusion ring with `τ ⊗ τ = 1 ⊕ nτ`, `n ≥ 2`, admits a solution is
Ostrik (2003), cited, not formalised; §5 is Hurwitz's theorem in the form of Albuquerque–Majid
(1999), checked here on the basis.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.DegreeFiveForcing

open Equiv

/-! ## 1. Galois: five is the least non-solvable degree -/

/-- The Klein four-group inside `S₄`, as an explicit subgroup. -/
def kleinFour : Subgroup (Perm (Fin 4)) where
  carrier := {g | g = 1 ∨ g = swap 0 1 * swap 2 3 ∨ g = swap 0 2 * swap 1 3 ∨
    g = swap 0 3 * swap 1 2}
  one_mem' := Or.inl rfl
  mul_mem' := by
    intro a b ha hb
    simp only [Set.mem_setOf_eq] at *
    rcases ha with rfl | rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl | rfl <;> decide
  inv_mem' := by
    intro a ha
    simp only [Set.mem_setOf_eq] at *
    rcases ha with rfl | rfl | rfl | rfl <;> decide

theorem mem_kleinFour_iff (g : Perm (Fin 4)) :
    g ∈ kleinFour ↔ (g = 1 ∨ g = swap 0 1 * swap 2 3 ∨ g = swap 0 2 * swap 1 3 ∨
      g = swap 0 3 * swap 1 2) := Iff.rfl

instance : DecidablePred (· ∈ kleinFour) := fun g =>
  decidable_of_iff _ (mem_kleinFour_iff g).symm

/-- Commutators of even permutations of four points lie in the Klein four-group. -/
theorem commutator_alternating_le_kleinFour :
    ⁅alternatingGroup (Fin 4), alternatingGroup (Fin 4)⁆ ≤ kleinFour := by
  rw [Subgroup.commutator_le]
  intro g hg h hh
  rw [Perm.mem_alternatingGroup] at hg hh
  have key : ∀ g h : Perm (Fin 4), Perm.sign g = 1 → Perm.sign h = 1 → ⁅g, h⁆ ∈ kleinFour := by
    decide +kernel
  exact key g h hg hh

/-- Commutators in the Klein four-group are trivial. -/
theorem commutator_kleinFour_le_bot : ⁅kleinFour, kleinFour⁆ ≤ ⊥ := by
  rw [Subgroup.commutator_le]
  intro g hg h hh
  rw [Subgroup.mem_bot]
  have key : ∀ g h : Perm (Fin 4), g ∈ kleinFour → h ∈ kleinFour → ⁅g, h⁆ = 1 := by
    decide +kernel
  exact key g h hg hh

/-- **`S₄` is solvable**: `S₄ ⊳ A₄ ⊳ V₄ ⊳ 1`. -/
theorem perm_fin_four_isSolvable : Group.IsSolvable (Perm (Fin 4)) := by
  rw [Group.isSolvable_def]
  refine ⟨3, le_bot_iff.mp ?_⟩
  have h1 : derivedSeries (Perm (Fin 4)) 1 ≤ alternatingGroup (Fin 4) := by
    rw [derivedSeries_succ, derivedSeries_zero, Subgroup.commutator_le]
    intro g _ h _
    rw [Perm.mem_alternatingGroup, map_commutatorElement]
    exact commutatorElement_eq_one_iff_mul_comm.mpr (mul_comm _ _)
  have h2 : derivedSeries (Perm (Fin 4)) 2 ≤ kleinFour :=
    (Subgroup.commutator_mono h1 h1).trans commutator_alternating_le_kleinFour
  exact (Subgroup.commutator_mono h2 h2).trans commutator_kleinFour_le_bot

/-- `Sₙ` is solvable for `n ≤ 4` (it embeds in `S₄`). -/
theorem perm_fin_isSolvable_of_le_four (n : ℕ) (hn : n ≤ 4) : Group.IsSolvable (Perm (Fin n)) := by
  haveI := perm_fin_four_isSolvable
  exact solvable_of_solvable_injective
    (Perm.viaEmbeddingHom_injective (Fin.castLEEmb hn))

/-- **Five is the least non-solvable symmetric degree.** -/
theorem least_nonsolvable_symmetric_degree :
    (∀ n ≤ 4, Group.IsSolvable (Perm (Fin n))) ∧ ∀ n, 5 ≤ n → ¬Group.IsSolvable (Perm (Fin n)) :=
  ⟨perm_fin_isSolvable_of_le_four, fun n hn =>
    Perm.not_solvable (Fin n) (by rw [Cardinal.mk_fin]; exact_mod_cast hn)⟩

/-- **`A₅` has no nontrivial action on at most four points.** Its kernel is normal, so it is
`⊥` or `⊤` (simplicity); `⊥` would embed a group of order 60 in one of order at most 24. -/
theorem alternating_five_hom_trivial (n : ℕ) (hn : n ≤ 4)
    (f : alternatingGroup (Fin 5) →* Perm (Fin n)) : f = 1 := by
  rcases (alternatingGroup.isSimpleGroup (α := Fin 5) (by simp)).eq_bot_or_eq_top_of_normal
      f.ker with h | h
  · exfalso
    have hinj : Function.Injective f := (MonoidHom.ker_eq_bot_iff f).mp h
    have hc := Fintype.card_le_of_injective f hinj
    rw [Fintype.card_perm, Fintype.card_fin] at hc
    have h60 : Fintype.card (alternatingGroup (Fin 5)) = 60 := by decide
    have : n.factorial ≤ 24 := (Nat.factorial_le hn).trans (by decide)
    omega
  · exact MonoidHom.ext fun g => (MonoidHom.mem_ker).mp (h ▸ Subgroup.mem_top g)

/-! ## 2. Bracketings: the pentagon has `catalan 3 = 5` vertices -/

/-- Bracketings of `n + 1` objects are counted by `catalan n` (binary trees with `n` internal
nodes, Mathlib `treesOfNumNodesEq_card_eq_catalan`): 1 for two objects (nothing to
reassociate), 2 for three (the two ends of one associator), 5 for four (Mac Lane's pentagon). -/
theorem bracketings_low : catalan 1 = 1 ∧ catalan 2 = 2 ∧ catalan 3 = 5 :=
  ⟨catalan_one, catalan_two, catalan_three⟩

/-! ## 3. Spherical triangles: `(2,3,5)` is the last -/

/-- **`(2,3,r)` is spherical iff `r ≤ 5`.** `r = 3, 4, 5` give the tetrahedral, octahedral and
icosahedral groups; `r = 6` is Euclidean; `r = 7` is the first hyperbolic one. -/
theorem spherical_two_three_iff (r : ℕ) (hr : 0 < r) :
    (1 : ℚ) < 1 / 2 + 1 / 3 + 1 / r ↔ r ≤ 5 := by
  have hr' : (0 : ℚ) < r := by exact_mod_cast hr
  constructor
  · intro h
    by_contra hc
    push_neg at hc
    have h6 : (6 : ℚ) ≤ r := by exact_mod_cast hc
    have : (1 : ℚ) / r ≤ 1 / 6 := (one_div_le_one_div (by linarith) (by norm_num)).mpr h6
    linarith
  · intro h
    have h5 : (r : ℚ) ≤ 5 := by exact_mod_cast h
    have : (1 : ℚ) / 5 ≤ 1 / r := (one_div_le_one_div (by norm_num) hr').mpr h5
    linarith

/-- **The braid inequality.** `1/3 + 1/k > 1/2` iff `k ≤ 5`. This is the condition in Coxeter's
theorem (1957, cited) that `B₃/⟨⟨σ₁ᵏ⟩⟩` is finite (orders 24, 96, 600 for `k = 3, 4, 5`). -/
theorem coxeter_braid_three_iff (k : ℕ) (hk : 0 < k) :
    (1 : ℚ) / 2 < 1 / 3 + 1 / k ↔ k ≤ 5 := by
  have := spherical_two_three_iff k hk
  constructor
  · intro h; exact this.mp (by linarith)
  · intro h; have := this.mpr h; linarith

/-- Bring's signature `(2,4,5)` is hyperbolic: `1/2 + 1/4 + 1/5 < 1`. -/
theorem bring_signature_hyperbolic : (1 : ℚ) / 2 + 1 / 4 + 1 / 5 < 1 := by norm_num

/-! ## 4. The pentagon forces `√5`

Rank-2 fusion rule `τ ⊗ τ = 1 ⊕ τ`, multiplicity free, gauge fixed so that every `F`-move
with a unit leg is `1`. The unknowns are `F^{τττ}_τ = [[A, B], [C, D]]` (basis: intermediate
`1`, `τ`) and `F^{τττ}_1 = E`. Expanding the pentagon over all `2⁹` label choices gives exactly the twelve
polynomial equations of `FibPentagon` (`isPentagon_fibF_iff`, proved over all 512 cases).
Base ring (§7c): an integral domain; inverses are `Ring.inverse` (the field inverse over a field). -/

variable {K : Type*} [CommRing K] [IsDomain K]

/-- The twelve pentagon equations for `τ ⊗ τ = 1 ⊕ τ`. -/
structure FibPentagon (A B C D E : K) : Prop where
  e1 : A - B * C * E = 0
  e2 : -A * B - B * D ^ 2 + B = 0
  e3 : -A ^ 2 - B * C * D = 0
  e4 : -C * D * E + C * D = 0
  e5 : -B * C - D ^ 2 * E + E ^ 2 = 0
  e6 : -B * D * E + B * D = 0
  e7 : -A * E ^ 2 + B * C = 0
  e8 : -A * B - B * D * E = 0
  e9 : -A ^ 2 - B * C * E + 1 = 0
  e10 : -A * C - C * D * E = 0
  e11 : -B * C - D ^ 3 + D ^ 2 = 0
  e12 : -A * C - C * D ^ 2 + C = 0

/-- Fusion rule `τ ⊗ τ = 1 ⊕ τ` on labels `0 = 1`, `1 = τ`: is `c` a summand of `a ⊗ b`? -/
def fus (a b c : Fin 2) : Bool :=
  if a = 0 then decide (b = c) else if b = 0 then decide (a = c) else true

/-- The `F`-symbols `(F^{abc}_d)_{ef}` in the gauge where every move with a unit leg is `1`,
zero when a vertex is not allowed. -/
def fibF (A B C D E : K) (a b c d e f : Fin 2) : K :=
  if fus a b e && fus e c d && fus b c f && fus a f d then
    if a = 1 ∧ b = 1 ∧ c = 1 then
      (if d = 1 then (if e = 0 then (if f = 0 then A else B) else (if f = 0 then C else D)) else E)
    else 1
  else 0

/-- Mac Lane's pentagon for multiplicity-free `F`-symbols on two labels. -/
def IsPentagon (F : Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → K) : Prop :=
  ∀ a b c d e f g k l : Fin 2,
    F f c d e g l * F a b l e f k = ∑ h : Fin 2, F a b c g f h * F a h d e g k * F b c d k h l

/-- Unfold the `F`-symbols at concrete labels. -/
macro "fib_simp" : tactic => `(tactic| simp (config := { decide := true }) only [fibF, fus,
  Fin.sum_univ_two, ↓reduceIte, Bool.and_true, Bool.true_and, and_true, true_and, mul_one,
  one_mul, mul_zero, zero_mul, add_zero, zero_add])

/-- `fib_simp` at a hypothesis. -/
macro "fib_simp_at " h:ident : tactic => `(tactic| simp (config := { decide := true }) only
  [fibF, fus, Fin.sum_univ_two, ↓reduceIte, Bool.and_true, Bool.true_and, and_true, true_and,
  mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add] at $h:ident)

set_option linter.unusedSimpArgs false in
set_option maxHeartbeats 0 in
/-- **The twelve equations are the pentagon.** -/
theorem isPentagon_fibF_iff (A B C D E : K) :
    IsPentagon (fibF A B C D E) ↔ FibPentagon A B C D E := by
  constructor
  · intro hP
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · have := hP 1 1 1 1 1 0 1 0 1
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 1 0 1 1 1
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 1 0 1 1 0
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 1 1 1 0 1
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 0 1 1 1 1
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 1 1 0 1 1
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 1 1 0 0 1
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 0 0 1 1 1
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 0 0 1 1 0
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 0 1 1 1 0
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 1 1 1 1 1
      fib_simp_at this
      linear_combination this
    · have := hP 1 1 1 1 1 1 1 1 0
      fib_simp_at this
      linear_combination this
  · intro h a b c d e f g k l
    fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> fin_cases e <;> fin_cases f <;>
      fin_cases g <;> fin_cases k <;> fin_cases l <;>
      fib_simp <;>
      first
        | rfl
        | ring1
        | linear_combination h.e1
        | linear_combination h.e2
        | linear_combination h.e3
        | linear_combination h.e4
        | linear_combination h.e5
        | linear_combination h.e6
        | linear_combination h.e7
        | linear_combination h.e8
        | linear_combination h.e9
        | linear_combination h.e10
        | linear_combination h.e11
        | linear_combination h.e12

/-- **Solution of the Fibonacci pentagon over any field.** -/
theorem fib_pentagon_iff (A B C D E : K) :
    FibPentagon A B C D E ↔ E = 1 ∧ A ^ 2 + A = 1 ∧ D = -A ∧ B * C = A := by
  constructor
  · intro h
    have hA : A ^ 2 + A = 1 := by linear_combination -h.e9 + h.e1
    have hA0 : A ≠ 0 := by
      rintro rfl; norm_num at hA
    have hBC : B * C * E = A := by linear_combination -h.e1
    have hB : B ≠ 0 := by rintro rfl; apply hA0; simpa using hBC.symm
    have hD : D ≠ 0 := by
      rintro rfl
      have := h.e3; simp at this; exact hA0 this
    have hE : E = 1 := by
      have h6 : B * D * (E - 1) = 0 := by linear_combination -h.e6
      rcases mul_eq_zero.mp h6 with h' | h'
      · exact absurd h' (mul_ne_zero hB hD)
      · exact sub_eq_zero.mp h'
    subst hE
    have hBC1 : B * C = A := by simpa using hBC
    have hDA : D = -A := by
      have h3 : A * (A + D) = 0 := by linear_combination -h.e3 - D * hBC1
      rcases mul_eq_zero.mp h3 with h' | h'
      · exact absurd h' hA0
      · linear_combination h'
    exact ⟨rfl, hA, hDA, hBC1⟩
  · rintro ⟨rfl, hA, rfl, hBC⟩
    exact ⟨by linear_combination -hBC, by linear_combination -B * hA,
      by linear_combination A * hBC, by ring, by linear_combination -hA - hBC, by ring,
      by linear_combination hBC, by ring, by linear_combination -hA - hBC, by ring,
      by linear_combination A * hA - hBC, by linear_combination -C * hA⟩

/-- **The pentagon forces `√5`**: `(2A + 1)² = 5`. -/
theorem fib_pentagon_sqrt_five {A B C D E : K} (h : FibPentagon A B C D E) :
    (2 * A + 1) ^ 2 = 5 := by
  obtain ⟨-, hA, -, -⟩ := (fib_pentagon_iff A B C D E).mp h
  linear_combination 4 * hA

/-- **The golden equation**: the quantum dimension `d = A⁻¹` satisfies `d² = d + 1`. Here
`A (A + 1) = 1`, so `A` is a unit with inverse `A + 1`. -/
theorem fib_pentagon_golden {A B C D E : K} (h : FibPentagon A B C D E) :
    Ring.inverse A ^ 2 = Ring.inverse A + 1 := by
  obtain ⟨-, hA, -, -⟩ := (fib_pentagon_iff A B C D E).mp h
  have hmul : A * (A + 1) = 1 := by linear_combination hA
  have hinv : Ring.inverse A = A + 1 := by
    calc Ring.inverse A = Ring.inverse A * (A * (A + 1)) := by rw [hmul, mul_one]
      _ = (Ring.inverse A * A) * (A + 1) := by ring
      _ = A + 1 := by rw [Ring.inverse_mul_cancel _ (IsUnit.of_mul_eq_one _ hmul), one_mul]
  rw [hinv]
  linear_combination hA

/-- **Headline: Mac Lane's pentagon for `τ ⊗ τ = 1 ⊕ τ` forces `√5`.** -/
theorem pentagon_forces_sqrt_five {A B C D E : K} (h : IsPentagon (fibF A B C D E)) :
    (2 * A + 1) ^ 2 = 5 ∧ Ring.inverse A ^ 2 = Ring.inverse A + 1 :=
  ⟨fib_pentagon_sqrt_five ((isPentagon_fibF_iff A B C D E).mp h),
    fib_pentagon_golden ((isPentagon_fibF_iff A B C D E).mp h)⟩

/-- **Galois swap.** `A ↦ −1 − A` (that is, `√5 ↦ −√5`) carries a solution to a solution. -/
theorem fib_galois_swap {A B C D E : K} (h : FibPentagon A B C D E) (B' C' : K)
    (hBC' : B' * C' = -1 - A) : FibPentagon (-1 - A) B' C' (-(-1 - A)) 1 := by
  obtain ⟨-, hA, -, -⟩ := (fib_pentagon_iff A B C D E).mp h
  exact (fib_pentagon_iff _ _ _ _ _).mpr ⟨rfl, by linear_combination hA, rfl, hBC'⟩

/-- **Existence**: whenever `s² = 5` and `2` is a unit, `A = (s − 1)/2` with `B = 1`, `C = A`
solves the pentagon. So the solutions exist exactly over fields containing `√5`. -/
theorem fib_pentagon_exists (s : K) (hs : s ^ 2 = 5) (h2 : IsUnit (2 : K)) :
    FibPentagon ((s - 1) * Ring.inverse 2) 1 ((s - 1) * Ring.inverse 2)
      (-((s - 1) * Ring.inverse 2)) 1 := by
  refine (fib_pentagon_iff _ _ _ _ _).mpr ⟨rfl, ?_, rfl, by ring⟩
  have hr : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  linear_combination (Ring.inverse (2 : K)) ^ 2 * hs + ((3 - s) * Ring.inverse (2 : K) + 1) * hr


/-- **Bring's pentad gives the Fibonacci solution.** If `ζ` is a primitive fifth root of unity
(`Φ₅(ζ) = 0`), then `A = ζ + ζ⁴` (= `2 cos 72°` over `ℂ`) solves the pentagon. The `√5` the
pentagon needs is `2(ζ + ζ⁴) + 1`, built from the order-5 points of Bring's curve. -/
theorem pentad_fibonacci (ζ : K) (h : ζ ^ 4 + ζ ^ 3 + ζ ^ 2 + ζ + 1 = 0) :
    FibPentagon (ζ + ζ ^ 4) 1 (ζ + ζ ^ 4) (-(ζ + ζ ^ 4)) 1 := by
  have h5 : ζ ^ 5 = 1 := by linear_combination (ζ - 1) * h
  refine (fib_pentagon_iff _ _ _ _ _).mpr ⟨rfl, ?_, rfl, by ring⟩
  linear_combination (ζ ^ 3 + 2) * h5 + h


/-- **The golden category has no fibre functor.** A fibre functor sends `τ` to a vector space
of natural-number dimension `n` with `n² = n + 1` (from `τ ⊗ τ ≅ 1 ⊕ τ`); there is none. So
`Aut⊗(τ)` does not exist for the Fibonacci solution. -/
theorem no_natural_golden_dimension : ¬∃ n : ℕ, n ^ 2 = n + 1 := by
  rintro ⟨n, hn⟩
  rcases Nat.lt_or_ge n 2 with h | h
  · interval_cases n <;> simp at hn
  · nlinarith

/-! ## 5. The Cayley–Dickson ladder on basis signs

`cdMul n x y = (s, z)` means `e_x e_y = s e_z` in the algebra of dimension `2ⁿ` built by the
doubling `(a, b)(c, d) = (ac − d̄ b, d a + b c̄)` from `ℝ`. Basis index `x < 2ⁿ`; `(e_x, 0)` has
index `x`, `(0, e_x)` has index `x + 2ⁿ`. -/

/-- Conjugation sign of a basis element: `ē₀ = e₀`, `ēₓ = −eₓ` otherwise. -/
def conjSign (i : ℕ) : ℤ := if i = 0 then 1 else -1

/-- Basis multiplication of the `n`-th Cayley–Dickson algebra. -/
def cdMul : ℕ → ℕ → ℕ → ℤ × ℕ
  | 0, _, _ => (1, 0)
  | n + 1, x, y =>
    if x < 2 ^ n then
      if y < 2 ^ n then cdMul n x y
      else ((cdMul n (y - 2 ^ n) x).1, (cdMul n (y - 2 ^ n) x).2 + 2 ^ n)
    else
      if y < 2 ^ n then ((cdMul n (x - 2 ^ n) y).1 * conjSign y, (cdMul n (x - 2 ^ n) y).2 + 2 ^ n)
      else (-(cdMul n (y - 2 ^ n) (x - 2 ^ n)).1 * conjSign (y - 2 ^ n),
        (cdMul n (y - 2 ^ n) (x - 2 ^ n)).2)

/-- Signed associator `((e_x e_y) e_z) − (e_x (e_y e_z))`, as (sign difference, both indices). -/
def cdAssoc (n x y z : ℕ) : ℤ × ℕ × ℕ :=
  let p := cdMul n x y
  let q := cdMul n p.2 z
  let r := cdMul n y z
  let t := cdMul n x r.2
  (p.1 * q.1 - r.1 * t.1, q.2, t.2)

/-- Every basis pair commutes. -/
def cdCommB (n : ℕ) : Bool :=
  (List.range (2 ^ n)).all fun x => (List.range (2 ^ n)).all fun y => cdMul n x y == cdMul n y x

/-- Every basis triple associates (same index, same sign). -/
def cdAssocB (n : ℕ) : Bool :=
  (List.range (2 ^ n)).all fun x => (List.range (2 ^ n)).all fun y =>
    (List.range (2 ^ n)).all fun z => (cdAssoc n x y z).1 == 0 && (cdAssoc n x y z).2.1 ==
      (cdAssoc n x y z).2.2

/-- The associator is skew-symmetric on the basis (by trilinearity this is alternativity over
any field of characteristic `≠ 2`). -/
def cdAltB (n : ℕ) : Bool :=
  (List.range (2 ^ n)).all fun x => (List.range (2 ^ n)).all fun y =>
    (List.range (2 ^ n)).all fun z =>
      (cdAssoc n x y z).1 == -(cdAssoc n y x z).1 && (cdAssoc n x y z).1 == -(cdAssoc n x z y).1

/-- **The Cayley–Dickson ladder** `ℝ, ℂ, ℍ, 𝕆, 𝕊` (`n = 0, …, 4`): commutativity is lost at
`n = 2`, associativity at `n = 3`, alternativity at `n = 4`. -/
theorem cd_ladder :
    (cdCommB 0 = true ∧ cdCommB 1 = true ∧ cdCommB 2 = false) ∧
    (cdAssocB 2 = true ∧ cdAssocB 3 = false) ∧
    (cdAltB 3 = true ∧ cdAltB 4 = false) := by
  decide +kernel

/-- Inner product of two signed basis vectors `s₁ e_i`, `s₂ e_j`. -/
def sip (u v : ℤ × ℕ) : ℤ := if u.2 = v.2 then u.1 * v.1 else 0

/-- Polarised composition law `⟨ab, cd⟩ + ⟨ad, cb⟩ = 2⟨a,c⟩⟨b,d⟩` on all basis quadruples. By
multilinearity this is `N(xy) = N(x) N(y)` for all elements (over a field with `2 ≠ 0`). -/
def cdCompB (n : ℕ) : Bool :=
  (List.range (2 ^ n)).all fun a => (List.range (2 ^ n)).all fun b =>
    (List.range (2 ^ n)).all fun c => (List.range (2 ^ n)).all fun d =>
      sip (cdMul n a b) (cdMul n c d) + sip (cdMul n a d) (cdMul n c b) ==
        2 * (if a = c then 1 else 0) * (if b = d then 1 else 0)

/-- **Hurwitz on the doubling**: the norm is multiplicative for `ℝ, ℂ, ℍ, 𝕆` and fails for the
sedenions. -/
theorem cd_composition : cdCompB 3 = true ∧ cdCompB 4 = false := by
  decide +kernel

/-- **The cross products.** On `Im ℍ` (`n = 2`) and `Im 𝕆` (`n = 3`), distinct imaginary units
anticommute and multiply to a third imaginary unit with index `x ⊕ y`, and each squares to `−1`.
In `n = 3` the 7 triples `{x, y, x ⊕ y}` are the lines of the Fano plane. -/
def crossB (n : ℕ) : Bool :=
  (List.range (2 ^ n)).all fun x => (List.range (2 ^ n)).all fun y =>
    (x == 0 || y == 0) ||
      (if x = y then cdMul n x y == (-1, 0)
       else (cdMul n x y).1 == -(cdMul n y x).1 && (cdMul n x y).2 == x ^^^ y &&
         (cdMul n x y).2 != 0)

theorem cross_products : crossB 2 = true ∧ crossB 3 = true := by
  decide +kernel

/-! ## 6. The degree-five branch: covers of degree 5 and their Galois closures

A transitive generating vector `(c₁, c₂, c₃)` in `S₅` with `c₁ c₂ c₃ = 1` is the monodromy of a
degree-5 cover of `ℙ¹` branched over three points (Riemann existence, cited). Its genus is given by
Riemann–Hurwitz, `2g − 2 = 5·(−2) + Σᵢ (5 − #cycles(cᵢ))`, and its Galois closure is the
`G`-cover, `G = ⟨c₁, c₂, c₃⟩`, with `2g − 2 = |G|·(−2 + Σᵢ (1 − 1/mᵢ))`.

* Icosahedral: `a = (0 1)(2 3)`, `b = (0 4 2)`, `c = (0 1 2 3 4)`, orders `(2,3,5)`, generating
  `A₅`. This is Klein's resolvent quintic `ℙ¹/A₄ → ℙ¹/A₅`: genus 0, Galois closure the
  icosahedral sphere (genus 0).
* Bring: `(0 1)`, a 4-cycle, `(0 1 2 3 4)`, orders `(2,4,5)`, generating `S₅` (corpus
  `ChevalleyWeilS5.generates`). The degree-5 cover `Bring/S₄ → Bring/S₅` has genus 0, and its
  Galois closure has genus 4: Bring.

So both degree-five branches are rational curves; what separates the icosahedral sphere from
Bring is only the passage from `A₅` to `S₅` (the parity), which changes the signature from
`(2,3,5)` to `(2,4,5)`. -/

/-- Ramification of a permutation of five points: `5 − #cycles = Σ (length − 1)`. -/
def ram5 (g : Perm (Fin 5)) : ℕ := g.cycleType.sum - g.cycleType.card

/-- The icosahedral generating vector. -/
def icoA : Perm (Fin 5) := swap 0 1 * swap 2 3
/-- The icosahedral generating vector (order 3). -/
def icoB : Perm (Fin 5) := swap 0 4 * swap 4 2
/-- The icosahedral generating vector (order 5). -/
def icoC : Perm (Fin 5) := finRotate 5

theorem ico_vector :
    icoA * icoB * icoC = 1 ∧ orderOf icoA = 2 ∧ orderOf icoB = 3 ∧ orderOf icoC = 5 ∧
      ram5 icoA = 2 ∧ ram5 icoB = 2 ∧ ram5 icoC = 4 := by
  refine ⟨by decide, ?_, ?_, ?_, by decide, by decide, by decide⟩
  · rw [orderOf_eq_iff (by norm_num)]
    exact ⟨by decide, fun m hm hm0 => by interval_cases m; decide⟩
  · rw [orderOf_eq_iff (by norm_num)]
    exact ⟨by decide, fun m hm hm0 => by interval_cases m <;> decide⟩
  · rw [orderOf_eq_iff (by norm_num)]
    exact ⟨by decide, fun m hm hm0 => by interval_cases m <;> decide⟩

/-- The icosahedral vector lies in `A₅`. -/
theorem ico_closure_le_alternating :
    Subgroup.closure ({icoA, icoB, icoC} : Set (Perm (Fin 5))) ≤ alternatingGroup (Fin 5) := by
  rw [Subgroup.closure_le]
  intro x hx
  rcases hx with rfl | rfl | rfl <;> rw [SetLike.mem_coe, Perm.mem_alternatingGroup] <;> decide

/-- **The icosahedral vector generates `A₅`.** Its closure has elements of order 2, 3 and 5, so
its order is a multiple of 30 dividing 60; order 30 would be a normal subgroup of index 2 in the
simple group `A₅`. -/
theorem ico_generates :
    Subgroup.closure ({icoA, icoB, icoC} : Set (Perm (Fin 5))) = alternatingGroup (Fin 5) := by
  set H := Subgroup.closure ({icoA, icoB, icoC} : Set (Perm (Fin 5))) with hH
  have hle : H ≤ alternatingGroup (Fin 5) := ico_closure_le_alternating
  obtain ⟨-, hA, hB, hC, -⟩ := ico_vector
  have mA : icoA ∈ H := Subgroup.subset_closure (by simp)
  have mB : icoB ∈ H := Subgroup.subset_closure (by simp)
  have mC : icoC ∈ H := Subgroup.subset_closure (by simp)
  have d2 : 2 ∣ Nat.card H := by
    have := Subgroup.orderOf_dvd_natCard H mA; rwa [hA] at this
  have d3 : 3 ∣ Nat.card H := by
    have := Subgroup.orderOf_dvd_natCard H mB; rwa [hB] at this
  have d5 : 5 ∣ Nat.card H := by
    have := Subgroup.orderOf_dvd_natCard H mC; rwa [hC] at this
  have hA5 : Nat.card (alternatingGroup (Fin 5)) = 60 := by
    rw [Nat.card_eq_fintype_card]; decide
  have hdvd : Nat.card H ∣ 60 := hA5 ▸ Subgroup.card_dvd_of_le hle
  -- `K` = `H` inside `A₅`
  set K := H.subgroupOf (alternatingGroup (Fin 5)) with hK
  have hKcard : Nat.card K = Nat.card H := Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv
  have hidx : K.index * Nat.card K = 60 := by rw [mul_comm, Subgroup.card_mul_index, hA5]
  have h30 : 30 ∣ Nat.card H := by omega
  have hle60 : Nat.card H ≤ 60 := Nat.le_of_dvd (by norm_num) hdvd
  have hpos : 0 < Nat.card H := Nat.card_pos
  have hcases : Nat.card H = 30 ∨ Nat.card H = 60 := by
    obtain ⟨u, hu⟩ := h30
    have : u ≤ 2 := by omega
    interval_cases u <;> omega
  rcases hcases with h | h
  · exfalso
    have hi : K.index = 2 := by rw [hKcard, h] at hidx; omega
    haveI := Subgroup.normal_of_index_eq_two hi
    rcases (alternatingGroup.isSimpleGroup (α := Fin 5) (by simp)).eq_bot_or_eq_top_of_normal K with hb | ht'
    · have : Nat.card K = 1 := by rw [hb]; exact Subgroup.card_bot
      omega
    · have : K.index = 1 := by rw [ht']; exact Subgroup.index_top
      omega
  · exact Subgroup.eq_of_le_of_card_ge hle (by rw [h, hA5])

/-- The Bring generating vector. -/
def bringC1 : Perm (Fin 5) := swap 0 1
/-- The Bring generating vector (the 4-cycle `c₁⁻¹ c₃⁻¹`). -/
def bringC2 : Perm (Fin 5) := bringC1⁻¹ * (finRotate 5)⁻¹
/-- The Bring generating vector (order 5). -/
def bringC3 : Perm (Fin 5) := finRotate 5

theorem bring_vector :
    bringC1 * bringC2 * bringC3 = 1 ∧ ram5 bringC1 = 1 ∧ ram5 bringC2 = 3 ∧ ram5 bringC3 = 4 :=
  by decide

/-- **Genus of the degree-5 covers** by Riemann–Hurwitz `2g − 2 = 5·(−2) + Σ ram`: both 0. -/
theorem degree_five_covers_rational :
    (2 * 0 - 2 : ℤ) = 5 * (-2) + (ram5 icoA + ram5 icoB + ram5 icoC : ℕ) ∧
    (2 * 0 - 2 : ℤ) = 5 * (-2) + (ram5 bringC1 + ram5 bringC2 + ram5 bringC3 : ℕ) := by
  obtain ⟨-, -, -, -, h1, h2, h3⟩ := ico_vector
  obtain ⟨-, b1, b2, b3⟩ := bring_vector
  rw [h1, h2, h3, b1, b2, b3]; norm_num

/-- **Galois closures**: `|A₅| = 60` over `(2,3,5)` gives genus 0 (the icosahedral sphere);
`|S₅| = 120` over `(2,4,5)` gives genus 4 (Bring). -/
theorem degree_five_galois_closures :
    (2 * 0 - 2 : ℚ) = 60 * (-2 + (1 - 1 / 2) + (1 - 1 / 3) + (1 - 1 / 5)) ∧
    (2 * 4 - 2 : ℚ) = 120 * (-2 + (1 - 1 / 2) + (1 - 1 / 4) + (1 - 1 / 5)) := by
  constructor <;> norm_num

end QOU.BringsSurface.DegreeFiveForcing
