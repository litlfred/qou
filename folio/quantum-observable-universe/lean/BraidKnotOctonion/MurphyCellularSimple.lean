import BraidKnotOctonion.MurphyCellularSandwich

/-!
# The simple modules of the Hecke algebra at any invertible `q`

Bean `qou-4lft`. Graham–Lehrer's classification of the simple modules of a cellular algebra,
proved for `H = H_{n+1}(q)` with the Murphy basis. The base `K` is a commutative ring in which every
nonzero value of the Gram form of `S^λ` is a unit (`GramUnits`). Every field is one
(`gramUnits_of_isField`), with `q` any nonzero element, so roots of unity are included; there the
cell modules `S^λ` stop being simple.

Let `rad S^λ` be the radical of the Gram form and `D^λ = S^λ / rad S^λ`.

* `le_radical_of_ne_top`: every proper submodule of `S^λ` lies in `rad S^λ`. If a submodule holds
  an `x` with `⟨y, x⟩ ≠ 0`, then `⟨y, x⟩` is a unit and the submodule is everything.
* `isSimpleModule_simpleHead`: so `D^λ` is simple when it is not zero, and
  `radical_ne_top_iff`: it is not zero exactly when the Gram form is not zero.
* `eq_of_simpleHead_equiv`: `D^λ ≅ D^μ ≠ 0` forces `λ = μ`. If `λ` is lexicographically larger,
  `x_λ` lies in the ideal `H^{>μ}` and so kills `D^μ`, while some `a x_λ b*` fixes a vector of
  `D^λ` outside zero.
* `exists_simpleHead_equiv`: every simple `H`-module `L` is some `D^λ`. Take `λ`
  lexicographically largest with `x_λ L ≠ 0`, so that `H^{>λ} L = 0`, and pick `x_λ v ≠ 0`. Since
  `L` is simple, `v = a x_λ v`. Then `h x_λ ↦ h x_λ v` maps `S^λ` onto `L`, and the sandwich rule
  turns `x_λ v = x_λ a x_λ v` into `κ(x_λ a x_λ) x_λ v`, so the Gram form is not zero.

Together, over a field: `λ ↦ D^λ` is a bijection from the `λ` with nonzero Gram form to the isomorphism classes
of simple `H`-modules.

**Not here.** Which `λ` have a nonzero Gram form. Dipper–James: exactly the `e`-restricted ones in
Mathas' conventions, `e` the quantum characteristic of `q` (quoted; see Mathas 1999, Ch. 3). At
generic `q` it is every `λ` (`BraidKnotOctonion.HeckeSimpleModules`).

-- Ref: [mathas1999] Mathas (1999), Ch. 2; Graham–Lehrer, Cellular algebras, Invent. Math. 123 (1996),
-- section 3
-/

namespace QOU.BraidKnot.MurphySimple

open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul hstar_hstar)
open QOU.BraidKnot.MurphySpanning (idealAbove idealAbove_mul_mem hstar_xComp mStar)
open QOU.BraidKnot.MurphyBasis (murphyBasis murphyBasis_apply murphyStarFamily)
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram
open QOU.BraidKnot.MurphySandwich
open QOU.BraidKnot.PartitionLex (partitionLexGt eq_of_rowLen_eq)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn lexGtOn_wellFounded)

/-! ### 1. Two facts on shapes and ideals -/

/-- The lexicographic order on diagrams is total. -/
theorem lexGt_trichotomy (μ ν : YoungDiagram) :
    partitionLexGt μ ν ∨ μ = ν ∨ partitionLexGt ν μ := by
  by_cases h : ∀ i, μ.rowLen i = ν.rowLen i
  · exact Or.inr (Or.inl (eq_of_rowLen_eq h))
  · push_neg at h
    have hmin : ∀ s, s < Nat.find h → μ.rowLen s = ν.rowLen s := fun s hs =>
      not_not.1 (Nat.find_min h hs)
    rcases lt_or_gt_of_ne (Nat.find_spec h) with hlt | hlt
    · exact Or.inr (Or.inr ⟨Nat.find h, fun s hs => (hmin s hs).symm, hlt⟩)
    · exact Or.inl ⟨Nat.find h, hmin, hlt⟩

variable {n : ℕ} (K : Type*)

section Ring

variable [CommRing K] (q : K)

/-- `x_λ ∈ H^{>μ}` for `λ` lexicographically larger than `μ`. -/
theorem xl_mem_idealAbove {p r : Nat.Partition (n + 1)}
    (h : lexGtOn (n + 1) (shape p) (shape r)) (a b : QOU.Hecke.IwahoriHecke K q n) :
    a * xl K q p * b ∈ idealAbove K q (shape r) :=
  Submodule.subset_span ⟨shape p, h, a, b, rfl⟩

