import Mathlib.Tactic

/-!
# QOU.Torsion.KnotParticleGeneration

Lean side of `def:knot-particle-generation`. The torus-knot generators are the torus knots
`T(m, n)` with `gcd(m, n) = 1` and `2 ≤ m < n` whose Seifert genus `(m - 1)(n - 1) / 2` is at
most `4`, the genus of Bring's surface. This is the rule of `prop:torus-knot-generators`
(`QOU.Torsion.torus_knot_generators`), restated here because that file is not in the `QOU`
library. The narrative proof of that proposition shows that the bound decides whether a Seifert surface of smallest genus embeds
in Bring's surface. The list does not generate the particles, which are words in strands.

`isTorusKnotGenerator_iff` proves that there are exactly six. The number of linking operations
is still carried as a field of the context class.
-/

namespace QOU.Torsion

/-- `T(m, n)` is a torus-knot generator: coprime indices `2 ≤ m < n`, and Seifert genus
    `(m - 1)(n - 1) / 2` at most `4`. -/
-- Ref: [leitner2026] def:knot-particle-generation
def IsTorusKnotGenerator (m n : ℕ) : Prop :=
  Nat.Coprime m n ∧ 2 ≤ m ∧ m < n ∧ (m - 1) * (n - 1) / 2 ≤ 4

/-- The genus bound admits exactly six torus knots. -/
-- Ref: [leitner2026] prop:torus-knot-generators
theorem isTorusKnotGenerator_iff (m n : ℕ) :
    IsTorusKnotGenerator m n ↔
      (m, n) ∈ ({(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)} : Finset (ℕ × ℕ)) := by
  constructor
  · rintro ⟨hc, hm, hmn, hg⟩
    have h1 : n - 1 ≤ (m - 1) * (n - 1) := Nat.le_mul_of_pos_left _ (by omega)
    have hn : n ≤ 10 := by omega
    have hm' : m ≤ 9 := by omega
    interval_cases m <;> interval_cases n <;> revert hc hg <;> decide
  · intro h
    simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      (unfold IsTorusKnotGenerator; decide)

/-- Abstract context for the `KnotParticleGeneration` claim — manuscript-themed
    typed fields below; `holds` carries the residual `Prop` claim. -/
class KnotParticleGenerationContext where
  /-- The topological-link / knot type. -/
  Link : Type
  /-- Predicate: knot `K` is a torus-knot generator `T_{m,n}` with
      `gcd(m, n) = 1`. -/
  is_torus_generator : Link → ℕ → ℕ → Prop
  /-- Number of linking operations on the exceptional divisor /
      color-tube fibration. -/
  n_linking_ops : ℕ
  /-- Abstract switch of the context. It is not a claim of the page. -/
  particle_spectrum_generated : Prop
  /-- The switch is on. -/
  generation_active : particle_spectrum_generated
  /-- Manuscript identity: there are exactly 2 linking operations,
      and every torus-knot generator has coprime indices. -/
  impl_knot_particle_generation :
    particle_spectrum_generated →
    n_linking_ops = 2 ∧
    ∀ (K : Link) (m n : ℕ), is_torus_generator K m n → Nat.Coprime m n

/-- **`def:knot-particle-generation`.** There are two linking operations (carried by the
    context class), and the torus-knot generators are exactly the six pairs of genus at most
    `4` (proved). -/
-- Ref: [leitner2026] def:knot-particle-generation
theorem KnotParticleGeneration [ctx : KnotParticleGenerationContext] :
    ctx.n_linking_ops = 2 ∧
    ∀ m n : ℕ, IsTorusKnotGenerator m n ↔
      (m, n) ∈ ({(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)} : Finset (ℕ × ℕ)) :=
  ⟨(ctx.impl_knot_particle_generation ctx.generation_active).1, isTorusKnotGenerator_iff⟩

end QOU.Torsion
