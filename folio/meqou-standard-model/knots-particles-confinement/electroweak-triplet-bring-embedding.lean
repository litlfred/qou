import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic

/-!
# QOU.ParticleInteractions.electroweak_triplet_bring_embedding — `prop:electroweak-triplet-bring-embedding`

The genera of the canonical Seifert surfaces of the even-twist 2-component torus links
`T(2,4), T(2,6), T(2,8)` (closures of `σ₁^{2k} ∈ B₂`, `k = 2, 3, 4`), derived from the braid.

Seifert's algorithm on the closure of a braid with `s` strands and `c` crossings builds a
surface from `s` discs (one per Seifert circle) and `c` bands (one per crossing), so its Euler
characteristic is `χ = s - c` (`seifertEuler`). A connected orientable surface of genus `g`
with `μ` boundary circles has `χ = 2 - 2g - μ`, and `μ` is the number of components of the
closure: the number of cycles of the braid's permutation, fixed points included
(`closureComponents`). The genus is the solution `g` of `χ = 2 - 2g - μ` (`IsSeifertGenus`);
it is not defined as `k - 1`, it is computed to be `k - 1` (`isSeifertGenus_iff`).

The co-embedding in the genus-4 fibre of Bring's surface (`meqou-geometry-and-mass:prop:torus-knot-generators`)
and the Hoefsmit idempotent decomposition (`thm:hoefsmit-ew-cell-content`) are separate
results and are not part of this file; `4 = g(Σ₄)` enters only as a number to compare with.

LaTeX label: `prop:electroweak-triplet-bring-embedding`.

## References

- [leitner2026] particle-interactions/electroweak-triplet-bring-embedding
- [seifert1935] Seifert's algorithm
-/

namespace QOU.ParticleInteractions

/-- The permutation of the 2-strand braid `σ₁^c`: the transposition, `c` times. -/
def twoStrandPerm (c : ℕ) : Equiv.Perm (Fin 2) := (Equiv.swap 0 1) ^ c

/-- The number of components of the closure of a braid with permutation `p`: one per cycle of
    `p`, counting fixed points (`cycleType` lists only the cycles of length `≥ 2`). -/
def closureComponents {n : ℕ} (p : Equiv.Perm (Fin n)) : ℕ :=
  (Finset.univ.filter (fun i => p i = i)).card + p.cycleType.card

/-- Euler characteristic of the Seifert-algorithm surface of a closed braid with `s` strands
    and `c` crossings: `s` discs and `c` bands. -/
def seifertEuler (s c : ℕ) : ℤ := (s : ℤ) - c

/-- `g` is the genus of the Seifert-algorithm surface of the closure of `σ₁^c ∈ B₂`:
    `χ = 2 - 2g - μ`, with `μ` the number of boundary components. -/
def IsSeifertGenus (c : ℕ) (g : ℤ) : Prop :=
  seifertEuler 2 c = 2 - 2 * g - (closureComponents (twoStrandPerm c) : ℤ)

/-- The closure of `σ₁^{2k}` has two components: `σ₁^{2k}` induces the identity permutation. -/
theorem closureComponents_even (k : ℕ) : closureComponents (twoStrandPerm (2 * k)) = 2 := by
  have h1 : twoStrandPerm (2 * k) = 1 := by
    unfold twoStrandPerm
    rw [pow_mul, sq, Equiv.swap_mul_self, one_pow]
  rw [h1]
  simp [closureComponents]

/-- **The genus of the canonical Seifert surface of `T(2, 2k)` is `k - 1`.** -/
theorem isSeifertGenus_iff (k : ℕ) (g : ℤ) : IsSeifertGenus (2 * k) g ↔ g = (k : ℤ) - 1 := by
  unfold IsSeifertGenus seifertEuler
  rw [closureComponents_even]
  push_cast
  omega

/-- **Enumeration.** Among the even-twist links `T(2, 2k)`, the canonical genus lies in
    `{1, 2, 3}` exactly for `k ∈ {2, 3, 4}`. -/
theorem ew_enumeration (k : ℕ) (g : ℤ) (hg : IsSeifertGenus (2 * k) g) :
    (1 ≤ g ∧ g ≤ 3) ↔ (k = 2 ∨ k = 3 ∨ k = 4) := by
  rw [isSeifertGenus_iff] at hg
  subst hg
  omega

/-- **Monotonicity.** More twists give a strictly larger canonical genus. -/
theorem isSeifertGenus_strictMono {k k' : ℕ} {g g' : ℤ} (hk : k < k')
    (hg : IsSeifertGenus (2 * k) g) (hg' : IsSeifertGenus (2 * k') g') : g < g' := by
  rw [isSeifertGenus_iff] at hg hg'
  subst hg hg'
  omega

/-- **Proposition — the electroweak triplet's genera.** The canonical Seifert surfaces of
    `T(2,4), T(2,6), T(2,8)` have genera exactly `1, 2, 3`; these increase strictly and are at
    most `4 = g(Σ₄)`; and `k ∈ {2, 3, 4}` are the only even twists with genus in `{1, 2, 3}`. -/
theorem electroweak_triplet_bring_embedding :
    (∀ g, IsSeifertGenus 4 g ↔ g = 1) ∧
    (∀ g, IsSeifertGenus 6 g ↔ g = 2) ∧
    (∀ g, IsSeifertGenus 8 g ↔ g = 3) ∧
    (∀ g₂ g₃ g₄, IsSeifertGenus 4 g₂ → IsSeifertGenus 6 g₃ → IsSeifertGenus 8 g₄ →
      g₂ < g₃ ∧ g₃ < g₄ ∧ g₄ ≤ 4) ∧
    (∀ (k : ℕ) (g : ℤ), IsSeifertGenus (2 * k) g →
      ((1 ≤ g ∧ g ≤ 3) ↔ (k = 2 ∨ k = 3 ∨ k = 4))) := by
  refine ⟨fun g => ?_, fun g => ?_, fun g => ?_, ?_, ew_enumeration⟩
  · simpa using isSeifertGenus_iff 2 g
  · simpa using isSeifertGenus_iff 3 g
  · have := isSeifertGenus_iff 4 g
    norm_num at this
    exact this
  · intro g₂ g₃ g₄ h₂ h₃ h₄
    have e₂ := (isSeifertGenus_iff 2 g₂).mp h₂
    have e₃ := (isSeifertGenus_iff 3 g₃).mp h₃
    have e₄ := (isSeifertGenus_iff 4 g₄).mp h₄
    push_cast at e₂ e₃ e₄
    omega

end QOU.ParticleInteractions
