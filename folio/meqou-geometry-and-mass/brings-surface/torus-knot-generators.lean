import Mathlib.Data.Nat.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Set.Finite.Basic
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.RingTheory.Finiteness.Prod
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Torsion.torus_knot_generators

A compact connected oriented surface `F` of genus `k` with one boundary circle embeds in a closed
connected oriented surface of genus `G` if and only if `k ≤ G`.  For a knot this is applied to a
Seifert surface of smallest genus.

What is proved here:

1. **The algebraic part of "only if"** (`genus_le_of_form_restricts`).  Let `B` be a perfect
   bilinear form on a free module of rank `2k`, and let it be the restriction of a form `J` on a
   free module of rank `2G` along a linear map `f`.  Then `k ≤ G`, over every nontrivial
   commutative ring.  `B` is the intersection form on `H₁(F)`, `J` the one on `H₁` of the closed
   surface and `f` the map induced by the inclusion.
2. **The algebraic part of "if"** (`standard_form_restricts`).  For `k ≤ G` the standard
   alternating form of rank `2k` is the restriction of the one of rank `2G`.
3. **The list.**  A torus knot `T_{m,n}` (`2 ≤ m < n`, `gcd(m, n) = 1`) has Seifert genus
   `(m - 1)(n - 1) / 2`.  For every `G` only finitely many have genus at most `G`, and for
   `G = 4` these are `(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)`; with the unknot
   `T_{1,0} = (1, 0)` there are seven.
4. **Genus exactly `4`.**  The pairs are `(2, 9)` and `(3, 5)`, and `min (m (n - 1)) (n (m - 1))` is
   `9` and `10` there.

What is **not** proved here, and is argued or cited in the narrative proof: that the intersection
form of `F` is perfect (unimodular), that an inclusion preserves it, the gluing of two surfaces
along their boundary circles together with the classification of closed surfaces, and the values of
the Seifert genus and of the crossing number of a torus knot.

LaTeX label: `prop:torus-knot-generators`
-/

namespace QOU.Torsion

/-! ## The intersection form bounds the genus -/

section Form

variable {R : Type*} [CommRing R]

/-- If a perfect form `B` is the restriction of a form `J` along `f`, then `f` is injective: a
    vector in the kernel of `f` pairs to zero with everything. -/
theorem injective_of_form_restricts {M N : Type*} [AddCommGroup M] [Module R M]
    [AddCommGroup N] [Module R N] (B : M →ₗ[R] M →ₗ[R] R) (J : N →ₗ[R] N →ₗ[R] R)
    (f : M →ₗ[R] N) (hB : B.IsPerfPair) (h : ∀ x y, J (f x) (f y) = B x y) :
    Function.Injective f := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  exact hB.separatingLeft x fun y => by rw [← h, hx, map_zero, LinearMap.zero_apply]

/-- A perfect form of rank `2k` that is the restriction of a form of rank `2G` has `k ≤ G`. -/
theorem genus_le_of_form_restricts [Nontrivial R] {M N : Type*} [AddCommGroup M] [Module R M]
    [AddCommGroup N] [Module R N] [Module.Finite R N] {k G : ℕ}
    (hM : Module.finrank R M = 2 * k) (hN : Module.finrank R N = 2 * G)
    (B : M →ₗ[R] M →ₗ[R] R) (J : N →ₗ[R] N →ₗ[R] R)
    (f : M →ₗ[R] N) (hB : B.IsPerfPair) (h : ∀ x y, J (f x) (f y) = B x y) : k ≤ G := by
  have := LinearMap.finrank_le_finrank_of_injective (injective_of_form_restricts B J f hB h)
  omega

