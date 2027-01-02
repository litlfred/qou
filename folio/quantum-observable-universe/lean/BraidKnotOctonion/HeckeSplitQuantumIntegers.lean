import BraidKnotOctonion.HeckeSeparable
import HeckeTemperleyLieb.OcneanuTraceAnyRing

/-!
# The Hecke algebra splits when the quantum integers are units

Let `R` be a commutative ring and `q` a unit such that `[1]_q, …, [n+1]_q` are units. Then
`H_{n+1}(R, q)` is the product, over the partitions `λ` of `n + 1`, of the endomorphism algebras of
the free modules on the standard tableaux of shape `λ` (`exists_split_quantum_integers`). `q` may be
a root of unity of large order, and `q = 1` is allowed, where this is Young's seminormal form.

**Proof.** Let `A` be `ℤ[t^{±1}]` with `[1], …, [n+1]` inverted (`Univ`) and `K` its fractions.

1. Over `K` the seminormal form gives matrix units (`HeckeSeparable.exists_split`). The entries of
   the generators are `a(d) = q^d/[d]` and `1` or `1 + a(d)a(-d) = [d-1][d+1]/[d]²`, at an axial
   distance `|d| ≤ n` (`content_sub_le`), so they lie in `A`, and the off-diagonal ones are units.
2. The diagonal units are products in the Jucys–Murphy elements with denominators that are units of
   `A` (`exists_diag`). A generator between two of them gives the unit of an admissible swap
   (`exists_step`), and swaps connect the tableaux of a shape (`exists_unit`).
3. The relations between the matrix units pass to `R` (`IsUnitFamily.map`). They define an algebra
   map from the product of endomorphism algebras. It is onto, since it reaches the generators, and the
   ranks are equal, so it is bijective (`IsUnitFamily.exists_equiv`).

## Base ring (§7c)

`[CommRing R]`, `q` a unit. A field occurs only as the fraction field of `A`.

LaTeX label: `prop:hecke-separable-quantum-integers`

-- Ref: [dipper-james1986] Thm. 4.3 (semisimplicity over a field).
-- Ref: [ram1997] (seminormal form).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeSplit

open Finset QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.HeckeSpecialization QOU.SchurWeyl.TableauCells QOU.SchurWeyl.HeckeDeltaQ
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.Seminormal
open QOU.Mathlib (StandardYoungTableau partitionShape)
open MathlibExt.SymmetricCasimir MathlibExt.HochschildSeparableVanishing Equiv

/-! ## The entries of the seminormal form -/

