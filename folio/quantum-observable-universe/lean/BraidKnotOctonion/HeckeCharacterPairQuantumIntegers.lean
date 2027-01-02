import BraidKnotOctonion.HeckeCharacterBaseChange
import BraidKnotOctonion.HeckeLittlewoodRichardson
import Mathlib.LinearAlgebra.Multilinear.Basis
import Mathlib.LinearAlgebra.Multilinear.Basic

/-!
# The characters of braids side by side, over a commutative ring

Let `q` be a unit of the commutative ring `R` such that `[1]_q, …, [M+1]_q` are units, and let `χ^ν`
be the characters of `H_{M+1}(R, q)` on the free modules on standard tableaux (`blockChar`, for any
splitting on which the Jucys–Murphy elements act by the contents).

* `char_parabolic`: for braids `β₁, …, β_k` on blocks of strands with no strand in common,
  `χ^ν(β₁ ⊗ ⋯ ⊗ β_k) = ∑_λ c^ν_λ ∏ᵢ χ^{λᵢ}(βᵢ)`, where the `c^ν_λ` are natural numbers that depend
  only on the partitions and the blocks: the multiplicities over the fractions of
  `ℤ[t^{±1}, [1]⁻¹, …, [M+1]⁻¹]` (`genMult`).
* `char_pair`: for two blocks that fill all strands the numbers are the Littlewood–Richardson
  coefficients.

Proof. Over the field of fractions this is `hecke_char_parabolic` and `heckeChar_pair`. Both sides
take values in the universal ring on elements defined over it, so the identity descends, and it maps
to `R`, where the images span.

LaTeX label: `cor:lr-tensor-character-bridge`

-- Ref: [geckpfeiffer2000] Ch. 9; [macdonald1995] I.9
-/

namespace QOU.SchurWeyl.CharTableRing

open Finset QOU.SchurWeyl.HeckeSpecialization QOU.SchurWeyl.HeckeSeparable
open QOU.SchurWeyl.HeckeParabolic QOU.SchurWeyl.HeckeLR QOU.SchurWeyl.GenericParameter
open QOU.Mathlib (StandardYoungTableau partitionShape)

/-- A splitting of `H_{n+1}(R, q)` over the partitions of `n + 1`. -/
abbrev Splitting (R : Type*) [CommRing R] (q qi : R) (n : ℕ) :=
  Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
    Module.End R (StandardYoungTableau (partitionShape lam) → R)

section BaseChange

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) {q qi : R}

theorem heckeMap_blockIncl {m M : ℕ} (o : ℕ) (h : o + m ≤ M) (x : Hecke R q qi m) :
    heckeMap φ q qi M (blockIncl q qi o h x)
      = blockIncl (φ q) (φ qi) o h (heckeMap φ q qi m x) := by
  letI : Algebra R (Hecke S (φ q) (φ qi) M) := Algebra.compHom _ φ
  let f : Hecke R q qi m →ₐ[R] Hecke S (φ q) (φ qi) M :=
    { (heckeMap φ q qi M).comp (blockIncl q qi o h).toRingHom with
      commutes' := fun r => by
        rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
        change heckeMap φ q qi M (blockIncl q qi o h (r • 1)) = φ r • 1
        rw [map_smul, heckeMap_smul, map_one, map_one] }
  let g : Hecke R q qi m →ₐ[R] Hecke S (φ q) (φ qi) M :=
    { (blockIncl (φ q) (φ qi) o h).toRingHom.comp (heckeMap φ q qi m) with
      commutes' := fun r => by
        rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
        change blockIncl (φ q) (φ qi) o h (heckeMap φ q qi m (r • 1)) = φ r • 1
        rw [heckeMap_smul, map_smul, map_one, map_one] }
  have h : f = g := Hecke.hom_ext _ _ _ _ fun i => by
    change heckeMap φ q qi M (blockIncl q qi o h _) = blockIncl (φ q) (φ qi) o h
      (heckeMap φ q qi m _)
    rw [blockIncl_σ, heckeMap_σ, heckeMap_σ, blockIncl_σ]
  exact AlgHom.congr_fun h x

