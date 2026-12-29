import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.Algebra.Module.Projective
import Mathlib.LinearAlgebra.Basis.VectorSpace


/-!
# Trace is additive over an invariant submodule and its quotient

Over a commutative ring `K`, let `f` be an endomorphism of a finite free module `V` preserving a
submodule `W`, with `W` and `V ⧸ W` finite free. Then
`tr f = tr (f|_W) + tr (f on V/W)` (`trace_eq_restrict_add_mapQ`).

Proof: `V ⧸ W` is free, hence projective, so the quotient map `π : V → V/W` has a linear section
`s`; the retraction `r = id − s ∘ π` lands in `W`, and `ι ∘ r + s ∘ π = id`. Then
`tr f = tr (ι ∘ (r ∘ f)) + tr (s ∘ (π ∘ f))`, and cyclicity turns the two terms into
`tr (r ∘ f ∘ ι) = tr (f|_W)` and `tr (π ∘ f ∘ s) = tr (f on V/W)`.

Over a field every hypothesis holds automatically, so the field statement is the special case.

Bean `qou-h0zz` (step 3, the Hopf trace formula); ring-first restatement for bean `qou-w8es`
(owner 2026-12-14, "Then restate. Not an exception."). Linear algebra; no analysis.
-/

namespace QOU.Core.TraceQuotient

open LinearMap Submodule

variable {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V] [Module.Free K V] [Module.Finite K V]

/-- **Trace adds over an invariant subspace and its quotient.** -/
theorem trace_eq_restrict_add_mapQ (W : Submodule K V) [Module.Free K W] [Module.Finite K W]
    [Module.Free K (V ⧸ W)] [Module.Finite K (V ⧸ W)] (f : V →ₗ[K] V)
    (hf : W ≤ W.comap f) :
    trace K V f =
      trace K W (f.restrict (p := W) (q := W) (fun x hx => Submodule.mem_comap.mp (hf hx))) + trace K (V ⧸ W) (W.mapQ W f hf) := by
  obtain ⟨s, hs⟩ := Module.projective_lifting_property W.mkQ LinearMap.id W.mkQ_surjective
  have hsx : ∀ y, W.mkQ (s y) = y := fun y => by
    simpa using congrArg (fun g => g y) hs
  have hmem : ∀ x : V, x - s (W.mkQ x) ∈ W := fun x => by
    rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_sub]
    have := hsx (W.mkQ x); simp only [mkQ_apply] at this ⊢; rw [this, sub_self]
  let r : V →ₗ[K] W :=
    (LinearMap.id - s ∘ₗ W.mkQ).codRestrict W (fun x => by simpa using hmem x)
  have hsplit : W.subtype ∘ₗ r + s ∘ₗ W.mkQ = LinearMap.id := by
    ext x; simp [r]
  have h1 : r ∘ₗ f ∘ₗ W.subtype = f.restrict (p := W) (q := W) (fun x hx => Submodule.mem_comap.mp (hf hx)) := by
    ext ⟨w, hw⟩
    have hfw : W.mkQ (f w) = 0 := by
      simpa [Submodule.Quotient.mk_eq_zero] using hf hw
    simp [r, hfw]
  have h2 : W.mkQ ∘ₗ f ∘ₗ s = W.mapQ W f hf := by
    refine LinearMap.ext fun y => ?_
    conv_rhs => rw [← hsx y]
    simp
  calc trace K V f = trace K V ((W.subtype ∘ₗ r + s ∘ₗ W.mkQ) ∘ₗ f) := by rw [hsplit]; rfl
    _ = trace K V (W.subtype ∘ₗ (r ∘ₗ f)) + trace K V (s ∘ₗ (W.mkQ ∘ₗ f)) := by
        rw [add_comp, map_add, comp_assoc, comp_assoc]
    _ = trace K W ((r ∘ₗ f) ∘ₗ W.subtype) + trace K (V ⧸ W) ((W.mkQ ∘ₗ f) ∘ₗ s) := by
        rw [trace_comp_comm' W.subtype, trace_comp_comm' s]
    _ = _ := by rw [comp_assoc, comp_assoc, h1, h2]

