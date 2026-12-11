import Leitner2005.Thesis.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.CharP.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.LinearAlgebra.Basis.Fin

/-!
# Errata of the 2005 thesis, formalised

Lean statements of the corrected claims of the errata in the folio's errata list
(`folio/leitner2005-formal-groups/errata/errata-list.md`) that carry mathematics. Each
declaration names its erratum. Typographical errata and corrected cross-references are not
formalised. Errata formalised elsewhere: E2.8 (`PoissonAlgebra.skewedBracket_cohomologous`),
E3.7 (`GroebnerShirshov.lie_isGrobnerShirshovBasis`), E3.9 (`zero_not_isStrictlyNoncommutative`),
E5.1 (`FormalGroup.distPowCoeff_mul_factorial_pow`), E7.4 (`FormalGroup.padicValNat_distPowCoeff`).

* E2.6, Def. 2.1.5: first order data exists **iff** `λ c = 0 → q c = 0`
  (`exists_isWeakDeformationData_iff`); the thesis's example `B = k[[λ]] ⊕ k` has none
  (`E26.not_exists_isWeakDeformationData`).
* E2.7, Rmk. 2.2.1.2: the corrected three-line sum (`kks_three_line_sum`) and the Leibniz rule it
  gives (`leibniz_of_skew_cocycle`).
* E5.9, Rmk. 5.2.3: the overlap S-polynomial `S₂` and its second line (`sPoly_S2_expand`).
* E6.8, Rmk. 6.2.1: both `p` and `p!` vanish in characteristic `p` (`E68_coeffs_vanish`).
* E6.28, Ex. 6.3.4: the two matrices printed for `𝔤_c` have determinants `(1+x)²` and
  `(1+x)⁻²` (`E628_det_first`, `E628_det_second`), and `(1+x)² ≠ 1` in `k[[x]]`
  (`E628_one_add_X_sq_ne_one`).
* E6.29, Rmk. 6.3.5: an anti-homomorphism swaps the arguments of the commutator
  (`antiHom_commutator`): change of ordering is *anti*-skew-Poisson.
* E6.30, Ex. 6.3.6: the `(1,1)` entry of a product in `SL₂` (`E630_entry`).

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, hdl:10150/193802.
-/

namespace Leitner2005.Thesis

/-! ### E2.6: well-definedness of the first order data (Def. 2.1.5) -/

section E26

variable {k : Type*} [CommRing k] {A : Type*} [CommRing A] [Algebra k A]
  {B : Type*} [Ring B] [Algebra k B] [Algebra (PowerSeries k) B]
  {I : Type*} {𝒜 : Module.Basis I k A} (W : WeakFormalDeformation A B 𝒜)

local notation "λₛ" => (PowerSeries.X : PowerSeries k)

/-- The commutator `ι(a₁)ι(a₂) − ι(a₂)ι(a₁)` lies in `λB`, because `A` is commutative. -/
theorem WeakFormalDeformation.exists_comm_eq_smul (a₁ a₂ : A) :
    ∃ c : B, W.ι a₁ * W.ι a₂ - W.ι a₂ * W.ι a₁ = λₛ • c :=
  (W.ker_q _).1 (by rw [map_sub, map_mul, map_mul, W.q_ι, W.q_ι, mul_comm, sub_self])