end BaseChange

section Blocks

variable {R : Type*} [CommRing R] (q qi : R) {k : ℕ} (m : Fin k → ℕ) (o : Fin k → ℕ) (M : ℕ)
  (hM : ∀ i, o i + m i ≤ M)

/-- `β₁ ⊗ ⋯ ⊗ β_k` in `H_{M+1}(R, q)`, with `βᵢ` on the strands `oᵢ, …, oᵢ + mᵢ`. -/
def blocks (a : ∀ i, Hecke R q qi (m i)) : Hecke R q qi M :=
  (List.ofFn fun i => blockIncl q qi (o i) (hM i) (a i)).prod

/-- `blocks` is linear in each braid. -/
def blocksLin : MultilinearMap R (fun i => Hecke R q qi (m i)) (Hecke R q qi M) :=
  (MultilinearMap.mkPiAlgebraFin R k (Hecke R q qi M)).compLinearMap
    fun i => (blockIncl q qi (o i) (hM i)).toLinearMap

theorem blocksLin_apply (a : ∀ i, Hecke R q qi (m i)) :
    blocksLin q qi m o M hM a = blocks q qi m o M hM a := rfl

theorem heckeMap_blocks {S : Type*} [CommRing S] (φ : R →+* S) (a : ∀ i, Hecke R q qi (m i)) :
    heckeMap φ q qi M (blocks q qi m o M hM a)
      = blocks (φ q) (φ qi) m o M hM fun i => heckeMap φ q qi (m i) (a i) := by
  rw [blocks, blocks, map_list_prod, List.map_ofFn]
  congr 2
  funext i
  exact heckeMap_blockIncl φ _ _ _

end Blocks

section Field

variable {K : Type*} [Field K] [CharZero K] {q qi : K} (hqi : q * qi = 1)

/-- **The block characters are the characters of the seminormal representations**, over a field of
characteristic `0` with `q` not a root of unity (field form of `blockChar_eq_character_of_sep`). -/
theorem blockChar_eq_character {n : ℕ} {q qi : K} (hqi : q * qi = 1)
    (hu : GenericParameter.GenericUnits q) {e : Hecke K q qi n ≃ₐ[K] ∀ lam : Nat.Partition (n + 1),
      Module.End K (StandardYoungTableau (partitionShape lam) → K)} (he : ByContents e)
    (lam : Nat.Partition (n + 1)) (x : Hecke K q qi n) :
    blockChar e lam x = HeckeFrobenius.character qi hqi hu n (partitionShape_card_succ lam) x := by
  refine blockChar_eq_character_of_sep hqi hu (fun lam lam' h => by
    obtain ⟨m, hm⟩ := contentPowSum_separates q (left_ne_zero_of_mul_eq_one hqi)
      (GenericParameter.notRootOfUnity_iff_genericUnits.2 hu) n lam lam' h
    refine ⟨m, isUnit_iff_ne_zero.2 (sub_ne_zero.2 ?_)⟩
    simpa only [contentPowSumR, GenericParameter.rzpow_eq_zpow] using hm
    ) ?_ he lam x
  intro k h1 _
  refine isUnit_iff_ne_zero.2 fun h0 =>
    GenericParameter.notRootOfUnity_iff_genericUnits.2 hu (2 * k) (by omega) ?_
  have h2 := mul_geom_sum (q ^ 2) k
  simp only [← pow_mul] at h2
  rw [h0, mul_zero] at h2
  exact (sub_eq_zero.1 h2.symm)

