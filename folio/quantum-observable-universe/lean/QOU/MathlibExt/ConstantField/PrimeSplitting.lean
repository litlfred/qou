import QOU.MathlibExt.ConstantField.Constants
import QOU.MathlibExt.ConstantField.QuotientTensor
import QOU.MathlibExt.RiemannRoch.ChartIdeal
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.RingTheory.Ideal.Over
import Mathlib.RingTheory.Ideal.GoingUp
import Mathlib.FieldTheory.Perfect

/-!
# How a prime splits when the constants are extended

`R` is a commutative `k`-algebra, `R' = K ⊗ R`, and `p` a maximal ideal of `R` whose residue
field has finite degree `d` over `k`.

* If `K / k` is separable algebraic, `p` is unramified: the degrees over `K` of the residue
  fields of the primes over `p` add up to `d` (`sum_finrank_primesOver`).
* If `k` is finite and `[K : k] = r`, there are `gcd(d, r)` primes over `p`, each of degree
  `d / gcd(d, r)` (`ncard_primesOver`, `finrank_of_mem_primesOver`). The residue field of such a
  prime is a compositum of the extensions of degree `d` and `r`, so it has degree `lcm(d, r)`
  over `k`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open TensorProduct

namespace ConstExt

variable (k : Type*) [Field k] (K : Type*) [Field K] [Algebra k K]
  {R : Type*} [CommRing R] [Algebra k R]
  (R' : Type*) [CommRing R'] [Algebra k R'] [Algebra R R'] [Algebra K R'] [IsScalarTower k R R']
  [IsScalarTower k K R'] [Algebra.IsPushout k K R R']

section fibre

variable (p : Ideal R)

