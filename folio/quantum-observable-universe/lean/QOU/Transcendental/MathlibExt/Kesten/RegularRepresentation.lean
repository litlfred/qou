import QOU.Transcendental.MathlibExt.Kesten.Banica
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.Normed.Operator.Completeness
import Mathlib.Topology.Algebra.StarSubalgebra

/-!
# The regular representation of a compact quantum group on `L²` of the Haar state

* `CompactQuantumGroup.GNS`: a Hilbert space with a dense image of the algebra `A` of coefficients, on
  which the inner product is `⟨x, y⟩ = h(x* y)`, and the *-representation of `A` on it by left
  multiplication;
* `CompactQuantumGroup.gns`: it exists. The space is the completion of `A`, and left multiplication is
  bounded because the coefficients of a unitary corepresentation have norm at most `1`;
* `GNS.Red`: the reduced C*-algebra `A_red`, the closure of `A` in the bounded operators;
* `GNS.Amenable`: Banica's Definition 6.1. The norm of `A_red` is the norm of the full C*-algebra `A_p`,
  that is, every *-representation of `A` on a Hilbert space is bounded by the norm of `A_red`.

This module has definitions only.

-- Ref: [banica1998-quantum-subfactors] Section 6, Definition 6.1.
-/

set_option autoImplicit false

open Finset TensorProduct Coalgebra UniformSpace

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable (G : CompactQuantumGroup.{u, v, w} A)

/-- `L²` of the Haar state with the regular representation of `A`. -/
structure GNS where
  /-- the Hilbert space -/
  H : Type u
  [normed : NormedAddCommGroup H]
  [ips : InnerProductSpace ℂ H]
  [complete : CompleteSpace H]
  /-- the class of a coefficient -/
  vec : A →ₗ[ℂ] H
  inner_vec : ∀ x y, inner ℂ (vec x) (vec y) = G.haar (star x * y)
  dense : DenseRange vec
  /-- left multiplication -/
  lam : A →⋆ₐ[ℂ] (H →L[ℂ] H)
  lam_vec : ∀ a x, lam a (vec x) = vec (a * x)

attribute [instance] GNS.normed GNS.ips GNS.complete

/-- The algebra of coefficients, to be normed by the Haar state. -/
def Pre (_ : CompactQuantumGroup.{u, v, w} A) : Type u := A

/-- An element of `G.Pre` as a coefficient. -/
def un (x : G.Pre) : A := x

/-- A coefficient as an element of `G.Pre`. -/
def toPre (x : A) : G.Pre := x

instance : AddCommGroup G.Pre := inferInstanceAs (AddCommGroup A)
instance : Module ℂ G.Pre := inferInstanceAs (Module ℂ A)

/-- `⟨x, y⟩ = h(x* y)`. -/
noncomputable def core : InnerProductSpace.Core ℂ G.Pre where
  inner x y := G.haar (star (G.un x) * (G.un y))
  conj_inner_symm x y := by
    show star (G.haar (star (G.un y) * (G.un x))) = _
    rw [← G.haar_star, star_mul, star_star]
  re_inner_nonneg x := G.nsq_nonneg x
  add_left x y z := by
    show G.haar (star ((G.un x) + (G.un y)) * (G.un z)) = _
    rw [star_add, add_mul, map_add]
  smul_left x y r := by
    show G.haar (star (r • (G.un x)) * (G.un y)) = _
    rw [star_smul, smul_mul_assoc, map_smul]; rfl
  definite x h := by
    by_contra hx
    have := G.haar_pos (G.un x) hx
    rw [show G.haar (star (G.un x) * (G.un x)) = 0 from h] at this
    exact lt_irrefl _ this

noncomputable instance : NormedAddCommGroup G.Pre := G.core.toNormedAddCommGroup
noncomputable instance : InnerProductSpace ℂ G.Pre := InnerProductSpace.ofCore G.core.toCore

