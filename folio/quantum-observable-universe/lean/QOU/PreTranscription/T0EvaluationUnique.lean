import QOU.PreTranscription.T0EvaluationPresheaf

/-!
# Restriction must be evaluation

`T0EvaluationPresheaf` builds restriction by evaluation: keep the events in the
smaller stage, and multiply the scalar by the value of the events removed. This
file proves that it is the only choice, in two forms.

* `resEval_unique`: over cancellative scalars, any map on sections that keeps the
  events in `a` (first component = deletion) and preserves the total scalar is
  restriction by evaluation. No monoid-hom or presheaf hypothesis is used.
* `deletion_preserves_total_iff`: plain deletion, which keeps the scalar unchanged,
  preserves the total scalar of every section over `b` exactly when every event of
  `b` outside `a` evaluates to `1`.

The second is the scalar form of
`T0RelationQuotientPresheaf.deletionStable_loop_forces_trivial`: a loop that is
worth `δ` can be dropped without trace only if `δ = 1`.
-/

universe u v

namespace QOU.PreTranscription.T0EvaluationUnique

open QOU.PreTranscription.T0EventMultisetPresheaf
open QOU.PreTranscription.T0EvaluationPresheaf

attribute [local instance 10000] Classical.propDecidable

variable {E : Type u} {M : Type v}

/-- **Evaluation is the unique total-preserving restriction.** Over cancellative
scalars, a map on sections that keeps the events in `a` and preserves the total
scalar agrees with restriction by evaluation. -/
theorem resEval_unique [CancelCommMonoid M] (ev : E → M) {a b : Set E} (h : a ≤ b)
    (r : Sec (M := M) b → Sec (M := M) a)
    (hfst : ∀ x, (r x).1 = resHom h x.1)
    (htot : ∀ x, total ev (r x) = total ev x) :
    ∀ x, r x = resEval ev h x := by
  intro x
  refine Prod.ext (hfst x) ?_
  have hevs : evs (r x) = del a (evs x) := by
    show (Multiplicative.toAdd (r x).1).1 = _
    rw [hfst x]; rfl
  have h1 := htot x
  rw [← total_res ev h x] at h1
  unfold total at h1
  rw [hevs, resEval_fst] at h1
  exact mul_right_cancel h1

/-- **Plain deletion preserves totals iff removed events are worth `1`.** Keeping
the scalar unchanged while deleting the events outside `a` preserves the total
scalar of every section over `b` exactly when each event of `b` outside `a`
evaluates to `1`. -/
theorem deletion_preserves_total_iff [CancelCommMonoid M] (ev : E → M)
    {a b : Set E} (h : a ≤ b) :
    (∀ x : Sec (M := M) b, total ev ((resHom h x.1, x.2) : Sec (M := M) a) = total ev x)
      ↔ ∀ e ∈ b, e ∉ a → ev e = 1 := by
  constructor
  · intro hall e heb hea
    have hmem : ({e} : Multiset E) ∈ stage b := by
      intro y hy; rw [Multiset.mem_singleton.mp hy]; exact heb
    have h1 := hall (Multiplicative.ofAdd ⟨{e}, hmem⟩, 1)
    have hdel : del a ({e} : Multiset E) = 0 := by
      simp [del, Multiset.filter_singleton, hea]
    have hl : total ev ((resHom h (Multiplicative.ofAdd ⟨{e}, hmem⟩), (1 : M)) :
        Sec (M := M) a) = 1 := by
      show 1 * evm ev (del a {e}) = 1
      rw [hdel, evm_zero, one_mul]
    have hr : total ev ((Multiplicative.ofAdd ⟨{e}, hmem⟩, (1 : M)) : Sec (M := M) b)
        = ev e := by
      show 1 * evm ev {e} = ev e
      simp [evm]
    rw [hl, hr] at h1
    exact h1.symm
  · intro hall x
    have hout : evm ev (out a (evs x)) = 1 := by
      unfold evm
      apply Multiset.prod_eq_one
      intro y hy
      obtain ⟨z, hz, rfl⟩ := Multiset.mem_map.mp hy
      have hz' := Multiset.mem_filter.mp hz
      exact hall z ((Multiplicative.toAdd x.1).2 z hz'.1) hz'.2
    have key := total_res ev h x
    unfold total at key ⊢
    rw [resEval_snd, resEval_fst, hout, mul_one] at key
    exact key
