import MathlibExt.Toric.DivisorSections

/-!
# Sections of a torus-invariant divisor over any commutative ring

Over a commutative ring `R` a toric variety is glued from the spectra of the rings `chart R S`. The
charts of the rays already contain everything outside codimension two. On the chart of a ray `ρ` the
divisor `D = ∑ a ρ • D_ρ` is principal: it is `a ρ` times the locus where the character of an
exponent `e` with `u ρ e = 1` vanishes. So a section of `O(D)` on that chart is a Laurent polynomial
`f` for which `f * χ ^ (a ρ • e)` is a function on the chart (`IsSectionOnRay`), and a global
section is a Laurent polynomial that is a section on the chart of every ray.

* `isSectionOnRay_iff`: this does not depend on `e`: it says `-a ρ ≤ u ρ m` for all exponents `m`;
* `relativeSectionsBasis`, `finrank_relativeSections`: **Cox–Little–Schenck, Proposition 4.3.3 and
  (7.1.4), over any commutative ring**: the characters in the polyhedron of `D` are a basis of the
  global sections, and the rank is the number of lattice points;
* `isGlobalSection_iff_relative`: over a factorial domain these are the rational functions `f` with
  `div f + D ≥ 0`.

The last statement needs more than a commutative ring: `div f` is defined through the local rings
at the primes of height one, which have to be discrete valuation rings, and a rational function
without poles has to be regular. Both follow here from unique factorisation in `R[M]`.

## References

* D. Cox, J. Little, H. Schenck, *Toric varieties*, Proposition 4.3.3 and (7.1.4).
  [cox-little-schenck2011]
-/

namespace MathlibExt.Toric

open AddMonoidAlgebra Finset

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [DecidableEq M]

/-- `f` is a section of `O(n • D_ρ)` on the chart of the ray `ρ`. -/
def IsSectionOnRay (u : ι → M →+ ℤ) (ρ : ι) (n : ℤ) (f : AddMonoidAlgebra R M) : Prop :=
  ∃ e, u ρ e = 1 ∧ f * character R (n • e) ∈ chart R (dualCone u {ρ})

/-- **The sections on the chart of a ray** are the Laurent polynomials whose exponents have value at
least `-n` on the ray, whichever local equation of the divisor is taken. -/
theorem isSectionOnRay_iff (u : ι → M →+ ℤ) {ρ : ι} (h : ∃ e, u ρ e = 1) (n : ℤ)
    (f : AddMonoidAlgebra R M) :
    IsSectionOnRay u ρ n f ↔ ∀ m ∈ f.coeff.support, -n ≤ u ρ m := by
  constructor
  · rintro ⟨e, he, hf⟩ m hm
    have h1 := hf _ (mem_support_mul_character (n := n • e) hm) ρ (mem_singleton_self ρ)
    rw [map_add, map_zsmul, he, smul_eq_mul, mul_one] at h1
    omega
  · obtain ⟨e, he⟩ := h
    refine fun hf => ⟨e, he, fun m hm τ hτ => ?_⟩
    obtain ⟨m', hm', rfl⟩ := exists_of_mem_support_mul_character hm
    have h1 := hf m' hm'
    rw [mem_singleton.1 hτ, map_add, map_zsmul, he, smul_eq_mul, mul_one]
    omega

omit [DecidableEq M] in
/-- The rays of a fan are primitive. -/
theorem Fan.exists_eq_one (Δ : Fan M ι) (ρ : ι) : ∃ e, Δ.u ρ e = 1 := by
  obtain ⟨σ, hσ, hρ⟩ := Δ.cover ρ
  exact (Δ.isCone σ hσ).primitive ρ hρ

/-- The global sections of `O(D)`, `D = ∑ a ρ • D_ρ`, over a commutative ring: the Laurent
polynomials that are sections on the chart of every ray. -/
def relativeSections (R : Type*) [CommRing R] (Δ : Fan M ι) (a : ι → ℤ) :
    Submodule R (AddMonoidAlgebra R M) where
  carrier := {f | ∀ ρ, IsSectionOnRay Δ.u ρ (a ρ) f}
  zero_mem' := fun ρ => (isSectionOnRay_iff _ (Δ.exists_eq_one ρ) _ _).2 (by simp)
  add_mem' := fun {f g} hf hg ρ => by
    have h := isSectionOnRay_iff (R := R) Δ.u (Δ.exists_eq_one ρ) (a ρ)
    refine (h _).2 fun m hm => ?_
    rcases Finset.mem_union.1 (Finsupp.support_add (g₁ := f.coeff) (g₂ := g.coeff) hm) with h1 | h1
    exacts [(h f).1 (hf ρ) m h1, (h g).1 (hg ρ) m h1]
  smul_mem' := fun c f hf ρ => by
    have h := isSectionOnRay_iff (R := R) Δ.u (Δ.exists_eq_one ρ) (a ρ)
    exact (h _).2 fun m hm => (h f).1 (hf ρ) m (Finsupp.support_smul (g := f.coeff) hm)

