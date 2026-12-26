import CompactQuantumMetrics.BringCanonicalRing.OverlapBases
import Mathlib.Data.Int.Interval
import MathlibExt.CechDuality

set_option autoImplicit false

/-!
# Serre duality for the powers of the canonical sheaf of Bring's curve

The two charts `x₄ = 1` and `x₃ = 1` compute the cohomology of a line bundle on Bring's curve: the
global sections are the intersection of two modules of functions on the overlap, and the first
cohomology is the quotient by their sum. For the `n`-th power of the canonical sheaf these are
`im₄ k` and `im₃ k n`; `exists_power_generator` identifies them with the sections of the `n`-th
symmetric power of the differentials when `10` is invertible and `n` is a natural number.

`serre_duality`: for every integer `n` the first cohomology of `ω^(1-n)` is dual to the global
sections of `ω^n`, over every commutative ring `k`.
-/

namespace QOU.BringCanonicalRing

open KaehlerDifferential MathlibExt.SymmetricDifferentials

section Span

variable (k : Type*) [CommRing k]

/-- The functions on the overlap that extend to the chart `x₄ = 1`. -/
noncomputable def im₄ : Submodule k (Overlap k) := LinearMap.range (res₄ k).toLinearMap

/-- The transition function of the canonical sheaf: on the overlap the generator of the chart
`x₃ = 1` is `-x₃/x₄` times that of the chart `x₄ = 1` (`ovForm_gen`). -/
noncomputable def trans : (Overlap k)ˣ := -uu k

/-- The functions `b` on the overlap such that the section `b ηⁿ` of the `n`-th power of the
canonical sheaf extends to the chart `x₃ = 1`. -/
noncomputable def im₃ (n : ℤ) : Submodule k (Overlap k) :=
  LinearMap.range ((LinearMap.mulLeft k ((trans k ^ n : (Overlap k)ˣ) : Overlap k)).comp
    (res₃ k).toLinearMap)

theorem mem_im₃ {n : ℤ} {b : Overlap k} : b ∈ im₃ k n ↔
    ∃ g, ((trans k ^ n : (Overlap k)ˣ) : Overlap k) * res₃ k g = b := Iff.rfl

theorem im₃_eq (n : ℤ) : im₃ k n =
    LinearMap.range ((LinearMap.mulLeft k ((uu k ^ n : (Overlap k)ˣ) : Overlap k)).comp
      (res₃ k).toLinearMap) := by
  rcases Int.even_or_odd n with h | h
  · rw [im₃, trans, h.neg_zpow]
  · obtain ⟨m, rfl⟩ := h
    have e : (-uu k) ^ (2 * m + 1) = -(uu k ^ (2 * m + 1)) := by
      rw [zpow_add_one, zpow_add_one, (even_two_mul m).neg_zpow, mul_neg]
    rw [im₃, trans, e]
    ext b
    constructor
    · rintro ⟨g, rfl⟩
      exact ⟨-g, by simp⟩
    · rintro ⟨g, rfl⟩
      exact ⟨-g, by simp⟩

theorem im₄_x : im₄ k = Submodule.span k (xfam k '' {i | 0 ≤ i.2}) := by
  refine range_eq_span k (span_bas k) _ ?_ ?_
  · rintro ⟨b, p⟩
    refine ⟨(b, p), Int.natCast_nonneg p, ?_⟩
    change _ * _ = res₄ k (cx k 3 ^ p * bas k b)
    rw [val_uu_pow, map_mul, map_pow]
  · rintro ⟨b, e⟩ (he : 0 ≤ e)
    obtain ⟨p, rfl⟩ := Int.eq_ofNat_of_zero_le he
    refine ⟨(b, p), ?_⟩
    change _ * _ = res₄ k (cx k 3 ^ p * bas k b)
    rw [val_uu_pow, map_mul, map_pow]

theorem im₄_y : im₄ k = Submodule.span k (yfam k '' {i | 0 ≤ i.2}ᶜ) := by
  refine range_eq_span k (span_dbas k) _ ?_ ?_
  · rintro ⟨b, p⟩
    refine ⟨(b, -1 - p), by change ¬ (0 ≤ (-1 - p : ℤ)); omega, ?_⟩
    change ((uu k ^ (-1 - (-1 - p) : ℤ) : (Overlap k)ˣ) : Overlap k) * _ =
      res₄ k (cx k 3 ^ p * dbas k b)
    rw [sub_sub_cancel, val_uu_pow, map_mul, map_pow]
  · rintro ⟨b, e⟩ he
    have he' : ¬ 0 ≤ e := he
    obtain ⟨p, hp⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -1 - e by omega)
    refine ⟨(b, p), ?_⟩
    change ((uu k ^ (-1 - e : ℤ) : (Overlap k)ˣ) : Overlap k) * _ = res₄ k (cx k 3 ^ p * dbas k b)
    rw [hp, val_uu_pow, map_mul, map_pow]

