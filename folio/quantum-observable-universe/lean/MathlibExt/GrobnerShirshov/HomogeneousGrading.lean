import UGB.GrobnerShirshov.Quotient
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition

/-!
# Homogeneous rewriting systems: the degree pieces of the quotient

A rewriting system is **homogeneous** when each relation has all its monomials of one length.
Then the length-`d` projection of the free algebra maps the ideal into itself, so it descends to
the quotient `A = k⟨G⟩/(Σ)`. The **degree-`d` piece** `degPart sys d` is the span of the classes
of the words of length `d`.

Main result (`exists_degPart_basis`): if the normal words are a basis of `A`
(`NormalFormBasis`), then the normal words **of length `d`** are a basis of `degPart sys d`. So the
Hilbert series of a homogeneous quotient with a normal-form basis is the generating function of
its normal words by length: `degRank sys d`, the rank of the degree-`d` piece, is the number of
normal words of length `d` (`degRank_eq_card`).
-/

namespace MathlibExt.GrobnerShirshov.HomogeneousGrading

open UGB.GrobnerShirshov

variable {G : Type*} [DecidableEq G] {k : Type*} [CommRing k]

/-- The length-`d` part of a representation. -/
def projAE (d : ℕ) (f : AlgElement G k) : AlgElement G k where
  coeff m := if m.length = d then f.coeff m else 0
  support := f.support
  support_spec m hm := by simp [f.support_spec m hm]

/-- The length-`d` projection of the free algebra. -/
def proj (d : ℕ) : FreeAlg G k →ₗ[k] FreeAlg G k where
  toFun x := Quotient.liftOn x (fun f => FreeAlg.mk (projAE d f))
    (fun f g h => FreeAlg.mk_eq_mk.mpr (fun m => by
      show (if m.length = d then f.coeff m else 0) = (if m.length = d then g.coeff m else 0)
      rw [h m]))
  map_add' x y := by
    refine FreeAlg.ext fun m => ?_
    induction x using Quotient.inductionOn with
    | h f => induction y using Quotient.inductionOn with
      | h g =>
        show (if m.length = d then FreeAlg.coeff (FreeAlg.mk f + FreeAlg.mk g) m else 0) =
          FreeAlg.coeff (FreeAlg.mk (projAE d f) + FreeAlg.mk (projAE d g)) m
        simp only [FreeAlg.coeff_add, FreeAlg.coeff_mk, projAE]
        split_ifs <;> simp
  map_smul' c x := by
    refine FreeAlg.ext fun m => ?_
    induction x using Quotient.inductionOn with
    | h f =>
        show (if m.length = d then FreeAlg.coeff (c • FreeAlg.mk f) m else 0) =
          FreeAlg.coeff (c • FreeAlg.mk (projAE d f)) m
        simp only [FreeAlg.coeff_smul, FreeAlg.coeff_mk, projAE]
        split_ifs <;> simp

theorem coeff_proj (d : ℕ) (x : FreeAlg G k) (m : Monomial G) :
    FreeAlg.coeff (proj d x) m = if m.length = d then FreeAlg.coeff x m else 0 := by
  induction x using Quotient.inductionOn with
  | h f => rfl

/-- A relation homogeneous of degree `e`. -/
def IsHomogeneous (f : AlgElement G k) (e : ℕ) : Prop :=
  ∀ m, f.coeff m ≠ 0 → m.length = e

/-- Every relation of the system is homogeneous. -/
def Homogeneous (sys : RewritingSystem G k) : Prop :=
  ∀ r ∈ sys.rules, ∃ e, IsHomogeneous r.relation e

theorem contextMul_coeff_ne_zero {a b m : Monomial G} {f : AlgElement G k}
    (h : (AlgElement.contextMul a f b).coeff m ≠ 0) :
    ∃ w, m = a ++ w ++ b ∧ f.coeff w ≠ 0 := by
  by_contra hc
  push_neg at hc
  by_cases hs : ∃ w, m = a ++ w ++ b
  · obtain ⟨w, rfl⟩ := hs
    rw [AlgElement.contextMul_coeff_middle] at h
    exact h (hc w rfl)
  · push_neg at hs
    exact h (AlgElement.contextMul_coeff_of_not_shape f hs)

/-- The projection of a homogeneous relation in a context is the relation itself or zero. -/
theorem proj_contextMul {f : AlgElement G k} {e : ℕ} (hf : IsHomogeneous f e)
    (a b : Monomial G) (d : ℕ) :
    proj d (FreeAlg.mk (AlgElement.contextMul a f b)) =
      if a.length + e + b.length = d then FreeAlg.mk (AlgElement.contextMul a f b) else 0 := by
  refine FreeAlg.ext fun m => ?_
  rw [coeff_proj]
  by_cases h0 : (AlgElement.contextMul a f b).coeff m = 0
  · split_ifs <;> simp [h0]
  · obtain ⟨w, rfl, hw⟩ := contextMul_coeff_ne_zero h0
    have hl := hf w hw
    simp only [List.length_append, hl]
    split_ifs <;> rfl

