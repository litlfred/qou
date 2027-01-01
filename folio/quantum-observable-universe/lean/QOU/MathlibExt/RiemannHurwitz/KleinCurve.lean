import QOU.MathlibExt.RiemannHurwitz.QuadraticOverLine

/-!
# Klein's curve from its automorphisms

`IsKlein k u v`: `E = k(u, v)` with `u³ v + v³ + u = 0`, the function field of Klein's quartic
`X³ Y + Y³ Z + Z³ X = 0`.

* `isKlein_or_quadratic`: a function field `k(x, y)` with `y⁷ = xᵃ (x - 1)ᵇ`, `1 ≤ a, b ≤ 6` and
  `7 ∤ a + b`, is that of Klein's quartic, or it is `k(w, s)` with `s² = ± s ± w⁷`.
* `exists_isKlein`: a curve of genus 3 with more than 8 Weierstrass points and an automorphism of
  order 7 is Klein's quartic.

Proof of the second. An automorphism of order 7 has 3 fixed points and a quotient of genus 0. So
the function field is `k(x, y)` with `y⁷ = xᵃ (x - 1)ᵇ`. In the case `s² = ± s ± w⁷` the curve has at
most 8 Weierstrass points.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction IntermediateField

namespace RiemannRoch

/-- `E` is the function field of Klein's quartic, in the affine coordinates `u, v`. -/
structure IsKlein (k : Type*) {E : Type*} [Field k] [Field E] [Algebra k E] (u v : E) : Prop where
  eq : u ^ 3 * v + v ^ 3 + u = 0
  gen : adjoin k {u, v} = ⊤
  trans : Transcendental k v

section algebra

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- `E = k(w, s)` with `s² = ± s ± w⁷`. -/
def IsQuadratic (k : Type*) {E : Type*} [Field k] [Field E] [Algebra k E] : Prop :=
  ∃ w s : E, ∃ a b : k, Transcendental k w ∧ s ^ 2 = algebraMap k E a * s + algebraMap k E b * w ^ 7 ∧
    adjoin k {w, s} = ⊤

/-- A function with a power that is a nonconstant polynomial in a transcendental function is
transcendental. -/
theorem transcendental_of_pow [IsAlgClosed k] {x w : E} (hx : Transcendental k x) {n : ℕ} {q : k[X]}
    (hq : q.natDegree ≠ 0) (h : w ^ n = aeval x q) : Transcendental k w := fun ha => by
  have hi : IsIntegral k w := ha.isIntegral
  obtain ⟨c, hc⟩ : ∃ c : k, algebraMap k E c = w := by
    have h1 := IsAlgClosed.degree_eq_one_of_irreducible k (minpoly.irreducible hi)
    exact minpoly.mem_range_of_degree_eq_one k w h1
  have h2 : aeval x (q - C (c ^ n)) = 0 := by
    rw [map_sub, aeval_C, map_pow, hc, ← h, sub_self]
  have h3 : q - C (c ^ n) = 0 := by
    by_contra h0
    exact hx ⟨_, h0, h2⟩
  rw [sub_eq_zero.1 h3, natDegree_C] at hq
  exact hq rfl

/-- Two sets of generators, by membership. -/
theorem adjoin_pair_eq_top {x y w s : E} (h : adjoin k {x, y} = ⊤)
    (hx : x ∈ adjoin k {w, s}) (hy : y ∈ adjoin k {w, s}) : adjoin k {w, s} = ⊤ := by
  rw [eq_top_iff, ← h, adjoin_le_iff]
  rintro z (rfl | rfl)
  · exact hx
  · exact hy

theorem mem_left (w s : E) : w ∈ adjoin k {w, s} := subset_adjoin _ _ (by simp)

theorem mem_right (w s : E) : s ∈ adjoin k {w, s} := subset_adjoin _ _ (by simp)