/-- `L²` of the Haar state exists: complete `A`, and extend the left multiplications. -/
noncomputable def gns : G.GNS := by
  -- every left multiplication is bounded
  have bound : ∀ a : A, ∃ C, 0 ≤ C ∧ ∀ x, G.nsq (a * x) ≤ C * G.nsq x := by
    intro a
    induction G.basis.mem_span a using Submodule.span_induction with
    | mem _ h =>
      obtain ⟨⟨c, i, j⟩, rfl⟩ := h
      exact G.basis_apply c i j ▸ (Tame.mat G (G.irr c) i j).1
    | zero => exact ⟨0, le_rfl, fun x => by simp [nsq, re]⟩
    | add a b _ _ ha hb =>
      obtain ⟨C, h0, hC⟩ := ha
      obtain ⟨C', h0', hC'⟩ := hb
      refine ⟨2 * C + 2 * C', by positivity, fun x => ?_⟩
      rw [add_mul]
      refine (G.nsq_add_le _ _).trans ?_
      linarith [hC x, hC' x]
    | smul c a _ ha =>
      obtain ⟨C, h0, hC⟩ := ha
      refine ⟨‖c‖ ^ 2 * C, by positivity, fun x => ?_⟩
      rw [smul_mul_assoc, nsq_smul, normSq_eq, mul_assoc]
      exact mul_le_mul_of_nonneg_left (hC x) (sq_nonneg _)
  let v : A →ₗ[ℂ] Completion G.Pre :=
    { toFun := fun x => (G.toPre x : Completion G.Pre)
      map_add' := fun x y => Completion.coe_add (α := G.Pre) _ _
      map_smul' := fun c x => Completion.coe_smul (M := ℂ) (X := G.Pre) c (G.toPre x) }
  have hin : ∀ x y, inner ℂ (v x) (v y) = G.haar (star x * y) := fun x y => Completion.inner_coe _ _
  have hv : ∀ x, ‖v x‖ ^ 2 = G.nsq x := fun x => by
    rw [← inner_self_eq_norm_sq (𝕜 := ℂ), hin]; rfl
  have hd : DenseRange v := Completion.denseRange_coe (α := G.Pre)
  let l0 : A → G.Pre →L[ℂ] Completion G.Pre := fun a =>
    LinearMap.mkContinuousOfExistsBound (v ∘ₗ LinearMap.mulLeft ℂ a : A →ₗ[ℂ] Completion G.Pre) <| by
      obtain ⟨C, h0, hC⟩ := bound a
      refine ⟨Real.sqrt C, fun x => ?_⟩
      refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
      rw [mul_pow, Real.sq_sqrt h0]
      have h1 := hv (G.un x)
      rw [show ‖v (G.un x)‖ = ‖x‖ from Completion.norm_coe _] at h1
      rw [h1]
      exact (hv _).trans_le (hC x)
  let l : A → Completion G.Pre →L[ℂ] Completion G.Pre := fun a =>
    (l0 a).extend (Completion.toComplL (S := ℂ) (α := G.Pre))
  have hl : ∀ a x, l a (v x) = v (a * x) := fun a x => (l0 a).extend_eq (e := Completion.toComplL (S := ℂ) (α := G.Pre))
    Completion.denseRange_coe (Completion.isUniformInducing_coe _) (G.toPre x)
  have ext : ∀ {S T : Completion G.Pre →L[ℂ] Completion G.Pre}, (∀ x, S (v x) = T (v x)) → S = T :=
    fun {S T} h => ContinuousLinearMap.coeFn_injective
      (hd.equalizer S.continuous T.continuous (funext h))
  exact
    { H := Completion G.Pre
      vec := v
      inner_vec := hin
      dense := hd
      lam :=
        { toFun := l
          map_one' := ext fun x => by rw [hl, one_mul]; rfl
          map_mul' := fun a b => ext fun x => by
            rw [hl, mul_assoc]; exact ((congrArg (l a) (hl b x)).trans (hl a _)).symm
          map_zero' := ext fun x => by rw [hl, zero_mul, map_zero]; rfl
          map_add' := fun a b => ext fun x => by
            rw [hl, add_mul, map_add]; exact (congrArg₂ (· + ·) (hl a x) (hl b x)).symm
          commutes' := fun c => ext fun x => by rw [hl, ← Algebra.smul_def, map_smul]; rfl
          map_star' := fun a => by
            refine (ContinuousLinearMap.eq_adjoint_iff _ _).2 fun x y => ?_
            refine hd.induction_on₂ (p := fun x y =>
              inner ℂ (l (star a) x) y = inner ℂ x (l a y)) ?_ (fun x y => ?_) x y
            · exact isClosed_eq (((l (star a)).continuous.comp continuous_fst).inner continuous_snd)
                (continuous_fst.inner ((l a).continuous.comp continuous_snd))
            · beta_reduce
              rw [hl, hl, hin, hin, star_mul, star_star, mul_assoc] }
      lam_vec := hl }

variable {G} (V : G.GNS)

/-- The reduced C*-algebra: the closure of `A` in the bounded operators on `L²`. -/
noncomputable def GNS.Red : StarSubalgebra ℂ (V.H →L[ℂ] V.H) := V.lam.range.topologicalClosure

/-- `a` as an element of the reduced C*-algebra. -/
noncomputable def GNS.toRed (a : A) : V.Red :=
  ⟨V.lam a, StarSubalgebra.le_topologicalClosure _ ⟨a, rfl⟩⟩

/-- The quantum group is amenable: the reduced norm is the full norm, so every *-representation of
`A` on a Hilbert space is bounded by the reduced norm. -/
def GNS.Amenable : Prop :=
  ∀ (H : Type u) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (π : A →⋆ₐ[ℂ] (H →L[ℂ] H)) (a : A), ‖π a‖ ≤ ‖V.lam a‖

/-- `Re χ(u) = (χ(u) + χ(u)*) / 2`. -/
noncomputable def reChar {ι : Type w} [Fintype ι] (u : Corep ℂ A ι) : A :=
  (2⁻¹ : ℂ) • (u.character + star u.character)

end MathlibExt.CompactQuantumGroup