/-- The standard alternating form of rank `2k`: `((a, b), (c, d)) ↦ ∑ᵢ (aᵢ dᵢ - bᵢ cᵢ)`. -/
def standardForm (R : Type*) [CommRing R] (k : ℕ) :
    ((Fin k → R) × (Fin k → R)) →ₗ[R] ((Fin k → R) × (Fin k → R)) →ₗ[R] R :=
  LinearMap.mk₂ R (fun x y => ∑ i, (x.1 i * y.2 i - x.2 i * y.1 i))
    (fun x x' y => by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun i _ => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; ring)
    (fun c x y => by
      rw [Finset.smul_sum]
      exact Finset.sum_congr rfl fun i _ => by
        simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; ring)
    (fun x y y' => by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun i _ => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; ring)
    (fun c x y => by
      rw [Finset.smul_sum]
      exact Finset.sum_congr rfl fun i _ => by
        simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; ring)

theorem standardForm_apply (k : ℕ) (x y : (Fin k → R) × (Fin k → R)) :
    standardForm R k x y = ∑ i, (x.1 i * y.2 i - x.2 i * y.1 i) := rfl

theorem standardForm_single_snd (k : ℕ) (x : (Fin k → R) × (Fin k → R)) (i : Fin k) :
    standardForm R k x (0, Pi.single i 1) = x.1 i := by
  simp [standardForm_apply, Pi.single_apply]

theorem standardForm_single_fst (k : ℕ) (x : (Fin k → R) × (Fin k → R)) (i : Fin k) :
    standardForm R k x (Pi.single i 1, 0) = -x.2 i := by
  simp [standardForm_apply, Pi.single_apply]

theorem standardForm_neg_flip (k : ℕ) (x y : (Fin k → R) × (Fin k → R)) :
    standardForm R k y x = -standardForm R k x y := by
  simp only [standardForm_apply, ← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

/-- The standard alternating form is perfect. -/
theorem standardForm_isPerfPair (k : ℕ) : (standardForm R k).IsPerfPair := by
  have hbij : Function.Bijective (standardForm R k) := by
    constructor
    · rw [injective_iff_map_eq_zero]
      intro x hx
      refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
      · rw [← standardForm_single_snd k x i, hx]; rfl
      · have := standardForm_single_fst k x i
        rw [hx, LinearMap.zero_apply] at this
        simpa using this.symm
    · intro φ
      refine ⟨(fun i => φ (0, Pi.single i 1), fun i => -φ (Pi.single i 1, 0)), ?_⟩
      refine LinearMap.prod_ext (LinearMap.pi_ext' fun i => LinearMap.ext_ring ?_)
        (LinearMap.pi_ext' fun i => LinearMap.ext_ring ?_)
      · simp only [LinearMap.comp_apply, LinearMap.inl_apply, LinearMap.single_apply]
        rw [standardForm_single_fst]; simp
      · simp only [LinearMap.comp_apply, LinearMap.inr_apply, LinearMap.single_apply]
        rw [standardForm_single_snd]
  refine ⟨hbij, ?_⟩
  have hflip : (standardForm R k).flip = -standardForm R k := by
    refine LinearMap.ext₂ fun x y => ?_
    rw [LinearMap.flip_apply, standardForm_neg_flip, LinearMap.neg_apply, LinearMap.neg_apply]
  rw [hflip]
  exact (Equiv.neg _).bijective.comp hbij

/-- For `k ≤ G` the standard alternating form of rank `2k` is the restriction of the one of rank
    `2G` to the first `k` pairs of basis vectors. -/
theorem standard_form_restricts {k G : ℕ} (h : k ≤ G) :
    ∃ f : ((Fin k → R) × (Fin k → R)) →ₗ[R] ((Fin G → R) × (Fin G → R)),
      ∀ x y, standardForm R G (f x) (f y) = standardForm R k x y := by
  let E : (Fin k → R) →ₗ[R] (Fin G → R) :=
    { toFun := fun a => Function.extend (Fin.castLE h) a (0 : Fin G → R)
      map_add' := fun a b => by
        have := Function.extend_add (Fin.castLE h) a b (0 : Fin G → R) 0
        rwa [add_zero] at this
      map_smul' := fun c a => by
        have := Function.extend_smul c (Fin.castLE h) a (0 : Fin G → R)
        rwa [smul_zero] at this }
  have hE : ∀ (a : Fin k → R) (i : Fin k), E a (Fin.castLE h i) = a i := fun a i =>
    (Fin.castLE_injective h).extend_apply a 0 i
  have hE0 : ∀ (a : Fin k → R) (j : Fin G), j ∉ Set.range (Fin.castLE h) → E a j = 0 :=
    fun a j hj => Function.extend_apply' a (0 : Fin G → R) j hj
  refine ⟨E.prodMap E, fun x y => ?_⟩
  simp only [standardForm_apply, LinearMap.prodMap_apply]
  refine (Fintype.sum_of_injective (Fin.castLE h) (Fin.castLE_injective h) _ _ ?_ ?_).symm
  · intro j hj
    simp only [hE0 _ j hj]; ring
  · intro i
    simp only [hE]

/-- The standard alternating form of rank `2k` is a restriction of the one of rank `2G` exactly
    when `k ≤ G`. -/
theorem standard_form_restricts_iff [Nontrivial R] {k G : ℕ} :
    (∃ f : ((Fin k → R) × (Fin k → R)) →ₗ[R] ((Fin G → R) × (Fin G → R)),
      ∀ x y, standardForm R G (f x) (f y) = standardForm R k x y) ↔ k ≤ G :=
  ⟨fun ⟨f, h⟩ => genus_le_of_form_restricts (by simp [two_mul]) (by simp [two_mul])
      (standardForm R k) (standardForm R G) f (standardForm_isPerfPair k) h,
    standard_form_restricts⟩

end Form

/-! ## The torus knots within the bound -/

/-- Seifert genus `g(T_{m,n}) = (m - 1)(n - 1) / 2` of a torus knot `T_{m,n}`. -/
def seifertGenus (m n : ℕ) : ℕ := (m - 1) * (n - 1) / 2

/-- Coprime natural numbers cannot both be even, so at least one is odd. -/
-- Ref: [turaev2010] Turaev, "Quantum Invariants of Knots and 3-Manifolds," de Gruyter 2010
theorem coprime_odd_left_or_right {m n : ℕ} (hcop : Nat.Coprime m n) :
    m % 2 = 1 ∨ n % 2 = 1 := by
  by_contra h
  push_neg at h
  have hm2 : 2 ∣ m := Nat.dvd_of_mod_eq_zero (by omega)
  have hn2 : 2 ∣ n := Nat.dvd_of_mod_eq_zero (by omega)
  have h21 : 2 ∣ 1 := hcop.gcd_eq_one ▸ Nat.dvd_gcd hm2 hn2
  omega

/-- Because at least one of two coprime parameters `m, n` is odd, `(m - 1)(n - 1)`
    is always even, so `2 * seifertGenus m n = (m - 1) * (n - 1)` holds with no
    integer-division rounding loss. -/
-- Ref: [turaev2010] Turaev, "Quantum Invariants of Knots and 3-Manifolds," de Gruyter 2010
theorem two_mul_seifertGenus_of_coprime {m n : ℕ} (hcop : Nat.Coprime m n) :
    2 * seifertGenus m n = (m - 1) * (n - 1) := by
  unfold seifertGenus
  rcases Nat.eq_zero_or_pos m with rfl | hmpos
  · simp
  rcases Nat.eq_zero_or_pos n with rfl | hnpos
  · simp
  have hdvd : 2 ∣ (m - 1) * (n - 1) := by
    rcases coprime_odd_left_or_right hcop with hm_odd | hn_odd
    · exact dvd_mul_of_dvd_left ⟨(m - 1) / 2, by omega⟩ (n - 1)
    · exact dvd_mul_of_dvd_right ⟨(n - 1) / 2, by omega⟩ (m - 1)
  exact Nat.mul_div_cancel' hdvd

/-- Explicit parameter bounds for any coprime torus knot `T_{m,n}` (`2 ≤ m < n`)
    with Seifert genus `g(T_{m,n}) ≤ g`:
    `(m - 1)(n - 1) ≤ 2g`, `m ≤ 2g + 1`, and `n ≤ 2g + 1`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
theorem torus_knot_bounds_of_seifertGenus_le {g m n : ℕ}
    (hm : 2 ≤ m) (hmn : m < n) (hcop : Nat.Coprime m n)
    (hg : seifertGenus m n ≤ g) :
    (m - 1) * (n - 1) ≤ 2 * g ∧ m ≤ 2 * g + 1 ∧ n ≤ 2 * g + 1 := by
  have h2 : 2 * seifertGenus m n = (m - 1) * (n - 1) :=
    two_mul_seifertGenus_of_coprime hcop
  have hprod : (m - 1) * (n - 1) ≤ 2 * g := by omega
  have hn1_le : n - 1 ≤ (m - 1) * (n - 1) := by
    simpa using Nat.mul_le_mul_right (n - 1) (by omega : 1 ≤ m - 1)
  refine ⟨hprod, by omega, by omega⟩

/-- The set of nontrivial coprime torus-knot parameter pairs `(m, n)` (`2 ≤ m < n`,
    `gcd(m, n) = 1`) whose Seifert genus is at most `g`. -/
def torusKnotPairs (g : ℕ) : Set (ℕ × ℕ) :=
  { pq | 2 ≤ pq.1 ∧ pq.1 < pq.2 ∧ Nat.Coprime pq.1 pq.2 ∧ seifertGenus pq.1 pq.2 ≤ g }

/-- Computable finite enumeration of all coprime torus-knot generators up to
    Seifert genus `g`, cut out inside `[2, 2g + 1] × [2, 2g + 1]`. -/
def torusKnotFinset (g : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.Icc 2 (2 * g + 1) ×ˢ Finset.Icc 2 (2 * g + 1)).filter
    (fun pq => pq.1 < pq.2 ∧ Nat.Coprime pq.1 pq.2 ∧ seifertGenus pq.1 pq.2 ≤ g)

/-- Exact equivalence between membership in the computable `torusKnotFinset g`
    and the mathematical set `torusKnotPairs g`, valid for all `g : ℕ`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
theorem mem_torusKnotFinset_iff (g : ℕ) (pq : ℕ × ℕ) :
    pq ∈ torusKnotFinset g ↔ pq ∈ torusKnotPairs g := by
  unfold torusKnotFinset torusKnotPairs
  simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc, Set.mem_setOf_eq]
  constructor
  · rintro ⟨⟨⟨hm, _⟩, _⟩, hmn, hcop, hg⟩
    exact ⟨hm, hmn, hcop, hg⟩
  · rintro ⟨hm, hmn, hcop, hg⟩
    obtain ⟨_, hm_ub, hn_ub⟩ := torus_knot_bounds_of_seifertGenus_le hm hmn hcop hg
    exact ⟨⟨⟨hm, hm_ub⟩, ⟨by omega, hn_ub⟩⟩, hmn, hcop, hg⟩

/-- **Finiteness of the `T_{m,n}` generator set** (`prop:torus-knot-generators`):
    for **every** surface genus `g : ℕ`, the set `torusKnotPairs g` of coprime
    torus knots `T_{m,n}` (`2 ≤ m < n`, `gcd(m, n) = 1`, `g(T_{m,n}) ≤ g`) is
    finite (`Set.Finite`), witnessed explicitly by `torusKnotFinset g`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
-- Ref: [turaev2010] Turaev, "Quantum Invariants of Knots and 3-Manifolds," de Gruyter 2010
theorem torus_knot_generators_finite (g : ℕ) :
    (torusKnotPairs g).Finite ∧
    ∃ (S : Finset (ℕ × ℕ)),
      ∀ m n, 2 ≤ m → m < n → Nat.Coprime m n →
        seifertGenus m n ≤ g → (m, n) ∈ S := by
  have hfin : (torusKnotPairs g).Finite := by
    refine (torusKnotFinset g).finite_toSet.subset ?_
    intro pq hpq
    exact Finset.mem_coe.mpr ((mem_torusKnotFinset_iff g pq).mpr hpq)
  refine ⟨hfin, torusKnotFinset g, ?_⟩
  intro m n hm hmn hcop hg
  exact (mem_torusKnotFinset_iff g (m, n)).mpr ⟨hm, hmn, hcop, hg⟩

/-- The six nontrivial coprime torus knots `(m, n)` satisfying
    `(m - 1)(n - 1) ≤ 8` on Bring's surface (`g = 4`, `χ_eu = -6`). -/
def bringsTorusKnotFinset : Finset (ℕ × ℕ) :=
  {(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)}

/-- Full torus-knot seed set `𝒢` at genus `g`, adjoining the unknot `T_{1,0} = (1, 0)`
    to `torusKnotFinset g`. -/
def fullTorusGeneratorFinset (g : ℕ) : Finset (ℕ × ℕ) :=
  insert (1, 0) (torusKnotFinset g)

/-- **Exact enumeration at Bring's genus `g = 4`**:
    `torusKnotFinset 4` consists of the exact six coprime pairs
    `{(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)}`, and adjoining the
    unknot `T_{1,0} = (1, 0)` gives `|𝒢| = 7`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
theorem brings_torus_knot_generators_eq :
    torusKnotFinset 4 = bringsTorusKnotFinset ∧
    (torusKnotFinset 4).card = 6 ∧
    (1, 0) ∉ torusKnotFinset 4 ∧
    (fullTorusGeneratorFinset 4).card = 7 := by
  decide

/-- The crossing number `min (m (n - 1)) (n (m - 1))` of a torus knot `T_{m,n}`. -/
def torusCrossingNumber (m n : ℕ) : ℕ := min (m * (n - 1)) (n * (m - 1))

/-- A coprime torus knot with `2 ≤ m < n` has Seifert genus `4` exactly for `(2, 9)` and `(3, 5)`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
theorem seifertGenus_eq_four_iff {m n : ℕ} (hm : 2 ≤ m) (hmn : m < n) (hcop : Nat.Coprime m n) :
    seifertGenus m n = 4 ↔ (m = 2 ∧ n = 9) ∨ (m = 3 ∧ n = 5) := by
  constructor
  · intro h
    have hmem : (m, n) ∈ bringsTorusKnotFinset := by
      rw [← brings_torus_knot_generators_eq.1, mem_torusKnotFinset_iff]
      exact ⟨hm, hmn, hcop, h.le⟩
    simp only [bringsTorusKnotFinset, Finset.mem_insert, Finset.mem_singleton,
      Prod.mk.injEq] at hmem
    rcases hmem with h' | h' | h' | h' | h' | h' <;> obtain ⟨rfl, rfl⟩ := h' <;>
      simp_all [seifertGenus]
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> rfl

/-- **`prop:torus-knot-generators`, bundled.** Over every nontrivial commutative ring, a perfect
    form of rank `2k` that is the restriction of a form of rank `2G` has `k ≤ G`, and the standard
    alternating form of rank `2k` is such a restriction of the one of rank `2G` exactly when
    `k ≤ G`.  The coprime torus knots of Seifert genus at most `G` are finite in number, at `G = 4`
    they are exactly the six pairs `bringsTorusKnotFinset`, and with the unknot there are seven.
    Genus exactly `4` holds for `(2, 9)` and `(3, 5)` only, with crossing numbers `9` and `10`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
theorem torus_knot_generators (R : Type*) [CommRing R] [Nontrivial R] :
    (∀ (M N : Type) [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
      [Module.Finite R N] (k G : ℕ), Module.finrank R M = 2 * k → Module.finrank R N = 2 * G →
      ∀ (B : M →ₗ[R] M →ₗ[R] R) (J : N →ₗ[R] N →ₗ[R] R) (f : M →ₗ[R] N),
        B.IsPerfPair → (∀ x y, J (f x) (f y) = B x y) → k ≤ G) ∧
    (∀ k G : ℕ, (∃ f : ((Fin k → R) × (Fin k → R)) →ₗ[R] ((Fin G → R) × (Fin G → R)),
      ∀ x y, standardForm R G (f x) (f y) = standardForm R k x y) ↔ k ≤ G) ∧
    (∀ G : ℕ, (torusKnotPairs G).Finite) ∧
    (∀ pq : ℕ × ℕ, pq ∈ torusKnotPairs 4 ↔ pq ∈ bringsTorusKnotFinset) ∧
    (fullTorusGeneratorFinset 4).card = 7 ∧
    (∀ m n : ℕ, 2 ≤ m → m < n → Nat.Coprime m n →
      (seifertGenus m n = 4 ↔ (m = 2 ∧ n = 9) ∨ (m = 3 ∧ n = 5))) ∧
    torusCrossingNumber 2 9 = 9 ∧ torusCrossingNumber 3 5 = 10 := by
  obtain ⟨hEq, -, -, h7⟩ := brings_torus_knot_generators_eq
  refine ⟨fun _ _ _ _ _ _ _ _ _ hM hN B J f hB h => genus_le_of_form_restricts hM hN B J f hB h,
    fun _ _ => standard_form_restricts_iff, fun G => (torus_knot_generators_finite G).1,
    fun pq => ?_, h7, fun _ _ => seifertGenus_eq_four_iff, rfl, rfl⟩
  rw [← mem_torusKnotFinset_iff, hEq]

/-- **`prop:torus-knot-generators`, every item.** For coprime `m, n` the genus bound
`g(T_{m,n}) ≤ g` is the constraint `(m − 1)(n − 1) ≤ 2g`; only finitely many pairs `2 ≤ m < n`
satisfy it. At `g = 4` it reads `(m − 1)(n − 1) ≤ 8`, and the coprime pairs `2 ≤ m < n` that satisfy
it are exactly `(2,3), (2,5), (2,7), (2,9), (3,4), (3,5)`: six pairs. The unknot `(1, 0)` is not
among them and has genus `0`, so with it there are seven generators. Genus `4` is
Euler characteristic `2 − 2g = −6`. -/
theorem torus_knot_generators_every_item :
    (∀ g m n : ℕ, Nat.Coprime m n → (seifertGenus m n ≤ g ↔ (m - 1) * (n - 1) ≤ 2 * g)) ∧
    (∀ g : ℕ, (torusKnotPairs g).Finite) ∧
    (∀ m n : ℕ, (2 ≤ m ∧ m < n ∧ Nat.Coprime m n ∧ (m - 1) * (n - 1) ≤ 8) ↔
      (m, n) ∈ ({(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)} : Finset (ℕ × ℕ))) ∧
    ({(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)} : Finset (ℕ × ℕ)).card = 6 ∧
    seifertGenus 1 0 = 0 ∧
    (insert (1, 0) (torusKnotFinset 4)).card = 7 ∧
    ∀ g : ℕ, (2 - 2 * (g : ℤ) = -6 ↔ g = 4) := by
  have key : ∀ g m n : ℕ, Nat.Coprime m n →
      (seifertGenus m n ≤ g ↔ (m - 1) * (n - 1) ≤ 2 * g) := fun g m n h => by
    have := two_mul_seifertGenus_of_coprime h; omega
  refine ⟨key, fun g => (torus_knot_generators_finite g).1, fun m n => ?_, by decide, by decide,
    brings_torus_knot_generators_eq.2.2.2, fun g => by omega⟩
  have h := torus_knot_generators.2.1 (m, n)
  rw [show ({(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)} : Finset (ℕ × ℕ)) =
    bringsTorusKnotFinset from rfl, ← h]
  exact ⟨fun ⟨a, b, c, d⟩ => ⟨a, b, c, (key 4 m n c).2 d⟩,
    fun ⟨a, b, c, d⟩ => ⟨a, b, c, (key 4 m n c).1 d⟩⟩

end QOU.Torsion
