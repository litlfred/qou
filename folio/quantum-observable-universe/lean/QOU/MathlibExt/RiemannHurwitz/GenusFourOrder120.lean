import QOU.MathlibExt.RiemannHurwitz.FourPointSymmetry

/-!
# 120 automorphisms in genus 4: Bring's curve

* `IsFourPoint.exists_isBringModel`: a cyclic cover of degree 5 with four symmetric branch points
  and no involution with a quotient of genus 0 is Bring's curve.
* `exists_fourPoint`: an automorphism of order 5 of a curve of genus 4 gives such a cover.
* `IsTransitiveType.exists_isBringModel`: a group of order 120 that permutes the 60 Weierstrass
  points of a curve of genus 4 transitively gives Bring's curve.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction IntermediateField

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- A change of the generator `y` that reduces the exponents to `1, -1, -r`. -/
theorem IsFourPoint.exists_reduced {σ : E ≃ₐ[k] E} {ν₀ : curvePoints k E} {x y : E}
    {μ : Fin 3 → curvePoints k E} {c : Fin 3 → k} {n : Fin 3 → ℕ}
    (h : IsFourPoint σ ν₀ x y μ c n) {u v r l j₀ j₁ j₂ : ℕ} (huv : u * v = 1 + 5 * l)
    (h0 : n 0 * u = j₀ * 5 + 1) (h1 : n 1 * u + 1 = j₁ * 5) (h2 : n 2 * u + r = j₂ * 5) :
    ∃ z : E, z ≠ 0 ∧ adjoin k {x, z} = ⊤ ∧
      z ^ 5 * ((x - algebraMap k E (c 1)) * (x - algebraMap k E (c 2)) ^ r) =
        x - algebraMap k E (c 0) := by
  have hne : ∀ i, x - algebraMap k E (c i) ≠ 0 := fun i => sub_const_ne_zero h.trans _
  have hmem : ∀ i, x - algebraMap k E (c i) ∈ adjoin k {x} := fun i =>
    sub_mem (mem_adjoin_simple_self k x) (IntermediateField.algebraMap_mem _ _)
  have hrel := h.rel
  rw [Fin.prod_univ_three] at hrel
  have a0 := hne 0
  have a1 := hne 1
  have a2 := hne 2
  have hD0 := mul_ne_zero (mul_ne_zero (pow_ne_zero j₀ a0) (pow_ne_zero j₁ a1)) (pow_ne_zero j₂ a2)
  refine ⟨y ^ u / ((x - algebraMap k E (c 0)) ^ j₀ * (x - algebraMap k E (c 1)) ^ j₁ *
      (x - algebraMap k E (c 2)) ^ j₂), div_ne_zero (pow_ne_zero _ h.ne_zero) hD0,
    gen_of_power h.gen h.ne_zero ?_ ?_ hD0 huv, ?_⟩
  · rw [hrel]
    exact mul_mem (mul_mem (pow_mem (hmem 0) _) (pow_mem (hmem 1) _)) (pow_mem (hmem 2) _)
  · exact mul_mem (mul_mem (pow_mem (hmem 0) _) (pow_mem (hmem 1) _)) (pow_mem (hmem 2) _)
  · rw [div_pow, div_mul_eq_mul_div, div_eq_iff (pow_ne_zero _ hD0), ← pow_mul, mul_comm u 5,
      pow_mul, hrel]
    generalize x - algebraMap k E (c 0) = A
    generalize x - algebraMap k E (c 1) = B
    generalize x - algebraMap k E (c 2) = C'
    calc _ = A ^ (n 0 * u) * B ^ (n 1 * u + 1) * C' ^ (n 2 * u + r) := by
          simp only [mul_pow, pow_mul, pow_add]; ring
      _ = _ := by rw [h0, h1, h2]; simp only [mul_pow, pow_mul, pow_add]; ring