theorem blockChar_eq_heckeChar {q : K} (hq : q ≠ 0) (hq2 : NotRootOfUnity q) {n : ℕ}
    {e : Splitting K q q⁻¹ n} (he : ByContents e) (lam : Nat.Partition (n + 1))
    (x : Hecke K q q⁻¹ n) : blockChar e lam x = HeckeParabolic.heckeChar q hq hq2 n lam x := by
  rw [HeckeLR.heckeChar_eq, blockChar_eq_character (mul_inv_cancel₀ hq) _ he]

include hqi in
theorem field_parabolic (hq : q ≠ 0) (hq2 : NotRootOfUnity q) {k : ℕ} (m o : Fin k → ℕ) (M : ℕ)
    (hM : ∀ i, o i + m i ≤ M) (ho : ∀ i j, i < j → o i + m i + 1 ≤ o j)
    {e : Splitting K q qi M} (he : ByContents e) {e' : ∀ i, Splitting K q qi (m i)}
    (he' : ∀ i, ByContents (e' i)) (nu : Nat.Partition (M + 1)) (a : ∀ i, Hecke K q qi (m i)) :
    blockChar e nu (blocks q qi m o M hM a) = ∑ lam : (∀ i, Nat.Partition (m i + 1)),
      (lrMult q hq hq2 m o M hM nu lam : K) * ∏ i, blockChar (e' i) (lam i) (a i) := by
  obtain rfl : qi = q⁻¹ := (inv_eq_of_mul_eq_one_right hqi).symm
  simp only [blockChar_eq_heckeChar hq hq2 he, blockChar_eq_heckeChar hq hq2 (he' _)]
  exact hecke_char_parabolic q hq hq2 m o M hM ho nu a

include hqi in
theorem field_pair (hq : q ≠ 0) (hq2 : NotRootOfUnity q) (m m' M : ℕ) (hM : M = m + 1 + m')
    {e : Splitting K q qi M} (he : ByContents e) {e₁ : Splitting K q qi m}
    (he₁ : ByContents e₁) {e₂ : Splitting K q qi m'} (he₂ : ByContents e₂)
    (lam : Nat.Partition (M + 1)) (a : Hecke K q qi m) (b : Hecke K q qi m') :
    blockChar e lam (blockIncl q qi 0 (by omega) a * blockIncl q qi (m + 1) (by omega) b) =
      ∑ mu, ∑ nu, (LittlewoodRichardson.lrCoeff (partitionShape mu) (partitionShape nu)
        (partitionShape lam) : K) * (blockChar e₁ mu a * blockChar e₂ nu b) := by
  subst hM
  obtain rfl : qi = q⁻¹ := (inv_eq_of_mul_eq_one_right hqi).symm
  simp only [blockChar_eq_heckeChar hq hq2 he, blockChar_eq_heckeChar hq hq2 he₁,
    blockChar_eq_heckeChar hq hq2 he₂]
  exact heckeChar_pair q hq hq2 m m' lam a b

end Field

/-! ### The universal ring and its fractions -/

/-- The parameter `t` in the fractions of `ℤ[t^{±1}, [1]⁻¹, …, [M+1]⁻¹]`. -/
noncomputable def tFrac (M : ℕ) : FractionRing (HeckeSplit.Univ M) :=
  algebraMap (HeckeSplit.Univ M) _ (HeckeSplit.tUnit M)

theorem tFrac_notRoot (M : ℕ) : NotRootOfUnity (tFrac M) :=
  notRootOfUnity_iff_genericUnits.2 (HeckeSplit.genericUnits_tUnit M)

theorem tFrac_mul (M : ℕ) :
    tFrac M * algebraMap (HeckeSplit.Univ M) _ ↑(HeckeSplit.tUnit M)⁻¹ = 1 := by
  rw [tFrac, ← map_mul, Units.mul_inv, map_one]

theorem tFrac_ne_zero (M : ℕ) : tFrac M ≠ 0 := left_ne_zero_of_mul_eq_one (tFrac_mul M)

/-- The multiplicity of `V_{λ₁} ⊗ ⋯ ⊗ V_{λ_k}` in `V_ν` over the fractions of
`ℤ[t^{±1}, [1]⁻¹, …, [M+1]⁻¹]`, for blocks of `mᵢ + 1` strands that start at the strand `oᵢ`. -/
noncomputable def genMult {k : ℕ} (m o : Fin k → ℕ) (M : ℕ) (hM : ∀ i, o i + m i ≤ M)
    (nu : Nat.Partition (M + 1)) (lam : ∀ i, Nat.Partition (m i + 1)) : ℕ :=
  lrMult (tFrac M) (tFrac_ne_zero M) (tFrac_notRoot M) m o M hM nu lam

theorem units_restrict {R : Type*} [CommRing R] {q : R} {M n : ℕ} (h : n ≤ M)
    (hN : ∀ j, 1 ≤ j → j ≤ M + 1 → IsUnit (∑ i ∈ range j, q ^ (2 * i))) :
    ∀ j, 1 ≤ j → j ≤ n + 1 → IsUnit (∑ i ∈ range j, q ^ (2 * i)) :=
  fun j h1 h2 => hN j h1 (by omega)

section Main

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)

/-- A splitting by contents exists as soon as the quantum integers are units. -/
theorem exists_byContents {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) {n : ℕ}
    (hN : ∀ j, 1 ≤ j → j ≤ n + 1 → IsUnit (∑ i ∈ range j, q ^ (2 * i))) :
    ∃ e : Splitting R q qi n, ByContents e :=
  HeckeSplit.exists_split_quantum_integers q qi hqi n hN

/-- The quantum integers of the fractions are units. -/
theorem tFrac_units (M : ℕ) : ∀ j, 1 ≤ j → j ≤ M + 1 →
    IsUnit (∑ i ∈ range j, tFrac M ^ (2 * i)) := fun j h1 h2 => by
  have h := (HeckeSplit.isUnit_tUnit M j h1 h2).map (algebraMap (HeckeSplit.Univ M)
    (FractionRing (HeckeSplit.Univ M)))
  simpa only [tFrac, map_sum, map_pow] using h

include hqi in
/-- **`cor:lr-tensor-character-bridge`, over a commutative ring.** Let `q` be a unit of `R` such that
`[1]_q, …, [M+1]_q` are units. For braids `β₁, …, β_k` on blocks of strands with no strand in common,
`χ^ν(β₁ ⊗ ⋯ ⊗ β_k) = ∑_λ c^ν_λ ∏ᵢ χ^{λᵢ}(βᵢ)`, with natural numbers `c^ν_λ` that depend only on the
partitions and the blocks. -/
theorem char_parabolic {k : ℕ} (m o : Fin k → ℕ) (M : ℕ) (hM : ∀ i, o i + m i ≤ M)
    (ho : ∀ i j, i < j → o i + m i + 1 ≤ o j)
    (hN : ∀ j, 1 ≤ j → j ≤ M + 1 → IsUnit (∑ i ∈ range j, q ^ (2 * i)))
    {e : Splitting R q qi M} (he : ByContents e) {e' : ∀ i, Splitting R q qi (m i)}
    (he' : ∀ i, ByContents (e' i)) (nu : Nat.Partition (M + 1)) (a : ∀ i, Hecke R q qi (m i)) :
    blockChar e nu (blocks q qi m o M hM a) = ∑ lam : (∀ i, Nat.Partition (m i + 1)),
      (genMult m o M hM nu lam : R) * ∏ i, blockChar (e' i) (lam i) (a i) := by
  obtain ⟨ψ, h1, h2⟩ := exists_univ_hom q qi hqi M hN
  subst h1 h2
  have hle : ∀ i, m i ≤ M := fun i => by have := hM i; omega
  set ι := algebraMap (HeckeSplit.Univ M) (FractionRing (HeckeSplit.Univ M))
  have hU := HeckeSplit.isUnit_tUnit M
  obtain ⟨eU, heU⟩ := exists_byContents (HeckeSplit.tUnit M).mul_inv hU
  choose eU' heU' using fun i =>
    exists_byContents (HeckeSplit.tUnit M).mul_inv (units_restrict (hle i) hU)
  obtain ⟨eK, heK⟩ := exists_byContents (tFrac_mul M) (tFrac_units M)
  choose eK' heK' using fun i =>
    exists_byContents (tFrac_mul M) (units_restrict (hle i) (tFrac_units M))
  -- over the universal ring
  have key : ∀ x : ∀ i, Hecke (HeckeSplit.Univ M) _ _ (m i),
      blockChar eU nu (blocks _ _ m o M hM x) = ∑ lam : (∀ i, Nat.Partition (m i + 1)),
        (genMult m o M hM nu lam : HeckeSplit.Univ M) * ∏ i, blockChar (eU' i) (lam i) (x i) := by
    intro x
    apply IsFractionRing.injective (HeckeSplit.Univ M) (FractionRing (HeckeSplit.Univ M))
    have h := field_parabolic (tFrac_mul M) (tFrac_ne_zero M) (tFrac_notRoot M) m o M hM ho heK heK'
      nu fun i => heckeMap ι _ _ (m i) (x i)
    refine (blockChar_heckeMap ι (HeckeSplit.tUnit M).mul_inv hU heU heK nu _).symm.trans ?_
    rw [heckeMap_blocks]
    refine h.trans ?_
    rw [map_sum]
    refine sum_congr rfl fun lam _ => ?_
    rw [map_mul, map_natCast, map_prod]
    refine congrArg _ (prod_congr rfl fun i _ => ?_)
    exact blockChar_heckeMap ι (HeckeSplit.tUnit M).mul_inv (units_restrict (hle i) hU) (heU' i)
      (heK' i) (lam i) (x i)
  -- both sides are linear in each braid, and the images span
  let F : MultilinearMap R (fun i => Hecke R _ _ (m i)) R :=
    (blockChar e nu).compMultilinearMap (blocksLin _ _ m o M hM)
  let G : MultilinearMap R (fun i => Hecke R _ _ (m i)) R :=
    ∑ lam : (∀ i, Nat.Partition (m i + 1)), (genMult m o M hM nu lam : R) •
      (MultilinearMap.mkPiRing R (Fin k) (1 : R)).compLinearMap fun i => blockChar (e' i) (lam i)
  have hFG : F = G := by
    refine Module.Basis.ext_multilinear
      (fun i => HeckeCoset.stdBasisAny (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) (m i))
      fun w => ?_
    have hw : (fun i => HeckeCoset.stdBasisAny (ψ (HeckeSplit.tUnit M))
        (ψ ↑(HeckeSplit.tUnit M)⁻¹) (m i) (w i))
        = fun i => heckeMap ψ _ _ (m i) (HeckeCoset.stdElt (m i) (w i)) := by
      funext i
      rw [HeckeCoset.stdBasisAny_apply, heckeMap_stdElt]
    rw [hw]
    simp only [F, G, LinearMap.compMultilinearMap_apply, blocksLin_apply, MultilinearMap.sum_apply,
      MultilinearMap.smul_apply, MultilinearMap.compLinearMap_apply, MultilinearMap.mkPiRing_apply,
      smul_eq_mul, mul_one]
    rw [← heckeMap_blocks, blockChar_heckeMap ψ (HeckeSplit.tUnit M).mul_inv hU heU he, key, map_sum]
    refine sum_congr rfl fun lam _ => ?_
    rw [map_mul, map_natCast, map_prod]
    refine congrArg _ (prod_congr rfl fun i _ => ?_)
    exact (blockChar_heckeMap ψ (HeckeSplit.tUnit M).mul_inv (units_restrict (hle i) hU) (heU' i)
      (he' i) (lam i) _).symm
  have h := MultilinearMap.congr_fun hFG a
  simpa only [F, G, LinearMap.compMultilinearMap_apply, blocksLin_apply, MultilinearMap.sum_apply,
    MultilinearMap.smul_apply, MultilinearMap.compLinearMap_apply, MultilinearMap.mkPiRing_apply,
    smul_eq_mul, mul_one] using h

/-- The rule over a ring that receives the universal ring, at the image of `t`. -/
theorem char_pair_univ (m m' M : ℕ) (hM : M = m + 1 + m') (ψ : HeckeSplit.Univ M →+* R)
    {e : Splitting R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) M} (he : ByContents e)
    {e₁ : Splitting R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) m} (he₁ : ByContents e₁)
    {e₂ : Splitting R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) m'} (he₂ : ByContents e₂)
    (lam : Nat.Partition (M + 1))
    (a : Hecke R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) m)
    (b : Hecke R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) m') :
    blockChar e lam (blockIncl _ _ 0 (by omega) a * blockIncl _ _ (m + 1) (by omega) b) =
      ∑ mu, ∑ nu, (LittlewoodRichardson.lrCoeff (partitionShape mu) (partitionShape nu)
        (partitionShape lam) : R) * (blockChar e₁ mu a * blockChar e₂ nu b) := by
  let ι := algebraMap (HeckeSplit.Univ M) (FractionRing (HeckeSplit.Univ M))
  have hU := HeckeSplit.isUnit_tUnit M
  have hU1 := units_restrict (show m ≤ M by omega) hU
  have hU2 := units_restrict (show m' ≤ M by omega) hU
  have ht := (HeckeSplit.tUnit M).mul_inv
  obtain ⟨eU, heU⟩ := exists_byContents ht hU
  obtain ⟨eU₁, heU₁⟩ := exists_byContents ht hU1
  obtain ⟨eU₂, heU₂⟩ := exists_byContents ht hU2
  obtain ⟨eK, heK⟩ := exists_byContents (tFrac_mul M) (tFrac_units M)
  obtain ⟨eK₁, heK₁⟩ := exists_byContents (tFrac_mul M)
    (units_restrict (show m ≤ M by omega) (tFrac_units M))
  obtain ⟨eK₂, heK₂⟩ := exists_byContents (tFrac_mul M)
    (units_restrict (show m' ≤ M by omega) (tFrac_units M))
  have key : ∀ x y, blockChar eU lam (blockIncl _ _ 0 (by omega) x
      * blockIncl _ _ (m + 1) (show m + 1 + m' ≤ M by omega) y)
      = ∑ mu, ∑ nu, (LittlewoodRichardson.lrCoeff (partitionShape mu) (partitionShape nu)
        (partitionShape lam) : HeckeSplit.Univ M) * (blockChar eU₁ mu x * blockChar eU₂ nu y) := by
    intro x y
    apply IsFractionRing.injective (HeckeSplit.Univ M) (FractionRing (HeckeSplit.Univ M))
    refine (blockChar_heckeMap ι ht hU heU heK lam _).symm.trans ?_
    rw [map_mul, heckeMap_blockIncl, heckeMap_blockIncl]
    refine (field_pair (tFrac_mul M) (tFrac_ne_zero M) (tFrac_notRoot M) m m' M hM heK heK₁ heK₂ lam
      _ _).trans ?_
    simp only [map_sum, map_mul, map_natCast]
    refine sum_congr rfl fun mu _ => sum_congr rfl fun nu _ => ?_
    exact congrArg _ (congrArg₂ _ (blockChar_heckeMap ι ht hU1 heU₁ heK₁ mu x)
      (blockChar_heckeMap ι ht hU2 heU₂ heK₂ nu y))
  -- linear in `a`, then in `b`
  let F : Hecke R _ _ m →ₗ[R] Hecke R _ _ m' →ₗ[R] R := LinearMap.mk₂ R
    (fun a b => blockChar e lam (blockIncl (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) 0
      (show 0 + m ≤ M by omega) a * blockIncl (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹)
        (m + 1) (show m + 1 + m' ≤ M by omega) b))
    (fun a a' b => by simp only [map_add, add_mul]) (fun c a b => by simp only [map_smul, smul_mul_assoc])
    (fun a b b' => by simp only [map_add, mul_add]) (fun c a b => by simp only [map_smul, mul_smul_comm])
  let G : Hecke R _ _ m →ₗ[R] Hecke R _ _ m' →ₗ[R] R := LinearMap.mk₂ R
    (fun a b => ∑ mu, ∑ nu, (LittlewoodRichardson.lrCoeff (partitionShape mu) (partitionShape nu)
      (partitionShape lam) : R) * (blockChar e₁ mu a * blockChar e₂ nu b))
    (fun a a' b => by simp only [map_add, add_mul, mul_add, sum_add_distrib])
    (fun c a b => by
      simp only [map_smul, smul_eq_mul, mul_sum]
      exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring)
    (fun a b b' => by simp only [map_add, mul_add, sum_add_distrib])
    (fun c a b => by
      simp only [map_smul, smul_eq_mul, mul_sum]
      exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring)
  have hFG : F = G := by
    refine ext_heckeMap ψ fun x => ext_heckeMap ψ fun y => ?_
    change blockChar e lam (blockIncl _ _ 0 _ (heckeMap ψ _ _ m x)
      * blockIncl _ _ (m + 1) _ (heckeMap ψ _ _ m' y)) =
      ∑ mu, ∑ nu, (LittlewoodRichardson.lrCoeff (partitionShape mu) (partitionShape nu)
        (partitionShape lam) : R) * (blockChar e₁ mu (heckeMap ψ _ _ m x)
          * blockChar e₂ nu (heckeMap ψ _ _ m' y))
    rw [← heckeMap_blockIncl, ← heckeMap_blockIncl, ← map_mul,
      blockChar_heckeMap ψ ht hU heU he, key]
    simp only [map_sum, map_mul, map_natCast]
    refine sum_congr rfl fun mu _ => sum_congr rfl fun nu _ => ?_
    exact (congrArg _ (congrArg₂ _ (blockChar_heckeMap ψ ht hU1 heU₁ he₁ mu x)
      (blockChar_heckeMap ψ ht hU2 heU₂ he₂ nu y))).symm
  exact LinearMap.congr_fun (LinearMap.congr_fun hFG a) b

include hqi in
/-- **The Littlewood–Richardson rule for Hecke characters, over a commutative ring**: two braids side
by side. -/
theorem char_pair (m m' : ℕ)
    (hN : ∀ j, 1 ≤ j → j ≤ m + 1 + m' + 1 → IsUnit (∑ i ∈ range j, q ^ (2 * i)))
    {e : Splitting R q qi (m + 1 + m')} (he : ByContents e) {e₁ : Splitting R q qi m}
    (he₁ : ByContents e₁) {e₂ : Splitting R q qi m'} (he₂ : ByContents e₂)
    (lam : Nat.Partition (m + 1 + m' + 1)) (a : Hecke R q qi m) (b : Hecke R q qi m') :
    blockChar e lam (blockIncl q qi 0 (by omega) a * blockIncl q qi (m + 1) le_rfl b) =
      ∑ mu, ∑ nu, (LittlewoodRichardson.lrCoeff (partitionShape mu) (partitionShape nu)
        (partitionShape lam) : R) * (blockChar e₁ mu a * blockChar e₂ nu b) := by
  obtain ⟨ψ, h1, h2⟩ := exists_univ_hom q qi hqi _ hN
  subst h1 h2
  exact char_pair_univ m m' _ rfl ψ he he₁ he₂ lam a b

end Main

end QOU.SchurWeyl.CharTableRing