/-- Two cells of a diagram with `n + 1` cells have contents at most `n` apart: the row of one and
the column of the other share at most one cell. -/
theorem content_sub_le {μ : YoungDiagram} {n : ℕ} (hμ : μ.cells.card = n + 1) {c d : ℕ × ℕ}
    (hc : c ∈ μ.cells) (hd : d ∈ μ.cells) : cellContent d - cellContent c ≤ n := by
  have hc' : (c.1, c.2) ∈ μ := (YoungDiagram.mem_cells _).1 hc
  have hd' : (d.1, d.2) ∈ μ := (YoungDiagram.mem_cells _).1 hd
  set A := (range (d.2 + 1)).image fun j => (d.1, j)
  set B := (range (c.1 + 1)).image fun i => (i, c.2)
  have hA : A.card = d.2 + 1 := by
    rw [card_image_of_injective _ fun a b h => (Prod.ext_iff.1 h).2, card_range]
  have hB : B.card = c.1 + 1 := by
    rw [card_image_of_injective _ fun a b h => (Prod.ext_iff.1 h).1, card_range]
  have hAB : (A ∩ B).card ≤ 1 := by
    refine card_le_one.2 fun x hx y hy => ?_
    simp only [A, B, mem_inter, mem_image] at hx hy
    obtain ⟨⟨a, -, rfl⟩, b, -, h⟩ := hx
    obtain ⟨⟨a', -, rfl⟩, b', -, h'⟩ := hy
    simp only [Prod.mk.injEq] at h h' ⊢
    exact ⟨trivial, h.2.symm.trans h'.2⟩
  have hsub : A ∪ B ⊆ μ.cells := by
    refine union_subset (fun x hx => ?_) fun x hx => ?_
    · obtain ⟨j, hj, rfl⟩ := mem_image.1 hx
      exact (YoungDiagram.mem_cells _).2 (μ.up_left_mem le_rfl (by have := mem_range.1 hj; omega) hd')
    · obtain ⟨j, hj, rfl⟩ := mem_image.1 hx
      exact (YoungDiagram.mem_cells _).2 (μ.up_left_mem (by have := mem_range.1 hj; omega) le_rfl hc')
  have h1 := card_le_card hsub
  have h2 := card_union_add_card_inter A B
  simp only [cellContent]
  omega

section Entries

variable {K : Type*} [CommRing K] (u : Kˣ)

/-- `a(d) q^d [d] = q^{2d}` for the diagonal entry `a(d)` of the seminormal form. -/
theorem seminormalParam_mul_num (hu : GenericUnits (u : K)) {d : ℤ} (hd : d ≠ 0) :
    seminormalParam (u : K) d * num (u : K) (↑u⁻¹ : K) d = ↑(u ^ (2 * d)) := by
  have h1 := sub_mul_num u d
  have h2 := Ring.inverse_mul_cancel _ (hu.isUnit (m := -2 * d) (by omega))
  have h3 : rzpow (u : K) (-2 * d) = ↑(u ^ (2 * d))⁻¹ := by
    rw [rzpow_eq_units u.isUnit, IsUnit.unit_of_val_units, neg_mul, zpow_neg]
  have h4 : (↑(u ^ (2 * d))⁻¹ : K) * ↑(u ^ (2 * d)) = 1 := Units.inv_mul _
  rw [seminormalParam, Ring.inverse_unit]
  rw [h3] at h2 ⊢
  linear_combination Ring.inverse (1 - (↑(u ^ (2 * d))⁻¹ : K)) * h1 + (↑(u ^ (2 * d)) : K) * h2
    + Ring.inverse (1 - (↑(u ^ (2 * d))⁻¹ : K)) * h4

theorem num_neg_mul (d : ℤ) :
    (↑(u ^ (2 * d)) : K) * num (u : K) (↑u⁻¹ : K) (-d) = -num (u : K) (↑u⁻¹ : K) d := by
  have h := num_add u d (-d)
  rw [add_neg_cancel, num_zero] at h
  linear_combination -h

/-- `1 + a(d) a(-d) = [d - 1] [d + 1] / [d]²`, with the denominators cleared. -/
theorem offDiag_mul_num (hu : GenericUnits (u : K)) {d : ℤ} (hd : d ≠ 0) :
    (1 + seminormalParam (u : K) d * seminormalParam (u : K) (-d))
        * (num (u : K) (↑u⁻¹ : K) d * num (u : K) (↑u⁻¹ : K) (-d))
      = -(↑(u ^ (2 * (-d))) *
          (num (u : K) (↑u⁻¹ : K) (d + 1) * num (u : K) (↑u⁻¹ : K) (d - 1))) := by
  have h1 := seminormalParam_mul_num u hu hd
  have h2 := seminormalParam_mul_num u hu (neg_ne_zero.2 hd)
  have h3 := num_neg_mul u d
  have h4 : (↑(u ^ (2 * -d)) : K) * ↑(u ^ (2 * d)) = 1 := by
    rw [← Units.val_mul, ← zpow_add]; simp
  have h5 := sub_mul_num u d
  have h6 : num (u : K) (↑u⁻¹ : K) (d + 1) = num (u : K) (↑u⁻¹ : K) d + ↑(u ^ (2 * d)) * u := by
    rw [num_add_one, zpow_add_one, Units.val_mul]
  have h7 : num (u : K) (↑u⁻¹ : K) (d - 1) = num (u : K) (↑u⁻¹ : K) d - ↑(u ^ (2 * d)) * ↑u⁻¹ := by
    have h := num_add_one u (d - 1)
    rw [sub_add_cancel, show 2 * (d - 1) + 1 = 2 * d - 1 by ring, zpow_sub_one, Units.val_mul] at h
    linear_combination -h
  have h8 : (u : K) * ↑u⁻¹ = 1 := Units.mul_inv u
  rw [h6, h7]
  generalize seminormalParam (u : K) d = a at *
  generalize seminormalParam (u : K) (-d) = a' at *
  generalize num (u : K) (↑u⁻¹ : K) d = N at *
  generalize num (u : K) (↑u⁻¹ : K) (-d) = N' at *
  generalize (↑(u ^ (2 * d)) : K) = x at *
  generalize (↑(u ^ (2 * -d)) : K) = y at *
  generalize (u : K) = q at *
  generalize (↑u⁻¹ : K) = p at *
  linear_combination (a' * N') * h1 + x * h2 + y * x * h5 - y * x ^ 2 * h8 + y * N * h3 - N * N' * h4

variable {A : Type*} [CommRing A] (v : Aˣ) (ι : A →+* K)

/-- A diagonal entry at distance `1 ≤ |d| ≤ n + 1` comes from any subring in which
`[1], …, [n + 1]` are units. -/
theorem exists_seminormalParam (hv : ι v = u) (hu : GenericUnits (u : K)) {n : ℕ}
    (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, (v : A) ^ (2 * i))) {d : ℤ} (hd : d ≠ 0)
    (hd' : d.natAbs ≤ n + 1) : ∃ a, ι a = seminormalParam (u : K) d := by
  have hvu : Units.map (ι : A →* K) v = u := Units.ext hv
  have hv' : ι ↑v⁻¹ = ↑u⁻¹ := by rw [← hvu]; rfl
  have h := isUnit_num_sub v hN d 0 (by omega) (by omega)
  rw [num_zero, sub_zero] at h
  obtain ⟨c, hc⟩ := h
  refine ⟨↑(v ^ (2 * d)) * ↑c⁻¹, ?_⟩
  have h1 := seminormalParam_mul_num u hu hd
  have h2 : ι ↑c⁻¹ * num (u : K) (↑u⁻¹ : K) d = 1 := by
    rw [← hv, ← hv', ← map_num, ← hc, ← map_mul, Units.inv_mul, map_one]
  have h3 : ι ↑(v ^ (2 * d)) = ↑(u ^ (2 * d)) := by
    rw [← hvu, ← map_zpow]; rfl
  rw [map_mul, h3, ← h1]
  linear_combination seminormalParam (u : K) d * h2

/-- An off-diagonal entry at distance `2 ≤ |d| ≤ n` is the image of a unit of such a subring. -/
theorem exists_offDiag (hv : ι v = u) (hu : GenericUnits (u : K)) {n : ℕ}
    (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, (v : A) ^ (2 * i))) {d : ℤ}
    (hd : 2 ≤ d.natAbs) (hd' : d.natAbs ≤ n) : ∃ c : Aˣ, ι c = SeminormalRep.offDiag (u : K) d := by
  rw [SeminormalRep.offDiag]
  split_ifs
  swap
  · exact ⟨1, by simp⟩
  have hvu : Units.map (ι : A →* K) v = u := Units.ext hv
  have hv' : ι ↑v⁻¹ = ↑u⁻¹ := by rw [← hvu]; rfl
  have hun : ∀ e : ℤ, 1 ≤ e.natAbs → e.natAbs ≤ n + 1 → IsUnit (num (v : A) (↑v⁻¹ : A) e) := by
    intro e h1 h2
    have h := isUnit_num_sub v hN e 0 (by omega) (by omega)
    rwa [num_zero, sub_zero] at h
  obtain ⟨c, hc⟩ := (hun d (by omega) (by omega)).mul (hun (-d) (by omega) (by omega))
  obtain ⟨b, hb⟩ := (((v ^ (2 * -d)).isUnit).mul
    ((hun (d + 1) (by omega) (by omega)).mul (hun (d - 1) (by omega) (by omega)))).neg
  refine ⟨b * c⁻¹, ?_⟩
  have h1 := offDiag_mul_num u hu (d := d) (by omega)
  have h2 : ι ↑c⁻¹ * (num (u : K) (↑u⁻¹ : K) d * num (u : K) (↑u⁻¹ : K) (-d)) = 1 := by
    rw [← hv, ← hv', ← map_num, ← map_num, ← map_mul, ← hc, ← map_mul, Units.inv_mul, map_one]
  have h3 : ι ↑(v ^ (2 * -d)) = ↑(u ^ (2 * -d)) := by
    rw [← hvu, ← map_zpow]; rfl
  have h4 : ι b = (1 + seminormalParam (u : K) d * seminormalParam (u : K) (-d))
        * (num (u : K) (↑u⁻¹ : K) d * num (u : K) (↑u⁻¹ : K) (-d)) := by
    rw [h1, hb, map_neg, map_mul, map_mul, h3, map_num, map_num, hv, hv']
  rw [Units.val_mul, map_mul, h4]
  linear_combination (1 + seminormalParam (u : K) d * seminormalParam (u : K) (-d)) * h2

end Entries

/-! ## The matrix units, defined where the quantum integers are inverted -/

section Units

variable {K : Type*} [CommRing K] {q qi : K} {n : ℕ}
variable (e : Hecke K q qi n ≃ₐ[K]
  ∀ lam : Nat.Partition (n + 1), Module.End K (StandardYoungTableau (partitionShape lam) → K))

/-- Every element is the combination of the matrix units with its entries as coefficients. -/
theorem eq_sum_unit (x : Hecke K q qi n) :
    x = ∑ l, ∑ s, ∑ t, (e x l (Pi.single t 1) s) • unit e l s t := by
  have h1 : ∀ l s, unit e l s s * x = ∑ t, (e x l (Pi.single t 1) s) • unit e l s t := by
    intro l s
    conv_lhs => rw [← mul_one (unit e l s s * x), ← sum_unit e, mul_sum]
    rw [sum_eq_single l, mul_sum]
    · exact sum_congr rfl fun t _ => unit_mul_mul e l s s t t x
    · intro m _ hm
      rw [mul_sum]
      exact sum_eq_zero fun t _ => unit_mul_mul_ne e hm.symm s s t t x
    · exact fun h => absurd (mem_univ l) h
  simp only [← h1, ← sum_mul]
  rw [sum_unit, one_mul]

variable {A : Type*} [CommRing A] (v : Aˣ) (ι : A →+* K)
  (e : Hecke K (ι v) (ι ↑v⁻¹) n ≃ₐ[K]
    ∀ lam : Nat.Partition (n + 1), Module.End K (StandardYoungTableau (partitionShape lam) → K))
  (hu : GenericUnits (ι v))
  (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, (v : A) ^ (2 * i)))
  (he : ∀ (s : Tab n), ∀ k ≤ n, e (jm (ι v) (ι ↑v⁻¹) n k) s.1 (Pi.single s.2 1)
    = num (ι v) (ι ↑v⁻¹) (s.content k) • Pi.single s.2 1)
  (hσ : ∀ (lam : Nat.Partition (n + 1)) (i : Fin n)
    (s t : StandardYoungTableau (partitionShape lam)),
    e (Hecke.σ K (ι v) (ι ↑v⁻¹) n i) lam (Pi.single t 1) s
      = seminormalGen (ι v) n (partitionShape_card_succ lam) i s t)

include hN he in
/-- The diagonal unit of a tableau is defined over `A`. -/
theorem exists_diag (t : Tab n) :
    ∃ x : Hecke A (v : A) (↑v⁻¹ : A) n, heckeMap ι _ _ n x = unit e t.1 t.2 t.2 := by
  obtain ⟨l, hl, hsep⟩ := t.exists_sepList
  obtain ⟨c, hc⟩ := isUnit_numProd v hN (f := t.content) (l := l) fun x hx => (hl x hx).2
  refine ⟨(↑c⁻¹ : A) • jmProd _ _ n l, ?_⟩
  rw [heckeMap_smul, heckeMap_jmProd, jmProd_eq_unit he t (fun x hx => (hl x hx).1) hsep,
    ← map_numProd, ← hc, smul_smul, ← map_mul, Units.inv_mul, map_one, one_smul]

include hu hN in
/-- The entries of the generators are defined over `A`. -/
theorem exists_entry (lam : Nat.Partition (n + 1)) (i : Fin n)
    (s t : StandardYoungTableau (partitionShape lam)) :
    ∃ a, ι a = seminormalGen (ι v) n (partitionShape_card_succ lam) i s t := by
  have hcard := partitionShape_card_succ lam
  have hk1 : (i : ℕ) + 1 ∈ Set.Icc 1 (partitionShape lam).cells.card := ⟨by omega, by omega⟩
  have hk2 : (i : ℕ) + 1 + 1 ∈ Set.Icc 1 (partitionShape lam).cells.card := ⟨by omega, by omega⟩
  have hd : (axialDist t (i + 1)).natAbs ≤ n := by
    have h1 := content_sub_le hcard (cellOf_mem t hk1) (cellOf_mem t hk2)
    have h2 := content_sub_le hcard (cellOf_mem t hk2) (cellOf_mem t hk1)
    simp only [axialDist, axialDistance]
    omega
  have hd0 := axialDist_ne_zero t hk1 hk2
  rw [seminormalGen]
  rcases eq_or_ne s t with rfl | hst
  · rw [genMat_diag]
    exact exists_seminormalParam (Units.map (ι : A →* K) v) v ι rfl hu hN hd0 (by omega)
  · by_cases hadm : SwapAdmissible t (i + 1)
    · by_cases hs : s = swapTableau t (i + 1) (by omega) (by omega) hadm
      · subst hs
        rw [genMat_swap _ _ _ _ _ hst]
        obtain ⟨c, hc⟩ := exists_offDiag (Units.map (ι : A →* K) v) v ι rfl hu hN
          (two_le_natAbs_axialDist t hk1 hk2 hadm) hd
        exact ⟨c, hc⟩
      · exact ⟨0, by rw [genMat_apply_of_ne _ _ _ _ hst hadm hs, map_zero]⟩
    · exact ⟨0, by rw [genMat_of_not_admissible _ _ _ _ hst hadm, map_zero]⟩

include hu hN he hσ in
/-- The unit of an admissible swap is defined over `A`. -/
theorem exists_step (lam : Nat.Partition (n + 1)) {s t : StandardYoungTableau (partitionShape lam)}
    (h : SwapStep t s) :
    ∃ x : Hecke A (v : A) (↑v⁻¹ : A) n, heckeMap ι _ _ n x = unit e lam s t := by
  obtain ⟨k, hk, hkn, hadm, rfl⟩ := h
  have hcard := partitionShape_card_succ lam
  have hk1 : k ∈ Set.Icc 1 (partitionShape lam).cells.card := ⟨hk, by omega⟩
  have hk2 : k + 1 ∈ Set.Icc 1 (partitionShape lam).cells.card := ⟨by omega, hkn⟩
  have hd : (axialDist t k).natAbs ≤ n := by
    have h1 := content_sub_le hcard (cellOf_mem t hk1) (cellOf_mem t hk2)
    have h2 := content_sub_le hcard (cellOf_mem t hk2) (cellOf_mem t hk1)
    simp only [axialDist, axialDistance]
    omega
  obtain ⟨c, hc⟩ := exists_offDiag (Units.map (ι : A →* K) v) v ι rfl hu hN
    (two_le_natAbs_axialDist t hk1 hk2 hadm) hd
  obtain ⟨x, hx⟩ := exists_diag v ι e hN he ⟨lam, swapTableau t k hk hkn hadm⟩
  obtain ⟨y, hy⟩ := exists_diag v ι e hN he ⟨lam, t⟩
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  let i : Fin n := ⟨j, by omega⟩
  have hgen : seminormalGen (ι v) n hcard i (swapTableau t (j + 1) hk hkn hadm) t = ι c := by
    rw [hc]
    exact genMat_swap _ _ hk hkn hadm (swapTableau_ne t hk hkn hadm)
  refine ⟨(↑c⁻¹ : A) • (x * Hecke.σ A _ _ n i * y), ?_⟩
  rw [heckeMap_smul, map_mul, map_mul, heckeMap_σ, hx, hy, unit_mul_mul, hσ, hgen, smul_smul,
    ← map_mul, Units.inv_mul, map_one, one_smul]

include hu hN he hσ in
/-- **Every matrix unit is defined over `A`.** -/
theorem exists_unit (lam : Nat.Partition (n + 1)) (s t : StandardYoungTableau (partitionShape lam)) :
    ∃ x : Hecke A (v : A) (↑v⁻¹ : A) n, heckeMap ι _ _ n x = unit e lam s t := by
  have h : Relation.ReflTransGen (SwapStep (μ := partitionShape lam)) t s :=
    syt_swapStep_connected t s
  induction h with
  | refl => exact exists_diag v ι e hN he ⟨lam, t⟩
  | tail _ hbc ih =>
    obtain ⟨x, hx⟩ := ih
    obtain ⟨y, hy⟩ := exists_step v ι e hu hN he hσ lam hbc
    exact ⟨y * x, by rw [map_mul, hx, hy, unit_mul_unit]⟩

end Units

/-! ## A family of matrix units over any ring -/

section Family

variable {R : Type*} [CommRing R] (q qi : R) (n : ℕ)

/-- A full family of matrix units in the Hecke algebra, labelled by pairs of standard tableaux of
one shape, that spans the generators and on which the Jucys–Murphy elements act by the contents. -/
structure IsUnitFamily
    (E : ∀ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam) →
      StandardYoungTableau (partitionShape lam) → Hecke R q qi n) : Prop where
  mul_same : ∀ l a s b, E l a s * E l s b = E l a b
  mul_ne : ∀ l a s t b, s ≠ t → E l a s * E l t b = 0
  mul_block : ∀ l m, l ≠ m → ∀ a s t b, E l a s * E m t b = 0
  sum_one : ∑ l, ∑ s, E l s s = 1
  span : ∀ i, ∃ c : ∀ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam) →
      StandardYoungTableau (partitionShape lam) → R,
    Hecke.σ R q qi n i = ∑ l, ∑ s, ∑ t, c l s t • E l s t
  jm_mul : ∀ (s : Tab n) t, ∀ k ≤ n,
    jm q qi n k * E s.1 s.2 t = num q qi (s.content k) • E s.1 s.2 t

variable {q qi n}

/-- Matrix units go to matrix units along a ring map. -/
theorem IsUnitFamily.map {S : Type*} [CommRing S] (ψ : R →+* S)
    {E : ∀ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam) →
      StandardYoungTableau (partitionShape lam) → Hecke R q qi n} (h : IsUnitFamily q qi n E) :
    IsUnitFamily (ψ q) (ψ qi) n fun l s t => heckeMap ψ q qi n (E l s t) where
  mul_same l a s b := by rw [← map_mul, h.mul_same]
  mul_ne l a s t b hst := by rw [← map_mul, h.mul_ne l a s t b hst, map_zero]
  mul_block l m hlm a s t b := by rw [← map_mul, h.mul_block l m hlm, map_zero]
  sum_one := by simp only [← map_sum, h.sum_one, map_one]
  span i := by
    obtain ⟨c, hc⟩ := h.span i
    refine ⟨fun l s t => ψ (c l s t), ?_⟩
    simp only [← heckeMap_smul, ← map_sum, ← hc, heckeMap_σ]
  jm_mul s t k hk := by
    rw [← heckeMap_jm, ← map_mul, h.jm_mul s t k hk, heckeMap_smul, map_num]

/-- They descend along an injective map. -/
theorem IsUnitFamily.of_map {S : Type*} [CommRing S] (ι : R →+* S) (hι : Function.Injective ι)
    {E : ∀ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam) →
      StandardYoungTableau (partitionShape lam) → Hecke R q qi n}
    (h : IsUnitFamily (ι q) (ι qi) n fun l s t => heckeMap ι q qi n (E l s t))
    (hc : ∀ i, ∃ c : ∀ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam) →
      StandardYoungTableau (partitionShape lam) → R,
      Hecke.σ S (ι q) (ι qi) n i = ∑ l, ∑ s, ∑ t, ι (c l s t) • heckeMap ι q qi n (E l s t)) :
    IsUnitFamily q qi n E where
  mul_same l a s b := heckeMap_injective ι q qi n hι (by rw [map_mul]; exact h.mul_same l a s b)
  mul_ne l a s t b hst :=
    heckeMap_injective ι q qi n hι (by rw [map_mul, map_zero]; exact h.mul_ne l a s t b hst)
  mul_block l m hlm a s t b :=
    heckeMap_injective ι q qi n hι (by rw [map_mul, map_zero]; exact h.mul_block l m hlm a s t b)
  sum_one := heckeMap_injective ι q qi n hι (by simp only [map_sum, map_one]; exact h.sum_one)
  span i := by
    obtain ⟨c, hc⟩ := hc i
    refine ⟨c, heckeMap_injective ι q qi n hι ?_⟩
    simp only [map_sum, heckeMap_smul, heckeMap_σ, hc]
  jm_mul s t k hk := heckeMap_injective ι q qi n hι (by
    rw [map_mul, heckeMap_jm, heckeMap_smul, map_num]; exact h.jm_mul s t k hk)

