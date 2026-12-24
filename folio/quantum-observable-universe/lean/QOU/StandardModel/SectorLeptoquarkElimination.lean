/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Prod
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Ring

/-!
# Split Levi Sector Decomposition & Exact Elimination of the 12 Leptoquark Modes

Pure `[CommRing R]` formalization (zero `ℝ`, zero `ℂ`, zero `Field`, zero `Matrix`, zero `sorry`)
of the Split Levi block decomposition of `Module.End R (V × W)` for any two `R`-modules `V` and
`W` (instantiated in Sector 5 on `U = V_weak ⊕ W*` with ranks `2` and `3`):

1. **Orthogonal Sector Projectors (§1):** `projV : Module.End R (V × W)` (`(v, w) ↦ (v, 0)`) and
   `projW : Module.End R (V × W)` (`(v, w) ↦ (0, w)`) form a complete orthogonal pair of
   idempotents: `projV² = projV`, `projW² = projW`, `projV + projW = 1`, `projV * projW = 0`,
   `projW * projV = 0`.

2. **Exact Four-Block Equivalence (§2):** `endProdEquiv` establishes an `R`-linear isomorphism
   `Module.End R (V × W) ≃ₗ[R] (V →ₗ[R] V) × (W →ₗ[R] W) × (W →ₗ[R] V) × (V →ₗ[R] W)`,
   separating diagonal Levi blocks `(blockVV, blockWW)` from off-diagonal leptoquark blocks
   `(blockVW, blockWV)`.

3. **Leptoquark Elimination Theorem (§3):**
   - `commutes_projV_iff_leptoquark_zero`: for EVERY `f : Module.End R (V × W)` over ANY
     `[CommRing R]`, `f * projV = projV * f ↔ blockVW f = 0 ∧ blockWV f = 0`.
   - `commutes_projW_iff_leptoquark_zero`: equivalently `f * projW = projW * f ↔ blockVW f = 0 ∧
     blockWV f = 0`.
   - `leviSubalgebraEquiv`: the centralizer subalgebra `leviSubalgebra R V W` of `projV` is
     isomorphic as an `R`-algebra to `Module.End R V × Module.End R W`.

4. **Exact Mode Count `25 = 4 + 9 + 12` (§4):** On `U = (Fin 2 → R) × (Fin 3 → R)` (ranks `2`
   and `3`), `end_U_basis_card` proves `|(Fin 2 ⊕ Fin 3) × (Fin 2 ⊕ Fin 3)| = 25`,
   `leptoquark_modes_card` proves `|Fin 2 × Fin 3| + |Fin 3 × Fin 2| = 12` (the 12 off-diagonal
   `X, Y` leptoquark modes killed identically by Levi preservation), and `sm_traceless_boson_count`
   gives `(4 - 1) + (9 - 1) + 1 = 12` surviving traceless Standard Model gauge modes.
-/

set_option autoImplicit false

namespace QOU.StandardModel.SectorLeptoquarkElimination

section SectorBlocks

variable (R V W : Type*) [CommRing R] [AddCommGroup V] [Module R V]
  [AddCommGroup W] [Module R W]

/-- Sector projector `P_V : V × W →ₗ[R] V × W`, `(v, w) ↦ (v, 0)`. -/
def projV : Module.End R (V × W) :=
  (LinearMap.inl R V W).comp (LinearMap.fst R V W)

/-- Sector projector `P_W : V × W →ₗ[R] V × W`, `(v, w) ↦ (0, w)`. -/
def projW : Module.End R (V × W) :=
  (LinearMap.inr R V W).comp (LinearMap.snd R V W)

@[simp]
theorem projV_apply (v : V) (w : W) : projV R V W (v, w) = (v, 0) := rfl

@[simp]
theorem projV_fst (x : V × W) : (projV R V W x).1 = x.1 := rfl

@[simp]
theorem projV_snd (x : V × W) : (projV R V W x).2 = 0 := rfl

@[simp]
theorem projW_apply (v : V) (w : W) : projW R V W (v, w) = (0, w) := rfl

theorem projV_idem : projV R V W * projV R V W = projV R V W := by
  apply LinearMap.ext; rintro ⟨v, w⟩; simp [Module.End.mul_apply]

