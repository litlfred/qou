import Mathlib.RingTheory.IsTensorProduct
import MathlibExt.LieCohomology.SymmetricPair

/-!
# Relative cohomology of a symmetric pair by extension of scalars

Let `S` be a commutative algebra over a commutative ring `R` and let `L` be a Lie algebra over `S`,
regarded as a Lie algebra over `R`. Let `L = K ⊕ P` be a symmetric pair over `R` such that `K` spans
`L` over `S` and `P` is an `R`-form of `L`, that is `S ⊗_R P = L`. The standard example is
`R = ℝ`, `S = ℂ`, `L = 𝔤𝔩_N(ℂ)`, `K = 𝔲(N)` and `P` the Hermitian endomorphisms.

For an `S`-module `M` without `2`-torsion, on which `L` acts trivially,

  `Hⁿ(L, K; M) ≃ {S-multilinear alternating maps Lⁿ → M invariant under L}`

(`IsSymmetricPair.relCohomologyEquivInvariant`). The left side is over `R`, the right side over `S`.
-/

set_option autoImplicit false

namespace LieCohomology

open Function

/-! ## Multilinear maps and extension of scalars -/

section Extension

variable {R S P L M : Type*} [CommRing R] [CommRing S] [Algebra R S]
variable [AddCommGroup P] [Module R P] [AddCommGroup L] [Module R L] [Module S L]
variable [IsScalarTower R S L] [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]

omit [Module R L] [IsScalarTower R S L] in
instance isScalarTower_alternatingMap {α : Type*} : IsScalarTower R S (L [⋀^α]→ₗ[S] M) :=
  ⟨fun r s f => AlternatingMap.ext fun x => smul_assoc r s (f x)⟩

variable {j : P →ₗ[R] L} (hj : IsBaseChange S j)
include hj

omit [Module R M] [IsScalarTower R S M] in
/-- An `S`-multilinear map on `L` is determined by its values on an `R`-form. -/
theorem ext_of_isBaseChange {α : Type*} [Fintype α] [DecidableEq α]
    {f g : MultilinearMap S (fun _ : α => L) M}
    (h : ∀ p : α → P, f (fun a => j (p a)) = g fun a => j (p a)) : f = g := by
  have key : ∀ (s : Finset α) (X : α → L) (p : α → P),
      f (s.piecewise X fun a => j (p a)) = g (s.piecewise X fun a => j (p a)) := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro X p; simpa using h p
    | insert a s ha ih =>
      intro X p
      have e : f.toLinearMap (s.piecewise X fun a => j (p a)) a =
          g.toLinearMap (s.piecewise X fun a => j (p a)) a := by
        refine hj.algHom_ext _ _ fun y => ?_
        have := ih X (update p a y)
        have hu : (fun c => j (update p a y c)) = update (fun c => j (p c)) a (j y) := by
          funext c; rcases eq_or_ne c a with rfl | hc <;> simp [*]
        rw [hu, ← Finset.update_piecewise_of_notMem _ _ _ ha] at this
        exact this
      have := LinearMap.congr_fun e (X a)
      rw [Finset.piecewise_insert]
      exact this
  ext X
  simpa using key Finset.univ X 0

/-- Every `R`-multilinear map on an `R`-form extends to an `S`-multilinear map. -/
theorem exists_extension {n : ℕ} (f : MultilinearMap R (fun _ : Fin n => P) M) :
    ∃ F : MultilinearMap S (fun _ : Fin n => L) M, ∀ p, F (fun a => j (p a)) = f p := by
  induction n with
  | zero =>
    refine ⟨MultilinearMap.constOfIsEmpty S _ (f 0), fun p => ?_⟩
    rw [MultilinearMap.constOfIsEmpty_apply]
    exact congrArg f (Subsingleton.elim _ _)
  | succ n ih =>
    choose E hE using ih
    have : IsScalarTower R S (MultilinearMap S (fun _ : Fin n => L) M) :=
      ⟨fun r s f => MultilinearMap.ext fun x => smul_assoc r s (f x)⟩
    let T : P →ₗ[R] MultilinearMap S (fun _ : Fin n => L) M :=
      { toFun := fun y => E (f.curryLeft y)
        map_add' := fun y y' => ext_of_isBaseChange hj fun p => by
          rw [MultilinearMap.add_apply, hE, hE, hE, map_add, MultilinearMap.add_apply]
        map_smul' := fun c y => ext_of_isBaseChange hj fun p => by
          rw [RingHom.id_apply, MultilinearMap.smul_apply, hE, hE, map_smul,
            MultilinearMap.smul_apply] }
    refine ⟨LinearMap.uncurryLeft (hj.lift T), fun p => ?_⟩
    rw [LinearMap.uncurryLeft_apply, hj.lift_eq]
    change E (f.curryLeft (p 0)) (fun a => j (Fin.tail p a)) = _
    rw [hE, MultilinearMap.curryLeft_apply, Fin.cons_self_tail]

