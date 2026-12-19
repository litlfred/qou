import BraidKnotOctonion.MurphyCellularGramRef

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The sandwich rule and the generation of the cell module

Bean `qou-img9`, plan §7 step 2c (owner card 2026-12-15, option A, the link of the cell module
to the Specht module).

Fix a partition `p` of `n + 1` with shape `λ`, put `x_λ = m_{t^λ t^λ}`, `H^{>λ}` the ideal above
`λ`, and `κ` the Murphy coordinate at `x_λ` (`MurphyGram.kappa`).

* `repr_eq_zero_of_mem`: an element of `H^{>λ}` has zero Murphy coordinate at every index of
  shape `λ`, since `H^{>λ}` is spanned by Murphy basis vectors of shapes `>_lex λ`.
* `exists_cell_expansion`: for every `a ∈ H`, `a x_λ ≡ Σ_s c_s m_{s t^λ} (mod H^{>λ})`, the sum
  over standard `s`: the cell module is spanned by the `m_{s t^λ}`.
* `sandwich`: **`x_λ a x_λ ≡ κ(x_λ a x_λ) x_λ (mod H^{>λ})`** for every `a`. Expanding
  `x_λ a x_λ = (x_λ a) x_λ` puts its shape-`λ` coordinates in the column `t = t^λ`; expanding
  its image `x_λ a* x_λ` under `*` and applying `*` back puts them in the row `s = t^λ`. So the
  only shape-`λ` coordinate left is the one at `(t^λ, t^λ)`, which is `κ`.
* `action_formula`: hence `(a x_λ b*) · (c x_λ) ≡ ⟨b x_λ, c x_λ⟩ · a x_λ`, the
  Graham–Lehrer rule `m_{uv} · y = ⟨m_{v t^λ}, y⟩ m_{u t^λ}` read on the cell module.
* `eq_top_of_isUnit_gram`: **any `H`-submodule `M` of `S^λ` that contains an `x` with
  `⟨y, x⟩` a unit for some `y` is all of `S^λ`.** Every `w = a x_λ` is
  `⟨y, x⟩⁻¹ (a x_λ b*) · x` with `y = b x_λ`.

Over a field this says each submodule of `S^λ` lies in `rad S^λ` or is `S^λ`, so
`S^λ / rad S^λ` is simple or zero (Mathas 1999, Prop. 2.9). It is stated here with the unit
hypothesis so that it holds over every commutative ring.

Ring-first: any commutative ring `K`, `q` a unit.

-- Ref: [mathas1999] Mathas (1999), Prop. 2.9 and Lemma 2.7; Graham–Lehrer, Invent. Math. 123
-- (1996), Prop. 2.4 and Lemma 2.6
-/

namespace QOU.BraidKnot.MurphySandwich

open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul hstar_hstar)
open QOU.BraidKnot.MurphySpanning (starLin idealAbove idealAbove_mul_mem hstar_mem_idealAbove
  hstar_xComp)
open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex)
open QOU.BraidKnot.MurphyBasis (murphyBasis)
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram
open QOU.BraidKnot.MurphyGramRef (murphyBasis_refIdx)

variable {n : ℕ} (K : Type*) [CommRing K] (q : K) [Invertible q]

/-- `x_λ`, the row-shape Young symmetriser of `p`. -/
noncomputable abbrev xl (p : Nat.Partition (n + 1)) : QOU.Hecke.IwahoriHecke K q n :=
  xComp K q (rowComp (shape p).1 (shape p).2)

/-- The standard tableaux of the shape of `p`. -/
abbrev SYT (p : Nat.Partition (n + 1)) : Type :=
  QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape p)

noncomputable instance (p : Nat.Partition (n + 1)) : Fintype (SYT p) := Fintype.ofFinite _

/-! ### 1. Coordinates of shape `λ` -/