/-- Intertwined endomorphisms have the same trace (no freeness needed). -/
theorem trace_eq_of_intertwine {M N : Type*} [AddCommGroup M] [Module K M]
    [AddCommGroup N] [Module K N] (e : M ≃ₗ[K] N)
    (g : M →ₗ[K] M) (h : N →ₗ[K] N) (he : ∀ x, h (e x) = e (g x)) :
    trace K M g = trace K N h := by
  rw [← trace_conj' g e]
  congr 1
  refine LinearMap.ext fun y => ?_
  rw [LinearEquiv.conj_apply_apply, ← he, LinearEquiv.apply_symm_apply]

/-- **Pulling back along a permutation has trace the number of fixed points.** For a finite set
`X` and `e : Perm X`, the map `y ↦ y ∘ e` on `X → K` is the sum of the rank-one maps
`y ↦ y (e x) • δ_x`, and the trace of `y ↦ y (e x) • δ_x` is `δ_x (e x)`, which is `1` exactly
when `e x = x`. No basis or matrix is used. -/
theorem trace_funLeft {X : Type*} [Fintype X] [DecidableEq X] (e : Equiv.Perm X) :
    trace K (X → K) (LinearMap.funLeft K K e) =
      ((Finset.univ.filter (fun x => e x = x)).card : K) := by
  have hsum : LinearMap.funLeft K K e =
      ∑ x, (LinearMap.proj (R := K) (φ := fun _ : X => K) (e x)).smulRight
        (Pi.single x (1 : K)) := by
    apply LinearMap.ext; intro y; funext z
    simp only [LinearMap.funLeft_apply, Function.comp_apply, LinearMap.sum_apply,
      Finset.sum_apply, LinearMap.smulRight_apply, LinearMap.coe_proj, Function.eval,
      Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [hsum, map_sum]
  simp only [LinearMap.trace_smulRight, LinearMap.coe_proj, Function.eval, Pi.single_apply]
  rw [Finset.sum_boole]

/-- **A permutation of cells has trace the number of fixed cells.** For a finite set `X` of
cells and `σ : Perm X`, the map `y ↦ y ∘ σ⁻¹` on `X → K` has trace `#{x | σ x = x}`. This is
why the chain-level characters `χ_{C_k}(g)` are fixed-cell counts. -/
theorem trace_funLeft_perm {X : Type*} [Fintype X] [DecidableEq X] (σ : Equiv.Perm X) :
    trace K (X → K) (LinearMap.funLeft K K σ.symm) =
      ((Finset.univ.filter (fun x => σ x = x)).card : K) := by
  rw [trace_funLeft]
  congr 2
  ext x
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Equiv.symm_apply_eq]
  exact eq_comm

end QOU.Core.TraceQuotient

/-!
# The Hopf trace formula for a two-step chain complex

`C₂ --d₂--> C₁ --d₁--> C₀` with `d₁ ∘ d₂ = 0`, and a chain map `(f₀, f₁, f₂)`. The homology is
`H₀ = C₀ / im d₁`, `H₁ = ker d₁ / im d₂`, `H₂ = ker d₂`. Then
`tr f₀ − tr f₁ + tr f₂ = tr (f on H₀) − tr (f on H₁) + tr (f on H₂)` (`hopf_trace`).

This is the algebraic content of the Hopf trace formula for a finite 2-dimensional cell complex,
such as the cell structure of Bring's surface used in `BringHarmonicTypes.lean`.
-/

namespace QOU.Core.HopfTrace

open LinearMap Submodule QOU.Core.TraceQuotient

variable {K C₀ C₁ C₂ : Type*} [CommRing K]
  [AddCommGroup C₀] [Module K C₀] [AddCommGroup C₁] [Module K C₁]
  [AddCommGroup C₂] [Module K C₂]

/-- A two-step chain complex with a chain endomorphism. -/
structure ChainEnd (K C₀ C₁ C₂ : Type*) [CommRing K]
    [AddCommGroup C₀] [Module K C₀] [AddCommGroup C₁] [Module K C₁]
    [AddCommGroup C₂] [Module K C₂] where
  d₁ : C₁ →ₗ[K] C₀
  d₂ : C₂ →ₗ[K] C₁
  dd : ∀ x, d₁ (d₂ x) = 0
  f₀ : C₀ →ₗ[K] C₀
  f₁ : C₁ →ₗ[K] C₁
  f₂ : C₂ →ₗ[K] C₂
  comm₁ : ∀ x, d₁ (f₁ x) = f₀ (d₁ x)
  comm₂ : ∀ x, d₂ (f₂ x) = f₁ (d₂ x)

namespace ChainEnd

variable (c : ChainEnd K C₀ C₁ C₂)

theorem range_d₁_inv : range c.d₁ ≤ (range c.d₁).comap c.f₀ := by
  rintro _ ⟨x, rfl⟩; exact ⟨c.f₁ x, c.comm₁ x⟩

theorem ker_d₁_inv : ker c.d₁ ≤ (ker c.d₁).comap c.f₁ := by
  intro x hx; simp only [mem_comap, mem_ker] at hx ⊢; rw [c.comm₁, hx, map_zero]

theorem range_d₂_inv : range c.d₂ ≤ (range c.d₂).comap c.f₁ := by
  rintro _ ⟨x, rfl⟩; exact ⟨c.f₂ x, c.comm₂ x⟩

theorem ker_d₂_inv : ker c.d₂ ≤ (ker c.d₂).comap c.f₂ := by
  intro x hx; simp only [mem_comap, mem_ker] at hx ⊢; rw [c.comm₂, hx, map_zero]

theorem range_d₂_le : range c.d₂ ≤ ker c.d₁ := by
  rintro _ ⟨x, rfl⟩; exact c.dd x

/-- Cycles in degree one. -/
abbrev Z₁ := ker c.d₁
/-- Boundaries in degree one, inside the cycles. -/
abbrev B₁ : Submodule K c.Z₁ := (range c.d₂).comap c.Z₁.subtype

/-- `f₁` on the cycles. -/
def fZ : c.Z₁ →ₗ[K] c.Z₁ :=
  c.f₁.restrict (p := c.Z₁) (q := c.Z₁) (fun x hx => mem_comap.mp (c.ker_d₁_inv hx))

theorem B₁_inv : c.B₁ ≤ c.B₁.comap c.fZ := by
  intro z hz
  simp only [mem_comap, Submodule.coe_subtype] at hz ⊢
  exact c.range_d₂_inv hz

/-- `f` on `H₀ = C₀ / im d₁`. -/
def h₀ : (C₀ ⧸ range c.d₁) →ₗ[K] (C₀ ⧸ range c.d₁) := (range c.d₁).mapQ _ c.f₀ c.range_d₁_inv
/-- `f` on `H₁ = ker d₁ / im d₂`. -/
def h₁ : (c.Z₁ ⧸ c.B₁) →ₗ[K] (c.Z₁ ⧸ c.B₁) := c.B₁.mapQ _ c.fZ c.B₁_inv
/-- `f` on `H₂ = ker d₂`. -/
def h₂ : ker c.d₂ →ₗ[K] ker c.d₂ :=
  c.f₂.restrict (p := ker c.d₂) (q := ker c.d₂) (fun x hx => mem_comap.mp (c.ker_d₂_inv hx))

/-- **Hopf trace formula** for a two-step complex over a commutative ring, when the boundaries
`im d₁`, the cycles `ker d₁`, `ker d₂`, the boundaries `B₁` and the homology `H₀`, `H₁` are finite
free (automatic over a field), with finite free chain groups. -/
theorem hopf_trace
    [Module.Free K C₀] [Module.Finite K C₀] [Module.Free K C₁] [Module.Finite K C₁]
    [Module.Free K C₂] [Module.Finite K C₂]
    [Module.Free K (range c.d₁)] [Module.Finite K (range c.d₁)]
    [Module.Free K (C₀ ⧸ range c.d₁)] [Module.Finite K (C₀ ⧸ range c.d₁)]
    [Module.Free K (ker c.d₁)] [Module.Finite K (ker c.d₁)]
    [Module.Free K (ker c.d₂)] [Module.Finite K (ker c.d₂)]
    [Module.Free K c.B₁] [Module.Finite K c.B₁]
    [Module.Free K (c.Z₁ ⧸ c.B₁)] [Module.Finite K (c.Z₁ ⧸ c.B₁)] :
    trace K C₀ c.f₀ - trace K C₁ c.f₁ + trace K C₂ c.f₂ =
      trace K _ c.h₀ - trace K _ c.h₁ + trace K _ c.h₂ := by
  -- the two remaining quotients are free through `C / ker d ≅ im d`
  haveI : Module.Free K (C₁ ⧸ ker c.d₁) := Module.Free.of_equiv c.d₁.quotKerEquivRange.symm
  haveI : Module.Finite K (C₁ ⧸ ker c.d₁) := Module.Finite.equiv c.d₁.quotKerEquivRange.symm
  have eB : (C₂ ⧸ ker c.d₂) ≃ₗ[K] c.B₁ :=
    c.d₂.quotKerEquivRange.trans (Submodule.comapSubtypeEquivOfLe c.range_d₂_le).symm
  haveI : Module.Free K (C₂ ⧸ ker c.d₂) := Module.Free.of_equiv eB.symm
  haveI : Module.Finite K (C₂ ⧸ ker c.d₂) := Module.Finite.equiv eB.symm
  -- split each chain group
  have e0 := trace_eq_restrict_add_mapQ (range c.d₁) c.f₀ c.range_d₁_inv
  have e1 := trace_eq_restrict_add_mapQ (ker c.d₁) c.f₁ c.ker_d₁_inv
  have e2 := trace_eq_restrict_add_mapQ (ker c.d₂) c.f₂ c.ker_d₂_inv
  have eZ := trace_eq_restrict_add_mapQ c.B₁ c.fZ c.B₁_inv
  -- C₁ / ker d₁ ≅ im d₁
  have i1 : trace K _ ((ker c.d₁).mapQ _ c.f₁ c.ker_d₁_inv) =
      trace K _ (c.f₀.restrict (p := range c.d₁) (q := range c.d₁)
        (fun x hx => mem_comap.mp (c.range_d₁_inv hx))) := by
    refine trace_eq_of_intertwine (c.d₁.quotKerEquivRange) _ _ fun x => ?_
    induction x using Submodule.Quotient.induction_on with
    | H y => apply Subtype.ext; simp [c.comm₁]
  -- C₂ / ker d₂ ≅ im d₂ ≅ B₁
  have i2 : trace K _ ((ker c.d₂).mapQ _ c.f₂ c.ker_d₂_inv) =
      trace K _ (c.fZ.restrict (p := c.B₁) (q := c.B₁)
        (fun x hx => mem_comap.mp (c.B₁_inv hx))) := by
    refine trace_eq_of_intertwine
      (c.d₂.quotKerEquivRange.trans (Submodule.comapSubtypeEquivOfLe c.range_d₂_le).symm)
      _ _ fun x => ?_
    induction x using Submodule.Quotient.induction_on with
    | H y => apply Subtype.ext; apply Subtype.ext; simp [fZ, c.comm₂]
  have hZ : trace K _ (c.f₁.restrict (p := ker c.d₁) (q := ker c.d₁)
      (fun x hx => mem_comap.mp (c.ker_d₁_inv hx))) = trace K _ c.fZ := rfl
  rw [e0, e1, e2, hZ, eZ, i1, i2]
  simp only [h₀, h₁, h₂]
  ring

end ChainEnd

/-- **`lem:hopf-trace-formula`, every item.** Over a field, for finite-dimensional
`C₂ → C₁ → C₀` with `d₁ d₂ = 0` and a chain map `(f₀, f₁, f₂)`, the alternating sum of the traces on
the chain spaces equals the alternating sum of the traces of the induced maps on `H₀`, `H₁`, `H₂`.
For a finite set `X` of cells, the linear map of `K^X` that sends the basis vector of the cell `x` to
the basis vector of the cell `σ x` has trace the number of fixed cells (over any commutative ring). -/
theorem hopf_trace_every_item {K : Type*} [CommRing K] :
    (IsField K → ∀ {C₀ C₁ C₂ : Type*} [AddCommGroup C₀] [Module K C₀] [AddCommGroup C₁]
      [Module K C₁] [AddCommGroup C₂] [Module K C₂] [Module.Finite K C₀] [Module.Finite K C₁]
      [Module.Finite K C₂] (c : ChainEnd K C₀ C₁ C₂),
      trace K C₀ c.f₀ - trace K C₁ c.f₁ + trace K C₂ c.f₂ =
        trace K _ c.h₀ - trace K _ c.h₁ + trace K _ c.h₂) ∧
    ∀ {X : Type*} [Fintype X] [DecidableEq X] (σ : Equiv.Perm X) (f : (X → K) →ₗ[K] (X → K)),
      (∀ x, f (Pi.single x 1) = Pi.single (σ x) 1) →
      trace K (X → K) f = ((Finset.univ.filter (fun x => σ x = x)).card : K) := by
  constructor
  · intro hK C₀ C₁ C₂ _ _ _ _ _ _ _ _ _ c
    letI := hK.toField
    haveI : ∀ (M : Type _) [AddCommGroup M] [Module K M], Module.Free K M := fun M _ _ =>
      Module.Free.of_divisionRing K M
    exact c.hopf_trace
  · intro X _ _ σ f hf
    rw [← trace_funLeft_perm σ]
    congr 1
    refine LinearMap.pi_ext' fun x => LinearMap.ext_ring ?_
    refine (hf x).trans ?_
    funext y
    simp only [LinearMap.comp_apply, LinearMap.single_apply, LinearMap.funLeft_apply,
      Pi.single_apply, Equiv.symm_apply_eq]

end QOU.Core.HopfTrace

/-!
# Rank-one idempotents, the two-block connected expectation, and the Hilbert–Schmidt variance

Basis-free statements over `Module.End R M`, `M` finite free over a commutative ring
(Matrix-to-End strangler, `skills/local/matrix-to-end.md`). A matrix statement on `Fin n → R` is
the instance `Matrix.toLinAlgEquiv'` with `Matrix.trace_toLin'_eq`; the concrete realisation on the
weight space `W_{±1}` of `V^{⊗3}` is `QOU.QBeta.WeakVertexTwoTerm`.

* A rank-one map `p = φ(·) v` with `φ v = 1` is an idempotent of trace `1`, and it compresses every
  endomorphism to a scalar: `p f p = tr(f p) p` (`smulRight_mul_mul_smulRight`).
* **Hilbert–Schmidt variance.** If `p² = p` and `p d p = tr(d p) p`, then
  `-2⁻¹ tr([d, p]²) = tr(d² p) − tr(d p)²` (`neg_inv_two_trace_commutator_sq`): the variance of
  the charge operator `d` in the state `p`. No basis, no entries.
* **Connected expectation onto `span(p, 1 − p)`.** With block weights `m` (for `1 − p`) and
  `r = m + 1` (for `1`), `E(d)^conn = tr(d p) p + tr(d (1 − p)) m⁻¹ (1 − p) − tr(d) r⁻¹ 1` equals
  `κ(d) (r m⁻¹ p − m⁻¹ 1)`, `κ(d) = tr(d p) − tr(d) r⁻¹` (`econn_eq`). It is linear in `d`
  (`econn_smul`), which is the gauge charge-scaling covariance. On a rank-`r` module with `tr p = 1`
  the weights are `m = tr(1 − p)`, `r = tr 1`; the identities need only `m`, `r` units.
* **Absorption.** In any `R`-algebra, `p a = c p` and `p b = c p` give `p (a b)ⁿ = c²ⁿ p`
  (`mul_mul_pow_of_left_eigen`).

Inverses are `Ring.inverse`, nonvanishing is `IsUnit`; no field.
-/

namespace QOU.Core.RankOneTrace

open LinearMap

section Absorb

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Absorption of a word.** If `p a = c p` and `p b = c p`, then `p (a b)ⁿ = c^{2n} p`. -/
theorem mul_mul_pow_of_left_eigen {p a b : A} {c : R} (ha : p * a = c • p) (hb : p * b = c • p)
    (n : ℕ) : p * (a * b) ^ n = (c ^ (2 * n)) • p := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, ← mul_assoc, ha, smul_mul_assoc, hb,
      smul_smul, smul_smul]
    congr 1; ring

