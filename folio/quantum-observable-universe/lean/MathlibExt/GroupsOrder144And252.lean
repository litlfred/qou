import MathlibExt.TriangleGroupOrder420

/-!
# Normal subgroups of groups of order 144 and 252

Two facts for the bound on the automorphisms of a curve of genus 4.

* `exists_normal_complement`: a Sylow subgroup that is centralised by its normaliser has a normal
  complement (Burnside).
* `order144`: a group of order 144 has a normal subgroup of order 9, or a normal subgroup of order
  16, or an element of order 3 that commutes with all squares.

For the second fact let `P` be a Sylow 3-subgroup. The number of Sylow 3-subgroups is 1, 4 or 16.
If it is 1, then `P` is normal. If it is 16, then `P` is its own normaliser and is commutative, and
it has a normal complement. If it is 4, let `K` be the kernel of the action on the four subgroups.
Its Sylow 3-subgroup `R` is normal in the group and has order 3 or 9. If the order is 3, then
conjugation by a square acts on `R` as the identity.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Prop. 2.11.
-/

set_option autoImplicit false

namespace GenusFourGroups

open Subgroup MulAction

variable {G : Type*} [Group G]

/-- **Burnside.** A Sylow subgroup centralised by its normaliser has a normal complement. -/
theorem exists_normal_complement [Finite G] {p : ℕ} [Fact p.Prime] (P : Sylow p G)
    (hP : (Subgroup.normalizer (P : Set G)) ≤ centralizer (P : Set G)) :
    ∃ N : Subgroup G, N.Normal ∧ Nat.card N * Nat.card P = Nat.card G := by
  haveI : IsMulCommutative (P : Subgroup G) :=
    ⟨⟨fun y z => Subtype.ext ((hP (le_normalizer z.2)) y y.2)⟩⟩
  exact ⟨_, MonoidHom.normal_ker _, (MonoidHom.ker_transferSylow_isComplement' P hP).card_mul⟩

/-- A normal subgroup of order 3 is centralised by all squares. -/
theorem commute_sq {R : Subgroup G} [hR : R.Normal] (h3 : Nat.card R = 3) {q : G} (hq : q ∈ R)
    (t : G) : t ^ 2 * q = q * t ^ 2 := by
  by_cases hq1 : q = 1
  · rw [hq1, mul_one, one_mul]
  haveI : Finite R := Nat.finite_of_card_ne_zero (by omega)
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have ho : orderOf (⟨q, hq⟩ : R) = 3 := by
    have h1 := orderOf_dvd_natCard (⟨q, hq⟩ : R)
    rw [h3] at h1
    rcases (Nat.dvd_prime Nat.prime_three).1 h1 with h | h
    · exact (hq1 (congrArg Subtype.val (orderOf_eq_one_iff.1 h))).elim
    · exact h
  have hpow : ∀ y ∈ R, ∃ i, i < 3 ∧ q ^ i = y := fun y hy => by
    have h1 : zpowers (⟨q, hq⟩ : R) = ⊤ :=
      eq_top_of_card_eq _ (by rw [Nat.card_zpowers, ho, h3])
    have h2 : (⟨y, hy⟩ : R) ∈ Submonoid.powers (⟨q, hq⟩ : R) :=
      mem_powers_iff_mem_zpowers.2 (h1 ▸ mem_top _)
    obtain ⟨i, hi⟩ := h2
    refine ⟨i % 3, Nat.mod_lt _ (by norm_num), ?_⟩
    have h4 := congrArg Subtype.val hi
    rw [← ho]
    have h5 : (⟨q, hq⟩ : R) ^ (i % orderOf (⟨q, hq⟩ : R)) = ⟨y, hy⟩ := by
      rw [pow_mod_orderOf]; exact hi
    exact congrArg Subtype.val h5
  have hq3 : q ^ 3 = 1 := by
    have := pow_orderOf_eq_one (⟨q, hq⟩ : R)
    rw [ho] at this
    exact congrArg Subtype.val this
  obtain ⟨i, hi, h⟩ := hpow _ (hR.conj_mem q hq t)
  have key : t ^ 2 * q * (t ^ 2)⁻¹ = q ^ (i * i) := by
    calc t ^ 2 * q * (t ^ 2)⁻¹ = t * (t * q * t⁻¹) * t⁻¹ := by
          rw [pow_two, mul_inv_rev]; simp only [mul_assoc]
      _ = t * q ^ i * t⁻¹ := by rw [h]
      _ = (t * q * t⁻¹) ^ i := (conj_pow).symm
      _ = _ := by rw [← h, pow_mul]
  have h2 : q ^ (i * i) = q := by
    interval_cases i
    · exfalso
      rw [pow_zero] at h
      exact hq1 (by simpa using h.symm)
    · simp
    · calc q ^ (2 * 2) = q ^ 3 * q := by group
        _ = q := by rw [hq3, one_mul]
  rw [h2] at key
  exact mul_inv_eq_iff_eq_mul.1 key

/-- **Groups of order 144.** -/
theorem order144 (hG : Nat.card G = 144) :
    (∃ N : Subgroup G, N.Normal ∧ Nat.card N = 9) ∨
      (∃ N : Subgroup G, N.Normal ∧ Nat.card N = 16) ∨
      ∃ q : G, orderOf q = 3 ∧ ∀ t : G, t ^ 2 * q = q * t ^ 2 := by
  haveI : Finite G := Nat.finite_of_card_ne_zero (by omega)
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hP : ∀ P : Sylow 3 G, Nat.card P = 9 := fun P => by
    rw [P.card_eq_multiplicity, hG, show 144 = 3 ^ 2 * 16 by norm_num,
      WeierstrassSignature.factorization_pow_mul (by norm_num)]
    norm_num
  obtain ⟨P⟩ : Nonempty (Sylow 3 G) := inferInstance
  have h1 : Nat.card (Sylow 3 G) ∣ 16 := by
    have h := P.card_dvd_index
    have h2 := (P : Subgroup G).card_mul_index
    have h3 : Nat.card (P : Subgroup G) = 9 := hP P
    rw [h3, hG] at h2
    rwa [show (P : Subgroup G).index = 16 by omega] at h
  have h2 := card_sylow_modEq_one 3 G
  have h3 : Nat.card (Sylow 3 G) = (Subgroup.normalizer (P : Set G)).index := P.card_eq_index_normalizer
  have h4 : Nat.card (Sylow 3 G) = 1 ∨ Nat.card (Sylow 3 G) = 4 ∨ Nat.card (Sylow 3 G) = 16 := by
    have h5 := Nat.le_of_dvd (by norm_num) h1
    generalize Nat.card (Sylow 3 G) = n at *
    interval_cases n <;> first | omega | (exfalso; revert h2; decide)
  rcases h4 with h4 | h4 | h4
  · refine .inl ⟨P, ?_, hP P⟩
    rw [h4] at h3
    exact normalizer_eq_top_iff.1 (index_eq_one.1 h3.symm)
  · -- four Sylow 3-subgroups
    let f := MulAction.toPermHom G (Sylow 3 G)
    let K := f.ker
    have hKN : ∀ Q : Sylow 3 G, K ≤ (Subgroup.normalizer (Q : Set G)) := fun Q g hg => by
      have h5 : g • Q = Q := by
        have := DFunLike.congr_fun ((MonoidHom.mem_ker (f := f)).1 hg) Q
        exact this
      exact Sylow.smul_eq_iff_mem_normalizer.1 h5
    have hnorm : ∀ S : Sylow 3 K, (S : Subgroup K).Normal := fun S => by
      obtain ⟨Q, hQ⟩ := (S.2.map K.subtype).exists_le_sylow
      have h5 : (S : Subgroup K) = (Q : Subgroup G).subgroupOf K :=
        (S.3 (Q.2.comap_of_injective K.subtype K.subtype_injective)
          (map_le_iff_le_comap.1 hQ)).symm
      rw [h5]
      exact normal_subgroupOf_of_le_normalizer (hKN Q)
    obtain ⟨S⟩ : Nonempty (Sylow 3 K) := inferInstance
    haveI := hnorm S
    haveI : (S : Subgroup K).Characteristic := S.characteristic_of_normal (hnorm S)
    let R : Subgroup G := (S : Subgroup K).map K.subtype
    have hRn : R.Normal := inferInstanceAs ((S : Subgroup K).map K.subtype).Normal
    have hRc : Nat.card R = Nat.card S :=
      Nat.card_congr ((S : Subgroup K).equivMapOfInjective _ K.subtype_injective).symm.toEquiv
    have h6 : Nat.card K * Nat.card f.range = 144 := by
      rw [← hG, ← K.card_mul_index, index_ker]
    have h7 : Nat.card f.range ∣ 24 := by
      have h8 := card_subgroup_dvd_card f.range
      rwa [Nat.card_congr (Finite.equivFinOfCardEq h4).permCongr,
        Nat.card_eq_fintype_card (α := Equiv.Perm (Fin 4)), Fintype.card_perm,
        Fintype.card_fin] at h8
    have h9 : 6 ∣ Nat.card K := by
      obtain ⟨d, hd⟩ := h7
      refine ⟨d, Nat.eq_of_mul_eq_mul_right (m := Nat.card f.range) Nat.card_pos ?_⟩
      rw [h6, mul_assoc, mul_comm d, ← hd]; rfl
    have h10 : 3 ∣ Nat.card S := S.dvd_card_of_dvd_card ((by norm_num : 3 ∣ 6).trans h9)
    have h11 : Nat.card R ∣ 9 := by
      obtain ⟨Q, hQ⟩ := (S.2.map K.subtype).exists_le_sylow
      rw [← hP Q]
      exact card_dvd_of_le hQ
    have h12 : Nat.card R = 3 ∨ Nat.card R = 9 := by
      rw [hRc] at h11 ⊢
      have := Nat.le_of_dvd (by norm_num) h11
      generalize Nat.card S = n at *
      interval_cases n <;> omega
    rcases h12 with h12 | h12
    · obtain ⟨q, hq⟩ := exists_prime_orderOf_dvd_card' (G := R) 3 (by rw [h12])
      exact .inr (.inr ⟨q, by rw [orderOf_coe, hq], commute_sq h12 q.2⟩)
    · exact .inl ⟨R, hRn, h12⟩
  · -- sixteen Sylow 3-subgroups
    rw [h4] at h3
    have h5 := (Subgroup.normalizer (P : Set G)).card_mul_index
    rw [← h3, hG] at h5
    have h6 : (P : Subgroup G) = (Subgroup.normalizer (P : Set G)) :=
      eq_of_le_of_card_ge le_normalizer (by
        have : Nat.card (P : Subgroup G) = 9 := hP P
        omega)
    have h7 : IsMulCommutative (P : Subgroup G) := by
      have := IsPGroup.commutative_of_card_eq_prime_sq (p := 3) (G := P) (hP P)
      exact ⟨⟨this⟩⟩
    obtain ⟨N, hN, hc⟩ := exists_normal_complement P (by
      rw [← h6]
      exact le_centralizer _)
    rw [hP P, hG] at hc
    exact .inr (.inl ⟨N, hN, by omega⟩)

end GenusFourGroups
