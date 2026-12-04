import MathlibExt.VoltageCells
import MathlibExt.PermRestrict

/-!
# `QOU.RiemannSurface.VoltageMonodromy` — restricting a system to a union of components

Thread "Close the Bring surface gaps", bean `qou-gu23`, torus input (owner card 2026-12-04
00:57Z, "A. Prove it in Lean").

`s.restr C` keeps the system on an invariant set `C` of darts and makes it trivial (identity
permutations, voltage `1`) off `C`. Over `C` the lifts are unchanged, so the holonomy at a dart of
`C` is unchanged (`hol_restr`), and so is every local monodromy there. Off `C` every cell is a
trivially-lifted fixed point. The genus of the restriction is at most the genus of the system
(`genusLe_restr`).

No `sorry`, no axiom, no `native_decide`.
-/

set_option linter.unusedSectionVars false

namespace QOU.RiemannSurface.VoltageMonodromy

open Equiv Function QOU.RiemannSurface.VoltageLift
open QOU.MathlibExt.HypermapEuler (numCycles numComp restr_apply_of restr_apply_of_not
  restr_mul numCycles_restr_add genus_restr_add euler numCycles_le compRel_restr_iff compRel_of_mem
  rs rt rr)

namespace Sys

variable {G E : Type*} [Group G] [Fintype E] [DecidableEq E]

/-- An invariant set of darts. -/
structure Inv (s : Sys G E) (C : E → Prop) : Prop where
  σ : ∀ x, C (s.σ x) ↔ C x
  τ : ∀ x, C (s.τ x) ↔ C x

open Classical in
/-- The restriction of a system to an invariant set `C`. -/
noncomputable def restr (s : Sys G E) (C : E → Prop) (hC : s.Inv C) : Sys G E where
  σ := MathlibExt.HypermapEuler.restr s.σ C hC.σ
  τ := MathlibExt.HypermapEuler.restr s.τ C hC.τ
  ν₀ e := if C e then s.ν₀ e else 1
  ν₁ e := if C e then s.ν₁ e else 1

variable (s : Sys G E) {C : E → Prop} (hC : s.Inv C)
include hC

omit [Group G] [Fintype E] [DecidableEq E] in
theorem inv_M (x : E) : C ((s.σ * s.τ) x) ↔ C x := by
  rw [Perm.mul_apply, hC.σ, hC.τ]

