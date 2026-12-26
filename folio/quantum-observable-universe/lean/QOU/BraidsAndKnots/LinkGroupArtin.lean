import MathlibExt.LinkVolumeClass
import QOU.BraidsAndKnots.ArtinRepresentation

/-!
# The group of a closed braid word is the link group of Artin's representation

`LinkVolumeClass.LinkGroup N w` has one generator for each strand, and the relations say that the
colours after the word `w` are the colours before it. A crossing changes the colours by the Artin
automorphism of a generator, so the relations are `β (x_k) = x_k` for the braid `β` of the word, and
the group is `linkGroupAlg β`. In particular it depends on the braid only, not on the word, and
conjugate braids have isomorphic groups.

The positive crossing `(i, true)` changes the colours `(a, b)` to `(b, b⁻¹ a b)`. In the convention of
`ArtinRepresentation` this is the action of `σ_i⁻¹`, which fixes the sign in `letter`.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.BraidsAndKnots.LinkGroupArtin

open MathlibExt.CrossingChains MathlibExt.LinkVolumeClass QOU.BraidsAndKnots.ArtinRepresentation
open QOU.MathlibExt.Braid (BraidGroup σ)

/-- The braid of one crossing. -/
def letter (N : ℕ) (l : ℕ × Bool) : BraidGroup N :=
  if h : l.1 < N then (if l.2 then (σ ⟨l.1, h⟩)⁻¹ else σ ⟨l.1, h⟩) else 1

/-- The braid of a word on the strands `0, …, N`. -/
def braidOf (N : ℕ) (w : Word) : BraidGroup N := (w.map (letter N)).prod

/-- One crossing changes the colours by the Artin automorphism of its letter. -/
theorem act_fcol {N : ℕ} {l : ℕ × Bool} (hl : l.1 < N) (k : ℕ) (hk : k ≤ N) :
    (act (F N) l (fcol N) k).1 = artinRep N (letter N l) (fcol N k).1 := by
  obtain ⟨i, b⟩ := l
  have hi : i < N := hl
  have e0 : (fcol N i).1 = ArtinRepresentation.x (Fin.castSucc ⟨i, hi⟩) := by
    simp only [fcol]; congr 1; exact Fin.ext (by simp; omega)
  have e1 : (fcol N (i + 1)).1 = ArtinRepresentation.x (Fin.succ ⟨i, hi⟩) := by
    simp only [fcol]; congr 1; exact Fin.ext (by simp; omega)
  have hsymm : ∀ w : F N, (aut (⟨i, hi⟩ : Fin N))⁻¹ w = bwd ⟨i, hi⟩ w := fun _ => rfl
  by_cases h0 : k = i
  · subst h0
    cases b
    · simp only [act, letter, dif_pos hi, if_true, e0]
      show (fcol N k).1 * (fcol N (k + 1)).1 * ((fcol N k).1)⁻¹ = _
      rw [e0, e1, if_neg Bool.false_ne_true, artinRep_σ, aut_apply, fwd_castSucc]
    · simp only [act, letter, dif_pos hi, if_true, map_inv, artinRep_σ, hsymm, e0, e1, bwd_castSucc]
  · by_cases h1 : k = i + 1
    · subst h1
      cases b
      · have h2 : act (F N) (i, false) (fcol N) (i + 1) = fcol N i := by simp [act]
        have h3 : letter N (i, false) = σ ⟨i, hi⟩ := by simp [letter, hi]
        rw [h2, h3, artinRep_σ, aut_apply, e1, fwd_succ, e0]
      · simp only [act, letter, dif_pos hi, if_true, map_inv, artinRep_σ, hsymm, e1, bwd_succ,
          if_neg h0]
        show ((fcol N (i + 1)).1)⁻¹ * (fcol N i).1 * (((fcol N (i + 1)).1)⁻¹)⁻¹ = _
        rw [e0, e1, inv_inv]
    · have e2 : (fcol N k).1 = ArtinRepresentation.x ⟨k, by omega⟩ := by
        simp only [fcol]; congr 1; exact Fin.ext (by simp; omega)
      have n0 : (⟨k, by omega⟩ : Fin (N + 1)) ≠ Fin.castSucc ⟨i, hi⟩ :=
        fun h => h0 (by simpa using congrArg Fin.val h)
      have n1 : (⟨k, by omega⟩ : Fin (N + 1)) ≠ Fin.succ ⟨i, hi⟩ :=
        fun h => h1 (by simpa using congrArg Fin.val h)
      rw [act_of_ne _ _ h0 h1, e2]
      cases b
      · simp [letter, dif_pos hi, artinRep_σ, fwd_other _ n0 n1]
      · simp only [letter, dif_pos hi, if_true, map_inv, artinRep_σ, hsymm, bwd_other _ n0 n1]

