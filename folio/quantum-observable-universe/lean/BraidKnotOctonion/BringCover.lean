import BraidKnotOctonion.ColourCurveGenus
import QOU.MathlibExt.RiemannHurwitz.BringTwoTorsion

/-!
# The cohomology of Bring's curve and a cover of the line of degree four

* `bring_cohomology`: over every field in which `10` is a unit, and for every coordinate of the function field, Bring's curve has
  genus four, `h⁰(O) = 1`, `h¹(O) = 4`, `h⁰(K) = 4`, `h¹(K) = 1` and `deg K = 6`.
* `bring_cover`: over an algebraically closed field of characteristic zero, the quotient of Bring's curve by the group of the four
  permutations `1, (0 1), (2 3), (0 1)(2 3)` of the coordinates is the line. This cover of degree four has fourteen
  ramification points, all of index two: six are fixed by `(0 1)`, six by `(2 3)` and two by the product.
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

open Polynomial Equiv RiemannRoch MulAction IntermediateField

namespace QOU.BraidKnotOctonion.BringCover

universe u v

set_option maxHeartbeats 1000000 in
/-- **The cohomology of Bring's curve.** `W` is a canonical divisor. -/
theorem bring_cohomology {k : Type u} [CommRing k] (hk : IsField k) (h10 : IsUnit (10 : k)) {F : Type v} [CommRing F] (hF : IsField F)
    [Algebra k F] :
    letI := hk.toField
    letI := hF.toField
    ∀ [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
      [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]
      {z : Fin 5 → F}, IsBring k z →
      genus k F = 4 ∧ Module.finrank k (L k F (0 : Divisor (chart₁ k F) (chart₂ k F))) = 1 ∧
        Module.finrank k (H1 k F (0 : Divisor (chart₁ k F) (chart₂ k F))) = 4 ∧
        ∃ W : Divisor (chart₁ k F) (chart₂ k F),
          (∀ D : Divisor (chart₁ k F) (chart₂ k F), Module.finrank k (H1 k F D) = Module.finrank k (L k F (W - D))) ∧
          (∀ D : Divisor (chart₁ k F) (chart₂ k F), (Module.finrank k (L k F D) : ℤ) - Module.finrank k (H1 k F D) = deg k D - 3) ∧
          Module.finrank k (L k F W) = 4 ∧ Module.finrank k (H1 k F W) = 1 ∧ deg k W = 6 := by
  letI := hk.toField
  letI := hF.toField
  intro _ _ _ _ _ _ _ z hz
  have h2 : (2 : k) ≠ 0 := fun h => h10.ne_zero (by linear_combination 5 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h10.ne_zero (by linear_combination 2 * h)
  have hc := hz.closed' h2 h5
  have hg := (hz.genus_eq h2 h5).1
  have h0 := finrank_L_zero k F hc
  have h1 : Module.finrank k (H1 k F (0 : Divisor (chart₁ k F) (chart₂ k F))) = 4 := hg
  have key : ∀ D : Divisor (chart₁ k F) (chart₂ k F),
      (Module.finrank k (L k F D) : ℤ) - Module.finrank k (H1 k F D) = deg k D - 3 := fun D => by
    obtain ⟨-, -, h⟩ := riemann k F D
    rw [h0, h1] at h
    push_cast at h
    linarith
  obtain ⟨W, hW, hd, hl⟩ := riemannRoch k F hc
  rw [hg] at hd hl
  have dual : ∀ D : Divisor (chart₁ k F) (chart₂ k F), Module.finrank k (H1 k F D) = Module.finrank k (L k F (W - D)) := fun D => by
    have a := hW D
    have b := key D
    rw [hg] at a
    push_cast at a
    omega
  refine ⟨hg, h0, h1, W, dual, key, hl, ?_, by rw [hd]; norm_num⟩
  rw [dual, sub_self, h0]

/-- The four permutations `1, (0 1), (2 3), (0 1)(2 3)`. -/
def four : Subgroup (Perm (Fin 5)) where
  carrier := {π | π ∈ ({1, swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5)))}
  one_mem' := by decide
  mul_mem' := by
    have : ∀ a ∈ ({1, swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))),
        ∀ b ∈ ({1, swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))),
          a * b ∈ ({1, swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))) := by decide +kernel
    exact fun {a b} ha hb => this a ha b hb
  inv_mem' := by
    have : ∀ a ∈ ({1, swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))),
        a⁻¹ ∈ ({1, swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))) := by decide +kernel
    exact fun {a} ha => this a ha

