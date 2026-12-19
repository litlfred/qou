import BraidKnotOctonion.MurphyCellular

/-!
# The Gram form of a cell module and its radical

Bean `qou-img9`, the rest of step 1 of the Hecke-core order in
`docs/plans/2026-12-15-hecke-canonical-presentation-migration.md` (§7): the Gram form on
the cell module `S^λ` (`MurphyCellular.cellModule`) and its radical.

Fix a partition `p` of `n + 1` with shape `λ`, and let `κ : H → K` be the Murphy coordinate at
`m_{t^λ t^λ} = x_λ` (`kappa`). For `y, x ∈ H` put `⟨y, x⟩ = κ(y* x)`.

* `κ` vanishes on `H^{>λ}` (`kappa_eq_zero_of_mem`), because `H^{>λ}` is spanned by Murphy
  basis vectors of other shapes (`MurphyCellular.idealAbove_eq_span_image`). As `H^{>λ}` is a
  two-sided ideal fixed by `*`, the form descends to `H / H^{>λ}` in both arguments, and
  restricts to the cell module: `gram`.
* `κ(z*) = κ(z)` (`kappa_hstar`): `*` sends `m_{uv}` to `m_{vu}` and so fixes the coordinate at
  `(t^λ, t^λ)`. Hence the form is **symmetric** (`gram_symm`).
* It is **invariant**: `⟨h·x, y⟩ = ⟨x, h*·y⟩` (`gram_smul_left`), since `(h y)* x = y* (h* x)`.
* So its **radical** `rad S^λ = {x : ⟨x, y⟩ = 0 for all y}` is an `H`-submodule of `S^λ`
  (`radical`). On the standard basis the form reads `⟨m_{s t^λ}, m_{t t^λ}⟩ = κ(m_{t^λ s} m_{t t^λ})`
  (`gram_cellBasis`).

This is the Graham–Lehrer bilinear form (Mathas 1999, §2.1, Prop. 2.9): defined here directly as
a coordinate of `y* x`, so that symmetry and invariance are one-line consequences of the cellular
structure, with no division.

Ring-first: any commutative ring `K`, `q` a unit.

-- Ref: [mathas1999] Mathas (1999), §2.1 and Prop. 2.9; Graham–Lehrer, Invent. Math. 123 (1996),
-- Prop. 2.4
-/

namespace QOU.BraidKnot.MurphyGram

open QOU.Hecke.TwBasis
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul hstar_hstar hstar_add hstar_smul)
open QOU.BraidKnot.MurphySpanning (starLin mStar hstar_mStar idealAbove idealAbove_mul_mem
  hstar_mem_idealAbove)
open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex)
open QOU.BraidKnot.MurphyBasis (murphyBasis murphyBasis_apply murphyStarFamily)
open QOU.BraidKnot.MurphyCellular

variable {n : ℕ} (K : Type*) [CommRing K] (q : K) [Invertible q]

/-! ### 1. The coordinate at `x_λ` -/

/-- The index of `m_{t^λ t^λ} = x_λ` in the Murphy basis. -/
noncomputable def refIdx (p : Nat.Partition (n + 1)) : MurphyIndex (n + 1) :=
  cellIndex p (refSYT p)

/-- **`κ`**: the Murphy coordinate at `m_{t^λ t^λ}`. -/
noncomputable def kappa (p : Nat.Partition (n + 1)) :
    QOU.Hecke.IwahoriHecke K q n →ₗ[K] K :=
  (murphyBasis (n := n) K q).coord (refIdx p)

/-- **`κ` vanishes on `H^{>λ}`.** -/
theorem kappa_eq_zero_of_mem (p : Nat.Partition (n + 1)) {y : QOU.Hecke.IwahoriHecke K q n}
    (hy : y ∈ idealAbove K q (shape p)) : kappa K q p y = 0 := by
  rw [idealAbove_eq_span_image, Module.Basis.mem_span_image] at hy
  rw [kappa, Module.Basis.coord_apply]
  by_contra h
  exact (QOU.BraidKnot.PartitionLexWellFounded.instIsIrreflLexGtOn (n + 1)).irrefl _
    (hy (Finsupp.mem_support_iff.2 h))

