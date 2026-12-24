import MathlibExt.GroupsOrder144And252
import MathlibExt.GenusFourSignatures
import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder120

/-!
# At most 120 automorphisms in genus 4

`card_le_of_genus_four`: a finite group of automorphisms of a curve of genus 4 has at most 120
elements, and if it has 120 elements, the curve is Bring's curve.

By the Riemann–Hurwitz formula a group with at least 120 elements has 120, 144 or 252 elements, and
three branch points with indices `2, 4, 5` or `2, 3, 8` or `2, 3, 7`.

* 252: an automorphism of order 7 with a fixed point has only one. So the group of order 7 is its
  own normaliser, and it has a normal complement of order 36. The complement contains the
  stabilisers of the 126 points with a stabiliser of order 2, too many for genus 4
  (`normal_bound`).
* 144: by `GenusFourGroups.order144` there is a normal subgroup of order 9 or 16, which again
  contains too many stabilisers, or an element of order 3 that commutes with `σ = τ²` for each `τ`.
  Take `τ` of order 8 with a fixed point. The element of order 3 fixes no fixed point of `σ` or
  `σ²`, so both numbers of fixed points are divisible by 3, which contradicts the Riemann–Hurwitz
  formula for `σ`.
* 120: an element of order 5 gives a cyclic cover of degree 5 with four symmetric branch points. The
  curve is not hyperelliptic, because the 10 fixed points of the involution would be stable under
  the group, and each orbit has at least 24 points.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Prop. 2.11.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- A normal subgroup with index prime to `s` contains the stabilisers of order `s`, which bounds
