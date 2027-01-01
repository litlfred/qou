import HeckeTemperleyLieb.BraidedStrandAction
import QOU.BraidsAndKnots.ArtinRepresentation
import QOU.Core.BorromeanGluing
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.Algebra.FreeAbelianGroup.Finsupp

/-!
# The abelianised group of a closed braid

The group of the closure of a braid `β` has a generator `x_j` for each strand and the relations
`β (x_j) = x_j` (`linkGroupAlg β`). Artin's automorphism sends `x_j` to a conjugate of the generator
of the strand that `j` is joined to, so in an abelian quotient the relations only identify the
generators of the strands of one component.

* `exists_abelianizationEquiv`: the abelianised group is the free abelian group on the cycles of the
  permutation of `β`, and the class of `x_j` is the basis element of the cycle of `j`.
* `isEmpty_mulEquiv_trivial`: the Borromean group is not isomorphic to the group of the closure of the
  trivial braid on three strands, although their abelianised groups are (both have three cycles).
  The proof counts homomorphisms to the permutations of three letters.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.LinkGroupAbelianization

open QOU.BraidsAndKnots.ArtinRepresentation QOU.MathlibExt.Braid
open HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)

variable {n : ℕ}

/-- **In an abelian group Artin's automorphism only permutes the generators.** -/
theorem lift_artinRep {A : Type*} [CommGroup A] (β : BraidGroup n) :
    ∀ (c : Fin (n + 1) → A) (w : F n),
      FreeGroup.lift c (artinRep n β w) = FreeGroup.lift (c ∘ braidPerm n β) w := by
  let S : Subgroup (BraidGroup n) :=
    { carrier := {β | ∀ (c : Fin (n + 1) → A) (w : F n),
        FreeGroup.lift c (artinRep n β w) = FreeGroup.lift (c ∘ braidPerm n β) w}
      one_mem' := fun c w => by simp
      mul_mem' := fun {β γ} hβ hγ c w => by
        rw [map_mul, MulAut.mul_apply, hβ, hγ, map_mul]; rfl
      inv_mem' := fun {β} hβ c w => by
        have h := hβ (c ∘ braidPerm n β⁻¹) (artinRep n β⁻¹ w)
        rw [← MulAut.mul_apply, ← map_mul, mul_inv_cancel, map_one, MulAut.one_apply] at h
        have e : (c ∘ braidPerm n β⁻¹) ∘ braidPerm n β = c := by
          funext j; simp
        rw [e] at h
        exact h.symm }
  have hgen : Set.range (fun i => (σ i : BraidGroup n)) ⊆ S := by
    rintro _ ⟨i, rfl⟩ c w
    change FreeGroup.lift c (artinRep n (σ i) w) = FreeGroup.lift (c ∘ braidPerm n (σ i)) w
    rw [artinRep_σ, braidPerm_σ, aut_apply]
    have h : (FreeGroup.lift c).comp (fwd i)
        = FreeGroup.lift (c ∘ Equiv.swap i.castSucc i.succ) := by
      apply FreeGroup.ext_hom; intro j
      rw [MonoidHom.comp_apply]
      rcases cases3 i j with rfl | rfl | ⟨h1, h2⟩
      · simp
      · simp
      · rw [fwd_other i h1 h2]; simp [Equiv.swap_apply_of_ne_of_ne h1 h2]
    exact DFunLike.congr_fun h w
  have hβ : β ∈ Subgroup.closure (Set.range fun i => (σ i : BraidGroup n)) :=
    (PresentedGroup.closure_range_of _ :
      Subgroup.closure (Set.range fun i => (σ i : BraidGroup n)) = ⊤) ▸ Subgroup.mem_top β
  intro c w
  exact ((Subgroup.closure_le S).2 hgen hβ : β ∈ S) c w

/-- The cycles of the permutation of `β`: the components of its closure. -/
abbrev Cycles (β : BraidGroup n) : Type :=
  Quotient (Equiv.Perm.SameCycle.setoid (braidPerm n β))

/-- The cycle of a strand. -/
def cyc (β : BraidGroup n) (j : Fin (n + 1)) : Cycles β :=
  Quotient.mk (Equiv.Perm.SameCycle.setoid (braidPerm n β)) j