/-- **`H^{>λ}` has no coordinate of shape `λ`.** -/
theorem repr_eq_zero_of_mem (p : Nat.Partition (n + 1)) {y : QOU.Hecke.IwahoriHecke K q n}
    (hy : y ∈ idealAbove K q (shape p)) (S T : SYT p) :
    (murphyBasis (n := n) K q).repr y ⟨p, (S, T)⟩ = 0 := by
  rw [idealAbove_eq_span_image, Module.Basis.mem_span_image] at hy
  by_contra h
  exact (QOU.BraidKnot.PartitionLexWellFounded.instIsIrreflLexGtOn (n + 1)).irrefl _
    (hy (Finsupp.mem_support_iff.2 h))

/-- The Murphy coordinate of a combination of basis vectors at one of them. -/
theorem repr_sum_apply {ι : Type*} [Fintype ι] (f : ι → MurphyIndex (n + 1))
    (hf : Function.Injective f) (c : ι → K) (i : ι) :
    (murphyBasis (n := n) K q).repr (∑ j, c j • murphyBasis (n := n) K q (f j)) (f i) = c i := by
  rw [map_sum, Finsupp.finset_sum_apply, Finset.sum_eq_single i]
  · rw [map_smul, Module.Basis.repr_self, Finsupp.smul_apply, Finsupp.single_eq_same,
      smul_eq_mul, mul_one]
  · intro j _ hj
    rw [map_smul, Module.Basis.repr_self, Finsupp.smul_apply,
      Finsupp.single_eq_of_ne' (fun h => hj (hf h)), smul_zero]
  · intro h; exact absurd (Finset.mem_univ i) h

/-- The Murphy coordinate of a combination of basis vectors away from all of them. -/
theorem repr_sum_apply_of_ne {ι : Type*} [Fintype ι] (f : ι → MurphyIndex (n + 1))
    (c : ι → K) (x : MurphyIndex (n + 1)) (hx : ∀ j, f j ≠ x) :
    (murphyBasis (n := n) K q).repr (∑ j, c j • murphyBasis (n := n) K q (f j)) x = 0 := by
  rw [map_sum, Finsupp.finset_sum_apply]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [map_smul, Module.Basis.repr_self, Finsupp.smul_apply, Finsupp.single_eq_of_ne' (hx j),
    smul_zero]

/-! ### 2. The cell expansion and the sandwich rule -/

/-- **`a x_λ ≡ Σ_s c_s m_{s t^λ} (mod H^{>λ})`.** -/
theorem exists_cell_expansion (p : Nat.Partition (n + 1)) (a : QOU.Hecke.IwahoriHecke K q n) :
    ∃ c : SYT p → K,
      a * xl K q p - ∑ S, c S • murphyBasis (n := n) K q (cellIndex p S)
        ∈ idealAbove K q (shape p) := by
  have hmem : (Submodule.Quotient.mk (a * xl K q p) : QOU.Hecke.IwahoriHecke K q n ⧸
      idealAboveL K q p) ∈ cellModule K q p := by
    rw [← smul_eq_mul, Submodule.Quotient.mk_smul]
    exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)
  let v : cellModule K q p := ⟨_, hmem⟩
  refine ⟨fun S => (cellBasis K q p).repr v S, ?_⟩
  have h := congrArg Subtype.val ((cellBasis K q p).sum_repr v)
  rw [Submodule.coe_sum] at h
  simp only [Submodule.coe_smul_of_tower, cellBasis_apply, cellVec] at h
  have h2 : (Submodule.Quotient.mk (∑ S, (cellBasis K q p).repr v S •
        murphyBasis (n := n) K q (cellIndex p S)) :
        QOU.Hecke.IwahoriHecke K q n ⧸ idealAboveL K q p)
      = Submodule.Quotient.mk (a * xl K q p) := by
    refine Eq.trans ?_ h
    have := map_sum ((idealAboveL K q p).mkQ.restrictScalars K)
      (fun S => (cellBasis K q p).repr v S • murphyBasis (n := n) K q (cellIndex p S))
      Finset.univ
    simpa only [LinearMap.restrictScalars_apply, Submodule.mkQ_apply, map_smul] using this
  exact (Submodule.Quotient.eq (idealAboveL K q p)).1 h2.symm