/-- The transpose of a Murphy index. -/
def swapIdx (x : MurphyIndex (n + 1)) : MurphyIndex (n + 1) := ⟨x.1, (x.2.2, x.2.1)⟩

theorem swapIdx_swapIdx (x : MurphyIndex (n + 1)) : swapIdx (swapIdx x) = x := rfl

/-- **`m_{uv}* = m_{vu}`** on the Murphy basis. -/
theorem hstar_murphyBasis (x : MurphyIndex (n + 1)) :
    hstar K q n (murphyBasis (n := n) K q x) = murphyBasis (n := n) K q (swapIdx x) := by
  rw [murphyBasis_apply, murphyBasis_apply]
  exact hstar_mStar K q _ _ _ _

/-- **`κ(z*) = κ(z)`**: `*` permutes the Murphy basis by transposing the index, which fixes
`(t^λ, t^λ)`. -/
theorem kappa_hstar (p : Nat.Partition (n + 1)) (z : QOU.Hecke.IwahoriHecke K q n) :
    kappa K q p (hstar K q n z) = kappa K q p z := by
  have h : kappa K q p ∘ₗ starLin K q = kappa K q p := by
    refine (murphyBasis (n := n) K q).ext fun x => ?_
    simp only [LinearMap.coe_comp, Function.comp_apply, starLin, LinearMap.coe_mk,
      AddHom.coe_mk, hstar_murphyBasis, kappa, Module.Basis.coord_apply,
      Module.Basis.repr_self]
    have : swapIdx x = refIdx p ↔ x = refIdx p := by
      constructor
      · intro hx
        have := congrArg swapIdx hx
        rwa [swapIdx_swapIdx] at this
      · intro hx; rw [hx]; rfl
    by_cases hx : x = refIdx p
    · subst hx; rfl
    · have h1 : swapIdx x ≠ refIdx p := fun h => hx (this.1 h)
      rw [Finsupp.single_eq_of_ne' h1, Finsupp.single_eq_of_ne' hx]
  exact congrArg (fun f => f z) h

/-! ### 2. The form on `H`, and its descent -/