/-- **Four symmetric branch points give Bring's curve.** -/
theorem IsFourPoint.exists_isBringModel {σ : E ≃ₐ[k] E} {ν₀ : curvePoints k E} {x y : E}
    {μ : Fin 3 → curvePoints k E} {c : Fin 3 → k} {n : Fin 3 → ℕ}
    (h : IsFourPoint σ ν₀ x y μ c n) (hs : IsSymmetric σ) (hg : genus k E ≠ 0)
    (hW : ∀ t : E ≃ₐ[k] E, orderOf t = 2 → IsQuotientGenus k (Subgroup.zpowers t) (genus k E) 0 →
      (fixedBy (curvePoints k E) t).Finite → fixCount t ≠ 2 * genus k E + 2) :
    ∃ x' t : E, IsBringModel k x' t := by
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  obtain ⟨e, u, v, huv, h0, h1, h2⟩ := h.exponents hs
  replace h := h.reindex e
  have hcast : ∀ (a b : ℕ) (w : ZMod 5), w * a = b → (a * w.val) % 5 = b % 5 := fun a b w hw => by
    rw [← ZMod.natCast_eq_natCast_iff']
    push_cast
    rw [ZMod.natCast_zmod_val, mul_comm]; exact hw
  have e0 := hcast _ 1 u (by push_cast; exact h0)
  have e1 := hcast _ 4 u (by push_cast; exact h1)
  have euv := hcast v.val 1 u (by rw [ZMod.natCast_zmod_val]; push_cast; exact huv)
  rcases h2 with h2 | h2
  · exfalso
    have e2 := hcast _ 4 u (by push_cast; exact h2)
    obtain ⟨z, hz, hgen, hrel⟩ := h.exists_reduced (u := u.val) (v := v.val) (r := 1)
      (l := v.val * u.val / 5) (j₀ := n (e 0) * u.val / 5) (j₁ := (n (e 1) * u.val + 1) / 5)
      (j₂ := (n (e 2) * u.val + 1) / 5) (by rw [mul_comm]; omega)
      (by simp only [Function.comp]; omega) (by simp only [Function.comp]; omega)
      (by simp only [Function.comp]; omega)
    rw [pow_one] at hrel
    obtain ⟨hzt, B, hB, D, hD, hq, hg'⟩ := quadratic_of_exponents h.trans
      (h.inj.ne (by decide)) (h.inj.ne (by decide)) hz hgen hrel
    obtain ⟨t, t1, t2, t3, t4⟩ := exists_hyperelliptic hg hzt hB hD hq hg'
    exact hW t t1 t2 t3 t4
  · have e2 := hcast _ 3 u (by push_cast; exact h2)
    obtain ⟨z, hz, hgen, hrel⟩ := h.exists_reduced (u := u.val) (v := v.val) (r := 2)
      (l := v.val * u.val / 5) (j₀ := n (e 0) * u.val / 5) (j₁ := (n (e 1) * u.val + 1) / 5)
      (j₂ := (n (e 2) * u.val + 2) / 5) (by rw [mul_comm]; omega)
      (by simp only [Function.comp]; omega) (by simp only [Function.comp]; omega)
      (by simp only [Function.comp]; omega)
    exact isBringModel_of_exponents h.trans (h.inj.ne (by decide)) (h.midpoint hs huv h0 h1 h2)
      hgen hrel

/-- A cyclic cover of degree 5 with four fixed points. -/
theorem exists_fourPoint_of_model {σ : E ≃ₐ[k] E} (hσ : orderOf σ = 5) {g : ℕ}
    (hq : IsQuotientGenus k (Subgroup.zpowers σ) g 0) {ν₀ : curvePoints k E} (hν : σ • ν₀ = ν₀)
    {ζ : k} (hζ : IsPrimitiveRoot ζ 5) {x y : E} {P : k[X]} (m : IsCyclicModel σ 5 ζ ν₀ x y P)
    (h4 : fixCount σ = 4) : ∃ μ c n, IsFourPoint σ ν₀ x y μ c n := by
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  have h1 := m.card_roots hσ hq hν hζ
  have hP := m.monic
  have h3 : {c | P.IsRoot c}.ncard = 3 := by omega
  haveI : Finite {c | P.IsRoot c} := finite_setOf_isRoot hP.ne_zero
  haveI := Fintype.ofFinite {c | P.IsRoot c}
  let e := Fintype.equivFinOfCardEq (α := {c | P.IsRoot c}) (n := 3)
    (by rw [← Nat.card_eq_fintype_card]; exact h3)
  let c : Fin 3 → k := fun i => (e.symm i).1
  have hinj : Function.Injective c := Subtype.val_injective.comp e.symm.injective
  have hroot : ∀ i, P.IsRoot (c i) := fun i => (e.symm i).2
  choose μ hμ using fun i => exists_point_value m.trans (c i)
  have hfix : ∀ i, σ • μ i = μ i := fun i => (m.fixed_iff hσ hq hζ (hμ i)).2 (hroot i)
  have hne : ∀ i, μ i ≠ ν₀ := fun i => m.ne_base (hμ i)
  have hprod : P = ∏ i, (X - C (c i)) ^ P.rootMultiplicity (c i) :=
    eq_prod_rootMultiplicity hinj hP fun a ha => ⟨e ⟨a, ha⟩, by simp [c]⟩
  have hdeg : P.natDegree = ∑ i, P.rootMultiplicity (c i) := by
    conv_lhs => rw [hprod]
    rw [natDegree_prod _ _ fun i _ => pow_ne_zero _ (X_sub_C_ne_zero _)]
    exact Finset.sum_congr rfl fun i _ => by rw [natDegree_pow, natDegree_X_sub_C, mul_one]
  refine ⟨μ, c, fun i => P.rootMultiplicity (c i), ?_⟩
  exact {
    trans := m.trans
    ne_zero := m.ne_zero
    rel := by
      rw [m.rel]
      conv_lhs => rw [hprod]
      simp
    gen := m.gen (by norm_num) hσ hζ
    inj := hinj
    pos := fun i => (rootMultiplicity_pos hP.ne_zero).2 (hroot i)
    lt := fun i => m.mult _
    sum := by rw [← hdeg]; exact m.not_dvd_natDegree hν hζ
    fix₀ := hν
    fix := hfix
    all := fun ν hν' => by
      by_cases h0 : ν = ν₀
      · exact .inl h0
      obtain ⟨d, hd⟩ := m.exists_value h0
      have hr := (m.fixed_iff hσ hq hζ hd).1 hν'
      have hmem : d ∈ {c | P.IsRoot c} := hr
      have hc : c (e ⟨d, hmem⟩) = d := by simp [c]
      refine .inr ⟨e ⟨d, hmem⟩, m.eq_of_value hσ hq (hfix _) (hμ _) ?_⟩
      rw [hc]; exact hd
    ne := hne
    inj' := fun i j hij => by
      by_contra hne'
      have h5 := m.ord_sub_self hσ hq (hfix i) (hμ i)
      have h6 := hμ j
      rw [← hij] at h6
      have h7 := Near.sub (μ i).2.1 (hμ i) h6
      have e7 : x - algebraMap k E (c i) - (x - algebraMap k E (c j)) =
          algebraMap k E (c j - c i) := by rw [map_sub]; ring
      rw [e7] at h7
      exact hne' (hinj (sub_eq_zero.1 (Near.const_eq_zero (μ i).2.1 (μ i).2.2.2 h7)).symm)
    ord_y := fun i => m.ord_y hσ hq (hfix i) (hμ i)
    ord_y₀ := by rw [m.ord_y_base, hdeg]
    ord₀ := fun i => by rw [m.ord_sub_base]; norm_num
    ord := fun i => by rw [m.ord_sub_self hσ hq (hfix i) (hμ i)]; norm_num
    ord' := fun i ν h5 h6 => m.ord_sub_other hσ hq (hfix i) (hμ i) h5 h6
    symm := fun τ a hτ ν hν' => by
      have h5 : ∀ i : ℕ, σ ^ i • ν = ν := fun i => (stabilizer (E ≃ₐ[k] E) ν).pow_mem hν' i
      have h6 : σ • τ • ν = τ • ν := by rw [← mul_smul, hτ, mul_smul, h5]
      exact ⟨h6, by exact_mod_cast m.ord_symm hσ hq hτ h6⟩ }

/-- An automorphism of order 5 of a curve of genus 4. -/
theorem exists_fourPoint (hg : genus k E = 4) {σ : E ≃ₐ[k] E} (hσ : orderOf σ = 5) :
    ∃ ν₀ x y μ c n, IsFourPoint σ ν₀ x y μ c n := by
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  obtain ⟨g', hq, hRH⟩ := hurwitz_prime hσ
  rw [hg] at hRH
  push_cast at hRH
  obtain ⟨rfl, hr⟩ : g' = 0 ∧ fixCount σ = 4 := by omega
  obtain ⟨ν₀, hν⟩ : (fixedBy (curvePoints k E) σ).Nonempty :=
    Set.nonempty_of_ncard_ne_zero (by rw [fixCount] at hr; omega)
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, y, P, m⟩ := exists_cyclicModel hσ hq hν hζ.pow_eq_one
  obtain ⟨μ, c, n, h⟩ := exists_fourPoint_of_model hσ hq hν hζ m hr
  exact ⟨ν₀, x, y, μ, c, n, h⟩

/-- If the points with a stabiliser of order `p` form one orbit of `G`, then normalisers of `σ`
move the fixed points of `σ` to each other. -/
theorem isSymmetric_of_count {G : Subgroup (E ≃ₐ[k] E)} [Finite G] {σ : E ≃ₐ[k] E} {p : ℕ}
    [hp : Fact p.Prime] (hσG : σ ∈ G) (hσ : orderOf σ = p)
    (hst : ∀ ν : curvePoints k E, σ • ν = ν → Nat.card (stabilizer G ν) = p)
    (hcount : {ν : curvePoints k E | Nat.card (stabilizer G ν) = p}.ncard * p = Nat.card G) :
    IsSymmetric σ := by
  intro ν ν' hν hν'
  have hfin : {μ : curvePoints k E | Nat.card (stabilizer G μ) = p}.Finite := by
    refine Set.finite_of_ncard_ne_zero fun h0 => ?_
    rw [h0, zero_mul] at hcount
    exact Nat.card_pos.ne hcount
  have hsub : orbit G ν ⊆ {μ : curvePoints k E | Nat.card (stabilizer G μ) = p} := by
    rintro _ ⟨g, rfl⟩
    rw [Set.mem_setOf_eq, ← hst ν hν]
    exact (Nat.card_congr (stabilizerEquivStabilizerOfOrbitRel ⟨g, rfl⟩).toEquiv)
  have horb : orbit G ν = {μ : curvePoints k E | Nat.card (stabilizer G μ) = p} := by
    refine Set.eq_of_subset_of_ncard_le hsub ?_ hfin
    refine Nat.le_of_mul_le_mul_right (c := p) ?_ hp.out.pos
    rw [hcount, ← index_stabilizer, mul_comm]
    conv_rhs => rw [← hst ν hν]
    rw [Subgroup.card_mul_index]
  obtain ⟨τ, hτ⟩ : ν' ∈ orbit G ν := horb ▸ hst ν' hν'
  -- the stabiliser of `ν` is generated by `σ`
  let s : stabilizer G ν := ⟨⟨σ, hσG⟩, hν⟩
  have hs : orderOf s = p := by
    rw [← Subgroup.orderOf_coe, ← Subgroup.orderOf_coe]; exact hσ
  have hgen : ∀ t : stabilizer G ν, ∃ a : ℕ, s ^ a = t := fun t => by
    have h1 : Subgroup.zpowers s = ⊤ :=
      Subgroup.eq_top_of_card_eq _ (by rw [Nat.card_zpowers, hs, hst ν hν])
    have h2 : t ∈ Submonoid.powers s :=
      mem_powers_iff_mem_zpowers.2 (h1 ▸ Subgroup.mem_top t)
    exact h2
  have h3 : (τ⁻¹ * ⟨σ, hσG⟩ * τ) • ν = ν := by
    have h4 : τ • ν = ν' := hτ
    have h5 : (⟨σ, hσG⟩ : G) • ν' = ν' := hν'
    rw [mul_smul, mul_smul, h4, h5, ← h4, inv_smul_smul]
  obtain ⟨a, ha⟩ := hgen ⟨_, h3⟩
  refine ⟨τ.1, a, ?_, hτ⟩
  have h6 := congrArg (fun t : stabilizer G ν => (t.1.1 : E ≃ₐ[k] E)) ha
  have h7 : σ ^ a = τ.1⁻¹ * σ * τ.1 := h6
  rw [h7]; group

/-- **120 automorphisms: Bring's curve.** -/
theorem IsTransitiveType.exists_isBringModel {G : Subgroup (E ≃ₐ[k] E)} [Finite G]
    (h : IsTransitiveType G (genus k E) 2 [2, 4, 5]) (hg : genus k E = 4)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E) :
    ∃ x t : E, IsBringModel k x t := by
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  obtain ⟨σ, hσG, -, -, -, hσ⟩ := h.exists_fixing (n := 5) (d := 5) (by simp) (by norm_num)
    (by norm_num) dvd_rfl
  obtain ⟨ν₀, x, y, μ, c, n, hF⟩ := exists_fourPoint hg hσ
  refine hF.exists_isBringModel (isSymmetric_of_count hσG hσ (fun ν hν => ?_) ?_) (by omega)
    fun t ht _ _ h4 => ?_
  · let s : stabilizer G ν := ⟨⟨σ, hσG⟩, hν⟩
    have hs : orderOf s = 5 := by
      rw [← Subgroup.orderOf_coe, ← Subgroup.orderOf_coe]; exact hσ
    have h1 : 5 ∣ Nat.card (stabilizer G ν) := hs ▸ orderOf_dvd_natCard s
    rcases h.mem ν with h2 | h2
    · rw [h2] at h1; omega
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at h2
      omega
  · have := h.count 5 (by norm_num)
    rwa [show List.count 5 [2, 4, 5] = 1 by decide, one_mul] at this
  · obtain ⟨-, g'', h6, h7⟩ := hurwitz_involution ht (by rw [hcard, hg]; norm_num)
    rw [h4] at h7
    push_cast at h7
    omega

end RiemannRoch