/-- `*` transposes the cell index: `m_{s t^λ}* = m_{t^λ s}`. -/
theorem hstar_murphyBasis_cellIndex (p : Nat.Partition (n + 1)) (S : SYT p) :
    hstar K q n (murphyBasis (n := n) K q (cellIndex p S))
      = murphyBasis (n := n) K q ⟨p, (refSYT p, S)⟩ :=
  hstar_murphyBasis K q _

/-- **The sandwich rule: `x_λ a x_λ ≡ κ(x_λ a x_λ) x_λ (mod H^{>λ})`.** -/
theorem sandwich (p : Nat.Partition (n + 1)) (a : QOU.Hecke.IwahoriHecke K q n) :
    xl K q p * a * xl K q p - kappa K q p (xl K q p * a * xl K q p) • xl K q p
      ∈ idealAbove K q (shape p) := by
  set z := xl K q p * a * xl K q p with hz
  obtain ⟨c, hc⟩ := exists_cell_expansion K q p (xl K q p * a)
  obtain ⟨c', hc'⟩ := exists_cell_expansion K q p (xl K q p * hstar K q n a)
  -- the second expansion, transposed by `*`
  have hz' : hstar K q n (xl K q p * hstar K q n a * xl K q p) = z := by
    rw [hstar_mul, hstar_mul, hstar_hstar, hstar_xComp]
    simp only [hz, mul_assoc]
  have hc'' : z - ∑ S, c' S • murphyBasis (n := n) K q ⟨p, (refSYT p, S)⟩
      ∈ idealAbove K q (shape p) := by
    have := hstar_mem_idealAbove K q (shape p) hc'
    have e : ∀ y, hstar K q n y = starLin K q y := fun _ => rfl
    rw [e, map_sub, map_sum] at this
    simp only [← e, hz', QOU.BraidKnot.HeckeStarRing.hstar_smul,
      hstar_murphyBasis_cellIndex] at this
    exact this
  -- the coordinates of `z` at the column `t = t^λ`
  have hcoord : ∀ S, (murphyBasis (n := n) K q).repr z (cellIndex p S) = c S := by
    intro S
    have h0 := repr_eq_zero_of_mem K q p hc S (refSYT p)
    rw [map_sub, Finsupp.sub_apply, sub_eq_zero] at h0
    rw [show (⟨p, (S, refSYT p)⟩ : MurphyIndex (n + 1)) = cellIndex p S from rfl] at h0
    rw [h0, repr_sum_apply K q _ (cellIndex_injective p)]
  have hzero : ∀ S, S ≠ refSYT p → c S = 0 := by
    intro S hS
    have h0 := repr_eq_zero_of_mem K q p hc'' S (refSYT p)
    rw [map_sub, Finsupp.sub_apply, sub_eq_zero,
      repr_sum_apply_of_ne K q _ _ _ (fun T h => hS ?_)] at h0
    · rw [← hcoord S]; exact h0
    · exact ((Prod.mk.inj (eq_of_heq (Sigma.mk.inj_iff.1 h).2)).1).symm
  have hk : kappa K q p z = c (refSYT p) := by
    rw [kappa, Module.Basis.coord_apply]; exact hcoord _
  have hsum : ∑ S, c S • murphyBasis (n := n) K q (cellIndex p S) = kappa K q p z • xl K q p := by
    rw [Finset.sum_eq_single (refSYT p)]
    · rw [hk]; exact congrArg _ (murphyBasis_refIdx K q p)
    · intro S _ hS; rw [hzero S hS, zero_smul]
    · intro h; exact absurd (Finset.mem_univ _) h
  rw [← hsum]
  exact hc

/-! ### 3. The action formula and generation -/

