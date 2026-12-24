/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Module.Prod
import Mathlib.Data.FunLike.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Weinberg `γ--Z` Rotation, Purely Left-Handed `ν ν̄ Z` Current, Tree-Level GIM, and `Λ^{even} 5` Trace Ratio `3/8`

Constructive Stage-`T2` ring-first formalization over generic `[CommRing R]` (`0 sorry`, `0` custom
axioms, `0` coordinate array types, `0` classical choice tactics, `0` division-ring or Archimedean
imports, `0` measured literals) discharging four algebraic Standard Model derivation gaps under
Epics `qou-4iop` and `qou-20sx`:

1. **Section 1 — Pre-Fibre `R`-Linear Endomorphisms & Equivalences (`RLinearEnd`, `RLinearEquiv`):**
   Basis-free `R`-linear endomorphisms and two-sided invertible equivalences on any additive group
   carrying a distributive `R`-action `[AddCommGroup M] [DistribMulAction R M]`, including direct
   products `R × R` (electroweak neutral/doublet planes) and `R × R × R` (`N_g = 3` generation
   triples).

2. **Section 2 (`qou-4b84`) — Cleared `γ--Z` Weinberg Rotation Operator & Higgs-VEV Photon Stabilizer:**
   - Constructs `weinbergCurrentEnd sW2 cW2 : RLinearEnd R (R × R)` rotating cleared weak-isospin
     and weak-hypercharge currents `(2 T₃, Y_W)` into `(2 Q, 2 J_Z) = (2 T₃ + Y_W, c_W² (2 T₃) - s_W² Y_W)`.
   - Proves `(2 J_Z) = (2 T₃) - s_W² (2 Q)` whenever `s_W² + c_W² = 1`, exact determinant `-1`, and
     two-sided division-free invertibility (`weinbergCurrentEquiv`), alongside the unnormalized
     gauge-coupling rotation `couplingWeinbergEnd g g'` (`det = -(g² + g'²)`) and its `RLinearEquiv`
     whenever `g² + g'²` is a unit `u : Rˣ`.
   - Proves on the scalar electroweak doublet `(φ⁺, φ⁰) : R × R` (`2 T₃ = (+1, -1)`, `Y_W = (+1, +1)`)
     that every neutral vacuum `(0, v₀)` lies in `ker (2 Q)` (`Q_annihilates_higgs_vacuum`, with
     `x ∈ ker (2 Q) ↔ 2 * x.1 = 0`) while carrying cleared `2 J_Z` eigenvalue `-v₀`
     (`JZ_higgs_vacuum_eigenvalue`, corresponding to `J_Z (0, v₀) = -(1/2) v₀`, and
     `JZ_higgs_vacuum_nonvanishing` whenever `v₀ ≠ 0`).

3. **Section 3 (`qou-cyna`) — Fermion Vector/Axial Split & Purely Left-Handed `ν ν̄ Z` Neutral Current:**
   - Enumerates all 8 chiral multiplet sectors of `Λ^{even} 5 = 1 ⊕ Λ² 5 ⊕ 5̄` and all 5 fermion
     flavours `(ν, e, u, d, N_sterile)` with integer-cleared charges `2 T₃`, `6 Y`, and `6 Q = 3 (2 T₃) + 6 Y`.
   - Defines cleared vector, axial, left-chiral, and right-chiral `Z` couplings (`2 g_V`, `2 g_A`
     parametrically and `6 g_V`, `6 g_A`, `6 g_L`, `6 g_R` fraction-free across quarks and leptons).
   - Proves that for `ν_L` (`Q = 0, 2 T_{3L} = +1`), `2 g_V(ν) = 2 g_A(ν) = 1` (`6 g_V(ν) = 6 g_A(ν) = 3`)
     **independently of `s_W²`**, that right-handed `g_R(ν) = 0` (`g_V(ν) - g_A(ν) = 0`) vanishes
     identically, that the sterile singlet `1 = Λ⁰ 5` has `g_V = g_A = g_L = g_R = 0`, and that at
     the Georgi–Glashow point `8 s_W² = 3` the up-quark vector coupling vanishes (`6 g_V(u) = 0`).

4. **Section 4 (`qou-79ra`) — Universal Tree-Level FCNC Absence & GIM Mechanism:**
   - Over generic `[CommRing R]` and any generation space `G` (plus an `[Algebra R E]` operator-unit
     formulation and explicit `N_g = 3` `R × R × R` specialization), proves that because `T₃` and
     `Y_W` act on each fixed-chirality isospin sector as scalar endomorphisms `c • id_G`, **every**
     generation basis equivalence `U_f : RLinearEquiv R G` conjugates `Q` and `J_Z` to themselves
     (`tree_level_fcnc_absent_Q`, `tree_level_fcnc_absent_JZ` — exact zero tree-level FCNC for both
     `γ` and `Z`).
   - Defines the charged-current transition `ckmEquiv Uu Ud := Uu.symm.trans Ud`, proves exact
     two-sided GIM unitarity (`ckm_gim_unitarity`), and proves that any generation-independent
     internal mass baseline `m₀ • id_G` in a box or penguin amplitude `m₀ • id_G + ΔM` survives CKM
     conjugation strictly diagonally (`gim_mass_independent_cancellation`), annihilating all six
     off-diagonal flavour transitions on `Gen3 R = R × R × R`.

5. **Section 5 (`qou-zd6l`) — Georgi–Glashow `Λ^{even} 5` Weinberg Angle Trace Ratio `3/8` & `5` Trace `4/3`:**
   - Enumerates all 16 individual Weyl states of one generation `Λ^{even} 5 = Λ⁰ 5 ⊕ Λ² 5 ⊕ Λ⁴ 5`
     (`1 + 10 + 5 = 16`), proving `∑ (6 T₃)² = 72` (`tr(T₃²) = 2`), `∑ (6 Q)² = 192`
     (`tr(Q²) = 16/3`), and `8 · ∑ (6 T₃)² = 3 · ∑ (6 Q)²` (`576 = 576`) over `ℤ` and generic
     `[CommRing R]` for any generation count `N_g ≥ 1` (as well as separately on `Λ² 5`, `Λ⁴ 5`,
     and the 15-state non-sterile slice).
   - Connects directly to the fundamental `5 = W ⊕ V` (`3 Q ∈ {-1, -1, -1, +3, 0}`), proving
     `∑_5 (3 Q)² = 12` (`tr_5(Q²) = 4/3`, `F8`), `8 · ∑_5 (6 T₃)² = 3 · ∑_5 (6 Q)² = 144`, and the
     exact Dynkin exterior factor `4` between `Λ^{even} 5` and `5`.

-- Ref: [leitner2026] QOU Standard Model derivation-gap drain, beans qou-4b84, qou-cyna, qou-79ra, qou-zd6l
-/

set_option autoImplicit false

namespace QOU.StandardModel.WeinbergRotationAndTreeLevelGIM

/-! ## Section 1: Pre-Fibre `R`-Linear Endomorphisms and Equivalences -/

/-- Basis-free `R`-linear endomorphism of an additive commutative group `M` carrying a
distributive scalar action of a commutative ring `R`. -/
structure RLinearEnd (R M : Type*) [CommRing R] [AddCommGroup M] [DistribMulAction R M]
    extends M →+ M where
  map_smul' : ∀ (r : R) (x : M), toFun (r • x) = r • toFun x

namespace RLinearEnd

section Basic

variable {R M : Type*} [CommRing R] [AddCommGroup M] [DistribMulAction R M]

instance : FunLike (RLinearEnd R M) M M where
  coe f := f.toFun
  coe_injective' f g h := by
    cases f
    cases g
    congr
    exact DFunLike.coe_injective h

instance : AddMonoidHomClass (RLinearEnd R M) M M where
  map_add f := f.map_add'
  map_zero f := f.map_zero'

@[ext]
theorem ext {f g : RLinearEnd R M} (h : ∀ x : M, f x = g x) : f = g :=
  DFunLike.ext f g h

@[simp]
theorem map_smul (f : RLinearEnd R M) (r : R) (x : M) : f (r • x) = r • f x :=
  f.map_smul' r x

