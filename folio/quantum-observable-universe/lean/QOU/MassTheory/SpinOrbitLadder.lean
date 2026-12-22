import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# The spin-orbit ladder and the single-ribbon reading

LaTeX: `\label{prop:spin-orbit-ladder-ribbon-exclusion}`

Three exact facts about oscillator level filling with an orbit-orbit term
`D l(l+1)` and a spin-orbit term `C l·s`.

* **Closures.** Shell `N` of the three-dimensional oscillator, with spin ½,
  holds `(N+1)(N+2)` states, so the closures `2, 8, 20, 40, 70, …` are
  `hoClosure N`, with `3 · hoClosure N = (N+1)(N+2)(N+3)`. Moving the top level
  `j = N + ½` of shell `N` (its `2N+2` states) down onto shell `N-1` gives
  `soClosure N = hoClosure (N-1) + 2(N+1)`, and the seven closures are
  `2, 8, 20, 28, 50, 82, 126`.
* **Sign.** The `0f_{7/2}` level lies below `0f_{5/2}` exactly when `C < 0`.
* **Single ribbon.** On the line `C = 2D` (twist on total `J`), the level
  `0i_{11/2}` (shell 6) is at or below `1p_{1/2}` (shell 5) exactly when
  `35 D + 1 ≤ 0`, so the ordering of the 82–126 shell fails for `D ≤ -1/35`.

Energies are doubled to keep everything in the ring: `levelE2 C D N l s2 =
2N + 2D·l(l+1) + C·s2`, where `s2 = 2(l·s)` is `l` for `j = l + ½` and
`-(l+1)` for `j = l - ½`. No measured value enters.
-/

namespace QOU.MassTheory.SpinOrbitLadder

/-- Cumulative number of states through oscillator shell `N` (spin ½ included). -/
def hoClosure : ℕ → ℕ
  | 0 => 2
  | N + 1 => hoClosure N + (N + 2) * (N + 3)

theorem three_mul_hoClosure (N : ℕ) :
    3 * hoClosure N = (N + 1) * (N + 2) * (N + 3) := by
  induction N with
  | zero => rfl
  | succ n ih =>
    simp only [hoClosure, Nat.mul_add, ih]
    ring

/-- The closure after shell `N - 1` plus the top level `j = N + ½` of shell `N`. -/
def soClosure (N : ℕ) : ℕ := hoClosure (N - 1) + 2 * (N + 1)

/-- The magic ladder: three oscillator closures, then four spin-orbit closures. -/
theorem magic_ladder :
    [hoClosure 0, hoClosure 1, hoClosure 2,
      soClosure 3, soClosure 4, soClosure 5, soClosure 6] =
    [2, 8, 20, 28, 50, 82, 126] := by
  decide

/-- Doubled level energy `2N + 2D·l(l+1) + C·s2`, with `s2 = 2 (l·s)`. -/
def levelE2 {R : Type*} [CommRing R] (C D : R) (N l : ℕ) (s2 : ℤ) : R :=
  2 * (N : R) + 2 * D * ((l : R) * ((l : R) + 1)) + C * (s2 : R)

/-- `0f_{7/2}` lies below `0f_{5/2}` exactly when the spin-orbit strength is negative. -/
theorem f_split_iff {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (C D : R) :
    levelE2 C D 3 3 3 < levelE2 C D 3 3 (-4) ↔ C < 0 := by
  unfold levelE2
  push_cast
  constructor <;> intro h <;> linarith

/-- On the single-ribbon line `C = 2D`, the shell-6 level `0i_{11/2}` is at or
below the shell-5 level `1p_{1/2}` exactly when `35 D + 1 ≤ 0`. -/
theorem ribbon_inversion_iff {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (D : R) :
    levelE2 (2 * D) D 6 6 (-7) ≤ levelE2 (2 * D) D 5 1 (-2) ↔ 35 * D + 1 ≤ 0 := by
  unfold levelE2
  push_cast
  constructor <;> intro h <;> linarith

/-- **The three parts of `prop:spin-orbit-ladder-ribbon-exclusion` together**: the
closures and the magic ladder, the sign of the spin-orbit strength, and the
single-ribbon exclusion, over any ordered commutative ring. -/
theorem spin_orbit_ladder {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    ((∀ N, 3 * hoClosure N = (N + 1) * (N + 2) * (N + 3)) ∧
      (∀ N, soClosure N = hoClosure (N - 1) + 2 * (N + 1)) ∧
      [hoClosure 0, hoClosure 1, hoClosure 2,
        soClosure 3, soClosure 4, soClosure 5, soClosure 6] = [2, 8, 20, 28, 50, 82, 126]) ∧
    (∀ C D : R, levelE2 C D 3 3 3 < levelE2 C D 3 3 (-4) ↔ C < 0) ∧
    (∀ D : R, levelE2 (2 * D) D 6 6 (-7) ≤ levelE2 (2 * D) D 5 1 (-2) ↔ 35 * D + 1 ≤ 0) :=
  ⟨⟨three_mul_hoClosure, fun _ => rfl, magic_ladder⟩, f_split_iff, ribbon_inversion_iff⟩

end QOU.MassTheory.SpinOrbitLadder
