import MathlibExt.Cluster.QuantumTorusAlgebra
import MathlibExt.Cluster.QuantumSeedMutation

/-!
# The skew field of fractions of a quantum torus

* `QField q ω` is the skew field of fractions of `QTorus q ω`, for an integral domain `K`, any unit `q` and a
  lattice with unique sums. `fieldHom` extends an injective homomorphism to it and `hom_ext` says
  that a homomorphism is determined by the images of the generators.
* `UTorus.mutate`: the mutated family `X_{h v} * shift u (l v)` satisfies the relations of the
  mutated form.
* `mutate_injective`: the homomorphism from the quantum torus algebra to the mutated family is
  injective, because each `X_v` goes to a monomial plus terms further along `e`, after a common
  denominator is cleared.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*, Ann. Sci.
  Éc. Norm. Supér. 42 (2009), 865–930, section 3. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumTorusField

open QuantumMutation QuantumYSystem QuantumSeed

/-! ### Families of units with the relations of a quantum torus -/

section Units

variable {K : Type*} [CommRing K] {Λ : Type*} [AddCommGroup Λ] {A : Type*} [Ring A] [Algebra K A]

/-- Units with `U_v U_w = q ^ ω(v, w) U_{v + w}`. -/
def UTorus (q : Kˣ) (ω : Λ →+ Λ →+ ℤ) (U : Λ → Aˣ) : Prop :=
  ∀ v w, U v * U w = sc A (q ^ ω v w) * U (v + w)

variable {q : Kˣ} {ω : Λ →+ Λ →+ ℤ} {U : Λ → Aˣ}

theorem UTorus.zero (h : UTorus q ω U) : U 0 = 1 := by
  have := h 0 0
  rw [map_zero, zpow_zero, sc_one, one_mul, add_zero] at this
  exact mul_eq_left.1 this

theorem UTorus.isTorus (h : UTorus q ω U) : IsTorus q ω fun v => (U v : A) where
  zero := by rw [h.zero, Units.val_one]
  mul v w := by rw [← sc_val, ← Units.val_mul, ← Units.val_mul, h]

/-- The units of a family with the relations of a quantum torus. -/
def unitOf {X : Λ → A} (h : IsTorus q ω X) (v : Λ) : Aˣ where
  val := X v
  inv := ((q ^ ω v v : Kˣ) : K) • X (-v)
  val_inv := by
    rw [mul_smul_comm, h.mul, smul_smul, ← Units.val_mul, ← zpow_add, map_neg, add_neg_cancel,
      add_neg_cancel, h.zero, zpow_zero, Units.val_one, one_smul]
  inv_val := by
    rw [smul_mul_assoc, h.mul, smul_smul, ← Units.val_mul, ← zpow_add, map_neg,
      AddMonoidHom.neg_apply, add_neg_cancel, neg_add_cancel, h.zero, zpow_zero, Units.val_one,
      one_smul]

theorem unitOf_uTorus {X : Λ → A} (h : IsTorus q ω X) : UTorus q ω (unitOf h) := fun v w =>
  Units.ext <| by rw [Units.val_mul, Units.val_mul, sc_val]; exact h.mul v w

theorem UTorus.qc (h : UTorus q ω U) (hω : ∀ v, ω v v = 0) (v w : Λ) :
    QC q (2 * ω v w) (U v) (U w) := by
  rw [QC, h v w, h w v, ← mul_assoc, ← sc_mul, ← zpow_add, form_swap hω w v, add_comm w v]
  congr 3; ring