/-- A function that `π` preserves is preserved by the powers of `π`. -/
theorem apply_zpow_eq {α γ : Type*} {π : Equiv.Perm α} (u : α → γ) (hu : ∀ i, u (π i) = u i)
    (k : ℤ) : ∀ i, u ((π ^ k) i) = u i := by
  induction k using Int.induction_on with
  | zero => intro i; rfl
  | succ k ih => intro i; rw [add_comm, zpow_add, zpow_one, Equiv.Perm.mul_apply, hu, ih]
  | pred k ih =>
    intro i
    rw [← hu, ← Equiv.Perm.mul_apply, ← zpow_one_add,
      show (1 : ℤ) + (-(k : ℤ) - 1) = -k by ring, ih]

/-- The class of `x_j` in the abelianised group depends on the cycle of `j` only. -/
theorem of_eq (β : BraidGroup n) (j : Fin (n + 1)) :
    Abelianization.of (PresentedGroup.of (rels := fixRels (artinRep n β)) (braidPerm n β j))
      = Abelianization.of (PresentedGroup.of j) := by
  have h : PresentedGroup.mk (fixRels (artinRep n β)) (artinRep n β (x j))
      = PresentedGroup.of j := by
    have h0 : PresentedGroup.mk (fixRels (artinRep n β)) (artinRep n β (x j) * (x j)⁻¹) = 1 :=
      PresentedGroup.mk_eq_one_iff.mpr (Subgroup.subset_normalClosure ⟨j, rfl⟩)
    rw [map_mul, map_inv] at h0
    exact mul_inv_eq_one.mp h0
  let c : Fin (n + 1) → Abelianization (linkGroupAlg β) := fun j =>
    Abelianization.of (PresentedGroup.of j)
  have hc : FreeGroup.lift c
      = (Abelianization.of).comp (PresentedGroup.mk (fixRels (artinRep n β))) := by
    apply FreeGroup.ext_hom; intro j
    rw [FreeGroup.lift_apply_of]; rfl
  have h2 := lift_artinRep β c (x j)
  rw [hc, MonoidHom.comp_apply, h] at h2
  simpa [c] using h2.symm

