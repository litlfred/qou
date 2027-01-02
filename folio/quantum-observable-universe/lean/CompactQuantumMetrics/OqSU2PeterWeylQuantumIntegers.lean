import CompactQuantumMetrics.OqSU2PeterWeyl

/-!
# Peter–Weyl for `O_q(SU(2))` when the quantum integers are units

`OqSU2PeterWeyl.lean` proves that the matrix coefficients `D^n_ij` form a basis when every `q^k − 1`
is a unit. That excludes `q = 1`. Here the hypothesis is only that every quantum integer is a unit
(`QuantumIntegersUnits`; `quantumIntegersUnits_of_qSqNum` gives it from the units
`1 + q² + ⋯ + q^{2k}`). It holds at `q = 1` over the rationals, where the algebra is commutative.

* `linearIndependent_spinFamily_of_jk`, `spinBasisOfJk`: the `D^n_ij` form a basis.
* `fourier`: a functional `φ` goes to the matrices `(φ(D^n_ij))_ij`, one for each `n`.
* `fourier_dualConv`, `fourier_counit`: the convolution `(φ ⊗ ψ)Δ` goes to the product of matrices,
  and the counit to the identity matrices.
* `fourier_bijective`: every family of matrices comes from exactly one functional. So the dual algebra
  is the product of the matrix algebras of sizes `1, 2, 3, …`.
* `existsUnique_integral`: there is exactly one normalised invariant integral, the projection to the
  trivial piece.

## Proof

`D^n_ij` is a unit times one ordered monomial of degree `n`, plus lower terms, and different `(i, j)`
have different leading monomials. So a linear relation has zero coefficients in its top degree, and by
induction everywhere. No orthogonality is used, and so no weight `q^k − 1` is divided by. The rest is
read off on the basis, because `Δ D_ij = ∑_k D_ik ⊗ D_kj`.

Some hypothesis of this kind is needed: a normalised invariant integral makes `1 + q²` a unit
(`HaarUnit.isUnit_one_add_sq`).

Base ring: any commutative ring, `q` a unit.

-- Ref: [woronowicz1987] Thm. 5.7
-- Ref: [klimyk-schmudgen1997] §4.2
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open TensorProduct Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

section QuantumIntegers

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "A" => OqSU2 K q
local notation "D" n => fun i j : Fin (n + 1) => spinCoeff q n (i : ℕ) (j : ℕ)

variable (hJ : QuantumIntegersUnits q)

include hJ

/-! ## Independence, by leading monomials -/

omit hJ in
/-- The leading monomial of `D^n_ij`. -/
def leadIdx (x : SpinIdx) : MonoIdx :=
  ((x.1 : ℤ) - (x.2.1 : ℕ) - (x.2.2 : ℕ), min (x.2.2 : ℕ) (x.1 - (x.2.1 : ℕ)),
    min (x.2.1 : ℕ) (x.1 - (x.2.2 : ℕ)))

omit hJ in
theorem leadIdx_injOn {n : ℕ} {i j i' j' : Fin (n + 1)}
    (h : leadIdx ⟨n, i, j⟩ = leadIdx ⟨n, i', j'⟩) : i = i' ∧ j = j' := by
  have h1 := congrArg (fun t : MonoIdx => t.1) h
  have h2 := congrArg (fun t : MonoIdx => t.2.1) h
  have h3 := congrArg (fun t : MonoIdx => t.2.2) h
  simp only [leadIdx] at h1 h2 h3
  have := i.2; have := j.2; have := i'.2; have := j'.2
  constructor <;> apply Fin.ext <;> omega

omit hJ in
theorem pbwDeg_leadIdx (x : SpinIdx) : pbwDeg (leadIdx x) = x.1 := by
  have := x.2.1.2; have := x.2.2.2
  simp only [pbwDeg, leadIdx]; omega