variable {E : ∀ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam) →
      StandardYoungTableau (partitionShape lam) → Hecke R q qi n}

/-- The algebra map from the product of the endomorphism algebras that a family defines. -/
noncomputable def IsUnitFamily.lin (E : ∀ lam : Nat.Partition (n + 1),
      StandardYoungTableau (partitionShape lam) →
      StandardYoungTableau (partitionShape lam) → Hecke R q qi n) :
    (∀ lam : Nat.Partition (n + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R))
      →ₗ[R] Hecke R q qi n where
  toFun X := ∑ l, ∑ s, ∑ t, (X l (Pi.single t 1) s) • E l s t
  map_add' X Y := by
    simp only [Pi.add_apply, LinearMap.add_apply, add_smul, sum_add_distrib]
  map_smul' r X := by
    simp only [Pi.smul_apply, LinearMap.smul_apply, smul_assoc, smul_sum, RingHom.id_apply]

theorem entry_mul {j : Type*} [Fintype j] [DecidableEq j] (X Y : Module.End R (j → R)) (s t : j) :
    (X * Y) (Pi.single t 1) s = ∑ r, X (Pi.single r 1) s * Y (Pi.single t 1) r := by
  rw [Module.End.mul_apply]
  conv_lhs => rw [pi_eq_sum_univ' (Y (Pi.single t 1))]
  rw [map_sum, Finset.sum_apply]
  refine sum_congr rfl fun r _ => ?_
  rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]

