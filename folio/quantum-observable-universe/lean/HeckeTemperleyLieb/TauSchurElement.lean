import HeckeTemperleyLieb.TauDualBasis
import MathlibExt.TraceWeightsOfAlgEquiv

/-!
# QOU.Hecke.TauSchurElement — the abstract Schur elements of `H_n(q)`, and they never vanish

Option 2 of the `qou-kwoa` fork, completed.  The **abstract** Schur element is
`s_λ = 1 / c_λ`, where `c_λ` is the weight of `τ` on the `λ`-block of a splitting
`H_n(q) ≅ ∏_λ M_{d_λ}(K)`.  That is their definition, not a formula; the
identification with Wenzl's hook-length product `schurElement Q X` is option 3
and is **not** here.

## The chain

1. `τ(T_v T_w) = δ_{w,v⁻¹} q^{ℓ(v)}` (`TauStructureConstants`) ⟹ the Gram
   determinant is `sign(inv) · ∏_v q^{ℓ(v)}`, **nonzero for every `q ≠ 0`**.
2. Hence `τ` is nondegenerate: `∀ y, τ(z y) = 0` forces `z = 0`
   (`tau_eq_zero_of_forall_mul` — a determinant argument in the `T_w` basis).
3. A vanishing block weight would put a whole block in the radical
   (`MathlibExt.exists_ne_zero_forall_mul_eq_zero_of_traceWeight_eq_zero`).
4. So **every** block weight is nonzero, and `s_λ = 1/c_λ` exists and is nonzero
   — at every rank and every `q ≠ 0`, for *any* splitting.

## What this is, and what it is not

It **is** the conclusion side of the Geck–Pfeiffer criterion, derived: the Schur
elements of `H_n(q)` do not vanish where the algebra splits.  Read
contrapositively it is the statement the arc has been aiming at — *a candidate
weight system with a zero is realised by no splitting*.

It is **not** the criterion itself.  `SchurElementCriterion` asserts the
converse implication (`all s_λ ≠ 0 ⟹ semisimple`), which is Tits deformation
and is not here; and it is stated with Wenzl's two-parameter `schurElement Q X`,
a different object from `s_λ` until the identification of option 3 is made.
`SchurElementCriterion` therefore still has **no instance**, and the
`heckeWedderburn` shortcut is still refused (see `WeightedTraceGram`).

Splittings are taken as a **hypothesis** `E` rather than produced here, so
nothing below depends on which `q` admit one; that is deliberate — the
statement is *"for any splitting, the weights are nonzero"*.

`Ref: [geckpfeiffer2000]` §7.2, §8.1 — attribution.
-/

namespace QOU.Hecke.TwBasis

open _root_.MathlibExt Matrix

variable (K : Type*) [CommRing K] (q : K) (n : ℕ)

/-! ### `τ` is nondegenerate -/

/-- **`τ` is nondegenerate**: an element killed by `τ(z · —)` is zero, because its `T_w`
    coordinates are the values `τ(z · T^∨_w)`. -/
theorem tau_eq_zero_of_forall_mul (hq : IsUnit q)
    {z : QOU.Hecke.IwahoriHecke K q n}
    (h : ∀ y : QOU.Hecke.IwahoriHecke K q n, tau K q n (z * y) = 0) : z = 0 := by
  rw [← sum_tau_mul_TwDual_smul_Tw K q n hq z]
  simp [h]

/-- **`τ` represents every functional**: `f x = τ(x · Σ_w f(T_w) T^∨_w)`. -/
theorem apply_eq_tau_mul (hq : IsUnit q) (f : QOU.Hecke.IwahoriHecke K q n →ₗ[K] K)
    (x : QOU.Hecke.IwahoriHecke K q n) :
    f x = tau K q n (x * ∑ w, f (Tw K q n w) • TwDual K q n w) := by
  conv_lhs => rw [← sum_tau_mul_TwDual_smul_Tw K q n hq x]
  simp [Finset.mul_sum, mul_comm]

/-! ### The abstract Schur elements -/

variable {K q n}
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {J : ι → Type*} [∀ i, Fintype (J i)] [∀ i, DecidableEq (J i)]

/-- **Every block weight of `τ` is a unit**, over any commutative ring, for any splitting and
    any unit `q`.

    The functional `x ↦ (E x)_i(a, a)` is `τ(x k)` for some `k`.  At the pulled-back matrix unit
    `x = E⁻¹(E^{(i)}_aa)` it is `1`, while `τ(x k)` is the weight of block `i` times an entry
    of `k`; so the weight divides `1`. -/