/-- **The mutated family**, for a unit `Q = q ^ M` and exponents `l v` with `M l(v) = ω(e, h v)`. -/
theorem UTorus.mutate (hU : UTorus q ω U) (hω : ∀ v, ω v v = 0) {e : Λ} {M : ℤ} {u : ℤ → Aˣ}
    (hu : Factors (q ^ M) (U e : A) u) (h : Λ →+ Λ) (l : Λ →+ ℤ) (hl : ∀ v, M * l v = ω e (h v))
    {ω' : Λ →+ Λ →+ ℤ} (hω' : ∀ v w, ω' v w = ω (h v) (h w)) :
    UTorus q ω' fun v => U (h v) * shift u (l v) := by
  intro v w
  have h1 : QC (q ^ M) (-(2 * -l w)) (U e) (U (h w)) := by
    have := hU.qc hω e (h w)
    rw [QC] at this ⊢
    rw [this, ← zpow_mul, ← hl]
    congr 3; ring
  have h2 := shift_mul_of_qc hu h1 (l v)
  rw [neg_neg] at h2
  have c := (hu.shift_comm (l w + l v) (l w)).eq
  dsimp only
  calc _ = U (h v) * (shift u (l v) * U (h w)) * shift u (l w) := by group
    _ = (U (h v) * U (h w)) * (shift u (l w))⁻¹ * (shift u (l w + l v) * shift u (l w)) := by
      rw [h2]; group
    _ = (U (h v) * U (h w)) * shift u (l w + l v) := by rw [c]; group
    _ = _ := by rw [hU, hω', map_add, map_add, add_comm (l w)]; group

end Units

/-! ### Homomorphisms from the quantum torus algebra -/

section Hom

variable {K : Type*} [CommRing K] {Λ : Type*} [AddCommGroup Λ] {A : Type*} [Ring A] [Algebra K A]
variable {q : Kˣ} {ω : Λ →+ Λ →+ ℤ} {Y : Λ → A}

/-- The homomorphism `X_v ↦ Y_v`. -/
noncomputable def torusHom (hY : IsTorus q ω Y) : QTorus q ω →ₐ[K] A :=
  AlgHom.ofLinearMap ((QTorus.basis q ω).constr K Y)
    (by rw [← (QTorus.isTorus q ω).zero, Module.Basis.constr_basis, hY.zero])
    (by
      intro x y
      have : (LinearMap.mul K _).compr₂ ((QTorus.basis q ω).constr K Y)
          = (LinearMap.mul K A).compl₁₂ ((QTorus.basis q ω).constr K Y)
            ((QTorus.basis q ω).constr K Y) := by
        refine (QTorus.basis q ω).ext fun v => (QTorus.basis q ω).ext fun w => ?_
        simp only [LinearMap.compr₂_apply, LinearMap.compl₁₂_apply, LinearMap.mul_apply',
          Module.Basis.constr_basis, (QTorus.isTorus q ω).mul, map_smul, hY.mul]
      exact LinearMap.congr_fun₂ this x y)

theorem torusHom_basis (hY : IsTorus q ω Y) (v : Λ) :
    torusHom hY (QTorus.basis q ω v) = Y v := (QTorus.basis q ω).constr_basis K Y v

end Hom

/-! ### The skew field of fractions -/

section Field

variable {K : Type*} [CommRing K] [IsDomain K] {Λ : Type*} [AddCommGroup Λ] [DecidableEq Λ] [UniqueSums Λ]
variable (q : Kˣ) (ω : Λ →+ Λ →+ ℤ)

instance : NoZeroDivisors (QTorus q ω) := noZeroDivisors_of_isTorus (QTorus.isTorus q ω)

instance : Nontrivial (QTorus q ω) :=
  ⟨⟨_, _, (QTorus.basis q ω).ne_zero 0⟩⟩

noncomputable instance : OreLocalization.OreSet (nonZeroDivisors (QTorus q ω)) :=
  (nonempty_oreSet (QTorus.isTorus q ω)).some

/-- **The skew field of fractions of the quantum torus algebra.** -/
def QField : Type _ :=
  OreLocalization (nonZeroDivisors (QTorus q ω)) (QTorus q ω)

noncomputable instance : DivisionRing (QField q ω) :=
  inferInstanceAs (DivisionRing (OreLocalization (nonZeroDivisors (QTorus q ω)) (QTorus q ω)))

noncomputable instance : Algebra K (QField q ω) :=
  inferInstanceAs (Algebra K (OreLocalization (nonZeroDivisors (QTorus q ω)) (QTorus q ω)))

/-- The inclusion of the quantum torus algebra. -/
noncomputable def incl : QTorus q ω →ₐ[K] QField q ω :=
  { (OreLocalization.numeratorRingHom :
      QTorus q ω →+* OreLocalization (nonZeroDivisors (QTorus q ω)) (QTorus q ω)) with
    commutes' := fun _ => rfl }

theorem incl_injective : Function.Injective (incl q ω) :=
  OreLocalization.numeratorHom_inj inf_le_left

/-- The generators `X_v` of the skew field. -/
noncomputable def gen : Λ → (QField q ω)ˣ :=
  unitOf (q := q) (ω := ω) (X := fun v => incl q ω (QTorus.basis q ω v))
    { zero := by rw [(QTorus.isTorus q ω).zero, map_one]
      mul := fun v w => by rw [← map_mul, (QTorus.isTorus q ω).mul, map_smul] }

theorem gen_val (v : Λ) : (gen q ω v : QField q ω) = incl q ω (QTorus.basis q ω v) := rfl

theorem gen_uTorus : UTorus q ω (gen q ω) := unitOf_uTorus _

variable {q ω} {D : Type*} [Ring D] [Algebra K D]

/-- The images of the nonzero elements under a homomorphism that maps them to units. -/
noncomputable def fracUnits (f : QTorus q ω →ₐ[K] D)
    (hf : ∀ s : nonZeroDivisors (QTorus q ω), IsUnit (f s)) :
    nonZeroDivisors (QTorus q ω) →* Dˣ :=
  Units.liftRight ((f : QTorus q ω →* D).comp (nonZeroDivisors (QTorus q ω)).subtype)
    (fun s => (hf s).unit) fun _ => rfl

/-- A homomorphism to any ring that maps the nonzero elements to units extends to the fractions. -/
noncomputable def fieldHom (f : QTorus q ω →ₐ[K] D)
    (hf : ∀ s : nonZeroDivisors (QTorus q ω), IsUnit (f s)) : QField q ω →ₐ[K] D :=
  { (OreLocalization.universalHom (f : QTorus q ω →+* D) (fracUnits f hf) fun _ => rfl :
      OreLocalization (nonZeroDivisors (QTorus q ω)) (QTorus q ω) →+* D) with
    commutes' := fun a => (OreLocalization.universalHom_commutes (f : QTorus q ω →+* D)
      (fracUnits f hf) (fun _ => rfl) (r := algebraMap K _ a)).trans (f.commutes a) }

theorem fieldHom_incl (f : QTorus q ω →ₐ[K] D)
    (hf : ∀ s : nonZeroDivisors (QTorus q ω), IsUnit (f s)) (t : QTorus q ω) :
    fieldHom f hf (incl q ω t) = f t :=
  OreLocalization.universalHom_commutes (f : QTorus q ω →+* D) (fracUnits f hf) fun _ => rfl

omit [DecidableEq Λ] [UniqueSums Λ] in
/-- An injective homomorphism to a skew field of fractions maps the nonzero elements to units. -/
theorem isUnit_of_injective {Λ' : Type*} [AddCommGroup Λ'] [DecidableEq Λ'] [UniqueSums Λ']
    {ω' : Λ' →+ Λ' →+ ℤ} (f : QTorus q ω →ₐ[K] QField q ω') (hf : Function.Injective f)
    (s : nonZeroDivisors (QTorus q ω)) : IsUnit (f s) :=
  isUnit_iff_ne_zero.2 ((map_ne_zero_iff f hf).2 (nonZeroDivisors.coe_ne_zero s))

/-- Homomorphisms from the skew field to any ring are determined by the images of the
generators. -/
theorem hom_ext {φ ψ : QField q ω →ₐ[K] D}
    (h : ∀ v, φ (gen q ω v) = ψ (gen q ω v)) : φ = ψ := by
  have h1 : φ.comp (incl q ω) = ψ.comp (incl q ω) :=
    AlgHom.toLinearMap_injective ((QTorus.basis q ω).ext h)
  have hf : ∀ s : nonZeroDivisors (QTorus q ω), IsUnit (ψ.comp (incl q ω) s) := fun s =>
    (isUnit_of_injective (incl q ω) (incl_injective q ω) s).map ψ
  have e : ∀ χ : QField q ω →ₐ[K] D, χ.comp (incl q ω) = ψ.comp (incl q ω) →
      (χ : QField q ω →+* D) = (OreLocalization.universalHom
        ((ψ.comp (incl q ω) : QTorus q ω →ₐ[K] D) : QTorus q ω →+* D) (fracUnits _ hf)
          fun _ => rfl : OreLocalization (nonZeroDivisors (QTorus q ω)) (QTorus q ω) →+* D) :=
    fun χ hχ => OreLocalization.universalHom_unique _ _ _ _ fun r => DFunLike.congr_fun hχ r
  exact AlgHom.coe_ringHom_injective ((e φ h1).trans (e ψ rfl).symm)

/-! ### The mutated family generates a quantum torus -/

omit [IsDomain K] in
omit [UniqueSums Λ] in
/-- Multiplying `X_w` by factors `1 + c X_e` adds terms further along `e` only. -/
theorem repr_mul_factors {e : Λ} {κ : Λ →+ ℤ} (hκ : κ e = 1) (w : Λ) (c : ℕ → K) (n : ℕ) :
    ∃ t : QTorus q ω, (∀ (A : Type _) [Ring A] [Algebra K A] (f : QTorus q ω →ₐ[K] A)
      (u : ℤ → Aˣ), (∀ i : ℕ, (u i : A) = 1 + c i • f (QTorus.basis q ω e)) →
        f t = f (QTorus.basis q ω w) * shift u n) ∧
      (QTorus.basis q ω).repr t w = 1 ∧
      ∀ v, v ≠ w → (QTorus.basis q ω).repr t v ≠ 0 → κ w < κ v := by
  induction n with
  | zero =>
    refine ⟨QTorus.basis q ω w, fun A _ _ f u _ => by simp, by simp, fun v hv h => ?_⟩
    rw [Module.Basis.repr_self, Finsupp.single_apply, if_neg (Ne.symm hv)] at h
    exact absurd rfl h
  | succ n ih =>
    obtain ⟨t, h1, h2, h3⟩ := ih
    have key : ∀ v, (QTorus.basis q ω).repr (t * QTorus.basis q ω e) v ≠ 0 → κ w < κ v := by
      intro v hv
      rw [repr_mul (QTorus.isTorus q ω)] at hv
      obtain ⟨v', hv', hv⟩ := Finset.exists_ne_zero_of_sum_ne_zero hv
      obtain ⟨w', hw', hv⟩ := Finset.exists_ne_zero_of_sum_ne_zero hv
      have ew : w' = e := by
        by_contra hne
        refine Finsupp.mem_support_iff.1 hw' ?_
        rw [Module.Basis.repr_self, Finsupp.single_apply, if_neg (Ne.symm hne)]
      have ev : v' + w' = v := by
        by_contra hne; exact hv (if_neg hne)
      rw [← ev, ew, map_add, hκ]
      by_cases hvw : v' = w
      · rw [hvw]; omega
      · have := h3 v' hvw (Finsupp.mem_support_iff.1 hv'); omega
    refine ⟨t + c n • (t * QTorus.basis q ω e), fun A _ _ f u hu => ?_, ?_, fun v hv h => ?_⟩
    · rw [Nat.cast_succ, shift_add_one, Units.val_mul, ← mul_assoc, ← h1 A f u hu, hu, map_add,
        map_smul, map_mul, mul_add, mul_one, mul_smul_comm]
    · rw [map_add, map_smul, Finsupp.add_apply, Finsupp.smul_apply, h2]
      have : (QTorus.basis q ω).repr (t * QTorus.basis q ω e) w = 0 := by
        by_contra hne; exact lt_irrefl _ (key w hne)
      rw [this, smul_zero, add_zero]
    · by_cases h0 : (QTorus.basis q ω).repr t v = 0
      · refine key v fun h' => h ?_
        rw [map_add, map_smul, Finsupp.add_apply, Finsupp.smul_apply, h0, h', smul_zero, add_zero]
      · exact h3 v hv h0

/-- **The homomorphism to the mutated family is injective.** -/
theorem mutate_injective {ω' : Λ →+ Λ →+ ℤ} {e : Λ} {M : ℤ} {u : ℤ → (QField q ω)ˣ}
    (hu : Factors (q ^ M) (gen q ω e : QField q ω) u) {κ : Λ →+ ℤ} (hκ : κ e = 1) {h : Λ →+ Λ}
    (hh : Function.Injective h) (l : Λ →+ ℤ)
    (hY : IsTorus q ω' fun v => ((gen q ω (h v) * shift u (l v) : (QField q ω)ˣ) : QField q ω)) :
    Function.Injective (torusHom hY) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  by_contra hne
  let f := (QTorus.basis q ω').repr x
  have hf : f.support.Nonempty :=
    Finsupp.support_nonempty_iff.2 fun h0 => hne ((QTorus.basis q ω').repr.map_eq_zero_iff.1 h0)
  obtain ⟨v₀, hv₀, hmin⟩ := f.support.exists_min_image (fun v => κ (h v)) hf
  -- a common denominator
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ v ∈ f.support, 0 ≤ l v + N :=
    ⟨f.support.sup fun v => (l v).natAbs, fun v hv => by
      have := Finset.le_sup (f := fun v => (l v).natAbs) hv
      (try dsimp only at this); omega⟩
  let c : ℕ → K := fun i => (((q ^ M) ^ (2 * ((i : ℤ) + -N) + 1) : Kˣ) : K)
  choose t t1 t2 t3 using fun v => repr_mul_factors (q := q) (ω := ω) hκ (h v) c (l v + N).toNat
  have e1 : ∀ v ∈ f.support, incl q ω (t v)
      = (gen q ω (h v) * shift u (l v) : (QField q ω)ˣ) * ((shift u (-N))⁻¹ : (QField q ω)ˣ) :=
    fun v hv => by
      rw [t1 v _ (incl q ω) (fun i => u (i + -N)) fun i => hu _, Int.toNat_of_nonneg (hN v hv),
        ← gen_val, ← Units.val_mul, ← Units.val_mul, mul_assoc]
      congr 2
      have a := shift_add u (-N) (l v + N)
      rw [show -(N : ℤ) + (l v + N) = l v by ring] at a
      rw [← (hu.shift_comm (-N) (l v)).inv_left.eq, a, inv_mul_cancel_left]
  have e2 : ∑ v ∈ f.support, f v • t v = 0 := by
    refine incl_injective q ω ?_
    rw [map_sum, map_zero]
    calc _ = (∑ v ∈ f.support, f v • ((gen q ω (h v) * shift u (l v) : (QField q ω)ˣ)
          : QField q ω)) * ((shift u (-N))⁻¹ : (QField q ω)ˣ) := by
          rw [Finset.sum_mul]
          refine Finset.sum_congr rfl fun v hv => ?_
          rw [map_smul, e1 v hv, smul_mul_assoc]
      _ = 0 := by
          have : torusHom hY x = ∑ v ∈ f.support, f v
              • ((gen q ω (h v) * shift u (l v) : (QField q ω)ˣ) : QField q ω) := by
            conv_lhs => rw [← (QTorus.basis q ω').linearCombination_repr x,
              Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
            exact Finset.sum_congr rfl fun v _ => by rw [map_smul, torusHom_basis]
          rw [← this, hx, zero_mul]
  have e3 := congrArg (fun z => (QTorus.basis q ω).repr z (h v₀)) e2
  simp only [map_sum, map_smul, Finsupp.finset_sum_apply, Finsupp.smul_apply, map_zero,
    Finsupp.zero_apply] at e3
  rw [Finset.sum_eq_single_of_mem v₀ hv₀, t2, smul_eq_mul, mul_one] at e3
  · exact Finsupp.mem_support_iff.1 hv₀ e3
  · intro v hv hvv
    have h0 : (QTorus.basis q ω).repr (t v) (h v₀) = 0 := by
      by_contra hne'
      have := t3 v (h v₀) (fun he => hvv (hh he).symm) hne'
      exact absurd (hmin v hv) (not_le.2 this)
    rw [h0, smul_zero]

end Field

end MathlibExt.Cluster.QuantumTorusField