theorem im₃_x (n : ℤ) : im₃ k n = Submodule.span k (xfam k '' {i | i.2 ≤ n - wt i.1}) := by
  rw [im₃_eq]
  refine range_eq_span k (span_bas k) _ ?_ ?_
  · rintro ⟨b, p⟩
    refine ⟨(b, n + (-p - wt b)), by change n + (-p - wt b) ≤ n - wt b; omega, ?_⟩
    change _ * _ = _ * res₃ k (cx k 3 ^ p * bas k b)
    rw [res₃_bas, val_zpow_add, mul_assoc]
  · rintro ⟨b, e⟩ he
    have he' : e ≤ n - wt b := he
    obtain ⟨p, hp⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ n - wt b - e by omega)
    refine ⟨(b, p), ?_⟩
    change ((uu k ^ e : (Overlap k)ˣ) : Overlap k) * _ = _ * res₃ k (cx k 3 ^ p * bas k b)
    rw [res₃_bas, ← mul_assoc, ← val_zpow_add]
    congr 4
    omega

theorem im₃_y (n : ℤ) :
    im₃ k n = Submodule.span k (yfam k '' {i | i.2 ≤ (1 - n) - wt i.1}ᶜ) := by
  rw [im₃_eq]
  refine range_eq_span k (span_dbas k) _ ?_ ?_
  · rintro ⟨b, p⟩
    refine ⟨(b, p + 2 - n - wt b), ?_, ?_⟩
    · change ¬ (p + 2 - n - wt b ≤ (1 - n) - wt b); omega
    change ((uu k ^ (-1 - (p + 2 - n - wt b)) : (Overlap k)ˣ) : Overlap k) * _ =
      _ * res₃ k (cx k 3 ^ p * dbas k b)
    rw [res₃_dbas, ← mul_assoc, ← val_zpow_add]
    congr 4
    ring
  · rintro ⟨b, e⟩ he
    have he' : ¬ e ≤ (1 - n) - wt b := he
    obtain ⟨p, hp⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ e + n + wt b - 2 by omega)
    refine ⟨(b, p), ?_⟩
    change ((uu k ^ (-1 - e) : (Overlap k)ˣ) : Overlap k) * _ =
      _ * res₃ k (cx k 3 ^ p * dbas k b)
    rw [res₃_dbas, ← mul_assoc, ← val_zpow_add]
    congr 4
    omega

/-- The pairing of functions on the overlap: the residue of the product. -/
noncomputable def resForm : Overlap k →ₗ[k] Overlap k →ₗ[k] k :=
  (LinearMap.mul k (Overlap k)).compr₂ (residue k)

theorem resForm_apply (a b : Overlap k) : resForm k a b = residue k (a * b) := rfl

/-- **Serre duality for every power of the canonical sheaf of Bring's curve.** For every integer
`n`, the first cohomology of `ω^(1-n)`, computed from the two charts, is dual to the space of
global sections of `ω^n`. The pairing is the residue of the product. -/
theorem serre_duality (n : ℤ) :
    ∃ e : (Overlap k ⧸ (im₄ k ⊔ im₃ k (1 - n))) ≃ₗ[k] Module.Dual k ↥(im₄ k ⊓ im₃ k n),
      ∀ a b, e (Submodule.Quotient.mk a) b = residue k (a * b) := by
  refine MathlibExt.CechDuality.exists_equiv (resForm k) (x := xfam k) (y := yfam k)
    (residue_dual k) (span_xfam k) (span_yfam k) ?_ (im₄_x k) (im₃_x k (1 - n)) (im₄_y k)
    (im₃_y k n)
  refine (Set.Finite.prod (Set.finite_univ (α := Fin 3 × Fin 2))
    (Set.finite_Icc (1 - n - 3) (-1))).subset ?_
  rintro ⟨b, e⟩ h
  refine ⟨trivial, ?_⟩
  have h1 : ¬ 0 ≤ e := fun h' => h (Or.inl h')
  have h2 : ¬ e ≤ (1 - n) - wt b := fun h' => h (Or.inr h')
  have h3 : wt b ≤ 3 := by
    have := b.1.2
    have := b.2.2
    unfold wt; omega
  change _ ≤ e ∧ e ≤ _
  omega

end Span

/-! ### The powers of the canonical sheaf -/

section Powers

variable {k : Type*} [CommRing k] {w : k} (hw : 10 * w = 1)

section
variable {A M : Type*} [CommRing A] [AddCommGroup M] [Module A M]

/-- The `m`-th symmetric power of a free module of rank one is free on the `m`-th power of the
generator. -/
theorem mem_range_pow_iff' (l : M →ₗ[A] A) (η : M) (h : l η = 1) (hl : Function.Injective l)
    (m : ℕ) (s : SymmetricAlgebra A M) :
    s ∈ LinearMap.range (SymmetricAlgebra.ι A M) ^ m ↔
      ∃ a : A, a • SymmetricAlgebra.ι A M η ^ m = s := by
  rw [mem_range_pow_iff l η h hl]
  refine exists_congr fun a => ?_
  have e : symEquiv l η h hl (a • SymmetricAlgebra.ι A M η ^ m) =
      Polynomial.C a * Polynomial.X ^ m := by
    rw [map_smul, map_pow, symEquiv_ι, h, Polynomial.C_1, one_mul, Polynomial.smul_eq_C_mul]
  rw [← e]
  exact ⟨fun h' => ((symEquiv l η h hl).injective h').symm, fun h' => h' ▸ rfl⟩