theorem mem_four {π : Perm (Fin 5)} : π ∈ four ↔ π ∈ ({1, swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))) := Iff.rfl

theorem card_four : Nat.card four = 4 := by
  show Nat.card ((({1, swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))) : Set (Perm (Fin 5)))) = 4
  rw [Nat.card_coe_set_eq, Set.ncard_coe_finset]
  decide +kernel

/-- **A cover of the line by Bring's curve of degree four, with total ramification fourteen.** -/
theorem bring_cover {k : Type u} [CommRing k] [hc : CharZero k] (hk : IsField k) (hroot : ∀ p : k[X], p.degree ≠ 0 → ∃ x, p.IsRoot x)
    {E : Type v} [CommRing E] (hE : IsField E) [Algebra k E] :
    letI := hk.toField
    letI := hE.toField
    ∀ {z : Fin 5 → E}, IsBring k z →
      ∃ φ : Perm (Fin 5) ≃* (E ≃ₐ[k] E), (∀ π i j, φ π (z i / z j) = z (π i) / z (π j)) ∧
        Nat.card (four.map φ.toMonoidHom) = 4 ∧ IsQuotientGenus k (four.map φ.toMonoidHom) 4 0 ∧
        (∃ x : E, Transcendental k x ∧ ∀ f, f ∈ adjoin k {x} ↔ ∀ σ ∈ four.map φ.toMonoidHom, σ f = f) ∧
        (∃ T : Finset (curvePoints k E), T.card = 14 ∧ (∀ ν, ν ∈ T ↔ stabilizer (four.map φ.toMonoidHom) ν ≠ ⊥) ∧
          (∀ ν ∈ T, Nat.card (stabilizer (four.map φ.toMonoidHom) ν) = 2) ∧
          ∑ ν ∈ T, (Nat.card (stabilizer (four.map φ.toMonoidHom) ν) - 1) = 14) ∧
        fixCount (φ (swap 0 1)) = 6 ∧ fixCount (φ (swap 2 3)) = 6 ∧ fixCount (φ (swap 0 1 * swap 2 3)) = 2 := by
  letI := hk.toField
  letI := hE.toField
  haveI : CharZero k := hc
  haveI : IsAlgClosed k := IsAlgClosed.of_exists_root k fun p _ hp => hroot p (degree_pos_of_irreducible hp).ne'
  intro z hz
  have h2 : (2 : k) ≠ 0 := two_ne_zero
  have h5 : (5 : k) ≠ 0 := by norm_num
  haveI : NeZero ((5 : ℕ) : k) := ⟨by exact_mod_cast h5⟩
  obtain ⟨ζ, hζ⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot k 5
  obtain ⟨⟨h120, -, -⟩, -⟩ := hz.orbits_and_quotients
  haveI : Finite (E ≃ₐ[k] E) := Nat.finite_of_card_ne_zero (by omega)
  obtain ⟨φ, hφ, hr⟩ := hz.fixed_points_and_quotients
  obtain ⟨x, t, hm, -⟩ := hz.exists_model hζ h2 h5
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, -, hg, -⟩ := hm.exists_functionField hζ h2 h5
  have c1 : (swap (0 : Fin 5) 1).cycleType = {2} := by decide +kernel
  have c2 : (swap (2 : Fin 5) 3).cycleType = {2} := by decide +kernel
  have c3 : (swap (0 : Fin 5) 1 * swap 2 3).cycleType = {2, 2} := by decide +kernel
  have f1 : (fixedBy (curvePoints k E) (φ (swap 0 1))).Finite ∧ fixCount (φ (swap 0 1)) = 6 ∧
      (∀ ν : curvePoints k E, φ (swap 0 1) • ν = ν → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = 2) ∧
      IsQuotientGenus k (Subgroup.zpowers (φ (swap 0 1))) 4 1 := hr _ ({2}, 6, 2, 1) (by simp) c1
  have f2 : (fixedBy (curvePoints k E) (φ (swap 2 3))).Finite ∧ fixCount (φ (swap 2 3)) = 6 ∧
      (∀ ν : curvePoints k E, φ (swap 2 3) • ν = ν → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = 2) ∧
      IsQuotientGenus k (Subgroup.zpowers (φ (swap 2 3))) 4 1 := hr _ ({2}, 6, 2, 1) (by simp) c2
  have f3 : (fixedBy (curvePoints k E) (φ (swap 0 1 * swap 2 3))).Finite ∧ fixCount (φ (swap 0 1 * swap 2 3)) = 2 ∧
      (∀ ν : curvePoints k E, φ (swap 0 1 * swap 2 3) • ν = ν → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = 4) ∧
      IsQuotientGenus k (Subgroup.zpowers (φ (swap 0 1 * swap 2 3))) 4 2 := hr _ ({2, 2}, 2, 4, 2) (by simp) c3
  set H := four.map φ.toMonoidHom with hH
  have hcard : Nat.card H = 4 := by
    rw [hH, Subgroup.card_map_of_injective φ.injective, card_four]
  have hmem : ∀ π ∈ four, φ π ∈ H := fun π h => Subgroup.mem_map_of_mem _ h
  letI : Fintype {τ : H // τ ≠ 1} := Fintype.ofFinite _
  obtain ⟨g', hq, hs⟩ := hurwitz_fixCount (k := k) (E := E) H
  have hsum : ∑ τ : {τ : H // τ ≠ 1}, (fixCount τ.1.1 : ℤ) =
      ∑ π ∈ ({swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))), (fixCount (φ π) : ℤ) := by
    have sub : ∀ π ∈ ({swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))),
        π ∈ four ∧ π ≠ 1 := by
      have : ∀ π ∈ ({swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))),
          π ∈ ({1, swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))) ∧ π ≠ 1 := by decide +kernel
      exact this
    refine (Finset.sum_bij (fun π h => (⟨⟨φ π, hmem π (sub π h).1⟩, fun e => (sub π h).2 (φ.injective
      ((congrArg Subtype.val e).trans φ.map_one.symm))⟩ : {τ : H // τ ≠ 1})) (fun _ _ => Finset.mem_univ _) ?_ ?_ ?_).symm
    · intro a _ b _ e
      exact φ.injective (congrArg (fun w : {τ : H // τ ≠ 1} => w.1.1) e)
    · rintro ⟨⟨τ, hτ⟩, hne⟩ -
      obtain ⟨π, hπ, rfl⟩ := Subgroup.mem_map.1 hτ
      refine ⟨π, ?_, rfl⟩
      have h1 : π ≠ 1 := fun e => hne (Subtype.ext (by subst e; exact φ.map_one))
      have h2 : π ∈ insert 1 ({swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))) := hπ
      exact (Finset.mem_insert.1 h2).resolve_left h1
    · intro _ _; rfl
  have hsum2 : ∑ π ∈ ({swap 0 1, swap 2 3, swap 0 1 * swap 2 3} : Finset (Perm (Fin 5))), (fixCount (φ π) : ℤ) = 14 := by
    rw [Finset.sum_insert (by decide +kernel), Finset.sum_insert (by decide +kernel), Finset.sum_singleton, f1.2.1, f2.2.1, f3.2.1]
    norm_num
  rw [hsum, hsum2, hg, hcard] at hs
  have hg0 : g' = 0 := by push_cast at hs; omega
  subst hg0
  rw [hg] at hq
  have hstab : ∀ ν : curvePoints k E, stabilizer H ν ≠ ⊥ → Nat.card (stabilizer H ν) = 2 := fun ν hν => by
    have hd : Nat.card (stabilizer H ν) ∣ 4 := hcard ▸ Subgroup.card_subgroup_dvd_card _
    have h1 : Nat.card (stabilizer H ν) ≠ 1 := fun h => hν (Subgroup.card_eq_one.1 h)
    have h4 : Nat.card (stabilizer H ν) ≠ 4 := fun h => by
      have ht : stabilizer H ν = ⊤ := Subgroup.eq_top_of_card_eq _ (h.trans hcard.symm)
      have hs1 : swap (0 : Fin 5) 1 ∈ four := by rw [mem_four]; decide +kernel
      have hfix : φ (swap 0 1) • ν = ν := by
        have : (⟨φ (swap 0 1), hmem _ hs1⟩ : H) ∈ stabilizer H ν := ht ▸ Subgroup.mem_top _
        exact this
      have h3 := f1.2.2.1 ν hfix
      let j : stabilizer H ν → stabilizer (E ≃ₐ[k] E) ν := fun s => ⟨s.1.1, s.2⟩
      have := Nat.card_le_card_of_injective j fun a b e =>
        Subtype.ext (Subtype.ext (congrArg (fun w : stabilizer (E ≃ₐ[k] E) ν => w.1) e))
      rw [h, h3] at this
      omega
    have : Nat.card (stabilizer H ν) ≤ 4 := Nat.le_of_dvd (by norm_num) hd
    interval_cases Nat.card (stabilizer H ν) <;> omega
  refine ⟨φ, hφ, hcard, hq, ?_, ?_, f1.2.1, f2.2.1, f3.2.1⟩
  · obtain ⟨ν⟩ : Nonempty (curvePoints k E) := by
      by_contra h
      rw [not_nonempty_iff] at h
      have : fixCount (φ (swap 0 1)) = 0 := by
        unfold fixCount
        rw [Set.eq_empty_of_isEmpty (fixedBy (curvePoints k E) (φ (swap 0 1))), Set.ncard_empty]
      rw [f1.2.1] at this
      omega
    obtain ⟨x, hx, hfix, -, -, hgen⟩ := hq.line rfl ν
    refine ⟨x, hx, fun f => ⟨fun h σ hσ => ?_, hgen f⟩⟩
    have : adjoin k {x} ≤ fixedField H := by
      rw [adjoin_le_iff, Set.singleton_subset_iff]
      exact fun σ => hfix σ.1 σ.2
    exact this h ⟨σ, hσ⟩
  · obtain ⟨T, hT, hh⟩ := hq.hurwitz
    let T' := T.filter fun ν => Nat.card (stabilizer H ν) ≠ 1
    have hT' : ∀ ν, ν ∈ T' ↔ stabilizer H ν ≠ ⊥ := fun ν => by
      rw [Finset.mem_filter, ne_eq, ne_eq, Subgroup.card_eq_one]
      exact ⟨fun h => h.2, fun h => ⟨by_contra fun h' => h (hT ν h'), h⟩⟩
    have e : ∑ ν ∈ T', (Nat.card (stabilizer H ν) - 1) = ∑ ν ∈ T, (Nat.card (stabilizer H ν) - 1) := by
      refine Finset.sum_subset (Finset.filter_subset _ _) fun ν h h' => ?_
      have : stabilizer H ν = ⊥ := by_contra fun h2 => h' ((hT' ν).2 h2)
      rw [this, Subgroup.card_bot]
      rfl
    rw [hcard] at hh
    have h14 : ∑ ν ∈ T', (Nat.card (stabilizer H ν) - 1) = 14 := by
      rw [e]; push_cast at hh ⊢; zify; push_cast; linarith
    refine ⟨T', ?_, hT', fun ν h => hstab ν ((hT' ν).1 h), h14⟩
    have h1 : ∑ ν ∈ T', (Nat.card (stabilizer H ν) - 1) = ∑ ν ∈ T', 1 :=
      Finset.sum_congr rfl fun ν h => congrArg (fun n : ℕ => n - 1) (hstab ν ((hT' ν).1 h))
    rw [h1, Finset.sum_const, smul_eq_mul] at h14
    omega

end QOU.BraidKnotOctonion.BringCover