variable {L : Type*} [AddCommGroup L] [Module (QOU.Hecke.IwahoriHecke K q n) L]

/-- If every `x_ν` with `ν` above `μ` kills `L`, so does the ideal `H^{>μ}`. -/
theorem idealAbove_smul_eq_zero (μ : PartOf (n + 1))
    (h : ∀ ν : PartOf (n + 1), lexGtOn (n + 1) ν μ →
      ∀ v : L, xComp K q (rowComp ν.1 ν.2) • v = 0)
    {y : QOU.Hecke.IwahoriHecke K q n} (hy : y ∈ idealAbove K q μ) (v : L) : y • v = 0 := by
  induction hy using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨ν, hν, X, Y, rfl⟩ := hy
      rw [mul_smul, mul_smul, h ν hν, smul_zero]
  | zero => exact zero_smul _ v
  | add x y _ _ hx hy => rw [add_smul, hx, hy, add_zero]
  | smul r x _ hx => rw [Algebra.smul_def, mul_smul, hx, smul_zero]

variable [Invertible q]

/-- Some `x_ν` acts nontrivially on a nonzero module, since the Murphy basis spans `1`. -/
theorem exists_xComp_smul_ne_zero [Nontrivial L] :
    ∃ (μ : PartOf (n + 1)) (v : L), xComp K q (rowComp μ.1 μ.2) • v ≠ 0 := by
  by_contra hcon
  push_neg at hcon
  obtain ⟨v, hv⟩ := exists_ne (0 : L)
  have key : ∀ y : QOU.Hecke.IwahoriHecke K q n, y • v = 0 := by
    intro y
    have hy : y ∈ Submodule.span K (Set.range (murphyBasis (n := n) K q)) := by
      rw [Module.Basis.span_eq]; trivial
    induction hy using Submodule.span_induction with
    | mem y hy =>
        obtain ⟨x, rfl⟩ := hy
        rw [murphyBasis_apply, murphyStarFamily, mStar, mul_smul, mul_smul,
          hcon ⟨_, QOU.Mathlib.partitionShape_card x.1⟩, smul_zero]
    | zero => exact zero_smul _ v
    | add x y _ _ hx hy => rw [add_smul, hx, hy, add_zero]
    | smul r x _ hx => rw [Algebra.smul_def, mul_smul, hx, smul_zero]
  exact hv (by simpa using key 1)

/-- The generator `x_λ` of the cell module. -/
noncomputable def cellGen (p : Nat.Partition (n + 1)) : cellModule K q p :=
  ⟨Submodule.Quotient.mk (xl K q p), Submodule.mem_span_singleton_self _⟩

/-- `D^λ = S^λ / rad S^λ`. -/
abbrev simpleHead (p : Nat.Partition (n + 1)) : Type _ := cellModule K q p ⧸ radical K q p