/-- **The form `⟨y, x⟩ = κ(y* x)` on `H`.** -/
noncomputable def formH (p : Nat.Partition (n + 1)) :
    QOU.Hecke.IwahoriHecke K q n →ₗ[K] QOU.Hecke.IwahoriHecke K q n →ₗ[K] K :=
  LinearMap.mk₂ K (fun y x => kappa K q p (hstar K q n y * x))
    (fun y y' x => by simp only [hstar_add, add_mul, map_add])
    (fun c y x => by simp only [hstar_smul, smul_mul_assoc, map_smul, smul_eq_mul])
    (fun y x x' => by simp only [mul_add, map_add])
    (fun c y x => by simp only [mul_smul_comm, map_smul, smul_eq_mul])

@[simp] theorem formH_apply (p : Nat.Partition (n + 1)) (y x : QOU.Hecke.IwahoriHecke K q n) :
    formH K q p y x = kappa K q p (hstar K q n y * x) := rfl

/-- `H^{>λ}` as a `K`-submodule, the kernel of the descent. -/
noncomputable abbrev idealK (p : Nat.Partition (n + 1)) :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  (idealAboveL K q p).restrictScalars K

theorem formH_right_eq_zero (p : Nat.Partition (n + 1)) (y : QOU.Hecke.IwahoriHecke K q n)
    {x : QOU.Hecke.IwahoriHecke K q n} (hx : x ∈ idealK K q p) : formH K q p y x = 0 := by
  rw [formH_apply]
  refine kappa_eq_zero_of_mem K q p ?_
  simpa using idealAbove_mul_mem K q (shape p) (hstar K q n y) 1 hx

theorem formH_left_eq_zero (p : Nat.Partition (n + 1)) {y : QOU.Hecke.IwahoriHecke K q n}
    (hy : y ∈ idealK K q p) (x : QOU.Hecke.IwahoriHecke K q n) : formH K q p y x = 0 := by
  rw [formH_apply]
  refine kappa_eq_zero_of_mem K q p ?_
  simpa using idealAbove_mul_mem K q (shape p) 1 x (hstar_mem_idealAbove K q (shape p) hy)

/-- The form descended in the right argument. -/
noncomputable def formR (p : Nat.Partition (n + 1)) :
    QOU.Hecke.IwahoriHecke K q n →ₗ[K] (QOU.Hecke.IwahoriHecke K q n ⧸ idealK K q p) →ₗ[K] K where
  toFun y := (idealK K q p).liftQ (formH K q p y) fun x hx =>
    (LinearMap.mem_ker).2 (formH_right_eq_zero K q p y hx)
  map_add' y y' := by
    refine Submodule.linearMap_qext _ (LinearMap.ext fun x => ?_)
    simp [map_add]
  map_smul' c y := by
    refine Submodule.linearMap_qext _ (LinearMap.ext fun x => ?_)
    simp [map_smul]

/-- **The form on `H / H^{>λ}`**, descended in both arguments. -/
noncomputable def formQ (p : Nat.Partition (n + 1)) :
    (QOU.Hecke.IwahoriHecke K q n ⧸ idealK K q p) →ₗ[K]
      (QOU.Hecke.IwahoriHecke K q n ⧸ idealK K q p) →ₗ[K] K :=
  (idealK K q p).liftQ (formR K q p) fun y hy => by
    rw [LinearMap.mem_ker]
    refine Submodule.linearMap_qext _ (LinearMap.ext fun x => ?_)
    simpa [formR] using formH_left_eq_zero K q p hy x

theorem formQ_mk (p : Nat.Partition (n + 1)) (y x : QOU.Hecke.IwahoriHecke K q n) :
    formQ K q p (Submodule.Quotient.mk y) (Submodule.Quotient.mk x)
      = kappa K q p (hstar K q n y * x) := rfl

/-! ### 3. The Gram form on the cell module -/

/-- The cell module's inclusion into `H / H^{>λ}`, read `K`-linearly with `H^{>λ}` as a
`K`-submodule. -/
noncomputable def incl (p : Nat.Partition (n + 1)) :
    cellModule K q p →ₗ[K] (QOU.Hecke.IwahoriHecke K q n ⧸ idealK K q p) :=
  (Submodule.Quotient.restrictScalarsEquiv K (idealAboveL K q p)).symm.toLinearMap ∘ₗ
    ((cellModule K q p).subtype.restrictScalars K)

omit [Invertible q] in
theorem incl_apply_of_eq (p : Nat.Partition (n + 1)) (x : cellModule K q p)
    {x' : QOU.Hecke.IwahoriHecke K q n} (hx : x.1 = Submodule.Quotient.mk x') :
    incl K q p x = Submodule.Quotient.mk x' := by
  simp [incl, hx]

/-- **The Gram form of the cell module `S^λ`**: `⟨x, y⟩ = κ(x̂* ŷ)` for any lifts `x̂`, `ŷ`. -/
noncomputable def gram (p : Nat.Partition (n + 1)) : LinearMap.BilinForm K (cellModule K q p) :=
  (formQ K q p).compl₁₂ (incl K q p) (incl K q p)

/-- **The Gram form through lifts.** -/
theorem gram_apply (p : Nat.Partition (n + 1)) (x y : cellModule K q p)
    {x' y' : QOU.Hecke.IwahoriHecke K q n} (hx : x.1 = Submodule.Quotient.mk x')
    (hy : y.1 = Submodule.Quotient.mk y') :
    gram K q p x y = kappa K q p (hstar K q n x' * y') := by
  simp only [gram, LinearMap.compl₁₂_apply, incl_apply_of_eq K q p x hx,
    incl_apply_of_eq K q p y hy, formQ_mk]

omit [Invertible q] in
theorem exists_lift (p : Nat.Partition (n + 1)) (x : cellModule K q p) :
    ∃ x' : QOU.Hecke.IwahoriHecke K q n, x.1 = Submodule.Quotient.mk x' := by
  obtain ⟨x', hx'⟩ := Submodule.Quotient.mk_surjective _ x.1
  exact ⟨x', hx'.symm⟩

/-- **The Gram form is symmetric.** -/
theorem gram_symm (p : Nat.Partition (n + 1)) (x y : cellModule K q p) :
    gram K q p x y = gram K q p y x := by
  obtain ⟨x', hx⟩ := exists_lift K q p x
  obtain ⟨y', hy⟩ := exists_lift K q p y
  rw [gram_apply K q p x y hx hy, gram_apply K q p y x hy hx, ← kappa_hstar K q p,
    hstar_mul, hstar_hstar]

/-- **The Gram form is invariant**: `⟨h·x, y⟩ = ⟨x, h*·y⟩`. -/
theorem gram_smul_left (p : Nat.Partition (n + 1)) (h : QOU.Hecke.IwahoriHecke K q n)
    (x y : cellModule K q p) :
    gram K q p (h • x) y = gram K q p x (hstar K q n h • y) := by
  obtain ⟨x', hx⟩ := exists_lift K q p x
  obtain ⟨y', hy⟩ := exists_lift K q p y
  have hhx : (h • x : cellModule K q p).1 = Submodule.Quotient.mk (h * x') := by
    rw [Submodule.coe_smul, hx, ← Submodule.Quotient.mk_smul, smul_eq_mul]
  have hhy : (hstar K q n h • y : cellModule K q p).1
      = Submodule.Quotient.mk (hstar K q n h * y') := by
    rw [Submodule.coe_smul, hy, ← Submodule.Quotient.mk_smul, smul_eq_mul]
  rw [gram_apply K q p _ _ hhx hy, gram_apply K q p _ _ hx hhy, hstar_mul, mul_assoc]

/-- **On the standard basis**: `⟨m_{s t^λ}, m_{t t^λ}⟩ = κ(m_{t^λ s} · m_{t t^λ})`. -/
theorem gram_cellBasis (p : Nat.Partition (n + 1))
    (S T : QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape p)) :
    gram K q p (cellBasis K q p S) (cellBasis K q p T)
      = kappa K q p (murphyBasis (n := n) K q (swapIdx (cellIndex p S))
          * murphyBasis (n := n) K q (cellIndex p T)) := by
  rw [gram_apply K q p _ _ (cellBasis_apply K q p S) (cellBasis_apply K q p T),
    hstar_murphyBasis]

/-- **The radical of the cell module**, `{x : ⟨x, y⟩ = 0 for all y}`: an `H`-submodule, by
invariance. -/
noncomputable def radical (p : Nat.Partition (n + 1)) :
    Submodule (QOU.Hecke.IwahoriHecke K q n) (cellModule K q p) where
  carrier := {x | ∀ y, gram K q p x y = 0}
  add_mem' {x x'} hx hx' y := by
    rw [map_add, LinearMap.add_apply, hx y, hx' y, add_zero]
  zero_mem' y := by rw [map_zero, LinearMap.zero_apply]
  smul_mem' h x hx y := by
    rw [gram_smul_left]
    exact hx _

theorem mem_radical (p : Nat.Partition (n + 1)) (x : cellModule K q p) :
    x ∈ radical K q p ↔ ∀ y, gram K q p x y = 0 := Iff.rfl

end QOU.BraidKnot.MurphyGram