/-- The same for alternating maps, when `M` has no `2`-torsion. -/
theorem exists_alternating_extension {n : ℕ} (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0)
    (f : P [⋀^Fin n]→ₗ[R] M) :
    ∃ F : L [⋀^Fin n]→ₗ[S] M, ∀ p, F (fun a => j (p a)) = f p := by
  obtain ⟨F, hF⟩ := exists_extension hj f.toMultilinearMap
  refine ⟨{ F with map_eq_zero_of_eq' := ?_ }, hF⟩
  intro X a c hX hac
  have hs : F.domDomCongr (Equiv.swap a c) = -F := by
    refine ext_of_isBaseChange hj fun p => ?_
    change F (fun i => j (p (Equiv.swap a c i))) = -F fun i => j (p i)
    rw [hF p]
    exact (hF fun i => p (Equiv.swap a c i)).trans (f.map_swap p hac)
  have h₁ := congrArg (fun G => G X) hs
  have h₃ : (fun i => X (Equiv.swap a c i)) = X := by
    funext i
    rcases eq_or_ne i a with rfl | hi
    · simp [hX]
    · rcases eq_or_ne i c with rfl | hk
      · simp [hX]
      · simp [Equiv.swap_apply_of_ne_of_ne hi hk]
  simp only [MultilinearMap.domDomCongr_apply, MultilinearMap.neg_apply, h₃] at h₁
  exact h2 _ (by rw [two_nsmul]; exact eq_neg_iff_add_eq_zero.mp h₁)

end Extension

/-! ## The invariant forms -/

section Invariant

variable (S L M : Type*) [CommRing S] [LieRing L] [LieAlgebra S L] [AddCommGroup M] [Module S M]

/-- The `S`-multilinear alternating maps `Lⁿ → M` invariant under `L`. -/
def lieInvariantForms (n : ℕ) : Submodule S (L [⋀^Fin n]→ₗ[S] M) where
  carrier := {F | ∀ y : L, sumUpdate (LieAlgebra.ad S L y) F = 0}
  add_mem' {F F'} h h' y := by
    ext X
    have a := DFunLike.congr_fun (h y) X
    have b := DFunLike.congr_fun (h' y) X
    simp only [sumUpdate_apply, AlternatingMap.add_apply, Finset.sum_add_distrib] at a b ⊢
    rw [a, b]; exact add_zero _
  zero_mem' y := by ext X; simp [sumUpdate_apply]
  smul_mem' c F h y := by
    ext X
    have a := DFunLike.congr_fun (h y) X
    simp only [sumUpdate_apply, AlternatingMap.smul_apply, ← Finset.smul_sum] at a ⊢
    rw [a]; exact smul_zero _

variable {S L M}

/-- `∑ᵢ F(…, [y, Xᵢ], …)` is linear in `y`. -/
theorem sumUpdate_ad_eq_zero_of_span {n : ℕ} {F : L [⋀^Fin n]→ₗ[S] M} {s : Set L}
    (hs : Submodule.span S s = ⊤) (h : ∀ y ∈ s, sumUpdate (LieAlgebra.ad S L y) F = 0) :
    F ∈ lieInvariantForms S L M n := by
  intro y
  have hy : y ∈ Submodule.span S s := hs ▸ Submodule.mem_top
  induction hy using Submodule.span_induction with
  | mem y hy => exact h y hy
  | zero => ext X; simp [sumUpdate_apply]
  | add y z _ _ hy hz =>
    ext X
    have a := DFunLike.congr_fun hy X
    have b := DFunLike.congr_fun hz X
    simp only [sumUpdate_apply, LieAlgebra.ad_apply, add_lie, AlternatingMap.map_update_add,
      Finset.sum_add_distrib] at a b ⊢
    rw [a, b]; exact add_zero _
  | smul c y _ hy =>
    ext X
    have a := DFunLike.congr_fun hy X
    simp only [sumUpdate_apply, LieAlgebra.ad_apply, smul_lie, AlternatingMap.map_update_smul,
      ← Finset.smul_sum] at a ⊢
    rw [a]; exact smul_zero _

end Invariant

/-! ## The theorem -/

section Main

universe u v w

variable {R : Type u} {L : Type v} {M : Type w} {S G : Type*} [CommRing R] [CommRing S]
variable [Algebra R S] [LieRing L] [LieAlgebra R L] [LieAlgebra S L] [IsScalarTower R S L]
variable [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
variable [LieRingModule L M] [LieModule R L M] [LieModule.IsTrivial L M]
variable {K : LieSubalgebra R L} {P : Submodule R L} {T : Symmetries R L M G}

/-- Restriction of `L`-invariant `S`-forms on `L` to `P`. -/
noncomputable def IsSymmetricPair.restrictForms (h : IsSymmetricPair K P T) (n : ℕ)
    (hsymm : ∀ g, ∀ F ∈ lieInvariantForms S L M n, ∀ p : Fin n → P,
      T.onMod g (F fun i => T.onLie g (p i)) = F fun i => (p i : L)) :
    lieInvariantForms S L M n →ₗ[R] h.invForms n where
  toFun F := ⟨{ ((F : L [⋀^Fin n]→ₗ[S] M).toMultilinearMap.restrictScalars R).compLinearMap
      fun _ => P.subtype with
      map_eq_zero_of_eq' := fun p i k hp hik =>
        (F : L [⋀^Fin n]→ₗ[S] M).map_eq_zero_of_eq _ (congrArg Subtype.val hp) hik }, by
    refine ⟨fun x => ?_, fun g => ?_⟩
    · ext p
      have a := DFunLike.congr_fun (F.2 (x : L)) fun i => (p i : L)
      rw [sumUpdate_apply] at a ⊢
      refine Eq.trans (Finset.sum_congr rfl fun i _ => ?_) a
      refine congrArg (F : L [⋀^Fin n]→ₗ[S] M) ?_
      ext k
      rcases eq_or_ne k i with rfl | hk <;> (simp [*, IsSymmetricPair.adP]; try rfl)
    · ext p
      exact hsymm g F F.2 p⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

omit [LieModule R L M] [LieModule.IsTrivial L M] in
theorem IsSymmetricPair.restrictForms_bijective (h : IsSymmetricPair K P T) (n : ℕ)
    (hsymm : ∀ g, ∀ F ∈ lieInvariantForms S L M n, ∀ p : Fin n → P,
      T.onMod g (F fun i => T.onLie g (p i)) = F fun i => (p i : L))
    (hK : Submodule.span S (K : Set L) = ⊤) (hP : IsBaseChange S P.subtype)
    (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0) : Bijective (h.restrictForms n hsymm) := by
  constructor
  · intro F F' hF
    refine Subtype.ext (AlternatingMap.coe_multilinearMap_injective ?_)
    exact ext_of_isBaseChange hP fun p =>
      DFunLike.congr_fun (congrArg Subtype.val hF) p
  · rintro ⟨f, hf, -⟩
    obtain ⟨F, hF⟩ := exists_alternating_extension hP h2 f
    have hinv : F ∈ lieInvariantForms S L M n := by
      refine sumUpdate_ad_eq_zero_of_span hK fun x hx => ?_
      refine AlternatingMap.coe_multilinearMap_injective (ext_of_isBaseChange hP fun p => ?_)
      have a := DFunLike.congr_fun (hf ⟨x, hx⟩) p
      change sumUpdate (LieAlgebra.ad S L x) F (fun i => (p i : L)) = 0
      rw [sumUpdate_apply] at a ⊢
      refine Eq.trans (Finset.sum_congr rfl fun i _ => ?_) a
      rw [← hF]
      refine congrArg F ?_
      ext k
      rcases eq_or_ne k i with rfl | hk <;> (simp [*, IsSymmetricPair.adP]; try rfl)
    exact ⟨⟨F, hinv⟩, Subtype.ext (AlternatingMap.ext hF)⟩

/-- **Relative cohomology of a symmetric pair whose `P` is an `R`-form of the `S`-Lie algebra `L`.**
The hypothesis `hsymm` says that the symmetries fix the `L`-invariant forms; it is empty when there
are no symmetries, and holds for a group acting by inner automorphisms. -/
noncomputable def IsSymmetricPair.relCohomologyEquivInvariant (h : IsSymmetricPair K P T) (n : ℕ)
    (hsymm : ∀ g, ∀ F ∈ lieInvariantForms S L M n, ∀ p : Fin n → P,
      T.onMod g (F fun i => T.onLie g (p i)) = F fun i => (p i : L))
    (hK : Submodule.span S (K : Set L) = ⊤) (hP : IsBaseChange S P.subtype)
    (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0) :
    relCohomology K T n ≃ₗ[R] lieInvariantForms S L M n :=
  (h.relCohomologyEquivInvForms n).trans
    (LinearEquiv.ofBijective _ (h.restrictForms_bijective n hsymm hK hP h2)).symm

end Main

end LieCohomology