/-- Under the hypothesis of the settlement of E2.6, `q(λ⁻¹ ·)` is single-valued. -/
theorem WeakFormalDeformation.q_eq_of_smul_eq
    (htors : ∀ c : B, λₛ • c = 0 → W.q c = 0) {c c' : B} (h : λₛ • c = λₛ • c') :
    W.q c = W.q c' := by
  have h0 : λₛ • (c - c') = 0 := by rw [smul_sub, h, sub_self]
  have := htors _ h0
  rwa [map_sub, sub_eq_zero] at this

/-- **Erratum E2.6 (Def. 2.1.5), corrected.** A weak formal deformation has first order data if
and only if every `λ`-torsion element of `B` lies in the kernel of `q`, that is (by
`W.ker_q`) iff `λ c = 0` implies `c ∈ λB`. This is the hypothesis adopted by the settlement of
E2.6; it holds in particular when `B` has no `λ`-torsion. -/
theorem exists_isWeakDeformationData_iff [IsScalarTower k (PowerSeries k) B] :
    (∃ π : A →ₗ[k] A →ₗ[k] A, IsWeakDeformationData W π) ↔
      ∀ c : B, λₛ • c = 0 → W.q c = 0 := by
  classical
  constructor
  · rintro ⟨π, hπ⟩ c hc
    have := hπ 0 0 c (by rw [hc]; simp)
    rw [this]; simp
  · intro htors
    -- the data, defined by a choice of `c`; it is independent of the choice
    let f : A → A → A := fun a₁ a₂ => W.q (W.exists_comm_eq_smul a₁ a₂).choose
    have hf : ∀ a₁ a₂ c, W.ι a₁ * W.ι a₂ - W.ι a₂ * W.ι a₁ = λₛ • c → f a₁ a₂ = W.q c :=
      fun a₁ a₂ c hc => W.q_eq_of_smul_eq htors
        ((W.exists_comm_eq_smul a₁ a₂).choose_spec.symm.trans hc)
    have hspec : ∀ a₁ a₂, W.ι a₁ * W.ι a₂ - W.ι a₂ * W.ι a₁ =
        λₛ • (W.exists_comm_eq_smul a₁ a₂).choose :=
      fun a₁ a₂ => (W.exists_comm_eq_smul a₁ a₂).choose_spec
    have hsmulc : ∀ (r : k) (c : B), λₛ • (r • c) = r • (λₛ • c) := by
      intro r c
      rw [← algebraMap_smul (PowerSeries k) r c, ← algebraMap_smul (PowerSeries k) r (λₛ • c),
        smul_smul, smul_smul, mul_comm]
    refine ⟨LinearMap.mk₂ k f ?_ ?_ ?_ ?_, fun a₁ a₂ c hc => (hf a₁ a₂ c hc).symm⟩
    · intro a a' b
      rw [hf (a + a') b ((W.exists_comm_eq_smul a b).choose +
        (W.exists_comm_eq_smul a' b).choose), map_add]
      rw [smul_add, ← hspec, ← hspec, map_add, add_mul, mul_add]; abel
    · intro r a b
      rw [hf (r • a) b (r • (W.exists_comm_eq_smul a b).choose), map_smul]
      rw [hsmulc, ← hspec, map_smul, smul_mul_assoc, mul_smul_comm, smul_sub]
    · intro a b b'
      rw [hf a (b + b') ((W.exists_comm_eq_smul a b).choose +
        (W.exists_comm_eq_smul a b').choose), map_add]
      rw [smul_add, ← hspec, ← hspec, map_add, add_mul, mul_add]; abel
    · intro r a b
      rw [hf a (r • b) (r • (W.exists_comm_eq_smul a b).choose), map_smul]
      rw [hsmulc, ← hspec, map_smul, smul_mul_assoc, mul_smul_comm, smul_sub]

/-- If `B` has no `λ`-torsion, first order data exists. -/
theorem exists_isWeakDeformationData_of_noTorsion [IsScalarTower k (PowerSeries k) B]
    (h : ∀ c : B, λₛ • c = 0 → c = 0) : ∃ π : A →ₗ[k] A →ₗ[k] A, IsWeakDeformationData W π :=
  (exists_isWeakDeformationData_iff W).2 fun c hc => by rw [h c hc, map_zero]

end E26

/-! ### E2.6: the counterexample `B = k[[λ]] ⊕ k` -/

namespace E26

variable (k : Type*) [CommRing k]

/-- `k` as a `k[[λ]]`-algebra through the constant coefficient: `λ` acts by `0`. -/
noncomputable abbrev algPS : Algebra (PowerSeries k) k :=
  (PowerSeries.constantCoeff (R := k)).toAlgebra

attribute [local instance] algPS

instance : IsScalarTower k (PowerSeries k) k :=
  IsScalarTower.of_algebraMap_eq fun r => by
    change r = PowerSeries.constantCoeff (R := k) (algebraMap k (PowerSeries k) r)
    rw [PowerSeries.algebraMap_eq, PowerSeries.constantCoeff_C]

/-- The quotient map `q : k[[λ]] ⊕ k → k × k`, `(f, a) ↦ (f(0), a)`. -/
noncomputable def q : (PowerSeries k × k) →ₐ[k] (k × k) :=
  (IsScalarTower.toAlgHom k (PowerSeries k) k).prodMap (AlgHom.id k k)

/-- The lift `ι : k × k → k[[λ]] ⊕ k`, `(x, y) ↦ (x, y)`. -/
noncomputable def ι : (k × k) →ₗ[k] (PowerSeries k × k) :=
  (Algebra.linearMap k (PowerSeries k)).prodMap LinearMap.id

theorem smul_def' (f : PowerSeries k) (b : PowerSeries k × k) :
    f • b = (f * b.1, PowerSeries.constantCoeff (R := k) f * b.2) := rfl

/-- The weak formal deformation of erratum E2.6. -/
noncomputable def W : WeakFormalDeformation (k × k) (PowerSeries k × k)
    (Module.Basis.finTwoProd k) where
  q := q k
  q_surjective := fun ⟨x, y⟩ => ⟨(PowerSeries.C x, y), by
    simp [q, AlgHom.prodMap, RingHom.algebraMap_toAlgebra]⟩
  ker_q := by
    rintro ⟨f, a⟩
    constructor
    · intro h
      have h1 : PowerSeries.constantCoeff (R := k) f = 0 := congrArg Prod.fst h
      have h2 : a = 0 := congrArg Prod.snd h
      obtain ⟨g, hg⟩ := PowerSeries.X_dvd_iff.2 h1
      refine ⟨(g, 0), ?_⟩
      rw [smul_def']; simp [hg, h2]
    · rintro ⟨c, hc⟩
      rw [hc, smul_def']
      simp [q, AlgHom.prodMap, RingHom.algebraMap_toAlgebra]
  ι := ι k
  span_eq_top := by
    rw [eq_top_iff]
    rintro ⟨f, a⟩ -
    have hr : (Set.range fun i => ι k (Module.Basis.finTwoProd k i)) =
        {((1 : PowerSeries k), (0 : k)), ((0 : PowerSeries k), (1 : k))} := by
      ext x; simp [ι, Fin.exists_fin_two, eq_comm]
    letI : Module (PowerSeries k) (PowerSeries k × k) := Algebra.toModule
    rw [hr, Submodule.mem_span_pair]
    refine ⟨f, PowerSeries.C a, ?_⟩
    ext <;> simp [Algebra.smul_def, RingHom.algebraMap_toAlgebra]
  q_ι := by
    rintro ⟨x, y⟩
    simp [q, ι, AlgHom.prodMap, RingHom.algebraMap_toAlgebra]

/-- **Erratum E2.6, the example.** For `B = k[[λ]] ⊕ k`, `A = k × k`, the element
`c = (0, 1)` has `λ c = 0 = λ · 0` but `q c = a₂ ≠ 0`, so the first order data of
Def. 2.1.5 as printed is not well defined, and no first order data exists. -/
theorem not_exists_isWeakDeformationData [Nontrivial k] :
    ¬ ∃ π : (k × k) →ₗ[k] (k × k) →ₗ[k] (k × k), IsWeakDeformationData (W k) π := by
  rw [exists_isWeakDeformationData_iff]
  intro h
  have h0 := h ((0 : PowerSeries k), (1 : k)) (by rw [smul_def']; simp)
  have : (1 : k) = 0 := congrArg Prod.snd h0
  exact one_ne_zero this

end E26

/-! ### E2.7: the three-line computation of Remark 2.2.1.2 -/

section E27

variable {k : Type*} [CommRing k] {A : Type*} [CommRing A] [Algebra k A]

/-- The Hochschild coboundary of a 2-cochain, (2.1.3.1) with erratum E2.2:
`δ φ(a, b, c) = a φ(b, c) − φ(ab, c) + φ(a, bc) − φ(a, b) c`. -/
def hochschildDelta₂ (φ : A →ₗ[k] A →ₗ[k] A) (a b c : A) : A :=
  a * φ b c - φ (a * b) c + φ a (b * c) - φ a b * c

/-- **Erratum E2.7 (Rmk. 2.2.1.2), corrected.** For a skew-symmetric `⋆₁` on a commutative
algebra, `δ⋆₁(a,b,c) − δ⋆₁(a,c,b) + δ⋆₁(c,a,b) = 2(a⋆₁(b,c) + ⋆₁(a,c)b − ⋆₁(ab,c))`. The
third line uses `⋆₁(c, ab)`; the thesis prints `⋆₁(a, ab)`. -/
theorem kks_three_line_sum (s : A →ₗ[k] A →ₗ[k] A) (hskew : ∀ a b, s a b = - s b a)
    (a b c : A) :
    hochschildDelta₂ s a b c - hochschildDelta₂ s a c b + hochschildDelta₂ s c a b =
      2 * (a * s b c + s a c * b - s (a * b) c) := by
  unfold hochschildDelta₂
  rw [show c * b = b * c from mul_comm c b, show c * a = a * c from mul_comm c a,
    hskew c b, hskew c a, hskew c (a * b)]
  ring

/-- The conclusion of Rmk. 2.2.1.2: a skew-symmetric cocycle is a derivation in its first slot
when `2` is invertible. -/
theorem leibniz_of_skew_cocycle [Invertible (2 : A)] (s : A →ₗ[k] A →ₗ[k] A)
    (hskew : ∀ a b, s a b = - s b a) (hcoc : ∀ a b c, hochschildDelta₂ s a b c = 0)
    (a b c : A) : s (a * b) c = a * s b c + s a c * b := by
  have h := kks_three_line_sum s hskew a b c
  rw [hcoc, hcoc, hcoc, sub_zero, add_zero] at h
  have h2 : a * s b c + s a c * b - s (a * b) c = 0 := by
    have := congrArg (⅟2 * ·) h
    simpa [← mul_assoc] using this.symm
  linear_combination -h2

end E27

/-! ### E5.9: the overlap S-polynomial of Remark 5.2.3 -/

/-- **Erratum E5.9 (Rmk. 5.2.3), corrected.** The S-polynomial of `G_{η,ζ} = ηζ − ζη − π`
and `F_ζ = ζᵖ − R` at the overlap `ηζᵖ` is `G_{η,ζ} ζ^{p−1} − η F_ζ` (the thesis prints
`− F_ζ η`), and it equals the second line `−ζηζ^{p−1} − πζ^{p−1} + ηR`. -/
theorem sPoly_S2_expand {T : Type*} [Ring T] (η ζ π R : T) (n : ℕ) :
    (η * ζ - ζ * η - π) * ζ ^ n - η * (ζ ^ (n + 1) - R) =
      -(ζ * η * ζ ^ n) - π * ζ ^ n + η * R := by
  rw [pow_succ']
  noncomm_ring

/-! ### E6.8: the coefficients in Remark 6.2.1.1 -/

/-- **Erratum E6.8.** The bi-derivation law gives the coefficient `p`, the thesis prints `p!`;
both vanish in characteristic `p`, so the conclusion `π(R_η, ζ) = 0` is unchanged. -/
theorem E68_coeffs_vanish (p : ℕ) [Fact p.Prime] (T : Type*) [Ring T] [CharP T p] :
    (p : T) = 0 ∧ (p.factorial : T) = 0 :=
  ⟨CharP.cast_eq_zero T p,
    (CharP.cast_eq_zero_iff T p _).2 (Nat.dvd_factorial (Fact.out : p.Prime).pos le_rfl)⟩

/-! ### E6.28: the matrices of Example 6.3.4 -/

section E628

variable {R : Type*} [CommRing R]

/-- **Erratum E6.28.** The first matrix printed for `𝔤_c` has determinant `(1+x)²`. -/
theorem E628_det_first (x y : R) :
    Matrix.det !![1 + x, y; 0, 1 + x] = (1 + x) ^ 2 := by
  rw [Matrix.det_fin_two_of]; ring

/-- **Erratum E6.28.** The second matrix printed for `𝔤_c` has determinant `(1+x)⁻²`. -/
theorem E628_det_second (u : Rˣ) (y : R) :
    Matrix.det !![(↑u⁻¹ : R), y; 0, (↑u⁻¹ : R)] = (↑u⁻¹ : R) ^ 2 := by
  rw [Matrix.det_fin_two_of]; ring

/-- In `k[[x]]`, `(1+x)² ≠ 1`: the first matrix is not in `G = SL₂`. -/
theorem E628_one_add_X_sq_ne_one (k : Type*) [CommRing k] [Nontrivial k] :
    ((1 + PowerSeries.X : PowerSeries k) ^ 2) ≠ 1 := by
  intro h
  have := congrArg (PowerSeries.coeff (R := k) 2) h
  have e : ((1 + PowerSeries.X : PowerSeries k) ^ 2) = 1 + (PowerSeries.X + PowerSeries.X) + PowerSeries.X ^ 2 := by
    ring
  rw [e] at this
  simp [PowerSeries.coeff_one, PowerSeries.coeff_X_pow_self, PowerSeries.coeff_X] at this

end E628

/-! ### E6.29: change of ordering is anti-skew-Poisson -/

/-- **Erratum E6.29 (Rmk. 6.3.5), corrected.** An additive anti-homomorphism `F`
(`F(xy) = F(y)F(x)`, as `inv` is) satisfies `F(ηζ − ζη) = F(ζ)F(η) − F(η)F(ζ)`: it carries
the commutator bracket to the commutator bracket with the arguments **swapped**, so it is an
anti-skew-Poisson map, not a skew-Poisson map as printed. -/
theorem antiHom_commutator {T T' : Type*} [Ring T] [Ring T'] (F : T →+ T')
    (hF : ∀ x y, F (x * y) = F y * F x) (η ζ : T) :
    F (η * ζ - ζ * η) = F ζ * F η - F η * F ζ := by
  rw [map_sub, hF, hF]

/-! ### E6.30: the co-multiplication `m(x)` on `SL₂` -/

/-- **Erratum E6.30.** With coordinates `1 + x, y, z, w`, the `(1,1)` entry of a product,
minus `1`, is `x + x' + x x' + y z'`: the thesis omits the term `x ⊗ x`. -/
theorem E630_entry {R : Type*} [CommRing R] (x y z w x' y' z' w' : R) :
    (!![1 + x, y; z, w] * !![1 + x', y'; z', w']) 0 0 - 1 = x + x' + x * x' + y * z' := by
  simp [Matrix.mul_apply, Fin.sum_univ_two]; ring

end Leitner2005.Thesis