/-- `rad S^λ` is proper exactly when the Gram form is not zero. -/
theorem radical_ne_top_iff (p : Nat.Partition (n + 1)) :
    radical K q p ≠ ⊤ ↔ ∃ x y, gram K q p x y ≠ 0 := by
  rw [Ne, Submodule.eq_top_iff']
  simp only [mem_radical]
  push_neg
  rfl

/-- `x_λ` kills `D^μ` when `λ` is lexicographically larger than `μ`. -/
theorem mul_xl_mul_smul_simpleHead {p r : Nat.Partition (n + 1)}
    (h : lexGtOn (n + 1) (shape p) (shape r)) (a b : QOU.Hecke.IwahoriHecke K q n)
    (z : simpleHead K q r) : (a * xl K q p * b) • z = 0 := by
  obtain ⟨w, rfl⟩ := Submodule.Quotient.mk_surjective _ z
  rw [← Submodule.Quotient.mk_smul]
  have hw : (a * xl K q p * b) • w = 0 := by
    obtain ⟨w', hw'⟩ := exists_lift K q r w
    apply Subtype.ext
    rw [Submodule.coe_smul, hw', ← Submodule.Quotient.mk_smul, smul_eq_mul]
    refine (Submodule.Quotient.mk_eq_zero (idealAboveL K q r)).2 ?_
    show a * xl K q p * b * w' ∈ idealAbove K q (shape r)
    rw [mul_assoc]
    exact xl_mem_idealAbove K q h a (b * w')
  rw [hw, Submodule.Quotient.mk_zero]

end Ring

/-! ### 2. When the nonzero Gram values are units -/

variable [CommRing K] (q : K) [Invertible q]

/-- Every nonzero value of the Gram form of `S^λ` is a unit of `K`. -/
def GramUnits (p : Nat.Partition (n + 1)) : Prop :=
  ∀ x y : cellModule K q p, gram K q p x y ≠ 0 → IsUnit (gram K q p x y)

/-- Over a field the condition always holds. -/
theorem gramUnits_of_isField (hK : IsField K) (p : Nat.Partition (n + 1)) : GramUnits K q p :=
  fun _ _ h => let ⟨b, hb⟩ := hK.mul_inv_cancel h; ⟨⟨_, b, hb, by rw [mul_comm, hb]⟩, rfl⟩


/-- **Every proper submodule of `S^λ` lies in `rad S^λ`.** -/
theorem le_radical_of_ne_top (p : Nat.Partition (n + 1)) (hG : GramUnits K q p)
    (M : Submodule (QOU.Hecke.IwahoriHecke K q n) (cellModule K q p)) (hM : M ≠ ⊤) :
    M ≤ radical K q p := by
  intro x hx
  rw [mem_radical]
  intro y
  by_contra hne
  refine hM (eq_top_of_isUnit_gram K q p M (y := y) hx ?_)
  rw [gram_symm]
  exact hG x y hne

/-- `rad S^λ` is the unique maximal submodule of `S^λ`, when it is proper. -/
theorem isCoatom_radical (p : Nat.Partition (n + 1)) (hG : GramUnits K q p)
    (h : radical K q p ≠ ⊤) :
    IsCoatom (radical K q p) :=
  ⟨h, fun M hM => by
    by_contra hne
    exact absurd (le_radical_of_ne_top K q p hG M hne) (not_le_of_gt hM)⟩

/-- **`D^λ` is simple when it is not zero.** -/
theorem isSimpleModule_simpleHead (p : Nat.Partition (n + 1)) (hG : GramUnits K q p)
    (h : radical K q p ≠ ⊤) :
    IsSimpleModule (QOU.Hecke.IwahoriHecke K q n) (simpleHead K q p) :=
  isSimpleModule_iff_isCoatom.2 (isCoatom_radical K q p hG h)

/-- Some `a x_λ b` fixes a nonzero vector of `D^λ ≠ 0`. -/
theorem exists_fixed (p : Nat.Partition (n + 1)) (hG : GramUnits K q p) (h : radical K q p ≠ ⊤) :
    ∃ (a b : QOU.Hecke.IwahoriHecke K q n) (z : simpleHead K q p), z ≠ 0 ∧
      (a * xl K q p * b) • z = z := by
  obtain ⟨x, y, hxy⟩ := (radical_ne_top_iff K q p).1 h
  obtain ⟨a, ha⟩ := exists_mul_xl K q p x
  obtain ⟨b, hb⟩ := exists_mul_xl K q p y
  obtain ⟨c, hc⟩ := (hG x y hxy).exists_left_inv
  refine ⟨c • a, hstar K q n b, Submodule.Quotient.mk x, ?_, ?_⟩
  · intro h0
    exact hxy ((mem_radical K q p x).1 ((Submodule.Quotient.mk_eq_zero _).1 h0) y)
  · rw [← Submodule.Quotient.mk_smul]
    congr 1
    rw [smul_mul_assoc, smul_mul_assoc, smul_assoc, action_formula_cell K q p x y x ha hb,
      gram_symm, smul_smul, hc, one_smul]

/-- `D^λ ≅ D^μ ≠ 0` is impossible when `λ` is lexicographically larger than `μ`. -/
theorem not_lexGt_of_equiv {p r : Nat.Partition (n + 1)} (hG : GramUnits K q p) (hp : radical K q p ≠ ⊤)
    (e : simpleHead K q p ≃ₗ[QOU.Hecke.IwahoriHecke K q n] simpleHead K q r) :
    ¬ lexGtOn (n + 1) (shape p) (shape r) := by
  intro h
  obtain ⟨a, b, z, hz, hfix⟩ := exists_fixed K q p hG hp
  have h1 : e z = (a * xl K q p * b) • e z :=
    (congrArg e hfix.symm).trans (e.map_smul _ z)
  exact hz (e.map_eq_zero_iff.1 (h1.trans (mul_xl_mul_smul_simpleHead K q h a b (e z))))

/-- **The nonzero `D^λ` are pairwise non-isomorphic.** -/
theorem eq_of_simpleHead_equiv {p r : Nat.Partition (n + 1)} (hGp : GramUnits K q p)
    (hGr : GramUnits K q r) (hp : radical K q p ≠ ⊤) (hr : radical K q r ≠ ⊤)
    (e : simpleHead K q p ≃ₗ[QOU.Hecke.IwahoriHecke K q n] simpleHead K q r) : p = r := by
  rcases lexGt_trichotomy (shape p).1 (shape r).1 with h | h | h
  · exact absurd h (not_lexGt_of_equiv K q hGp hp e)
  · exact QOU.Mathlib.partitionShape_injective h
  · exact absurd h (not_lexGt_of_equiv K q hGr hr e.symm)

section Complete

variable {L : Type*} [AddCommGroup L] [Module (QOU.Hecke.IwahoriHecke K q n) L]

/-- The map `S^λ → L`, `h x_λ ↦ h x_λ v`, when `H^{>λ}` kills `v`. -/
noncomputable def cellToModule (p : Nat.Partition (n + 1)) (v : L)
    (hv : ∀ y ∈ idealAbove K q (shape p), y • v = 0) :
    cellModule K q p →ₗ[QOU.Hecke.IwahoriHecke K q n] L :=
  ((idealAboveL K q p).liftQ (LinearMap.toSpanSingleton _ L v) fun y hy =>
    LinearMap.mem_ker.2 (hv y hy)) ∘ₗ (cellModule K q p).subtype

omit [Invertible q] in
theorem cellToModule_apply (p : Nat.Partition (n + 1)) (v : L)
    (hv : ∀ y ∈ idealAbove K q (shape p), y • v = 0) (w : cellModule K q p)
    {a : QOU.Hecke.IwahoriHecke K q n} (hw : w.1 = Submodule.Quotient.mk a) :
    cellToModule K q p v hv w = a • v := by
  simp [cellToModule, hw]

/-- **Every simple `H`-module is `D^λ` for some `λ` with a nonzero Gram form.** -/
theorem exists_simpleHead_equiv (hG : ∀ p : Nat.Partition (n + 1), GramUnits K q p)
    [IsSimpleModule (QOU.Hecke.IwahoriHecke K q n) L] :
    ∃ p : Nat.Partition (n + 1), radical K q p ≠ ⊤ ∧
      Nonempty (simpleHead K q p ≃ₗ[QOU.Hecke.IwahoriHecke K q n] L) := by
  haveI := IsSimpleModule.nontrivial (QOU.Hecke.IwahoriHecke K q n) L
  -- the lexicographically largest shape acting nontrivially
  obtain ⟨μ, ⟨v, hv⟩, hmax⟩ := (lexGtOn_wellFounded (n + 1)).has_min
    {μ : PartOf (n + 1) | ∃ v : L, xComp K q (rowComp μ.1 μ.2) • v ≠ 0}
    (exists_xComp_smul_ne_zero K q (L := L))
  obtain ⟨p, hp⟩ := QOU.Mathlib.exists_partitionShape_eq μ.1 μ.2
  obtain rfl : shape p = μ := Subtype.ext hp
  have hkill : ∀ y ∈ idealAbove K q (shape p), ∀ u : L, y • u = 0 := fun y hy u =>
    idealAbove_smul_eq_zero K q (shape p) (fun ν hν w => by
      by_contra hne
      exact hmax ν ⟨w, hne⟩ hν) hy u
  -- `v = a x_λ v`, by simplicity
  obtain ⟨a, ha⟩ : ∃ a : QOU.Hecke.IwahoriHecke K q n, a • (xl K q p • v) = v :=
    IsSimpleModule.toSpanSingleton_surjective _ hv v
  -- hence `κ(x_λ a x_λ) ≠ 0`
  have hk : kappa K q p (xl K q p * a * xl K q p) ≠ 0 := by
    intro h0
    have hs := hkill _ (sandwich K q p a) v
    rw [h0, zero_smul, sub_zero, mul_smul, mul_smul, ha] at hs
    exact hv hs
  -- which is a value of the Gram form
  have hrad : radical K q p ≠ ⊤ := by
    refine (radical_ne_top_iff K q p).2 ⟨cellGen K q p, a • cellGen K q p, ?_⟩
    rw [gram_apply K q p _ _ (x' := xl K q p) (y' := a * xl K q p) rfl rfl, hstar_xComp,
      ← mul_assoc]
    exact hk
  let f := cellToModule K q p v fun y hy => hkill y hy v
  have hf : f (cellGen K q p) = xl K q p • v := cellToModule_apply K q p v _ _ rfl
  have hker : LinearMap.ker f ≠ ⊤ := fun h => hv (by
    rw [← hf]; exact LinearMap.mem_ker.1 (h ▸ Submodule.mem_top))
  have hsurj : Function.Surjective f := f.surjective_of_ne_zero fun h0 => hv (by
    rw [← hf, h0, LinearMap.zero_apply])
  have hco : IsCoatom (LinearMap.ker f) :=
    isSimpleModule_iff_isCoatom.1
      ((LinearEquiv.isSimpleModule_iff (f.quotKerEquivOfSurjective hsurj)).2 inferInstance)
  have hEq : radical K q p = LinearMap.ker f :=
    ((hco.le_iff.1 (le_radical_of_ne_top K q p (hG p) _ hker)).resolve_left hrad)
  exact ⟨p, hrad, ⟨(Submodule.quotEquivOfEq _ _ hEq).trans (f.quotKerEquivOfSurjective hsurj)⟩⟩

end Complete

end QOU.BraidKnot.MurphySimple