/-- Klein's quartic as the cyclic cover `v⁷ = -z (z - 1)²`. -/
theorem isKlein_of_cover [IsAlgClosed k] {z v : E} (hz : Transcendental k z)
    (h : v ^ 7 = -(z * (z - 1) ^ 2)) (hgen : adjoin k {z, v} = ⊤) :
    IsKlein k (v ^ 3 / (z - 1)) v := by
  have hz1 : z - 1 ≠ 0 := fun h0 => hz (by rw [sub_eq_zero.1 h0]; exact isAlgebraic_one)
  have hz0 : z ≠ 0 := fun h0 => hz (h0 ▸ isAlgebraic_zero)
  have hv : v ≠ 0 := by
    rintro rfl
    rw [zero_pow (by norm_num)] at h
    exact mul_ne_zero hz0 (pow_ne_zero 2 hz1) (neg_eq_zero.1 h.symm)
  have e : (v ^ 3 / (z - 1)) ^ 2 * v = -z := by
    rw [div_pow, div_mul_eq_mul_div, div_eq_iff (pow_ne_zero 2 hz1)]
    linear_combination h
  refine ⟨?_, ?_, ?_⟩
  · have e2 : v ^ 3 = (v ^ 3 / (z - 1)) * (z - 1) := (div_mul_cancel₀ _ hz1).symm
    calc _ = (v ^ 3 / (z - 1)) * ((v ^ 3 / (z - 1)) ^ 2 * v) + v ^ 3 + v ^ 3 / (z - 1) := by ring
      _ = (v ^ 3 / (z - 1)) * (-z) + (v ^ 3 / (z - 1)) * (z - 1) + v ^ 3 / (z - 1) := by
        rw [e, ← e2]
      _ = 0 := by ring
  · refine adjoin_pair_eq_top hgen ?_ (mem_right _ _)
    have h1 := neg_mem (mul_mem (pow_mem (mem_left (k := k) (v ^ 3 / (z - 1)) v) 2)
      (mem_right (k := k) (v ^ 3 / (z - 1)) v))
    rwa [e, neg_neg] at h1
  · refine transcendental_of_pow hz (n := 7) (q := -(X * (X - 1) ^ 2)) ?_ ?_
    · have : (X * (X - 1) ^ 2 : k[X]).natDegree = 3 := by compute_degree!
      rw [natDegree_neg, this]; norm_num
    · rw [h]; simp

/-- Change of exponents: `Y² = yᵘ / (xⁱ (x - 1)ʲ)`. -/
theorem change_exponents {x y : E} (hx : x ≠ 0) (hx1 : x - 1 ≠ 0) (hy : y ≠ 0) {a b : ℕ}
    (h : y ^ 7 = x ^ a * (x - 1) ^ b) (hgen : adjoin k {x, y} = ⊤) {u v l i j a' b' : ℕ}
    (huv : u * v = 1 + 7 * l) (ha : u * a = 7 * i + a') (hb : u * b = 7 * j + b') :
    ∃ z : E, z ^ 7 = x ^ a' * (x - 1) ^ b' ∧ adjoin k {x, z} = ⊤ := by
  have hd : x ^ i * (x - 1) ^ j ≠ 0 := mul_ne_zero (pow_ne_zero _ hx) (pow_ne_zero _ hx1)
  refine ⟨y ^ u / (x ^ i * (x - 1) ^ j), ?_, ?_⟩
  · rw [div_pow, div_eq_iff (pow_ne_zero _ hd), ← pow_mul, mul_comm u 7, pow_mul, h, mul_pow,
      ← pow_mul, ← pow_mul, mul_comm a u, mul_comm b u, ha, hb]
    ring
  · set z := y ^ u / (x ^ i * (x - 1) ^ j) with hz
    have mx : x ∈ adjoin k {x, z} := mem_left x z
    have mz : z ∈ adjoin k {x, z} := mem_right x z
    have mx1 : x - 1 ∈ adjoin k {x, z} := sub_mem mx (one_mem _)
    refine adjoin_pair_eq_top hgen mx ?_
    have e : y = (z * (x ^ i * (x - 1) ^ j)) ^ v / (x ^ a * (x - 1) ^ b) ^ l := by
      rw [hz, div_mul_cancel₀ _ hd, ← h, eq_div_iff (pow_ne_zero _ (pow_ne_zero _ hy)), ← pow_mul,
        ← pow_mul, huv, pow_add, pow_one]
    rw [e]
    exact div_mem (pow_mem (mul_mem mz (mul_mem (pow_mem mx _) (pow_mem mx1 _))) _)
      (pow_mem (mul_mem (pow_mem mx _) (pow_mem mx1 _)) _)

