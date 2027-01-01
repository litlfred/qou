import QOU.Core.ArchimedeanStep
import Mathlib.Data.Set.Finite.Basic

/-!
# QOU.Core.CutAtlas — a function as patches of located cuts

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 20:59Z):
"they all have functional equations and open patches on which those are
defined ... can we use the infra to describe those all in same fashion?
explicitly? like these are all the patches ... here is function form on this
patch"; 21:00Z: "same infra for branch cuts? holomorphic/meromorphic?"; 21:03Z:
"holomorphic means no excluded points — and no accumulations".

A transcendental function is described, with no analysis, by a **cut atlas**:

* **Patches.** Each patch `p` has a domain `dom p` of points (rational points,
  or rational points of `ℚ(i)`, a box, …) and on it a q-tower in adelic form,
  `step p x : AdelicStep R ℚ` (finite places algebraic, one tail rate over `ℚ`).
* **Overlaps and branch cuts.** Where two patches meet, their realised stages
  agree *up to a jump* `jump p q` (a sequence of rationals, itself a cut):
  `Agree (step p x) (step q x + jump p q)`. A single-valued function has all
  jumps agreeing with `0`; a branch cut is a nonzero jump (for `log`, `2πi`,
  itself a Periods cut). Monodromy is data, not an analytic fact.
* **Excluded points.** Points in no patch (poles, branch points, boundaries).
  `ExcludedDiscrete size` says every ball `size x ≤ B` meets finitely many of
  them: **no accumulation** (Carl 21:03Z). Holomorphic on the atlas means no
  excluded points and no jumps (`Holomorphic`); meromorphic additionally needs
  a principal part at each excluded point, which is a finite tower and is added
  per function.
* **Functional equations** are statements `Agree s t` between realised stage
  sequences at related points (for `exp`: `Eₙ(x)Eₙ(y)` against `Eₙ(x+y)`), proved
  from tower identities (for `exp`, the divided-power axiom
  `γₙ(x+y) = Σ γᵢ(x)γⱼ(y)`). The real place only transports them to values
  (`QOU/Transcendental/Realisation/AgreeRealisation.lean`).

`Agree s t` (the realised stages differ by less than any positive rational
from some index on) is the equality of located cuts in sequence form.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.Atlas

open QOU.Core.ArchimedeanStep

/-! ## Agreement of realised stage sequences -/

/-- Two rational sequences determine the same cut: they differ by at most any
positive rational from some index on. -/
def Agree (s t : ℕ → ℚ) : Prop :=
  ∀ ε : ℚ, 0 < ε → ∃ N, ∀ n, N ≤ n → |s n - t n| ≤ ε

theorem Agree.refl (s : ℕ → ℚ) : Agree s s :=
  fun _ hε => ⟨0, fun n _ => by rw [sub_self, abs_zero]; exact hε.le⟩

theorem Agree.symm {s t : ℕ → ℚ} (h : Agree s t) : Agree t s := fun ε hε => by
  obtain ⟨N, hN⟩ := h ε hε
  exact ⟨N, fun n hn => by rw [abs_sub_comm]; exact hN n hn⟩

theorem Agree.trans {s t u : ℕ → ℚ} (h₁ : Agree s t) (h₂ : Agree t u) : Agree s u :=
  fun ε hε => by
  obtain ⟨N₁, h1⟩ := h₁ (ε / 2) (half_pos hε)
  obtain ⟨N₂, h2⟩ := h₂ (ε / 2) (half_pos hε)
  refine ⟨max N₁ N₂, fun n hn => ?_⟩
  have a := h1 n (le_of_max_le_left hn)
  have b := h2 n (le_of_max_le_right hn)
  calc |s n - u n| = |(s n - t n) + (t n - u n)| := by ring_nf
    _ ≤ |s n - t n| + |t n - u n| := abs_add_le _ _
    _ ≤ ε := by linarith

