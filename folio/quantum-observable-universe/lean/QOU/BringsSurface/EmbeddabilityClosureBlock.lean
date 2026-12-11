import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Data.List.Basic
import Mathlib.Tactic.IntervalCases

/-!
# Embeddability closure under knot–particle generation

Owner ruling 2026-12-11 ("Formalise now"), block `thm:embeddability-closure`. The earlier
reference `QOU.Torsion.embeddability_closure` checked a hand-written list of genera. Here the
generator set is computed from the genus bound, links are produced by an inductive closure under
Hopf linking and colour-tube threading, and the bound on every produced component is proved by
induction.

* `torus_generators_exact`: the torus knots `T_{m,n}`, `2 ≤ m < n`, `gcd(m,n) = 1`, with
  `g = (m−1)(n−1)/2 ≤ 4` are exactly `T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}, T_{3,4}, T_{3,5}`.
* `Produced`: links produced from single generators by `ℓ_H` and `ℓ_c`. Both operations place
  two links side by side and link them without changing any component, so the list of
  component knot types of the result is the concatenation.
* `produced_components`: every component of a produced link is a generator.
* `embeddability_closure_block`: (1) every component of a produced link, and the descendants
  `4₁`, `5₂`, has genus `≤ 4`; (2)–(3) under the spectral-filter hypothesis every such `K` has a
  localized knot structure, whatever predicate that structure is.

Cited, not formalised: the Seifert genus `(m−1)(n−1)/2` of `T_{m,n}` and genus `1` of the twist
knots `4₁` and `5₂` (they enter as the definition `genus`), and that linking two links leaves
each component's knot type unchanged (it enters as the definition of `ℓ_H`, `ℓ_c`).
-/

namespace QOU.BringsSurface.EmbeddabilityClosure

/-- Knot types that occur: the torus knots `T_{m,n}` (with `T_{1,0}` the unknot) and the two
skein descendants. -/
inductive KnotType
  | torus (m n : ℕ)
  | figureEight
  | threeTwist
  deriving DecidableEq

/-- Seifert genus (cited values): `(m−1)(n−1)/2` for `T_{m,n}`, `1` for the twist knots. -/
def genus : KnotType → ℕ
  | .torus m n => (m - 1) * (n - 1) / 2
  | .figureEight => 1
  | .threeTwist => 1

/-- The torus-knot generators: coprime `2 ≤ m < n` with `(m−1)(n−1) ≤ 8`. -/
theorem torus_generators_exact (m n : ℕ) :
    (2 ≤ m ∧ m < n ∧ Nat.gcd m n = 1 ∧ (m - 1) * (n - 1) ≤ 8) ↔
      (m, n) ∈ [(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)] := by
  constructor
  · rintro ⟨hm, hmn, hg, hb⟩
    have hn : n ≤ 9 := by
      have : 1 * (n - 1) ≤ (m - 1) * (n - 1) := Nat.mul_le_mul_right _ (by omega)
      omega
    interval_cases n <;> interval_cases m <;> simp_all (config := { decide := true })
  · intro h
    simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      decide

/-- The generator set `𝒢`: the unknot `T_{1,0}` and the six torus knots. -/
def generators : List KnotType :=
  [.torus 1 0, .torus 2 3, .torus 2 5, .torus 2 7, .torus 2 9, .torus 3 4, .torus 3 5]

theorem generators_card : generators.length = 7 := rfl

/-- Every generator has genus at most `4`. -/
theorem generators_genus : ∀ K ∈ generators, genus K ≤ 4 := by decide

/-- Links produced from generators by Hopf linking `ℓ_H` and colour-tube threading `ℓ_c`,
recorded by the list of their components' knot types. -/
inductive Produced : List KnotType → Prop
  | gen {K : KnotType} : K ∈ generators → Produced [K]
  | hopf {L₁ L₂ : List KnotType} : Produced L₁ → Produced L₂ → Produced (L₁ ++ L₂)
  | thread {L₁ L₂ : List KnotType} : Produced L₁ → Produced L₂ → Produced (L₁ ++ L₂)

/-- **Every component of a produced link is a generator.** -/
theorem produced_components {L : List KnotType} (h : Produced L) : ∀ K ∈ L, K ∈ generators := by
  induction h with
  | gen hK => intro K hm; simp at hm; subst hm; exact hK
  | hopf _ _ ih₁ ih₂ =>
    intro K hm; rcases List.mem_append.1 hm with h | h
    exacts [ih₁ K h, ih₂ K h]
  | thread _ _ ih₁ ih₂ =>
    intro K hm; rcases List.mem_append.1 hm with h | h
    exacts [ih₁ K h, ih₂ K h]

/-- The knots covered by the theorem: components of produced links and the two descendants. -/
def Covered (K : KnotType) : Prop :=
  (∃ L, Produced L ∧ K ∈ L) ∨ K = .figureEight ∨ K = .threeTwist

/-- **`thm:embeddability-closure`.** (1) Every covered knot has genus `≤ 4`. (2)–(3) If every knot
of genus `≤ 4` has a localized knot structure (`Localized`, any predicate), every covered knot
has one. -/
theorem embeddability_closure_block :
    (∀ K, Covered K → genus K ≤ 4) ∧
    (∀ Localized : KnotType → Prop, (∀ K, genus K ≤ 4 → Localized K) →
      ∀ K, Covered K → Localized K) := by
  have h1 : ∀ K, Covered K → genus K ≤ 4 := by
    rintro K (⟨L, hL, hK⟩ | rfl | rfl)
    · exact generators_genus K (produced_components hL K hK)
    · decide
    · decide
  exact ⟨h1, fun _ hloc K hK => hloc K (h1 K hK)⟩

/-- The hypotheses are not vacuous: a produced link with two linked components. -/
theorem produced_example : Produced [.torus 2 3, .torus 3 5] :=
  .hopf (.gen (by decide)) (.gen (by decide))

end QOU.BringsSurface.EmbeddabilityClosure
