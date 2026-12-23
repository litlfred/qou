/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.BostConnesCited

/-!
# Monomials in the Bost–Connes relations

In an algebra with isometries `μ n` and unitaries `e γ` that satisfy the relations of
Bost–Connes, Prop. 18 (`HeckeRelations`), the products `μ a · e γ · (μ b)*` are closed under
multiplication, and those with `a`, `b` coprime span the same space.

* `mon_mul`: the product of two monomials is a monomial.
* `mon_reduce`: a common factor of `a` and `b` is removed by averaging over `ℚ/ℤ`.
* `bostConnesProp18_of_basis`: if the monomials with `a`, `b` coprime form a basis, the algebra is
  universal for the relations. Both rules hold in every algebra with the relations, so the linear
  map that sends each basis monomial to its counterpart is multiplicative.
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

section

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] {G : Type*} [AddCommGroup G]

/-- The monomial `μ a · e γ · (μ b)*`. -/
def mon (μ : ℕ → H) (e : G → H) (a b : ℕ) (γ : G) : H := μ a * e γ * star (μ b)

variable {μ : ℕ → H} {e : G → H}

theorem HeckeRelations.mu_one (h : HeckeRelations H G μ e) : μ 1 = 1 := by
  have h1 := h.isometry 1 one_pos
  have h2 := h.mul 1 1 one_pos one_pos
  rw [one_mul] at h2
  calc μ 1 = star (μ 1) * μ 1 * μ 1 := by rw [h1, one_mul]
    _ = star (μ 1) * μ 1 := by rw [mul_assoc, ← h2]
    _ = 1 := h1

/-- `(μ n)* e γ = e (n γ) (μ n)*`. -/
theorem HeckeRelations.star_mu_e (h : HeckeRelations H G μ e) {n : ℕ} (hn : 0 < n) (γ : G) :
    star (μ n) * e γ = e (n • γ) * star (μ n) := by
  have h1 := congrArg star (h.e_mu n (-γ) hn)
  rw [star_mul, star_mul, h.e_star, h.e_star, neg_neg, smul_neg, neg_neg] at h1
  exact h1

theorem HeckeRelations.star_mon (h : HeckeRelations H G μ e) (a b : ℕ) (γ : G) :
    star (mon μ e a b γ) = mon μ e b a (-γ) := by
  simp only [mon, star_mul, star_star, h.e_star, mul_assoc]

