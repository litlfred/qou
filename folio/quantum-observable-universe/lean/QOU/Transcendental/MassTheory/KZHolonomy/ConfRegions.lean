import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# Star-shaped regions of `Conf_{m+1}(ℂ)` around the half-turns

For a permutation `τ` and a position `j`, `region τ j` is the set of configurations `z` such that

* the real parts `re z(τ 0), …, re z(τ m)` are strictly increasing, except possibly between the
  two positions `j, j+1`; and
* the difference `z(τ j) − z(τ (j+1))` avoids the closed ray `i·[0, ∞)`.

It is open, lies in `Conf_{m+1}(ℂ)`, and is star-shaped about the midpoint of the half-turn
`γ_j ∘ τ⁻¹`, so it is simply connected.  It contains the whole half-turn `γ_j ∘ τ⁻¹`, which runs
from `p_{τ⁻¹}` to `p_{s_j τ⁻¹}`.

Every configuration `z` has a unique *lexicographic order* `σ_z`: the permutation for which
`k ↦ (re z(σ k), im z(σ k))` is strictly increasing in the lexicographic order
(`lexSorted`).  A configuration in `region τ j` is lexicographically sorted by `τ` or by `τ s_j`
(`lexSorted_of_mem_region`), and a configuration whose real parts are strictly sorted by `σ` lies in
`region σ j` and `region (σ s_j) j` for every `j` (`mem_region_of_reSorted`).

The permutation lemma `swap_lt_swap` lives in `QOU.Core.KZConfRegionsOrder`; the configuration
geometry over `ℂ` (real-part order, slits, star-convexity) stays here.

Archimedean step: T3 `isClosed_slit`. The remaining 12 statement(s) of this file are one per module in the `ConfRegions/` chain; import `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion` for all of them.

-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex


variable {m : ℕ}


/-- The closed ray `i·[0, ∞)`. -/
def slit : Set ℂ := {w | w.re = 0 ∧ 0 ≤ w.im}

lemma isClosed_slit : IsClosed slit :=
  (isClosed_eq continuous_re continuous_const).inter (isClosed_le continuous_const continuous_im)

lemma zero_mem_slit : (0 : ℂ) ∈ slit := by simp [slit]


/-- The region around the half-turn at positions `j, j+1` of the order `τ`. -/
def region (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) : Set (Fin (m + 1) → ℂ) :=
  {z | (∀ k l : Fin (m + 1), k < l → ¬ (k = j.castSucc ∧ l = j.succ) →
      (z (τ k)).re < (z (τ l)).re) ∧
    z (τ j.castSucc) - z (τ j.succ) ∉ slit}

/-- The lexicographic key `(re, im)` of a point. -/
def lexKey (z : Fin (m + 1) → ℂ) (k : Fin (m + 1)) : ℝ ×ₗ ℝ := toLex ((z k).re, (z k).im)


lemma lexKey_lt_iff (z : Fin (m + 1) → ℂ) (k l : Fin (m + 1)) :
    lexKey z k < lexKey z l ↔
      (z k).re < (z l).re ∨ ((z k).re = (z l).re ∧ (z k).im < (z l).im) :=
  Prod.Lex.toLex_lt_toLex


/-- `σ` sorts `z` lexicographically. -/
def LexSorted (z : Fin (m + 1) → ℂ) (σ : Equiv.Perm (Fin (m + 1))) : Prop :=
  StrictMono (lexKey z ∘ σ)


lemma lexKey_injective {z : Fin (m + 1) → ℂ} (hz : z ∈ confSet (m + 1)) :
    Function.Injective (lexKey z) := by
  intro k l h
  apply hz
  have h' := congrArg ofLex h
  simp only [lexKey, ofLex_toLex, Prod.mk.injEq] at h'
  exact Complex.ext h'.1 h'.2


lemma exists_lexSorted {z : Fin (m + 1) → ℂ} (hz : z ∈ confSet (m + 1)) :
    ∃ σ, LexSorted z σ :=
  ⟨Tuple.sort (lexKey z),
    (Tuple.monotone_sort _).strictMono_of_injective
      ((lexKey_injective hz).comp (Tuple.sort _).injective)⟩


lemma lexSorted_unique {z : Fin (m + 1) → ℂ} {σ σ' : Equiv.Perm (Fin (m + 1))} (h : LexSorted z σ) (h' : LexSorted z σ') : σ = σ' := by
  set π := σ⁻¹ * σ' with hπ
  have hmono : StrictMono π := by
    intro a b hab
    have := h' hab
    have e : ∀ x, σ' x = σ (π x) := fun x => by simp [hπ]
    simp only [Function.comp_apply, e] at this
    exact h.lt_iff_lt.1 this
  have hid : (π : Fin (m + 1) → Fin (m + 1)) = id :=
    (hmono.range_inj strictMono_id).1 (by simp [π.surjective.range_eq])
  have : π = 1 := Equiv.ext fun x => congrFun hid x
  rw [hπ, inv_mul_eq_one] at this
  exact this


/-- `σ` sorts the real parts of `z` strictly. -/
def ReSorted (z : Fin (m + 1) → ℂ) (σ : Equiv.Perm (Fin (m + 1))) : Prop :=
  StrictMono fun k => (z (σ k)).re


lemma ReSorted.lexSorted {z : Fin (m + 1) → ℂ} {σ : Equiv.Perm (Fin (m + 1))}
    (h : ReSorted z σ) : LexSorted z σ := fun _ _ hab =>
  (lexKey_lt_iff _ _ _).2 (Or.inl (h hab))


lemma reSorted_basePt (σ : Equiv.Perm (Fin (m + 1))) : ReSorted (basePt σ⁻¹) σ := by
  intro a b hab
  simp only [basePt, Equiv.Perm.coe_inv, Equiv.symm_apply_apply, natCast_re]
  exact_mod_cast hab



end KZHolonomy