/-- The exponents up to multiplication by a unit modulo 7. -/
theorem exponents_mod_seven : ∀ a ∈ Finset.Icc 1 6, ∀ b ∈ Finset.Icc 1 6, ¬ 7 ∣ a + b →
    ∃ u ∈ Finset.Icc 1 6, ∃ v ∈ Finset.Icc 1 6, u * v % 7 = 1 ∧
      ((u * a % 7, u * b % 7) = (1, 1) ∨ (u * a % 7, u * b % 7) = (1, 5) ∨
        (u * a % 7, u * b % 7) = (5, 1) ∨ (u * a % 7, u * b % 7) = (1, 2) ∨
        (u * a % 7, u * b % 7) = (2, 1)) := by decide

/-- **Cyclic covers of degree 7 with three branch points.** -/
theorem isKlein_or_quadratic [IsAlgClosed k] {x y : E} (hx : Transcendental k x) (hy : y ≠ 0)
    {a b : ℕ} (ha : a ∈ Finset.Icc 1 6) (hb : b ∈ Finset.Icc 1 6) (hab : ¬ 7 ∣ a + b)
    (h : y ^ 7 = x ^ a * (x - 1) ^ b) (hgen : adjoin k {x, y} = ⊤) :
    (∃ u v : E, IsKlein k u v) ∨ IsQuadratic k (E := E) := by
  have hx1 : x - 1 ≠ 0 := fun h0 => hx (by rw [sub_eq_zero.1 h0]; exact isAlgebraic_one)
  have hx0 : x ≠ 0 := fun h0 => hx (h0 ▸ isAlgebraic_zero)
  obtain ⟨u, -, v, -, huv, hc⟩ := exponents_mod_seven a ha b hb hab
  obtain ⟨z, hz, hg⟩ := change_exponents hx0 hx1 hy h hgen (u := u) (v := v) (l := u * v / 7)
    (i := u * a / 7) (j := u * b / 7) (a' := u * a % 7) (b' := u * b % 7)
    (by omega) (by omega) (by omega)
  simp only [Prod.mk.injEq] at hc
  have mx : x ∈ adjoin k {x, z} := mem_left x z
  rcases hc with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2] at hz
  · refine .inr ⟨z, x, 1, 1, ?_, ?_, ?_⟩
    · refine transcendental_of_pow hx (n := 7) (q := X * (X - 1)) ?_ (by rw [hz]; simp)
      have : (X * (X - 1) : k[X]).natDegree = 2 := by compute_degree!
      rw [this]; norm_num
    · rw [map_one, hz]; ring
    · rw [Set.pair_comm]; exact hg
  · -- `w = z / (x - 1)`, `s = 1 / (x - 1)`
    have e : (z / (x - 1)) ^ 7 = ((x - 1)⁻¹) ^ 2 + (x - 1)⁻¹ := by
      rw [div_pow, hz]
      simp only [div_eq_mul_inv, ← inv_pow]
      have e := mul_inv_cancel₀ hx1
      linear_combination ((x - 1)⁻¹ * (1 + (x - 1) * (x - 1)⁻¹ + ((x - 1) * (x - 1)⁻¹) ^ 2
          + ((x - 1) * (x - 1)⁻¹) ^ 3 + ((x - 1) * (x - 1)⁻¹) ^ 4 + ((x - 1) * (x - 1)⁻¹) ^ 5)
        + (x - 1)⁻¹ ^ 2 * (1 + (x - 1) * (x - 1)⁻¹ + ((x - 1) * (x - 1)⁻¹) ^ 2
          + ((x - 1) * (x - 1)⁻¹) ^ 3 + ((x - 1) * (x - 1)⁻¹) ^ 4)) * e
    refine .inr ⟨z / (x - 1), (x - 1)⁻¹, -1, 1, ?_, ?_, ?_⟩
    · refine transcendental_of_pow (x := (x - 1)⁻¹) (fun h0 => hx ?_) (n := 7) (q := X ^ 2 + X) ?_
        (by rw [e]; simp)
      · have := (IsAlgebraic.inv_iff.1 h0).add (isAlgebraic_one (R := k))
        rwa [sub_add_cancel] at this
      · have : (X ^ 2 + X : k[X]).natDegree = 2 := by compute_degree!
        rw [this]; norm_num
    · rw [e, map_neg, map_one]; ring
    · have m1 := mem_left (k := k) (z / (x - 1)) (x - 1)⁻¹
      have m2 := mem_right (k := k) (z / (x - 1)) (x - 1)⁻¹
      have m3 : x - 1 ∈ adjoin k {z / (x - 1), (x - 1)⁻¹} := by
        have := inv_mem m2; rwa [inv_inv] at this
      refine adjoin_pair_eq_top hg ?_ ?_
      · have := add_mem m3 (one_mem (adjoin k {z / (x - 1), (x - 1)⁻¹}))
        rwa [sub_add_cancel] at this
      · have := mul_mem m1 m3
        rwa [div_mul_cancel₀ _ hx1] at this
  · -- `w = z / x`, `s = 1 / x`
    have e : (z / x) ^ 7 = x⁻¹ - (x⁻¹) ^ 2 := by
      rw [div_pow, hz]
      simp only [div_eq_mul_inv, ← inv_pow]
      have e := mul_inv_cancel₀ hx0
      linear_combination (x⁻¹ * (1 + x * x⁻¹ + (x * x⁻¹) ^ 2 + (x * x⁻¹) ^ 3 + (x * x⁻¹) ^ 4
          + (x * x⁻¹) ^ 5) - x⁻¹ ^ 2 * (1 + x * x⁻¹ + (x * x⁻¹) ^ 2 + (x * x⁻¹) ^ 3
          + (x * x⁻¹) ^ 4)) * e
    refine .inr ⟨z / x, x⁻¹, 1, -1, ?_, ?_, ?_⟩
    · refine transcendental_of_pow (x := x⁻¹) (fun h0 => hx (IsAlgebraic.inv_iff.1 h0)) (n := 7)
        (q := X - X ^ 2) ?_ (by rw [e]; simp)
      have : (X - X ^ 2 : k[X]).natDegree = 2 := by compute_degree!
      rw [this]; norm_num
    · rw [e, map_neg, map_one]; ring
    · have m1 := mem_left (k := k) (z / x) x⁻¹
      have m2 := mem_right (k := k) (z / x) x⁻¹
      have m3 : x ∈ adjoin k {z / x, x⁻¹} := by
        have := inv_mem m2; rwa [inv_inv] at this
      refine adjoin_pair_eq_top hg m3 ?_
      have := mul_mem m1 m3
      rwa [div_mul_cancel₀ _ hx0] at this
  · refine .inl ⟨_, -z, isKlein_of_cover hx ?_ ?_⟩
    · linear_combination -hz
    · refine adjoin_pair_eq_top hg (mem_left _ _) ?_
      have := neg_mem (mem_right (k := k) x (-z))
      rwa [neg_neg] at this
  · refine .inl ⟨_, z, isKlein_of_cover (z := 1 - x) (fun h0 => hx ?_) ?_ ?_⟩
    · have := (isAlgebraic_one (R := k)).sub h0
      rwa [sub_sub_cancel] at this
    · linear_combination hz
    · refine adjoin_pair_eq_top hg ?_ (mem_right _ _)
      have := sub_mem (one_mem _) (mem_left (k := k) (1 - x) z)
      rwa [sub_sub_cancel] at this

