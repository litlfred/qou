import Mathlib.Tactic
import QOU.BraidsAndKnots.FibreGrowthWeakPremises
import QOU.BraidsAndKnots.VacuumRingCupHilbert

/-!
# Noetherian vacuum ring ⇒ fibre rank two: the growth argument, step by step

Condition 3(b) of the quantum observable universe says the transcribed vacuum ring
`A_E = R⟨x₁,…,xₙ⟩/(Σ E_ij x_i x_j)` is Noetherian. The literature proof that this forces `n = 2` has
three steps:

1. **Koszul Hilbert identity** (Zhang 1998, Thm 0.1; Dubois-Violette–Launer): for invertible `E`,
   `A_E` is Koszul, Artin–Schelter regular of global dimension two, and its Hilbert series is
   `1/(1 − n t + t²)`. Here: the hypothesis `CupHilbert`. The identity is proved for an off-diagonal
   unit leading term (`CupAlgebraHilbertInstance.cupHilbert`) and for every nondegenerate cup over
   an algebraically closed field (`CupChangeOfGenerators.cupHilbert_hilb`).
2. **Stephenson–Zhang** (Proc. AMS 125 (1997) 1593–1605, Thm 0.1): a connected graded Noetherian
   algebra, finitely generated in degree one, has subexponential growth. Here: `NoetherianSubexp`,
   proved for every graded algebra with free pieces of finite rank over a nontrivial commutative
   ring (`MathlibExt.StephensonZhang.finrank_growth`, which is the field `subexp`).
3. **The count**, proved here: subexponential growth plus the Hilbert identity force `n = 2`
   (`eq_two_of_noetherian`). Only "some degree `k` has rank below `2^k`" is used, through
   `FibreGrowthWeakPremises.exists_lt_two_pow_iff_eq_two`.

The converse (`n = 2` gives ranks `k + 1`, hence subexponential growth) is `subexp_of_two`.

At `n = 2` step 1 is the PBW basis of the quantum plane
(`QOU.BraidsAndKnots.QuantumPlaneCupHilbert.cupHilbert`). Over
every nontrivial commutative ring the conclusion itself is proved with neither step:
`CupAlgebra.le_two_of_isNoetherianRing` (`MathlibExt.CupAlgebraNotNoetherianAll`) shows that a
left Noetherian cup algebra has `n ≤ 2`, by a module witness rather than growth. Ring-first: ranks
over `ℤ`.
-/

namespace QOU.BraidsAndKnots.VacuumRingNoetherianRank

open QOU.BraidsAndKnots.FibreRankGrowth QOU.BraidsAndKnots.FibreGrowthWeakPremises
open QOU.BraidsAndKnots.VacuumRingCupHilbert

/-- Subexponential growth of a rank sequence: for every integer base `b ≥ 2`, eventually
`a k < b ^ k`. -/
def SubexpGrowth (a : ℕ → ℤ) : Prop :=
  ∀ b : ℕ, 2 ≤ b → ∃ K : ℕ, ∀ k, K ≤ k → a k < (b : ℤ) ^ k

/-- **Stephenson–Zhang, for one algebra**: if the algebra is Noetherian (`Noeth`), its graded ranks
`a` have subexponential growth. Proved in
`MathlibExt.StephensonZhang.finrank_growth`. -/
structure NoetherianSubexp (Noeth : Prop) (a : ℕ → ℤ) : Prop where
  subexp : Noeth → SubexpGrowth a

/-- Subexponential growth gives one degree below `2 ^ k`. -/
theorem exists_lt_two_pow_of_subexp {a : ℕ → ℤ} (h : SubexpGrowth a) : ∃ k, a k < 2 ^ k := by
  obtain ⟨K, hK⟩ := h 2 le_rfl
  exact ⟨K, by exact_mod_cast hK K le_rfl⟩

/-- **Noetherian vacuum ring ⇒ `n = 2`**, given steps 1 and 2. -/
theorem eq_two_of_noetherian {Noeth : Prop} {n : ℤ} {a : ℕ → ℤ}
    (hH : CupHilbert n a) (ha : ∀ k, 0 ≤ a k) (hSZ : NoetherianSubexp Noeth a) (hN : Noeth) :
    n = 2 :=
  (exists_lt_two_pow_iff_eq_two hH.toFibreRanks ha).mp
    (exists_lt_two_pow_of_subexp (hSZ.subexp hN))

theorem succ_lt_two_pow {k : ℕ} (hk : 2 ≤ k) : k + 1 < 2 ^ k := by
  induction k, hk using Nat.le_induction with
  | base => norm_num
  | succ m _ ih => rw [pow_succ]; omega

/-- Ranks `k + 1` grow subexponentially. -/
theorem subexp_succ : SubexpGrowth (fun k : ℕ => (k : ℤ) + 1) := by
  intro b hb
  refine ⟨2, fun k hk => ?_⟩
  have h2 : (2 : ℤ) ^ k ≤ (b : ℤ) ^ k :=
    pow_le_pow_left₀ (by norm_num) (by exact_mod_cast hb) k
  have h1 : (k : ℤ) + 1 < 2 ^ k := by exact_mod_cast succ_lt_two_pow hk
  linarith

/-- **Converse:** at `n = 2` the vacuum ring (the quantum plane) has subexponential growth. -/
theorem subexp_of_two {a : ℕ → ℤ} (hH : CupHilbert 2 a) : SubexpGrowth a := by
  have : a = fun k : ℕ => (k : ℤ) + 1 := funext (rank_quantum_plane hH)
  rw [this]; exact subexp_succ

end QOU.BraidsAndKnots.VacuumRingNoetherianRank
