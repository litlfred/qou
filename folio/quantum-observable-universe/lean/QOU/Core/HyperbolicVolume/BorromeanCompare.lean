import QOU.Core.BorromeanGluing
import QOU.Core.HyperbolicVolume.BorromeanRep

/-!
# Two representations of the Borromean group are conjugate

`QOU.Core.BorromeanGluing` has the holonomy of the closure of `(σ₀ σ₁⁻¹)³` in `SL₂(ℤ[i])` from the gluing
of two ideal octahedra. The representation of `exists_borromean_rep` comes from a colouring of the
strands. This module proves that the second is injective if the first is (`injective_of_holonomy`),
with the first one given by its three meridians.

**Why.** The two conventions for the action of a braid differ by a mirror image and the inverse, so the
group of one is that of the other after one more crossing: the generators go to
`x₁, x₁⁻¹ x₀ x₁, x₂`. On these, the two representations differ by the conjugation with
`[[3 + i, i], [1 - i, 1]]`, a matrix of determinant `2`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo MathlibExt.LinkVolumeClass QOU.Core.BorromeanGluing
  HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure MathlibExt.CrossingChains

section Artin

variable {H : Type} [Group H]

theorem artinStep_cancel (i : Fin 2) (b : Bool) (y : Fin 3 → H) :
    artinStep (i, !b) (artinStep (i, b) y) = y := by
  funext j
  fin_cases i <;> cases b <;> fin_cases j <;> simp [artinStep, mul_assoc]

/-- The relations of the link group, in terms of Artin's action. -/
theorem artin_fixed {x : Fin 3 → H}
    (h : artinWord [(0, false), (1, true), (0, false), (1, true), (0, false), (1, true)] x = x) :
    artinWord borromeanSignedWord (artinStep (0, false) x) = artinStep (0, false) x := by
  have h1 : artinStep (0, false) x = artinWord [(1, true), (0, false), (1, true), (0, false), (1, true),
      (0, false)] (artinStep (0, false) x) := congrArg (artinStep (0, false)) h.symm
  have h2 : ∀ y : Fin 3 → H, artinWord borromeanSignedWord (artinWord [(1, true), (0, false), (1, true),
      (0, false), (1, true), (0, false)] y) = y := by
    intro y
    simp only [artinWord, borromeanSignedWord, List.foldl]
    have c0 : ∀ y : Fin 3 → H, artinStep (0, true) (artinStep (0, false) y) = y :=
      artinStep_cancel 0 false
    have c1 : ∀ y : Fin 3 → H, artinStep (1, false) (artinStep (1, true) y) = y :=
      artinStep_cancel 1 true
    show artinStep (1, false) (artinStep (0, true) (artinStep (1, false) (artinStep (0, true)
      (artinStep (1, false) (artinStep (0, true) _))))) = y
    rw [c0, c1, c0, c1, c0, c1]
  exact (congrArg _ h1).trans (h2 _)

end Artin