end Absorb

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

section RankOne

/-- `f ∘ (φ(·) v) = φ(·) (f v)`. -/
theorem mul_smulRight (φ : Module.Dual R M) (v : M) (f : Module.End R M) :
    f * φ.smulRight v = φ.smulRight (f v) :=
  LinearMap.ext fun x => by simp

/-- A rank-one map `φ(·) v` with `φ v = 1` is idempotent. -/
theorem smulRight_mul_self (φ : Module.Dual R M) (v : M) (h : φ v = 1) :
    φ.smulRight v * φ.smulRight v = φ.smulRight v := by
  rw [mul_smulRight]
  exact LinearMap.ext fun x => by simp [h]

/-- **Hilbert–Schmidt variance, basis-free.** If `p² = p` and `p d p = tr(d p) p`, then
`-2⁻¹ tr([d, p]²) = tr(d² p) − tr(d p)²`, with `2⁻¹ = Ring.inverse 2`. -/
theorem neg_inv_two_trace_commutator_sq {p d : Module.End R M} (hpp : p * p = p)
    (hc : p * d * p = trace R M (d * p) • p) (h2 : IsUnit (2 : R)) :
    -Ring.inverse (2 : R) * trace R M ((d * p - p * d) * (d * p - p * d)) =
      trace R M (d * d * p) - trace R M (d * p) ^ 2 := by
  set c := trace R M (d * p)
  have t1 : trace R M (d * p * (d * p)) = c ^ 2 := by
    rw [show d * p * (d * p) = d * (p * d * p) by simp only [mul_assoc], hc, mul_smul_comm,
      map_smul, smul_eq_mul, sq]
  have t2 : trace R M (d * p * (p * d)) = trace R M (d * d * p) := by
    rw [show d * p * (p * d) = d * (p * p) * d by simp only [mul_assoc], hpp,
      trace_mul_comm, ← mul_assoc]
  have t3 : trace R M (p * d * (d * p)) = trace R M (d * d * p) := by
    rw [show p * d * (d * p) = p * (d * d * p) by simp only [mul_assoc], trace_mul_comm,
      show d * d * p * p = d * d * (p * p) by simp only [mul_assoc], hpp]
  have t4 : trace R M (p * d * (p * d)) = c ^ 2 := by
    rw [show p * d * (p * d) = p * d * p * d by simp only [mul_assoc], hc, smul_mul_assoc,
      map_smul, smul_eq_mul, trace_mul_comm, sq]
  have e2 := Ring.inverse_mul_cancel _ h2
  rw [sub_mul, mul_sub, mul_sub, map_sub, map_sub, map_sub, t1, t2, t3, t4]
  linear_combination (trace R M (d * d * p) - c ^ 2) * e2