theorem IsUnitFamily.lin_mul (h : IsUnitFamily q qi n E)
    (X Y : ∀ lam : Nat.Partition (n + 1),
      Module.End R (StandardYoungTableau (partitionShape lam) → R)) :
    lin E (X * Y) = lin E X * lin E Y := by
  change ∑ l, ∑ s, ∑ t, _ • E l s t = (∑ l, ∑ s, ∑ t, _ • E l s t) * ∑ l, ∑ s, ∑ t, _ • E l s t
  rw [sum_mul]
  refine sum_congr rfl fun l _ => ?_
  rw [mul_sum, sum_eq_single l]
  · rw [sum_mul]
    refine sum_congr rfl fun s _ => ?_
    rw [sum_mul]
    have h1 : ∀ r : StandardYoungTableau (partitionShape l),
        X l (Pi.single r 1) s • E l s r * ∑ a, ∑ t, Y l (Pi.single t 1) a • E l a t
          = ∑ t, (X l (Pi.single r 1) s * Y l (Pi.single t 1) r) • E l s t := by
      intro r
      rw [mul_sum, sum_eq_single r]
      · rw [mul_sum]
        exact sum_congr rfl fun t _ => by rw [smul_mul_smul_comm, h.mul_same]
      · intro a _ ha
        rw [mul_sum]
        exact sum_eq_zero fun t _ => by
          rw [smul_mul_smul_comm, h.mul_ne _ _ _ _ _ ha.symm, smul_zero]
      · exact fun h => absurd (mem_univ r) h
    simp only [h1, Pi.mul_apply, entry_mul, sum_smul]
    exact sum_comm
  · intro m _ hm
    simp only [sum_mul, mul_sum, smul_mul_smul_comm, h.mul_block l m hm.symm, smul_zero,
      sum_const_zero]
  · exact fun h => absurd (mem_univ l) h