/-- The generators of the link group satisfy the relations of its colouring, in Artin's form. -/
theorem link_fixed : artinWord [(0, false), (1, true), (0, false), (1, true), (0, false), (1, true)]
    (fun i : Fin 3 => x 2 borWord i) = fun i : Fin 3 => x 2 borWord i := by
  have key : ∀ (l : Fin 2 × Bool) (c : ℕ → (full (LinkGroup 2 borWord)).Pts) (y : Fin 3 → LinkGroup 2 borWord),
      (∀ i : Fin 3, (c i).1 = y i) → ∀ i : Fin 3,
        (act (LinkGroup 2 borWord) ((l.1 : ℕ), !l.2) c i).1 = artinStep l y i := by
    rintro ⟨i, b⟩ c y h j
    have h0 : (c 0).1 = y 0 := h 0
    have h1 : (c 1).1 = y 1 := h 1
    have h2 : (c 2).1 = y 2 := h 2
    have hs : ∀ (g : LinkGroup 2 borWord) (p : (full (LinkGroup 2 borWord)).Pts),
        (g • p).1 = g * p.1 * g⁻¹ := fun _ _ => rfl
    have hm : ∀ p : (full (LinkGroup 2 borWord)).Pts, Colours.μ p = p.1 := fun _ => rfl
    fin_cases i <;> cases b <;> fin_cases j <;> simp [act, artinStep, hs, hm, h0, h1, h2]
  let c : ℕ → (full (LinkGroup 2 borWord)).Pts := fun k => ⟨x 2 borWord k, trivial⟩
  have h0 : ∀ i : Fin 3, (c i).1 = x 2 borWord i := fun _ => rfl
  funext i
  have h1 := key (1, true) _ _ (key (0, false) _ _ (key (1, true) _ _ (key (0, false) _ _
    (key (1, true) _ _ (key (0, false) c _ h0))))) i
  refine Eq.trans h1.symm ?_
  have h2 := col_closed 2 borWord i (Nat.lt_succ_iff.1 i.2)
  have h3 : ∀ k, (actW (LinkGroup 2 borWord) borWord c k).1
      = (actW (LinkGroup 2 borWord) borWord (col 2 borWord) k).1 := by
    intro k
    exact (congrArg Subtype.val (congrFun (actW_val (Y := mer 2 borWord)
      (Y' := full (LinkGroup 2 borWord)) (MonoidHom.id _) (fun _ _ => trivial) borWord
      (col 2 borWord)) k)).symm
  exact (h3 i).trans (congrArg Subtype.val h2)

/-- The three meridians of the holonomy of the two octahedra (`BorromeanGluing.bMeridian_entries`). -/
def octMeridian : Fin 3 → SLtwo GaussianInt :=
  ![mkSL ⟨2, 0⟩ ⟨0, -1⟩ ⟨0, -1⟩ ⟨0, 0⟩ (by decide), mkSL ⟨1, -1⟩ ⟨0, 1⟩ ⟨0, -1⟩ ⟨1, 1⟩ (by decide),
    mkSL ⟨1, 0⟩ ⟨-2, 0⟩ ⟨0, 0⟩ ⟨1, 0⟩ (by decide)]

/-- Matrices with equal entries are equal. -/
theorem mat_ext {A B : Mat2 GaussianInt} (H : e00 A = e00 B ∧ e01 A = e01 B ∧ e10 A = e10 B ∧
    e11 A = e11 B) : A = B := Mat2.ext H.1 H.2.1 H.2.2.1 H.2.2.2

/-- The matrix, of determinant `2`, that compares the two representations. -/
def octMat : Mat2 GaussianInt := ofE ⟨3, 1⟩ ⟨0, 1⟩ ⟨1, -1⟩ 1

/-- **The two representations are conjugate** by `octMat`, after a surjection of the groups. -/
theorem exists_intertwine {h : BorromeanGroup →* SLtwo GaussianInt}
    (hh : ∀ i, h (PresentedGroup.of i) = octMeridian i)
    {ρ : LinkGroup 2 borWord →* SLtwo GaussianInt} (hx : ∀ k, ρ (x 2 borWord k) = par (borVec k)) :
    ∃ φ : BorromeanGroup →* LinkGroup 2 borWord, Function.Surjective φ ∧
      ∀ b, ent (h b) * octMat = octMat * ent (ρ (φ b)) := by
  let X : Fin 3 → LinkGroup 2 borWord := artinStep (0, false) fun i : Fin 3 => x 2 borWord i
  let φ : BorromeanGroup →* LinkGroup 2 borWord :=
    PresentedGroup.toGroup (lift_closureRelators (artin_fixed link_fixed))
  have hφ : ∀ i, φ (PresentedGroup.of i) = X i := fun i => PresentedGroup.toGroup.of _
  have e0 : φ (PresentedGroup.of 0) = x 2 borWord 1 := hφ 0
  have e1 : φ (PresentedGroup.of 1) = (x 2 borWord 1)⁻¹ * x 2 borWord 0 * x 2 borWord 1 := hφ 1
  have e2 : φ (PresentedGroup.of 2) = x 2 borWord 2 := hφ 2
  -- surjective
  have hsurj : Function.Surjective φ := by
    rw [← MonoidHom.range_eq_top, eq_top_iff, ← PresentedGroup.closure_range_of, Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    have e : ∀ i : Fin 3, PresentedGroup.of i = x 2 borWord i := fun i => by
      simp [x, fcol, PresentedGroup.of, min_eq_left (Nat.lt_succ_iff.1 i.2)]
    have m1 : x 2 borWord 1 ∈ φ.range := ⟨_, e0⟩
    fin_cases i
    · refine ⟨PresentedGroup.of 0 * PresentedGroup.of 1 * (PresentedGroup.of 0)⁻¹, ?_⟩
      rw [map_mul, map_mul, map_inv, e0, e1]
      refine Eq.trans ?_ (e 0).symm
      show _ = x 2 borWord 0
      group
    · exact ⟨_, e0.trans (e 1).symm⟩
    · exact ⟨_, e2.trans (e 2).symm⟩
  -- the intertwining matrix
  let g := octMat
  let S : Subgroup BorromeanGroup :=
    { carrier := {b | ent (h b) * g = g * ent (ρ (φ b))}
      one_mem' := by
        show ent (h 1) * g = g * ent (ρ (φ 1))
        rw [map_one, map_one, map_one, ent_one, one_mul, mul_one]
      mul_mem' := fun {a b} ha hb => by
        have ha : ent (h a) * g = g * ent (ρ (φ a)) := ha
        have hb : ent (h b) * g = g * ent (ρ (φ b)) := hb
        show ent (h (a * b)) * g = g * ent (ρ (φ (a * b)))
        rw [map_mul, map_mul, map_mul, ent_mul, ent_mul, mul_assoc, hb, ← mul_assoc, ha,
          mul_assoc]
      inv_mem' := fun {a} ha => by
        have ha : ent (h a) * g = g * ent (ρ (φ a)) := ha
        show ent (h a⁻¹) * g = g * ent (ρ (φ a⁻¹))
        rw [map_inv, map_inv, map_inv]
        have h1 : ent (ρ (φ a)) * ent (ρ (φ a))⁻¹ = 1 := by rw [← ent_mul, mul_inv_cancel, ent_one]
        have h2 := ent_inv_mul (h a)
        calc ent (h a)⁻¹ * g
            = ent (h a)⁻¹ * (g * ent (ρ (φ a))) * ent (ρ (φ a))⁻¹ := by
              rw [mul_assoc, mul_assoc, h1, mul_one]
          _ = _ := by rw [← ha, ← mul_assoc, h2, one_mul] }
  have hS : S = ⊤ := by
    rw [eq_top_iff, ← PresentedGroup.closure_range_of, Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    show ent (h (PresentedGroup.of i)) * g = g * ent (ρ (φ (PresentedGroup.of i)))
    rw [hh]
    refine mat_ext ?_
    fin_cases i
    · rw [show φ (PresentedGroup.of ((fun i => i) ⟨0, by decide⟩)) = _ from e0, hx]; decide +kernel
    · rw [show φ (PresentedGroup.of ((fun i => i) ⟨1, by decide⟩)) = _ from e1, map_mul, map_mul, map_inv,
        hx, hx]; decide +kernel
    · rw [show φ (PresentedGroup.of ((fun i => i) ⟨2, by decide⟩)) = _ from e2, hx]; decide +kernel
  exact ⟨φ, hsurj, fun b => (hS ▸ Subgroup.mem_top b : b ∈ S)⟩

/-- **The colouring representation is injective if the holonomy of the two octahedra is.** -/
theorem injective_of_holonomy {h : BorromeanGroup →* SLtwo GaussianInt}
    (hh : ∀ i, h (PresentedGroup.of i) = octMeridian i) (hinj : Function.Injective h)
    {ρ : LinkGroup 2 borWord →* SLtwo GaussianInt} (hx : ∀ k, ρ (x 2 borWord k) = par (borVec k)) :
    Function.Injective ρ := by
  obtain ⟨φ, hsurj, hφ⟩ := exists_intertwine hh hx
  refine (injective_iff_map_eq_one ρ).2 fun a ha => ?_
  obtain ⟨b, rfl⟩ := hsurj a
  have hb := hφ b
  rw [ha, ent_one, mul_one] at hb
  suffices h1 : h b = 1 by rw [hinj (h1.trans (map_one _).symm), map_one]
  set M := ent (h b)
  have c1 := congrArg e00 hb
  have c2 := congrArg e01 hb
  have c3 := congrArg e10 hb
  have c4 := congrArg e11 hb
  simp only [octMat, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE, e10_ofE, e11_ofE] at c1 c2 c3 c4
  have two : ∀ z w : GaussianInt, 2 * z = 2 * w → z = w := fun z w h =>
    mul_left_cancel₀ (by decide) h
  have k : (⟨3, 1⟩ : GaussianInt) - ⟨0, 1⟩ * ⟨1, -1⟩ = 2 := by decide
  refine SL_ext ?_ ?_ ?_ ?_ <;> rw [ent_one] <;> apply two
  · simp only [e00_one]; linear_combination c1 - ⟨1, -1⟩ * c2 - (e00 M - 1) * k
  · simp only [e01_one]; linear_combination ⟨3, 1⟩ * c2 - ⟨0, 1⟩ * c1 - e01 M * k
  · simp only [e10_one]; linear_combination c3 - ⟨1, -1⟩ * c4 - e10 M * k
  · simp only [e11_one]; linear_combination ⟨3, 1⟩ * c4 - ⟨0, 1⟩ * c3 - (e11 M - 1) * k

end QOU.HyperbolicVolume