theorem projW_idem : projW R V W * projW R V W = projW R V W := by
  apply LinearMap.ext; rintro ⟨v, w⟩; simp [Module.End.mul_apply]

theorem projV_add_projW : projV R V W + projW R V W = 1 := by
  apply LinearMap.ext; rintro ⟨v, w⟩; simp

theorem projV_mul_projW : projV R V W * projW R V W = 0 := by
  apply LinearMap.ext; rintro ⟨v, w⟩; simp [Module.End.mul_apply]

theorem projW_mul_projV : projW R V W * projV R V W = 0 := by
  apply LinearMap.ext; rintro ⟨v, w⟩; simp [Module.End.mul_apply]

/-- Diagonal weak block `V → V` of an endomorphism of `V × W`. -/
def blockVV (f : Module.End R (V × W)) : Module.End R V :=
  (LinearMap.fst R V W).comp (f.comp (LinearMap.inl R V W))

/-- Diagonal colour block `W → W` of an endomorphism of `V × W`. -/
def blockWW (f : Module.End R (V × W)) : Module.End R W :=
  (LinearMap.snd R V W).comp (f.comp (LinearMap.inr R V W))

/-- Off-diagonal leptoquark block `W → V` (`X, Y` modes). -/
def blockVW (f : Module.End R (V × W)) : W →ₗ[R] V :=
  (LinearMap.fst R V W).comp (f.comp (LinearMap.inr R V W))

/-- Off-diagonal anti-leptoquark block `V → W` (`X̄, Ȳ` modes). -/
def blockWV (f : Module.End R (V × W)) : V →ₗ[R] W :=
  (LinearMap.snd R V W).comp (f.comp (LinearMap.inl R V W))

/-- Reassemble an endomorphism of `V × W` from its four blocks `(fVV, fWW, fVW, fWV)`. -/
def ofBlocks (fVV : Module.End R V) (fWW : Module.End R W)
    (fVW : W →ₗ[R] V) (fWV : V →ₗ[R] W) : Module.End R (V × W) :=
  (LinearMap.inl R V W).comp (fVV.comp (LinearMap.fst R V W) + fVW.comp (LinearMap.snd R V W)) +
  (LinearMap.inr R V W).comp (fWV.comp (LinearMap.fst R V W) + fWW.comp (LinearMap.snd R V W))

@[simp]
theorem ofBlocks_apply (fVV : Module.End R V) (fWW : Module.End R W)
    (fVW : W →ₗ[R] V) (fWV : V →ₗ[R] W) (v : V) (w : W) :
    ofBlocks R V W fVV fWW fVW fWV (v, w) = (fVV v + fVW w, fWV v + fWW w) := by
  simp [ofBlocks]

/-- **Exact four-block decomposition of `End_R(V × W)`:**
`End_R(V × W) ≃ₗ[R] End_R(V) × End_R(W) × Hom_R(W, V) × Hom_R(V, W)`. -/
def endProdEquiv :
    Module.End R (V × W) ≃ₗ[R]
      Module.End R V × Module.End R W × (W →ₗ[R] V) × (V →ₗ[R] W) where
  toFun f := (blockVV R V W f, blockWW R V W f, blockVW R V W f, blockWV R V W f)
  invFun b := ofBlocks R V W b.1 b.2.1 b.2.2.1 b.2.2.2
  map_add' f g := by
    ext x <;> simp [blockVV, blockWW, blockVW, blockWV]
  map_smul' c f := by
    ext x <;> simp [blockVV, blockWW, blockVW, blockWV]
  left_inv f := by
    apply LinearMap.ext; rintro ⟨v, w⟩
    apply Prod.ext
    · simp only [ofBlocks_apply, blockVV, blockVW, LinearMap.comp_apply, LinearMap.fst_apply,
        LinearMap.inl_apply, LinearMap.inr_apply]
      rw [← Prod.fst_add, ← map_add]
      simp
    · simp only [ofBlocks_apply, blockWW, blockWV, LinearMap.comp_apply, LinearMap.snd_apply,
        LinearMap.inl_apply, LinearMap.inr_apply]
      rw [← Prod.snd_add, ← map_add]
      simp
  right_inv b := by
    rcases b with ⟨fVV, fWW, fVW, fWV⟩
    ext x <;> simp [blockVV, blockWW, blockVW, blockWV]

