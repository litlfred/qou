import BraidKnotOctonion.WenzlRingTransfer

/-!
# QOU.SchurWeyl.OcneanuRingTransfer — the Ocneanu trace over a commutative ring, at every `z`

`OcneanuMarkovTraceEveryZ` builds the Markov trace with an arbitrary parameter `z` on the Hecke
tower over a field. This file builds it over any commutative ring `R`, for a unit `q` such that
every `1 − q^m`, `m ≠ 0`, is a unit, and for every `z : R`.

The trace is `tr(x) = Σ_{λ ⊢ n+1} w_λ(q, z) · tr ρ_λ(x)`, with `w_λ` the Ocneanu weight
(`ocneanuWeight`) and `ρ_λ` the seminormal representation. Being a Markov trace is a statement
about the weights: they satisfy the corner identity
`Σ_s w_{ν+s} a(c, s) = z w_ν` (`ocneanuWeight_markov_corner_ring`), the branching identity
`Σ_s w_{ν+s} = w_ν`, and the normalisation `Σ_{|ν| = n} f^ν w_ν = 1`.

## The argument

Both parameters are made generic. Let `U` be `ℤ[X]` with `X` and every `1 − X^{m+1}` inverted,
and let `V = U[Z]`. Over the fraction field of `V`, with `q = X` and `z = Z`, the three identities
are the field statements of `OcneanuMarkovTraceEveryZ`. The two sides of each identity lie in `V`, and
`V` embeds in its fraction field, so the identities hold in `V`. The map `V → R` with `X ↦ q` and
`Z ↦ z` commutes with every inverse that occurs, which carries them to `R`.

LaTeX label: `thm:ocneanu-trace-ring`
-/

namespace QOU.SchurWeyl.OcneanuRingTransfer

open Polynomial QOU.SchurWeyl QOU.SchurWeyl.GenericParameter
open QOU.SchurWeyl.WenzlRingTransfer QOU.SchurWeyl.Seminormal QOU.Mathlib

/-! ## Ring homomorphisms commute with the weight -/

theorem map_ocneanuWeight {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) {q : A}
    (hg : GenericUnits q) (z : A) (μ : YoungDiagram) :
    f (ocneanuWeight q z μ) = ocneanuWeight (f q) (f z) μ := by
  have hu : IsUnit (∏ c ∈ μ.cells, (q ^ (2 * hookLength μ c) - 1)) := by
    refine IsUnit.prod_iff.mpr fun c hc => ?_
    have hh : 0 < hookLength μ c := by
      rw [show c = (c.1, c.2) from rfl, hookLength_eq_hook hc]
      exact QOU.QBeta.WenzlWeight.one_le_hook hc
    rw [← neg_sub]
    exact (isUnit_one_sub_pow hg (by omega)).neg
  unfold ocneanuWeight
  rw [map_mul, map_inverse_of_isUnit f hu, map_prod, map_prod]
  simp only [map_add, map_sub, map_mul, map_pow, map_one]

/-! ## The generic point -/

theorem genericUnits_map {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) {q : A}
    (hq : IsUnit q) (hg : GenericUnits q) : GenericUnits (f q) := fun m hm => by
  rw [← map_rzpow f hq, ← map_one f, ← map_sub]
  exact (hg m hm).map f

theorem genericUnits_C {A : Type*} [CommRing A] {q : A} (hq : IsUnit q) (hg : GenericUnits q) :
    GenericUnits (C q : A[X]) := genericUnits_map C hq hg

/-- `ℤ[X, Z]` with `X` and every `1 − X^{m+1}` inverted. -/
abbrev V : Type := Polynomial U

/-- The generic `q`. -/
noncomputable def qV : V := C xU

theorem isUnit_qV : IsUnit qV := isUnit_C.mpr isUnit_xU

theorem genericUnits_qV : GenericUnits qV := genericUnits_C isUnit_xU genericUnits_xU

-- Lean v4.35 port: without a named instance, `algebraMap V KV` leaves the `CommSemiring V`
-- argument as a stuck metavariable.
noncomputable instance : CommSemiring V := inferInstance

/-- The fraction field of `V`. -/
abbrev KV : Type := FractionRing V

theorem algebraMap_KV_injective : Function.Injective (algebraMap V KV) :=
  IsFractionRing.injective V KV

/-- The image of the generic `q` in the fraction field. -/
noncomputable def qKV : KV := algebraMap V KV qV

theorem qKV_ne_zero : qKV ≠ 0 := (isUnit_qV.map (algebraMap V KV)).ne_zero

theorem qKV_generic : ∀ k : ℤ, k ≠ 0 → ((qKV ^ 2 : KV)) ^ k ≠ 1 := fun _ hk =>
  zpow_ne_one (pow_notRootOfUnity (notRootOfUnity_iff_genericUnits.mpr
    (genericUnits_map (algebraMap V KV) isUnit_qV genericUnits_qV)) two_pos) hk

section Transfer

variable {R : Type*} [CommRing R]

/-- The map `V → R` with `X ↦ q`, `Z ↦ z`. -/
noncomputable def liftV (q : R) (hq : IsUnit q) (hg : GenericUnits q) (z : R) : V →+* R :=
  eval₂RingHom (lift q hq hg) z

theorem liftV_q (q : R) (hq : IsUnit q) (hg : GenericUnits q) (z : R) :
    liftV q hq hg z qV = q := by
  simp [liftV, qV, lift_xU]

theorem liftV_z (q : R) (hq : IsUnit q) (hg : GenericUnits q) (z : R) :
    liftV q hq hg z X = z := by
  simp [liftV]

