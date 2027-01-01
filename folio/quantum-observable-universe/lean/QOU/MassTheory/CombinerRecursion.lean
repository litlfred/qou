/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.MassTheory.AtomTraceFactorisation

/-!
# The combiner recursion: `cv(A + 1) = w(A) · cv(A)`

Bean `qou-qkev`. With `cv(A) := tr(W_atom)`, the Markov trace of the atom word on `A` nucleons
in the production strand layout (`AtomTraceFactorisation.atomWord`), adding one nucleon multiplies
the trace by

    w(A) = (z + d_{A-1}) · P_ν(z),

the bond factor of the new interface letter `g_{3A-1} + d_{A-1} • 1` times the trace `P_ν(z)` of
the new nucleon's word (`ν` = proton or neutron), read on strands `0, 1, 2`. The weight depends on
the new nucleon and its bond alone: not on `A`, on the nucleons already present, or on any
Littlewood–Richardson data of the peel `H_{3A+3} ⊇ H_{3A} ⊗ H_3`.

The proof reads both sides off the closed form `tr_atomWord`
(`∏ (z + d_k) · P_p^Z · P_n^N`). Telescoping gives
`cv(A) = cv(2) · ∏_{k=2}^{A-1} w(k)`.

Indexing: `atomWord … n` has `n + 2` nucleons, so `cv(A)` is `atomWord … (A - 2)`.

Base ring: generic `[CommRing R]`, generic `R`-algebra `A`; the colimit corollary is generic
`[CommRing K]`. No `ℝ`, no fractions.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] bean qou-qkev; QOU/MassTheory/AtomTraceFactorisation.lean.
-/

set_option autoImplicit false

namespace QOU.Mass.CombinerRecursion

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
open QOU.MathlibExt.BraidedBlockShiftTrace QOU.Mass.AtomTraceFactorisation

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The trace of the word of nucleon `k`: `P_p` if `isP k`, `P_n` otherwise, on strands
`0, 1, 2`. -/
def nucleonTrace (S : MarkovTrace R A) (isP : ℕ → Prop) [DecidablePred isP]
    (wp wn : List (ℕ × R × R)) (k : ℕ) : R :=
  if isP k then S.tr (wordVal S 0 wp) else S.tr (wordVal S 0 wn)

section Atom

variable (S : MarkovTrace R A) [BraidedTower S]

/-- The closed form, written as one product over the nucleons. -/
theorem tr_atomWord_prod (isP : ℕ → Prop) [DecidablePred isP] (wp wn : List (ℕ × R × R))
    (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1) (d : ℕ → R) (n : ℕ) :
    S.tr (atomWord S isP wp wn d n)
      = (∏ k ∈ Finset.range (n + 1), (S.z + d k))
        * ∏ k ∈ Finset.range (n + 2), nucleonTrace S isP wp wn k := by
  rw [tr_atomWord S isP wp wn hp hn d n, mul_assoc]
  congr 1
  simp only [nucleonTrace]
  rw [Finset.prod_ite, Finset.prod_const, Finset.prod_const]

/-- **The combiner recursion.** Adding nucleon `n + 2` to the atom on `n + 2` nucleons multiplies
its Markov trace by `w = (z + d_{n+1}) · P_{ν(n+2)}(z)`. -/
theorem tr_atomWord_succ (isP : ℕ → Prop) [DecidablePred isP] (wp wn : List (ℕ × R × R))
    (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1) (d : ℕ → R) (n : ℕ) :
    S.tr (atomWord S isP wp wn d (n + 1))
      = ((S.z + d (n + 1)) * nucleonTrace S isP wp wn (n + 2))
        * S.tr (atomWord S isP wp wn d n) := by
  rw [tr_atomWord_prod S isP wp wn hp hn d (n + 1), tr_atomWord_prod S isP wp wn hp hn d n,
    Finset.prod_range_succ (fun k => S.z + d k) (n + 1),
    Finset.prod_range_succ (fun k => nucleonTrace S isP wp wn k) (n + 2)]
  ring

