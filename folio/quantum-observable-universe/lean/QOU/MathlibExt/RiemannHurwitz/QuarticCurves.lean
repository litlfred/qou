import QOU.MathlibExt.RiemannHurwitz.QuarticDifferentials
import QOU.MathlibExt.RiemannHurwitz.QuarticFamily
import QOU.MathlibExt.RiemannHurwitz.SymmetricFourAction
import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder60Bring

/-!
# Curves of genus 3 with a group `S₄` are quartics `𝒞_t`

Let `k` be algebraically closed of characteristic zero.

* `exists_quartic`: a curve of genus 3 with more than 8 Weierstrass points and a group `G ≅ S₄` of
  automorphisms, with 8 points of stabiliser order 3, is a quartic
  `x⁴ + y⁴ + z⁴ + t (x² y² + y² z² + z² x²) = 0` with `t ∉ {-1, 2, -2}`.
* `IsTransitiveType.exists_quartic`: so is a curve whose `g³ - g` Weierstrass points are permuted
  transitively by a group of order 24.

## Why

An involution of the normal four-group `V` of `S₄` has 4 fixed points. So more than `2 g - 2 = 4`
points have a nontrivial stabiliser in `V`, and no differential is `V`-invariant. Hence `V` acts on
the 3 regular differentials through its three nontrivial characters: there is a basis `f₀, f₁, f₂`
with signs, and `S₄` permutes the squares `fᵢ²`. Then `(Σ fᵢ²)²` and `Σ fᵢ⁴` are invariant quartic
differentials. These form a line, so the two are proportional. This is the equation of the quartic
for `x = f₀ / f₂` and `y = f₁ / f₂`.

-- Ref: [reyes-carocca-2022] Reyes-Carocca, §4, Theorem 2 (the source cites Laing–Singerman for
   this step).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch.KleinFourQuartic

