import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart

/-!
# Sections of the frame bundle that turn around closed curves

This is what remains of a special singular frame field if the frames along the curves need not be tangent, and nothing is asked in the cusps.

Archimedean step: T3 TurnSection.isOpen_compl_link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **A section that turns once around finitely many closed curves.** -/
structure TurnSection (Γ : Subgroup SL2C) where
  /-- The number of curves. -/
  r : ℕ
  /-- The frame along the lift of a curve. -/
  E : Fin r → ℝ → SL2C
  smooth : ∀ j a b, ContDiff ℝ 2 fun x => E j x a b
  /-- The element of `Γ` that closes the curve. -/
  deck : Fin r → SL2C
  deck_mem : ∀ j, deck j ∈ Γ
  closed : ∀ j x, SameFrame (E j (x + 1)) (deck j * E j x)
  embedded : ∀ (j k : Fin r) (x y : ℝ), ∀ γ ∈ Γ, γ • (E j x • origin) = E k y • origin → j = k ∧ ∃ m : ℤ, y = x + m
  /-- The section. -/
  s : (Fin 3 → ℝ) → SL2C
  /-- The lift of the curves. -/
  link : Set (Fin 3 → ℝ)
  mem_link : ∀ p, p ∈ link ↔ ∃ j x, ∃ γ ∈ Γ, p = γ • (E j x • origin)
  base : ∀ p ∈ upperHalfSpace, s p • origin = p
  lift : ∀ p ∈ upperHalfSpace \ link, ∃ β, IsLift s p β
  equivariant : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace \ link, SameFrame (s (γ • p)) (γ * s p)
  chart : ∀ j x, Nonempty (TurnChart s link (E j) x)

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

/-- The sum of the complex torsions of the curves. -/
noncomputable def torsion : ℂ := ∑ j, 2 * ∫ x in (0 : ℝ)..1, formH (S.E j x) (pathDeriv (S.E j) x)

theorem point_mem (g : SL2C) : g • origin ∈ upperHalfSpace := (mobiusSMul_mem_iff g _).2 (show (0 : ℝ) < 1 from one_pos)

theorem continuous_point (j : Fin S.r) : Continuous fun x => S.E j x • origin := (contDiff_smul_origin (S.smooth j)).continuous

theorem link_subset : S.link ⊆ upperHalfSpace := fun p hp => by
  obtain ⟨j, x, γ, -, rfl⟩ := (S.mem_link p).1 hp
  exact (mobiusSMul_mem_iff γ _).2 (point_mem _)

theorem smul_mem_link (γ : Γ) (p : Fin 3 → ℝ) : γ • p ∈ S.link ↔ p ∈ S.link := by
  rw [S.mem_link, S.mem_link]
  constructor
  · rintro ⟨j, x, δ, hδ, e⟩
    refine ⟨j, x, (γ : SL2C)⁻¹ * δ, Γ.mul_mem (Γ.inv_mem γ.2) hδ, ?_⟩
    rw [mul_smul, ← e]
    exact (inv_smul_smul (γ : SL2C) p).symm
  · rintro ⟨j, x, δ, hδ, rfl⟩
    exact ⟨j, x, (γ : SL2C) * δ, Γ.mul_mem γ.2 hδ, (mul_smul (γ : SL2C) δ _).symm⟩

theorem curve_mem_link (j : Fin S.r) (x : ℝ) : S.E j x • origin ∈ S.link := (S.mem_link _).2 ⟨j, x, 1, Γ.one_mem, (one_smul _ _).symm⟩

theorem point_add_one (j : Fin S.r) (x : ℝ) : S.E j (x + 1) • origin = (⟨S.deck j, S.deck_mem j⟩ : Γ) • (S.E j x • origin) := by
  refine Eq.trans ?_ (mul_smul (S.deck j) (S.E j x) origin)
  rcases S.closed j x with e | e
  · rw [e]
  · rw [e, neg_smul_origin]

