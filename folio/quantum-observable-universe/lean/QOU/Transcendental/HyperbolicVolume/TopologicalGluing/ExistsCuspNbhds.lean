import QOU.Transcendental.MathlibExt.CuspNbhds
import Mathlib.Algebra.Group.Pointwise.Set.Basic
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Centre
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsLift
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.MaxCoord

/-!
# Every ideal triangulation gives neighbourhoods of the cusps

Let `Y` cover a space `M` glued from ideal tetrahedra, with the orbits of `Γ` as fibres. The points of `M` with a barycentric
coordinate greater than `1/2` form a neighbourhood of the ideal vertices. Its preimage in `Y` is the set `ends p`, and the
components of `ends p` are cusp neighbourhoods. So the cusps are determined by the triangulation, and no hypothesis on the ends of `M` is needed.

**Why.** `Γ` permutes the components. The points with all coordinates at most `1/2` form a compact part of each tetrahedron,
and there are finitely many tetrahedra.

Archimedean step: T3 exists_cuspNbhds
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open Set Topology QOU.Core.IdealGluingCombinatorics MathlibExt.CuspChains
open scoped Pointwise

/-- The points of `Y` over the ends of the tetrahedra: some barycentric coordinate is greater than `1/2`. -/
def ends {Y : Type} {n : ℕ} {G : Gluing n} (p : Y → GluedSimplices G) : Set Y :=
  {y | ∃ (i : Fin n) (x : IdealSimplex) (v : Fin 4), 1 / 2 < x.1 v ∧ p y = Quot.mk _ (i, x)}

/-- **Cusp neighbourhoods from an ideal triangulation**: the components of the set `ends p`. -/
theorem exists_cuspNbhds {Γ Y : Type} [Group Γ] [TopologicalSpace Y] [LocallyConnectedSpace Y] [MulAction Γ Y]
    [ContinuousConstSMul Γ Y] {n : ℕ} {G : Gluing n} (hG : G.WellFormed) {p : C(Y, GluedSimplices G)}
    (hc : IsCoveringMap p) (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') :
    ∃ S : SubMulAction Γ (Set Y), (∀ C, C ∈ S ↔ ∃ y ∈ ends p, C = connectedComponentIn (ends p) y) ∧
      CuspNbhds Γ fun C : S => (C : Set Y) := by
  obtain ⟨f, hf, -, hf'⟩ := exists_maxCoord hG
  have hNf : ends p = {y | 1 / 2 < f (p y)} := by
    ext y
    constructor
    · rintro ⟨i, x, v, hv, hy⟩
      show 1 / 2 < f (p y)
      rw [hy]; exact hv.trans_le (hf (i, x) v)
    · intro hy
      obtain ⟨⟨i, x⟩, hx⟩ := Quot.exists_rep (p y)
      obtain ⟨v, hv⟩ := hf' (i, x)
      have hy' : 1 / 2 < f (p y) := hy
      rw [← hx, hv] at hy'
      exact ⟨i, x, v, hy', hx.symm⟩
  rw [hNf]
  let N : Set Y := {y | 1 / 2 < f (p y)}
  have hN : IsOpen N := isOpen_lt continuous_const (f.continuous.comp p.continuous)
  have hγN : ∀ (γ : Γ) y, y ∈ N → γ • y ∈ N := fun γ y hy => by
    show 1 / 2 < f (p (γ • y))
    rwa [← (hp y _).2 ⟨γ, rfl⟩]
  have hsmul : ∀ (γ : Γ) y, y ∈ N → γ • connectedComponentIn N y = connectedComponentIn N (γ • y) := fun γ y hy => by
    have h1 : ∀ (γ : Γ) y, y ∈ N → γ • connectedComponentIn N y ⊆ connectedComponentIn N (γ • y) := fun γ y hy =>
      (isPreconnected_connectedComponentIn.image _ (continuous_const_smul γ).continuousOn).subset_connectedComponentIn
        (smul_mem_smul_set (mem_connectedComponentIn hy))
        (by rintro _ ⟨z, hz, rfl⟩; exact hγN γ z (connectedComponentIn_subset _ _ hz))
    refine (h1 γ y hy).antisymm ?_
    intro z hz
    have h2 := h1 γ⁻¹ _ (hγN γ y hy) (smul_mem_smul_set hz)
    rw [inv_smul_smul] at h2
    exact ⟨γ⁻¹ • z, h2, smul_inv_smul _ _⟩
  let S : SubMulAction Γ (Set Y) :=
    { carrier := {C | ∃ y ∈ N, C = connectedComponentIn N y}
      smul_mem' := by rintro γ _ ⟨y, hy, rfl⟩; exact ⟨γ • y, hγN γ y hy, hsmul γ y hy⟩ }
  have hdisj : ∀ (C C' : S) (z : Y), z ∈ C.1 → z ∈ C'.1 → C = C' := by
    rintro ⟨_, y, h1, rfl⟩ ⟨_, y', h2, rfl⟩ z hz hz'
    exact Subtype.ext ((connectedComponentIn_eq hz).trans (connectedComponentIn_eq hz').symm)
  refine ⟨S, fun _ => Iff.rfl, ?_, fun γ _ _ hy => smul_mem_smul_set hy, fun h h' => hdisj _ _ _ h h', ?_⟩
  · rintro ⟨_, y, h1, rfl⟩
    exact hN.connectedComponentIn
  · choose y hy using fun i : Fin n => hs (Quot.mk _ (i, centre))
    choose s hsc _ hps using fun i => exists_simplex_lift hc i centre (y i) (hy i)
    let D : Set IdealSimplex := {x | ∀ v, x.1 v ≤ 1 / 2}
    have hD : IsCompact D := by
      refine Topology.IsInducing.subtypeVal.isCompact_iff.2 ?_
      have : (Subtype.val : IdealSimplex → Fin 4 → ℝ) '' D = stdSimplex ℝ (Fin 4) ∩ {x | ∀ v, x v ≤ 1 / 2} := by
        ext x
        constructor
        · rintro ⟨x, hx, rfl⟩; exact ⟨x.2.1, hx⟩
        · rintro ⟨h1, h2⟩
          exact ⟨⟨x, h1, fun v hv => by have := h2 v; rw [hv] at this; norm_num at this⟩, h2, rfl⟩
      refine Eq.mpr (congrArg IsCompact this) ?_
      refine (isCompact_stdSimplex ℝ (Fin 4)).inter_right ?_
      simp only [setOf_forall]
      exact isClosed_iInter fun v => isClosed_le (continuous_apply v) continuous_const
    refine ⟨⋃ i, s i '' D, isCompact_iUnion fun i => hD.image (hsc i), fun y hy => ?_⟩
    have hyN : ¬ 1 / 2 < f (p y) := fun h => hy ⟨_, y, h, rfl⟩ (mem_connectedComponentIn h)
    obtain ⟨⟨i, x⟩, hx⟩ := Quot.exists_rep (p y)
    obtain ⟨γ, hγ⟩ := (hp y (s i x)).1 (hx.symm.trans (hps i x).symm)
    refine ⟨γ, mem_iUnion.2 ⟨i, x, fun v => ?_, hγ.symm⟩⟩
    have := hf (i, x) v
    rw [hx] at this
    exact this.trans (not_lt.1 hyN)

end QOU.HyperbolicVolume.TopologicalGluing
