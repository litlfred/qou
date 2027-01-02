import MathlibExt.Toric.ChartPrimeDivisors
import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Card
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Localization.NumDen

/-!
# Global sections of a torus-invariant divisor on a toric variety

A fan is given by the primitive functionals `u ρ : M → ℤ` of its rays and by the sets of rays that
span its cones. The rational functions on the toric variety are the elements of the fraction field
of `k[M]`. A prime divisor of the variety is a prime divisor of one of its affine charts, that is, a
prime of height one in the coordinate ring of a chart. For the divisor `D = ∑ a ρ • D_ρ`, a rational
function `f` is a global section of `O(D)` when `div f + D ≥ 0`: along every prime divisor of every
chart, its order is at least minus the coefficient of `D` (`IsGlobalSection`). The local rings at
these primes are discrete valuation rings (`exists_isParameter`), and the order is their valuation
(`orderGE_iff_valuation`).

* `isGlobalSection_iff`: **Cox–Little–Schenck, Proposition 4.3.3**: the global sections are the
  Laurent polynomials whose exponents lie in the polyhedron `{m | ∀ ρ, -a ρ ≤ u ρ m}`;
* `globalSectionsBasis`: the characters in the polyhedron are a basis of the global sections;
* `finrank_globalSections`, `finrank_globalSections_dilate`: **(7.1.4)**: the rank is the number of
  lattice points of the polyhedron, and for the multiple `n D` of its `n`-th dilate;
* `finrank_projectiveLine`: on the projective line, `O(n)` has `n + 1` sections.

The base ring `k` is a factorial domain: then the local rings at the primes of height one are
discrete valuation rings and a rational function without poles is regular. For any commutative ring
see `RelativeSections.lean`, where a section is defined on the charts of the rays. The
lattice may have any rank, and the fan need not be complete, simplicial or finite. That the cones
meet along common faces is not used.

## References

* D. Cox, J. Little, H. Schenck, *Toric varieties*, Proposition 4.3.3 and (7.1.4).
  [cox-little-schenck2011]
-/

namespace MathlibExt.Toric

open AddMonoidAlgebra Finset

/-- A fan: the primitive functionals of its rays, and the sets of rays that span a cone. -/
structure Fan (M ι : Type*) [AddCommGroup M] where
  /-- The functional of a ray. -/
  u : ι → M →+ ℤ
  /-- The sets of rays that span a cone of the fan. -/
  cones : Set (Finset ι)
  nonempty : cones.Nonempty
  cover : ∀ ρ, ∃ σ ∈ cones, ρ ∈ σ
  isCone : ∀ σ ∈ cones, IsCone u σ

variable {k M ι : Type*} [CommRing k] [IsDomain k] [AddCommGroup M] [Module.Free ℤ M]
  [DecidableEq M]

/-- The rational functions on a toric variety. -/
abbrev FunctionField (k M : Type*) [CommRing k] [AddCommGroup M] :=
  FractionRing (AddMonoidAlgebra k M)

omit [IsDomain k] [Module.Free ℤ M] in
theorem algebraMap_chart {S : AddSubmonoid M} (a : chart k S) :
    algebraMap (chart k S) (FunctionField k M) a
      = algebraMap (AddMonoidAlgebra k M) (FunctionField k M) a := rfl

instance faithfulSMul_chart (S : AddSubmonoid M) : FaithfulSMul (chart k S) (FunctionField k M) :=
  (faithfulSMul_iff_algebraMap_injective _ _).2 ((IsFractionRing.injective
    (AddMonoidAlgebra k M) (FunctionField k M)).comp Subtype.val_injective)

variable {u : ι → M →+ ℤ} {σ : Finset ι} [DecidableEq ι]