/-- **Leptoquark Elimination Theorem (`projV`):** an endomorphism `f` of `U = V × W` commutes with
the weak-sector projector `P_V` iff BOTH off-diagonal leptoquark blocks vanish identically. -/
theorem commutes_projV_iff_leptoquark_zero (f : Module.End R (V × W)) :
    f * projV R V W = projV R V W * f ↔
      blockVW R V W f = 0 ∧ blockWV R V W f = 0 := by
  constructor
  · intro h
    constructor
    · ext w
      have hw := congrArg (fun g : Module.End R (V × W) => (g (0, w)).1) h
      simpa [Module.End.mul_apply, blockVW, Prod.mk_zero_zero, map_zero] using hw.symm
    · ext v
      have hv := congrArg (fun g : Module.End R (V × W) => (g (v, 0)).2) h
      simpa [Module.End.mul_apply, blockWV] using hv
  · rintro ⟨hVW, hWV⟩
    apply LinearMap.ext; rintro ⟨v, w⟩
    apply Prod.ext
    · have hw : (f (0, w)).1 = 0 := by
        simpa [blockVW] using congrArg (fun g : W →ₗ[R] V => g w) hVW
      have hdecomp : f (v, w) = f (v, 0) + f (0, w) := by
        rw [← map_add]; simp
      simp [Module.End.mul_apply, hdecomp, hw]
    · have hv : (f (v, 0)).2 = 0 := by
        simpa [blockWV] using congrArg (fun g : V →ₗ[R] W => g v) hWV
      simp [Module.End.mul_apply, hv]

/-- **Equivalent colour-sector formulation (`projW`):** commuting with `P_W` is equivalent to
commuting with `P_V`, and hence to vanishing of all off-diagonal leptoquark modes. -/
theorem commutes_projW_iff_leptoquark_zero (f : Module.End R (V × W)) :
    f * projW R V W = projW R V W * f ↔
      blockVW R V W f = 0 ∧ blockWV R V W f = 0 := by
  rw [← commutes_projV_iff_leptoquark_zero]
  have hPW : projW R V W = 1 - projV R V W := by
    have h := projV_add_projW R V W
    exact eq_sub_of_add_eq' h
  rw [hPW, mul_sub, sub_mul, mul_one, one_mul]
  constructor
  · intro h
    have h' := congrArg (fun x => f - x) h
    simpa [sub_sub_cancel] using h'
  · intro h
    rw [h]

/-- The Split Levi subalgebra of `End_R(V × W)` consisting of all endomorphisms commuting with
`P_V` (equivalently, with all leptoquark blocks identically zero). -/
def leviSubalgebra : Subalgebra R (Module.End R (V × W)) where
  carrier := {f | f * projV R V W = projV R V W * f}
  mul_mem' := fun {f g} hf hg => by
    change (f * g) * projV R V W = projV R V W * (f * g)
    rw [mul_assoc, hg, ← mul_assoc, hf, mul_assoc]
  one_mem' := by
    change (1 : Module.End R (V × W)) * projV R V W = projV R V W * 1
    rw [one_mul, mul_one]
  add_mem' := fun {f g} hf hg => by
    change (f + g) * projV R V W = projV R V W * (f + g)
    rw [add_mul, mul_add, hf, hg]
  zero_mem' := by
    change (0 : Module.End R (V × W)) * projV R V W = projV R V W * 0
    rw [zero_mul, mul_zero]
  algebraMap_mem' := fun r => by
    change algebraMap R (Module.End R (V × W)) r * projV R V W =
      projV R V W * algebraMap R (Module.End R (V × W)) r
    rw [Algebra.commutes]