theorem isUnit_traceWeight_tau (hq : IsUnit q)
    (E : QOU.Hecke.IwahoriHecke K q n ≃ₐ[K] ∀ i, Matrix (J i) (J i) K)
    (a : ∀ i, J i) (i : ι) :
    IsUnit (traceWeight E (tau K q n) a i) := by
  let f : QOU.Hecke.IwahoriHecke K q n →ₗ[K] K :=
    (Matrix.entryLinearMap K K (a i) (a i)).comp
      ((LinearMap.proj i).comp E.toLinearMap)
  set k := ∑ w, f (Tw K q n w) • TwDual K q n w
  have h := apply_eq_tau_mul K q n hq f (E.symm (blockUnit i (a i) (a i)))
  have hl : f (E.symm (blockUnit i (a i) (a i))) = 1 := by
    simp [f]
  rw [hl, eq_weightedTrace_of_algEquiv E (tau K q n) (tau_mul_comm K q n) a, weightedTrace,
    Finset.sum_eq_single i] at h
  · exact IsUnit.of_mul_eq_one (a := _) _ h.symm
  · intro j _ hj
    rw [map_mul, AlgEquiv.apply_symm_apply, Pi.mul_apply, blockUnit_of_ne _ _ _ hj, zero_mul,
      Matrix.trace_zero, mul_zero]
  · exact fun hi => absurd (Finset.mem_univ i) hi

/-- **Every block weight of `τ` is nonzero**, over a nontrivial ring. -/
theorem traceWeight_tau_ne_zero [Nontrivial K] (hq : IsUnit q)
    (E : QOU.Hecke.IwahoriHecke K q n ≃ₐ[K] ∀ i, Matrix (J i) (J i) K)
    (a : ∀ i, J i) (i : ι) :
    traceWeight E (tau K q n) a i ≠ 0 :=
  (isUnit_traceWeight_tau hq E a i).ne_zero

/-- **The abstract Schur element** of the block `i`, relative to a splitting:
    the reciprocal of `τ`'s weight there.

    This is the *definition* of the Schur element.  Identifying it with Wenzl's
    hook-length product `QOU.MathlibExt.schurElement Q X` is a separate theorem
    (option 3) and is not available here. -/
noncomputable def abstractSchurElement
    (E : QOU.Hecke.IwahoriHecke K q n ≃ₐ[K] ∀ i, Matrix (J i) (J i) K)
    (a : ∀ i, J i) (i : ι) : K :=
  Ring.inverse (traceWeight E (tau K q n) a i)

/-- **The abstract Schur elements never vanish**, at every rank and every
    `q ≠ 0`. -/
theorem abstractSchurElement_ne_zero [Nontrivial K] (hq : IsUnit q)
    (E : QOU.Hecke.IwahoriHecke K q n ≃ₐ[K] ∀ i, Matrix (J i) (J i) K)
    (a : ∀ i, J i) (i : ι) :
    abstractSchurElement E a i ≠ 0 :=
  (isUnit_ringInverse.mpr (isUnit_traceWeight_tau hq E a i)).ne_zero

/-- The weight is the reciprocal of the Schur element — the defining relation,
    in the direction one usually quotes. -/
theorem traceWeight_eq_inv_abstractSchurElement (hq : IsUnit q)
    (E : QOU.Hecke.IwahoriHecke K q n ≃ₐ[K] ∀ i, Matrix (J i) (J i) K)
    (a : ∀ i, J i) (i : ι) :
    traceWeight E (tau K q n) a i = Ring.inverse (abstractSchurElement E a i) := by
  obtain ⟨u, hu⟩ := isUnit_traceWeight_tau hq E a i
  rw [abstractSchurElement, ← hu, Ring.inverse_unit, Ring.inverse_unit, inv_inv]

/-- **`τ` is the Schur-weighted character sum** — the identity the Schur
    elements are named for, `τ = Σ_λ (1 / s_λ) χ_λ`.

    The weights are units (`isUnit_traceWeight_tau`), so inverting twice is harmless over any
    commutative ring. -/
theorem tau_eq_weightedTrace_inv_abstractSchurElement (hq : IsUnit q)
    (E : QOU.Hecke.IwahoriHecke K q n ≃ₐ[K] ∀ i, Matrix (J i) (J i) K)
    (a : ∀ i, J i) (x : QOU.Hecke.IwahoriHecke K q n) :
    tau K q n x
      = weightedTrace (fun i => Ring.inverse (abstractSchurElement E a i)) (E x) := by
  rw [eq_weightedTrace_of_algEquiv E (tau K q n) (tau_mul_comm K q n) a]
  simp only [weightedTrace]
  exact Finset.sum_congr rfl fun i _ => by
    rw [traceWeight_eq_inv_abstractSchurElement hq E a i]

omit [Fintype ι] in
/-- **The independence statement**: the Schur element does not depend on which
    diagonal matrix unit reads the weight. -/
theorem abstractSchurElement_indep
    (E : QOU.Hecke.IwahoriHecke K q n ≃ₐ[K] ∀ i, Matrix (J i) (J i) K)
    (a b : ∀ i, J i) (i : ι) :
    abstractSchurElement E a i = abstractSchurElement E b i := by
  rw [abstractSchurElement, abstractSchurElement,
    traceWeight_indep E (tau K q n) (tau_mul_comm K q n) a b i]

end QOU.Hecke.TwBasis