theorem IsUnitFamily.lin_one (h : IsUnitFamily q qi n E) : lin E 1 = 1 := by
  rw [← h.sum_one]
  change ∑ l, ∑ s, ∑ t, _ • E l s t = _
  refine sum_congr rfl fun l _ => sum_congr rfl fun s _ => ?_
  rw [sum_eq_single s]
  · simp
  · intro t _ ht
    simp [Pi.single_eq_of_ne ht.symm]
  · exact fun h => absurd (mem_univ s) h

/-- The operator with the given entries. -/
theorem exists_entries {j : Type*} [Fintype j] [DecidableEq j] (c : j → j → R) :
    ∃ X : Module.End R (j → R), ∀ s t, X (Pi.single t 1) s = c s t := by
  refine ⟨∑ a, ∑ b, c a b • elem a b, fun s t => ?_⟩
  simp only [LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply, elem_apply,
    Pi.smul_apply, smul_eq_mul]
  rw [sum_eq_single s, sum_eq_single t]
  · simp
  · intro b _ hb; simp [Pi.single_eq_of_ne hb]
  · exact fun h => absurd (mem_univ t) h
  · intro a _ ha; simp [Pi.single_eq_of_ne ha.symm]
  · exact fun h => absurd (mem_univ s) h

theorem lin_single (l : Nat.Partition (n + 1)) (s t : StandardYoungTableau (partitionShape l)) :
    IsUnitFamily.lin E (Pi.single l (elem s t)) = E l s t := by
  change ∑ m, ∑ a, ∑ b, _ • E m a b = _
  rw [sum_eq_single l, sum_eq_single s, sum_eq_single t]
  · simp [elem_apply]
  · intro b _ hb; simp [elem_apply, Pi.single_eq_of_ne hb.symm]
  · exact fun h => absurd (mem_univ t) h
  · intro a _ ha; simp [elem_apply, Pi.single_eq_of_ne ha]
  · exact fun h => absurd (mem_univ s) h
  · intro m _ hm; simp [Pi.single_eq_of_ne hm]
  · exact fun h => absurd (mem_univ l) h