theorem base_restr_of (j : Tag) {e : E} (h : C e) :
    (s.restr C hC).base j e = s.base j e ∧ (s.restr C hC).vol j e = s.vol j e := by
  classical
  cases j
  · exact ⟨restr_apply_of (hC := hC.σ) h, if_pos h⟩
  · exact ⟨restr_apply_of (hC := hC.τ) h, if_pos h⟩
  · have h' : C (s.τ e) := (hC.τ e).2 h
    refine ⟨?_, ?_⟩
    · change (MathlibExt.HypermapEuler.restr s.σ C hC.σ) (MathlibExt.HypermapEuler.restr s.τ C hC.τ e) = s.σ (s.τ e)
      rw [restr_apply_of h, restr_apply_of h']
    · change (if C e then s.ν₁ e else 1) *
          (if C (MathlibExt.HypermapEuler.restr s.τ C hC.τ e) then s.ν₀ (MathlibExt.HypermapEuler.restr s.τ C hC.τ e)
            else 1) = s.ν₁ e * s.ν₀ (s.τ e)
      rw [restr_apply_of h, if_pos h, if_pos h']

theorem base_restr_of_not (j : Tag) {e : E} (h : ¬ C e) :
    (s.restr C hC).base j e = e ∧ (s.restr C hC).vol j e = 1 := by
  classical
  cases j
  · exact ⟨restr_apply_of_not (hC := hC.σ) h, if_neg h⟩
  · exact ⟨restr_apply_of_not (hC := hC.τ) h, if_neg h⟩
  · refine ⟨?_, ?_⟩
    · change (MathlibExt.HypermapEuler.restr s.σ C hC.σ) (MathlibExt.HypermapEuler.restr s.τ C hC.τ e) = e
      rw [restr_apply_of_not h, restr_apply_of_not h]
    · change (if C e then s.ν₁ e else 1) *
          (if C (MathlibExt.HypermapEuler.restr s.τ C hC.τ e) then s.ν₀ (MathlibExt.HypermapEuler.restr s.τ C hC.τ e)
            else 1) = 1
      rw [restr_apply_of_not h]; simp [h]

theorem inv_base (j : Tag) (x : E) : C (s.base j x) ↔ C x := by
  cases j
  · exact hC.σ x
  · exact hC.τ x
  · exact s.inv_M hC x

theorem lift_restr_of (j : Tag) {x : Lift G E} (h : C x.2) :
    (s.restr C hC).lift j x = s.lift j x := by
  obtain ⟨h1, h2⟩ := s.base_restr_of hC j h
  exact Lift.ext' (by simp [lift, h2]) (by simp [lift, h1])

theorem lift_restr_of_not (j : Tag) {x : Lift G E} (h : ¬ C x.2) :
    (s.restr C hC).lift j x = x := by
  obtain ⟨h1, h2⟩ := s.base_restr_of_not hC j h
  exact Lift.ext' (by simp [lift, h2]) (by simp [lift, h1])

/-- Local monodromy over `C` is unchanged. -/
theorem mon_restr_of (j : Tag) {e : E} (h : C e) :
    mon ((s.restr C hC).base j) ((s.restr C hC).vol j) e = mon (s.base j) (s.vol j) e := by
  refine (mon_congr (fun i _ => ?_)).2
  have hi : C ((s.base j ^ i) e) := by
    induction i with
    | zero => exact h
    | succ i ih => rw [pow_succ', Perm.mul_apply, s.inv_base hC]; exact ih (by omega)
  exact s.base_restr_of hC j hi

/-- Off `C` every cell is a trivially-lifted fixed point. -/
theorem mon_restr_of_not (j : Tag) {e : E} (h : ¬ C e) :
    mon ((s.restr C hC).base j) ((s.restr C hC).vol j) e = 1 := by
  obtain ⟨h1, h2⟩ := s.base_restr_of_not hC j h
  have hp : minimalPeriod ((s.restr C hC).base j) e = 1 := by
    rw [minimalPeriod_eq_one_iff_isFixedPt]; exact h1
  unfold mon
  rw [hp]
  simp [walk_succ, h2]

/-- **Holonomy is unchanged** at a dart of `C`. -/
theorem hol_restr {e₀ : E} (h₀ : C e₀) :
    hol (s.restr C hC).H (s.restr C hC).H_le e₀ = hol s.H s.H_le e₀ := by
  apply le_antisymm
  · refine hol_le_of_reach s.H_le (s.restr C hC).H_le (fun γ hγ => ?_) e₀
    refine reach_map_of_closure id ?_ hγ
    rintro γ' (rfl | rfl) x
    · by_cases hx : C x.2
      · simp only [id, s.lift_restr_of hC .P hx]; exact Reach.of_mem (s.lift_mem .P) x
      · simp only [id, s.lift_restr_of_not hC .P hx]; exact Reach.refl _ _
    · by_cases hx : C x.2
      · simp only [id, s.lift_restr_of hC .T hx]; exact Reach.of_mem (s.lift_mem .T) x
      · simp only [id, s.lift_restr_of_not hC .T hx]; exact Reach.refl _ _
  · rintro g ⟨γ, hγ, hg⟩
    let P : Lift G E → Prop := fun x => C x.2 ∧ Reach (s.restr C hC).H (sheet 1 e₀) x
    have hgen : ∀ j : Tag, ∀ x, P x → P (s.lift j x) ∧ P ((s.lift j)⁻¹ x) := by
      intro j x ⟨hx, hr⟩
      have hx' : C (s.lift j x).2 := by simp only [lift, liftPerm_snd]; exact (s.inv_base hC j _).2 hx
      refine ⟨⟨hx', ?_⟩, ?_⟩
      · rw [← s.lift_restr_of hC j hx]
        exact hr.trans (Reach.of_mem ((s.restr C hC).lift_mem j) x)
      · set y := (s.lift j)⁻¹ x with hy
        have hxy : s.lift j y = x := by rw [hy, Perm.apply_inv_self]
        have hyC : C y.2 := by
          have := (s.inv_base hC j y.2)
          rw [← this]
          have h2 : (s.lift j y).2 = s.base j y.2 := rfl
          rw [← h2, hxy]; exact hx
        refine ⟨hyC, ?_⟩
        have h3 : (s.restr C hC).lift j y = x := by rw [s.lift_restr_of hC j hyC, hxy]
        refine hr.trans ?_
        rw [← h3]
        exact (Reach.of_mem ((s.restr C hC).lift_mem j) y).symm
    have hP := mem_of_closure P (fun γ' hγ' => by
      rcases hγ' with rfl | rfl
      · exact hgen .P
      · exact hgen .T) hγ (sheet 1 e₀) ⟨h₀, Reach.refl _ _⟩
    have := hP.1.2
    rw [show γ (sheet 1 e₀) = sheet g e₀ from hg] at this
    exact this

omit hC in
/-- The component of `e₀` is invariant. -/
theorem inv_comp (e₀ : E) : s.Inv (fun e => s.comp e₀ e) := by
  have hσ : s.σ ∈ Subgroup.closure ({s.σ, s.τ} : Set (Perm E)) := Subgroup.subset_closure (by simp)
  have hτ : s.τ ∈ Subgroup.closure ({s.σ, s.τ} : Set (Perm E)) := Subgroup.subset_closure (by simp)
  exact ⟨fun x => ⟨fun h => rt h (rs (compRel_of_mem hσ x)), fun h => rt h (compRel_of_mem hσ x)⟩,
    fun x => ⟨fun h => rt h (rs (compRel_of_mem hτ x)), fun h => rt h (compRel_of_mem hτ x)⟩⟩

theorem comp_restr_iff {e₀ : E} (h₀ : C e₀) (e : E) :
    (s.restr C hC).comp e₀ e ↔ s.comp e₀ e := by
  have := compRel_restr_iff hC.σ hC.τ e₀ e
  constructor
  · intro h
    rcases this.1 h with ⟨-, h⟩ | ⟨h, -⟩
    · exact h
    · exact absurd h₀ h
  · intro h
    exact this.2 (Or.inl ⟨h₀, h⟩)

/-- The restriction has at least as many `τ`-cycles. -/
theorem numCycles_τ_le_restr : numCycles s.τ ≤ numCycles (s.restr C hC).τ := by
  have h1 := numCycles_restr_add (p := s.τ) hC.τ
  have h2 := numCycles_le (MathlibExt.HypermapEuler.restr s.τ (fun x => ¬ C x)
    (fun x => not_congr (hC.τ x)))
  change numCycles (MathlibExt.HypermapEuler.restr s.τ C hC.τ) + _ = _ at h1
  change numCycles s.τ ≤ numCycles (MathlibExt.HypermapEuler.restr s.τ C hC.τ)
  omega

omit hC in
/-- The genus is at most `n`. -/
def GenusLe (s : Sys G E) (n : ℕ) : Prop :=
  ∃ g ≤ n, numCycles s.σ + numCycles s.τ + numCycles (s.σ * s.τ) + 2 * g =
    Nat.card E + 2 * numComp s.σ s.τ

/-- A restriction has genus at most that of the system. -/
theorem genusLe_restr {n : ℕ} (h : s.GenusLe n) : (s.restr C hC).GenusLe n := by
  obtain ⟨g, hg, hgeq⟩ := h
  obtain ⟨g₁, h₁⟩ := euler (s.restr C hC).σ (s.restr C hC).τ
  obtain ⟨g₂, h₂⟩ := euler (MathlibExt.HypermapEuler.restr s.σ (fun x => ¬ C x)
    (fun x => not_congr (hC.σ x))) (MathlibExt.HypermapEuler.restr s.τ (fun x => ¬ C x)
    (fun x => not_congr (hC.τ x)))
  have := genus_restr_add hC.σ hC.τ hgeq h₁ h₂
  exact ⟨g₁, by omega, h₁⟩

omit hC in
/-- Every cell is unbranched: every local monodromy is trivial. -/
def Unbr (s : Sys G E) : Prop := ∀ j e, mon (s.base j) (s.vol j) e = 1

theorem unbr_restr (h : s.Unbr) : (s.restr C hC).Unbr := by
  intro j e
  by_cases he : C e
  · rw [s.mon_restr_of hC j he]; exact h j e
  · exact s.mon_restr_of_not hC j he

end Sys

end QOU.RiemannSurface.VoltageMonodromy