the number of points with such a stabiliser. -/
theorem normal_bound {G : Subgroup (E ≃ₐ[k] E)} [Finite G] (N : Subgroup G) [N.Normal] {s : ℕ}
    (hs : 2 ≤ s) (hc : Nat.Coprime s N.index) :
    {ν : curvePoints k E | Nat.card (stabilizer G ν) = s}.ncard * (s - 1) + 2 ≤
      2 * genus k E + 2 * Nat.card N := by
  set S := {ν : curvePoints k E | Nat.card (stabilizer G ν) = s} with hS
  let H : Subgroup (E ≃ₐ[k] E) := N.map G.subtype
  have hHc : Nat.card H = Nat.card N :=
    Nat.card_congr (N.equivMapOfInjective _ G.subtype_injective).symm.toEquiv
  haveI : Finite H := Nat.finite_of_card_ne_zero (hHc ▸ Nat.card_pos.ne')
  obtain ⟨g', hq⟩ := exists_quotient (k := k) (E := E) H
  obtain ⟨T, hT, hRH⟩ := hq.hurwitz
  have hmem : ∀ ν ∈ S, ∀ τ : stabilizer G ν, τ.1 ∈ N := fun ν hν τ => by
    have h1 : (QuotientGroup.mk' N τ.1) ^ s = 1 := by
      rw [← map_pow]
      have h2 := pow_card_eq_one' (x := τ)
      rw [show Nat.card (stabilizer G ν) = s from hν] at h2
      rw [show τ.1 ^ s = 1 from congrArg Subtype.val h2, map_one]
    have h2 : orderOf (QuotientGroup.mk' N τ.1) ∣ N.index := orderOf_dvd_natCard _
    have h3 := Nat.dvd_gcd (orderOf_dvd_of_pow_eq_one h1) h2
    rw [hc] at h3
    exact (QuotientGroup.eq_one_iff _).1 (orderOf_eq_one_iff.1 (Nat.dvd_one.1 h3))
  have hle : ∀ ν ∈ S, s ≤ Nat.card (stabilizer H ν) := fun ν hν => by
    rw [← show Nat.card (stabilizer G ν) = s from hν]
    refine Nat.card_le_card_of_injective (fun τ : stabilizer G ν =>
      (⟨⟨τ.1.1, τ.1, hmem ν hν τ, rfl⟩, τ.2⟩ : stabilizer H ν)) fun τ τ' h => ?_
    exact Subtype.ext (Subtype.ext (congrArg (fun a : stabilizer H ν => a.1.1) h))
  have hST : S ⊆ T := fun ν hν => by
    by_contra h
    have h1 := hle ν hν
    rw [hT ν h, Subgroup.card_bot] at h1
    omega
  have hfin : S.Finite := T.finite_toSet.subset hST
  have h1 : S.ncard * (s - 1) ≤ ∑ ν ∈ T, (Nat.card (stabilizer H ν) - 1) := by
    rw [Set.ncard_eq_toFinset_card S hfin, ← smul_eq_mul, ← Finset.sum_const]
    refine (Finset.sum_le_sum (g := fun ν => Nat.card (stabilizer H ν) - 1) fun ν hν => ?_).trans
      (Finset.sum_le_sum_of_subset (hfin.toFinset_subset.2 hST))
    exact Nat.sub_le_sub_right (hle ν (hfin.mem_toFinset.1 hν)) 1
  rw [hHc] at hRH
  have h2 : (0 : ℤ) ≤ Nat.card N * (2 * g') := by positivity
  have h3 : ((S.ncard * (s - 1) : ℕ) : ℤ) ≤
      ((∑ ν ∈ T, (Nat.card (stabilizer H ν) - 1) : ℕ) : ℤ) := by exact_mod_cast h1
  push_cast at h3 hRH ⊢
  zify
  linarith

/-- The fixed points of an involution with a quotient of genus 0 are Weierstrass points, so a group
of automorphisms permutes them. -/
theorem smul_fixed_of_hyperelliptic (hg : 2 ≤ genus k E) {t : E ≃ₐ[k] E} (ht : orderOf t = 2)
    (hq : IsQuotientGenus k (Subgroup.zpowers t) (genus k E) 0) {ν : curvePoints k E}
    (hν : t • ν = ν) (σ : E ≃ₐ[k] E) : t • σ • ν = σ • ν := by
  have h2 : Nat.card (Subgroup.zpowers t) = 2 := by rw [Nat.card_zpowers, ht]
  have hfix : ∀ τ ∈ Subgroup.zpowers t, τ • ν = ν := by
    rintro _ ⟨i, rfl⟩
    exact (stabilizer (E ≃ₐ[k] E) ν).zpow_mem hν i
  have htop : stabilizer (Subgroup.zpowers t) ν = ⊤ := by
    rw [eq_top_iff]
    exact fun τ _ => hfix τ.1 τ.2
  have hW : ν.1 ∈ weierstrassSet k E (genus k E) := by
    obtain ⟨x, hx, -, h3, h4, -⟩ := hq.line rfl ν
    refine ⟨ν.2, x, ?_, ?_, fun ν' hν' hne => h4 ⟨ν', hν'⟩ ?_⟩
    · rintro ⟨c, rfl⟩
      exact hx (isAlgebraic_algebraMap c)
    · rw [h3, htop, Subgroup.card_top, h2]
      push_cast
      omega
    · rintro ⟨τ, hτ⟩
      exact hne (congrArg Subtype.val (hτ.symm.trans (hfix τ.1 τ.2)))
  have hW' : (σ • ν).1 ∈ weierstrassSet k E (genus k E) := comp_mem_weierstrassSet hW σ.symm
  have h5 : (⟨t, Subgroup.mem_zpowers t⟩ : Subgroup.zpowers t) ∈
      stabilizer (Subgroup.zpowers t) (σ • ν) := by
    rw [hq.double h2 rfl _ hW']; exact Subgroup.mem_top _
  exact h5

/-- There is no group of order 252 with the indices `2, 3, 7`. -/
theorem no_order_252 (hg : genus k E = 4) {G : Subgroup (E ≃ₐ[k] E)} [Finite G]
    (hG : Nat.card G = 252)
    (h2 : {ν : curvePoints k E | Nat.card (stabilizer G ν) = 2}.ncard * 2 = 252)
    (h7 : {ν : curvePoints k E | Nat.card (stabilizer G ν) = 7}.ncard * 7 = 252) : False := by
  haveI : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  obtain ⟨ν₀, hν₀⟩ := Set.nonempty_of_ncard_ne_zero (s :=
    {ν : curvePoints k E | Nat.card (stabilizer G ν) = 7}) (by omega)
  rw [Set.mem_setOf_eq] at hν₀
  let P : Sylow 7 G := Sylow.ofCard (stabilizer G ν₀) (by
    rw [hν₀, hG, show 252 = 7 ^ 1 * 36 by norm_num,
      WeierstrassSignature.factorization_pow_mul (by norm_num), pow_one])
  have hPc : Nat.card (P : Subgroup G) = 7 := hν₀
  obtain ⟨c, hc⟩ := exists_prime_orderOf_dvd_card' (G := stabilizer G ν₀) 7 (by rw [hν₀])
  have hc' : orderOf (c.1.1 : E ≃ₐ[k] E) = 7 := by
    rw [Subgroup.orderOf_coe, Subgroup.orderOf_coe, hc]
  obtain ⟨g', -, hRH⟩ := hurwitz_prime (k := k) hc'
  rw [hg] at hRH
  push_cast at hRH
  have hf : fixCount (c.1.1 : E ≃ₐ[k] E) = 1 := by omega
  obtain ⟨μ, hμ⟩ := Set.ncard_eq_one.1 hf
  have huniq : ∀ ν : curvePoints k E, c.1 • ν = ν → ν = ν₀ := fun ν hν => by
    have e1 : ν ∈ fixedBy (curvePoints k E) (c.1.1 : E ≃ₐ[k] E) := hν
    have e2 : ν₀ ∈ fixedBy (curvePoints k E) (c.1.1 : E ≃ₐ[k] E) := c.2
    rw [hμ, Set.mem_singleton_iff] at e1 e2
    rw [e1, e2]
  have hN : (P : Subgroup G).normalizer ≤ Subgroup.centralizer (P : Set G) := by
    have h1 : (P : Subgroup G).normalizer ≤ (P : Subgroup G) := fun n hn => by
      refine huniq (n • ν₀) ?_
      have h3 : n⁻¹ * c.1 * n ∈ (P : Subgroup G) :=
        (Subgroup.mem_normalizer_iff''.1 hn c.1).1 c.2
      have h4 : (n⁻¹ * c.1 * n) • ν₀ = ν₀ := h3
      rw [mul_smul, mul_smul, inv_smul_eq_iff] at h4
      exact h4
    haveI : IsCyclic (P : Subgroup G) := isCyclic_of_prime_card hPc
    haveI : IsMulCommutative (P : Subgroup G) := ⟨⟨fun a b => IsCyclic.commGroup.mul_comm a b⟩⟩
    exact h1.trans (Subgroup.le_centralizer _)
  obtain ⟨N, hNn, hNc⟩ := GenusFourGroups.exists_normal_complement P hN
  have hNc' : Nat.card N * 7 = 252 := by rw [← hG, ← hNc]; exact congrArg _ hPc.symm
  have h36 : Nat.card N = 36 := by omega
  have hi : N.index = 7 := by
    have := N.card_mul_index
    rw [h36, hG] at this; omega
  have := normal_bound N (s := 2) le_rfl (by rw [hi]; norm_num)
  rw [hg, h36] at this
  omega

/-- There is no group of order 144 with the indices `2, 3, 8`. -/
theorem no_order_144 (hg : genus k E = 4) {G : Subgroup (E ≃ₐ[k] E)} [Finite G]
    (hG : Nat.card G = 144)
    (hmem : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
      Nat.card (stabilizer G ν) ∈ [2, 3, 8])
    (h3 : {ν : curvePoints k E | Nat.card (stabilizer G ν) = 3}.ncard * 3 = 144)
    (h8 : {ν : curvePoints k E | Nat.card (stabilizer G ν) = 8}.ncard * 8 = 144) : False := by
  have hidx : ∀ N : Subgroup G, Nat.card N * N.index = 144 := fun N => hG ▸ N.card_mul_index
  rcases GenusFourGroups.order144 hG with ⟨N, hN, hc⟩ | ⟨N, hN, hc⟩ | ⟨q, hq, hcomm⟩
  · have hi := hidx N
    rw [hc] at hi
    have := normal_bound N (s := 3) (by norm_num)
      (by rw [show N.index = 16 by omega]; norm_num)
    rw [hg, hc] at this
    omega
  · have hi := hidx N
    rw [hc] at hi
    have := normal_bound N (s := 8) (by norm_num)
      (by rw [show N.index = 9 by omega]; norm_num)
    rw [hg, hc] at this
    omega
  · haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    obtain ⟨ν, hν⟩ := Set.nonempty_of_ncard_ne_zero (s :=
      {ν : curvePoints k E | Nat.card (stabilizer G ν) = 8}) (by omega)
    rw [Set.mem_setOf_eq] at hν
    haveI := isCyclic_stabilizer (k := k) G ν
    obtain ⟨τ, hτ⟩ := IsCyclic.exists_generator (α := stabilizer G ν)
    have ho : orderOf τ = 8 := by rw [orderOf_eq_card_of_forall_mem_zpowers hτ, hν]
    have hoG : orderOf τ.1 = 8 := by rw [Subgroup.orderOf_coe, ho]
    have ho4 : orderOf (τ.1 ^ 2) = 4 := by
      rw [orderOf_pow' _ (by norm_num), hoG]; norm_num
    obtain ⟨σ, hσd⟩ : ∃ σ : E ≃ₐ[k] E, σ = ((τ.1 ^ 2 : G) : E ≃ₐ[k] E) := ⟨_, rfl⟩
    have hσ : orderOf σ = 4 := by rw [hσd, Subgroup.orderOf_coe, ho4]
    obtain ⟨g', -, hfin, hRH⟩ := hurwitz_powers (k := k) (by norm_num) hσ
    have f1 := hfin 1 (by simp)
    have f2 := hfin 2 (by simp)
    rw [pow_one] at f1
    have e3 : fixCount (σ ^ 3) = fixCount (σ ^ 1) := fixCount_pow_eq hσ 3 3 (by norm_num) (by norm_num)
    rw [show Finset.Ico 1 4 = {1, 2, 3} from rfl, Finset.sum_insert (by simp),
      Finset.sum_insert (by simp), Finset.sum_singleton, e3, pow_one, hg] at hRH
    -- no point is fixed by `q` and by `σ²`
    have hq' : (q : E ≃ₐ[k] E) ^ 3 = 1 := by
      have := pow_orderOf_eq_one q
      rw [hq] at this
      exact congrArg Subtype.val this
    have ho2 : orderOf ((τ.1 ^ 2) ^ 2) = 2 := by
      rw [orderOf_pow' _ (by norm_num), ho4]; norm_num
    have hno : ∀ μ : curvePoints k E, σ ^ 2 • μ = μ → (q : E ≃ₐ[k] E) • μ ≠ μ := fun μ h1 h2 => by
      have h1' : (τ.1 ^ 2) ^ 2 • μ = μ := by
        rw [Subgroup.smul_def, Subgroup.coe_pow, ← hσd]; exact h1
      have d2 : 2 ∣ Nat.card (stabilizer G μ) := by
        have := orderOf_dvd_natCard (⟨(τ.1 ^ 2) ^ 2, h1'⟩ : stabilizer G μ)
        rwa [← Subgroup.orderOf_coe, ho2] at this
      have d3 : 3 ∣ Nat.card (stabilizer G μ) := by
        have := orderOf_dvd_natCard (⟨q, h2⟩ : stabilizer G μ)
        rwa [← Subgroup.orderOf_coe, hq] at this
      have := hmem μ
      simp only [List.mem_cons, List.not_mem_nil, or_false] at this
      omega
    have hsub := fixedBy_subset_pow (k := k) σ 2
    have d1 : 3 ∣ fixCount σ := dvd_fixCount hq' (by
      rw [hσd, ← Subgroup.coe_mul, hcomm, Subgroup.coe_mul]) f1
      fun μ h1 => hno μ (hsub h1)
    have d2 : 3 ∣ fixCount (σ ^ 2) := dvd_fixCount hq' (by
      rw [hσd, ← Subgroup.coe_pow, ← Subgroup.coe_mul, hcomm, Subgroup.coe_mul]) f2 hno
    have hle : fixCount σ ≤ fixCount (σ ^ 2) := Set.ncard_le_ncard hsub f2
    have hpos : 0 < fixCount σ := (Set.ncard_pos f1).2
      ⟨ν, by rw [hσd]; exact (stabilizer G ν).pow_mem τ.2 2⟩
    push_cast at hRH
    omega

/-- **At most 120 automorphisms in genus 4.** Let `E` be the function field of a curve of genus 4
over an algebraically closed field of characteristic 0. A finite group of automorphisms has at most
120 elements, and if it has 120 elements, the curve is Bring's curve.

Cited result: s40879-023-00706-0#proposition:2.11 (part; missing: that the automorphism group of
each curve of genus 4 is finite, and the link from Riemann surfaces to function fields; that the
automorphism group of Bring's curve is `S₅` is `autEquivPerm'`) -/
theorem card_le_of_genus_four (hg : genus k E = 4) (G : Subgroup (E ≃ₐ[k] E)) [Finite G] :
    Nat.card G ≤ 120 ∧ (Nat.card G = 120 → ∃ x t : E, IsBringModel k x t) := by
  rcases Nat.lt_or_ge (Nat.card G) 120 with hn | hn
  · exact ⟨hn.le, fun h => by omega⟩
  obtain ⟨g', hq⟩ := exists_quotient (k := k) (E := E) G
  obtain ⟨T, hT, -⟩ := hq.hurwitz
  obtain ⟨l, hl1, hl2, hl3⟩ := hq.signature
  rw [hg] at hl3
  obtain ⟨m, hperm, hcases⟩ := WeierstrassSignature.large_signature_of_list (h := g') hn hl1
    (by rw [← hl3]; norm_num)
  have hcount : ∀ n, 2 ≤ n → {ν : curvePoints k E | Nat.card (stabilizer G ν) = n}.ncard * n =
      m.count n * Nat.card G := fun n hn => by
    rw [hl2 n hn, hperm.count_eq, List.count_filter (by simpa using hn)]
  have hmem : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
      Nat.card (stabilizer G ν) ∈ m := fun ν => by
    have h1 : 0 < Nat.card (stabilizer G ν) := Nat.card_pos
    by_cases h2 : Nat.card (stabilizer G ν) = 1
    · exact .inl h2
    refine .inr (hperm.mem_iff.2 (List.mem_filter.2 ⟨?_, decide_eq_true ?_⟩))
    swap
    · omega
    have h3 := hl2 _ (show 2 ≤ Nat.card (stabilizer G ν) by omega)
    have hfin : {μ : curvePoints k E | Nat.card (stabilizer G μ) =
        Nat.card (stabilizer G ν)}.Finite := T.finite_toSet.subset fun μ hμ => by
      by_contra hμT
      rw [Set.mem_setOf_eq, hT μ hμT, Subgroup.card_bot] at hμ
      exact h2 hμ.symm
    have h4 := (Set.ncard_pos hfin).2 ⟨ν, rfl⟩
    by_contra h5
    rw [List.count_eq_zero_of_not_mem h5, zero_mul] at h3
    have := Nat.mul_pos h4 h1
    omega
  rcases hcases with ⟨hG, rfl⟩ | ⟨hG, rfl⟩ | ⟨hG, rfl⟩
  · refine ⟨hG.le, fun _ => ?_⟩
    haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
    have c5 := hcount 5 (by norm_num)
    rw [show List.count 5 [2, 4, 5] = 1 by decide, one_mul] at c5
    have hst : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
        Nat.card (stabilizer G ν) = 2 ∨ Nat.card (stabilizer G ν) = 4 ∨
          Nat.card (stabilizer G ν) = 5 := fun ν => by
      have := hmem ν
      simpa only [List.mem_cons, List.not_mem_nil, or_false] using this
    obtain ⟨ν, hν⟩ := Set.nonempty_of_ncard_ne_zero (s :=
      {ν : curvePoints k E | Nat.card (stabilizer G ν) = 5}) (by omega)
    rw [Set.mem_setOf_eq] at hν
    obtain ⟨c, hc⟩ := exists_prime_orderOf_dvd_card' (G := stabilizer G ν) 5 (by rw [hν])
    have hσ : orderOf (c.1.1 : E ≃ₐ[k] E) = 5 := by
      rw [Subgroup.orderOf_coe, Subgroup.orderOf_coe, hc]
    obtain ⟨ν₀, x, y, μ, a, n, hF⟩ := exists_fourPoint hg hσ
    refine hF.exists_isBringModel (isSymmetric_of_count c.1.2 hσ (fun μ hμ => ?_) c5) (by omega)
      fun t ht hqt hfin h10 => ?_
    · have h1 := orderOf_dvd_natCard (⟨c.1, hμ⟩ : stabilizer G μ)
      rw [← Subgroup.orderOf_coe, ← Subgroup.orderOf_coe, hσ] at h1
      have := hst μ
      omega
    · rw [hg] at h10
      obtain ⟨μ, hμ⟩ := Set.nonempty_of_ncard_ne_zero (s := fixedBy (curvePoints k E) t)
        (by change fixCount t ≠ 0; omega)
      have hsub : orbit G μ ⊆ fixedBy (curvePoints k E) t := by
        rintro _ ⟨τ, rfl⟩
        exact smul_fixed_of_hyperelliptic (by omega) ht hqt hμ τ.1
      have h1 : (orbit G μ).ncard ≤ 10 := by
        have := Set.ncard_le_ncard hsub hfin
        change _ ≤ fixCount t at this
        omega
      have h2 := (stabilizer G μ).card_mul_index
      rw [index_stabilizer, hG] at h2
      have h3 : Nat.card (stabilizer G μ) ≤ 5 := by have := hst μ; omega
      have := Nat.mul_le_mul h3 h1
      omega
  · refine (no_order_144 hg hG hmem ?_ ?_).elim
    · rw [hcount 3 (by norm_num), hG]; decide
    · rw [hcount 8 (by norm_num), hG]; decide
  · refine (no_order_252 hg hG ?_ ?_).elim
    · rw [hcount 2 (by norm_num), hG]; decide
    · rw [hcount 7 (by norm_num), hG]; decide

end RiemannRoch
