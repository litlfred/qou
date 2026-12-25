/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollAngular
import BraidKnotOctonion.Topology.PL.Braiding.BridgeRotate
import QOU.Transcendental.BraidKnotOctonion.Braiding.UnrollPassIsotopy

set_option autoImplicit false

/-!
# Angular isotopy gives Δ-equivalent closures

Let `d t` and `D t`, `t ∈ [0, 1]`, be the directions and projective data of angular closed
braids with `M` vertices per pass and strand permutation `σ`, moving continuously in `t`, and
good at every `t`: positive data, directions turning positively, disjoint sectors,
slab-distinct strands. Then the closures at `t = 0` and `t = 1` are Δ-equivalent.

## Why

Only the vertices `k < M` enter a closure (`Bridge.deltaEquiv_passClosure_of_lt`), and there
the data are positive, so the vertices `angVert (d t) (D t) p k` move continuously (cut off to
`0` at `k ≥ M`). The passes never meet at any `t` (`angVert_passInjective`), and pass isotopy
(`deltaEquiv_passClosure_of_isotopy`) joins the ends.

## What is a THEOREM here

* `Bridge.deltaEquiv_angVert_of_isotopy` — **angular isotopy: the closures of the ends of a
  continuous family of good angular closed braids are Δ-equivalent.**

Archimedean step: T3 Bridge.deltaEquiv_angVert_of_isotopy

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace Bridge

variable {n : ℕ}

/-- **Angular isotopy.** -/
theorem deltaEquiv_angVert_of_isotopy (M : ℕ) (hM : 3 ≤ M) (σ : Equiv.Perm (Fin n))
    (d : unitInterval → ℕ → ℝ × ℝ) (D : unitInterval → Fin n → ℕ → ℝ × ℝ)
    (hd : ∀ k, Continuous fun t => d t k) (hD : ∀ p k, Continuous fun t => D t p k)
    (hY : ∀ t p k, k < M → 0 < (D t p k).1)
    (hdet : ∀ t k, k < M → 0 < det2 (d t k) (angDirNext M (d t) k))
    (hsec : ∀ t, SectorsDisjoint M (d t)) (hslab : ∀ t, SlabDistinct M σ (D t)) :
    DeltaEquiv
      (passClosure M σ (angVert (d 0) (D 0)) hM
        (angVert_passInjective M σ (d 0) (D 0) (hY 0) (hdet 0) (hsec 0) (hslab 0)))
      (passClosure M σ (angVert (d 1) (D 1)) hM
        (angVert_passInjective M σ (d 1) (D 1) (hY 1) (hdet 1) (hsec 1) (hslab 1))) := by
  have hA : ∀ t, PassInjective M σ (angVert (d t) (D t)) := fun t =>
    angVert_passInjective M σ (d t) (D t) (hY t) (hdet t) (hsec t) (hslab t)
  let W : unitInterval → Fin n → ℕ → Fin 3 → ℝ := fun t p k =>
    if k < M then angVert (d t) (D t) p k else 0
  have hWA : ∀ t p k, k < M → angVert (d t) (D t) p k = W t p k := fun t p k hk => by
    simp only [W, if_pos hk]
  have hW : ∀ t, PassInjective M σ (W t) := fun t =>
    passInjective_of_lt M (by omega) σ (hWA t) (hA t)
  have hcont : ∀ p k, Continuous fun t => W t p k := by
    intro p k
    by_cases hk : k < M
    · simp only [W, if_pos hk]
      have hinv : Continuous fun t => (D t p k).1⁻¹ :=
        (hD p k).fst.inv₀ fun t => (hY t p k hk).ne'
      refine continuous_pi fun i => ?_
      fin_cases i
      · exact hinv.mul (hd k).fst
      · exact hinv.mul (hd k).snd
      · exact hinv.mul (hD p k).snd
    · simp only [W, if_neg hk]; exact continuous_const
  exact (deltaEquiv_passClosure_of_lt M hM σ (hWA 0) (hA 0) (hW 0)).trans _ _ _
    ((deltaEquiv_passClosure_of_isotopy M hM σ W hcont hW).trans _ _ _
      (deltaEquiv_passClosure_of_lt M hM σ (fun p k hk => (hWA 1 p k hk).symm) (hW 1) (hA 1)))

end Bridge

end QOU.MathlibExt.PL
