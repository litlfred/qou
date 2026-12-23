import QOU.Transcendental.MathlibExt.EquivariantDecomposition.SmoothFormApply

/-!
# The decomposition of forms with values in an orthogonal representation

Let `A` be a real Banach algebra of finite dimension, `π` a strongly continuous orthogonal
representation of `Aˣ` in a real Hilbert space `H`, and `U` a subgroup of `Aˣ` that acts on a
finite-dimensional space `E`.  In the Hilbert space of the `U`-equivariant alternating forms on `E`
with values in `H` let a space of exact and a space of coexact forms be given, orthogonal to each
other, such that a symmetric invariant tensor `t`, the Casimir tensor, maps smooth forms to sums of
an exact and a coexact form.  Suppose that a smooth form that is annihilated by `t` has values that
are annihilated by the Lie algebra.  Then each form that is orthogonal to the coexact forms is the
sum of a limit of exact forms and a form whose values are fixed by the connected component of `Aˣ`.

* `EquivariantDecomposition.casimirForm`: the action of the tensor on smooth forms.
* `EquivariantDecomposition.smoothForm`: the smoothing of a form.
* `EquivariantDecomposition.exists_add_eq`: the decomposition.

Archimedean step: T3 `EquivariantDecomposition.exists_add_eq`
-/

namespace MathlibExt.EquivariantDecomposition

open Set Function MeasureTheory Filter UnitsMeasurable RingInverseSupport SmoothVectors EquivariantForms
open scoped ContDiff Topology InnerProductSpace TensorProduct

variable {A H E β : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [AddCommGroup E]
  [Module ℝ E] [Fintype β] {b : Module.Basis β ℝ E} {n : ℕ} {U : Subgroup Aˣ}
  {a : U → E →ₗ[ℝ] E}

variable [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}

variable [FiniteDimensional ℝ A] [CompleteSpace H] [IsFiniteMeasureOnCompacts l]
  [l.IsMulLeftInvariant]

/-- **The decomposition of forms with values in an orthogonal representation.** -/
theorem exists_add_eq [l.IsMulRightInvariant] [l.IsInvInvariant]
    (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ) (hπc : ∀ v, Continuous fun g => π g v)
    {t : A ⊗[ℝ] A} (ht : ∀ g : Aˣ, TensorProduct.map (conj g) (conj g) t = t)
    (hts : TensorProduct.comm ℝ A A t = t) {ι : Type*} {r : Filter ι} [r.NeBot] (w : ι → Weight U)
    (hw : ∀ v, Tendsto (fun i => smoothing π l (w i).f v) r (𝓝 v))
    {X X' : Submodule ℝ (Forms π b n a)}
    (hX : ∀ F : smooth π b n a, (casimirForm t ht F : Forms π b n a) ∈ X ⊔ X')
    (hXX' : ∀ F ∈ X, ∀ G ∈ X', ⟪F, G⟫_ℝ = 0)
    (hv : ∀ F : smooth π b n a, casimirForm t ht F = 0 →
      ∀ x z, lieHom π z ⟨F.1.1 x, F.2 x⟩ = 0)
    {α : Forms π b n a} (hα : ∀ F ∈ X', ⟪α, F⟫_ℝ = 0) :
    ∃ F ∈ X.topologicalClosure, ∃ θ : Forms π b n a,
      (∀ g ∈ connectedComponent (1 : Aˣ), ∀ x, π g (θ.1 x) = θ.1 x) ∧ F + θ = α := by
  have : CompleteSpace (Forms π b n a) := isClosed_forms.completeSpace_coe
  let I : Submodule ℝ (Forms π b n a) :=
    { carrier := {θ | ∀ g ∈ connectedComponent (1 : Aˣ), ∀ x, π g (θ.1 x) = θ.1 x}
      zero_mem' := fun g _ x => map_zero (π g)
      add_mem' := fun hF hG g hg x => (map_add (π g) _ _).trans
        (congrArg₂ (· + ·) (hF g hg x) (hG g hg x))
      smul_mem' := fun c F hF g hg x => (map_smul (π g) c _).trans
        (congrArg (c • ·) (hF g hg x)) }
  have hc (x : Fin n → β) : Continuous fun F : Forms π b n a => F.1 x :=
    (continuous_apply x).comp ((PiLp.continuous_ofLp 2 _).comp continuous_subtype_val)
  have hI : IsClosed (I : Set (Forms π b n a)) := by
    have h : IsClosed {θ : Forms π b n a |
        ∀ g ∈ connectedComponent (1 : Aˣ), ∀ x, π g (θ.1 x) = θ.1 x} := by
      simp only [setOf_forall]
      exact isClosed_iInter fun g => isClosed_iInter fun _ => isClosed_iInter fun x =>
        isClosed_eq ((π g).continuous.comp (hc x)) (hc x)
    exact h
  have hin (F G : Forms π b n a) : ⟪F, G⟫_ℝ = ∑ x, ⟪F.1 x, G.1 x⟫_ℝ := PiLp.inner_apply _ _
  obtain ⟨F, hF, θ, hθ, h⟩ := WeakDecomposition.exists_add_eq (S := smooth π b n a)
    (C := casimirForm t ht) (E := X) (E' := X') (I := I) (l := r)
    (P := fun i => smoothForm (l := l) hπc (w i)) (P' := fun i => smoothForm (l := l) hπc (w i).adj)
    (fun F G => by
      rw [hin, hin]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [casimirForm_apply, casimirForm_apply]
      refine (inner_quad_left hπ t ⟨F.1.1 x, F.2 x⟩ ⟨G.1.1 x, G.2 x⟩).trans ?_
      rw [hts])
    hX
    (fun i F G => by
      rw [hin, hin]
      exact Finset.sum_congr rfl fun x _ => inner_smoothing_left hπ hπc (w i).contDiff
        (w i).isCompact (w i).subset (w i).eq_zero _ _)
    (fun i F => Subtype.ext (Subtype.ext (PiLp.ext fun x =>
      (quad_smoothing_comm hπ hπc (w i).adj.contDiff.continuous (w i).adj.isCompact
        (w i).adj.subset (w i).adj.eq_zero ht ⟨F.1.1 x, F.2 x⟩
          (smoothing_mem hπc _ (w i).adj.contDiff (w i).adj.isCompact (w i).adj.subset
            (w i).adj.eq_zero)).symm)))
    (fun F => tendsto_subtype_rng.2 ((PiLp.continuous_toLp 2 _).continuousAt.tendsto.comp
      (tendsto_pi_nhds.2 fun x => hw (F.1 x))))
    hI
    (fun F hF g hg x => apply_eq_of_lieHom_eq_zero (v := ⟨F.1.1 x, F.2 x⟩) (hv F hF x) hg)
    hXX' hα
  exact ⟨F, hF, θ, hθ, h⟩

end MathlibExt.EquivariantDecomposition
