import Mathlib.Algebra.Polynomial.Div
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.FieldTheory.Finite.Basic

/-!
# Thakur's Γ at finite level: distribution and reflection

Archimedean step: none (∞-adic completion of F_q(θ))

Let `F = F_q`, `A = F[X]`, `A_{<d}` the polynomials of degree `< d` (`q^d` of them). Thakur's
geometric Γ-function (Thakur, Ann. of Math. 133 (1991); survey "Gamma functions for function
fields", Rochester) is the limit `d → ∞` of products over `A_{<d}`. At finite `d` its two
standard functional equations are identities of finite products, proved here with no analysis:

* `prod_polysLT_add`: for `g` monic of degree `e`, `(β, a) ↦ g a + β` is a bijection
  `A_{<e} × A_{<d} ≃ A_{<d+e}` (division algorithm);
* `carlitzP_distribution`: with `P_d(z) = ∏_{b ∈ A_{<d}} (z − b)`,
  `P_{d+e}(z) = ∏_{deg β < e} g^{q^d} P_d((z − β)/g)` (multiplication/distribution);
* `thakurPi_reflection`: with `Π_d(z) = ∏_{a monic, deg a < d} (1 + z/a)⁻¹` and
  `E_d(z) = z ∏_{b ≠ 0, deg b < d} (1 − z/b)`, `∏_{c ∈ F^×} Π_d(c z) = z / E_d(z)` (reflection);
* `carlitzE_mul_eq_carlitzP`: `E_d · ∏_{b≠0} (−b) = P_d`, so both identities are about one
  `F`-linear polynomial;
* `prod_nonzeroLT_one`: Wilson, `∏_{c ∈ F^×} c = −1`.

As `d → ∞`, `E_d(z) → e_C(π̃ z)/π̃` (Carlitz product formula), and the reflection identity
becomes Thakur's `∏_{c ∈ F_q^×} Π(c z) = π̃ z / e_C(π̃ z)`. The limit is in `C_∞` and is not
formalised; `π̃` and `e_C` enter only through it.

Sorry-free, axiom-free.
-/

open Polynomial

namespace FunctionField



variable (F : Type*) [Field F] [Fintype F] [DecidableEq F]

/-- `A_{<d}`: the polynomials of degree `< d`, as a finset. -/
noncomputable def polysLT (d : ℕ) : Finset F[X] :=
  Finset.univ.image fun v : Fin d → F => ((degreeLTEquiv F d).symm v : F[X])

variable {F}

theorem mem_polysLT {d : ℕ} {a : F[X]} : a ∈ polysLT F d ↔ a.degree < d := by
  rw [← mem_degreeLT (R := F)]
  constructor
  · intro h
    obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp h
    exact ((degreeLTEquiv F d).symm v).2
  · intro h
    exact Finset.mem_image.mpr ⟨degreeLTEquiv F d ⟨a, h⟩, Finset.mem_univ _, by simp⟩

theorem card_polysLT (d : ℕ) : (polysLT F d).card = Fintype.card F ^ d := by
  rw [polysLT, Finset.card_image_of_injective _
    (fun v w h => (degreeLTEquiv F d).symm.injective (Subtype.val_injective h))]
  simp

theorem zero_mem_polysLT (d : ℕ) : (0 : F[X]) ∈ polysLT F d :=
  mem_polysLT.mpr (by rw [degree_zero]; exact WithBot.bot_lt_coe d)

omit [Fintype F] in
omit [DecidableEq F] in
theorem degree_mul_add_lt {g a β : F[X]} {d e : ℕ} (hg : g.Monic) (hge : g.natDegree = e)
    (ha : a.degree < d) (hβ : β.degree < e) : (g * a + β).degree < ((d + e : ℕ) : WithBot ℕ) := by
  refine lt_of_le_of_lt (degree_add_le _ _) (max_lt ?_ (lt_of_lt_of_le hβ (by exact_mod_cast Nat.le_add_left e d)))
  rcases eq_or_ne a 0 with rfl | ha0
  · rw [mul_zero, degree_zero]; exact WithBot.bot_lt_coe _
  · rw [degree_mul, degree_eq_natDegree hg.ne_zero, degree_eq_natDegree ha0, hge]
    rw [degree_eq_natDegree ha0] at ha
    have : a.natDegree < d := by exact_mod_cast ha
    exact_mod_cast (by omega : e + a.natDegree < d + e)

omit [Fintype F] in
omit [DecidableEq F] in
theorem degree_divByMonic_lt_of {g b : F[X]} {d e : ℕ} (hg : g.Monic) (hge : g.natDegree = e)
    (hb : b.degree < ((d + e : ℕ) : WithBot ℕ)) : (b /ₘ g).degree < d := by
  rcases eq_or_ne (b /ₘ g) 0 with h | h
  · rw [h]; exact WithBot.bot_lt_coe _
  · have hb0 : b ≠ 0 := by rintro rfl; simp at h
    have hdeg : ¬ b.degree < g.degree := fun hlt => h ((divByMonic_eq_zero_iff hg).mpr hlt)
    rw [degree_eq_natDegree h, natDegree_divByMonic _ hg, hge]
    rw [degree_eq_natDegree hb0] at hb
    have h1 : b.natDegree < d + e := by exact_mod_cast hb
    rw [degree_eq_natDegree hb0, degree_eq_natDegree hg.ne_zero, hge] at hdeg
    have h2 : e ≤ b.natDegree := by
      by_contra hc; exact hdeg (by exact_mod_cast (not_le.mp hc))
    exact_mod_cast (by omega : b.natDegree - e < d)

/-- **Division-algorithm distribution.** For `g` monic of degree `e`, the map
`(β, a) ↦ g * a + β` is a bijection `A_{<e} × A_{<d} ≃ A_{<d+e}`; hence any product
over `A_{<d+e}` splits as a double product. -/
theorem prod_polysLT_add {M : Type*} [CommMonoid M] (f : F[X] → M) {g : F[X]} {d e : ℕ}
    (hg : g.Monic) (hge : g.natDegree = e) :
    ∏ b ∈ polysLT F (d + e), f b = ∏ β ∈ polysLT F e, ∏ a ∈ polysLT F d, f (g * a + β) := by
  rw [← Finset.prod_product']
  symm
  refine Finset.prod_nbij' (fun x => g * x.2 + x.1) (fun b => (b %ₘ g, b /ₘ g)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨β, a⟩ hx
    rw [Finset.mem_product, mem_polysLT, mem_polysLT] at hx
    exact mem_polysLT.mpr (degree_mul_add_lt hg hge hx.2 hx.1)
  · intro b hb
    rw [mem_polysLT] at hb
    rw [Finset.mem_product, mem_polysLT, mem_polysLT]
    refine ⟨?_, degree_divByMonic_lt_of hg hge hb⟩
    have := degree_modByMonic_lt b hg
    rwa [degree_eq_natDegree hg.ne_zero, hge] at this
  · rintro ⟨β, a⟩ hx
    rw [Finset.mem_product, mem_polysLT, mem_polysLT] at hx
    have hβ : β.degree < g.degree := by rw [degree_eq_natDegree hg.ne_zero, hge]; exact hx.1
    obtain ⟨h1, h2⟩ := div_modByMonic_unique a β hg ⟨add_comm _ _, hβ⟩
    simp [h1, h2]
  · intro b _
    simp only
    rw [add_comm]; exact modByMonic_add_div b g
  · intro _ _; rfl

/-! ### The truncated Carlitz products in a field `K` over `A = F[X]` -/

variable {K : Type*} [Field K] [Algebra F[X] K]

/-- `P_d(z) = ∏_{b ∈ A, deg b < d} (z - b)`: the `F`-linear polynomial whose `d → ∞`
normalised limit is the Carlitz exponential (Carlitz product formula). -/
noncomputable def carlitzP (d : ℕ) (z : K) : K :=
  ∏ b ∈ polysLT F d, (z - algebraMap F[X] K b)

/-- **Finite-level distribution (multiplication) identity.** For `g` monic of degree `e`
with nonzero image in `K`:
`P_{d+e}(z) = ∏_{deg β < e} g^{q^d} · P_d((z - β)/g)`. -/
theorem carlitzP_distribution {g : F[X]} {d e : ℕ} (hg : g.Monic) (hge : g.natDegree = e)
    (hg0 : algebraMap F[X] K g ≠ 0) (z : K) :
    carlitzP (F := F) (d + e) z =
      ∏ β ∈ polysLT F e, (algebraMap F[X] K g ^ (Fintype.card F ^ d) *
        carlitzP (F := F) d ((z - algebraMap F[X] K β) / algebraMap F[X] K g)) := by
  unfold carlitzP
  rw [prod_polysLT_add _ hg hge]
  refine Finset.prod_congr rfl fun β _ => ?_
  rw [← card_polysLT d, ← Finset.prod_const, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun a _ => ?_
  rw [mul_sub, mul_div_cancel₀ _ hg0, map_add, map_mul]
  ring

/-- Monic polynomials of degree `< d`. -/
noncomputable def monicLT (d : ℕ) : Finset F[X] := (polysLT F d).filter Monic

/-- Nonzero polynomials of degree `< d`. -/
noncomputable def nonzeroLT (d : ℕ) : Finset F[X] := (polysLT F d).filter (· ≠ 0)

/-- `F^× × (monic, deg < d) ≃ (nonzero, deg < d)` via `(c, a) ↦ c • a`. -/
theorem prod_units_monicLT {M : Type*} [CommMonoid M] (f : F[X] → M) (d : ℕ) :
    ∏ c : Fˣ, ∏ a ∈ monicLT (F := F) d, f (C (c : F) * a) = ∏ b ∈ nonzeroLT (F := F) d, f b := by
  rw [← Finset.prod_product' (s := Finset.univ)]
  refine Finset.prod_bij' (fun x _ => C (x.1 : F) * x.2)
    (fun b hb => (Units.mk0 b.leadingCoeff (by
        simp only [nonzeroLT, Finset.mem_filter] at hb
        exact leadingCoeff_ne_zero.mpr hb.2), C b.leadingCoeff⁻¹ * b)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨c, a⟩ hx
    simp only [monicLT, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at hx
    simp only [nonzeroLT, Finset.mem_filter]
    refine ⟨mem_polysLT.mpr ?_, ?_⟩
    · rw [degree_C_mul c.ne_zero]; exact mem_polysLT.mp hx.1
    · exact mul_ne_zero (C_ne_zero.mpr c.ne_zero) hx.2.ne_zero
  · intro b hb
    simp only [nonzeroLT, Finset.mem_filter] at hb
    have hlc : b.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hb.2
    simp only [monicLT, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and]
    refine ⟨mem_polysLT.mpr ?_, ?_⟩
    · rw [degree_C_mul (inv_ne_zero hlc)]; exact mem_polysLT.mp hb.1
    · exact monic_C_mul_of_mul_leadingCoeff_eq_one (inv_mul_cancel₀ hlc)
  · rintro ⟨c, a⟩ hx
    simp only [monicLT, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at hx
    have hm := hx.2
    ext1
    · ext1; simp [leadingCoeff_mul, hm.leadingCoeff]
    · simp only [leadingCoeff_mul, leadingCoeff_C, hm.leadingCoeff, mul_one, ← mul_assoc,
        ← C_mul, inv_mul_cancel₀ c.ne_zero, C_1, one_mul]
  · intro b hb
    simp only [nonzeroLT, Finset.mem_filter] at hb
    have hlc : b.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hb.2
    simp only [Units.val_mk0, ← mul_assoc, ← C_mul, mul_inv_cancel₀ hlc, C_1, one_mul]
  · intro _ _; rfl

/-- Negation permutes the nonzero polynomials of degree `< d`. -/
theorem prod_nonzeroLT_neg {M : Type*} [CommMonoid M] (f : F[X] → M) (d : ℕ) :
    ∏ b ∈ nonzeroLT (F := F) d, f (-b) = ∏ b ∈ nonzeroLT (F := F) d, f b := by
  refine Finset.prod_nbij' (fun b => -b) (fun b => -b) ?_ ?_ ?_ ?_ ?_
  · intro b hb
    simp only [nonzeroLT, Finset.mem_filter, mem_polysLT, degree_neg, neg_ne_zero] at hb ⊢
    exact hb
  · intro b hb
    simp only [nonzeroLT, Finset.mem_filter, mem_polysLT, degree_neg, neg_ne_zero] at hb ⊢
    exact hb
  · intro b _; simp
  · intro b _; simp
  · intro _ _; rfl

/-- **Wilson for `A_{<1}`.** The product of the nonzero constants is `-1`. -/
theorem prod_nonzeroLT_one : ∏ b ∈ nonzeroLT (F := F) 1, b = -1 := by
  have hm : monicLT (F := F) 1 = {1} := by
    ext a
    simp only [monicLT, Finset.mem_filter, mem_polysLT, Finset.mem_singleton]
    constructor
    · rintro ⟨hd, hm⟩
      have : a.natDegree = 0 := by
        rcases eq_or_ne a 0 with rfl | h0
        · simp
        · rw [degree_eq_natDegree h0] at hd; exact_mod_cast Nat.lt_one_iff.mp (by exact_mod_cast hd)
      exact eq_one_of_monic_natDegree_zero hm this
    · rintro rfl; exact ⟨by rw [degree_one]; exact_mod_cast Nat.zero_lt_one, monic_one⟩
  rw [show (∏ b ∈ nonzeroLT (F := F) 1, b) = ∏ b ∈ nonzeroLT (F := F) 1, id b from rfl,
    ← prod_units_monicLT id 1, hm]
  simp only [Finset.prod_singleton, mul_one, id]
  rw [← map_prod, ← Units.coe_prod, FiniteField.prod_univ_units_id_eq_neg_one]
  simp

/-- Truncated Thakur Π-function over the monic polynomials of degree `< d`:
`Π_d(z) = ∏_{a monic, deg a < d} (1 + z/a)⁻¹`. Its `d → ∞` limit is Thakur's
`Π(z) = ∏_{a monic} (1 + z/a)⁻¹` on `C_∞` (Thakur 1991). (The Carlitz factorial is interpolated by Thakur's
*arithmetic* Γ, a different function.) -/
noncomputable def thakurPi (d : ℕ) (z : K) : K :=
  ∏ a ∈ monicLT (F := F) d, (1 + z / algebraMap F[X] K a)⁻¹

/-- Truncated Carlitz exponential in the `π̃`-normalisation:
`E_d(z) = z ∏_{b ≠ 0, deg b < d} (1 - z/b)`; as `d → ∞` this tends to `e_C(π̃ z)/π̃`
(Carlitz product formula). -/
noncomputable def carlitzE (d : ℕ) (z : K) : K :=
  z * ∏ b ∈ nonzeroLT (F := F) d, (1 - z / algebraMap F[X] K b)

/-- **Finite-level reflection formula.** For `z ≠ 0`,
`∏_{c ∈ F^×} Π_d(c z) = z / E_d(z)`. In the limit `d → ∞` this is Thakur's reflection
`∏_{c ∈ F_q^×} Π(c z) = π̃ z / e_C(π̃ z)`; here `π̃` and `e_C` are absorbed in the
normalisation of `E_d`, so the identity is purely algebraic. -/
theorem thakurPi_reflection (d : ℕ) {z : K} (hz : z ≠ 0) :
    ∏ c : Fˣ, thakurPi (F := F) d (algebraMap F[X] K (C (c : F)) * z) = z / carlitzE (F := F) d z := by
  set f : F[X] → K := fun b => (1 + z / algebraMap F[X] K b)⁻¹ with hf
  have step1 : ∀ c : Fˣ, thakurPi (F := F) d (algebraMap F[X] K (C (c : F)) * z) =
      ∏ a ∈ monicLT (F := F) d, f (C ((c⁻¹ : Fˣ) : F) * a) := by
    intro c
    refine Finset.prod_congr rfl fun a _ => ?_
    simp only [hf]
    congr 2
    have hC : algebraMap F[X] K (C ((c⁻¹ : Fˣ) : F)) = (algebraMap F[X] K (C (c : F)))⁻¹ := by
      rw [Units.val_inv_eq_inv_val]
      exact map_inv₀ ((algebraMap F[X] K).comp C) (c : F)
    rw [map_mul, hC, div_eq_mul_inv, div_eq_mul_inv, mul_inv, inv_inv]
    ring
  rw [Finset.prod_congr rfl fun c _ => step1 c]
  rw [Fintype.prod_equiv (Equiv.inv Fˣ)
    (fun c : Fˣ => ∏ a ∈ monicLT (F := F) d, f (C ((c⁻¹ : Fˣ) : F) * a))
    (fun c : Fˣ => ∏ a ∈ monicLT (F := F) d, f (C (c : F) * a)) (fun c => rfl)]
  rw [prod_units_monicLT f d, carlitzE, div_mul_cancel_left₀ hz]
  simp only [hf, Finset.prod_inv_distrib]
  congr 1
  rw [← prod_nonzeroLT_neg]
  refine Finset.prod_congr rfl fun b _ => ?_
  rw [map_neg, div_neg, ← sub_eq_add_neg]

/-- `E_d` and `P_d` agree up to the constant `∏_{b ≠ 0} (-b)`:
`E_d(z) · ∏_{b ≠ 0, deg b < d} (-b) = P_d(z)`, so the reflection formula and the
distribution identity are about the same `F`-linear polynomial. -/
theorem carlitzE_mul_eq_carlitzP (hinj : Function.Injective (algebraMap F[X] K)) (d : ℕ) (z : K) :
    carlitzE (F := F) d z * ∏ b ∈ nonzeroLT (F := F) d, (-algebraMap F[X] K b) =
      carlitzP (F := F) d z := by
  have hs : polysLT F d \ {0} = nonzeroLT (F := F) d := by
    ext b; simp [nonzeroLT, and_comm]
  rw [carlitzP, Finset.prod_eq_mul_prod_sdiff_singleton_of_mem (zero_mem_polysLT d), hs, carlitzE,
    mul_assoc, ← Finset.prod_mul_distrib, map_zero, sub_zero]
  congr 1
  refine Finset.prod_congr rfl fun b hb => ?_
  have hb0 : b ≠ 0 := (Finset.mem_filter.mp hb).2
  have hm : algebraMap F[X] K b ≠ 0 := fun h => hb0 (hinj (h.trans (map_zero _).symm))
  linear_combination z * inv_mul_cancel₀ hm

end FunctionField