theorem mem_relativeSections {Δ : Fan M ι} {a : ι → ℤ} {f : AddMonoidAlgebra R M} :
    f ∈ relativeSections R Δ a ↔ ∀ m ∈ f.coeff.support, m ∈ latticePoints Δ a := by
  have h : ∀ ρ, IsSectionOnRay Δ.u ρ (a ρ) f ↔ _ := fun ρ =>
    isSectionOnRay_iff Δ.u (Δ.exists_eq_one ρ) (a ρ) f
  exact (forall_congr' h).trans ⟨fun k m hm ρ => k ρ m hm, fun k ρ m hm => k m hm ρ⟩

/-- **Cox–Little–Schenck, Proposition 4.3.3, over any commutative ring**: the characters in the
polyhedron of the divisor are a basis of the global sections. -/
noncomputable def relativeSectionsBasis (R : Type*) [CommRing R] (Δ : Fan M ι) (a : ι → ℤ) :
    Module.Basis (latticePoints Δ a) R (relativeSections R Δ a) :=
  have h : (relativeSections R Δ a).map (coeffLinearEquiv R).toLinearMap = Finsupp.supported R R (latticePoints Δ a) :=
    Submodule.ext fun f => by
      rw [Submodule.mem_map_equiv]
      exact mem_relativeSections
  ⟨((coeffLinearEquiv R).submoduleMap _).trans
    ((LinearEquiv.ofEq _ _ h).trans (Finsupp.supportedEquivFinsupp (latticePoints Δ a)))⟩

theorem relativeSectionsBasis_apply (Δ : Fan M ι) (a : ι → ℤ) (m : latticePoints Δ a) :
    (relativeSectionsBasis R Δ a m : AddMonoidAlgebra R M) = character R (m : M) := by
  apply coeff_injective
  change (((Finsupp.supportedEquivFinsupp (M := R) (R := R) (latticePoints Δ a)).symm
    (Finsupp.single m 1) : Finsupp.supported R R (latticePoints Δ a)) : M →₀ R) = _
  rw [Finsupp.supportedEquivFinsupp_symm_single]
  rfl

/-- **Cox–Little–Schenck, (7.1.4), over any commutative ring**: the rank of the module of global
sections is the number of lattice points of the polyhedron. Over the zero ring every module has
rank one, so `R` has to be nontrivial. -/
theorem finrank_relativeSections [Nontrivial R] (Δ : Fan M ι) (a : ι → ℤ) :
    Module.finrank R (relativeSections R Δ a) = Nat.card (latticePoints Δ a) :=
  Module.finrank_eq_nat_card_basis (relativeSectionsBasis R Δ a)

/-- **The Ehrhart count over any commutative ring**: the sections of `O(n D)` are counted by the
lattice points of the `n`-th dilate of the polyhedron. -/
theorem finrank_relativeSections_dilate [Nontrivial R] {F V : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] [AddCommGroup V] [Module F V] (Δ : Fan M ι) (a : ι → ℤ) (j : M →+ V)
    (U : ι → V →ₗ[F] F) (hU : ∀ ρ m, U ρ (j m) = Δ.u ρ m) {n : ℕ} (h0 : 0 < n)
    (hn : IsUnit (n : F)) :
    Module.finrank R (relativeSections R Δ (n • a))
      = Nat.card {m : M // ∃ x : V, (∀ ρ, -(a ρ : F) ≤ U ρ x) ∧ (n : F) • x = j m} := by
  rw [finrank_relativeSections, card_latticePoints_dilate Δ a j U hU h0 hn]

/-- **Over a factorial domain** the global sections are the rational functions `f` with
`div f + D ≥ 0` along every prime divisor of every chart. -/
theorem isGlobalSection_iff_relative [IsDomain R] [UniqueFactorizationMonoid R] [Module.Free ℤ M]
    [DecidableEq ι] (Δ : Fan M ι) (a : ι → ℤ) (f : FunctionField R M) :
    IsGlobalSection Δ a f ↔
      ∃ g ∈ relativeSections R Δ a, algebraMap _ (FunctionField R M) g = f := by
  rw [isGlobalSection_iff]
  exact exists_congr fun g => by rw [mem_relativeSections, and_comm]; rfl

end MathlibExt.Toric