/-- Each point of a curve is a translate of a point with the parameter in `[0, 1]`. -/
theorem exists_smul_point (j : Fin S.r) (x : ℝ) : ∃ γ : Γ, ∃ y ∈ Icc (0 : ℝ) 1, γ • (S.E j x • origin) = S.E j y • origin := by
  have h1 : ∀ (n : ℕ) (x : ℝ), ∃ γ : Γ, γ • (S.E j x • origin) = S.E j (x + n) • origin := fun n => by
    induction n with
    | zero => exact fun x => ⟨1, by rw [one_smul, Nat.cast_zero, add_zero]⟩
    | succ n ih =>
      intro x
      obtain ⟨γ, h⟩ := ih x
      refine ⟨⟨S.deck j, S.deck_mem j⟩ * γ, ?_⟩
      rw [mul_smul, h, ← S.point_add_one]; push_cast; rw [add_assoc]
  have h2 : ∀ (n : ℤ) (x : ℝ), ∃ γ : Γ, γ • (S.E j x • origin) = S.E j (x + n) • origin := fun n x => by
    rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
    · simpa using h1 m x
    · obtain ⟨γ, h⟩ := h1 m (x + ((-(m : ℤ) : ℤ) : ℝ))
      refine ⟨γ⁻¹, ?_⟩
      rw [inv_smul_eq_iff, h]; push_cast; rw [neg_add_cancel_right]
  obtain ⟨γ, h⟩ := h2 (-⌊x⌋) x
  refine ⟨γ, _, ⟨?_, ?_⟩, h⟩ <;> push_cast <;> linarith [Int.floor_le x, Int.lt_floor_add_one x]

/-- A compact set whose translates contain the curves. -/
def arcs : Set (Fin 3 → ℝ) := ⋃ j, (fun x => S.E j x • origin) '' Icc 0 1

theorem isCompact_arcs : IsCompact S.arcs := isCompact_iUnion fun j => isCompact_Icc.image (S.continuous_point j)

theorem arcs_subset : S.arcs ⊆ upperHalfSpace := by
  rintro _ ⟨_, ⟨j, rfl⟩, x, -, rfl⟩
  exact point_mem _

theorem mem_link_iff (p : Fin 3 → ℝ) : p ∈ S.link ↔ ∃ γ : Γ, γ • p ∈ S.arcs := by
  constructor
  · intro hp
    obtain ⟨j, x, δ, hδ, rfl⟩ := (S.mem_link p).1 hp
    obtain ⟨γ, y, hy, e⟩ := S.exists_smul_point j x
    refine ⟨γ * (⟨δ, hδ⟩ : Γ)⁻¹, mem_iUnion.2 ⟨j, y, hy, ?_⟩⟩
    rw [mul_smul]
    show S.E j y • origin = γ • ((⟨δ, hδ⟩ : Γ)⁻¹ • ((⟨δ, hδ⟩ : Γ) • (S.E j x • origin)))
    rw [inv_smul_smul, e]
  · rintro ⟨γ, hγ⟩
    obtain ⟨j, y, -, e⟩ := mem_iUnion.1 hγ
    exact (S.smul_mem_link γ p).1 (by rw [← e]; exact S.curve_mem_link j y)

/-- **The complement of the curves is open.** -/
theorem isOpen_compl_link [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) : IsOpen (upperHalfSpace \ S.link) :=
  isOpen_iff_mem_nhds.2 fun p hp => by
    filter_upwards [isOpen_upperHalfSpace.mem_nhds hp.1, eventually_smul_notMem h S.isCompact_arcs S.arcs_subset hp.1 fun γ hγ =>
      hp.2 ((S.mem_link_iff p).2 ⟨γ, hγ⟩)] with q h1 h2 using ⟨h1, fun h3 => by
        obtain ⟨γ, hγ⟩ := (S.mem_link_iff q).1 h3
        exact h2 γ hγ⟩

theorem volume_link [Countable Γ] : volume S.link = 0 := by
  have h : S.link = ⋃ (j : Fin S.r) (γ : Γ), range fun x => ((γ : SL2C) * S.E j x) • origin := by
    ext p
    simp only [mem_iUnion, mem_range, S.mem_link, mul_smul]
    exact ⟨fun ⟨j, x, γ, hγ, e⟩ => ⟨j, ⟨γ, hγ⟩, x, e.symm⟩, fun ⟨j, γ, x, e⟩ => ⟨j, x, γ, γ.2, e.symm⟩⟩
  rw [h]
  exact measure_iUnion_null fun j => measure_iUnion_null fun γ => volume_curve (contDiff_mul_left _ fun i k => (S.smooth j i k).of_le (by norm_num))

end TurnSection

end QOU.HyperbolicVolume.Neumann