/-- **The Graham–Lehrer action rule**:
`(a x_λ b*) (c x_λ) ≡ κ((b x_λ)* (c x_λ)) · a x_λ (mod H^{>λ})`. -/
theorem action_formula (p : Nat.Partition (n + 1)) (a b c : QOU.Hecke.IwahoriHecke K q n) :
    a * xl K q p * hstar K q n b * (c * xl K q p)
      - kappa K q p (hstar K q n (b * xl K q p) * (c * xl K q p)) • (a * xl K q p)
      ∈ idealAbove K q (shape p) := by
  have hs := sandwich K q p (hstar K q n b * c)
  have e1 : hstar K q n (b * xl K q p) * (c * xl K q p)
      = xl K q p * (hstar K q n b * c) * xl K q p := by
    rw [hstar_mul, hstar_xComp]; simp only [mul_assoc]
  rw [e1]
  have h := idealAbove_mul_mem K q (shape p) a 1 hs
  have e2 : a * xl K q p * hstar K q n b * (c * xl K q p)
      = a * (xl K q p * (hstar K q n b * c) * xl K q p) := by
    simp only [mul_assoc]
  rw [e2]
  simpa [mul_sub, mul_smul_comm, mul_assoc] using h

omit [Invertible q] in
/-- Every element of the cell module is the class of some `a x_λ`. -/
theorem exists_mul_xl (p : Nat.Partition (n + 1)) (w : cellModule K q p) :
    ∃ a : QOU.Hecke.IwahoriHecke K q n, w.1 = Submodule.Quotient.mk (a * xl K q p) := by
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.1 w.2
  refine ⟨a, ?_⟩
  rw [← ha, ← Submodule.Quotient.mk_smul, smul_eq_mul]

/-- **The action rule on the cell module**: for `x, y, w ∈ S^λ` with lifts `a x_λ`, `b x_λ`,
the element `a x_λ b*` of `H` (the Murphy element `m_{uv}` when `a = T_{d(u)}*`,
`b = T_{d(v)}*`) sends `x` to `⟨y, x⟩ w`. -/
theorem action_formula_cell (p : Nat.Partition (n + 1)) (w y x : cellModule K q p)
    {a b : QOU.Hecke.IwahoriHecke K q n} (hw : w.1 = Submodule.Quotient.mk (a * xl K q p))
    (hy : y.1 = Submodule.Quotient.mk (b * xl K q p)) :
    (a * xl K q p * hstar K q n b) • x = gram K q p y x • w := by
  obtain ⟨c, hx⟩ := exists_mul_xl K q p x
  apply Subtype.ext
  rw [Submodule.coe_smul, Submodule.coe_smul_of_tower, hx, hw, gram_apply K q p y x hy hx,
    ← Submodule.Quotient.mk_smul, ← Submodule.Quotient.mk_smul, smul_eq_mul]
  refine (Submodule.Quotient.eq (idealAboveL K q p)).2 ?_
  have h := action_formula K q p a b c
  simp only [mul_assoc] at h ⊢
  exact h

/-- **Generation.** An `H`-submodule of `S^λ` containing an `x` with `⟨y, x⟩` a unit for some
`y` is all of `S^λ`. -/
theorem eq_top_of_isUnit_gram (p : Nat.Partition (n + 1))
    (M : Submodule (QOU.Hecke.IwahoriHecke K q n) (cellModule K q p)) {x y : cellModule K q p}
    (hx : x ∈ M) (hu : IsUnit (gram K q p y x)) : M = ⊤ := by
  refine eq_top_iff.2 fun w _ => ?_
  obtain ⟨a, ha⟩ := exists_mul_xl K q p w
  obtain ⟨b, hb⟩ := exists_mul_xl K q p y
  have h := action_formula_cell K q p w y x ha hb
  have hm : gram K q p y x • w ∈ M := h ▸ M.smul_mem _ hx
  obtain ⟨u, hu'⟩ := hu
  have : w = (↑u⁻¹ : K) • gram K q p y x • w := by
    rw [← hu', smul_smul, Units.inv_mul, one_smul]
  rw [this]
  exact M.smul_of_tower_mem _ hm

end QOU.BraidKnot.MurphySandwich
