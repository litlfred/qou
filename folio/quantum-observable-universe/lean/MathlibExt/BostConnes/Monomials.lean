/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.BostConnesCited

/-!
# Monomials in the Bost–Connes relations

Let `R` be a commutative ring and `c n ∈ R` for `n ≥ 1`. `RingRelations R H G c μ e` are the relations of
Bost–Connes, Prop. 18, over `R`, with two scalars: `(μ n)* μ n = n c n` and
`μ n · e γ · (μ n)* = c n · ∑_{n δ = γ} e δ`. For `R = ℚ` and `c n = 1/n` they are the relations of the paper
(`HeckeRelations.toRing`). For `c n = 1` they have integral coefficients and make sense over every `R`.

The products `μ a · e γ · (μ b)*` are closed under multiplication up to a scalar, and those with `a`, `b`
coprime span the same space.

* `mon_mul`: the product of two monomials is a multiple of a monomial.
* `mon_reduce`: a common factor of `a` and `b` is removed by a sum over the solutions of `k δ = γ`.
* `RingRelations.universal_of_basis`: if the monomials with `a`, `b` coprime form a basis, the algebra is
  universal for the relations. Both rules hold in every algebra with the relations, so the linear
  map that sends each basis monomial to its counterpart is multiplicative.
* `bostConnesProp18_of_basis`: the case of the paper.
-/

namespace BostConnes