/-- Scaling preserves agreement. -/
theorem Agree.const_mul {s t : ℕ → ℚ} (c : ℚ) (h : Agree s t) :
    Agree (fun n => c * s n) (fun n => c * t n) := by
  intro ε hε
  obtain ⟨N, hN⟩ := h (ε / (|c| + 1)) (by positivity)
  refine ⟨N, fun n hn => ?_⟩
  have h1 := hN n hn
  have hc : 0 < |c| + 1 := by positivity
  rw [← mul_sub, abs_mul]
  calc |c| * |s n - t n| ≤ (|c| + 1) * (ε / (|c| + 1)) :=
        mul_le_mul (by linarith) h1 (abs_nonneg _) hc.le
    _ = ε := mul_div_cancel₀ ε hc.ne'

theorem Agree.add {s t u v : ℕ → ℚ} (h₁ : Agree s t) (h₂ : Agree u v) :
    Agree (fun n => s n + u n) (fun n => t n + v n) := fun ε hε => by
  obtain ⟨N₁, h1⟩ := h₁ (ε / 2) (half_pos hε)
  obtain ⟨N₂, h2⟩ := h₂ (ε / 2) (half_pos hε)
  refine ⟨max N₁ N₂, fun n hn => ?_⟩
  have a := h1 n (le_of_max_le_left hn)
  have b := h2 n (le_of_max_le_right hn)
  calc |s n + u n - (t n + v n)| = |(s n - t n) + (u n - v n)| := by ring_nf
    _ ≤ |s n - t n| + |u n - v n| := abs_add_le _ _
    _ ≤ ε := by linarith

/-! ## Cut atlases -/

/-- **A function as patches of located cuts.** `R` is the ring of the finite
places (e.g. `ℚ[X]`), `Pt` the points. -/
structure CutAtlas (R : Type*) [CommRing R] (Pt : Type*) where
  /-- The patches. -/
  Patch : Type
  /-- The points of each patch. -/
  dom : Patch → Pt → Prop
  /-- The function on a patch at a point, as one adelic step. -/
  step : ∀ p x, dom p x → AdelicStep R ℚ
  /-- Points in no patch: poles, branch points, boundary. -/
  excluded : Set Pt
  /-- Every other point lies in some patch. -/
  covers : ∀ x, x ∉ excluded → ∃ p, dom p x
  /-- No patch contains an excluded point. -/
  avoids : ∀ p x, dom p x → x ∉ excluded
  /-- The jump from patch `q` to patch `p` (zero for a single-valued function). -/
  jump : Patch → Patch → ℕ → ℚ
  /-- On an overlap the two patches agree up to the jump. -/
  overlap : ∀ p q x (hp : dom p x) (hq : dom q x),
    Agree (step p x hp).realStage (fun n => (step q x hq).realStage n + jump p q n)

namespace CutAtlas

variable {R : Type*} [CommRing R] {Pt : Type*}

/-- No branch cut: every jump agrees with `0`. -/
def SingleValued (A : CutAtlas R Pt) : Prop := ∀ p q, Agree (A.jump p q) (fun _ => 0)

/-- **No accumulation of excluded points**: every ball `size x ≤ B` meets only
finitely many of them. -/
def ExcludedDiscrete (A : CutAtlas R Pt) (size : Pt → ℚ) : Prop :=
  ∀ B : ℚ, {x | x ∈ A.excluded ∧ size x ≤ B}.Finite

/-- **Holomorphic on the atlas**: no excluded points and no branch cuts. -/
def Holomorphic (A : CutAtlas R Pt) : Prop := A.excluded = ∅ ∧ A.SingleValued

theorem Holomorphic.excludedDiscrete {A : CutAtlas R Pt} (h : A.Holomorphic)
    (size : Pt → ℚ) : A.ExcludedDiscrete size := by
  intro B
  simp [h.1]

/-- **The single-patch atlas** of a function given by one adelic step at every
point of `Pt`: entire, single-valued. -/
def ofStep (f : Pt → AdelicStep R ℚ) : CutAtlas R Pt where
  Patch := Unit
  dom _ _ := True
  step _ x _ := f x
  excluded := ∅
  covers _ _ := ⟨(), trivial⟩
  avoids _ _ _ := Set.notMem_empty _
  jump _ _ _ := 0
  overlap _ _ x _ _ := by simpa using Agree.refl (f x).realStage

theorem ofStep_holomorphic (f : Pt → AdelicStep R ℚ) : (ofStep f).Holomorphic :=
  ⟨rfl, fun _ _ => Agree.refl _⟩

end CutAtlas

end QOU.Core.Atlas