/-- **A family of matrix units gives the splitting.** The algebra map is onto because it reaches
the generators, and a surjection between free modules of the same finite rank is injective. -/
theorem IsUnitFamily.exists_equiv (h : IsUnitFamily q qi n E) :
    ∃ e : Hecke R q qi n ≃ₐ[R]
        ∀ lam : Nat.Partition (n + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R),
      ∀ (s : Tab n), ∀ k ≤ n,
        e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1 := by
  let Ψ := AlgHom.ofLinearMap (lin E) h.lin_one h.lin_mul
  have hsurj : Function.Surjective Ψ := by
    rw [← AlgHom.range_eq_top, eq_top_iff, ← HeckeInclusion.adjoin_range_σ_eq_top]
    refine Algebra.adjoin_le ?_
    rintro _ ⟨i, rfl⟩
    obtain ⟨c, hc⟩ := h.span i
    choose X hX using fun l => exists_entries (c l)
    refine ⟨X, ?_⟩
    change ∑ l, ∑ s, ∑ t, _ • E l s t = _
    simp only [hX, hc]
  have hinj : Function.Injective Ψ := by
    rcases subsingleton_or_nontrivial R with hR | hR
    · intro x y _
      exact Subsingleton.elim x y
    have hrank : Module.finrank R (Hecke R q qi n) = Module.finrank R
        (∀ lam : Nat.Partition (n + 1),
          Module.End R (StandardYoungTableau (partitionShape lam) → R)) := by
      rw [HeckeCoset.finrank_hecke_eq_factorial_any, Module.finrank_pi_fintype, ← sum_dLambda_sq]
      refine sum_congr rfl fun lam _ => ?_
      rw [Module.finrank_linearMap, Module.finrank_fintype_fun_eq_card, sq]
      rfl
    haveI := Module.Free.of_basis (stdBasisAny q qi n)
    haveI := Module.Finite.of_basis (stdBasisAny q qi n)
    let f := LinearEquiv.ofFinrankEq _ _ hrank
    have := OrzechProperty.injective_of_surjective_endomorphism (f.toLinearMap ∘ₗ Ψ.toLinearMap)
      (f.surjective.comp hsurj)
    exact Function.Injective.of_comp this
  refine ⟨(AlgEquiv.ofBijective Ψ ⟨hinj, hsurj⟩).symm, fun s k hk => ?_⟩
  set X := (AlgEquiv.ofBijective Ψ ⟨hinj, hsurj⟩).symm (jm q qi n k) with hX
  have h1 : Ψ X = jm q qi n k := (AlgEquiv.ofBijective Ψ ⟨hinj, hsurj⟩).apply_symm_apply _
  have h2 : X * Pi.single s.1 (elem s.2 s.2)
      = num q qi (s.content k) • Pi.single s.1 (elem s.2 s.2) := by
    apply hinj
    rw [map_mul, h1, map_smul]
    change _ * lin E _ = _ • lin E _
    rw [lin_single, h.jm_mul s s.2 k hk]
  have h3 := congrFun (congrArg (fun Y => Y s.1) h2)
  have h4 := LinearMap.congr_fun (congrFun h2 s.1) (Pi.single s.2 1)
  simpa [elem_apply] using h4