/-- **The colours after a word** are the images of the generators under the braid of the word. -/
theorem actW_fcol {N : ℕ} {w : Word} (hw : Valid N w) (k : ℕ) (hk : k ≤ N) :
    (actW (F N) w (fcol N) k).1 = artinRep N (braidOf N w) (fcol N k).1 := by
  induction w with
  | nil => simp [braidOf, actW]
  | cons l w ih =>
    have hw' : Valid N w := fun m h => hw m (by simp [h])
    let φ : F N →* F N := (artinRep N (letter N l)).toMonoidHom
    have h1 : ∀ j ≤ N, act (F N) l (fcol N) j
        = (mapPts (Y' := full (F N)) φ (fun _ _ => trivial) ∘ fcol N) j :=
      fun j hj => Subtype.ext (act_fcol (hw l (by simp)) j hj)
    rw [actW, actW_congr hw' h1 k hk,
      ← actW_val (Y' := full (F N)) φ (fun _ _ => trivial) w (fcol N)]
    show φ (actW (F N) w (fcol N) k).1 = _
    rw [ih hw', show braidOf N (l :: w) = letter N l * braidOf N w by simp [braidOf], map_mul,
      MulAut.mul_apply]
    rfl

/-- **The relations of the closed word are the relations `β (x_k) = x_k`.** -/
theorem rels_eq {N : ℕ} {w : Word} (hw : Valid N w) :
    rels N w = fixRels (artinRep N (braidOf N w)) := by
  ext r
  constructor
  · rintro ⟨k, hk, rfl⟩
    refine ⟨⟨k, by omega⟩, ?_⟩
    have e : (fcol N k).1 = ArtinRepresentation.x (⟨k, by omega⟩ : Fin (N + 1)) := by
      simp only [fcol]; congr 1; exact Fin.ext (by simp; omega)
    rw [actW_fcol hw k hk, e]
  · rintro ⟨k, rfl⟩
    refine ⟨k, by omega, ?_⟩
    have e : (fcol N k).1 = ArtinRepresentation.x k := by
      simp only [fcol]; congr 1; exact Fin.ext (by simp; omega)
    rw [actW_fcol hw k (by omega), e]

/-- **The group of a closed braid word is the algebraic link group of its braid**, and the generator
of a strand is the generator of that strand. -/
theorem exists_linkGroup_equiv {N : ℕ} {w : Word} (hw : Valid N w) :
    ∃ e : LinkGroup N w ≃* linkGroupAlg (braidOf N w), ∀ k (hk : k ≤ N),
      e (MathlibExt.LinkVolumeClass.x N w k) = PresentedGroup.of ⟨k, by omega⟩ := by
  refine ⟨QuotientGroup.quotientMulEquivOfEq (by rw [rels_eq hw]), fun k hk => ?_⟩
  have e : (fcol N k).1 = ArtinRepresentation.x (⟨k, by omega⟩ : Fin (N + 1)) := by
    simp only [fcol]; congr 1; exact Fin.ext (by simp; omega)
  show PresentedGroup.mk _ (fcol N k).1 = _
  rw [e]; rfl

/-- **A braid and its inverse have the same link group**, with the same generators: the relations
`β (w) = w` and `β⁻¹ (w) = w` say the same. -/
theorem exists_linkGroupAlg_inv {n : ℕ} (β : BraidGroup n) :
    ∃ e : linkGroupAlg β ≃* linkGroupAlg β⁻¹, ∀ k,
      e (PresentedGroup.of k) = PresentedGroup.of k := by
  have key : ∀ φ : MulAut (F n), Subgroup.normalClosure (fixAll φ)
      ≤ Subgroup.normalClosure (fixAll φ⁻¹) := by
    intro φ
    refine Subgroup.normalClosure_le_normal ?_
    rintro _ ⟨w, rfl⟩
    have h1 : φ⁻¹ (φ w) * (φ w)⁻¹ ∈ Subgroup.normalClosure (fixAll φ⁻¹) :=
      Subgroup.subset_normalClosure ⟨φ w, rfl⟩
    rw [MulAut.inv_apply_self] at h1
    have h2 := Subgroup.inv_mem _ h1
    rwa [mul_inv_rev, inv_inv] at h2
  have h : Subgroup.normalClosure (fixRels (artinRep n β))
      = Subgroup.normalClosure (fixRels (artinRep n β⁻¹)) := by
    rw [normalClosure_fixRels, normalClosure_fixRels, map_inv]
    exact le_antisymm (key _) (by simpa using key (artinRep n β)⁻¹)
  exact ⟨QuotientGroup.quotientMulEquivOfEq h, fun k => rfl⟩

end QOU.BraidsAndKnots.LinkGroupArtin