/-- **The rational functions of a chart** are those of the torus. -/
theorem isFractionRing_chart (hσ : IsCone u σ) :
    IsFractionRing (chart k (dualCone u σ)) (FunctionField k M) := by
  obtain ⟨w, hw⟩ := hσ.exists_pos
  have hinj := FaithfulSMul.algebraMap_injective (chart k (dualCone u σ)) (FunctionField k M)
  refine ⟨fun y => ?_, fun z => ?_, fun {x y} h => ⟨1, by rw [hinj h]⟩⟩
  · exact isUnit_iff_ne_zero.2 ((map_ne_zero_iff _ hinj).2 (nonZeroDivisors.coe_ne_zero y))
  · obtain ⟨⟨a, b⟩, e⟩ := IsLocalization.surj (nonZeroDivisors (AddMonoidAlgebra k M)) z
    obtain ⟨N, hN⟩ := exists_mul_character_mem hw a
    obtain ⟨N', hN'⟩ := exists_mul_character_mem hw (b : AddMonoidAlgebra k M)
    have ha : a * character k ((N + N') • w) ∈ chart k (dualCone u σ) := by
      rw [add_smul, ← character_mul, ← mul_assoc]
      exact mul_mem hN (character_mem_chart (nsmul_mem_dualCone hw N'))
    have hb : (b : AddMonoidAlgebra k M) * character k ((N + N') • w) ∈ chart k (dualCone u σ) := by
      rw [add_comm, add_smul, ← character_mul, ← mul_assoc]
      exact mul_mem hN' (character_mem_chart (nsmul_mem_dualCone hw N))
    refine ⟨(⟨_, ha⟩, ⟨⟨_, hb⟩, mem_nonZeroDivisors_of_ne_zero fun h => ?_⟩), ?_⟩
    · exact mul_ne_zero (nonZeroDivisors.coe_ne_zero b) (isUnit_character _).ne_zero
        (congrArg Subtype.val h)
    · simp only [algebraMap_chart, map_mul] at e ⊢
      rw [← mul_assoc, e]

/-- **The order of a Laurent polynomial along the divisor of a ray** is at least `n` exactly when
the functional of the ray is at least `n` on all its exponents. -/
theorem orderGE_rayIdeal (hσ : IsCone u σ) {ρ : ι} (hρ : ρ ∈ σ) (n : ℤ) (g : AddMonoidAlgebra k M) :
    OrderGE (rayIdeal k u σ hρ) n (algebraMap _ (FunctionField k M) g) ↔
      ∀ m ∈ g.coeff.support, n ≤ u ρ m := by
  obtain ⟨e, he, h1⟩ := hσ.exists_eq_one hρ
  have ht := (isParameter_rayIdeal (k := k) hσ hρ (e := ⟨e, he⟩) h1).isUniformizer
  rw [orderGE_iff ht]
  have hinj := IsFractionRing.injective (AddMonoidAlgebra k M) (FunctionField k M)
  constructor
  · rintro ⟨s, hs, a, i, j, hn, h⟩ m hm
    rw [algebraMap_chart, algebraMap_chart, ← map_mul] at h
    have h' : g * s * character k (i • e) = a * character k (j • e) := by
      rw [← character_pow, ← character_pow, mul_assoc]; exact hinj h
    obtain ⟨m₀, hm₀, hmin⟩ := exists_min_image _ (u ρ) ⟨m, hm⟩
    obtain ⟨m', hm', e'⟩ := exists_min_mul (u ρ) (d := u ρ m₀) (e := 0) hmin
      (fun m hm => s.2 m hm ρ hρ) ⟨m₀, hm₀, rfl⟩ ((not_mem_rayIdeal hρ).1 hs)
    have hm2 := mem_support_mul_character (n := i • e) hm'
    rw [h'] at hm2
    obtain ⟨b, hb, e2⟩ := exists_of_mem_support_mul_character hm2
    have h2 := a.2 b hb ρ hρ
    have h3 := hmin m hm
    have h4 := congrArg (u ρ) e2
    simp only [map_add, map_nsmul, h1, nsmul_eq_mul, mul_one] at h4
    omega
  · intro h
    obtain ⟨w, hw, hw'⟩ := hσ.face ρ hρ
    obtain ⟨N, hN⟩ := exists_shift u (σ.erase ρ)
      (fun τ hτ => hw' τ (mem_of_mem_erase hτ) (ne_of_mem_erase hτ)) (g.coeff.support.image (· - n • e))
    have hwS : N • w ∈ dualCone u σ := by
      refine AddSubmonoid.nsmul_mem _ (mem_dualCone.2 fun τ hτ => ?_) N
      by_cases h : τ = ρ
      · rw [h, hw]
      · exact (hw' τ hτ h).le
    have ha : g * character k (-(n • e) + N • w) ∈ chart k (dualCone u σ) := by
      intro m hm τ hτ
      obtain ⟨m', hm', rfl⟩ := exists_of_mem_support_mul_character hm
      by_cases h' : τ = ρ
      · subst h'
        have := h m' hm'
        simp only [map_add, map_neg, map_nsmul, map_zsmul, hw, h1, smul_zero, smul_eq_mul]
        omega
      · have := hN _ (mem_image_of_mem _ hm') τ (mem_erase.2 ⟨h', hτ⟩)
        rwa [sub_eq_add_neg, add_assoc] at this
    refine ⟨chartCharacter k ⟨N • w, hwS⟩, ?_, ⟨_, ha⟩, (-n).toNat, n.toNat, by omega, ?_⟩
    · rw [chartCharacter_mem_rayIdeal]; simp [hw]
    · rw [algebraMap_chart, algebraMap_chart, ← map_mul]
      change algebraMap _ _ (g * (character k (N • w) * character k e ^ (-n).toNat))
        = algebraMap _ _ (g * character k (-(n • e) + N • w) * character k e ^ n.toNat)
      rw [character_pow, character_pow, mul_assoc, character_mul, character_mul]
      have h2 : n • e = n.toNat • e - (-n).toNat • e := by
        rw [← natCast_zsmul, ← natCast_zsmul, ← sub_smul]; congr 1; omega
      rw [h2]
      congr 3; abel

/-- `f` is a global section of `O(D)` for `D = ∑ a ρ • D_ρ`: along every prime divisor of every
chart, its order is at least minus the coefficient of `D`, which is `a ρ` on `D_ρ` and `0` on the
prime divisors that meet the torus. -/
def IsGlobalSection (Δ : Fan M ι) (a : ι → ℤ) (f : FunctionField k M) : Prop :=
  ∀ σ ∈ Δ.cones, ∀ P : Ideal (chart k (dualCone Δ.u σ)), P.IsPrime → P.height = 1 →
    (∀ (ρ : ι) (hρ : ρ ∈ σ), P = rayIdeal k Δ.u σ hρ → OrderGE P (-a ρ) f) ∧
      ((∀ (ρ : ι) (hρ : ρ ∈ σ), P ≠ rayIdeal k Δ.u σ hρ) → OrderGE P 0 f)

variable [UniqueFactorizationMonoid k]

/-- **Cox–Little–Schenck, Proposition 4.3.3**: the global sections of `O(D)` are the Laurent
polynomials with exponents in the polyhedron of `D`. -/
theorem isGlobalSection_iff (Δ : Fan M ι) (a : ι → ℤ) (f : FunctionField k M) :
    IsGlobalSection Δ a f ↔ ∃ g : AddMonoidAlgebra k M,
      algebraMap _ (FunctionField k M) g = f ∧ ∀ m ∈ g.coeff.support, ∀ ρ, -a ρ ≤ Δ.u ρ m := by
  have hufd : UniqueFactorizationMonoid (AddMonoidAlgebra k M) :=
    uniqueFactorizationMonoid_addMonoidAlgebra
  have hinj := IsFractionRing.injective (AddMonoidAlgebra k M) (FunctionField k M)
  constructor
  · intro h
    obtain ⟨g, rfl⟩ : ∃ g, algebraMap (AddMonoidAlgebra k M) (FunctionField k M) g = f := by
      obtain ⟨σ, hσ⟩ := Δ.nonempty
      have hc := Δ.isCone σ hσ
      obtain ⟨w, hw⟩ := hc.exists_pos
      set x := IsFractionRing.num (AddMonoidAlgebra k M) f
      set y := IsFractionRing.den (AddMonoidAlgebra k M) f
      have hxy : f * algebraMap _ _ (y : AddMonoidAlgebra k M) = algebraMap _ _ x :=
        IsFractionRing.num_mul_den_eq_num_iff_eq.2 rfl
      have hu : IsUnit (y : AddMonoidAlgebra k M) := by
        by_contra hy
        obtain ⟨q, hq, hqy⟩ := WfDvdMonoid.exists_irreducible_factor hy
          (nonZeroDivisors.coe_ne_zero y)
        obtain ⟨N, hN⟩ := exists_mul_character_mem hw q
        let p : chart k (dualCone Δ.u σ) := ⟨_, hN⟩
        have hp : Prime (p : AddMonoidAlgebra k M) :=
          (associated_mul_unit_right q _ (isUnit_character _)).prime hq.prime
        have hpy : (p : AddMonoidAlgebra k M) ∣ y := (isUnit_character _).mul_right_dvd.2 hqy
        have hP := isPrime_torusIdeal (dualCone Δ.u σ) hp
        have hpar := isParameter_torusIdeal hc hp
        obtain ⟨s, hs, b, e⟩ := (orderGE_zero_iff hpar.isUniformizer f).1
          ((h σ hσ _ hP hpar.height_eq_one).2 fun ρ hρ hE => by
            obtain ⟨e, he, h1⟩ := hc.exists_eq_one hρ
            refine chartCharacter_not_mem_torusIdeal hp (⟨e, he⟩ : dualCone Δ.u σ) ?_
            rw [hE, chartCharacter_mem_rayIdeal]
            simp only [h1]; omega)
        rw [algebraMap_chart, algebraMap_chart] at e
        have e2 : x * (s : AddMonoidAlgebra k M) = y * b := by
          apply hinj
          rw [map_mul, map_mul, ← hxy, ← e]; ring
        have h3 : (p : AddMonoidAlgebra k M) ∣ x :=
          (hp.dvd_or_dvd (e2 ▸ hpy.mul_right _)).resolve_right fun k => hs (mem_torusIdeal.2 k)
        exact hp.not_unit (IsFractionRing.num_den_reduced (AddMonoidAlgebra k M) f h3 hpy)
      obtain ⟨z, hz⟩ := hu.exists_right_inv
      refine ⟨x * z, ?_⟩
      rw [map_mul, ← hxy, mul_assoc, ← map_mul, hz, map_one, mul_one]
    refine ⟨g, rfl, fun m hm ρ => ?_⟩
    obtain ⟨σ, hσ, hρ⟩ := Δ.cover ρ
    have hc := Δ.isCone σ hσ
    exact (orderGE_rayIdeal hc hρ _ g).1 ((h σ hσ _ (isPrime_rayIdeal hρ)
      (height_rayIdeal hc hρ)).1 ρ hρ rfl) m hm
  · rintro ⟨g, rfl, hg⟩ σ hσ P hP h1
    have hc := Δ.isCone σ hσ
    refine ⟨?_, fun hne => ?_⟩
    · rintro ρ hρ rfl
      exact (orderGE_rayIdeal hc hρ _ g).2 fun m hm => hg m hm ρ
    · obtain ⟨t, ht⟩ := exists_isParameter hc P h1
      have hno := (eq_rayIdeal_or hc P h1).resolve_left fun ⟨ρ, hρ, e⟩ => hne ρ hρ e
      obtain ⟨w, hw⟩ := hc.exists_pos
      obtain ⟨N, hN⟩ := exists_mul_character_mem hw g
      refine (orderGE_zero_iff ht.isUniformizer _).2
        ⟨chartCharacter k ⟨N • w, nsmul_mem_dualCone hw N⟩, hno _, ⟨_, hN⟩, ?_⟩
      rw [algebraMap_chart, algebraMap_chart, ← map_mul]; rfl

/-- The module of global sections of `O(D)`. -/
def globalSections (k : Type*) [CommRing k] [IsDomain k] [UniqueFactorizationMonoid k]
    (Δ : Fan M ι) (a : ι → ℤ) : Submodule k (FunctionField k M) where
  carrier := {f | IsGlobalSection Δ a f}
  zero_mem' := (isGlobalSection_iff Δ a 0).2 ⟨0, map_zero _, by simp⟩
  add_mem' := fun {f f'} hf hf' => by
    obtain ⟨g, rfl, h⟩ := (isGlobalSection_iff Δ a f).1 hf
    obtain ⟨g', rfl, h'⟩ := (isGlobalSection_iff Δ a f').1 hf'
    refine (isGlobalSection_iff Δ a _).2 ⟨g + g', map_add _ _ _, fun m hm => ?_⟩
    rcases Finset.mem_union.1 (Finsupp.support_add (g₁ := g.coeff) (g₂ := g'.coeff) hm) with h1 | h1
    exacts [h m h1, h' m h1]
  smul_mem' := fun c f hf => by
    obtain ⟨g, rfl, h⟩ := (isGlobalSection_iff Δ a f).1 hf
    refine (isGlobalSection_iff Δ a _).2 ⟨c • g, ?_, fun m hm => h m (Finsupp.support_smul (g := g.coeff) hm)⟩
    exact map_smul (IsScalarTower.toAlgHom k (AddMonoidAlgebra k M) (FunctionField k M)) c g

theorem mem_globalSections {Δ : Fan M ι} {a : ι → ℤ} {f : FunctionField k M} :
    f ∈ globalSections k Δ a ↔ IsGlobalSection Δ a f := Iff.rfl

/-- The lattice points of the polyhedron of the divisor `∑ a ρ • D_ρ`. -/
def latticePoints (Δ : Fan M ι) (a : ι → ℤ) : Set M := {m | ∀ ρ, -a ρ ≤ Δ.u ρ m}

/-- **The characters in the polyhedron are a basis of the global sections.** -/
noncomputable def globalSectionsBasis (k : Type*) [CommRing k] [IsDomain k]
    [UniqueFactorizationMonoid k] (Δ : Fan M ι) (a : ι → ℤ) :
    Module.Basis (latticePoints Δ a) k (globalSections k Δ a) := by
  let φ := (IsScalarTower.toAlgHom k (AddMonoidAlgebra k M) (FunctionField k M)).toLinearMap
  let v : latticePoints Δ a → globalSections k Δ a := fun m =>
    ⟨φ (character k (m : M)), (isGlobalSection_iff Δ a _).2
      ⟨_, rfl, fun n hn => by rw [eq_of_mem_support_character hn]; exact m.2⟩⟩
  refine Module.Basis.mk (v := v) ?_ ?_
  · refine LinearIndependent.of_comp (globalSections k Δ a).subtype ?_
    have h1 : LinearIndependent k fun m : M => character k m := by
      have h := (Finsupp.basisSingleOne (R := k) (ι := M)).linearIndependent
      rw [Finsupp.coe_basisSingleOne] at h
      exact LinearIndependent.of_comp (AddMonoidAlgebra.coeffLinearEquiv k).toLinearMap h
    exact (h1.comp ((↑) : latticePoints Δ a → M) Subtype.val_injective).map' φ
      (LinearMap.ker_eq_bot.2 (IsFractionRing.injective _ _))
  · rintro ⟨f, hf⟩ -
    obtain ⟨g, rfl, h⟩ := (isGlobalSection_iff Δ a f).1 hf
    have : (⟨_, hf⟩ : globalSections k Δ a) = ∑ m ∈ g.coeff.support.attach, g.coeff m • v ⟨m, h m m.2⟩ := by
      apply Subtype.ext
      rw [AddSubmonoidClass.coe_finset_sum]
      refine Eq.trans ?_ (sum_attach g.coeff.support fun m => g.coeff m • φ (character k m)).symm
      simp only [← map_smul, ← map_sum]
      refine congrArg φ ?_
      conv_lhs => rw [← AddMonoidAlgebra.sum_coeff_single g]
      refine sum_congr rfl fun m _ => ?_
      simp [character]
    rw [this]
    exact Submodule.sum_mem _ fun m _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)

/-- **Cox–Little–Schenck, (7.1.4)**: the rank of the module of global sections is the number of
lattice points of the polyhedron. -/
theorem finrank_globalSections (Δ : Fan M ι) (a : ι → ℤ) :
    Module.finrank k (globalSections k Δ a) = Nat.card (latticePoints Δ a) :=
  Module.finrank_eq_nat_card_basis (globalSectionsBasis k Δ a)

omit [Module.Free ℤ M] [DecidableEq M] [DecidableEq ι] in
/-- The polyhedron of the multiple `n D` is the `n`-th dilate of the polyhedron of `D`. -/
theorem card_latticePoints_dilate {F V : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] [AddCommGroup V] [Module F V] (Δ : Fan M ι) (a : ι → ℤ) (j : M →+ V)
    (U : ι → V →ₗ[F] F) (hU : ∀ ρ m, U ρ (j m) = Δ.u ρ m) {n : ℕ} (h0 : 0 < n)
    (hn : IsUnit (n : F)) :
    Nat.card (latticePoints Δ (n • a))
      = Nat.card {m : M // ∃ x : V, (∀ ρ, -(a ρ : F) ≤ U ρ x) ∧ (n : F) • x = j m} := by
  refine Nat.card_congr (Equiv.subtypeEquivRight fun m => ?_)
  have hpos : (0 : F) < n := Nat.cast_pos.2 h0
  obtain ⟨d, hd⟩ := hn.exists_right_inv
  have key : ∀ ρ, -(n • a) ρ ≤ Δ.u ρ m ↔ (n : F) * -(a ρ : F) ≤ U ρ (j m) := fun ρ => by
    rw [hU, ← Int.cast_natCast (R := F) n, ← Int.cast_neg, ← Int.cast_mul, Int.cast_le]
    simp
  change (∀ ρ, -(n • a) ρ ≤ Δ.u ρ m) ↔ _
  simp only [key]
  constructor
  · refine fun h => ⟨d • j m, fun ρ => ?_, by rw [smul_smul, hd, one_smul]⟩
    refine le_of_mul_le_mul_left ((h ρ).trans_eq ?_) hpos
    rw [map_smul, smul_eq_mul, ← mul_assoc, hd, one_mul]
  · rintro ⟨x, hx, e⟩ ρ
    rw [← e, map_smul, smul_eq_mul]
    exact mul_le_mul_of_nonneg_left (hx ρ) hpos.le

/-- **The Ehrhart count**: the sections of `O(n D)` are counted by the lattice points of the `n`-th
dilate of the polyhedron `P = {x | ∀ ρ, -a ρ ≤ U ρ x}`, in any extension `V` of the lattice to an
ordered ring in which `n` is a unit, for example `ℝ`. -/
theorem finrank_globalSections_dilate {F V : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] [AddCommGroup V] [Module F V] (Δ : Fan M ι) (a : ι → ℤ) (j : M →+ V)
    (U : ι → V →ₗ[F] F) (hU : ∀ ρ m, U ρ (j m) = Δ.u ρ m) {n : ℕ} (h0 : 0 < n)
    (hn : IsUnit (n : F)) :
    Module.finrank k (globalSections k Δ (n • a))
      = Nat.card {m : M // ∃ x : V, (∀ ρ, -(a ρ : F) ≤ U ρ x) ∧ (n : F) • x = j m} := by
  rw [finrank_globalSections, card_latticePoints_dilate Δ a j U hU h0 hn]

/-! ## The projective line -/

/-- The fan of the projective line: the two rays of `ℤ`, and a cone for each. -/
def projectiveLine : Fan ℤ Bool where
  u := fun b => bif b then AddMonoidHom.id ℤ else -AddMonoidHom.id ℤ
  cones := {{true}, {false}}
  nonempty := ⟨{true}, by simp⟩
  cover := fun b => ⟨{b}, by cases b <;> simp, by simp⟩
  isCone := by
    have h : ∀ b : Bool, IsCone (fun b => bif b then AddMonoidHom.id ℤ else -AddMonoidHom.id ℤ)
        ({b} : Finset Bool) := fun b =>
      ⟨fun ρ _ => ⟨bif ρ then 1 else -1, by cases ρ <;> simp⟩,
        fun ρ hρ => ⟨0, map_zero _, fun τ hτ hne => absurd
          ((mem_singleton.1 hτ).trans (mem_singleton.1 hρ).symm) hne⟩⟩
    rintro σ (rfl | rfl) <;> exact h _

/-- On the projective line, `O(n)` has `n + 1` independent sections. -/
theorem finrank_projectiveLine (n : ℕ) :
    Module.finrank k (globalSections k projectiveLine fun b => bif b then 0 else (n : ℤ))
      = n + 1 := by
  rw [finrank_globalSections]
  have : latticePoints projectiveLine (fun b => bif b then 0 else (n : ℤ)) = Set.Icc (0 : ℤ) n := by
    ext m
    simp [latticePoints, projectiveLine, and_comm]
  rw [this, ← Finset.coe_Icc, Nat.card_coe_set_eq, Set.ncard_coe_finset, Int.card_Icc]
  omega

end MathlibExt.Toric