/-- The solutions of `n • δ = γ` in `ℚ/ℤ` are finite in number. -/
theorem finite_division (n : ℕ) (hn : 0 < n) (γ : QmodZ) : {δ : QmodZ | n • δ = γ}.Finite := by
  have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  obtain ⟨q, rfl⟩ := QuotientAddGroup.mk_surjective γ
  refine ((Finset.range n).finite_toSet.image
    fun j : ℕ => (((q + j) / n : ℚ) : QmodZ)).subset ?_
  intro δ hδ
  obtain ⟨d, rfl⟩ := QuotientAddGroup.mk_surjective δ
  have h : ((n • d : ℚ) : QmodZ) = (q : QmodZ) := hδ
  obtain ⟨z, hz⟩ := QuotientAddGroup.eq.mp h.symm
  have hz' : (z : ℚ) = -q + n * d := by simpa using hz
  have hnz : (0 : ℤ) < n := by exact_mod_cast hn
  refine ⟨(z % n).toNat, ?_, ?_⟩
  · have := Int.emod_lt_of_pos z hnz
    have := Int.emod_nonneg z hnz.ne'
    simp only [Finset.coe_range, Set.mem_Iio]
    omega
  · refine QuotientAddGroup.eq.mpr ⟨z / n, ?_⟩
    have h1 : (((z % n).toNat : ℕ) : ℚ) = ((z % n : ℤ) : ℚ) := by
      exact_mod_cast Int.toNat_of_nonneg (Int.emod_nonneg z hnz.ne')
    have h2 : (z : ℚ) = n * ((z / n : ℤ) : ℚ) + ((z % n : ℤ) : ℚ) := by
      exact_mod_cast (Int.mul_ediv_add_emod z n).symm
    simp only [Int.coe_castAddHom]
    rw [h1]
    linear_combination (n : ℚ)⁻¹ * (hz' - h2) - (((z / n : ℤ) : ℚ) - d) * mul_inv_cancel₀ hn'

/-- The monomial `μ a · e γ · (μ b)*`. -/
def mon {H : Type*} [Ring H] [StarRing H] {G : Type*} (μ : ℕ → H) (e : G → H) (a b : ℕ) (γ : G) : H :=
  μ a * e γ * star (μ b)

/-- **The relations of Prop. 18 over a commutative ring `R`**, with scalars `c n ∈ R`. -/
structure RingRelations (R : Type*) [CommRing R] (H : Type*) [Ring H] [StarRing H] [Algebra R H]
    (G : Type*) [AddCommGroup G] (c : ℕ → R) (μ : ℕ → H) (e : G → H) : Prop where
  isometry : ∀ n, 0 < n → star (μ n) * μ n = (n * c n) • (1 : H)
  mul : ∀ n m, 0 < n → 0 < m → μ (n * m) = μ n * μ m
  commute_coprime : ∀ n m, 0 < n → 0 < m → Nat.Coprime n m → μ n * star (μ m) = star (μ m) * μ n
  e_zero : e 0 = 1
  e_add : ∀ γ γ', e (γ + γ') = e γ * e γ'
  e_star : ∀ γ, star (e γ) = e (-γ)
  e_mu : ∀ n γ, 0 < n → e γ * μ n = μ n * e (n • γ)
  average : ∀ n γ, 0 < n →
    μ n * e γ * star (μ n) = c n • ∑ᶠ δ ∈ {δ : G | n • δ = γ}, e δ

namespace RingRelations

variable {R : Type*} [CommRing R] {H : Type*} [Ring H] [StarRing H] [Algebra R H] {G : Type*}
  [AddCommGroup G] {c : ℕ → R} {μ : ℕ → H} {e : G → H}

/-- Only the scalars `c n` with `n ≥ 1` matter. -/
theorem congr {c' : ℕ → R} (h : RingRelations R H G c μ e) (hc : ∀ n, 0 < n → c n = c' n) :
    RingRelations R H G c' μ e where
  isometry n hn := by rw [h.isometry n hn, hc n hn]
  mul := h.mul
  commute_coprime := h.commute_coprime
  e_zero := h.e_zero
  e_add := h.e_add
  e_star := h.e_star
  e_mu := h.e_mu
  average n γ hn := by rw [h.average n γ hn, hc n hn]

/-- `(μ n)* e γ = e (n γ) (μ n)*`. -/
theorem star_mu_e (h : RingRelations R H G c μ e) {n : ℕ} (hn : 0 < n) (γ : G) :
    star (μ n) * e γ = e (n • γ) * star (μ n) := by
  have h1 := congrArg star (h.e_mu n (-γ) hn)
  rw [star_mul, star_mul, h.e_star, h.e_star, neg_neg, smul_neg, neg_neg] at h1
  exact h1

theorem star_mon (h : RingRelations R H G c μ e) (a b : ℕ) (γ : G) :
    star (mon μ e a b γ) = mon μ e b a (-γ) := by
  simp only [mon, star_mul, star_star, h.e_star, mul_assoc]

/-- **The product of two monomials.** `g` is the greatest common divisor of the inner indices. -/
theorem mon_mul (h : RingRelations R H G c μ e) {a b' g c' d : ℕ} (ha : 0 < a)
    (hb : 0 < b') (hg : 0 < g) (hc : 0 < c') (hd : 0 < d) (hbc : Nat.Coprime b' c') (γ δ : G) :
    mon μ e a (g * b') γ * mon μ e (g * c') d δ =
      (g * c g) • mon μ e (a * c') (d * b') (c' • γ + b' • δ) := by
  have hin : star (μ (g * b')) * μ (g * c') = (g * c g) • (μ c' * star (μ b')) := by
    rw [h.mul g b' hg hb, h.mul g c' hg hc, star_mul, mul_assoc, ← mul_assoc (star (μ g)),
      h.isometry g hg, smul_mul_assoc, one_mul, mul_smul_comm, h.commute_coprime c' b' hc hb hbc.symm]
  calc mon μ e a (g * b') γ * mon μ e (g * c') d δ
      = μ a * e γ * (star (μ (g * b')) * μ (g * c')) * (e δ * star (μ d)) := by
        simp only [mon, mul_assoc]
    _ = (g * c g) • (μ a * (e γ * μ c') * (star (μ b') * e δ) * star (μ d)) := by
        rw [hin, mul_smul_comm, smul_mul_assoc]; simp only [mul_assoc]
    _ = (g * c g) • (μ a * (μ c' * e (c' • γ)) * (e (b' • δ) * star (μ b')) * star (μ d)) := by
        rw [h.e_mu c' γ hc, h.star_mu_e hb]
    _ = _ := by
        rw [mon, h.mul a c' ha hc, h.mul d b' hd hb, star_mul, h.e_add]
        simp only [mul_assoc]

/-- **Removing a common factor.** -/
theorem mon_reduce (h : RingRelations R H G c μ e) {k a b : ℕ} (hk : 0 < k)
    (ha : 0 < a) (hb : 0 < b) (γ : G) (hfin : {δ : G | k • δ = γ}.Finite) :
    mon μ e (a * k) (b * k) γ = c k • ∑ δ ∈ hfin.toFinset, mon μ e a b δ := by
  have h1 : mon μ e (a * k) (b * k) γ = μ a * (μ k * e γ * star (μ k)) * star (μ b) := by
    rw [mon, h.mul a k ha hk, h.mul b k hb hk, star_mul]
    simp only [mul_assoc]
  rw [h1, h.average k γ hk, finsum_mem_eq_finite_toFinset_sum _ hfin, mul_smul_comm,
    smul_mul_assoc, Finset.mul_sum, Finset.sum_mul]
  rfl

/-- The relations give `μ 1 = 1` if `c 1` is a unit.. -/
theorem one (h : RingRelations R H G c μ e) (hc : IsUnit (c 1)) : μ 1 = 1 := by
  have h1 : star (μ 1) * μ 1 = c 1 • (1 : H) := by
    rw [h.isometry 1 one_pos, Nat.cast_one, one_mul]
  have h2 := h.mul 1 1 one_pos one_pos
  rw [one_mul] at h2
  refine hc.smul_left_cancel.1 ?_
  calc c 1 • μ 1 = star (μ 1) * μ 1 * μ 1 := by rw [h1, smul_mul_assoc, one_mul]
    _ = star (μ 1) * μ 1 := by rw [mul_assoc, ← h2]
    _ = c 1 • 1 := h1

theorem mon_one_one_zero (h : RingRelations R H G c μ e) (hc : IsUnit (c 1)) : mon μ e 1 1 0 = 1 := by
  rw [mon, h.one hc, h.e_zero, star_one, one_mul, one_mul]

theorem mon_left (h : RingRelations R H G c μ e) (hc : IsUnit (c 1)) (n : ℕ) : mon μ e n 1 0 = μ n := by
  rw [mon, h.one hc, h.e_zero, star_one, mul_one, mul_one]

theorem mon_mid (h : RingRelations R H G c μ e) (hc : IsUnit (c 1)) (γ : G) : mon μ e 1 1 γ = e γ := by
  rw [mon, h.one hc, star_one, mul_one, one_mul]

end RingRelations

/-- The index set of the reduced monomials: coprime positive `a`, `b` and `γ ∈ ℚ/ℤ`. -/
abbrev RedIdx : Type := {p : ℕ × ℕ // 0 < p.1 ∧ 0 < p.2 ∧ Nat.Coprime p.1 p.2} × QmodZ

/-- The reduced monomials. -/
def redMon {H : Type*} [Ring H] [StarRing H] (μ : ℕ → H) (e : QmodZ → H) (i : RedIdx) : H :=
  mon μ e i.1.1.1 i.1.1.2 i.2

/-- **A basis of reduced monomials gives the presentation**, over every commutative ring `R` and for
every choice of the scalars with `c 1` a unit. The involutions are `R`-linear. -/
theorem RingRelations.universal_of_basis {R : Type*} [CommRing R] {H : Type*} [Ring H] [StarRing H]
    [Algebra R H] (hsm : ∀ (r : R) (x : H), star (r • x) = r • star x) {c : ℕ → R} (hc : IsUnit (c 1)) {μ : ℕ → H}
    {e : QmodZ → H} (h : RingRelations R H QmodZ c μ e) (hli : LinearIndependent R (redMon μ e))
    (hspan : ⊤ ≤ Submodule.span R (Set.range (redMon μ e)))
    {B : Type*} [Ring B] [StarRing B] [Algebra R B] (hsm' : ∀ (r : R) (x : B), star (r • x) = r • star x)
    {μ' : ℕ → B} {e' : QmodZ → B} (h' : RingRelations R B QmodZ c μ' e') :
    ∃! f : H →⋆ₐ[R] B, (∀ n, 0 < n → f (μ n) = μ' n) ∧ ∀ γ, f (e γ) = e' γ := by
  let b := Module.Basis.mk hli hspan
  let f : H →ₗ[R] B := b.constr ℕ (redMon μ' e')
  have hred : ∀ i, f (redMon μ e i) = redMon μ' e' i := fun i => by
    have : b i = redMon μ e i := by simp [b]
    rw [← this]; exact b.constr_basis ℕ _ i
  have hmon : ∀ a d : ℕ, 0 < a → 0 < d → ∀ γ, f (mon μ e a d γ) = mon μ' e' a d γ := by
    intro a d ha hd γ
    obtain ⟨k, a', d', hk, hco, rfl, rfl⟩ := Nat.exists_coprime' (Nat.gcd_pos_of_pos_left d ha)
    have ha' : 0 < a' := Nat.pos_of_mul_pos_right ha
    have hd' : 0 < d' := Nat.pos_of_mul_pos_right hd
    rw [h.mon_reduce hk ha' hd' γ (finite_division k hk γ),
      h'.mon_reduce hk ha' hd' γ (finite_division k hk γ), map_smul, map_sum]
    exact congrArg _ (Finset.sum_congr rfl fun δ _ => hred (⟨(a', d'), ha', hd', hco⟩, δ))
  have hone : f 1 = 1 := by
    rw [← h.mon_one_one_zero hc, hmon 1 1 one_pos one_pos, h'.mon_one_one_zero hc]
  have hmulmon : ∀ i j, f (redMon μ e i * redMon μ e j) =
      f (redMon μ e i) * f (redMon μ e j) := by
    rintro ⟨⟨⟨a, d⟩, ha, hd, -⟩, γ⟩ ⟨⟨⟨p, q⟩, hp, hq, -⟩, δ⟩
    rw [hred, hred]
    simp only [redMon] at *
    obtain ⟨k, d', p', hk, hco, hd', hp'⟩ := Nat.exists_coprime' (Nat.gcd_pos_of_pos_left p hd)
    subst hd' hp'
    have hd0 : 0 < d' := Nat.pos_of_mul_pos_right hd
    have hp0 : 0 < p' := Nat.pos_of_mul_pos_right hp
    rw [mul_comm d' k, mul_comm p' k, h.mon_mul ha hd0 hk hp0 hq hco,
      h'.mon_mul ha hd0 hk hp0 hq hco, map_smul,
      hmon _ _ (Nat.mul_pos ha hp0) (Nat.mul_pos hq hd0)]
  have hs : Submodule.span R (Set.range (redMon μ e)) = ⊤ := top_le_iff.mp hspan
  have hmul : ∀ x y, f (x * y) = f x * f y := by
    have : (LinearMap.mul R H).compr₂ f = (LinearMap.mul R B).compl₁₂ f f :=
      LinearMap.ext_on_range hs fun i => LinearMap.ext_on_range hs fun j => hmulmon i j
    exact fun x y => LinearMap.congr_fun₂ this x y
  have hstar : ∀ x, f (star x) = star (f x) := by
    intro x
    have hx : x ∈ Submodule.span R (Set.range (redMon μ e)) := hs ▸ Submodule.mem_top
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨⟨⟨⟨a, d⟩, ha, hd, -⟩, γ⟩, rfl⟩ := hx
      rw [hred]
      simp only [redMon] at *
      rw [h.star_mon, h'.star_mon, hmon d a hd ha]
    | zero => rw [star_zero, map_zero, star_zero]
    | add x y _ _ hx hy => rw [star_add, map_add, map_add, star_add, hx, hy]
    | smul q x _ hx => rw [hsm, map_smul, map_smul, hsm', hx]
  let F : H →⋆ₐ[R] B :=
    { AlgHom.ofLinearMap f hone hmul with map_star' := hstar }
  refine ⟨F, ⟨fun n hn => ?_, fun γ => ?_⟩, ?_⟩
  · change f (μ n) = μ' n
    rw [← h.mon_left hc n, hmon n 1 hn one_pos, h'.mon_left hc]
  · change f (e γ) = e' γ
    rw [← h.mon_mid hc γ, hmon 1 1 one_pos one_pos, h'.mon_mid hc]
  · rintro F' ⟨hF1, hF2⟩
    have : (F' : H →ₐ[R] B).toLinearMap = f := LinearMap.ext_on_range hs fun i => by
      rw [hred]
      change F' (mon _ _ _ _ _) = mon _ _ _ _ _
      rw [mon, map_mul, map_mul, map_star, hF1 _ i.1.2.1, hF1 _ i.1.2.2.1, hF2]
      rfl
    exact StarAlgHom.ext fun x => LinearMap.congr_fun this x

/-! ### The relations of the paper: `R = ℚ` and `c n = 1/n` -/

section

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] {G : Type*} [AddCommGroup G]
  {μ : ℕ → H} {e : G → H}

theorem cast_mul_inv_cast {n : ℕ} (hn : 0 < n) : (n : ℚ) * (n : ℚ)⁻¹ = 1 :=
  mul_inv_cancel₀ (Nat.cast_ne_zero.2 hn.ne')

theorem HeckeRelations.toRing (h : HeckeRelations H G μ e) :
    RingRelations ℚ H G (fun n => (n : ℚ)⁻¹) μ e where
  isometry n hn := by rw [cast_mul_inv_cast hn, one_smul, h.isometry n hn]
  mul := h.mul
  commute_coprime := h.commute_coprime
  e_zero := h.e_zero
  e_add := h.e_add
  e_star := h.e_star
  e_mu := h.e_mu
  average := h.average

theorem HeckeRelations.mu_one (h : HeckeRelations H G μ e) : μ 1 = 1 := h.toRing.one (by norm_num)

theorem RingRelations.toHecke (h : RingRelations ℚ H G (fun n => (n : ℚ)⁻¹) μ e) :
    HeckeRelations H G μ e where
  isometry n hn := by rw [h.isometry n hn, cast_mul_inv_cast hn, one_smul]
  mul := h.mul
  commute_coprime := h.commute_coprime
  e_zero := h.e_zero
  e_add := h.e_add
  e_star := h.e_star
  e_mu := h.e_mu
  average := h.average

theorem HeckeRelations.star_mu_e (h : HeckeRelations H G μ e) {n : ℕ} (hn : 0 < n) (γ : G) :
    star (μ n) * e γ = e (n • γ) * star (μ n) := h.toRing.star_mu_e hn γ

theorem HeckeRelations.star_mon (h : HeckeRelations H G μ e) (a b : ℕ) (γ : G) :
    star (mon μ e a b γ) = mon μ e b a (-γ) := h.toRing.star_mon a b γ

theorem HeckeRelations.mon_mul (h : HeckeRelations H G μ e) {a b' g c' d : ℕ} (ha : 0 < a)
    (hb : 0 < b') (hg : 0 < g) (hc : 0 < c') (hd : 0 < d) (hbc : Nat.Coprime b' c') (γ δ : G) :
    mon μ e a (g * b') γ * mon μ e (g * c') d δ =
      mon μ e (a * c') (d * b') (c' • γ + b' • δ) := by
  rw [h.toRing.mon_mul ha hb hg hc hd hbc, cast_mul_inv_cast hg, one_smul]

theorem HeckeRelations.mon_reduce (h : HeckeRelations H G μ e) {k a b : ℕ} (hk : 0 < k)
    (ha : 0 < a) (hb : 0 < b) (γ : G) (hfin : {δ : G | k • δ = γ}.Finite) :
    mon μ e (a * k) (b * k) γ =
      (k : ℚ)⁻¹ • ∑ δ ∈ hfin.toFinset, mon μ e a b δ := h.toRing.mon_reduce hk ha hb γ hfin

end

/-- **A basis of reduced monomials gives the presentation of the paper.** -/
theorem bostConnesProp18_of_basis {H : Type} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H]
    {μ : ℕ → H} {e : QmodZ → H} (h : HeckeRelations H QmodZ μ e)
    (hli : LinearIndependent ℚ (redMon μ e))
    (hspan : ⊤ ≤ Submodule.span ℚ (Set.range (redMon μ e))) : BostConnesProp18 H μ e :=
  ⟨h, fun _ _ _ _ _ _ _ h' => h.toRing.universal_of_basis (fun r x => star_smul r x) (by norm_num) hli hspan
    (fun r x => star_smul r x) h'.toRing⟩

end BostConnes