section line

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- `[E : k(x)]`, with `k(x)` a subfield or the field of rational functions. -/
theorem finrank_adjoin_simple (x : E) [Fact (Transcendental k x)] :
    Module.finrank (IntermediateField.adjoin k {x}) E =
      Module.finrank (RatFunc k) (Rebase k E x) := by
  have hmem : ∀ u : RatFunc k,
      (Rebase.lift (k := k) x u : E) ∈ IntermediateField.adjoin k {x} := fun u => by
    suffices h : ∀ y : E, y = Rebase.lift (k := k) x u → y ∈ IntermediateField.adjoin k {x} from
      h _ rfl
    intro y hy
    refine (IntermediateField.mem_adjoin_simple_iff k y).2 ⟨u.num, u.denom, ?_⟩
    rw [hy]
    conv_lhs => rw [← RatFunc.num_div_denom u]
    rw [map_div₀, Rebase.lift_algebraMap, Rebase.lift_algebraMap]
    rfl
  let i : RatFunc k →+* (IntermediateField.adjoin k {x}) :=
    { toFun := fun u => ⟨Rebase.lift (k := k) x u, hmem u⟩
      map_one' := Subtype.ext (map_one _)
      map_mul' := fun u v => Subtype.ext (map_mul _ u v)
      map_zero' := Subtype.ext (map_zero _)
      map_add' := fun u v => Subtype.ext (map_add _ u v) }
  have hi : Function.Bijective i := ⟨i.injective, fun f => by
    obtain ⟨u, hu⟩ := Order60.mem_range_lift x f.2
    exact ⟨u, Subtype.ext hu⟩⟩
  exact (Algebra.finrank_eq_of_equiv_equiv (RingEquiv.ofBijective i hi)
    (show Rebase k E x ≃+* E from RingEquiv.refl E) (by ext u; rfl)).symm

end line

section main

open SymmetricFour

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- The normal four-group. -/
def four : Subgroup (Equiv.Perm (Fin 4)) where
  carrier := {s | s = 1 ∨ s = a ∨ s = b ∨ s = a * b}
  one_mem' := .inl rfl
  mul_mem' := by
    rintro s t (rfl | rfl | rfl | rfl) (rfl | rfl | rfl | rfl) <;> decide
  inv_mem' := by rintro s (rfl | rfl | rfl | rfl) <;> decide

instance : DecidablePred (· ∈ four) := fun s =>
  inferInstanceAs (Decidable (s = 1 ∨ s = a ∨ s = b ∨ s = a * b))

theorem card_four : Nat.card four = 4 := by
  rw [Nat.card_eq_fintype_card]; decide

/-- Conjugate automorphisms have the same number of fixed points. -/
theorem fixCount_conj (σ τ : E ≃ₐ[k] E) : fixCount (τ * σ * τ⁻¹) = fixCount σ := by
  have h : fixedBy (curvePoints k E) (τ * σ * τ⁻¹) = (τ • ·) '' fixedBy (curvePoints k E) σ := by
    ext ν
    simp only [Set.mem_image, mem_fixedBy]
    constructor
    · intro h
      refine ⟨τ⁻¹ • ν, ?_, smul_inv_smul _ _⟩
      rw [mul_smul, mul_smul] at h
      exact eq_inv_smul_iff.2 h
    · rintro ⟨μ, h, rfl⟩
      rw [mul_smul, mul_smul, inv_smul_smul, h]
  rw [fixCount, h, Set.ncard_image_of_injective _ (MulAction.injective τ)]
  rfl

/-- In genus 3, with more than 8 Weierstrass points, the involutions of the normal four-group have
8 fixed points or more, and no two of them fix the same point. -/
theorem fixed_points (hg : genus k E = 3)
    (hW : 2 * genus k E + 2 < (weierstrassSet k E (genus k E)).ncard)
    (Φ : Equiv.Perm (Fin 4) →* (E ≃ₐ[k] E)) (hΦ : Function.Injective Φ) :
    (fixedBy (curvePoints k E) (Φ a) ∪ fixedBy (curvePoints k E) (Φ b)).ncard = 8 := by
  have hord : ∀ s : Equiv.Perm (Fin 4), s * s = 1 → s ≠ 1 → orderOf (Φ s) = 2 := fun s h1 h2 => by
    refine orderOf_eq_prime (by rw [← map_pow, pow_two, h1, map_one]) fun h => h2 (hΦ ?_)
    rw [h, map_one]
  obtain ⟨hfa, ga, hga, h1⟩ := hurwitz_involution (hord a a_sq (by decide)) hW
  obtain ⟨hfb, -, -, -⟩ := hurwitz_involution (hord b b_sq (by decide)) hW
  obtain ⟨hfc, -, -, -⟩ := hurwitz_involution (hord (a * b) (by decide) (by decide)) hW
  have eb : fixCount (Φ b) = fixCount (Φ a) := by
    rw [← fixCount_conj (Φ a) (Φ r), ← map_inv, ← map_mul, ← map_mul]; congr 2; decide
  have ec : fixCount (Φ (a * b)) = fixCount (Φ b) := by
    rw [← fixCount_conj (Φ b) (Φ r), ← map_inv, ← map_mul, ← map_mul]; congr 2; decide
  have h4 : fixCount (Φ a) = 4 := by
    by_contra hne
    have h0 : fixCount (Φ a) = 0 := by rw [hg] at h1; omega
    have hempty : ∀ s : Equiv.Perm (Fin 4), (fixedBy (curvePoints k E) (Φ s)).Finite →
        fixCount (Φ s) = 0 → ∀ ν : curvePoints k E, Φ s • ν ≠ ν := fun s hf hs ν hν => by
      have : fixedBy (curvePoints k E) (Φ s) = ∅ := (Set.ncard_eq_zero hf).1 hs
      exact (Set.eq_empty_iff_forall_notMem.1 this) ν hν
    let H : Subgroup (E ≃ₐ[k] E) := four.map Φ
    haveI : Finite H := Finite.of_equiv four (four.equivMapOfInjective Φ hΦ).toEquiv
    obtain ⟨g', hq⟩ := exists_quotient (k := k) (E := E) H
    obtain ⟨T, -, hRH⟩ := hq.hurwitz
    have hst : ∀ ν : curvePoints k E, stabilizer H ν = ⊥ := fun ν => by
      rw [Subgroup.eq_bot_iff_forall]
      rintro ⟨σ, hσ⟩ hν
      obtain ⟨s, hs, rfl⟩ := Subgroup.mem_map.1 hσ
      have hν' : Φ s • ν = ν := hν
      rcases hs with rfl | rfl | rfl | rfl
      · exact Subtype.ext (map_one Φ)
      · exact absurd hν' (hempty _ hfa h0 ν)
      · exact absurd hν' (hempty _ hfb (by rw [eb, h0]) ν)
      · exact absurd hν' (hempty _ hfc (by rw [ec, eb, h0]) ν)
    rw [Subgroup.card_map_of_injective hΦ, card_four, hg] at hRH
    simp only [hst, Subgroup.card_bot, Nat.sub_self, Nat.cast_zero, Finset.sum_const_zero] at hRH
    push_cast at hRH
    omega
  have hdisj : Disjoint (fixedBy (curvePoints k E) (Φ a)) (fixedBy (curvePoints k E) (Φ b)) := by
    rw [Set.disjoint_left]
    intro ν ha hb
    let H : Subgroup (E ≃ₐ[k] E) := four.map Φ
    haveI : Finite H := Finite.of_equiv four (four.equivMapOfInjective Φ hΦ).toEquiv
    haveI := isCyclic_stabilizer H ν
    -- the elements of the four-group that fix `ν`
    let S : Subgroup (Equiv.Perm (Fin 4)) := four ⊓ (stabilizer (E ≃ₐ[k] E) ν).comap Φ
    let f : S →* stabilizer H ν :=
      { toFun := fun s => ⟨⟨Φ s.1, Subgroup.mem_map_of_mem Φ s.2.1⟩, s.2.2⟩
        map_one' := Subtype.ext (Subtype.ext (map_one Φ))
        map_mul' := fun s t => Subtype.ext (Subtype.ext (map_mul Φ s.1 t.1)) }
    have hf : Function.Injective f := fun s t h =>
      Subtype.ext (hΦ (congrArg (fun y : stabilizer H ν => y.1.1) h))
    haveI : IsCyclic S := isCyclic_of_injective f hf
    haveI : Fintype S := Fintype.ofFinite _
    have hle := IsCyclic.card_pow_eq_one_le (α := S) (n := 2) (by norm_num)
    let xa : S := ⟨a, .inr (.inl rfl), ha⟩
    let xb : S := ⟨b, .inr (.inr (.inl rfl)), hb⟩
    have hs : ({1, xa, xb} : Finset S) ⊆ Finset.univ.filter (fun y => y ^ 2 = 1) := by
      intro y hy
      simp only [Finset.mem_insert, Finset.mem_singleton] at hy
      rw [Finset.mem_filter]
      refine ⟨Finset.mem_univ _, ?_⟩
      rcases hy with rfl | rfl | rfl
      · exact one_pow _
      · exact Subtype.ext ((pow_two a).trans a_sq)
      · exact Subtype.ext ((pow_two b).trans b_sq)
    have h3 : ({1, xa, xb} : Finset S).card = 3 := by
      refine Finset.card_eq_three.2 ⟨_, _, _, ?_, ?_, ?_, rfl⟩
      · exact fun h => (by decide : (1 : Equiv.Perm (Fin 4)) ≠ a) (congrArg Subtype.val h)
      · exact fun h => (by decide : (1 : Equiv.Perm (Fin 4)) ≠ b) (congrArg Subtype.val h)
      · exact fun h => (by decide : a ≠ b) (congrArg Subtype.val h)
    have := Finset.card_le_card hs
    omega
  rw [Set.ncard_union_eq hdisj hfa hfb]
  change fixCount (Φ a) + fixCount (Φ b) = 8
  rw [eb, h4]

/-- The quotient by `G` is a line. -/
theorem quotient_line (hg : genus k E = 3) {G : Subgroup (E ≃ₐ[k] E)} [Finite G]
    (hG : Nat.card G = 24)
    (h3 : {ν : curvePoints k E | Nat.card (stabilizer G ν) = 3}.ncard = 8) {g' : ℕ}
    (hq : IsQuotientGenus k G (genus k E) g') : g' = 0 := by
  obtain ⟨T, hT, hRH⟩ := hq.hurwitz
  have hfin : {ν : curvePoints k E | Nat.card (stabilizer G ν) = 3}.Finite :=
    Set.finite_of_ncard_ne_zero (by omega)
  have hsub : hfin.toFinset ⊆ T := fun ν hν => by
    by_contra h
    have h1 : Nat.card (stabilizer G ν) = 3 := (Set.Finite.mem_toFinset hfin).1 hν
    rw [hT ν h, Subgroup.card_bot] at h1
    omega
  have h1 : 16 ≤ ∑ ν ∈ T, (Nat.card (stabilizer G ν) - 1 : ℕ) := by
    refine le_trans ?_ (Finset.sum_le_sum_of_subset hsub)
    rw [Finset.sum_const_nat (m := 2) fun ν hν => by
      rw [show Nat.card (stabilizer G ν) = 3 from (Set.Finite.mem_toFinset hfin).1 hν],
      ← Set.ncard_eq_toFinset_card _ hfin, h3]
  rw [hg, hG] at hRH
  have h2 : (16 : ℤ) ≤ ∑ ν ∈ T, ((Nat.card (stabilizer G ν) - 1 : ℕ) : ℤ) := by exact_mod_cast h1
  push_cast at hRH h2
  omega

set_option maxHeartbeats 4000000 in
/-- **A curve of genus 3 with a group `S₄` is a quartic `𝒞_t`.** Let `E` be the function field of a
curve of genus 3 with more than 8 Weierstrass points, and `G ≅ S₄` a group of automorphisms with 8
points of stabiliser order 3. Then `E = k(x, y)` with
`x⁴ + y⁴ + 1 + t (x² y² + y² + x²) = 0` and `t ∉ {-1, 2, -2}`. -/
theorem exists_quartic (hg : genus k E = 3)
    (hW : 2 * genus k E + 2 < (weierstrassSet k E (genus k E)).ncard)
    (G : Subgroup (E ≃ₐ[k] E)) [Finite G] (e : G ≃* Equiv.Perm (Fin 4))
    (h3 : {ν : curvePoints k E | Nat.card (stabilizer G ν) = 3}.ncard = 8) :
    ∃ (t : k) (x y : E), Transcendental k x ∧ IntermediateField.adjoin k {x, y} = ⊤ ∧
      x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0 ∧
      t ≠ -1 ∧ t ≠ 2 ∧ t ≠ -2 := by
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap k E).injective
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  have hG : Nat.card G = 24 := by
    rw [Nat.card_congr e.toEquiv, Nat.card_eq_fintype_card, Fintype.card_perm, Fintype.card_fin]
    rfl
  set Φ : Equiv.Perm (Fin 4) →* (E ≃ₐ[k] E) := G.subtype.comp e.symm.toMonoidHom with hΦdef
  have hΦ : Function.Injective Φ := G.subtype_injective.comp e.symm.injective
  have hΦG : ∀ s, Φ s ∈ G := fun s => (e.symm s).2
  have hΦs : ∀ σ ∈ G, ∃ s, Φ s = σ := fun σ hσ => ⟨e ⟨σ, hσ⟩, by
    change ((e.symm (e ⟨σ, hσ⟩) : G) : E ≃ₐ[k] E) = σ
    rw [e.symm_apply_apply]⟩
  have hS := fixed_points hg hW Φ hΦ
  -- the coordinate of the quotient
  obtain ⟨g', hq⟩ := exists_quotient (k := k) (E := E) G
  obtain ⟨P₀⟩ := nonempty_place₁ k E
  obtain ⟨w, hwt, hw, -, -, hgen⟩ := hq.line (quotient_line hg hG h3 hq) (toPoint (Sum.inl P₀))
  haveI : Fact (Transcendental k w) := ⟨hwt⟩
  haveI : FiniteDimensional (RatFunc k) (Rebase k E w) := finiteDimensional_rebase (k := k) w
  haveI : IsGalois (RatFunc k) (Rebase k E w) := Order60.isGalois_rebase G w hw hgen
  have hH := Order60.mem_iff_fixes G w hw hgen
  have hgw : genus k (Rebase k E w) = 3 := (genus_congr (Rebase.equiv (k := k) w)).symm.trans hg
  obtain ⟨ω₀, W₀, hω₀, hW₀, -⟩ := exists_canonical_ratFunc k
  haveI hfin : Finite (show Subgroup (Rebase k E w ≃ₐ[k] Rebase k E w) from G) := ‹Finite G›
  -- the three differentials
  have hEig := fun (Ψ : Equiv.Perm (Fin 4) →* (Rebase k E w ≃ₐ[k] Rebase k E w)) =>
    SymmetricFour.exists_eigen (k := k) (E := Rebase k E w) (Φ := Ψ)
      (A := L k (Rebase k E w) (cotraceDiv k (Rebase k E w) W₀))
  obtain ⟨f, hf, ⟨ha0, -, ha2⟩, ⟨hb0, hb1, hb2⟩, hperm⟩ :=
    hEig Φ
      (fun s g hg' => smul_mem_L_cotraceDiv hH W₀ hg' (hΦG s))
      (by rw [finrank_L_cotraceDiv hω₀ hW₀, hgw]) (fun g hgL hga hgb => by
        refine eq_zero_of_fixed (E := Rebase k E w) hH hω₀ hW₀ (four.map Φ) ?_ hgL ?_
          (S := fixedBy (curvePoints k E) (Φ a) ∪ fixedBy (curvePoints k E) (Φ b)) ?_ ?_
        · rintro _ ⟨s, -, rfl⟩; exact hΦG s
        · rintro _ ⟨s, hs, rfl⟩
          rcases hs with rfl | rfl | rfl | rfl
          · exact DFunLike.congr_fun (map_one Φ) g
          · exact hga
          · exact hgb
          · exact (DFunLike.congr_fun (map_mul Φ a b) g).trans ((congrArg (Φ a) hgb).trans hga)
        · have hne : ∀ s ∈ four, s ≠ 1 → ∀ ν : curvePoints k E, Φ s • ν = ν →
              stabilizer (four.map Φ) ν ≠ ⊥ := fun s hs h1 ν hν h => by
            have h5 := (Subgroup.eq_bot_iff_forall _).1 h
              ⟨Φ s, Subgroup.mem_map_of_mem Φ hs⟩ hν
            refine h1 (hΦ ?_)
            rw [map_one]
            exact congrArg Subtype.val h5
          rintro ν (hν | hν)
          · exact hne a (.inr (.inl rfl)) (by decide) ν hν
          · exact hne b (.inr (.inr (.inl rfl))) (by decide) ν hν
        · rw [hgw]
          have : ((fixedBy (curvePoints k E) (Φ a) ∪ fixedBy (curvePoints k E) (Φ b)).ncard : ℤ) =
            8 := by exact_mod_cast hS
          refine lt_of_lt_of_eq ?_ this.symm
          norm_num)
  -- the group acts on `Rebase k E w`, whose field structure is that of `E`
  obtain ⟨Ψ, hΨ⟩ : ∃ Ψ : Equiv.Perm (Fin 4) → (Rebase k E w ≃ₐ[k] Rebase k E w),
      ∀ s y, Ψ s y = Φ s y := ⟨fun s => Φ s, fun _ _ => rfl⟩
  -- the invariants of degree 4
  have hinv : ∀ (F : (Fin 3 → Rebase k E w) → Rebase k E w),
      (∀ s, ∀ p : Equiv.Perm (Fin 3), (∀ i, Ψ s (f i ^ 2) = f (p i) ^ 2) →
        Ψ s (F fun i => f i ^ 2) = F fun i => f i ^ 2) →
      ∃ u : RatFunc k, algebraMap (RatFunc k) (Rebase k E w) u = F fun i => f i ^ 2 := by
    intro F hF
    refine (IsGalois.mem_range_algebraMap_iff_fixed (F := RatFunc k) _).2 fun φ => ?_
    obtain ⟨s, hs⟩ := hΦs (φ.restrictScalars k) ((hH _).2 fun u => φ.commutes u)
    obtain ⟨p, hp⟩ := hperm s
    have h5 := (hΨ s _).symm.trans (hF s p fun i => (hΨ s _).trans (hp i))
    rw [hs] at h5
    exact h5
  obtain ⟨s₁, hs₁⟩ := hinv (fun g => (∑ i, g i) ^ 2) fun s p hp => by
    simp only [map_pow, map_sum] at hp ⊢
    simp only [hp]
    rw [Equiv.sum_comp p fun i => f i ^ 2]
  obtain ⟨s₂, hs₂⟩ := hinv (fun g => ∑ i, g i ^ 2) fun s p hp => by
    rw [map_sum]
    simp only [map_pow] at hp ⊢
    simp only [hp]
    rw [Equiv.sum_comp p fun i => (f i ^ 2) ^ 2]
  set δ := cotraceDiv k (Rebase k E w) W₀ with hδ
  have hL2 : ∀ i, f i ^ 2 ∈ L k (Rebase k E w) (2 • δ) := fun i => pow_mem_L (hf i).1 2
  have e4 : (2 : ℕ) • (2 • δ) = 4 • δ := by rw [smul_smul]; norm_num
  have hj₁ : algebraMap (RatFunc k) (Rebase k E w) s₁ ∈ L k (Rebase k E w) (4 • δ) := by
    rw [hs₁, ← e4]
    exact pow_mem_L (Submodule.sum_mem _ fun i _ => hL2 i) 2
  have hj₂ : algebraMap (RatFunc k) (Rebase k E w) s₂ ∈ L k (Rebase k E w) (4 • δ) := by
    rw [hs₂, ← e4]
    exact Submodule.sum_mem _ fun i _ => pow_mem_L (hL2 i) 2
  obtain ⟨α, β, hαβ, hrel⟩ := quartic_line hH hω₀ hW₀ hgw h3 hj₁ hj₂
  rw [hs₁, hs₂, Fin.sum_univ_three, Fin.sum_univ_three] at hrel
  -- the coordinates
  let f₀ : E := f 0
  let f₁ : E := f 1
  let f₂ : E := f 2
  have hf0 : f₀ ≠ 0 := (hf 0).2
  have hf1 : f₁ ≠ 0 := (hf 1).2
  have hf2 : f₂ ≠ 0 := (hf 2).2
  have hrel' : algebraMap k E α * (f₀ ^ 2 + f₁ ^ 2 + f₂ ^ 2) ^ 2 +
      algebraMap k E β * ((f₀ ^ 2) ^ 2 + (f₁ ^ 2) ^ 2 + (f₂ ^ 2) ^ 2) = 0 := hrel
  have hxa : Φ a (f₀ / f₂) = -(f₀ / f₂) := by
    rw [map_div₀, show Φ a f₀ = f₀ from ha0, show Φ a f₂ = -f₂ from ha2, div_neg]
  have hxb : Φ b (f₀ / f₂) = f₀ / f₂ := by
    rw [map_div₀, show Φ b f₀ = -f₀ from hb0, show Φ b f₂ = -f₂ from hb2, neg_div_neg_eq]
  have hyb : Φ b (f₁ / f₂) = -(f₁ / f₂) := by
    rw [map_div₀, show Φ b f₁ = f₁ from hb1, show Φ b f₂ = -f₂ from hb2, div_neg]
  have hx0 : f₀ / f₂ ≠ 0 := div_ne_zero hf0 hf2
  have hxt : Transcendental k (f₀ / f₂) := fun hal => by
    obtain ⟨c, hc⟩ := closed_of_isAlgClosed' (k := k) (F := E) _ hal
    rw [← hc, AlgEquiv.commutes, hc] at hxa
    have : (2 : E) * (f₀ / f₂) = 0 := by linear_combination hxa
    exact hx0 ((mul_eq_zero.1 this).resolve_left two_ne_zero)
  haveI : Fact (Transcendental k (f₀ / f₂)) := ⟨hxt⟩
  -- the degree of `f₀ / f₂`
  have hdeg : 0 < Module.finrank (IntermediateField.adjoin k {f₀ / f₂}) E ∧
      Module.finrank (IntermediateField.adjoin k {f₀ / f₂}) E ≤ 4 := by
    haveI : FiniteDimensional (RatFunc k) (Rebase k E (f₀ / f₂)) :=
      finiteDimensional_rebase (k := k) (f₀ / f₂)
    rw [finrank_adjoin_simple]
    refine ⟨Module.finrank_pos, ?_⟩
    obtain ⟨Q, hQ, hQd, hQP⟩ := effective (E := Rebase k E w) hω₀ hW₀ (hf 2).2 (j := 1)
      (by rw [one_smul]; exact (hf 2).1)
    have hxL : (f 0 / f 2 : Rebase k E w) ∈ L k (Rebase k E w) Q := by
      rw [mem_L_iff_pord (div_ne_zero (hf 0).2 (hf 2).2)]
      intro P
      have h5 := (mem_L_iff_pord (hf 0).2).1 (hf 0).1 P
      have hν := isNormVal_pord P
      rw [hQP, div_eq_mul_inv, hν.mul _ _ (hf 0).2 (inv_ne_zero (hf 2).2), hν.inv (hf 2).2]
      push_cast
      linarith
    haveI : Fact (Transcendental k (f 0 / f 2 : Rebase k E w)) := ⟨hxt⟩
    have h6 := Hyperelliptic.rank_coord_le (k := k) (F := Rebase k E w) hQ (d := 4)
      (by rw [hQd, hgw]; norm_num) hxL
    have h7 : Module.rank (RatFunc k) (Rebase k E (f₀ / f₂)) ≤ (4 : ℕ) := h6
    exact Module.finrank_le_of_rank_le h7
  have hg0 : genus k E ≠ 0 := by omega
  by_cases h0 : α + β = 0
  · exfalso
    refine not_infinity hg0 hW hxt (Φ b) hxb hyb (div_ne_zero hf1 hf2) hdeg.1 hdeg.2 ?_
    have hα : α ≠ 0 := by
      rintro rfl
      rcases hαβ with h | h
      · exact h rfl
      · exact h (by rw [zero_add] at h0; exact h0)
    have hα' : algebraMap k E α ≠ 0 := (_root_.map_ne_zero _).2 hα
    have hβ : algebraMap k E β = -algebraMap k E α := by
      rw [← map_neg]; congr 1; linear_combination h0
    rw [hβ] at hrel'
    have h5 : f₀ ^ 2 * f₁ ^ 2 + f₁ ^ 2 * f₂ ^ 2 + f₀ ^ 2 * f₂ ^ 2 = 0 := by
      have : (2 * algebraMap k E α) *
          (f₀ ^ 2 * f₁ ^ 2 + f₁ ^ 2 * f₂ ^ 2 + f₀ ^ 2 * f₂ ^ 2) = 0 := by linear_combination hrel'
      exact (mul_eq_zero.1 this).resolve_left (mul_ne_zero two_ne_zero hα')
    simp only [div_eq_mul_inv]
    linear_combination f₂⁻¹ ^ 4 * h5 - (f₂ * f₂⁻¹ + 1) * (f₀ ^ 2 + f₁ ^ 2) * f₂⁻¹ ^ 2 *
      mul_inv_cancel₀ hf2
  · have h0' : algebraMap k E α + algebraMap k E β ≠ 0 := by
      rw [← map_add]; exact (_root_.map_ne_zero _).2 h0
    have hq : (f₀ / f₂) ^ 4 + (f₁ / f₂) ^ 4 + 1 + algebraMap k E (2 * α / (α + β)) *
        ((f₀ / f₂) ^ 2 * (f₁ / f₂) ^ 2 + (f₁ / f₂) ^ 2 + (f₀ / f₂) ^ 2) = 0 := by
      rw [map_div₀, map_mul, map_add, map_ofNat]
      field_simp
      linear_combination hrel'
    obtain ⟨h5, h6⟩ := generates hg0 hW hxt (Φ b) hxb hyb (div_ne_zero hf1 hf2) hdeg.1 hdeg.2 hq
    exact ⟨_, _, _, hxt, h5, hq, h6⟩

/-- **The case `S₄` of the theorem of Reyes-Carocca.** If a finite group of order 24 permutes the
`g³ - g` Weierstrass points of a curve of genus `g ≥ 3` transitively, the curve is a quartic
`𝒞_t`, `t ∉ {-1, 2, -2}`. -/
theorem _root_.RiemannRoch.IsTransitiveType.exists_quartic {G : Subgroup (E ≃ₐ[k] E)} [Finite G]
    {e : ℕ} {m : List ℕ} (h : IsTransitiveType G (genus k E) e m)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (hg : genus k E = 3) (he : e = 1) (hm : m = [2, 2, 2, 3] ∨ m = [3, 4, 4]) :
    ∃ (t : k) (x y : E), Transcendental k x ∧ IntermediateField.adjoin k {x, y} = ⊤ ∧
      x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0 ∧
      t ≠ -1 ∧ t ≠ 2 ∧ t ≠ -2 := by
  obtain ⟨φ⟩ := h.mulEquiv_perm_four hcard hg he hm
  have hG : Nat.card G = 24 := by rw [h.card, hg, he]; norm_num
  refine KleinFourQuartic.exists_quartic hg (h.ncard_weierstrass (by omega) hcard) G φ ?_
  have h1 := h.count 3 (by norm_num)
  have h2 : m.count 3 = 1 := by rcases hm with rfl | rfl <;> decide
  rw [h2, hG] at h1
  omega

end main

end RiemannRoch.KleinFourQuartic
