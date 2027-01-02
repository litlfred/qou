import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Ring
import QOU.LiftingDescent.TransientTraceNotDilog

/-!
# On a jet level the transient trace is a multiple of the descended trace

Bean `tmvac`, `prop:topological-mass-jet-level`. One step of the brane tower, cut at first order, adds to an
algebra `A` a square-zero module of differentials. Suppose the differentials at the `i`-th blow-up
centre are free over `A` of rank `d i`. Then the new level is `A ⊕ ⨁_i A^{d i}`, and the trace of
left
multiplication by a cycle `ϱ = (a, ω)` splits as

* descended part: `tr_A(a)`;
* transient part at the `i`-th centre: `d i · tr_A(a)`.

So all the pieces are non-negative multiples of one value, and the mass equality holds for every
cycle (`jet_mass_equality`). The nilpotent part `ω` never contributes.

The algebra `A` is finite and free over a commutative ring `R`. For an infinite-rank coordinate
algebra these traces do not exist, and nothing is claimed.
-/

set_option autoImplicit false

namespace QOU.Torsion.JetLevelTrace

open Finset

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- The jet level: `A ⊕ ⨁_i A^{d i}`, as an `R`-module. -/
abbrev Jet (A : Type*) {ι : Type*} (d : ι → ℕ) : Type _ := A × (((i : ι) × Fin (d i)) → A)

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {d : ι → ℕ}

/-- The product of the square-zero extension: `(a, ω)(b, η) = (a b, a η + b ω)`. -/
def mulJet (x y : Jet A d) : Jet A d := (x.1 * y.1, fun k => x.1 * y.2 k + y.1 * x.2 k)

/-- The ascent `a ↦ (a, 0)`. -/
def ascent : A →ₗ[R] Jet A d := LinearMap.inl R A _

/-- The descent `(a, ω) ↦ a`. -/
def descent : Jet A d →ₗ[R] A := LinearMap.fst R A _

/-- The projection `ℓ r` onto the descended summand. On endomorphisms the descent projection is
`τ̂ α = (ℓ r) α (ℓ r)`. -/
def desc : Jet A d →ₗ[R] Jet A d := ascent.comp descent

/-- The inclusion of one free generator of the differentials. -/
def inc (k : (i : ι) × Fin (d i)) : A →ₗ[R] Jet A d :=
  (LinearMap.inr R A _).comp (LinearMap.single R (fun _ => A) k)

/-- The coordinate of one free generator of the differentials. -/
def coord (k : (i : ι) × Fin (d i)) : Jet A d →ₗ[R] A :=
  (LinearMap.proj k).comp (LinearMap.snd R A _)

/-- Left multiplication by a cycle. -/
def leftMul (x : Jet A d) : Jet A d →ₗ[R] Jet A d where
  toFun := mulJet x
  map_add' y z := by
    refine Prod.ext (mul_add _ _ _) (funext fun k => ?_)
    simp only [mulJet, Prod.snd_add, Prod.fst_add, Pi.add_apply]; ring
  map_smul' r y := by
    refine Prod.ext (by simp [mulJet]) (funext fun k => ?_)
    simp [mulJet, smul_add]

omit [Fintype ι] [DecidableEq ι] in
theorem descent_comp_ascent : (descent : Jet A d →ₗ[R] A).comp ascent = LinearMap.id := by
  ext a; simp [descent, ascent]

/-- The projection onto the descended summand and those onto the generators add up to `1`. -/
theorem resolution : (ascent : A →ₗ[R] Jet A d).comp descent + ∑ k, (inc k).comp (coord k)
    = LinearMap.id := by
  refine LinearMap.ext fun x => Prod.ext ?_ (funext fun j => ?_)
  · simp [descent, ascent, inc, coord, Prod.fst_sum]
  · simp [descent, ascent, inc, coord, Prod.snd_sum, Finset.sum_apply, Pi.single_apply]

omit [Fintype ι] [DecidableEq ι] in
theorem descent_leftMul_ascent (x : Jet A d) :
    descent.comp ((leftMul (R := R) x).comp ascent) = LinearMap.mulLeft R x.1 := by
  ext a; simp [descent, ascent, leftMul, mulJet]

omit [Fintype ι] in
theorem coord_leftMul_inc (x : Jet A d) (k : (i : ι) × Fin (d i)) :
    (coord k).comp ((leftMul (R := R) x).comp (inc k)) = LinearMap.mulLeft R x.1 := by
  ext a; simp [coord, inc, leftMul, mulJet]

variable [Module.Free R A] [Module.Finite R A]

/-- The descended trace: the trace of `ℓ r α ℓ r`. -/
noncomputable def trDesc (x : Jet A d) : R :=
  LinearMap.trace R (Jet A d)
    ((desc.comp (leftMul x)).comp desc)

/-- The idempotent of one free generator of the differentials. -/
def gen (k : (i : ι) × Fin (d i)) : Jet A d →ₗ[R] Jet A d := (inc k).comp (coord k)

