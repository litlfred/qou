/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas

/-!
# Dense Complement of Countable Subsets of `ℂ`

Baire-category countability helper (`dense_compl_of_countable`), separated from continuous
extension and complex-exponential pole-lattice specializations
(`QOU/Transcendental/MathlibExt/PeriodicDenseReal.lean`).

TODO upstream: `Mathlib.Topology.Baire.Lemmas` — `Set.Countable.dense_compl` on perfect Baire spaces.
-/

set_option autoImplicit false

namespace PeriodicDense

/-- **A countable subset of `ℂ` has dense complement.** `sᶜ = ⋂_{x ∈ s} {x}ᶜ`, a countable
intersection of dense open sets in a Baire space without isolated points. -/
theorem dense_compl_of_countable {s : Set ℂ} (hs : s.Countable) : Dense sᶜ := by
  have hset : sᶜ = ⋂ x ∈ s, ({x}ᶜ : Set ℂ) := by
    ext y
    simp only [Set.mem_compl_iff, Set.mem_iInter, Set.mem_singleton_iff]
    constructor
    · intro hy x hx; rintro rfl; exact hy hx
    · intro h hy; exact h y hy rfl
  rw [hset]
  exact dense_biInter_of_isOpen (fun x _ => isOpen_compl_singleton) hs
    (fun x _ => dense_compl_singleton x)

end PeriodicDense