variable [Module.Free R M] [Module.Finite R M]

/-- A rank-one map `φ(·) v` with `φ v = 1` has trace `1`. -/
theorem trace_smulRight_eq_one (φ : Module.Dual R M) (v : M) (h : φ v = 1) :
    trace R M (φ.smulRight v) = 1 := by
  rw [trace_smulRight, h]

/-- **A rank-one map compresses every endomorphism to a scalar:**
`(φ(·) v) f (φ(·) v) = tr(f ∘ φ(·) v) • φ(·) v`. -/
theorem smulRight_mul_mul_smulRight (φ : Module.Dual R M) (v : M) (f : Module.End R M) :
    φ.smulRight v * f * φ.smulRight v = trace R M (f * φ.smulRight v) • φ.smulRight v := by
  rw [mul_assoc, mul_smulRight, mul_smulRight, trace_smulRight]
  exact LinearMap.ext fun x => by simp [smul_smul, mul_comm]

/-- The Hilbert–Schmidt variance for a rank-one idempotent `p = φ(·) v`, `φ v = 1`. -/
theorem neg_inv_two_trace_commutator_sq_smulRight (φ : Module.Dual R M) (v : M) (h : φ v = 1)
    (d : Module.End R M) (h2 : IsUnit (2 : R)) :
    -Ring.inverse (2 : R) *
        trace R M ((d * φ.smulRight v - φ.smulRight v * d) * (d * φ.smulRight v - φ.smulRight v * d)) =
      trace R M (d * d * φ.smulRight v) - trace R M (d * φ.smulRight v) ^ 2 :=
  neg_inv_two_trace_commutator_sq (smulRight_mul_self φ v h) (smulRight_mul_mul_smulRight φ v d) h2

