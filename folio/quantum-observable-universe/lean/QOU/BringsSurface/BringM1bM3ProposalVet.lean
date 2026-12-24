import QOU.BringsSurface.BringRegularMap
import Mathlib.GroupTheory.SpecificGroups.Alternating

/-!
# `QOU.BringsSurface.BringM1bM3ProposalVet` — two exact checks on an external M1b / M3 proposal

Issue #10929. Audit `docs/audits/2026-12-03-bring-m1b-m3-proposal-vet.md`; exact probe
`computations/probes/bring_m1b_m3_vet/bring_m1b_m3_vet_probe.py`.

1. **The Euclidean signature `(0; 3,3,3)` is excluded by parity** (`not_generate_of_pow_three`).
   An element of a permutation group with `x ^ 3 = 1` is even, so two such elements lie in the
   alternating group and do not generate `S₅`. This is one of the four branched Euclidean cases
   that `S5StrongSymmetricGenus.s5_least_genus_four` keeps as the hypothesis `hEuc`. The other
   three, `(2,3,6)`, `(2,4,4)`, `(2,2,2,2)`, are checked by the probe and stay outside Lean.
   Linking a generating vector to an actual `S₅`-surface still needs Riemann's existence
   theorem, which Mathlib lacks; nothing here removes `hEuc` from that theorem.

2. **A uniform dart weight on Bring's map is trivial** (`invariant_dart_weight_trivial`). Give
   every dart of the regular map `{5,4}` a transport `w g` in a group `M`. If `w` is invariant
   under the `S₅` action (left multiplication), the reverse dart carries the inverse transport,
   and the transport round every face is `1`, then `w = 1`. So a constant "`q` per dart"
   deformation of the boundary is `S₅`-equivariant and flat only at `q = 1`. The probe proves
   the stronger, non-uniform statement numerically: the coinvariants `H₁(X; ℤ)_{S₅}` vanish, so
   every `S₅`-invariant rank-1 local system on Bring's surface is trivial.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.BringM1bM3ProposalVet

open Equiv QOU.BringRegularMap

/-- An element of order dividing 3 in a permutation group is even. -/
theorem sign_eq_one_of_pow_three {α : Type*} [Fintype α] [DecidableEq α] (x : Perm α)
    (hx : x ^ 3 = 1) : Perm.sign x = 1 := by
  have h := congrArg Perm.sign hx
  rw [map_pow, map_one] at h
  rcases Int.units_eq_one_or (Perm.sign x) with h1 | h1
  · exact h1
  · rw [h1] at h
    exact absurd h (by decide)

/-- **`(0; 3,3,3)` is excluded.** Two permutations of `Fin 5` with cube `1` do not generate
`S₅`: both lie in the alternating group, which does not contain the transposition `(0 1)`. -/
theorem not_generate_of_pow_three (x y : Perm (Fin 5)) (hx : x ^ 3 = 1) (hy : y ^ 3 = 1) :
    Subgroup.closure ({x, y} : Set (Perm (Fin 5))) ≠ ⊤ := by
  intro htop
  have hle : Subgroup.closure ({x, y} : Set (Perm (Fin 5))) ≤ alternatingGroup (Fin 5) := by
    rw [Subgroup.closure_le]
    intro g hg
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hg
    rcases hg with rfl | rfl
    · exact (Perm.mem_alternatingGroup).mpr (sign_eq_one_of_pow_three _ hx)
    · exact (Perm.mem_alternatingGroup).mpr (sign_eq_one_of_pow_three _ hy)
  have hmem : (swap (0 : Fin 5) 1) ∈ alternatingGroup (Fin 5) :=
    hle (htop ▸ Subgroup.mem_top _)
  rw [Perm.mem_alternatingGroup, Perm.sign_swap (by decide)] at hmem
  exact absurd hmem (by decide)

/-- Face rotation of Bring's map, `F = A·S`, as in `BringH1Standard`. -/
def F : Perm (Fin 5) := A * S

/-- **A uniform, `S₅`-invariant, flat dart transport on Bring's map is trivial.**

`hinv`: invariance under the `S₅` action on darts (left multiplication).
`hrev`: the dart `g * A` is the dart `g` reversed, so it carries the inverse transport.
`hflat`: the five darts `g, gF, …, gF⁴` bound a face; the transport round it is `1`.

Then every dart carries `1`. In particular no constant weight `q ≠ 1` defines an
`S₅`-equivariant boundary with `∂² = 0`. -/
theorem invariant_dart_weight_trivial {M : Type*} [Group M] (w : Perm (Fin 5) → M)
    (hinv : ∀ h g : Perm (Fin 5), w (h * g) = w g)
    (hrev : ∀ g : Perm (Fin 5), w (g * A) = (w g)⁻¹)
    (hflat : ∀ g : Perm (Fin 5),
      w g * w (g * F) * w (g * F * F) * w (g * F * F * F) * w (g * F * F * F * F) = 1) :
    ∀ g : Perm (Fin 5), w g = 1 := by
  have hconst : ∀ g : Perm (Fin 5), w g = w 1 := fun g => by
    simpa using hinv g 1
  have hsq : w 1 * w 1 = 1 := by
    have h := hrev 1
    rw [hconst (1 * A)] at h
    rw [mul_eq_one_iff_eq_inv]
    exact h
  have h5 := hflat 1
  simp only [hconst (1 * F), hconst (1 * F * F), hconst (1 * F * F * F),
    hconst (1 * F * F * F * F)] at h5
  intro g
  rw [hconst g]
  calc w 1 = (w 1 * w 1 * w 1 * w 1 * w 1) * (w 1 * w 1)⁻¹ * (w 1 * w 1)⁻¹ := by group
    _ = 1 := by rw [h5, hsq]; group

end QOU.BringsSurface.BringM1bM3ProposalVet