/-- A cover `yᵖ = P(x)` with two finite branch points, normalised to 0 and 1. -/
theorem exists_two_points [IsAlgClosed k] {p : ℕ} (hp : 0 < p) {x y : E}
    {P : k[X]} (hx : Transcendental k x) (hP : P.Monic) (h : y ^ p = aeval x P) (hy : y ≠ 0)
    (hgen : adjoin k {x, y} = ⊤) (hmult : ∀ c, P.rootMultiplicity c < p)
    (h2 : {c | P.IsRoot c}.ncard = 2) :
    ∃ (x' y' : E) (a b : ℕ), Transcendental k x' ∧ y' ≠ 0 ∧ 0 < a ∧ a < p ∧ 0 < b ∧ b < p ∧
      a + b = P.natDegree ∧ y' ^ p = x' ^ a * (x' - 1) ^ b ∧ adjoin k {x', y'} = ⊤ := by
  obtain ⟨c₁, c₂, hc, hR⟩ := Set.ncard_eq_two.1 h2
  have hd : c₂ - c₁ ≠ 0 := sub_ne_zero.2 hc.symm
  have hroot : ∀ c ∈ {c | P.IsRoot c}, 0 < P.rootMultiplicity c := fun c hc' =>
    (rootMultiplicity_pos hP.ne_zero).2 hc'
  have hprod : P = (X - C c₁) ^ P.rootMultiplicity c₁ * (X - C c₂) ^ P.rootMultiplicity c₂ := by
    have hinj : Function.Injective ![c₁, c₂] := by
      intro i j hij
      fin_cases i <;> fin_cases j
      · rfl
      · exact absurd hij hc
      · exact absurd hij.symm hc
      · rfl
    have h3 := eq_prod_rootMultiplicity hinj hP fun a ha => by
      have h4 : a ∈ {c | P.IsRoot c} := ha
      rw [hR] at h4
      rcases h4 with rfl | rfl
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
    rwa [Fin.prod_univ_two] at h3
  have hdeg : P.rootMultiplicity c₁ + P.rootMultiplicity c₂ = P.natDegree := by
    conv_rhs => rw [hprod]
    rw [natDegree_mul (pow_ne_zero _ (X_sub_C_ne_zero _)) (pow_ne_zero _ (X_sub_C_ne_zero _)),
      natDegree_pow, natDegree_pow, natDegree_X_sub_C, natDegree_X_sub_C, mul_one, mul_one]
  set a := P.rootMultiplicity c₁
  set b := P.rootMultiplicity c₂
  obtain ⟨r, hr⟩ := IsAlgClosed.exists_pow_nat_eq ((c₂ - c₁) ^ (a + b)) hp
  have hr0 : r ≠ 0 := fun h0 => by
    rw [h0, zero_pow hp.ne'] at hr
    exact pow_ne_zero _ hd hr.symm
  have hd' : algebraMap k E (c₂ - c₁) ≠ 0 := (_root_.map_ne_zero _).2 hd
  have hr' : algebraMap k E r ≠ 0 := (_root_.map_ne_zero _).2 hr0
  have e1 : (x - algebraMap k E c₁) / algebraMap k E (c₂ - c₁) - 1 =
      (x - algebraMap k E c₂) / algebraMap k E (c₂ - c₁) := by
    rw [div_sub_one hd', map_sub]; congr 1; ring
  refine ⟨(x - algebraMap k E c₁) / algebraMap k E (c₂ - c₁), y / algebraMap k E r, a, b, ?_,
    div_ne_zero hy hr', hroot _ (by rw [hR]; simp), hmult _, hroot _ (by rw [hR]; simp), hmult _,
    hdeg, ?_, ?_⟩
  · intro h0
    have h3 := (h0.mul (isAlgebraic_algebraMap (R := k) (A := E) (c₂ - c₁))).add
      (isAlgebraic_algebraMap (R := k) (A := E) c₁)
    rw [div_mul_cancel₀ _ hd', sub_add_cancel] at h3
    exact hx h3
  · rw [e1, div_pow, div_pow, div_pow, div_mul_div_comm, ← pow_add, ← map_pow, ← map_pow, hr, h]
    congr 1
    conv_lhs => rw [hprod]
    simp
  · set w := (x - algebraMap k E c₁) / algebraMap k E (c₂ - c₁) with hw
    set z := y / algebraMap k E r with hz
    refine adjoin_pair_eq_top hgen ?_ ?_
    · have := add_mem (mul_mem (mem_left (k := k) w z)
        ((adjoin k {w, z}).algebraMap_mem (c₂ - c₁))) ((adjoin k {w, z}).algebraMap_mem c₁)
      rwa [hw, div_mul_cancel₀ _ hd', sub_add_cancel] at this
    · have := mul_mem (mem_right (k := k) w z) ((adjoin k {w, z}).algebraMap_mem r)
      rwa [hz, div_mul_cancel₀ _ hr'] at this

end algebra

section curve

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- Riemann–Hurwitz for an automorphism of prime order. -/
theorem hurwitz_prime {σ : E ≃ₐ[k] E} {p : ℕ} [hp : Fact p.Prime] (hσ : orderOf σ = p) :
    ∃ g', IsQuotientGenus k (Subgroup.zpowers σ) (genus k E) g' ∧
      (2 * genus k E - 2 : ℤ) = p * (2 * g' - 2) + (p - 1 : ℕ) * fixCount σ := by
  obtain ⟨g', hq, -, h⟩ := hurwitz_powers (k := k) hp.out.pos hσ
  refine ⟨g', hq, ?_⟩
  have hF : ∀ i ∈ Finset.Ico 1 p, (fixCount (σ ^ i) : ℤ) = fixCount σ := fun i hi => by
    rw [Finset.mem_Ico] at hi
    have hc : Nat.Coprime i p := (Nat.coprime_of_lt_prime (by omega) hi.2 hp.out).symm
    obtain ⟨b, -, hb⟩ := Nat.exists_mul_mod_eq_one_of_coprime hc hp.out.one_lt
    have := fixCount_pow_eq hσ (i := i) (j := 1) b i
      (by rw [hb, Nat.mod_eq_of_lt hp.out.one_lt]) (by rw [one_mul])
    rw [this, pow_one]
  rw [h, Finset.sum_congr rfl hF, Finset.sum_const, Nat.card_Ico, nsmul_eq_mul]

omit [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] in
theorem exists_primitiveRoot {n : ℕ} (hn : n ≠ 0) : ∃ ζ : k, IsPrimitiveRoot ζ n := by
  haveI : NeZero (n : k) := ⟨Nat.cast_ne_zero.2 hn⟩
  obtain ⟨ζ, hr⟩ := IsAlgClosed.exists_root (cyclotomic n k)
    (by rw [degree_cyclotomic]; exact_mod_cast (Nat.totient_pos.2 (Nat.pos_of_ne_zero hn)).ne')
  exact ⟨ζ, isRoot_cyclotomic_iff.1 hr⟩

/-- **Klein's quartic from an automorphism of order 7.** A curve of genus 3 with more than 8
Weierstrass points and an automorphism of order 7 is Klein's quartic. -/
theorem exists_isKlein (hg : genus k E = 3) (hW : 8 < (weierstrassSet k E (genus k E)).ncard)
    {σ : E ≃ₐ[k] E} (hσ : orderOf σ = 7) : ∃ u v : E, IsKlein k u v := by
  haveI : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  obtain ⟨g', hq, hRH⟩ := hurwitz_prime hσ
  rw [hg] at hRH
  push_cast at hRH
  obtain ⟨rfl, hr⟩ : g' = 0 ∧ fixCount σ = 3 := by omega
  obtain ⟨ν₀, hν⟩ : (fixedBy (curvePoints k E) σ).Nonempty :=
    Set.nonempty_of_ncard_ne_zero (by rw [fixCount] at hr; omega)
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 7 ≠ 0)
  obtain ⟨x, y, P, m⟩ := exists_cyclicModel hσ hq hν hζ.pow_eq_one
  have h1 := m.card_roots hσ hq hν hζ
  obtain ⟨x', y', a, b, hx, hy, ha, ha', hb, hb', hab, hrel, hgen⟩ :=
    exists_two_points (by norm_num) m.trans m.monic m.rel m.ne_zero
      (m.gen (by norm_num) hσ hζ) m.mult (by omega)
  rcases isKlein_or_quadratic hx hy (Finset.mem_Icc.2 ⟨ha, by omega⟩) (Finset.mem_Icc.2 ⟨hb, by omega⟩)
    (hab ▸ m.not_dvd_natDegree hν hζ) hrel hgen with h | ⟨w, s, c, d, hw, h2, h3⟩
  · exact h
  · have h4 := ncard_weierstrass_le (by omega) hw (IntermediateField.algebraMap_mem _ c)
      (mul_mem (IntermediateField.algebraMap_mem _ d) (pow_mem (mem_adjoin_simple_self k w) 7)) h2 h3
    omega

/-- **168 automorphisms: Klein's quartic.** -/
theorem exists_isKlein_of_card (hg : genus k E = 3)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (G : Subgroup (E ≃ₐ[k] E)) [Finite G] (hG : Nat.card G = 168) : ∃ u v : E, IsKlein k u v := by
  haveI : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  obtain ⟨σ, hσ⟩ := exists_prime_orderOf_dvd_card' (G := G) 7 (by rw [hG]; norm_num)
  refine exists_isKlein hg (by rw [hcard, hg]; norm_num) (σ := σ.1) ?_
  rw [Subgroup.orderOf_coe, hσ]

end curve

end RiemannRoch
