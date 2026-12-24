import QOU.MathlibExt.FunctionFieldGenus.Rational

/-!
# A curve whose canonical ratios generate the function field has no function of degree 2

Let `F` be a function field over `k`, with `k` algebraically closed in `F`, and let `W` be a
canonical divisor: `l(D) − l(W − D) = deg D + 1 − g` for every `D` and `l(W) = g`. Suppose that
the ratios `a / b` (`a ∈ L(W)`, for one fixed `b ≠ 0` in `L(W)`) generate `F` over `k`. Then
`l(D) = 1` for every effective divisor `D` of degree at most 2 (`finrank_L_eq_one`).

Proof. Otherwise `L(D)` has a nonconstant `f`, which is transcendental over `k`. With `n = g − 1`,
the powers `1, f, …, f^n` lie in `L(nD)`, of degree `≤ 2g − 2`, so Riemann–Roch gives a nonzero
`h ∈ L(W − nD)`. Then `h, hf, …, hf^n` are `g` independent elements of `L(W)`, so they span it,
and every ratio of `L(W)` lies in `k(f)`. Hence `F = k(f)`, which has genus 0, while `g ≥ 1`
because `b ≠ 0`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain

namespace RiemannRoch

namespace Hyperelliptic

section general

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]

theorem mul_mem_L' {A B : Divisor R₁ R₂} {x y : F} (hx : x ∈ L k F A) (hy : y ∈ L k F B) :
    x * y ∈ L k F (A + B) := by
  refine ⟨?_, ?_⟩
  · change x * y ∈ chartIdeal (K := F) (A.1 + B.1)
    rw [chartIdeal_add]; exact FractionalIdeal.mul_mem_mul hx.1 hy.1
  · change x * y ∈ chartIdeal (K := F) (A.2 + B.2)
    rw [chartIdeal_add]; exact FractionalIdeal.mul_mem_mul hx.2 hy.2

theorem pow_mem_L' {A : Divisor R₁ R₂} {x : F} (hx : x ∈ L k F A) (n : ℕ) :
    x ^ n ∈ L k F (n • A) := by
  induction n with
  | zero => simpa using one_mem_L_zero' (k := k) (R₁ := R₁) (R₂ := R₂)
  | succ n ih => rw [pow_succ, succ_nsmul]; exact mul_mem_L' ih hx