end RankOne

section Connected

/-- The expectation onto `span(p, 1 − p)` with block weight `m` on `1 − p`:
`E(d) = tr(d p) p + tr(d (1 − p)) m⁻¹ (1 − p)`. -/
noncomputable def eproj (m : R) (p d : Module.End R M) : Module.End R M :=
  trace R M (d * p) • p + (trace R M (d * (1 - p)) * Ring.inverse m) • (1 - p)

/-- The connected part `E(d) − tr(d) r⁻¹ 1`. -/
noncomputable def econn (m r : R) (p d : Module.End R M) : Module.End R M :=
  eproj m p d - (trace R M d * Ring.inverse r) • (1 : Module.End R M)

/-- The connected coefficient `κ(d) = tr(d p) − tr(d) r⁻¹`. -/
noncomputable def kappa (r : R) (p d : Module.End R M) : R :=
  trace R M (d * p) - trace R M d * Ring.inverse r

/-- **The connected expectation is `κ(d)` times a fixed element:**
`E(d)^conn = κ(d) (r m⁻¹ p − m⁻¹ 1)` when `r = m + 1` and `m`, `r` are units. -/
theorem econn_eq {m r : R} (hm : IsUnit m) (hr : IsUnit r) (hrm : r = m + 1)
    (p d : Module.End R M) :
    econn m r p d = kappa r p d • ((r * Ring.inverse m) • p - Ring.inverse m • (1 : Module.End R M)) := by
  have em := Ring.mul_inverse_cancel _ hm
  have er := Ring.mul_inverse_cancel _ hr
  have htr : trace R M (d * (1 - p)) = trace R M d - trace R M (d * p) := by
    rw [mul_sub, mul_one, map_sub]
  simp only [econn, eproj, kappa, htr]
  generalize trace R M (d * p) = t
  generalize trace R M d = T
  have hp : t - (T - t) * Ring.inverse m = (t - T * Ring.inverse r) * (r * Ring.inverse m) := by
    subst hrm
    linear_combination (-t) * em + (T * Ring.inverse m) * er
  have h1 : (T - t) * Ring.inverse m - T * Ring.inverse r =
      -((t - T * Ring.inverse r) * Ring.inverse m) := by
    subst hrm
    linear_combination (T * Ring.inverse (m + 1)) * em + (-(T * Ring.inverse m)) * er
  calc _ = (t - (T - t) * Ring.inverse m) • p +
        ((T - t) * Ring.inverse m - T * Ring.inverse r) • (1 : Module.End R M) := by module
    _ = _ := by rw [hp, h1]; module