theorem span_image_eq : (Submodule.span K ((IsScalarTower.toAlgHom k R R').toLinearMap ''
    (p.restrictScalars k : Set R)) : Set R') = p.map (algebraMap R R') := by
  apply subset_antisymm
  · have : Submodule.span K ((IsScalarTower.toAlgHom k R R').toLinearMap ''
        (p.restrictScalars k : Set R)) ≤ (p.map (algebraMap R R')).restrictScalars K := by
      rw [Submodule.span_le]
      rintro _ ⟨a, ha, rfl⟩
      exact Ideal.mem_map_of_mem _ ha
    exact this
  · intro x hx
    refine Submodule.span_induction ?_ (zero_mem _) (fun _ _ _ _ h h' => add_mem h h') ?_ hx
    · rintro _ ⟨a, ha, rfl⟩
      exact Submodule.subset_span ⟨a, ha, rfl⟩
    · intro r' x _ hx
      refine (‹Algebra.IsPushout k K R R'›.out).inductionOn r' _ (by simp) (fun r => ?_)
        (fun c y hy => ?_) fun _ _ h h' => by rw [add_smul]; exact add_mem h h'
      · refine Submodule.span_induction ?_ (by simp) (fun _ _ _ _ h h' => ?_) (fun c y _ hy => ?_) hx
        · rintro _ ⟨a, ha, rfl⟩
          refine Submodule.subset_span ⟨r * a, p.mul_mem_left r ha, ?_⟩
          simp
        · rw [smul_add]; exact add_mem h h'
        · rw [smul_comm]; exact Submodule.smul_mem _ _ hy
      · rw [smul_assoc]; exact Submodule.smul_mem _ _ hy

/-- The fibre over `p` is `K ⊗ (R ⧸ p)`. -/
noncomputable def fibreEquiv : (R' ⧸ p.map (algebraMap R R')) ≃ₗ[K] K ⊗[k] (R ⧸ p) :=
  ((Submodule.Quotient.restrictScalarsEquiv K _).symm.trans
    (Submodule.quotEquivOfEq _ _ (SetLike.coe_injective (span_image_eq k K R' p).symm))).trans
    (quotEquiv (‹Algebra.IsPushout k K R R'›.out) (p.restrictScalars k))

theorem fibreEquiv_mk (r : R) : fibreEquiv k K R' p
    (Ideal.Quotient.mk _ (algebraMap R R' r)) = 1 ⊗ₜ Ideal.Quotient.mk p r :=
  quotEquiv_mk (‹Algebra.IsPushout k K R R'›.out) (p.restrictScalars k) r

instance : IsScalarTower k (R ⧸ p) (R' ⧸ p.map (algebraMap R R')) :=
  IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply k R (R ⧸ p), IsScalarTower.algebraMap_apply k R' (R' ⧸ _),
      IsScalarTower.algebraMap_apply k R R']
    rfl

instance fibre_isPushout : Algebra.IsPushout k K (R ⧸ p) (R' ⧸ p.map (algebraMap R R')) where
  out := by
    refine IsBaseChange.of_equiv (fibreEquiv k K R' p).symm fun x => ?_
    obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective x
    rw [LinearEquiv.symm_apply_eq]
    exact (fibreEquiv_mk k K R' p r).symm

theorem finrank_fibre : Module.finrank K (R' ⧸ p.map (algebraMap R R')) =
    Module.finrank k (R ⧸ p) := by
  rw [(fibreEquiv k K R' p).finrank_eq, Module.finrank_baseChange]

include k in
theorem finite_fibre [Module.Finite k (R ⧸ p)] : Module.Finite K (R' ⧸ p.map (algebraMap R R')) :=
  Module.Finite.equiv (fibreEquiv k K R' p).symm

theorem isReduced_fibre [Algebra.IsSeparable k K] [p.IsMaximal] :
    IsReduced (R' ⧸ p.map (algebraMap R R')) := by
  letI := Ideal.Quotient.field p
  haveI := isReduced_tensor k K (R ⧸ p)
  haveI : Algebra.IsPushout k (R ⧸ p) K (R' ⧸ p.map (algebraMap R R')) :=
    Algebra.IsPushout.symm inferInstance
  let e := Algebra.IsPushout.equiv k (R ⧸ p) K (R' ⧸ p.map (algebraMap R R'))
  exact isReduced_of_injective e.symm.toRingEquiv.toRingHom e.symm.injective

end fibre

section primes

include k K

variable (p : Ideal R) [hp : p.IsMaximal] [Algebra.IsAlgebraic k K]

theorem isMaximal_of_mem_primesOver {w : Ideal R'} (hw : w ∈ p.primesOver R') : w.IsMaximal := by
  haveI := hw.1
  haveI := hw.2
  haveI : Algebra.IsIntegral R R' := Algebra.IsPushout.isIntegral k R K R'
  refine Ideal.isMaximal_of_isIntegral_of_isMaximal_comap (R := R) w ?_
  rw [← Ideal.under_def, ← w.over_def p]; exact hp

/-- The primes over `p` are the maximal ideals of the fibre. -/
noncomputable def primesOverEquiv :
    MaximalSpectrum (R' ⧸ p.map (algebraMap R R')) ≃ p.primesOver R' := by
  refine Equiv.ofBijective (fun m => ⟨m.asIdeal.comap (Ideal.Quotient.mk _), ?_, ⟨?_⟩⟩)
    ⟨fun m m' h => ?_, fun ⟨w, hw⟩ => ?_⟩
  · haveI := m.isMaximal.isPrime; exact Ideal.IsPrime.comap _
  · haveI := m.isMaximal.isPrime
    refine hp.eq_of_le (Ideal.IsPrime.comap _).ne_top fun a ha => ?_
    rw [Ideal.mem_comap, Ideal.mem_comap, Ideal.Quotient.eq_zero_iff_mem.2
      (Ideal.mem_map_of_mem _ ha)]
    exact zero_mem _
  · exact MaximalSpectrum.ext (Ideal.comap_injective_of_surjective _ Ideal.Quotient.mk_surjective
      (congrArg Subtype.val h))
  · haveI := isMaximal_of_mem_primesOver k K R' p hw
    have hle : p.map (algebraMap R R') ≤ w := by
      rw [Ideal.map_le_iff_le_comap]
      exact le_of_eq hw.2.over
    have hc : (w.map (Ideal.Quotient.mk (p.map (algebraMap R R')))).comap (Ideal.Quotient.mk _) =
        w := by
      rw [Ideal.comap_map_of_surjective _ Ideal.Quotient.mk_surjective, ← RingHom.ker_eq_comap_bot,
        Ideal.mk_ker, sup_eq_left.2 hle]
    refine ⟨⟨w.map (Ideal.Quotient.mk _), ?_⟩, Subtype.ext hc⟩
    refine (Ideal.map_eq_top_or_isMaximal_of_surjective _ Ideal.Quotient.mk_surjective
      this).resolve_left fun h => ?_
    rw [h, Ideal.comap_top] at hc
    exact this.ne_top hc.symm

theorem finrank_primesOverEquiv (m : MaximalSpectrum (R' ⧸ p.map (algebraMap R R'))) :
    Module.finrank K (R' ⧸ (primesOverEquiv k K R' p m : Ideal R')) =
      Module.finrank K ((R' ⧸ p.map (algebraMap R R')) ⧸ m.asIdeal) := by
  let g : R' →ₐ[K] (R' ⧸ p.map (algebraMap R R')) ⧸ m.asIdeal :=
    (Ideal.Quotient.mkₐ K m.asIdeal).comp (Ideal.Quotient.mkₐ K _)
  have hg : Function.Surjective g :=
    (Ideal.Quotient.mkₐ_surjective K _).comp (Ideal.Quotient.mkₐ_surjective K _)
  have hk : (primesOverEquiv k K R' p m : Ideal R') = RingHom.ker g := by
    ext x
    rw [RingHom.mem_ker]
    exact (Ideal.Quotient.eq_zero_iff_mem (I := m.asIdeal)).symm
  rw [hk]
  exact (Ideal.quotientKerAlgEquivOfSurjective hg).toLinearEquiv.finrank_eq

variable [Module.Finite k (R ⧸ p)]

theorem finite_primesOver : Finite (p.primesOver R') := by
  haveI := finite_fibre k K R' p
  haveI : IsArtinianRing (R' ⧸ p.map (algebraMap R R')) := IsArtinianRing.of_finite K (R' ⧸ p.map (algebraMap R R'))
  exact Finite.of_equiv _ (primesOverEquiv k K R' p)

/-- **Constant field extensions are unramified**: the degrees of the primes over `p` add up to
the degree of `p`. -/
theorem sum_finrank_primesOver [Algebra.IsSeparable k K] [Fintype (p.primesOver R')] :
    ∑ w : p.primesOver R', Module.finrank K (R' ⧸ (w : Ideal R')) = Module.finrank k (R ⧸ p) := by
  haveI := finite_fibre k K R' p
  haveI : IsArtinianRing (R' ⧸ p.map (algebraMap R R')) := IsArtinianRing.of_finite K (R' ⧸ p.map (algebraMap R R'))
  haveI := isReduced_fibre k K R' p
  letI : Fintype (MaximalSpectrum (R' ⧸ p.map (algebraMap R R'))) := Fintype.ofFinite _
  rw [← finrank_fibre k K R' p, ← (primesOverEquiv k K R' p).sum_comp]
  simp_rw [finrank_primesOverEquiv]
  rw [← Module.finrank_pi_fintype]
  let e := IsArtinianRing.equivPi (R' ⧸ p.map (algebraMap R R'))
  exact (LinearEquiv.finrank_eq (R := K)
    { e with map_smul' := fun c x => rfl }).symm

end primes

section frobenius

variable {k}
variable {E L : Type*} [Field E] [Algebra k E] [Field L] [Algebra k L] [Fintype k]

/-- The `m`-th power of Frobenius is trivial on an extension of degree dividing `m`. -/
theorem frobenius_pow_eq [Finite E] {m : ℕ} (h : Module.finrank k E ∣ m) (x : E) :
    (FiniteField.frobeniusAlgHom k E ^ m) x = x := by
  rw [← FiniteField.orderOf_frobeniusAlgHom k E, orderOf_dvd_iff_pow_eq_one] at h
  rw [h]; rfl

theorem frobenius_pow_map (f : E →ₐ[k] L) (n : ℕ) (x : E) :
    (FiniteField.frobeniusAlgHom k L ^ n) (f x) =
      f ((FiniteField.frobeniusAlgHom k E ^ n) x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ, pow_succ]
    change (FiniteField.frobeniusAlgHom k L ^ n) (f x ^ _) = f _
    rw [← map_pow f, ih]; rfl

end frobenius

section finiteField

include k K

variable [Finite k] [FiniteDimensional k K] (p : Ideal R) [hp : p.IsMaximal]
  [Module.Finite k (R ⧸ p)]

/-- The residue field of a prime over `p` has degree `lcm(d, r)` over `k`. -/
theorem finrank_base_of_mem_primesOver {w : Ideal R'} (hw : w ∈ p.primesOver R') :
    Module.finrank k (R' ⧸ w) = (Module.finrank k (R ⧸ p)).lcm (Module.finrank k K) := by
  haveI := isMaximal_of_mem_primesOver k K R' p hw
  haveI := hw.2
  letI := Ideal.Quotient.field w
  letI := Ideal.Quotient.field p
  letI := Fintype.ofFinite k
  haveI : IsScalarTower k K (R' ⧸ w) := inferInstance
  haveI : IsScalarTower k (R ⧸ p) (R' ⧸ w) := inferInstance
  haveI : Module.Finite K (R' ⧸ w) := by
    have hle : p.map (algebraMap R R') ≤ w := by
      rw [Ideal.map_le_iff_le_comap]; exact le_of_eq hw.2.over
    haveI := finite_fibre k K R' p
    exact Module.Finite.of_surjective (Ideal.Quotient.factorₐ K hle).toLinearMap
      (Ideal.Quotient.factor_surjective hle)
  haveI : Module.Finite k (R' ⧸ w) := Module.Finite.trans K _
  haveI : Finite (R' ⧸ w) := Module.finite_of_finite k
  haveI : Finite (R ⧸ p) := Module.finite_of_finite k
  haveI : Finite K := Module.finite_of_finite k
  refine Nat.dvd_antisymm ?_ (Nat.lcm_dvd ⟨_, (Module.finrank_mul_finrank k (R ⧸ p) _).symm⟩
    ⟨_, (Module.finrank_mul_finrank k K _).symm⟩)
  rw [← FiniteField.orderOf_frobeniusAlgHom k (R' ⧸ w), orderOf_dvd_iff_pow_eq_one]
  set m := (Module.finrank k (R ⧸ p)).lcm (Module.finrank k K)
  have key : ((FiniteField.frobeniusAlgHom k (R' ⧸ w) ^ m).comp (Ideal.Quotient.mkₐ k w)) =
      Ideal.Quotient.mkₐ k w := by
    refine Algebra.IsPushout.algHom_ext (S := K) (R' := R) R' (AlgHom.ext fun r => ?_)
      (AlgHom.ext fun c => ?_)
    · change (FiniteField.frobeniusAlgHom k (R' ⧸ w) ^ m)
        (IsScalarTower.toAlgHom k (R ⧸ p) (R' ⧸ w) (Ideal.Quotient.mk p r)) =
          IsScalarTower.toAlgHom k (R ⧸ p) (R' ⧸ w) (Ideal.Quotient.mk p r)
      rw [frobenius_pow_map, frobenius_pow_eq (Nat.dvd_lcm_left _ _)]
    · change (FiniteField.frobeniusAlgHom k (R' ⧸ w) ^ m)
        (IsScalarTower.toAlgHom k K (R' ⧸ w) c) = IsScalarTower.toAlgHom k K (R' ⧸ w) c
      rw [frobenius_pow_map, frobenius_pow_eq (Nat.dvd_lcm_right _ _)]
  refine AlgHom.ext fun x => ?_
  obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective x
  exact AlgHom.congr_fun key y

/-- **Degrees after a constant field extension**: a prime over `p` has degree
`d / gcd(d, r)` over `K`. -/
theorem finrank_of_mem_primesOver {w : Ideal R'} (hw : w ∈ p.primesOver R') :
    Module.finrank K (R' ⧸ w) =
      Module.finrank k (R ⧸ p) / (Module.finrank k (R ⧸ p)).gcd (Module.finrank k K) := by
  haveI := isMaximal_of_mem_primesOver k K R' p hw
  letI := Ideal.Quotient.field w
  have h1 := finrank_base_of_mem_primesOver k K R' p hw
  rw [← Module.finrank_mul_finrank k K (R' ⧸ w)] at h1
  have hr : 0 < Module.finrank k K := Module.finrank_pos
  set d := Module.finrank k (R ⧸ p)
  have hg : 0 < d.gcd (Module.finrank k K) := Nat.gcd_pos_of_pos_right _ hr
  refine Nat.eq_div_of_mul_eq_left hg.ne' (Nat.eq_of_mul_eq_mul_left hr ?_)
  rw [← mul_assoc, h1, mul_comm, Nat.gcd_mul_lcm, mul_comm]

/-- **Splitting in a constant field extension**: over `p` there are `gcd(d, r)` primes. -/
theorem ncard_primesOver : (p.primesOver R').ncard =
    (Module.finrank k (R ⧸ p)).gcd (Module.finrank k K) := by
  haveI := finite_primesOver k K R' p
  letI := Fintype.ofFinite (p.primesOver R')
  letI := Ideal.Quotient.field p
  have h := sum_finrank_primesOver k K R' p
  rw [Finset.sum_congr rfl fun w _ => finrank_of_mem_primesOver k K R' p w.2, Finset.sum_const,
    Finset.card_univ, smul_eq_mul, ← Nat.card_eq_fintype_card] at h
  change Nat.card (p.primesOver R') = _
  have hd : 0 < Module.finrank k (R ⧸ p) := Module.finrank_pos
  set d := Module.finrank k (R ⧸ p)
  have hdvd := Nat.gcd_dvd_left d (Module.finrank k K)
  have hq : 0 < d / d.gcd (Module.finrank k K) :=
    Nat.div_pos (Nat.le_of_dvd hd hdvd) (Nat.gcd_pos_of_pos_left _ hd)
  refine Nat.eq_of_mul_eq_mul_right hq ?_
  rw [h, Nat.mul_div_cancel' hdvd]

end finiteField

end ConstExt