/-- **The product of two monomials.** `g` is the greatest common divisor of the inner indices. -/
theorem HeckeRelations.mon_mul (h : HeckeRelations H G μ e) {a b' g c' d : ℕ} (ha : 0 < a)
    (hb : 0 < b') (hg : 0 < g) (hc : 0 < c') (hd : 0 < d) (hbc : Nat.Coprime b' c') (γ δ : G) :
    mon μ e a (g * b') γ * mon μ e (g * c') d δ =
      mon μ e (a * c') (d * b') (c' • γ + b' • δ) := by
  have hin : star (μ (g * b')) * μ (g * c') = μ c' * star (μ b') := by
    rw [h.mul g b' hg hb, h.mul g c' hg hc, star_mul, mul_assoc, ← mul_assoc (star (μ g)),
      h.isometry g hg, one_mul, h.commute_coprime c' b' hc hb hbc.symm]
  calc mon μ e a (g * b') γ * mon μ e (g * c') d δ
      = μ a * e γ * (star (μ (g * b')) * μ (g * c')) * (e δ * star (μ d)) := by
        simp only [mon, mul_assoc]
    _ = μ a * (e γ * μ c') * (star (μ b') * e δ) * star (μ d) := by
        rw [hin]; simp only [mul_assoc]
    _ = μ a * (μ c' * e (c' • γ)) * (e (b' • δ) * star (μ b')) * star (μ d) := by
        rw [h.e_mu c' γ hc, h.star_mu_e hb]
    _ = _ := by
        rw [mon, h.mul a c' ha hc, h.mul d b' hd hb, star_mul, h.e_add]
        simp only [mul_assoc]

/-- **Removing a common factor.** -/
theorem HeckeRelations.mon_reduce (h : HeckeRelations H G μ e) {k a b : ℕ} (hk : 0 < k)
    (ha : 0 < a) (hb : 0 < b) (γ : G) (hfin : {δ : G | k • δ = γ}.Finite) :
    mon μ e (a * k) (b * k) γ =
      (k : ℚ)⁻¹ • ∑ δ ∈ hfin.toFinset, mon μ e a b δ := by
  have h1 : mon μ e (a * k) (b * k) γ = μ a * (μ k * e γ * star (μ k)) * star (μ b) := by
    rw [mon, h.mul a k ha hk, h.mul b k hb hk, star_mul]
    simp only [mul_assoc]
  rw [h1, h.average k γ hk, finsum_mem_eq_finite_toFinset_sum _ hfin, mul_smul_comm,
    smul_mul_assoc, Finset.mul_sum, Finset.sum_mul]
  rfl

end

/-- The index set of the reduced monomials: coprime positive `a`, `b` and `γ ∈ ℚ/ℤ`. -/
abbrev RedIdx : Type := {p : ℕ × ℕ // 0 < p.1 ∧ 0 < p.2 ∧ Nat.Coprime p.1 p.2} × QmodZ

/-- The reduced monomials. -/
def redMon {H : Type*} [Ring H] [StarRing H] (μ : ℕ → H) (e : QmodZ → H) (i : RedIdx) : H :=
  mon μ e i.1.1.1 i.1.1.2 i.2

/-- **A basis of reduced monomials gives the presentation.** -/
theorem bostConnesProp18_of_basis {H : Type} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H]
    {μ : ℕ → H} {e : QmodZ → H} (h : HeckeRelations H QmodZ μ e)
    (hli : LinearIndependent ℚ (redMon μ e))
    (hspan : ⊤ ≤ Submodule.span ℚ (Set.range (redMon μ e))) : BostConnesProp18 H μ e := by
  refine ⟨h, fun B _ _ _ _ μ' e' h' => ?_⟩
  let b := Module.Basis.mk hli hspan
  let f : H →ₗ[ℚ] B := b.constr ℚ (redMon μ' e')
  have hred : ∀ i, f (redMon μ e i) = redMon μ' e' i := fun i => by
    have : b i = redMon μ e i := by simp [b]
    rw [← this]; exact b.constr_basis ℚ _ i
  have hmon : ∀ a c : ℕ, 0 < a → 0 < c → ∀ γ, f (mon μ e a c γ) = mon μ' e' a c γ := by
    intro a c ha hc γ
    obtain ⟨k, a', c', hk, hco, rfl, rfl⟩ := Nat.exists_coprime' (Nat.gcd_pos_of_pos_left c ha)
    have ha' : 0 < a' := Nat.pos_of_mul_pos_right ha
    have hc' : 0 < c' := Nat.pos_of_mul_pos_right hc
    rw [h.mon_reduce hk ha' hc' γ (finite_division k hk γ),
      h'.mon_reduce hk ha' hc' γ (finite_division k hk γ), map_smul, map_sum]
    exact congrArg _ (Finset.sum_congr rfl fun δ _ => hred (⟨(a', c'), ha', hc', hco⟩, δ))
  have hone : f 1 = 1 := by
    have e1 : ∀ {A : Type} [Ring A] [StarRing A] [Algebra ℚ A] {m : ℕ → A} {u : QmodZ → A},
        HeckeRelations A QmodZ m u → mon m u 1 1 0 = 1 := fun hA => by
      rw [mon, hA.mu_one, hA.e_zero, star_one, one_mul, one_mul]
    rw [← e1 h, hmon 1 1 one_pos one_pos, e1 h']
  have hmulmon : ∀ i j, f (redMon μ e i * redMon μ e j) =
      f (redMon μ e i) * f (redMon μ e j) := by
    rintro ⟨⟨⟨a, c⟩, ha, hc, -⟩, γ⟩ ⟨⟨⟨p, q⟩, hp, hq, -⟩, δ⟩
    rw [hred, hred]
    simp only [redMon] at *
    obtain ⟨k, c', p', hk, hco, hc', hp'⟩ := Nat.exists_coprime' (Nat.gcd_pos_of_pos_left p hc)
    subst hc' hp'
    have hc0 : 0 < c' := Nat.pos_of_mul_pos_right hc
    have hp0 : 0 < p' := Nat.pos_of_mul_pos_right hp
    rw [mul_comm c' k, mul_comm p' k, h.mon_mul ha hc0 hk hp0 hq hco,
      h'.mon_mul ha hc0 hk hp0 hq hco,
      hmon _ _ (Nat.mul_pos ha hp0) (Nat.mul_pos hq hc0)]
  have hs : Submodule.span ℚ (Set.range (redMon μ e)) = ⊤ := top_le_iff.mp hspan
  have hmul : ∀ x y, f (x * y) = f x * f y := by
    have : (LinearMap.mul ℚ H).compr₂ f = (LinearMap.mul ℚ B).compl₁₂ f f :=
      LinearMap.ext_on_range hs fun i => LinearMap.ext_on_range hs fun j => hmulmon i j
    exact fun x y => LinearMap.congr_fun₂ this x y
  have hstar : ∀ x, f (star x) = star (f x) := by
    intro x
    have hx : x ∈ Submodule.span ℚ (Set.range (redMon μ e)) := hs ▸ Submodule.mem_top
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨⟨⟨⟨a, c⟩, ha, hc, -⟩, γ⟩, rfl⟩ := hx
      rw [hred]
      simp only [redMon] at *
      rw [h.star_mon, h'.star_mon, hmon c a hc ha]
    | zero => simp
    | add x y _ _ hx hy => rw [star_add, map_add, map_add, star_add, hx, hy]
    | smul q x _ hx => rw [star_smul, map_smul, map_smul, star_smul, hx]
  have mu_mon : ∀ {A : Type} [Ring A] [StarRing A] [Algebra ℚ A] {m : ℕ → A} {u : QmodZ → A},
      HeckeRelations A QmodZ m u → ∀ n, mon m u n 1 0 = m n := fun hA n => by
    rw [mon, hA.mu_one, hA.e_zero, star_one, mul_one, mul_one]
  have e_mon : ∀ {A : Type} [Ring A] [StarRing A] [Algebra ℚ A] {m : ℕ → A} {u : QmodZ → A},
      HeckeRelations A QmodZ m u → ∀ γ, mon m u 1 1 γ = u γ := fun hA γ => by
    rw [mon, hA.mu_one, star_one, mul_one, one_mul]
  let F : H →⋆ₐ[ℚ] B :=
    { AlgHom.ofLinearMap f hone hmul with map_star' := hstar }
  refine ⟨F, ⟨fun n hn => ?_, fun γ => ?_⟩, ?_⟩
  · change f (μ n) = μ' n
    rw [← mu_mon h n, hmon n 1 hn one_pos, mu_mon h']
  · change f (e γ) = e' γ
    rw [← e_mon h γ, hmon 1 1 one_pos one_pos, e_mon h']
  · rintro F' ⟨hF1, hF2⟩
    have : (F' : H →ₐ[ℚ] B).toLinearMap = f := LinearMap.ext_on_range hs fun i => by
      rw [hred]
      change F' (mon _ _ _ _ _) = mon _ _ _ _ _
      rw [mon, map_mul, map_mul, map_star, hF1 _ i.1.2.1, hF1 _ i.1.2.2.1, hF2]
      rfl
    exact StarAlgHom.ext fun x => LinearMap.congr_fun this x

end BostConnes