/-- **Trace of the connected expectation against `x`:**
`tr(E(d)^conn x) = κ(d) (r m⁻¹ tr(p x) − m⁻¹ tr x)`. -/
theorem trace_econn_mul {m r : R} (hm : IsUnit m) (hr : IsUnit r) (hrm : r = m + 1)
    (p d x : Module.End R M) :
    trace R M (econn m r p d * x) =
      kappa r p d * (r * Ring.inverse m * trace R M (p * x) - Ring.inverse m * trace R M x) := by
  rw [econn_eq hm hr hrm, smul_mul_assoc, map_smul, sub_mul, map_sub, smul_mul_assoc,
    smul_mul_assoc, map_smul, map_smul, one_mul, smul_eq_mul, smul_eq_mul, smul_eq_mul]

/-- **Gauge charge-scaling covariance:** `E(s d)^conn = s E(d)^conn` (linearity of the trace). -/
theorem econn_smul (m r s : R) (p d : Module.End R M) :
    econn m r p (s • d) = s • econn m r p d := by
  simp only [econn, eproj, smul_mul_assoc, map_smul, smul_eq_mul, smul_sub, smul_add, smul_smul]
  congr 2 <;> ring

/-- `κ(s d) = s κ(d)`. -/
theorem kappa_smul (r s : R) (p d : Module.End R M) : kappa r p (s • d) = s * kappa r p d := by
  simp only [kappa, smul_mul_assoc, map_smul, smul_eq_mul]; ring

end Connected

end QOU.Core.RankOneTrace