@[simp]
theorem mk_apply (f : M →+ M) (h : ∀ (r : R) (x : M), f (r • x) = r • f x) (x : M) :
    (⟨f, h⟩ : RLinearEnd R M) x = f x := rfl

/-- Identity `R`-linear endomorphism on `M`. -/
def id : RLinearEnd R M where
  toFun x := x
  map_zero' := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp]
theorem id_apply (x : M) : (id : RLinearEnd R M) x = x := rfl

/-- Composition `g.comp f` (`x ↦ g (f x)`) of two `R`-linear endomorphisms. -/
def comp (g f : RLinearEnd R M) : RLinearEnd R M where
  toFun x := g (f x)
  map_zero' := by simp
  map_add' x y := by simp
  map_smul' r x := by simp

@[simp]
theorem comp_apply (g f : RLinearEnd R M) (x : M) : (g.comp f) x = g (f x) := rfl

theorem comp_assoc (h g f : RLinearEnd R M) : (h.comp g).comp f = h.comp (g.comp f) := by
  ext x
  rfl

@[simp]
theorem id_comp (f : RLinearEnd R M) : (id : RLinearEnd R M).comp f = f := by
  ext x
  rfl

@[simp]
theorem comp_id (f : RLinearEnd R M) : f.comp (id : RLinearEnd R M) = f := by
  ext x
  rfl

instance : Zero (RLinearEnd R M) where
  zero := {
    toFun := fun _ => 0
    map_zero' := rfl
    map_add' := fun _ _ => by simp
    map_smul' := fun r _ => by simp
  }

@[simp]
theorem zero_apply (x : M) : (0 : RLinearEnd R M) x = 0 := rfl

instance : Add (RLinearEnd R M) where
  add f g := {
    toFun := fun x => f x + g x
    map_zero' := by simp
    map_add' := fun x y => by
      simp only [map_add]
      abel
    map_smul' := fun r x => by
      simp [smul_add]
  }

@[simp]
theorem add_apply (f g : RLinearEnd R M) (x : M) : (f + g) x = f x + g x := rfl

instance : Neg (RLinearEnd R M) where
  neg f := {
    toFun := fun x => -f x
    map_zero' := by simp
    map_add' := fun x y => by
      simp only [map_add]
      abel
    map_smul' := fun r x => by
      simp [smul_neg]
  }

@[simp]
theorem neg_apply (f : RLinearEnd R M) (x : M) : (-f) x = -f x := rfl

instance : Sub (RLinearEnd R M) where
  sub f g := {
    toFun := fun x => f x - g x
    map_zero' := by simp
    map_add' := fun x y => by
      simp only [map_add]
      abel
    map_smul' := fun r x => by
      simp [smul_sub]
  }

@[simp]
theorem sub_apply (f g : RLinearEnd R M) (x : M) : (f - g) x = f x - g x := rfl

/-- Additive kernel subgroup `{x : M | f x = 0}` of an `R`-linear endomorphism. -/
def ker (f : RLinearEnd R M) : AddSubgroup M :=
  f.toAddMonoidHom.ker

@[simp]
theorem mem_ker (f : RLinearEnd R M) (x : M) : x ∈ f.ker ↔ f x = 0 :=
  Iff.rfl

end Basic

section ScalarAction

variable {R M : Type*} [CommRing R] [AddCommGroup M] [DistribMulAction R M]
  [SMulCommClass R R M]

instance : SMul R (RLinearEnd R M) where
  smul c f := {
    toFun := fun x => c • f x
    map_zero' := by simp
    map_add' := fun x y => by simp [smul_add]
    map_smul' := fun r x => by simp [smul_comm c r (f x)]
  }

@[simp]
theorem smul_apply (c : R) (f : RLinearEnd R M) (x : M) : (c • f) x = c • f x := rfl

end ScalarAction

end RLinearEnd

/-- Two-sided invertible `R`-linear equivalence of `M` onto itself. -/
structure RLinearEquiv (R M : Type*) [CommRing R] [AddCommGroup M] [DistribMulAction R M] where
  toEnd : RLinearEnd R M
  invEnd : RLinearEnd R M
  left_inv : invEnd.comp toEnd = RLinearEnd.id
  right_inv : toEnd.comp invEnd = RLinearEnd.id

namespace RLinearEquiv

variable {R M : Type*} [CommRing R] [AddCommGroup M] [DistribMulAction R M]

@[ext]
theorem ext {e₁ e₂ : RLinearEquiv R M} (h : ∀ x : M, e₁.toEnd x = e₂.toEnd x) : e₁ = e₂ := by
  have hto : e₁.toEnd = e₂.toEnd := RLinearEnd.ext h
  have hinv : e₁.invEnd = e₂.invEnd := by
    calc
      e₁.invEnd = e₁.invEnd.comp RLinearEnd.id := (RLinearEnd.comp_id _).symm
      _ = e₁.invEnd.comp (e₂.toEnd.comp e₂.invEnd) := by rw [e₂.right_inv]
      _ = (e₁.invEnd.comp e₁.toEnd).comp e₂.invEnd := by rw [← hto, RLinearEnd.comp_assoc]
      _ = RLinearEnd.id.comp e₂.invEnd := by rw [e₁.left_inv]
      _ = e₂.invEnd := RLinearEnd.id_comp _
  cases e₁
  cases e₂
  congr

/-- Identity `R`-linear equivalence on `M`. -/
def refl (R M : Type*) [CommRing R] [AddCommGroup M] [DistribMulAction R M] :
    RLinearEquiv R M where
  toEnd := RLinearEnd.id
  invEnd := RLinearEnd.id
  left_inv := RLinearEnd.id_comp _
  right_inv := RLinearEnd.id_comp _

/-- Inverse `R`-linear equivalence `e.symm`. -/
def symm (e : RLinearEquiv R M) : RLinearEquiv R M where
  toEnd := e.invEnd
  invEnd := e.toEnd
  left_inv := e.right_inv
  right_inv := e.left_inv

/-- Sequential composition `e₁.trans e₂` (applying `e₁` first, then `e₂`). -/
def trans (e₁ e₂ : RLinearEquiv R M) : RLinearEquiv R M where
  toEnd := e₂.toEnd.comp e₁.toEnd
  invEnd := e₁.invEnd.comp e₂.invEnd
  left_inv := by
    calc
      (e₁.invEnd.comp e₂.invEnd).comp (e₂.toEnd.comp e₁.toEnd)
          = e₁.invEnd.comp ((e₂.invEnd.comp e₂.toEnd).comp e₁.toEnd) := by
              simp only [RLinearEnd.comp_assoc]
      _ = e₁.invEnd.comp (RLinearEnd.id.comp e₁.toEnd) := by rw [e₂.left_inv]
      _ = e₁.invEnd.comp e₁.toEnd := by rw [RLinearEnd.id_comp]
      _ = RLinearEnd.id := e₁.left_inv
  right_inv := by
    calc
      (e₂.toEnd.comp e₁.toEnd).comp (e₁.invEnd.comp e₂.invEnd)
          = e₂.toEnd.comp ((e₁.toEnd.comp e₁.invEnd).comp e₂.invEnd) := by
              simp only [RLinearEnd.comp_assoc]
      _ = e₂.toEnd.comp (RLinearEnd.id.comp e₂.invEnd) := by rw [e₁.right_inv]
      _ = e₂.toEnd.comp e₂.invEnd := by rw [RLinearEnd.id_comp]
      _ = RLinearEnd.id := e₂.right_inv

@[simp]
theorem symm_toEnd (e : RLinearEquiv R M) : e.symm.toEnd = e.invEnd := rfl

@[simp]
theorem symm_invEnd (e : RLinearEquiv R M) : e.symm.invEnd = e.toEnd := rfl

@[simp]
theorem invEnd_apply_toEnd (e : RLinearEquiv R M) (x : M) : e.invEnd (e.toEnd x) = x := by
  have h := congrArg (fun f : RLinearEnd R M => f x) e.left_inv
  exact h

@[simp]
theorem toEnd_apply_invEnd (e : RLinearEquiv R M) (x : M) : e.toEnd (e.invEnd x) = x := by
  have h := congrArg (fun f : RLinearEnd R M => f x) e.right_inv
  exact h