theorem smul_pow_injective (l : M →ₗ[A] A) (η : M) (h : l η = 1) (hl : Function.Injective l)
    (m : ℕ) : Function.Injective fun a : A => a • SymmetricAlgebra.ι A M η ^ m := fun a b e => by
  have e' := congrArg (symEquiv l η h hl) e
  simp only [map_smul, map_pow, symEquiv_ι, h, Polynomial.C_1, one_mul,
    Polynomial.smul_eq_C_mul] at e'
  have := congrArg (Polynomial.coeff · m) e'
  simpa using this

end

theorem symRes_smul {A B : Type*} [CommRing A] [CommRing B] [Algebra k A] [Algebra k B]
    (φ : A →ₐ[k] B) (a : A) (s : SymmetricAlgebra A (Ω[A⁄k])) :
    symRes φ (a • s) = φ a • symRes φ s := by
  rw [Algebra.smul_def, Algebra.smul_def, map_mul, symRes_algebraMap]

include hw in
theorem omegaRes₃_gen : omegaRes (res₃ k) (gen k w) =
    ((trans k : (Overlap k)ˣ) : Overlap k) • omegaRes (res₄ k) (gen k w) := by
  rw [← ovForm_smul hw (omegaRes (res₃ k) (gen k w)), ovForm_gen hw]; rfl

include hw in
/-- **The powers of the canonical sheaf.** On the overlap the differentials have a generator `η`,
and for every natural number `m` the functions `b` on the overlap are the sections `b ηᵐ` of the
`m`-th symmetric power of the differentials. The section
extends to the chart `x₄ = 1` exactly when `b` is in `im₄ k`, and to the chart `x₃ = 1` exactly
when `b` is in `im₃ k m`. -/
theorem exists_power_generator : ∃ η : Ω[Overlap k⁄k], ∀ m : ℕ,
    (Function.Injective fun b : Overlap k => b • SymmetricAlgebra.ι (Overlap k) _ η ^ m) ∧
    (∀ s, s ∈ LinearMap.range (SymmetricAlgebra.ι (Overlap k) (Ω[Overlap k⁄k])) ^ m ↔
      ∃ b : Overlap k, b • SymmetricAlgebra.ι (Overlap k) _ η ^ m = s) ∧
    (∀ b, b ∈ im₄ k ↔ ∃ s ∈ LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m,
      symRes (res₄ k) s = b • SymmetricAlgebra.ι (Overlap k) _ η ^ m) ∧
    ∀ b, b ∈ im₃ k m ↔ ∃ s ∈ LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m,
      symRes (res₃ k) s = b • SymmetricAlgebra.ι (Overlap k) _ η ^ m := by
  refine ⟨omegaRes (res₄ k) (gen k w), fun m => ?_⟩
  have hA := mem_range_pow_iff' (form k) (gen k w) (form_gen' hw) (form_injective hw) m
  have hB := mem_range_pow_iff' (ovForm k) _ (ovForm_one hw) (ovForm_injective hw) m
  have hinj := smul_pow_injective (ovForm k) _ (ovForm_one hw) (ovForm_injective hw) m
  have r4 : ∀ a : Chart k, symRes (res₄ k) (a • SymmetricAlgebra.ι (Chart k) _ (gen k w) ^ m) =
      res₄ k a • SymmetricAlgebra.ι (Overlap k) _ (omegaRes (res₄ k) (gen k w)) ^ m := fun a => by
    rw [symRes_smul, map_pow, symRes_ι]
  have r3 : ∀ a : Chart k, symRes (res₃ k) (a • SymmetricAlgebra.ι (Chart k) _ (gen k w) ^ m) =
      (((trans k ^ (m : ℤ) : (Overlap k)ˣ) : Overlap k) * res₃ k a) •
        SymmetricAlgebra.ι (Overlap k) _ (omegaRes (res₄ k) (gen k w)) ^ m := fun a => by
    rw [symRes_smul, map_pow, symRes_ι, omegaRes₃_gen hw, map_smul, smul_pow, smul_smul,
      zpow_natCast, Units.val_pow_eq_pow_val, mul_comm]
  refine ⟨hinj, hB, fun b => ?_, fun b => ?_⟩
  · constructor
    · rintro ⟨a, rfl⟩
      exact ⟨_, (hA _).2 ⟨a, rfl⟩, r4 a⟩
    · rintro ⟨s, hs, e⟩
      obtain ⟨a, rfl⟩ := (hA s).1 hs
      exact ⟨a, hinj ((r4 a).symm.trans e)⟩
  · constructor
    · rintro ⟨a, rfl⟩
      exact ⟨_, (hA _).2 ⟨a, rfl⟩, r3 a⟩
    · rintro ⟨s, hs, e⟩
      obtain ⟨a, rfl⟩ := (hA s).1 hs
      exact ⟨a, hinj ((r3 a).symm.trans e)⟩

end Powers

end QOU.BringCanonicalRing