/-- **The abelianised group of a closed braid** is free abelian on the components of the closure, and
the class of the generator of a strand is the basis element of its component. -/
theorem exists_abelianizationEquiv (β : BraidGroup n) :
    ∃ e : Abelianization (linkGroupAlg β) ≃* Multiplicative (Cycles β →₀ ℤ),
      ∀ j, e (Abelianization.of (PresentedGroup.of j))
        = Multiplicative.ofAdd (Finsupp.single (cyc β j) 1) := by
  let b : Fin (n + 1) → Multiplicative (Cycles β →₀ ℤ) := fun j =>
    Multiplicative.ofAdd (Finsupp.single (cyc β j) 1)
  have hb : b ∘ braidPerm n β = b := funext fun j => by
    have : cyc β (braidPerm n β j) = cyc β j :=
      Quotient.sound (Equiv.Perm.sameCycle_apply_left.mpr (Equiv.Perm.SameCycle.refl _ _))
    simp only [b, Function.comp_apply, this]
  let f : linkGroupAlg β →* Multiplicative (Cycles β →₀ ℤ) := PresentedGroup.toGroup (f := b) (by
    rintro _ ⟨j, rfl⟩
    rw [map_mul, map_inv, lift_artinRep, hb, mul_inv_cancel])
  have hf : ∀ j, f (PresentedGroup.of j) = b j := fun j => PresentedGroup.toGroup.of _
  let g0 : Cycles β → Abelianization (linkGroupAlg β) :=
    Quotient.lift (fun j => Abelianization.of (PresentedGroup.of j)) (by
      rintro i j ⟨k, hk⟩
      rw [← hk]
      exact (apply_zpow_eq (fun j => Abelianization.of (PresentedGroup.of j)) (of_eq β) k i).symm)
  let g : Multiplicative (Cycles β →₀ ℤ) →* Abelianization (linkGroupAlg β) :=
    AddMonoidHom.toMultiplicativeLeft
      (Finsupp.liftAddHom fun c => (zmultiplesHom _ (Additive.ofMul (g0 c))))
  have hg : ∀ j, g (b j) = Abelianization.of (PresentedGroup.of j) := fun j => by
    change Additive.toMul (Finsupp.liftAddHom
      (fun c => (zmultiplesHom _ (Additive.ofMul (g0 c)))) (Finsupp.single (cyc β j) 1)) = _
    rw [Finsupp.liftAddHom_apply_single]
    simp only [zmultiplesHom_apply, one_zsmul]
    rfl
  refine ⟨MonoidHom.toMulEquiv (Abelianization.lift f) g ?_ ?_, fun j => ?_⟩
  · refine Abelianization.hom_ext _ _ (PresentedGroup.ext fun j => ?_)
    change g (Abelianization.lift f (Abelianization.of (PresentedGroup.of j))) = _
    rw [Abelianization.lift_apply_of, hf, hg]; rfl
  · refine MonoidHom.toAdditive.injective (Finsupp.addHom_ext' fun c => AddMonoidHom.ext_int ?_)
    induction c using Quotient.inductionOn with
    | h j =>
      change Abelianization.lift f (g (b j)) = b j
      rw [hg, Abelianization.lift_apply_of, hf]
  · change Abelianization.lift f (Abelianization.of (PresentedGroup.of j)) = _
    rw [Abelianization.lift_apply_of, hf]

open QOU.Core.BorromeanGluing HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure in
/-- **The Borromean group is not the group of three separate circles**, the group `⟨x₀, x₁, x₂⟩` with
the relations of the trivial braid. -/
theorem isEmpty_mulEquiv_trivial : IsEmpty (linkGroupAlg (1 : BraidGroup 2) ≃* BorromeanGroup) := by
  refine ⟨fun e => ?_⟩
  let H := Equiv.Perm (Fin 3)
  have hrel : ∀ c : Fin 3 → H, ∀ r ∈ fixRels (artinRep 2 1), FreeGroup.lift c r = 1 := by
    rintro c _ ⟨j, rfl⟩; simp
  let T : (Fin 3 → H) → (Fin 3 → H) := fun c j =>
    PresentedGroup.toGroup (hrel c) (e.symm (PresentedGroup.of j))
  have hinj : Function.Injective T := fun c d h => by
    have h1 : (PresentedGroup.toGroup (hrel c)).comp e.symm.toMonoidHom
        = (PresentedGroup.toGroup (hrel d)).comp e.symm.toMonoidHom :=
      PresentedGroup.ext fun j => congrFun h j
    funext j
    have h2 := DFunLike.congr_fun h1 (e (PresentedGroup.of j))
    simpa using h2
  have hfix : ∀ c, artinWord borromeanSignedWord (T c) = T c := fun c => by
    let φ : FreeGroup (Fin 3) →* H := ((PresentedGroup.toGroup (hrel c)).comp
      e.symm.toMonoidHom).comp (PresentedGroup.mk (closureRelators borromeanSignedWord))
    have h := artinWord_map φ borromeanSignedWord FreeGroup.of
    refine h.trans (funext fun i => ?_)
    have h3 : PresentedGroup.mk (closureRelators borromeanSignedWord)
        (artinWord borromeanSignedWord FreeGroup.of i * (FreeGroup.of i)⁻¹) = 1 :=
      PresentedGroup.mk_eq_one_iff.mpr (Subgroup.subset_normalClosure ⟨i, rfl⟩)
    rw [map_mul, map_inv] at h3
    exact congrArg ((PresentedGroup.toGroup (hrel c)).comp e.symm.toMonoidHom)
      (mul_inv_eq_one.mp h3)
  obtain ⟨c, hc⟩ := Finite.injective_iff_surjective.mp hinj
    ![Equiv.swap 0 1, Equiv.swap 0 1, Equiv.swap 1 2]
  have h := hfix c
  rw [hc] at h
  revert h
  decide +kernel

end QOU.BraidsAndKnots.LinkGroupAbelianization