@[simp]
theorem symm_trans_self (e : RLinearEquiv R M) : e.symm.trans e = refl R M := by
  ext x
  exact e.toEnd_apply_invEnd x

@[simp]
theorem self_trans_symm (e : RLinearEquiv R M) : e.trans e.symm = refl R M := by
  ext x
  exact e.invEnd_apply_toEnd x

end RLinearEquiv

/-! ## Section 2 (`qou-4b84`): Cleared `γ--Z` Weinberg Rotation & Higgs-VEV Photon Stabilizer -/

section WeinbergRotation

variable {R : Type*} [CommRing R]

/-- Basis-evaluated 2-plane exterior determinant `(f (1, 0)).1 * (f (0, 1)).2 - (f (1, 0)).2 * (f (0, 1)).1`
of an `R`-linear endomorphism on `R × R`. -/
def end2PlaneDet (f : RLinearEnd R (R × R)) : R :=
  (f (1, 0)).1 * (f (0, 1)).2 - (f (1, 0)).2 * (f (0, 1)).1

/-- **Cleared `γ--Z` neutral-current Weinberg mixing endomorphism (`qou-4b84`):**
rotates cleared weak-isospin and weak-hypercharge currents `(2 T₃, Y_W) : R × R`
(equivalently `(T₃, Y_W / 2)` scaled by `2`) into the cleared electromagnetic and `Z` neutral
currents `(2 Q, 2 J_Z) = (2 T₃ + Y_W, c_W² (2 T₃) - s_W² Y_W)`. -/
def weinbergCurrentEnd (sW2 cW2 : R) : RLinearEnd R (R × R) where
  toFun p := (p.1 + p.2, cW2 * p.1 - sW2 * p.2)
  map_zero' := by simp
  map_add' x y := by
    ext <;> simp <;> ring
  map_smul' r x := by
    ext <;> simp <;> ring

@[simp]
theorem weinbergCurrentEnd_apply (sW2 cW2 : R) (p : R × R) :
    weinbergCurrentEnd sW2 cW2 p = (p.1 + p.2, cW2 * p.1 - sW2 * p.2) := rfl

/-- Scaled adjoint/inverse neutral-current mixing endomorphism mapping `(2 Q, 2 J_Z)` back to
`(s_W² (2 Q) + 2 J_Z, c_W² (2 Q) - 2 J_Z)`. -/
def weinbergCurrentInvEnd (sW2 cW2 : R) : RLinearEnd R (R × R) where
  toFun qz := (sW2 * qz.1 + qz.2, cW2 * qz.1 - qz.2)
  map_zero' := by simp
  map_add' x y := by
    ext <;> simp <;> ring
  map_smul' r x := by
    ext <;> simp <;> ring

@[simp]
theorem weinbergCurrentInvEnd_apply (sW2 cW2 : R) (qz : R × R) :
    weinbergCurrentInvEnd sW2 cW2 qz = (sW2 * qz.1 + qz.2, cW2 * qz.1 - qz.2) := rfl

/-- Whenever `s_W² + c_W² = 1`, the neutral `Z` current simplifies to the textbook projection
`2 J_Z = (2 T₃) - s_W² (2 Q)` (`J_Z = T₃ - s_W² Q`). -/
theorem weinbergCurrentEnd_snd_eq_sub_sW2_twoQ (sW2 cW2 twoT3 yWeak : R)
    (hsum : sW2 + cW2 = 1) :
    (weinbergCurrentEnd sW2 cW2 (twoT3, yWeak)).2 =
      twoT3 - sW2 * (weinbergCurrentEnd sW2 cW2 (twoT3, yWeak)).1 := by
  simp only [weinbergCurrentEnd_apply]
  linear_combination twoT3 * hsum

/-- Exact exterior determinant of `weinbergCurrentEnd sW2 cW2`:
`det = -(s_W² + c_W²)` (equal to `-1` whenever `s_W² + c_W² = 1`). -/
theorem weinbergCurrentEnd_det (sW2 cW2 : R) :
    end2PlaneDet (weinbergCurrentEnd sW2 cW2) = -(sW2 + cW2) := by
  unfold end2PlaneDet
  simp only [weinbergCurrentEnd_apply]
  ring

theorem weinbergCurrentEnd_det_eq_neg_one (sW2 cW2 : R) (hsum : sW2 + cW2 = 1) :
    end2PlaneDet (weinbergCurrentEnd sW2 cW2) = -1 := by
  rw [weinbergCurrentEnd_det, hsum]

/-- Left composition `weinbergCurrentInvEnd ∘ weinbergCurrentEnd = (s_W² + c_W²) • id`. -/
theorem weinbergCurrentInvEnd_comp_weinbergCurrentEnd (sW2 cW2 : R) :
    (weinbergCurrentInvEnd sW2 cW2).comp (weinbergCurrentEnd sW2 cW2) =
      (sW2 + cW2) • (RLinearEnd.id : RLinearEnd R (R × R)) := by
  ext ⟨t, y⟩ <;> simp <;> ring

/-- Right composition `weinbergCurrentEnd ∘ weinbergCurrentInvEnd = (s_W² + c_W²) • id`. -/
theorem weinbergCurrentEnd_comp_weinbergCurrentInvEnd (sW2 cW2 : R) :
    (weinbergCurrentEnd sW2 cW2).comp (weinbergCurrentInvEnd sW2 cW2) =
      (sW2 + cW2) • (RLinearEnd.id : RLinearEnd R (R × R)) := by
  ext ⟨q, j⟩ <;> simp <;> ring

/-- **Division-free Weinberg neutral-current equivalence (`qou-4b84`):**
when `s_W² + c_W² = 1`, `(2 T₃, Y_W) ↦ (2 Q, 2 J_Z)` is an invertible `RLinearEquiv` over *any*
commutative ring `R` without requiring division. -/
def weinbergCurrentEquiv (sW2 cW2 : R) (hsum : sW2 + cW2 = 1) :
    RLinearEquiv R (R × R) where
  toEnd := weinbergCurrentEnd sW2 cW2
  invEnd := weinbergCurrentInvEnd sW2 cW2
  left_inv := by
    rw [weinbergCurrentInvEnd_comp_weinbergCurrentEnd, hsum]
    ext ⟨a, b⟩ <;> simp
  right_inv := by
    rw [weinbergCurrentEnd_comp_weinbergCurrentInvEnd, hsum]
    ext ⟨a, b⟩ <;> simp