end Family

/-! ## The universal ring -/

/-- `[1] [2] ⋯ [n + 1]`, up to a power of `t`. -/
noncomputable def denom (n : ℕ) : LaurentPolynomial ℤ :=
  ∏ m ∈ range (n + 1), ∑ i ∈ range (m + 1), (LaurentPolynomial.T 1 : LaurentPolynomial ℤ) ^ (2 * i)

theorem denom_ne_zero (n : ℕ) : denom n ≠ 0 := by
  intro h
  have h1 := congrArg (evalAt (1 : ℤˣ)) h
  have h2 : evalAt (1 : ℤˣ) (LaurentPolynomial.T 1) = 1 := by simp [evalAt]
  rw [denom, map_prod, map_zero, prod_eq_zero_iff] at h1
  obtain ⟨m, -, hm⟩ := h1
  simp only [map_sum, map_pow, h2, one_pow, sum_const, card_range, nsmul_eq_mul, mul_one] at hm
  omega

/-- `ℤ[t^{±1}]` with `[1], …, [n + 1]` inverted. -/
abbrev Univ (n : ℕ) : Type := Localization.Away (denom n)

theorem powers_le (n : ℕ) : Submonoid.powers (denom n) ≤ nonZeroDivisors (LaurentPolynomial ℤ) :=
  powers_le_nonZeroDivisors_of_noZeroDivisors (denom_ne_zero n)

instance (n : ℕ) : IsDomain (Univ n) := IsLocalization.isDomain_localization (powers_le n)

/-- The unit `t`. -/
noncomputable def tUnit (n : ℕ) : (Univ n)ˣ where
  val := algebraMap (LaurentPolynomial ℤ) _ (LaurentPolynomial.T 1)
  inv := algebraMap (LaurentPolynomial ℤ) _ (LaurentPolynomial.T (-1))
  val_inv := by rw [← map_mul, T_mul_T_neg, map_one]
  inv_val := by rw [← map_mul, mul_comm, T_mul_T_neg, map_one]

theorem isUnit_tUnit (n : ℕ) : ∀ m, 1 ≤ m → m ≤ n + 1 →
    IsUnit (∑ i ∈ range m, (tUnit n : Univ n) ^ (2 * i)) := by
  intro m h1 h2
  have h : IsUnit (algebraMap (LaurentPolynomial ℤ) (Univ n) (∏ m ∈ range (n + 1),
      ∑ i ∈ range (m + 1), (LaurentPolynomial.T 1 : LaurentPolynomial ℤ) ^ (2 * i))) :=
    IsLocalization.Away.algebraMap_isUnit (denom n)
  rw [map_prod, IsUnit.prod_iff] at h
  have h3 := h (m - 1) (mem_range.2 (by omega))
  rw [Nat.sub_add_cancel h1, map_sum] at h3
  simp only [map_pow] at h3
  exact h3

/-- The unit `t` of the fractions is not a root of unity. -/
theorem genericUnits_tUnit (n : ℕ) :
    GenericUnits (algebraMap (Univ n) (FractionRing (Univ n)) (tUnit n)) := by
  refine notRootOfUnity_iff_genericUnits.1 fun m hm h => ?_
  rw [← map_pow, ← map_one (algebraMap (Univ n) (FractionRing (Univ n)))] at h
  have h1 := IsFractionRing.injective (Univ n) (FractionRing (Univ n)) h
  change algebraMap (LaurentPolynomial ℤ) (Univ n) (LaurentPolynomial.T 1) ^ m = 1 at h1
  rw [← map_pow, LaurentPolynomial.T_pow, ← map_one (algebraMap (LaurentPolynomial ℤ) (Univ n))] at h1
  have h2 : (LaurentPolynomial.T (↑m * 1) : LaurentPolynomial ℤ) = LaurentPolynomial.T 0 :=
    IsLocalization.injective _ (powers_le n) h1
  have h3 := (AddMonoidAlgebra.single_left_injective (one_ne_zero (α := ℤ))) h2
  omega

instance (n : ℕ) : CharZero (FractionRing (Univ n)) := by
  haveI : CharZero (LaurentPolynomial ℤ) :=
    ⟨fun a b h => by
      have h2 := congrArg (evalAt (1 : ℤˣ)) h
      simpa using h2⟩
  haveI : CharZero (Univ n) :=
    charZero_of_injective_algebraMap (IsLocalization.injective (Univ n) (powers_le n))
  exact charZero_of_injective_algebraMap (IsFractionRing.injective (Univ n) (FractionRing (Univ n)))