/-- **The corner identity over a commutative ring, at every `z`**:
`Σ_{s addable} w_{ν+s} · a(axialDistance c s) = z · w_ν` for each removable corner `c` of `ν`. -/
theorem ocneanuWeight_markov_corner_ring (q : R) (hq : IsUnit q) (hg : GenericUnits q) (z : R)
    (ν : YoungDiagram) {c : ℕ × ℕ} (hc : IsCornerCell ν c) :
    (∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
        ocneanuWeight q z (addCell ν s.1 s.2) * seminormalParam q (axialDistance c s.1))
      = z * ocneanuWeight q z ν := by
  have hV : (∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
        ocneanuWeight qV X (addCell ν s.1 s.2) * seminormalParam qV (axialDistance c s.1))
      = X * ocneanuWeight qV X ν := algebraMap_KV_injective (by
    simp only [map_sum, map_mul, map_ocneanuWeight _ genericUnits_qV,
      map_seminormalParam _ isUnit_qV genericUnits_qV]
    exact ocneanuWeight_markov_corner qKV_ne_zero qKV_generic _ ν hc)
  have h := congrArg (liftV q hq hg z) hV
  simpa only [map_sum, map_mul, map_ocneanuWeight _ genericUnits_qV,
    map_seminormalParam _ isUnit_qV genericUnits_qV, liftV_q, liftV_z] using h

/-- **Branching over a commutative ring, at every `z`**: `Σ_{s addable} w_{ν+s} = w_ν`. -/
theorem sum_addable_ocneanuWeight_ring (q : R) (hq : IsUnit q) (hg : GenericUnits q) (z : R)
    (ν : YoungDiagram) :
    (∑ s : {s : ℕ × ℕ // IsAddableCell ν s}, ocneanuWeight q z (addCellOrSelf ν s.1))
      = ocneanuWeight q z ν := by
  have hV : (∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
      ocneanuWeight qV X (addCellOrSelf ν s.1)) = ocneanuWeight qV X ν :=
    algebraMap_KV_injective (by
      simp only [map_sum, map_ocneanuWeight _ genericUnits_qV]
      exact sum_addable_ocneanuWeight qKV_ne_zero qKV_generic _ ν)
  have h := congrArg (liftV q hq hg z) hV
  simpa only [map_sum, map_ocneanuWeight _ genericUnits_qV, liftV_q, liftV_z] using h

/-- **The normalisation over a commutative ring, at every `z`**: `Σ_{|ν| = n} f^ν w_ν = 1`, with
`f^ν` the number of standard Young tableaux of shape `ν`. -/
theorem sum_dim_ocneanuWeight_ring (q : R) (hq : IsUnit q) (hg : GenericUnits q) (z : R) (n : ℕ) :
    (∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : R) * ocneanuWeight q z ν.1) = 1 := by
  have hV : (∑ ν : {ν : YoungDiagram // ν.cells.card = n},
      (numStandardYoungTableaux ν.1 : V) * ocneanuWeight qV X ν.1) = 1 :=
    algebraMap_KV_injective (by
      simp only [map_sum, map_mul, map_natCast, map_one, map_ocneanuWeight _ genericUnits_qV]
      exact sum_dim_ocneanuWeight_eq_one qKV_ne_zero qKV_generic _ n)
  have h := congrArg (liftV q hq hg z) hV
  simpa only [map_sum, map_mul, map_natCast, map_one, map_ocneanuWeight _ genericUnits_qV,
    liftV_q, liftV_z] using h

end Transfer

/-! ## The Markov trace -/

section Trace

open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.WenzlRingTransfer.SeminormalRep

variable {R : Type*} [CommRing R]

/-- **The Markov trace with parameter `z` on the Hecke tower over a commutative ring**, for every
`z : R`. -/
noncomputable def ocneanuMarkovTraceOf (q qi : R) (hqi : q * qi = 1) (hg : GenericUnits q)
    (z : R) : HeckeCoset.MarkovTraceFamily R q qi z where
  tr := wtraceWOf q qi hqi hg (ocneanuWeight q z)
  tr_one := wtraceWOf_one q qi hqi hg _
    (sum_dim_ocneanuWeight_ring q (IsUnit.of_mul_eq_one (a := q) qi hqi) hg z)
  tr_cyclic := wtraceWOf_cyclic q qi hqi hg _
  tr_incl := wtraceWOf_incl q qi hqi hg _
    (sum_addable_ocneanuWeight_ring q (IsUnit.of_mul_eq_one (a := q) qi hqi) hg z)
  tr_markov := wtraceWOf_markov q qi hqi hg _ _ fun ν _ hc =>
    ocneanuWeight_markov_corner_ring q (IsUnit.of_mul_eq_one (a := q) qi hqi) hg z ν hc

/-- **Uniqueness**: every Markov trace with parameter `z` is the Ocneanu-weighted sum of the
characters of the seminormal representations. -/
theorem eq_ocneanuWtraceOf_of_markov (q qi : R) (hqi : q * qi = 1) (hg : GenericUnits q) {z : R}
    (T : HeckeCoset.MarkovTraceFamily R q qi z) (n : ℕ) (x : Hecke R q qi n) :
    T.tr n x = wtraceWOf q qi hqi hg (ocneanuWeight q z) n x :=
  HeckeCoset.markovTrace_unique T (ocneanuMarkovTraceOf q qi hqi hg z) n x

end Trace

end QOU.SchurWeyl.OcneanuRingTransfer
