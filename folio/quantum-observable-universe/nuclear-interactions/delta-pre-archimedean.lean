import QOU.Confinement.delta_pre_archimedean
import QOU.Transcendental.Confinement.DeltaPreArchimedeanLi2qTower

/-!
Sibling Lean file for [`prop:delta-pre-archimedean`](delta-pre-archimedean.md).

Algebraic half, in
[`QOU.Confinement.delta_pre_archimedean`](../lean/QOU/Confinement/delta_pre_archimedean.lean)
(namespace `QOU.ParticleInteractions`, over a generic ring / additive group):
`FibreFold`, `fold_commutes_sub` (a fold commutes with the delta, the `lean.ref` of
`delta-pre-archimedean.ts`) and `map_sub_iff_map_add` (a map commutes with every
subtraction iff it is additive) with its contrapositive
`exists_map_sub_ne_of_not_additive`.

Archimedean half, behind the transcendental boundary in
[`QOU.Transcendental.Confinement.DeltaPreArchimedeanLi2qTower`](../lean/QOU/Transcendental/Confinement/DeltaPreArchimedeanLi2qTower.lean):
`li2q_tower_not_additive` — for real `q > 0`, `q ≠ 1`, the `Li₂^q` tower
`τ(z) = Σ zⁿ/(n [n]_q)` satisfies `τ(1/4 + 1/4) ≠ τ(1/4) + τ(1/4)` and so does not commute
with every subtraction.

This sibling re-exports both so the content-pipeline validator (which requires a sibling
`.lean` next to the `.ts`/`.md`) is satisfied.

-- Ref: [leitner2026] prop:delta-pre-archimedean — content block
-/

open QOU.ParticleInteractions in
example {G H : Type*} [AddGroup G] [AddGroup H] (f : G → H) :
    (∀ a b, f (a - b) = f a - f b) ↔ (∀ a b, f (a + b) = f a + f b) :=
  map_sub_iff_map_add f

open QOU.ParticleInteractions in
example (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) :
    let τ : ℝ → ℝ := fun z => ∑' n : ℕ, z ^ n / ((n : ℝ) * QOU.BraidKnot.symQInt q n)
    τ (1 / 4 + 1 / 4) ≠ τ (1 / 4) + τ (1 / 4) :=
  (li2q_tower_not_additive q hq hq1 _ (fun _ => rfl)).1