variable (k) in
theorem deg_nsmul [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
    [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]
    (D : Divisor R₁ R₂) (n : ℕ) : deg k (n • D) = n * deg k D := by
  induction n with
  | zero => simp [deg]
  | succ n ih => rw [succ_nsmul, deg_add, ih]; push_cast; ring

omit [IsDedekindDomain R₁] [IsDedekindDomain R₂] in
theorem nsmul_mono {D : Divisor R₁ R₂} (hD : 0 ≤ D) {i n : ℕ} (h : i ≤ n) : i • D ≤ n • D := by
  have hi : (i : ℤ) ≤ n := by exact_mod_cast h
  rw [Prod.le_def] at hD ⊢
  refine ⟨Finsupp.le_def.2 fun v => ?_, Finsupp.le_def.2 fun v => ?_⟩
  · have := Finsupp.le_def.1 hD.1 v
    simp only [Prod.smul_fst, Finsupp.smul_apply, nsmul_eq_mul] at this ⊢
    exact mul_le_mul_of_nonneg_right hi this
  · have := Finsupp.le_def.1 hD.2 v
    simp only [Prod.smul_snd, Finsupp.smul_apply, nsmul_eq_mul] at this ⊢
    exact mul_le_mul_of_nonneg_right hi this

omit [IsDedekindDomain R₁] [IsDedekindDomain R₂] in
theorem sub_add_le (W : Divisor R₁ R₂) {D : Divisor R₁ R₂} (hD : 0 ≤ D) {i n : ℕ} (h : i ≤ n) :
    W - n • D + i • D ≤ W := by
  have hle := nsmul_mono hD h
  rw [Prod.le_def] at hle ⊢
  refine ⟨Finsupp.le_def.2 fun v => ?_, Finsupp.le_def.2 fun v => ?_⟩
  · have := Finsupp.le_def.1 hle.1 v
    simp only [Prod.fst_add, Prod.fst_sub, Finsupp.coe_add, Finsupp.coe_sub, Pi.add_apply,
      Pi.sub_apply] at this ⊢
    omega
  · have := Finsupp.le_def.1 hle.2 v
    simp only [Prod.snd_add, Prod.snd_sub, Finsupp.coe_add, Finsupp.coe_sub, Pi.add_apply,
      Pi.sub_apply] at this ⊢
    omega

/-- `h f^i ∈ L(W)` when `h ∈ L(W − nD)`, `f ∈ L(D)`, `D ≥ 0` and `i ≤ n`. -/
theorem mul_pow_mem [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
    [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]
    {W D : Divisor R₁ R₂} (hD : 0 ≤ D) {h f : F} {n : ℕ} (hh : h ∈ L k F (W - n • D))
    (hf : f ∈ L k F D) {i : ℕ} (hi : i ≤ n) : h * f ^ i ∈ L k F W :=
  L_mono (sub_add_le W hD hi) (mul_mem_L' hh (pow_mem_L' hf i))

end general

/-- `h f^i`, `i < m`, are linearly independent over `k` when `f` is transcendental and
`h ≠ 0`. -/
theorem linearIndependent_mul_pow {k F : Type*} [CommRing k] [IsDomain k] [CommRing F] [IsDomain F]
    [Algebra k F] {f h : F}
    (hf : Transcendental k f) (hh : h ≠ 0) (m : ℕ) :
    LinearIndependent k (fun i : Fin m => h * f ^ (i : ℕ)) := by
  have hinj : Function.Injective ((LinearMap.mulLeft k h).comp (aeval f).toLinearMap) := by
    intro p q hpq
    have h1 : h * aeval f p = h * aeval f q := hpq
    exact (transcendental_iff_injective.1 hf) (mul_left_cancel₀ hh h1)
  have hli : LinearIndependent k (fun i : Fin m => (X : k[X]) ^ (i : ℕ)) := by
    refine Fintype.linearIndependent_iff.2 fun g hg i => ?_
    have h1 := congrArg (fun p : k[X] => p.coeff (i : ℕ)) hg
    simpa [Polynomial.finset_sum_coeff, Polynomial.coeff_smul, Polynomial.coeff_X_pow,
      Fin.val_inj] using h1
  have := hli.map' _ (LinearMap.ker_eq_bot.2 hinj)
  convert this using 1
  funext i
  simp

/-- If `h f^i`, `i < dim V`, lie in a finite-dimensional `V` (with `f` transcendental, `h ≠ 0`),
then `h⁻¹ a ∈ k(f)` for every `a ∈ V`. -/
theorem inv_mul_mem_adjoin {k F : Type*} [Field k] [Field F] [Algebra k F] {f h : F}
    (hf : Transcendental k f) (hh : h ≠ 0) (V : Submodule k F) [FiniteDimensional k V]
    {m : ℕ} (hm : Module.finrank k V = m) (hV : ∀ i : Fin m, h * f ^ (i : ℕ) ∈ V) :
    ∀ a ∈ V, h⁻¹ * a ∈ IntermediateField.adjoin k {f} := by
  have hli := linearIndependent_mul_pow hf hh m
  have hspan : Submodule.span k (Set.range fun i : Fin m => h * f ^ (i : ℕ)) = V := by
    refine Submodule.eq_of_le_of_finrank_eq ?_ ?_
    · rw [Submodule.span_le]; rintro _ ⟨i, rfl⟩; exact hV i
    · rw [finrank_span_eq_card hli, Fintype.card_fin, hm]
  intro a ha
  rw [← hspan] at ha
  have hle : Submodule.span k (Set.range fun i : Fin m => h * f ^ (i : ℕ)) ≤
      ((IntermediateField.adjoin k {f}).toSubalgebra.toSubmodule.comap
        (LinearMap.mulLeft k h⁻¹)) := by
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    change h⁻¹ * (h * f ^ (i : ℕ)) ∈ IntermediateField.adjoin k {f}
    rw [← mul_assoc, inv_mul_cancel₀ hh, one_mul]
    exact pow_mem (IntermediateField.subset_adjoin k {f} rfl) _
  exact hle ha

/-- If every `h⁻¹ a`, `a ∈ V`, lies in `k(f)` and the ratios `a / b` (`b ∈ V`) generate `F`,
then `F = k(f)`. -/
theorem adjoin_eq_top {k F : Type*} [Field k] [Field F] [Algebra k F] {f h b : F}
    (hh : h ≠ 0) (V : Submodule k F) (hb : b ∈ V)
    (hK : ∀ a ∈ V, h⁻¹ * a ∈ IntermediateField.adjoin k {f})
    (hgen : IntermediateField.adjoin k ((fun a => a / b) '' (V : Set F)) = ⊤) :
    IntermediateField.adjoin k {f} = ⊤ := by
  rw [eq_top_iff, ← hgen]
  refine IntermediateField.adjoin_le_iff.2 ?_
  rintro _ ⟨a, ha, rfl⟩
  have e : a / b = (h⁻¹ * a) / (h⁻¹ * b) := by
    rw [mul_div_mul_left _ _ (inv_ne_zero hh)]
  change a / b ∈ IntermediateField.adjoin k {f}
  rw [e]
  exact div_mem (hK a ha) (hK b hb)

theorem arith {a b n : ℕ} {d : ℤ} (hd : d ≤ 2) (hlow : n + 1 ≤ a)
    (h : (a : ℤ) - b = n * d + 1 - ((n + 1 : ℕ) : ℤ)) : 1 ≤ b := by
  have h0 : (0 : ℤ) ≤ n := by positivity
  have : (n : ℤ) * d ≤ 2 * n := by nlinarith
  push_cast at h
  omega

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- An effective `D` with `l(D) ≠ 1` has a transcendental element in `L(D)`. -/
theorem exists_transcendental
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (D : Divisor (chart₁ k F) (chart₂ k F)) (hD : 0 ≤ D)
    (hne : Module.finrank k (L k F D) ≠ 1) : ∃ f ∈ L k F D, Transcendental k f := by
  haveI : FiniteDimensional k (L k F D) := (riemann k F D).1
  have h1 : (1 : F) ∈ L k F D := L_mono hD (one_mem_L_zero' (k := k))
  have hge : 1 ≤ Module.finrank k (L k F D) :=
    Submodule.one_le_finrank_iff.2 ((Submodule.ne_bot_iff _).2 ⟨1, h1, one_ne_zero⟩)
  obtain ⟨f, hfL, hf1⟩ : ∃ f ∈ L k F D, f ∉ Submodule.span k {(1 : F)} := by
    by_contra hcon
    push_neg at hcon
    have hle : L k F D ≤ Submodule.span k {(1 : F)} := hcon
    have := Submodule.finrank_mono hle
    have h2 := finrank_span_singleton (K := k) (one_ne_zero (α := F))
    omega
  refine ⟨f, hfL, fun halg => ?_⟩
  obtain ⟨c, rfl⟩ := hk f halg
  exact hf1 (by
    rw [Algebra.algebraMap_eq_smul_one]
    exact Submodule.smul_mem _ c (Submodule.mem_span_singleton_self 1))

/-- Riemann–Roch step: with `g = n + 1` and a transcendental `f ∈ L(D)`, `deg D ≤ 2`, there is
`h ≠ 0` in `L(W − nD)`. -/
theorem exists_mem_sub
    (W : Divisor (chart₁ k F) (chart₂ k F))
    (hRR : ∀ D : Divisor (chart₁ k F) (chart₂ k F),
      (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
        deg k D + 1 - genus k F)
    {n : ℕ} (hn : genus k F = n + 1)
    (D : Divisor (chart₁ k F) (chart₂ k F)) (hD : 0 ≤ D) (hdeg : deg k D ≤ 2)
    {f : F} (hfL : f ∈ L k F D) (hft : Transcendental k f) :
    ∃ h ∈ L k F (W - n • D), h ≠ 0 := by
  haveI : FiniteDimensional k (L k F (n • D)) := (riemann k F (n • D)).1
  haveI : FiniteDimensional k (L k F (W - n • D)) := (riemann k F (W - n • D)).1
  have hpow : ∀ i : Fin (n + 1), 1 * f ^ (i : ℕ) ∈ L k F (n • D) := by
    intro i
    rw [one_mul]
    exact L_mono (nsmul_mono hD (Nat.lt_succ_iff.1 i.2)) (pow_mem_L' hfL i)
  have hlow : n + 1 ≤ Module.finrank k (L k F (n • D)) := by
    have hli1 := linearIndependent_mul_pow hft (one_ne_zero (α := F)) (n + 1)
    have hsp : Submodule.span k (Set.range fun i : Fin (n + 1) => 1 * f ^ (i : ℕ)) ≤
        L k F (n • D) := by
      rw [Submodule.span_le]
      rintro _ ⟨i, rfl⟩
      exact hpow i
    have := Submodule.finrank_mono hsp
    rwa [finrank_span_eq_card hli1, Fintype.card_fin] at this
  have hRRn := hRR (n • D)
  have hdn : deg k (n • D) = n * deg k D := deg_nsmul k D n
  rw [hdn, hn] at hRRn
  have hpos : 1 ≤ Module.finrank k (L k F (W - n • D)) := arith hdeg hlow hRRn
  exact (Submodule.ne_bot_iff _).1 (Submodule.one_le_finrank_iff.1 hpos)

/-- **No function of degree at most 2.** If the ratios of a canonical space `L(W)` generate
`F`, then `l(D) = 1` for every effective divisor `D` of degree at most 2. -/
theorem finrank_L_eq_one
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (W : Divisor (chart₁ k F) (chart₂ k F))
    (hRR : ∀ D : Divisor (chart₁ k F) (chart₂ k F),
      (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
        deg k D + 1 - genus k F)
    (hW : Module.finrank k (L k F W) = genus k F)
    {b : F} (hb : b ∈ L k F W) (hb0 : b ≠ 0)
    (hgen : IntermediateField.adjoin k ((fun a => a / b) '' (L k F W : Set F)) = ⊤)
    (D : Divisor (chart₁ k F) (chart₂ k F)) (hD : 0 ≤ D) (hdeg : deg k D ≤ 2) :
    Module.finrank k (L k F D) = 1 := by
  haveI : FiniteDimensional k (L k F W) := (riemann k F W).1
  have hg : 1 ≤ genus k F := by
    rw [← hW]
    exact Submodule.one_le_finrank_iff.2 ((Submodule.ne_bot_iff _).2 ⟨b, hb, hb0⟩)
  by_contra hne
  obtain ⟨f, hfL, hft⟩ := exists_transcendental k F hk D hD hne
  obtain ⟨n, hn⟩ : ∃ n, genus k F = n + 1 := ⟨genus k F - 1, by omega⟩
  obtain ⟨h, hhL, hh0⟩ := exists_mem_sub k F W hRR hn D hD hdeg hfL hft
  have hmem : ∀ i : Fin (n + 1), h * f ^ (i : ℕ) ∈ L k F W :=
    fun i => mul_pow_mem hD hhL hfL (Nat.lt_succ_iff.1 i.2)
  have hK := inv_mul_mem_adjoin hft hh0 (L k F W) (hW.trans hn) hmem
  have htop := adjoin_eq_top hh0 (L k F W) hb hK hgen
  have h0 := (genus_rational (K := k) (F := F) (s := f) ⟨hft, htop⟩).1
  omega

end Hyperelliptic

end RiemannRoch