theorem exists_family_univ (n : ℕ) :
    ∃ E, IsUnitFamily (tUnit n : Univ n) (↑(tUnit n)⁻¹ : Univ n) n E := by
  set ι := algebraMap (Univ n) (FractionRing (Univ n))
  have hι : Function.Injective ι := IsFractionRing.injective _ _
  have hu : ι (tUnit n) * ι ↑(tUnit n)⁻¹ = 1 := by rw [← map_mul, Units.mul_inv, map_one]
  obtain ⟨e, he, hσ⟩ := exists_split (ι (tUnit n)) (ι ↑(tUnit n)⁻¹) hu
    (genericUnits_tUnit n) n fun lam lam' h => by
      obtain ⟨m, hm⟩ := contentPowSum_separates (ι (tUnit n)) (left_ne_zero_of_mul_eq_one hu)
        (notRootOfUnity_iff_genericUnits.2 (genericUnits_tUnit n)) n lam lam' h
      refine ⟨m, isUnit_iff_ne_zero.2 (sub_ne_zero.2 ?_)⟩
      simpa only [contentPowSumR, rzpow_eq_zpow] using hm
  choose E hE using exists_unit (tUnit n) ι e (genericUnits_tUnit n) (isUnit_tUnit n) he hσ
  choose c hc using exists_entry (tUnit n) ι (n := n) (genericUnits_tUnit n) (isUnit_tUnit n)
  have hspan : ∀ i, Hecke.σ _ (ι (tUnit n)) (ι ↑(tUnit n)⁻¹) n i
      = ∑ l, ∑ s, ∑ t, ι (c l i s t) • heckeMap ι _ _ n (E l s t) := fun i => by
    conv_lhs => rw [eq_sum_unit e (Hecke.σ _ (ι (tUnit n)) (ι ↑(tUnit n)⁻¹) n i)]
    simp only [hσ, hc, hE]
  refine ⟨E, .of_map ι hι ?_ fun i => ⟨fun l => c l i, hspan i⟩⟩
  simp only [hE]
  refine ⟨fun l a s b => unit_mul_unit e l a s b, fun l a s t b hst => ?_, fun l m hlm a s t b => ?_,
    sum_unit e, fun i => ⟨_, eq_sum_unit e _⟩, fun s t k hk => ?_⟩
  · have h := unit_mul_mul e l a s t b 1
    rw [mul_one, map_one] at h
    rw [h]
    simp [Pi.single_eq_of_ne hst]
  · have h := unit_mul_mul_ne e hlm a s t b 1
    rwa [mul_one] at h
  · apply e.injective
    rw [map_mul, map_smul, unit, e.apply_symm_apply]
    funext m
    rcases eq_or_ne m s.1 with rfl | hm
    · refine LinearMap.ext fun w => ?_
      simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_same, Module.End.mul_apply, elem_apply,
        map_smul, he s k hk, LinearMap.smul_apply]
      exact smul_comm _ _ _
    · simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_of_ne hm, mul_zero, smul_zero]

/-- **The Hecke algebra splits when the quantum integers are units.** Let `R` be a commutative ring
and `q` a unit such that `[1]_q, …, [n + 1]_q` are units; `q` may be a root of unity of large order,
and `q = 1` is allowed. Then `H_{n+1}(R, q)` is the product over the partitions `λ` of `n + 1` of the
endomorphism algebras of the free modules on the standard tableaux of shape `λ`, and the
Jucys–Murphy elements act on the tableaux by the contents: `L̃_k v_T = q^c [c]_q v_T`, with `c` the
content of the cell of `T` that holds `k + 1`. -/
theorem exists_split_quantum_integers {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) (n : ℕ)
    (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, q ^ (2 * i))) :
    ∃ e : Hecke R q qi n ≃ₐ[R]
        ∀ lam : Nat.Partition (n + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R),
      ∀ (s : Tab n), ∀ k ≤ n,
        e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1 := by
  let u : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  have hd : IsUnit (evalAt u (denom n)) := by
    rw [denom, map_prod]
    refine IsUnit.prod_iff.2 fun m hm => ?_
    have h := hN (m + 1) (by omega) (by have := mem_range.1 hm; omega)
    convert h using 2
    simp only [evalAt, u, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [map_pow]
    rw [LaurentPolynomial.eval₂_T, zpow_one]
  let ψ : Univ n →+* R := IsLocalization.Away.lift (denom n) hd
  obtain ⟨E, hE⟩ := exists_family_univ n
  have h1 : ψ (tUnit n) = q := (IsLocalization.Away.lift_eq (denom n) hd _).trans (by simp [evalAt, u])
  have h2 : ψ ↑(tUnit n)⁻¹ = qi := (IsLocalization.Away.lift_eq (denom n) hd _).trans (by simp [evalAt, u])
  have h3 := (hE.map ψ).exists_equiv
  rw [h1, h2] at h3
  exact h3

/-- **`prop:hecke-separable-quantum-integers`.** Let `q` be a unit of the commutative ring `R`.
1. Trace functions on `H_{n+1}(R, q)` take arbitrary values on the block words of the partitions of
   `n + 1`, and are determined by them.
2. The centre is free of rank the number of partitions of `n + 1`.
3. If `[1]_q, …, [n+1]_q` are units then `H_{n+1}(R, q)` is separable. Here
   `q^{m-1} [m]_q = 1 + q² + ⋯ + q^{2(m-1)}`.
4. Under the same hypothesis it is the product of the endomorphism algebras of the free modules on the
   standard tableaux of the shapes `λ ⊢ n + 1`, with `L̃_k v_T = q^c [c]_q v_T`. -/
theorem hecke_centre_separability_split {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1)
    (n : ℕ) :
    (∀ b : Nat.Partition (n + 1) → R, ∃! t : Hecke R q qi n →ₗ[R] R,
      (∀ x y, t (x * y) = t (y * x)) ∧ ∀ μ, t (cocenterWord qi n μ) = b μ) ∧
    Nonempty (Subalgebra.toSubmodule (Subalgebra.center R (Hecke R q qi n)) ≃ₗ[R]
      (Nat.Partition (n + 1) → R)) ∧
    ((∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, q ^ (2 * i))) →
      (∃ a b : Perm (Fin (n + 1)) → Hecke R q qi n, IsSeparabilityFamily (R := R) a b) ∧
      ∃ e : Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
          Module.End R (StandardYoungTableau (partitionShape lam) → R),
        ∀ (s : Tab n), ∀ k ≤ n,
          e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1) := by
  obtain ⟨h1, h2, h3⟩ := hecke_centre_and_separability q qi hqi n
  exact ⟨h1, h2, fun hN => ⟨h3 hN, exists_split_quantum_integers q qi hqi n hN⟩⟩

end QOU.SchurWeyl.HeckeSplit