/-- Raw gauge-coupling `(g, g')` Weinberg neutral-current endomorphism
`(2 T₃, Y_W) ↦ (2 T₃ + Y_W, g² (2 T₃) - g'² Y_W)`, prior to normalizing by `g² + g'²`. -/
def couplingWeinbergEnd (g g' : R) : RLinearEnd R (R × R) :=
  weinbergCurrentEnd (g' ^ 2) (g ^ 2)

theorem couplingWeinbergEnd_det (g g' : R) :
    end2PlaneDet (couplingWeinbergEnd g g') = -(g ^ 2 + g' ^ 2) := by
  unfold couplingWeinbergEnd
  rw [weinbergCurrentEnd_det]
  ring

/-- Whenever `g² + g'²` is an invertible unit `u : Rˣ`, the raw gauge-coupling rotation promotes
directly to a two-sided `RLinearEquiv R (R × R)`. -/
def couplingWeinbergEquiv (g g' : R) (u : Rˣ) (hu : (u : R) = g ^ 2 + g' ^ 2) :
    RLinearEquiv R (R × R) where
  toEnd := couplingWeinbergEnd g g'
  invEnd := ((↑u⁻¹ : R)) • weinbergCurrentInvEnd (g' ^ 2) (g ^ 2)
  left_inv := by
    ext ⟨t, y⟩
    · simp only [RLinearEnd.comp_apply, RLinearEnd.smul_apply, couplingWeinbergEnd,
        weinbergCurrentEnd_apply, weinbergCurrentInvEnd_apply, Prod.smul_mk, smul_eq_mul,
        RLinearEnd.id_apply]
      calc
        (↑u⁻¹ : R) * (g' ^ 2 * (t + y) + (g ^ 2 * t - g' ^ 2 * y))
            = (↑u⁻¹ : R) * ((g ^ 2 + g' ^ 2) * t) := by ring
        _ = ((↑u⁻¹ : R) * (u : R)) * t := by rw [← hu]; ring
        _ = 1 * t := by rw [Units.inv_mul]
        _ = t := one_mul t
    · simp only [RLinearEnd.comp_apply, RLinearEnd.smul_apply, couplingWeinbergEnd,
        weinbergCurrentEnd_apply, weinbergCurrentInvEnd_apply, Prod.smul_mk, smul_eq_mul,
        RLinearEnd.id_apply]
      calc
        (↑u⁻¹ : R) * (g ^ 2 * (t + y) - (g ^ 2 * t - g' ^ 2 * y))
            = (↑u⁻¹ : R) * ((g ^ 2 + g' ^ 2) * y) := by ring
        _ = ((↑u⁻¹ : R) * (u : R)) * y := by rw [← hu]; ring
        _ = 1 * y := by rw [Units.inv_mul]
        _ = y := one_mul y
  right_inv := by
    ext ⟨q, j⟩
    · simp only [RLinearEnd.comp_apply, RLinearEnd.smul_apply, couplingWeinbergEnd,
        weinbergCurrentEnd_apply, weinbergCurrentInvEnd_apply, Prod.smul_mk, smul_eq_mul,
        RLinearEnd.id_apply]
      calc
        (↑u⁻¹ : R) * (g' ^ 2 * q + j) + (↑u⁻¹ : R) * (g ^ 2 * q - j)
            = ((↑u⁻¹ : R) * (g ^ 2 + g' ^ 2)) * q := by ring
        _ = ((↑u⁻¹ : R) * (u : R)) * q := by rw [← hu]
        _ = 1 * q := by rw [Units.inv_mul]
        _ = q := one_mul q
    · simp only [RLinearEnd.comp_apply, RLinearEnd.smul_apply, couplingWeinbergEnd,
        weinbergCurrentEnd_apply, weinbergCurrentInvEnd_apply, Prod.smul_mk, smul_eq_mul,
        RLinearEnd.id_apply]
      calc
        g ^ 2 * ((↑u⁻¹ : R) * (g' ^ 2 * q + j)) - g' ^ 2 * ((↑u⁻¹ : R) * (g ^ 2 * q - j))
            = ((↑u⁻¹ : R) * (g ^ 2 + g' ^ 2)) * j := by ring
        _ = ((↑u⁻¹ : R) * (u : R)) * j := by rw [← hu]
        _ = 1 * j := by rw [Units.inv_mul]
        _ = j := one_mul j

/-- Cleared weak-isospin `2 T₃ = diag(+1, -1)` action on a scalar electroweak doublet
`(φ⁺, φ⁰) : R × R`. -/
def twoT3DoubletEnd : RLinearEnd R (R × R) where
  toFun φ := (φ.1, -φ.2)
  map_zero' := by simp
  map_add' x y := by
    ext
    · simp
    · simp [add_comm]
  map_smul' r x := by ext <;> simp

@[simp]
theorem twoT3DoubletEnd_apply (φ : R × R) :
    twoT3DoubletEnd φ = (φ.1, -φ.2) := rfl

/-- Weak-hypercharge `Y_W = +1` (`Y = +1/2`) scalar action on `(φ⁺, φ⁰) : R × R`. -/
def yWeakDoubletEnd : RLinearEnd R (R × R) :=
  RLinearEnd.id

/-- Cleared electromagnetic charge operator `2 Q = 2 T₃ + Y_W` on `(φ⁺, φ⁰) : R × R`,
mapping `(φ⁺, φ⁰) ↦ (2 φ⁺, 0)`. -/
def twoQDoubletEnd : RLinearEnd R (R × R) :=
  twoT3DoubletEnd + yWeakDoubletEnd

/-- Cleared neutral `Z`-charge operator `2 J_Z = c_W² (2 T₃) - s_W² Y_W` on `(φ⁺, φ⁰) : R × R`. -/
def twoJZDoubletEnd (sW2 cW2 : R) : RLinearEnd R (R × R) :=
  cW2 • twoT3DoubletEnd - sW2 • yWeakDoubletEnd

/-- Pointwise bridge: at every doublet state `φ = (φ⁺, φ⁰)`, the rotated current pair
`weinbergCurrentEnd sW2 cW2 (2 T₃ φ_i, Y_W φ_i)` matches `(2 Q φ_i, 2 J_Z φ_i)` componentwise. -/
theorem doublet_weinberg_rotation_components (sW2 cW2 : R) (φ : R × R) :
    weinbergCurrentEnd sW2 cW2 ((twoT3DoubletEnd φ).1, (yWeakDoubletEnd φ).1) =
      ((twoQDoubletEnd φ).1, (twoJZDoubletEnd sW2 cW2 φ).1) ∧
    weinbergCurrentEnd sW2 cW2 ((twoT3DoubletEnd φ).2, (yWeakDoubletEnd φ).2) =
      ((twoQDoubletEnd φ).2, (twoJZDoubletEnd sW2 cW2 φ).2) := by
  constructor <;> ext <;> simp [twoQDoubletEnd, twoJZDoubletEnd, yWeakDoubletEnd]

/-- **Photon stabilization of the Higgs doublet vacuum (`qou-4b84` / `qou-zd6l`):**
every neutral Higgs doublet vacuum `(0, v₀)` (`2 T₃ = -1, Y_W = +1`) lies in `ker (2 Q)`. -/
theorem Q_annihilates_higgs_vacuum (v0 : R) :
    (twoQDoubletEnd : RLinearEnd R (R × R)) (0, v0) = (0, 0) ∧
    ((0 : R), v0) ∈ (twoQDoubletEnd : RLinearEnd R (R × R)).ker := by
  constructor
  · ext <;> simp [twoQDoubletEnd, yWeakDoubletEnd]
  · simp [RLinearEnd.mem_ker, twoQDoubletEnd, yWeakDoubletEnd]

/-- Exact kernel characterization of `2 Q` on the doublet: `φ ∈ ker (2 Q) ↔ 2 * φ.1 = 0`. -/
theorem mem_ker_twoQDoubletEnd_iff (φ : R × R) :
    φ ∈ (twoQDoubletEnd : RLinearEnd R (R × R)).ker ↔ 2 * φ.1 = 0 := by
  rcases φ with ⟨a, b⟩
  simp only [RLinearEnd.mem_ker, twoQDoubletEnd, RLinearEnd.add_apply, twoT3DoubletEnd_apply,
    yWeakDoubletEnd, RLinearEnd.id_apply, Prod.mk_add_mk, neg_add_cancel, Prod.mk_eq_zero,
    and_true]
  constructor <;> intro h <;> linear_combination h

/-- **Cleared `Z`-charge eigenvalue of the Higgs vacuum (`qou-4b84`):**
whenever `s_W² + c_W² = 1`, `(2 J_Z)(0, v₀) = (0, -v₀)` (corresponding to `J_Z (0, v₀) = -(1/2) v₀`
independently of `θ_W`). -/
theorem JZ_higgs_vacuum_eigenvalue (sW2 cW2 v0 : R) (hsum : sW2 + cW2 = 1) :
    twoJZDoubletEnd sW2 cW2 (0, v0) = (0, -v0) := by
  ext
  · simp [twoJZDoubletEnd, yWeakDoubletEnd]
  · simp only [twoJZDoubletEnd, RLinearEnd.sub_apply, RLinearEnd.smul_apply, twoT3DoubletEnd_apply,
      yWeakDoubletEnd, RLinearEnd.id_apply, Prod.smul_mk, smul_eq_mul, Prod.snd_sub]
    linear_combination -v0 * hsum

/-- **Non-vanishing `Z` coupling to the Higgs vacuum (`qou-4b84`):**
for any non-zero VEV `v₀ ≠ 0` with `s_W² + c_W² = 1`, `twoJZDoubletEnd sW2 cW2 (0, v₀) ≠ (0, 0)`. -/
theorem JZ_higgs_vacuum_nonvanishing (sW2 cW2 v0 : R) (hsum : sW2 + cW2 = 1) (hv : v0 ≠ 0) :
    twoJZDoubletEnd sW2 cW2 (0, v0) ≠ (0, 0) := by
  rw [JZ_higgs_vacuum_eigenvalue sW2 cW2 v0 hsum]
  intro h
  have hv0 : -v0 = 0 := congrArg Prod.snd h
  exact hv (neg_eq_zero.mp hv0)

end WeinbergRotation

/-! ## Section 3 (`qou-cyna`): Fermion Vector/Axial Split & Purely Left-Handed `ν ν̄ Z` Current -/

/-- All 8 chiral multiplet sectors of one generation `Λ^{even} 5 = 1 ⊕ Λ² 5 ⊕ 5̄`
in Dirac left/right chirality convention. -/
inductive SmChiralSector : Type
  | nuL
  | eL
  | uL
  | dL
  | eR
  | uR
  | dR
  | sterileNR
  deriving DecidableEq, Repr

/-- Colour multiplicity of each chiral sector (`1 + 1 + 3 + 3 + 1 + 3 + 3 + 1 = 16`). -/
def chiralColorMult : SmChiralSector → ℕ
  | .nuL => 1
  | .eL => 1
  | .uL => 3
  | .dL => 3
  | .eR => 1
  | .uR => 3
  | .dR => 3
  | .sterileNR => 1

/-- Cleared weak-isospin projection `2 T₃` on each chiral sector. -/
def chiralTwoT3 : SmChiralSector → ℤ
  | .nuL => 1
  | .eL => -1
  | .uL => 1
  | .dL => -1
  | .eR => 0
  | .uR => 0
  | .dR => 0
  | .sterileNR => 0

/-- Cleared hypercharge `6 Y` (`= 3 Y_W`, so `Q = T₃ + Y = T₃ + Y_W / 2`) on each chiral sector. -/
def chiralSixY : SmChiralSector → ℤ
  | .nuL => -3
  | .eL => -3
  | .uL => 1
  | .dL => 1
  | .eR => -6
  | .uR => 4
  | .dR => -2
  | .sterileNR => 0

/-- Cleared electric charge `6 Q` on each chiral sector. -/
def chiralSixQ : SmChiralSector → ℤ
  | .nuL => 0
  | .eL => -6
  | .uL => 4
  | .dL => -2
  | .eR => -6
  | .uR => 4
  | .dR => -2
  | .sterileNR => 0

/-- Exact cleared Gell-Mann–Nishijima law `6 Q = 3 (2 T₃) + 6 Y` and total Weyl dimension `16`
across all 8 chiral sectors. -/
theorem chiral_gellMann_nishijima_and_count_16 :
    (∀ s : SmChiralSector, chiralSixQ s = 3 * chiralTwoT3 s + chiralSixY s) ∧
    chiralColorMult .nuL + chiralColorMult .eL + chiralColorMult .uL + chiralColorMult .dL +
      chiralColorMult .eR + chiralColorMult .uR + chiralColorMult .dR +
      chiralColorMult .sterileNR = 16 := by
  refine ⟨?_, by decide⟩
  intro s
  cases s <;> decide

/-- The 5 fermion flavours of one generation `Λ^{even} 5` (`ν, e, u, d` plus the `Λ⁰ 5` sterile
singlet `N_sterile`). -/
inductive SmFermionFlavor : Type
  | nu
  | e
  | u
  | d
  | sterileN
  deriving DecidableEq, Repr

/-- Cleared left-handed weak isospin `2 T_{3L}(f)` of each fermion flavour. -/
def flavorTwoT3L : SmFermionFlavor → ℤ
  | .nu => 1
  | .e => -1
  | .u => 1
  | .d => -1
  | .sterileN => 0

/-- Cleared electric charge `6 Q(f)` of each fermion flavour. -/
def flavorSixQ : SmFermionFlavor → ℤ
  | .nu => 0
  | .e => -6
  | .u => 4
  | .d => -2
  | .sterileN => 0

section NeutralCurrentCouplings

variable {R : Type*} [CommRing R]

/-- Parametric cleared vector `Z`-coupling `2 g_V = (2 T_{3L}) - 4 Q s_W²`. -/
def cleared2gV (twoT3L qCharge sW2 : R) : R :=
  twoT3L - 4 * qCharge * sW2

/-- Parametric cleared axial `Z`-coupling `2 g_A = 2 T_{3L}`. -/
def cleared2gA (twoT3L : R) : R :=
  twoT3L

/-- Parametric cleared left-handed `Z`-coupling `2 g_L = (2 T_{3L}) - 2 Q s_W²`. -/
def cleared2gL (twoT3L qCharge sW2 : R) : R :=
  twoT3L - 2 * qCharge * sW2

/-- Parametric cleared right-handed `Z`-coupling `2 g_R = -2 Q s_W²`. -/
def cleared2gR (qCharge sW2 : R) : R :=
  -2 * qCharge * sW2

theorem cleared2gV_gA_chiral_split (twoT3L qCharge sW2 : R) :
    cleared2gV twoT3L qCharge sW2 = cleared2gL twoT3L qCharge sW2 + cleared2gR qCharge sW2 ∧
    cleared2gA twoT3L = cleared2gL twoT3L qCharge sW2 - cleared2gR qCharge sW2 ∧
    cleared2gV twoT3L qCharge sW2 - cleared2gA twoT3L = 2 * cleared2gR qCharge sW2 := by
  unfold cleared2gV cleared2gA cleared2gL cleared2gR
  refine ⟨by ring, by ring, by ring⟩

/-- Fraction-free cleared vector `Z`-coupling `6 g_V(f) = 3 (2 T_{3L}(f)) - 2 (6 Q(f)) s_W²`
across all 5 `Λ^{even} 5` fermion flavours (clearing quark `1/3` charges over any `CommRing`). -/
def cleared6gV (f : SmFermionFlavor) (sW2 : R) : R :=
  3 * (flavorTwoT3L f : R) - 2 * (flavorSixQ f : R) * sW2

/-- Fraction-free cleared axial `Z`-coupling `6 g_A(f) = 3 (2 T_{3L}(f))`. -/
def cleared6gA (f : SmFermionFlavor) : R :=
  3 * (flavorTwoT3L f : R)

/-- Fraction-free cleared left-chiral `Z`-coupling `6 g_L(f) = 3 (2 T_{3L}(f)) - (6 Q(f)) s_W²`. -/
def cleared6gL (f : SmFermionFlavor) (sW2 : R) : R :=
  3 * (flavorTwoT3L f : R) - (flavorSixQ f : R) * sW2

/-- Fraction-free cleared right-chiral `Z`-coupling `6 g_R(f) = -(6 Q(f)) s_W²`. -/
def cleared6gR (f : SmFermionFlavor) (sW2 : R) : R :=
  -(flavorSixQ f : R) * sW2

theorem cleared6gV_gA_chiral_split (f : SmFermionFlavor) (sW2 : R) :
    cleared6gV f sW2 = cleared6gL f sW2 + cleared6gR f sW2 ∧
    (cleared6gA f : R) = cleared6gL f sW2 - cleared6gR f sW2 ∧
    cleared6gV f sW2 - cleared6gA f = 2 * cleared6gR f sW2 := by
  unfold cleared6gV cleared6gA cleared6gL cleared6gR
  refine ⟨by ring, by ring, by ring⟩

/-- **Purely left-handed, `θ_W`-independent `ν ν̄ Z` neutral current (`qou-cyna`):**
for `ν_L` (`2 T_{3L} = +1, Q = 0`), `2 g_V(ν) = 2 g_A(ν) = 1` (`6 g_V(ν) = 6 g_A(ν) = 3`) for
*every* `s_W² ∈ R`, and the right-handed coupling `g_R(ν) = g_V(ν) - g_A(ν) = 0` vanishes
identically. -/
theorem neutrino_neutral_current_purely_left_handed (sW2 : R) :
    cleared2gV (1 : R) 0 sW2 = 1 ∧
    cleared2gA (1 : R) = 1 ∧
    cleared2gV (1 : R) 0 sW2 - cleared2gA (1 : R) = 0 ∧
    cleared2gR (0 : R) sW2 = 0 ∧
    cleared6gV .nu sW2 = 3 ∧
    (cleared6gA .nu : R) = 3 ∧
    cleared6gV .nu sW2 - cleared6gA .nu = 0 ∧
    cleared6gL .nu sW2 = 3 ∧
    cleared6gR .nu sW2 = 0 := by
  unfold cleared2gV cleared2gA cleared2gR cleared6gV cleared6gA cleared6gL cleared6gR
  unfold flavorTwoT3L flavorSixQ
  rw [Int.cast_zero, Int.cast_one]
  refine ⟨by ring, rfl, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- **Sterile `Λ⁰ 5 = 1` singlet decouples from `Z` (`qou-cyna`):**
all vector, axial, left-handed, and right-handed `Z` couplings vanish on `sterileN`. -/
theorem sterile_singlet_neutral_current_zero (sW2 : R) :
    cleared6gV .sterileN sW2 = 0 ∧
    (cleared6gA .sterileN : R) = 0 ∧
    cleared6gL .sterileN sW2 = 0 ∧
    cleared6gR .sterileN sW2 = 0 := by
  unfold cleared6gV cleared6gA cleared6gL cleared6gR flavorTwoT3L flavorSixQ
  simp only [Int.cast_zero]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Georgi–Glashow tree-point (`8 s_W² = 3`) vector `Z`-coupling evaluations (`qou-cyna` / `qou-zd6l`):**
at `sin² θ_W⁰ = 3/8`, `6 g_V(ν) = 3` (`2 g_V(ν) = 1`), `2 · 6 g_V(e) = 3` (`2 g_V(e) = +1/2`),
`6 g_V(u) = 0` (exact tree-level cancellation of up-quark vector `Z` coupling), and
`2 · 6 g_V(d) = -3` (`2 g_V(d) = -1/2`). -/
theorem georgiGlashow_tree_vector_couplings (sW2 : R) (hgg : 8 * sW2 = 3) :
    cleared6gV .nu sW2 = 3 ∧
    2 * cleared6gV .e sW2 = 3 ∧
    cleared6gV .u sW2 = 0 ∧
    2 * cleared6gV .d sW2 = -3 ∧
    cleared6gV .sterileN sW2 = 0 := by
  unfold cleared6gV flavorTwoT3L flavorSixQ
  simp only [Int.cast_zero, Int.cast_one, Int.cast_neg, Int.cast_ofNat]
  refine ⟨by ring, ?_, ?_, ?_, by ring⟩
  · linear_combination 3 * hgg
  · linear_combination -hgg
  · linear_combination hgg

end NeutralCurrentCouplings

/-! ## Section 4 (`qou-79ra`): Universal Tree-Level FCNC Absence & GIM Mechanism -/

section TreeLevelGIM

variable {R G : Type*} [CommRing R] [AddCommGroup G] [DistribMulAction R G]
  [SMulCommClass R R G]

/-- Scalar endomorphism `c • id_G` representing any generation-universal quantum number on a
fixed-chirality isospin sector `G`. -/
def sectorScalarEnd (c : R) : RLinearEnd R G :=
  c • RLinearEnd.id

/-- Fixed-chirality electromagnetic neutral-current endomorphism `(2 T₃ + Y_W) • id_G` on `G`. -/
def sectorTwoQEnd (twoT3 yWeak : R) : RLinearEnd R G :=
  sectorScalarEnd (twoT3 + yWeak)

/-- Fixed-chirality `Z` neutral-current endomorphism `(c_W² (2 T₃) - s_W² Y_W) • id_G` on `G`. -/
def sectorTwoJZEnd (twoT3 yWeak sW2 cW2 : R) : RLinearEnd R G :=
  sectorScalarEnd (cW2 * twoT3 - sW2 * yWeak)

/-- **Conjugation invariance of every generation-universal scalar operator (`qou-79ra`):**
for *every* family basis equivalence `U_f : RLinearEquiv R G`,
`U_f⁻¹ ∘ (c • id_G) ∘ U_f = c • id_G`. -/
theorem tree_level_fcnc_absent_scalar (c : R) (Uf : RLinearEquiv R G) :
    Uf.symm.toEnd.comp ((sectorScalarEnd (G := G) c).comp Uf.toEnd) =
      sectorScalarEnd (G := G) c := by
  ext x
  simp only [RLinearEnd.comp_apply, RLinearEquiv.symm_toEnd, sectorScalarEnd,
    RLinearEnd.smul_apply, RLinearEnd.id_apply, RLinearEnd.map_smul,
    RLinearEquiv.invEnd_apply_toEnd]

/-- **Universal tree-level FCNC absence for both `γ` (`2 Q`) and `Z` (`2 J_Z`) (`qou-79ra`):**
rotating any fixed-chirality fermion sector from gauge to mass basis by an arbitrary equivalence
`U_f : RLinearEquiv R G` leaves both `sectorTwoQEnd` and `sectorTwoJZEnd` strictly unchanged. -/
theorem tree_level_fcnc_absent_Q_and_JZ (twoT3 yWeak sW2 cW2 : R) (Uf : RLinearEquiv R G) :
    Uf.symm.toEnd.comp ((sectorTwoQEnd (G := G) twoT3 yWeak).comp Uf.toEnd) =
      sectorTwoQEnd (G := G) twoT3 yWeak ∧
    Uf.symm.toEnd.comp ((sectorTwoJZEnd (G := G) twoT3 yWeak sW2 cW2).comp Uf.toEnd) =
      sectorTwoJZEnd (G := G) twoT3 yWeak sW2 cW2 :=
  ⟨tree_level_fcnc_absent_scalar (twoT3 + yWeak) Uf,
   tree_level_fcnc_absent_scalar (cW2 * twoT3 - sW2 * yWeak) Uf⟩

omit [SMulCommClass R R G] in
/-- **Cabibbo–Kobayashi–Maskawa charged-current equivalence (`qou-79ra`):**
between left-handed down-type `d_L ≃ G` (diagonalized by `U_d`) and up-type `u_L ≃ G`
(diagonalized by `U_u`), the charged-current transition is `V_CKM := U_u.symm.trans U_d`. -/
def ckmEquiv (Uu Ud : RLinearEquiv R G) : RLinearEquiv R G :=
  Uu.symm.trans Ud

omit [SMulCommClass R R G] in
/-- **Exact two-sided GIM unitarity/invertibility of `ckmEquiv` (`qou-79ra`):**
`V_CKM.symm.trans V_CKM = refl` and `V_CKM.trans V_CKM.symm = refl`. -/
theorem ckm_gim_unitarity (Uu Ud : RLinearEquiv R G) :
    (ckmEquiv Uu Ud).symm.trans (ckmEquiv Uu Ud) = RLinearEquiv.refl R G ∧
    (ckmEquiv Uu Ud).trans (ckmEquiv Uu Ud).symm = RLinearEquiv.refl R G :=
  ⟨RLinearEquiv.symm_trans_self (ckmEquiv Uu Ud),
   RLinearEquiv.self_trans_symm (ckmEquiv Uu Ud)⟩

/-- **Glashow–Iliopoulos–Maiani mass-independent loop cancellation (`qou-79ra`):**
for any internal intermediate-generation operator decomposed into a generation-independent mass
term plus mass-splitting residual `m₀ • id_G + ΔM`, CKM conjugation leaves `m₀ • id_G` strictly
flavour-diagonal, isolating all flavour-changing effects inside `V_CKM⁻¹ ∘ ΔM ∘ V_CKM`. -/
theorem gim_mass_independent_cancellation (Uu Ud : RLinearEquiv R G)
    (m0 : R) (deltaM : RLinearEnd R G) :
    (ckmEquiv Uu Ud).symm.toEnd.comp
        (((sectorScalarEnd (G := G) m0) + deltaM).comp (ckmEquiv Uu Ud).toEnd) =
      sectorScalarEnd (G := G) m0 +
        (ckmEquiv Uu Ud).symm.toEnd.comp (deltaM.comp (ckmEquiv Uu Ud).toEnd) := by
  ext x
  simp only [RLinearEnd.comp_apply, RLinearEnd.add_apply, map_add]
  have h0 := congrArg (fun f : RLinearEnd R G => f x)
    (tree_level_fcnc_absent_scalar m0 (ckmEquiv Uu Ud))
  simp only [RLinearEnd.comp_apply] at h0
  rw [h0]

/-- When generation mass splittings vanish (`ΔM = 0`), the CKM-conjugated internal loop amplitude
reduces identically to `m₀ • id_G` with zero off-diagonal transitions. -/
theorem gim_degenerate_generations_diagonal (Uu Ud : RLinearEquiv R G) (m0 : R) :
    (ckmEquiv Uu Ud).symm.toEnd.comp
        ((sectorScalarEnd (G := G) m0).comp (ckmEquiv Uu Ud).toEnd) =
      sectorScalarEnd (G := G) m0 :=
  tree_level_fcnc_absent_scalar m0 (ckmEquiv Uu Ud)

end TreeLevelGIM

section OperatorAlgebraTwin

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- Operator-algebra twin of `ckmEquiv` in any pre-fibre `R`-algebra `E`: `V_CKM = U_u⁻¹ * U_d`. -/
def ckmUnit (Uu Ud : Eˣ) : Eˣ :=
  Uu⁻¹ * Ud

/-- In any `R`-algebra `E`, central scalar neutral currents `algebraMap R E c` are invariant under
conjugation by every basis-change unit `U : Eˣ`, and `ckmUnit Uu Ud` cancels every
generation-independent internal mass term `algebraMap R E m0`. -/
theorem algebra_tree_fcnc_and_gim_cancellation (Uu Ud : Eˣ) (c m0 : R) (deltaM : E) :
    (↑Uu⁻¹ : E) * algebraMap R E c * (Uu : E) = algebraMap R E c ∧
    (↑(ckmUnit Uu Ud)⁻¹ : E) * (algebraMap R E m0 + deltaM) * (ckmUnit Uu Ud : E) =
      algebraMap R E m0 + (↑(ckmUnit Uu Ud)⁻¹ : E) * deltaM * (ckmUnit Uu Ud : E) := by
  constructor
  · rw [mul_assoc, Algebra.commutes c (Uu : E), ← mul_assoc, Units.inv_mul, one_mul]
  · rw [mul_add, add_mul, mul_assoc (↑(ckmUnit Uu Ud)⁻¹ : E) (algebraMap R E m0) _,
      Algebra.commutes m0 (ckmUnit Uu Ud : E), ← mul_assoc (↑(ckmUnit Uu Ud)⁻¹ : E) _ _,
      Units.inv_mul, one_mul]

end OperatorAlgebraTwin

section ThreeGenerationSpecialization

variable {R : Type*} [CommRing R]

/-- Concrete 3-generation carrier `R × (R × R)` (`N_g = 3`). -/
abbrev Gen3 (R : Type*) := R × R × R

/-- Standard basis vectors `(e₁, e₂, e₃)` of `Gen3 R`. -/
def gen3Basis1 : Gen3 R := (1, 0, 0)
def gen3Basis2 : Gen3 R := (0, 1, 0)
def gen3Basis3 : Gen3 R := (0, 0, 1)

/-- **Concrete `N_g = 3` off-diagonal tree-FCNC & degenerate-GIM vanishing (`qou-79ra`):**
for *every* pair of 3-generation basis equivalences `Uu, Ud : RLinearEquiv R (Gen3 R)` and every
neutral scalar coupling or degenerate loop weight `c : R`, all six off-diagonal flavour transitions
`(1 → 2, 1 → 3, 2 → 1, 2 → 3, 3 → 1, 3 → 2)` of `(ckmEquiv Uu Ud)⁻¹ ∘ (c • id) ∘ (ckmEquiv Uu Ud)`
vanish identically. -/
theorem gen3_all_six_offDiagonal_fcnc_and_gim_zero
    (Uu Ud : RLinearEquiv R (Gen3 R)) (c : R) :
    let op := (ckmEquiv Uu Ud).symm.toEnd.comp
      ((sectorScalarEnd (G := Gen3 R) c).comp (ckmEquiv Uu Ud).toEnd)
    (op gen3Basis1).2.1 = 0 ∧
    (op gen3Basis1).2.2 = 0 ∧
    (op gen3Basis2).1 = 0 ∧
    (op gen3Basis2).2.2 = 0 ∧
    (op gen3Basis3).1 = 0 ∧
    (op gen3Basis3).2.1 = 0 := by
  dsimp only
  rw [gim_degenerate_generations_diagonal Uu Ud c]
  simp [sectorScalarEnd, gen3Basis1, gen3Basis2, gen3Basis3]

end ThreeGenerationSpecialization

/-! ## Section 5 (`qou-zd6l`): Georgi–Glashow `Λ^{even} 5` Weinberg Trace Ratio `3/8` & `5` Trace `4/3` -/

/-- Explicit enumeration of all 16 left-handed Weyl states of one generation
`Λ^{even} 5 = Λ⁰ 5 ⊕ Λ² 5 ⊕ Λ⁴ 5` (`1 + 10 + 5 = 16`). -/
inductive LambdaEven5WeylState : Type
  | nuRc       -- Λ⁰ 5 (1):  (1, 1, 0)
  | uLr        -- Λ² 5 (10): Q_L up, red
  | uLg        -- Λ² 5 (10): Q_L up, green
  | uLb        -- Λ² 5 (10): Q_L up, blue
  | dLr        -- Λ² 5 (10): Q_L down, red
  | dLg        -- Λ² 5 (10): Q_L down, green
  | dLb        -- Λ² 5 (10): Q_L down, blue
  | uRcr       -- Λ² 5 (10): u_R^c, anti-red
  | uRcg       -- Λ² 5 (10): u_R^c, anti-green
  | uRcb       -- Λ² 5 (10): u_R^c, anti-blue
  | eRc        -- Λ² 5 (10): e_R^c
  | dRcr       -- Λ⁴ 5 (5̄):  d_R^c, anti-red
  | dRcg       -- Λ⁴ 5 (5̄):  d_R^c, anti-green
  | dRcb       -- Λ⁴ 5 (5̄):  d_R^c, anti-blue
  | nuL        -- Λ⁴ 5 (5̄):  L_L neutrino
  | eL         -- Λ⁴ 5 (5̄):  L_L charged lepton
  deriving DecidableEq, Repr

/-- Canonical duplicate-free list of all 16 Weyl states of one `Λ^{even} 5` generation. -/
def allLambdaEven5States : List LambdaEven5WeylState :=
  [ .nuRc,
    .uLr, .uLg, .uLb, .dLr, .dLg, .dLb, .uRcr, .uRcg, .uRcb, .eRc,
    .dRcr, .dRcg, .dRcb, .nuL, .eL ]

/-- Exterior degree `2k ∈ {0, 2, 4}` in `Λ^{even} 5` of each Weyl state. -/
def stateExteriorDeg : LambdaEven5WeylState → ℕ
  | .nuRc => 0
  | .uLr | .uLg | .uLb | .dLr | .dLg | .dLb | .uRcr | .uRcg | .uRcb | .eRc => 2
  | .dRcr | .dRcg | .dRcb | .nuL | .eL => 4

/-- Cleared weak-isospin `6 T₃` (`= 3 * (2 T₃)`) of each left-handed Weyl state. -/
def stateSixT3 : LambdaEven5WeylState → ℤ
  | .uLr | .uLg | .uLb | .nuL => 3
  | .dLr | .dLg | .dLb | .eL => -3
  | .nuRc | .uRcr | .uRcg | .uRcb | .eRc | .dRcr | .dRcg | .dRcb => 0

/-- Cleared hypercharge `6 Y` of each left-handed Weyl state. -/
def stateSixY : LambdaEven5WeylState → ℤ
  | .nuRc => 0
  | .uLr | .uLg | .uLb | .dLr | .dLg | .dLb => 1
  | .uRcr | .uRcg | .uRcb => -4
  | .eRc => 6
  | .dRcr | .dRcg | .dRcb => 2
  | .nuL | .eL => -3

/-- Cleared electric charge `6 Q = 6 T₃ + 6 Y` of each left-handed Weyl state. -/
def stateSixQ : LambdaEven5WeylState → ℤ
  | .nuRc | .nuL => 0
  | .uLr | .uLg | .uLb => 4
  | .dLr | .dLg | .dLb => -2
  | .uRcr | .uRcg | .uRcb => -4
  | .eRc => 6
  | .dRcr | .dRcg | .dRcb => 2
  | .eL => -6

/-- Cleared trace `∑ (6 T₃)²` across any list of `Λ^{even} 5` Weyl states. -/
def sumSixT3Sq (xs : List LambdaEven5WeylState) : ℤ :=
  (xs.map fun s => (stateSixT3 s) ^ 2).sum

/-- Cleared trace `∑ (6 Q)²` across any list of `Λ^{even} 5` Weyl states. -/
def sumSixQSq (xs : List LambdaEven5WeylState) : ℤ :=
  (xs.map fun s => (stateSixQ s) ^ 2).sum

/-- Completeness, exterior-rank partition `1 + 10 + 5 = 16`, and Gell-Mann–Nishijima consistency
on `allLambdaEven5States`. -/
theorem lambdaEven5_enumeration_complete_16 :
    allLambdaEven5States.length = 16 ∧
    allLambdaEven5States.Nodup ∧
    (∀ s : LambdaEven5WeylState, s ∈ allLambdaEven5States) ∧
    (∀ s : LambdaEven5WeylState, stateSixQ s = stateSixT3 s + stateSixY s) ∧
    (allLambdaEven5States.filter (fun s => stateExteriorDeg s == 0)).length = Nat.choose 5 0 ∧
    (allLambdaEven5States.filter (fun s => stateExteriorDeg s == 2)).length = Nat.choose 5 2 ∧
    (allLambdaEven5States.filter (fun s => stateExteriorDeg s == 4)).length = Nat.choose 5 4 := by
  refine ⟨by decide, by decide, ?_, ?_, by decide, by decide, by decide⟩
  · intro s; cases s <;> decide
  · intro s; cases s <;> decide

/-- **Georgi–Glashow `Λ^{even} 5` cleared Weinberg trace ratio `3/8` (`qou-zd6l`):**
across the 16 states of one generation `Λ^{even} 5` (and identically on the 15 non-sterile states,
on `Λ² 5 = 10` alone, and on `Λ⁴ 5 = 5̄` alone),
`∑ (6 T₃)² = 72` (`∑ T₃² = 2`), `∑ (6 Q)² = 192` (`∑ Q² = 16/3`), and
`8 · ∑ (6 T₃)² = 3 · ∑ (6 Q)²` (`576 = 576`). -/
theorem lambdaEven5_weinberg_trace_ratio_int :
    sumSixT3Sq allLambdaEven5States = 72 ∧
    sumSixQSq allLambdaEven5States = 192 ∧
    8 * sumSixT3Sq allLambdaEven5States = 3 * sumSixQSq allLambdaEven5States ∧
    sumSixT3Sq (allLambdaEven5States.filter (fun s => stateExteriorDeg s != 0)) = 72 ∧
    sumSixQSq (allLambdaEven5States.filter (fun s => stateExteriorDeg s != 0)) = 192 ∧
    8 * sumSixT3Sq (allLambdaEven5States.filter (fun s => stateExteriorDeg s == 2)) =
      3 * sumSixQSq (allLambdaEven5States.filter (fun s => stateExteriorDeg s == 2)) ∧
    8 * sumSixT3Sq (allLambdaEven5States.filter (fun s => stateExteriorDeg s == 4)) =
      3 * sumSixQSq (allLambdaEven5States.filter (fun s => stateExteriorDeg s == 4)) := by
  decide

/-- **Multi-generation `[CommRing R]` Weinberg trace ratio `3/8` (`qou-zd6l`):**
for any commutative ring `R` and any generation count `nGen : ℕ`, the `nGen`-generation traces
`tr_{N_g}((6 T₃)²)` and `tr_{N_g}((6 Q)²)` satisfy `8 · tr((6 T₃)²) = 3 · tr((6 Q)²)`, and any
`sW2 : R` satisfying `tr((6 Q)²) · sW2 = tr((6 T₃)²)` satisfies `(nGen : R) * 24 * (8 * sW2 - 3) = 0`. -/
theorem lambdaEven5_weinberg_trace_ratio_commRing {R : Type*} [CommRing R] (nGen : ℕ) :
    8 * ((nGen : R) * (sumSixT3Sq allLambdaEven5States : R)) =
      3 * ((nGen : R) * (sumSixQSq allLambdaEven5States : R)) ∧
    ∀ sW2 : R,
      ((nGen : R) * (sumSixQSq allLambdaEven5States : R)) * sW2 =
        (nGen : R) * (sumSixT3Sq allLambdaEven5States : R) →
      (nGen : R) * 24 * (8 * sW2 - 3) = 0 := by
  have hT3 : sumSixT3Sq allLambdaEven5States = 72 := lambdaEven5_weinberg_trace_ratio_int.1
  have hQ : sumSixQSq allLambdaEven5States = 192 := lambdaEven5_weinberg_trace_ratio_int.2.1
  rw [hT3, hQ]
  simp only [Int.cast_ofNat]
  refine ⟨by ring, ?_⟩
  intro sW2 hs
  linear_combination hs

/-- The 5 basis states of the fundamental handle module `5 = W ⊕ V` (`dim W = 3` colour triplet,
`dim V = 2` weak-isospin doublet). -/
inductive Fund5State : Type
  | w1
  | w2
  | w3
  | vUp
  | vDown
  deriving DecidableEq, Repr

def allFund5States : List Fund5State :=
  [.w1, .w2, .w3, .vUp, .vDown]

/-- Cleared electric charge `3 Q` on `5 = W ⊕ V` (`(-1, -1, -1, +3, 0)`). -/
def fund5ThreeQ : Fund5State → ℤ
  | .w1 | .w2 | .w3 => -1
  | .vUp => 3
  | .vDown => 0

/-- Cleared weak-isospin `6 T₃` on `5 = W ⊕ V` (`(0, 0, 0, +3, -3)`). -/
def fund5SixT3 : Fund5State → ℤ
  | .w1 | .w2 | .w3 => 0
  | .vUp => 3
  | .vDown => -3

/-- Cleared electric charge `6 Q = 2 * (3 Q)` on `5 = W ⊕ V`. -/
def fund5SixQ (s : Fund5State) : ℤ :=
  2 * fund5ThreeQ s

def sumFund5ThreeQSq : ℤ :=
  (allFund5States.map fun s => (fund5ThreeQ s) ^ 2).sum

def sumFund5SixT3Sq : ℤ :=
  (allFund5States.map fun s => (fund5SixT3 s) ^ 2).sum

def sumFund5SixQSq : ℤ :=
  (allFund5States.map fun s => (fund5SixQ s) ^ 2).sum

/-- **Fundamental `5 = W ⊕ V` trace `tr_5(Q²) = 4/3` (`F8`) and Dynkin factor-4 bridge to
`Λ^{even} 5` (`qou-zd6l`):**
`∑_5 (3 Q)² = 12` (so `9 · tr_5(Q²) = 12`, i.e. `tr_5(Q²) = 4/3`),
`8 · ∑_5 (6 T₃)² = 3 · ∑_5 (6 Q)² = 144`, and `Λ^{even} 5` carries exactly `4×` both squared-charge
traces (`72 = 4 × 18` and `192 = 4 × 48`). -/
theorem fund5_trace_four_thirds_and_lambdaEven5_bridge :
    allFund5States.length = 5 ∧
    sumFund5ThreeQSq = 12 ∧
    sumFund5SixT3Sq = 18 ∧
    sumFund5SixQSq = 48 ∧
    8 * sumFund5SixT3Sq = 3 * sumFund5SixQSq ∧
    sumSixT3Sq allLambdaEven5States = 4 * sumFund5SixT3Sq ∧
    sumSixQSq allLambdaEven5States = 4 * sumFund5SixQSq := by
  decide

end QOU.StandardModel.WeinbergRotationAndTreeLevelGIM