/-- The component of the transient part `α − τ̂ α` at the `i`-th centre: what `α` does to its
generators, and what it sends from `A` into them. -/
def localPart (x : Jet A d) (i : ι) : Jet A d →ₗ[R] Jet A d :=
  ∑ m : Fin (d i), ((leftMul x).comp (gen ⟨i, m⟩)
    + (gen ⟨i, m⟩).comp ((leftMul x).comp desc))

/-- The transient trace at the `i`-th centre. -/
noncomputable def trTrans (x : Jet A d) (i : ι) : R :=
  LinearMap.trace R (Jet A d) (localPart x i)

omit [Module.Free R A] [Module.Finite R A] in
/-- The components add up to the transient part `α − τ̂ α`. -/
theorem sum_localPart (x : Jet A d) : ∑ i, localPart (R := R) x i
    = leftMul x - (desc.comp (leftMul x)).comp desc := by
  have hr := resolution (R := R) (A := A) (d := d)
  have hg : ∑ k : (i : ι) × Fin (d i), gen (R := R) (A := A) k
      = LinearMap.id - desc := eq_sub_of_add_eq' hr
  have h1 : ∀ f : Jet A d →ₗ[R] Jet A d, ∑ k : (i : ι) × Fin (d i), f.comp (gen k)
      = f.comp (∑ k, gen k) := fun f => LinearMap.ext fun y => by
    simp only [LinearMap.sum_apply, LinearMap.comp_apply, map_sum]
  have h2 : ∀ f : Jet A d →ₗ[R] Jet A d, ∑ k : (i : ι) × Fin (d i), (gen k).comp f
      = (∑ k, gen k).comp f := fun f => LinearMap.ext fun y => by
    simp only [LinearMap.sum_apply, LinearMap.comp_apply]
  simp only [localPart]
  rw [← Fintype.sum_sigma (f := fun k : (i : ι) × Fin (d i) => (leftMul (R := R) x).comp (gen k)
    + (gen k).comp ((leftMul x).comp desc)), sum_add_distrib, h1, h2, hg]
  refine LinearMap.ext fun y => ?_
  simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.id_apply,
    map_sub]
  abel

omit [Fintype ι] [Module.Free R A] [Module.Finite R A] in
/-- Every component is transient: the descent projection kills it. -/
theorem descent_localPart (x : Jet A d) (i : ι) :
    (desc (R := R)).comp ((localPart x i).comp desc) = 0 := by
  refine LinearMap.ext fun y => ?_
  simp only [localPart, LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.add_apply]
  simp [gen, inc, coord, desc, ascent, descent, leftMul, mulJet]