theorem systemIdeal_le_comap {sys : RewritingSystem G k} (hs : Homogeneous sys) (d : ℕ) :
    systemIdeal sys ≤ (systemIdeal sys).comap (proj d) := by
  refine Submodule.span_le.mpr ?_
  rintro _ ⟨r, hr, a, b, rfl⟩
  obtain ⟨e, he⟩ := hs r hr
  show proj d _ ∈ systemIdeal sys
  rw [proj_contextMul he]
  split_ifs
  · exact mem_systemIdeal_of_context hr a b
  · exact zero_mem _

/-- The length-`d` projection on the quotient. -/
def projQ {sys : RewritingSystem G k} (hs : Homogeneous sys) (d : ℕ) :
    QuotAlg sys →ₗ[k] QuotAlg sys :=
  (systemIdeal sys).mapQ (systemIdeal sys) (proj d) (systemIdeal_le_comap hs d)

theorem projQ_toQuot {sys : RewritingSystem G k} (hs : Homogeneous sys) (d : ℕ)
    (x : FreeAlg G k) : projQ hs d (toQuot sys x) = toQuot sys (proj d x) := rfl

variable [DecidableEq k]

/-- The word `w` in the free algebra. -/
def word (w : Monomial G) : FreeAlg G k := FreeAlg.mk (AlgElement.single w 1)

theorem proj_word (d : ℕ) (w : Monomial G) :
    proj d (word w : FreeAlg G k) = if w.length = d then word w else 0 := by
  refine FreeAlg.ext fun m => ?_
  rw [coeff_proj]
  by_cases hm : m = w
  · subst hm; split_ifs <;> rfl
  · simp only [word, FreeAlg.coeff_mk, AlgElement.single_coeff_of_ne _ hm]
    split_ifs <;> simp [AlgElement.single_coeff_of_ne _ hm]

/-- **The degree-`d` piece** of the quotient: the span of the classes of the words of length
`d`. -/
def degPart (sys : RewritingSystem G k) (d : ℕ) : Submodule k (QuotAlg sys) :=
  Submodule.span k (Set.range fun w : {w : Monomial G // w.length = d} =>
    toQuot sys (word w.val))

/-- **Normal words of length `d` are a basis of the degree-`d` piece.** -/
theorem exists_degPart_basis {ord : AdmissibleOrder G} {sys : RewritingSystem G k}
    (hs : Homogeneous sys) (hB : NormalFormBasis ord sys) (d : ℕ) :
    Nonempty (Module.Basis {m : {m : Monomial G // NormalFormMonomial ord sys m} //
      m.val.length = d} k (degPart sys d)) := by
  obtain ⟨B, hBm⟩ := hB
  let v : {m : {m : Monomial G // NormalFormMonomial ord sys m} // m.val.length = d} →
      QuotAlg sys := fun m => B m.val
  have hli : LinearIndependent k v := B.linearIndependent.comp _ Subtype.val_injective
  have hspan : Submodule.span k (Set.range v) = degPart sys d := by
    apply le_antisymm
    · refine Submodule.span_le.mpr ?_
      rintro _ ⟨m, rfl⟩
      refine Submodule.subset_span ⟨⟨m.val.val, m.prop⟩, ?_⟩
      show toQuot sys (word m.val.val) = B m.val
      rw [hBm]; rfl
    · refine Submodule.span_le.mpr ?_
      rintro _ ⟨w, rfl⟩
      set x := toQuot sys (word w.val : FreeAlg G k)
      have hx : projQ hs d x = x := by
        rw [projQ_toQuot, proj_word, if_pos w.prop]
      show x ∈ _
      have hrep := B.linearCombination_repr x
      rw [← hx, ← hrep, Finsupp.apply_linearCombination, Finsupp.linearCombination_apply]
      refine Submodule.finsuppSum_mem _ _ _ _ fun m _ => Submodule.smul_mem _ _ ?_
      show projQ hs d (B m) ∈ _
      rw [hBm, projQ_toQuot]
      have := proj_word (k := k) d m.val
      rw [word] at this
      rw [this]
      split_ifs with hm
      · exact Submodule.subset_span ⟨⟨m, hm⟩, by simp [v, hBm]⟩
      · simp
  exact ⟨(Module.Basis.span hli).map (LinearEquiv.ofEq _ _ hspan)⟩

/-- **The rank of the degree-`d` piece.** -/
noncomputable def degRank (sys : RewritingSystem G k) (d : ℕ) : ℕ := Module.finrank k (degPart sys d)

/-- **The rank of the degree-`d` piece is the number of normal words of length `d`.** -/
theorem degRank_eq_card [Nontrivial k] {ord : AdmissibleOrder G} {sys : RewritingSystem G k}
    (hs : Homogeneous sys) (hB : NormalFormBasis ord sys) (d : ℕ) :
    degRank sys d = Nat.card {m : {m : Monomial G // NormalFormMonomial ord sys m} //
      m.val.length = d} := by
  obtain ⟨B⟩ := exists_degPart_basis hs hB d
  exact Module.finrank_eq_nat_card_basis B

end MathlibExt.GrobnerShirshov.HomogeneousGrading