/-- **Telescoping.** The atom trace is the deuteron-level trace times the weights of the
nucleons added after it. -/
theorem tr_atomWord_telescope (isP : ℕ → Prop) [DecidablePred isP] (wp wn : List (ℕ × R × R))
    (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1) (d : ℕ → R) (n : ℕ) :
    S.tr (atomWord S isP wp wn d n)
      = S.tr (atomWord S isP wp wn d 0)
        * ∏ j ∈ Finset.range n, ((S.z + d (j + 1)) * nucleonTrace S isP wp wn (j + 2)) := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [tr_atomWord_succ S isP wp wn hp hn d n, ih, Finset.prod_range_succ]
      ring

end Atom

/-! ## On the Hecke colimit -/

section Colimit

open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeColimitFamilyTrace

variable {K : Type*} [CommRing K] {q qi z : K}
  (U : HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1)

/-- **The combiner recursion on the Iwahori–Hecke tower**, for every Markov trace family at
any parameter `z` (in particular the Ocneanu trace at `z = q³/(q²+1)`). -/
theorem tr_atomWord_succ_colimit (isP : ℕ → Prop) [DecidablePred isP]
    (wp wn : List (ℕ × K × K)) (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1)
    (d : ℕ → K) (n : ℕ) :
    trFam U (atomWord (ocneanuMarkovTraceAt U hqi) isP wp wn d (n + 1))
      = ((z + d (n + 1)) * nucleonTrace (ocneanuMarkovTraceAt U hqi) isP wp wn (n + 2))
        * trFam U (atomWord (ocneanuMarkovTraceAt U hqi) isP wp wn d n) :=
  tr_atomWord_succ (ocneanuMarkovTraceAt U hqi) isP wp wn hp hn d n

/-- **Telescoped combiner product on the Iwahori–Hecke tower**, for every Markov trace family at
any parameter `z`: `cv(A) = cv(2) · ∏_{k=2}^{A-1} w(k)` (`n = A - 2`). -/
theorem tr_atomWord_telescope_colimit (isP : ℕ → Prop) [DecidablePred isP]
    (wp wn : List (ℕ × K × K)) (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1)
    (d : ℕ → K) (n : ℕ) :
    trFam U (atomWord (ocneanuMarkovTraceAt U hqi) isP wp wn d n)
      = trFam U (atomWord (ocneanuMarkovTraceAt U hqi) isP wp wn d 0)
        * ∏ j ∈ Finset.range n,
            ((z + d (j + 1)) * nucleonTrace (ocneanuMarkovTraceAt U hqi) isP wp wn (j + 2)) :=
  tr_atomWord_telescope (ocneanuMarkovTraceAt U hqi) isP wp wn hp hn d n

/-- **Bundled colimit combiner recursion and telescoped product**
(`prop:operator-valued-combiner-convergence`): for every Markov trace family on the Iwahori–Hecke
tower at any parameter `z`, adding one nucleon multiplies the colimit trace by
`w(A) = (z + d_{A-1}) · P_ν(z)`, and telescoping yields `cv(A) = cv(2) · ∏_{k=2}^{A-1} w(k)`
(`n = A - 2`). -/
theorem operator_valued_combiner_convergence (isP : ℕ → Prop) [DecidablePred isP]
    (wp wn : List (ℕ × K × K)) (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1)
    (d : ℕ → K) :
    (∀ n : ℕ,
      trFam U (atomWord (ocneanuMarkovTraceAt U hqi) isP wp wn d (n + 1))
        = ((z + d (n + 1)) * nucleonTrace (ocneanuMarkovTraceAt U hqi) isP wp wn (n + 2))
          * trFam U (atomWord (ocneanuMarkovTraceAt U hqi) isP wp wn d n)) ∧
    (∀ n : ℕ,
      trFam U (atomWord (ocneanuMarkovTraceAt U hqi) isP wp wn d n)
        = trFam U (atomWord (ocneanuMarkovTraceAt U hqi) isP wp wn d 0)
          * ∏ j ∈ Finset.range n,
              ((z + d (j + 1)) *
                nucleonTrace (ocneanuMarkovTraceAt U hqi) isP wp wn (j + 2))) :=
  ⟨tr_atomWord_succ_colimit U hqi isP wp wn hp hn d,
    tr_atomWord_telescope_colimit U hqi isP wp wn hp hn d⟩

end Colimit

end QOU.Mass.CombinerRecursion