omit [DecidableEq ι] in
/-- **Descended part.** It is the trace of the cycle one level down. -/
theorem trDesc_eq (x : Jet A d) :
    trDesc (R := R) x = LinearMap.trace R A (LinearMap.mulLeft R x.1) := by
  rw [trDesc, ← descent_leftMul_ascent x]
  rw [show (desc.comp (leftMul (R := R) x)).comp desc
      = (ascent : A →ₗ[R] Jet A d).comp ((descent.comp ((leftMul x).comp ascent)).comp descent) by
    simp only [desc, LinearMap.comp_assoc]]
  rw [LinearMap.trace_comp_comm', LinearMap.comp_assoc, descent_comp_ascent, LinearMap.comp_id]

/-- **Transient part.** At the `i`-th centre it is `d i` times the descended part. -/
theorem trTrans_eq (x : Jet A d) (i : ι) : trTrans (R := R) x i = d i * trDesc (R := R) x := by
  have h : ∀ m : Fin (d i), LinearMap.trace R (Jet A d) ((leftMul x).comp (gen ⟨i, m⟩)
      + (gen ⟨i, m⟩).comp ((leftMul x).comp desc))
      = LinearMap.trace R A (LinearMap.mulLeft R x.1) := fun m => by
    have h0 : (coord ⟨i, m⟩ : Jet A d →ₗ[R] A).comp ascent = 0 := by
      ext a; simp [coord, ascent]
    have h1 : LinearMap.trace R (Jet A d)
        ((gen ⟨i, m⟩).comp ((leftMul x).comp desc)) = 0 := by
      have : ((leftMul (R := R) x).comp desc).comp (gen ⟨i, m⟩) = 0 := by
        refine LinearMap.ext fun y => ?_
        simp [gen, inc, desc, descent]
      rw [LinearMap.trace_comp_comm', this, map_zero]
    rw [map_add, h1, add_zero, gen, ← LinearMap.comp_assoc, LinearMap.trace_comp_comm',
      coord_leftMul_inc]
  rw [trTrans, localPart, map_sum, sum_congr rfl fun m _ => h m, trDesc_eq, sum_const, card_univ,
    Fintype.card_fin, nsmul_eq_mul]

omit [Module.Free R A] [Module.Finite R A] in
/-- **The trace splits exactly**, before any absolute value. -/
theorem trace_split (x : Jet A d) :
    LinearMap.trace R (Jet A d) (leftMul x) = trDesc (R := R) x + ∑ i, trTrans (R := R) x i := by
  simp only [trTrans, trDesc]
  rw [← map_sum, sum_localPart, map_sub]; ring

/-- The trace of a cycle on the jet level is `1 + Σ d i` times its trace one level down. -/
theorem trace_eq_multiple (x : Jet A d) : LinearMap.trace R (Jet A d) (leftMul x)
    = (1 + ∑ i, (d i : R)) * LinearMap.trace R A (LinearMap.mulLeft R x.1) := by
  rw [trace_split, sum_congr rfl fun i _ => trTrans_eq x i, trDesc_eq, ← sum_mul]; ring

/-- **The mass equality holds on a jet level, for every cycle.** After any ring map `φ` of the
ground
ring to an ordered ring, `|φ(m)| = |φ(tr_desc)| + Σ_i |φ(tr_trans(p_i))|`. -/
theorem jet_mass_equality {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (φ : R →+* K) (x : Jet A d) :
    |φ (LinearMap.trace R (Jet A d) (leftMul x))|
      = |φ (trDesc (R := R) x)| + ∑ i, |φ (trTrans (R := R) x i)| := by
  have h0 : 0 ≤ ∑ i, (d i : K) := sum_nonneg fun i _ => Nat.cast_nonneg _
  have h1 : ∀ i, |φ (trTrans (R := R) x i)| = d i * |φ (trDesc (R := R) x)| := fun i => by
    rw [trTrans_eq, map_mul, map_natCast, abs_mul, Nat.abs_cast]
  rw [trace_eq_multiple, ← trDesc_eq, sum_congr rfl fun i _ => h1 i, ← sum_mul, map_mul, map_add,
    map_one, map_sum]
  simp only [map_natCast]
  rw [abs_mul, abs_of_nonneg (add_nonneg zero_le_one h0)]
  ring

/-- **`prop:topological-mass-jet-level`.** On a jet level the transient trace at the `i`-th centre is
`d i` times the descended trace, and the mass equality holds for every cycle. -/
theorem jet_level_mass {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (φ : R →+* K) (x : Jet A d) :
    (∀ i, trTrans (R := R) x i = d i * trDesc (R := R) x) ∧
      |φ (LinearMap.trace R (Jet A d) (leftMul x))|
        = |φ (trDesc (R := R) x)| + ∑ i, |φ (trTrans (R := R) x i)| :=
  ⟨trTrans_eq x, jet_mass_equality φ x⟩

/-- The transient trace at the `i`-th centre, as an additive function of the cycle. -/
noncomputable def trTransHom (i : ι) : Jet A d →+ R where
  toFun x := trTrans (R := R) x i
  map_zero' := by
    have h : LinearMap.mulLeft R (0 : A) = 0 := LinearMap.ext fun a => zero_mul a
    rw [trTrans_eq, trDesc_eq, Prod.fst_zero, h, map_zero, mul_zero]
  map_add' x y := by
    have h : LinearMap.mulLeft R (x.1 + y.1) = LinearMap.mulLeft R x.1 + LinearMap.mulLeft R y.1 :=
      LinearMap.ext fun a => add_mul _ _ _
    simp only [trTrans_eq, trDesc_eq, Prod.fst_add, h, map_add, mul_add]

open TransientTraceNotDilog in
/-- **`prop:transient-trace-not-dilogarithm`.** Let `F` be a quantum dilogarithm.
1. No additive readout `f` of the cycle equals `F` of a coordinate in `(0, 1]` at both `ϱ` and
`-ϱ`.
2. This applies to the transient trace at every centre of a jet level.
3. Two centres of the same rank with different coordinates in `(0, 1]` never both have transient
trace equal to `F` of their coordinate, for any cycle. -/
theorem transient_trace_not_dilog {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (φ : R →+* K) {F : K → K} (hF : IsQuantumDilog F) :
    (∀ {M : Type*} [AddGroup M] (f : M →+ K) (x : M), ∀ z ∈ Set.Ioc (0 : K) 1,
      ∀ z' ∈ Set.Ioc (0 : K) 1, ¬ (f x = F z ∧ f (-x) = F z')) ∧
    (∀ (x : Jet A d) (i : ι), ∀ z ∈ Set.Ioc (0 : K) 1, ∀ z' ∈ Set.Ioc (0 : K) 1,
      ¬ (φ (trTrans (R := R) x i) = F z ∧ φ (trTrans (R := R) (-x) i) = F z')) ∧
    (∀ (x : Jet A d) (i j : ι), d i = d j → ∀ z ∈ Set.Ioc (0 : K) 1, ∀ z' ∈ Set.Ioc (0 : K) 1,
      z ≠ z' → ¬ (φ (trTrans (R := R) x i) = F z ∧ φ (trTrans (R := R) x j) = F z')) := by
  refine ⟨fun f x z hz z' hz' => additive_not_dilog f hF x hz hz',
    fun x i z hz z' hz' =>
      additive_not_dilog (φ.toAddMonoidHom.comp (trTransHom (R := R) (A := A) (d := d) i)) hF x hz hz', ?_⟩
  intro x i j hij z hz z' hz' hne
  rw [trTrans_eq, trTrans_eq]
  exact equal_multiples_not_dilog φ hF hij _ hz hz' hne

end QOU.Torsion.JetLevelTrace