omit hJ in
theorem coord_low {N : ℕ} {m : MonoIdx} (hm : N ≤ pbwDeg m) {x : A} (hx : x ∈ low q N) :
    (pbwBasis q).coord m x = 0 := by
  suffices h : low q N ≤ LinearMap.ker ((pbwBasis (R := K) q).coord m) from h hx
  rw [low, Submodule.span_le]
  rintro _ ⟨i, hi, rfl⟩
  have hi : pbwDeg i < N := hi
  have hne : i ≠ m := by rintro rfl; omega
  show (pbwBasis q).coord m (pbwMono q i) = 0
  rw [← pbwBasis_apply, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_eq_of_ne' hne]

/-- `D^n_ij` is a unit times its leading monomial, plus lower terms. -/
theorem spinFamily_lead (x : SpinIdx) :
    ∃ u : K, IsUnit u ∧ spinFamily (K := K) q x - u • pbwMono q (leadIdx x) ∈ low q x.1 := by
  obtain ⟨n, i, j⟩ := x
  obtain ⟨u, hu, h⟩ := raw_lead_of_jk q hJ (Nat.lt_succ_iff.1 i.2) (Nat.lt_succ_iff.1 j.2)
  have hn := (isUnit_norm_of_jk q hJ (Nat.lt_succ_iff.1 i.2)).ringInverse
  refine ⟨_, hn.mul hu, ?_⟩
  have h2 := Submodule.smul_mem _ (Ring.inverse (norm q n i)) h
  rwa [smul_sub, smul_smul] at h2

theorem linearIndependent_spinFamily_of_jk : LinearIndependent K (spinFamily (K := K) q) := by
  rw [linearIndependent_iff']
  have key : ∀ N : ℕ, ∀ (s : Finset SpinIdx) (g : SpinIdx → K), (∀ x ∈ s, x.1 < N) →
      ∑ x ∈ s, g x • spinFamily q x = 0 → ∀ x ∈ s, g x = 0 := by
    intro N
    induction N with
    | zero => intro s g h _ x hx; exact absurd (h x hx) (Nat.not_lt_zero _)
    | succ N ih =>
      intro s g h hs
      have top : ∀ x ∈ s, x.1 = N → g x = 0 := by
        rintro ⟨n, i, j⟩ hx rfl
        have h0 := congrArg ((pbwBasis (R := K) q).coord (leadIdx ⟨n, i, j⟩)) hs
        rw [map_sum, map_zero, Finset.sum_eq_single (⟨n, i, j⟩ : SpinIdx)] at h0
        · obtain ⟨u, hu, hl⟩ := spinFamily_lead q hJ ⟨n, i, j⟩
          have h1 := coord_low q (pbwDeg_leadIdx ⟨n, i, j⟩).ge hl
          rw [map_sub, map_smul, ← pbwBasis_apply, Module.Basis.coord_apply _ _ (pbwBasis q _),
            Module.Basis.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one, sub_eq_zero] at h1
          rw [map_smul, h1, smul_eq_mul] at h0
          exact hu.mul_right_cancel (by rw [h0, zero_mul])
        · rintro ⟨n', i', j'⟩ hy hne
          have hy' : n' < n + 1 := h _ hy
          obtain ⟨u, hu, hl⟩ := spinFamily_lead q hJ ⟨n', i', j'⟩
          have hlow : low (K := K) q n' ≤ low q n :=
            Submodule.span_mono (Set.image_mono fun _ hz => lt_of_lt_of_le hz (Nat.lt_succ_iff.1 hy'))
          have h1 := coord_low q (pbwDeg_leadIdx ⟨n, i, j⟩).ge (hlow hl)
          have hm : leadIdx ⟨n', i', j'⟩ ≠ leadIdx ⟨n, i, j⟩ := by
            intro e
            have hd := congrArg pbwDeg e
            rw [pbwDeg_leadIdx, pbwDeg_leadIdx] at hd
            simp only at hd
            subst hd
            obtain ⟨rfl, rfl⟩ := leadIdx_injOn e
            exact hne rfl
          rw [map_sub, map_smul, ← pbwBasis_apply, Module.Basis.coord_apply _ _ (pbwBasis q _),
            Module.Basis.repr_self, Finsupp.single_eq_of_ne' hm, smul_zero, sub_zero] at h1
          rw [map_smul, h1, smul_zero]
        · exact fun h' => absurd hx h'
      intro x hx
      rcases Nat.lt_succ_iff_lt_or_eq.1 (h x hx) with hlt | heq
      · have hs' : ∑ y ∈ s.filter (fun y => y.1 < N), g y • spinFamily q y = 0 := by
          rw [← hs, Finset.sum_filter]
          refine Finset.sum_congr rfl fun y hy => ?_
          split_ifs with hc
          · rfl
          · rw [top y hy (by have := h y hy; omega), zero_smul]
        exact ih _ g (fun y hy => (Finset.mem_filter.1 hy).2) hs' x (Finset.mem_filter.2 ⟨hx, hlt⟩)
      · exact top x hx heq
  intro s g hs x hx
  exact key (s.sup (fun y => y.1) + 1) s g
    (fun y hy => Nat.lt_succ_of_le (Finset.le_sup (f := fun y : SpinIdx => y.1) hy)) hs x hx

/-- **The Peter–Weyl basis** when the quantum integers are units. -/
noncomputable def spinBasisOfJk : Module.Basis SpinIdx K A :=
  Module.Basis.mk (linearIndependent_spinFamily_of_jk q hJ) (span_spinCoeff_of_jk q hJ).ge

theorem spinBasisOfJk_apply (x : SpinIdx) :
    spinBasisOfJk q hJ x = spinCoeff q x.1 x.2.1 x.2.2 := by
  simp [spinBasisOfJk, spinFamily]

theorem isCorep_of_jk (n : ℕ) : IsCorep q (D n) :=
  spinCorep_isCorep q fun _ hk => isUnit_norm_of_jk q hJ hk

omit hJ in
/-- The convolution product `(φ ⊗ ψ) Δ` of two functionals. -/
noncomputable def dualConv (φ ψ : A →ₗ[K] K) : A →ₗ[K] K := φ ∘ₗ leftInvOp q ψ

omit hJ in
/-- **The Fourier transform**: a functional goes to its values on the coefficients, a square array of
size `n + 1` for each `n`. -/
noncomputable def fourier : (A →ₗ[K] K) →ₗ[K] (∀ n : ℕ, Fin (n + 1) → Fin (n + 1) → K) where
  toFun φ n i j := φ (spinCoeff q n i j)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- **Convolution goes to the product of arrays, rows by columns.** -/
theorem fourier_dualConv (φ ψ : A →ₗ[K] K) (n : ℕ) (i j : Fin (n + 1)) :
    fourier q (dualConv q φ ψ) n i j = ∑ k, fourier q φ n i k * fourier q ψ n k j := by
  show φ (leftInvOp q ψ (spinCoeff q n i j)) = _
  rw [leftInvOp_apply', (isCorep_of_jk q hJ n).coprod_eq i j, map_sum, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [conv_tmul, map_smul, smul_eq_mul, mul_comm]; rfl

/-- The counit goes to the unit arrays. -/
theorem fourier_counit (n : ℕ) (i j : Fin (n + 1)) :
    fourier q (counit q).toLinearMap n i j = if i = j then 1 else 0 :=
  (isCorep_of_jk q hJ n).counit_eq i j

/-- **The Fourier transform is bijective.** -/
theorem fourier_bijective : Function.Bijective (fourier (K := K) q) := by
  constructor
  · intro φ ψ h
    refine (spinBasisOfJk q hJ).ext fun x => ?_
    rw [spinBasisOfJk_apply]
    exact congrFun (congrFun (congrFun h x.1) x.2.1) x.2.2
  · intro M
    refine ⟨(spinBasisOfJk q hJ).constr K fun x => M x.1 x.2.1 x.2.2, ?_⟩
    funext n
    ext i j
    have h := (spinBasisOfJk q hJ).constr_basis K (fun x => M x.1 x.2.1 x.2.2) ⟨n, i, j⟩
    rw [spinBasisOfJk_apply] at h
    exact h

omit hJ in
theorem spinCoeff_zero : spinCoeff (R := K) q 0 0 0 = 1 := by
  simp [spinCoeff, raw, chain, norm]

/-- **Projection to the trivial piece is the one normalised invariant integral.** -/
theorem existsUnique_integral :
    ∃! h : A →ₗ[K] K, h 1 = 1 ∧ ∀ x, leftConv q h x = h x • 1 := by
  refine ⟨(spinBasisOfJk q hJ).coord ⟨0, 0, 0⟩, ⟨?_, fun x => ?_⟩, ?_⟩
  · have h := spinBasisOfJk_apply q hJ ⟨0, 0, 0⟩
    have e : ((0 : Fin (0 + 1)) : ℕ) = 0 := rfl
    simp only [e, spinCoeff_zero] at h
    rw [← h, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_eq_same]
  · have h1 : ∀ n (i j : Fin (n + 1)), (spinBasisOfJk q hJ).coord ⟨0, 0, 0⟩ (spinCoeff q n i j) =
        if n = 0 then 1 else 0 := by
      intro n i j
      have h := spinBasisOfJk_apply q hJ ⟨n, i, j⟩
      simp only at h
      rw [← h, Module.Basis.coord_apply, Module.Basis.repr_self]
      split_ifs with hn
      · subst hn
        obtain rfl : i = 0 := Fin.ext (by have := i.2; simp only [Fin.val_zero]; omega)
        obtain rfl : j = 0 := Fin.ext (by have := j.2; simp only [Fin.val_zero]; omega)
        exact Finsupp.single_eq_same
      · exact Finsupp.single_eq_of_ne' fun e => hn (congrArg Sigma.fst e)
    have h2 : leftConv q ((spinBasisOfJk q hJ).coord ⟨0, 0, 0⟩) =
        ((spinBasisOfJk q hJ).coord ⟨0, 0, 0⟩).smulRight (1 : A) := by
      refine (spinBasisOfJk q hJ).ext fun ⟨n, i, j⟩ => ?_
      rw [spinBasisOfJk_apply, LinearMap.smulRight_apply, h1, leftConv_apply,
        (isCorep_of_jk q hJ n).coprod_eq i j, map_sum]
      simp only [convL_tmul, h1]
      split_ifs with hn
      · subst hn
        obtain rfl : j = 0 := Fin.ext (by have := j.2; simp only [Fin.val_zero]; omega)
        simpa using spinCoeff_zero q
      · simp
    exact LinearMap.congr_fun h2 x
  · rintro h ⟨h1, hinv⟩
    refine (spinBasisOfJk q hJ).ext fun ⟨n, i, j⟩ => ?_
    have hx := hinv (spinCoeff q n i j)
    rw [leftConv_apply, (isCorep_of_jk q hJ n).coprod_eq i j, map_sum] at hx
    simp only [convL_tmul] at hx
    have h3 := congrArg ((spinBasisOfJk q hJ).coord ⟨n, j, j⟩) hx
    rw [map_sum, Finset.sum_eq_single j, map_smul, map_smul, ← spinCoeff_zero q] at h3
    · have e1 := spinBasisOfJk_apply q hJ ⟨n, j, j⟩
      have e2 := spinBasisOfJk_apply q hJ ⟨0, 0, 0⟩
      have e : ((0 : Fin (0 + 1)) : ℕ) = 0 := rfl
      simp only [e] at e1 e2
      rw [← e1, ← e2, Module.Basis.coord_apply, Module.Basis.coord_apply, Module.Basis.repr_self,
        Module.Basis.repr_self, Finsupp.single_eq_same] at h3
      rw [Module.Basis.coord_apply, Module.Basis.repr_self, spinBasisOfJk_apply]
      simp only [smul_eq_mul, mul_one] at h3
      rw [h3]
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · obtain rfl : i = 0 := Fin.ext (by have := i.2; simp only [Fin.val_zero]; omega)
        obtain rfl : j = 0 := Fin.ext (by have := j.2; simp only [Fin.val_zero]; omega)
        have h4 := h3
        simp only [Finsupp.single_eq_same, mul_one, e] at h4 ⊢
        rw [spinCoeff_zero, h1]
      · have hne : (⟨0, 0, 0⟩ : SpinIdx) ≠ ⟨n, j, j⟩ := fun e => by
          have := congrArg Sigma.fst e; simp only at this; omega
        have hne' : (⟨0, 0, 0⟩ : SpinIdx) ≠ ⟨n, i, j⟩ := fun e => by
          have := congrArg Sigma.fst e; simp only at this; omega
        rw [Finsupp.single_eq_of_ne' hne, Finsupp.single_eq_of_ne' hne'.symm, mul_zero]
    · intro k _ hk
      have e1 := spinBasisOfJk_apply q hJ ⟨n, k, j⟩
      simp only at e1
      rw [map_smul, ← e1, Module.Basis.coord_apply, Module.Basis.repr_self,
        Finsupp.single_eq_of_ne', smul_zero]
      intro e
      exact hk (Prod.ext_iff.1 (eq_of_heq (Sigma.mk.inj e).2)).1
    · exact fun h' => absurd (mem_univ _) h'

/-- **Peter–Weyl when every quantum integer is a unit**: the matrix coefficients are a basis, there is
exactly one normalised invariant integral, and the Fourier transform is a bijection that takes
convolution to the product of matrices and the counit to the unit matrices. -/
theorem peter_weyl_quantum_integers :
    (∃ b : Module.Basis SpinIdx K A, ∀ x, b x = spinCoeff q x.1 x.2.1 x.2.2) ∧
    (∃! h : A →ₗ[K] K, h 1 = 1 ∧ ∀ x, leftConv q h x = h x • 1) ∧
    Function.Bijective (fourier (K := K) q) ∧
    (∀ (φ ψ : A →ₗ[K] K) (n : ℕ) (i j : Fin (n + 1)),
      fourier q (dualConv q φ ψ) n i j = ∑ k, fourier q φ n i k * fourier q ψ n k j) ∧
    ∀ (n : ℕ) (i j : Fin (n + 1)),
      fourier q (counit q).toLinearMap n i j = if i = j then 1 else 0 :=
  ⟨⟨spinBasisOfJk q hJ, spinBasisOfJk_apply q hJ⟩, existsUnique_integral q hJ, fourier_bijective q hJ,
    fourier_dualConv q hJ, fourier_counit q hJ⟩

end QuantumIntegers

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
