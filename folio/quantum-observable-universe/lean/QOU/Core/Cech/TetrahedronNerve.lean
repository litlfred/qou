import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Abel
import Mathlib.Data.Fintype.Fin

/-!
# The boundary of a tetrahedron: nerve combinatorics

Finite combinatorics on the index set `Fin 4` used by the Čech computation of `H²`
for a cover with the nerve of the boundary of a tetrahedron.

* `AllDistinct i j k l`: the four indices are pairwise distinct.
* `tet_coboundary`: a function `V : Fin 4 → Fin 4 → Fin 4 → A` into an additive
  commutative group that satisfies the cocycle identity on every quadruple that is
  not all-distinct and whose alternating face sum vanishes is the coboundary
  `V i j k = V 0 i j + V 0 j k − V 0 i k`.
* `tri`, `tri_cocycle`: the oriented incidence with the face `{1,2,3}` is such a
  cocycle; `cover_of_allDistinct`.

Extracted from `QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron` by the
per-theorem transcendental strangler (owner 2026-12-04, bean `qou-tnz4`). Names and
namespace (`CentralExtension.Cech`) are unchanged.

No `sorry`, no axiom, no empirical input.
-/

namespace CentralExtension.Cech

/-- The four indices are pairwise distinct. -/
def AllDistinct (i j k l : Fin 4) : Prop := i ≠ j ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l ∧ k ≠ l
instance (i j k l : Fin 4) : Decidable (AllDistinct i j k l) := by unfold AllDistinct; infer_instance

theorem tet_coboundary {A : Type*} [AddCommGroup A] (V : Fin 4 → Fin 4 → Fin 4 → A)
    (hc : ∀ i j k l, ¬ AllDistinct i j k l → V i j k + V i k l = V j k l + V i j l)
    (hd : V 1 2 3 - V 0 2 3 + V 0 1 3 - V 0 1 2 = 0) (i j k : Fin 4) :
    V i j k = V 0 i j + V 0 j k - V 0 i k := by
  have hA : ∀ i j k, ¬ AllDistinct 0 i j k → V i j k = V 0 i j + V 0 j k - V 0 i k :=
    fun i j k h => eq_sub_iff_add_eq.2 (hc 0 i j k h).symm
  have cyc : ∀ a b c, ¬ AllDistinct a b c a → ¬ AllDistinct 0 a c a → ¬ AllDistinct 0 a b a →
      V a b c = V 0 a b + V 0 b c - V 0 a c → V b c a = V 0 b c + V 0 c a - V 0 b a :=
    fun a b c h1 h2 h3 hp => by
      linear_combination (norm := abel) hp + hA a c a h2 - hA a b a h3 - hc a b c a h1
  have swp : ∀ a b c, ¬ AllDistinct a b c b → ¬ AllDistinct 0 b c b → ¬ AllDistinct 0 a b b →
      V a b c = V 0 a b + V 0 b c - V 0 a c → V a c b = V 0 a c + V 0 c b - V 0 a b :=
    fun a b c h1 h2 h3 hp => by
      linear_combination (norm := abel) hc a b c b h1 + hA b c b h2 + hA a b b h3 - hp
  have h123 : V 1 2 3 = V 0 1 2 + V 0 2 3 - V 0 1 3 := by linear_combination (norm := abel) hd
  have h231 := cyc 1 2 3 (by decide) (by decide) (by decide) h123
  have h312 := cyc 2 3 1 (by decide) (by decide) (by decide) h231
  have h132 := swp 1 2 3 (by decide) (by decide) (by decide) h123
  have h321 := cyc 1 3 2 (by decide) (by decide) (by decide) h132
  have h213 := cyc 3 2 1 (by decide) (by decide) (by decide) h321
  by_cases h : AllDistinct 0 i j k
  · fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [AllDistinct] at h ⊢ <;> assumption
  · exact hA i j k h

/-- The oriented incidence of the triple `(i,j,k)` with the face `{1,2,3}`. -/
def tri (i j k : Fin 4) : ℤ :=
  if (i, j, k) = (1, 2, 3) ∨ (i, j, k) = (2, 3, 1) ∨ (i, j, k) = (3, 1, 2) then 1
  else if (i, j, k) = (1, 3, 2) ∨ (i, j, k) = (3, 2, 1) ∨ (i, j, k) = (2, 1, 3) then -1
  else 0

theorem tri_cocycle : ∀ i j k l : Fin 4, ¬ AllDistinct i j k l →
    tri i j k + tri i k l = tri j k l + tri i j l := by decide

theorem cover_of_allDistinct : ∀ i j k l : Fin 4, AllDistinct i j k l →
    ∀ m : Fin 4, m = i ∨ m = j ∨ m = k ∨ m = l := by decide

end CentralExtension.Cech