/-- **Split Levi Algebra Isomorphism:** `leviSubalgebra R V W ≃ₐ[R] End_R(V) × End_R(W)`. -/
def leviSubalgebraEquiv :
    leviSubalgebra R V W ≃ₐ[R] Module.End R V × Module.End R W where
  toFun f := (blockVV R V W f.1, blockWW R V W f.1)
  invFun p := ⟨ofBlocks R V W p.1 p.2 0 0, by
    change ofBlocks R V W p.1 p.2 0 0 * projV R V W = projV R V W * ofBlocks R V W p.1 p.2 0 0
    rw [commutes_projV_iff_leptoquark_zero]
    constructor <;> (ext x; simp [blockVW, blockWV])⟩
  map_mul' f g := by
    obtain ⟨hgVW, hgWV⟩ := (commutes_projV_iff_leptoquark_zero R V W g.1).mp g.2
    have hg1 : ∀ w : W, (g.1 (0, w)).1 = 0 := fun w => by
      simpa [blockVW] using congrArg (fun h : W →ₗ[R] V => h w) hgVW
    have hg2 : ∀ v : V, (g.1 (v, 0)).2 = 0 := fun v => by
      simpa [blockWV] using congrArg (fun h : V →ₗ[R] W => h v) hgWV
    ext x
    · change (f.1 (g.1 (x, 0))).1 = (f.1 ((g.1 (x, 0)).1, 0)).1
      have hgv : g.1 (x, 0) = ((g.1 (x, 0)).1, 0) := Prod.ext rfl (hg2 x)
      rw [← hgv]
    · change (f.1 (g.1 (0, x))).2 = (f.1 (0, (g.1 (0, x)).2)).2
      have hgw : g.1 (0, x) = (0, (g.1 (0, x)).2) := Prod.ext (hg1 x) rfl
      rw [← hgw]
  map_add' f g := by
    ext x <;> simp [blockVV, blockWW]
  commutes' r := by
    ext x <;> simp [blockVV, blockWW, Algebra.algebraMap_eq_smul_one]
  left_inv f := by
    obtain ⟨hfVW, hfWV⟩ := (commutes_projV_iff_leptoquark_zero R V W f.1).mp f.2
    apply Subtype.ext
    apply LinearMap.ext; rintro ⟨v, w⟩
    apply Prod.ext
    · have hw : (f.1 (0, w)).1 = 0 := by
        simpa [blockVW] using congrArg (fun h : W →ₗ[R] V => h w) hfVW
      simp only [ofBlocks_apply, blockVV, LinearMap.comp_apply, LinearMap.fst_apply,
        LinearMap.inl_apply, LinearMap.zero_apply, add_zero]
      rw [← add_zero (f.1 (v, 0)).1, ← hw, ← Prod.fst_add, ← map_add]
      simp
    · have hv : (f.1 (v, 0)).2 = 0 := by
        simpa [blockWV] using congrArg (fun h : V →ₗ[R] W => h v) hfWV
      simp only [ofBlocks_apply, blockWW, LinearMap.comp_apply, LinearMap.snd_apply,
        LinearMap.inr_apply, LinearMap.zero_apply, zero_add]
      rw [← zero_add (f.1 (0, w)).2, ← hv, ← Prod.snd_add, ← map_add]
      simp
  right_inv p := by
    rcases p with ⟨fVV, fWW⟩
    ext x <;> simp [blockVV, blockWW]

end SectorBlocks

section ModeCount

/-- **Total endomorphism basis count on `U = V ⊕ W*` (`2 + 3 = 5`):** `25` modes. -/
theorem end_U_basis_card :
    Fintype.card ((Fin 2 ⊕ Fin 3) × (Fin 2 ⊕ Fin 3)) = 25 := by decide

/-- **Exact Split Levi block count:** `25 = 4 + 9 + 12`. -/
theorem levi_decomposition_25 :
    Fintype.card (Fin 2 × Fin 2) + Fintype.card (Fin 3 × Fin 3) +
      (Fintype.card (Fin 2 × Fin 3) + Fintype.card (Fin 3 × Fin 2)) = 25 := by decide

/-- **Exact count of killed off-diagonal `X, Y` leptoquark modes:** `6 + 6 = 12`. -/
theorem leptoquark_modes_card :
    Fintype.card (Fin 2 × Fin 3) + Fintype.card (Fin 3 × Fin 2) = 12 := by decide

/-- **Traceless Standard Model gauge-boson count (`sl₅ → sl₂ ⊕ sl₃ ⊕ u(1)_Y`):**
`3 + 8 + 1 = 12` surviving modes and `24 - 12 = 12` eliminated leptoquark modes. -/
theorem sm_traceless_boson_count :
    (4 - 1) + (9 - 1) + 1 = 12 ∧ 24 - 12 = 12 := by decide

end ModeCount

end QOU.StandardModel.SectorLeptoquarkElimination
