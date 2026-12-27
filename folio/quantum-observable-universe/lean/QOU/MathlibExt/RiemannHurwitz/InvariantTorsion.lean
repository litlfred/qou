import QOU.MathlibExt.RiemannHurwitz.DivisorClasses

/-!
# The 2-torsion classes on a double cover of a line

Let a finite group `H` act on a curve `X` with a line as quotient, and let `C` be a subgroup of odd order and index 2. Then
`X / C` is a double cover of the line. A **branch point** is a point that an element of `H` outside `C` fixes. If the branch points
form `m + 2` orbits of `H`, then at most `2 ^ m` classes killed by 2 are invariant under `C` (`ncard_invariant_torsion_le`).

For `C = 1` this is the bound `2 ^ (2 g)` for the 2-torsion of a hyperelliptic curve of genus `g`.

## Why

1. Let `2 D = div f`. The product `F` of the `c f`, `c ∈ C`, has the divisor `2 ∑ c D`, and `∑ c D` is equivalent to `D`, because
   `C` has odd order and leaves the class invariant.
2. The product of `F` and its conjugate `s F` is a square `r ^ 2` with `r` invariant under `H` (`sum_move_mem`). So
   `w = F / r` has `w * s w = 1`, and Hilbert's Theorem 90 gives `F = q / (s h) ^ 2` with `q` invariant under `H`.
3. So `D` is equivalent to half the divisor of a function `q` on the line. Such a divisor is a sum of orbits of `C` at branch points,
   and of orbits of `H` (`exists_combination`). All orbits of `H` are equivalent, and at a branch point the orbit of `H` is twice the one of
   `C`. So the class is a sum of differences `t i` of orbits at branch points.
4. A function `y` that is invariant under `C`, with `s y = -y`, has odd order at every branch point. So the sum of all `t i` is zero.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- `C` is a subgroup of `H` of odd order and index 2. -/
structure IsHalf {G : Type*} [Group G] (H C : Subgroup G) : Prop where
  le : C ≤ H
  odd : Odd (Nat.card C)
  mul_mem : ∀ a ∈ H, ∀ b ∈ H, a ∉ C → b ∉ C → a * b ∈ C

section group

variable {G : Type*} [Group G] {H C : Subgroup G} [Fintype H] [Fintype C] (hC : IsHalf H C) {M : Type*} [AddCommMonoid M]
  {s : G} (hs : s ∈ H) (hsC : s ∉ C)

include hC hs hsC

theorem IsHalf.sum_left (φ : G → M) : ∑ h : H, φ h = ∑ c : C, φ c + ∑ c : C, φ (s * c) := by
  have hf : Function.Bijective (Sum.elim (fun c : C => (⟨c, hC.le c.2⟩ : H)) fun c : C => ⟨s * c, H.mul_mem hs (hC.le c.2)⟩) := by
    constructor
    · rintro (a | a) (b | b) h <;> have h := congrArg Subtype.val h <;> simp only [Sum.elim_inl, Sum.elim_inr] at h
      · exact congrArg Sum.inl (Subtype.ext h)
      · exact (hsC (by rw [← mul_inv_eq_iff_eq_mul.2 h]; exact C.mul_mem a.2 (C.inv_mem b.2))).elim
      · exact (hsC (by rw [eq_mul_inv_of_mul_eq h]; exact C.mul_mem b.2 (C.inv_mem a.2))).elim
      · exact congrArg Sum.inr (Subtype.ext (mul_left_cancel h))
    · rintro ⟨h, hh⟩
      by_cases hc : h ∈ C
      · exact ⟨Sum.inl ⟨h, hc⟩, rfl⟩
      · exact ⟨Sum.inr ⟨s⁻¹ * h, hC.mul_mem _ (H.inv_mem hs) _ hh (fun h => hsC (inv_mem_iff.1 h)) hc⟩,
          Subtype.ext (mul_inv_cancel_left s h)⟩
  rw [← (Equiv.ofBijective _ hf).sum_comp, Fintype.sum_sum_type]
  rfl

theorem IsHalf.sum_right (φ : G → M) : ∑ h : H, φ h = ∑ c : C, φ c + ∑ c : C, φ (c * s) := by
  have h1 := hC.sum_left (H.inv_mem hs) (fun h => hsC (inv_mem_iff.1 h)) fun g => φ g⁻¹
  have e1 : ∑ h : H, φ (h.1)⁻¹ = ∑ h : H, φ h := Equiv.sum_comp (Equiv.inv H) fun h : H => φ h
  have e2 : ∑ c : C, φ (c.1)⁻¹ = ∑ c : C, φ c := Equiv.sum_comp (Equiv.inv C) fun c : C => φ c
  have e3 : ∑ c : C, φ (s⁻¹ * c.1)⁻¹ = ∑ c : C, φ (c * s) := by
    simp only [mul_inv_rev, inv_inv]
    exact Equiv.sum_comp (Equiv.inv C) fun c : C => φ (c * s)
  rw [← e1, h1, e2, e3]

theorem IsHalf.conj_mem {c : G} (hc : c ∈ C) : s⁻¹ * (c * s) ∈ C :=
  hC.mul_mem _ (H.inv_mem hs) _ (H.mul_mem (hC.le hc) hs) (fun h => hsC (inv_mem_iff.1 h)) fun h =>
    hsC ((C.mul_mem_cancel_left hc).1 h)

theorem IsHalf.card_eq : Nat.card H = 2 * Nat.card C := by
  have := hC.sum_left hs hsC fun _ => 1
  simp only [Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_one] at this
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, this, two_mul]

end group

/-! ## Orbits of the subgroup at the branch points -/

variable {H C : Subgroup (E ≃ₐ[k] E)} [Fintype H] [Fintype C]

variable (H C) in
/-- A branch point: an element of `H` outside `C` fixes it. -/
def IsBranch (ν : curvePoints k E) : Prop := ∃ s ∈ H, s ∉ C ∧ s • ν = ν

variable (C) in
/-- The sum of the points `c ν`, `c ∈ C`. -/
noncomputable def orb (ν : curvePoints k E) : curvePoints k E →₀ ℤ := ∑ c : C, Finsupp.single (c • ν) (1 : ℤ)

theorem move_orb (h : H) (ν : curvePoints k E) : move h.1 (orb H ν) = orb H ν := by
  rw [orb, map_sum]
  simp only [move_single]
  exact Fintype.sum_equiv (Equiv.mulLeft h) _ _ fun g => by
    change Finsupp.single (h • g • ν) (1 : ℤ) = Finsupp.single ((h * g) • ν) 1
    rw [smul_smul]

theorem IsBranch.orb_eq (hC : IsHalf H C) {ν : curvePoints k E} (h : IsBranch H C ν) : orb H ν = (2 : ℤ) • orb C ν := by
  obtain ⟨s, hs, hsC, hν⟩ := h
  have h1 := hC.sum_right hs hsC fun g => Finsupp.single (g • ν) (1 : ℤ)
  simp only [mul_smul, hν] at h1
  rw [two_smul]
  exact h1

theorem two_smul_injective {D D' : curvePoints k E →₀ ℤ} (h : (2 : ℤ) • D = (2 : ℤ) • D') : D = D' :=
  Finsupp.ext fun ν => by
    have := DFunLike.congr_fun h ν
    simp only [Finsupp.smul_apply, smul_eq_mul] at this
    omega

theorem IsBranch.move_orb (hC : IsHalf H C) {ν : curvePoints k E} (h : IsBranch H C ν) {σ : E ≃ₐ[k] E} (hσ : σ ∈ H) :
    move σ (orb C ν) = orb C ν :=
  two_smul_injective (by rw [← map_zsmul, ← h.orb_eq hC]; exact RiemannRoch.move_orb ⟨σ, hσ⟩ ν)

theorem move_orb_smul (σ : E ≃ₐ[k] E) (hC : IsHalf H C) (hσ : σ ∈ H) (ν : curvePoints k E) : orb C (σ • ν) = move σ (orb C ν) := by
  rw [orb, orb, map_sum]
  simp only [move_single]
  by_cases hs : σ ∈ C
  · have e1 : ∑ c : C, Finsupp.single (c • σ • ν) (1 : ℤ) = ∑ c : C, Finsupp.single (c • ν) (1 : ℤ) :=
      Fintype.sum_equiv (Equiv.mulRight ⟨σ, hs⟩) _ _ fun g => by
        change Finsupp.single (g • σ • ν) (1 : ℤ) = Finsupp.single ((g * ⟨σ, hs⟩) • ν) 1
        rw [mul_smul]; rfl
    have e2 : ∑ c : C, Finsupp.single (σ • c • ν) (1 : ℤ) = ∑ c : C, Finsupp.single (c • ν) (1 : ℤ) :=
      Fintype.sum_equiv (Equiv.mulLeft ⟨σ, hs⟩) _ _ fun g => by
        change Finsupp.single (σ • g • ν) (1 : ℤ) = Finsupp.single ((⟨σ, hs⟩ * g : C) • ν) 1
        rw [mul_smul]; rfl
    exact e1.trans e2.symm
  · have h1 := hC.sum_right hσ hs fun g => Finsupp.single (g • ν) (1 : ℤ)
    rw [hC.sum_left hσ hs fun g => Finsupp.single (g • ν) (1 : ℤ)] at h1
    simp only [mul_smul] at h1
    exact (add_left_cancel h1).symm

theorem IsBranch.smul (hC : IsHalf H C) {ν : curvePoints k E} (h : IsBranch H C ν) (g : H) : IsBranch H C (g • ν) := by
  obtain ⟨s, hs, hsC, hν⟩ := h
  refine ⟨g.1 * s * g.1⁻¹, H.mul_mem (H.mul_mem g.2 hs) (H.inv_mem g.2), fun h => hsC ?_, ?_⟩
  · by_cases hg : g.1 ∈ C
    · have := C.mul_mem (C.mul_mem (C.inv_mem hg) h) hg
      rwa [show g.1⁻¹ * (g.1 * s * g.1⁻¹) * g.1 = s by group] at this
    · have := hC.conj_mem g.2 hg h
      rwa [show g.1⁻¹ * (g.1 * s * g.1⁻¹ * g.1) = s by group] at this
  · change (g.1 * s * g.1⁻¹) • g.1 • ν = g.1 • ν
    rw [smul_smul, inv_mul_cancel_right, mul_smul, hν]

/-- The order of the stabiliser in `C` divides the one in `H`. -/
theorem card_stabilizer_dvd (hC : IsHalf H C) (ν : curvePoints k E) :
    Nat.card (stabilizer C ν) ∣ Nat.card (stabilizer H ν) := by
  let f : stabilizer C ν →* stabilizer H ν :=
    { toFun := fun c => ⟨⟨c.1.1, hC.le c.1.2⟩, c.2⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl }
  exact Subgroup.card_dvd_of_injective f fun a b h => Subtype.ext (Subtype.ext (congrArg (fun x => x.1.1) h))

theorem card_stabilizer_eq (hC : IsHalf H C) {ν : curvePoints k E} (h : ¬ IsBranch H C ν) :
    Nat.card (stabilizer H ν) = Nat.card (stabilizer C ν) := by
  refine Nat.card_congr ⟨fun g => ⟨⟨g.1.1, ?_⟩, g.2⟩, fun c => ⟨⟨c.1.1, hC.le c.1.2⟩, c.2⟩, fun _ => rfl, fun _ => rfl⟩
  by_contra hg
  exact h ⟨g.1.1, g.1.2, hg, g.2⟩

/-- At a branch point the stabiliser in `H` is twice as large as the one in `C`. -/
theorem IsHalf.card_stabilizer_branch (hC : IsHalf H C) {ν : curvePoints k E} (h : IsBranch H C ν) :
    Nat.card (stabilizer H ν) = 2 * Nat.card (stabilizer C ν) := by
  have h1 := DFunLike.congr_fun (h.orb_eq hC) ν
  rw [Finsupp.smul_apply, orb, orb, sum_single_of_mem (mem_orbit_self ν), sum_single_of_mem (mem_orbit_self ν), smul_eq_mul] at h1
  exact_mod_cast h1

theorem odd_card_stabilizer (hC : IsHalf H C) (ν : curvePoints k E) : Odd (Nat.card (stabilizer C ν)) :=
  hC.odd.of_dvd_nat (Subgroup.card_subgroup_dvd_card _)

section field

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] {g : ℕ}

/-- The order of an invariant function is a multiple of the order of the stabiliser. -/
theorem card_stabilizer_dvd_ord (hq : IsQuotientGenus k H g 0) {f : E} (hf : ∀ σ ∈ H, σ f = f) (hf0 : f ≠ 0)
    (ν : curvePoints k E) : (Nat.card (stabilizer H ν) : ℤ) ∣ ν.1 f := by
  obtain ⟨z, hz, -, h1, -, h2⟩ := hq.line rfl ν
  obtain ⟨r, s, rfl⟩ := (IntermediateField.mem_adjoin_simple_iff k _).1 (h2 f hf)
  have hr' : aeval z r ≠ 0 := fun h => hf0 (by rw [h, zero_div])
  have hs' : aeval z s ≠ 0 := fun h => hf0 (by rw [h, div_zero])
  have hz2 : z ≠ 0 := fun h => hz (h ▸ isAlgebraic_zero)
  have hz3 : ν.1 z < 0 := by
    have : 0 < (Nat.card (stabilizer H ν) : ℤ) := by exact_mod_cast Nat.card_pos
    omega
  rw [ord_div ν hr' hs', ord_aeval_pole ν.2.1 ν.2.2.2 hz2 hz3 fun h => hr' (by rw [h, map_zero]),
    ord_aeval_pole ν.2.1 ν.2.2.2 hz2 hz3 fun h => hs' (by rw [h, map_zero]), h1]
  exact ⟨s.natDegree - r.natDegree, by ring⟩

/-- A divisor is **admissible** if it is invariant under `H` and its coefficients are multiples of the orders of the stabilisers
in `C`. -/
def Admissible (H C : Subgroup (E ≃ₐ[k] E)) (A : curvePoints k E →₀ ℤ) : Prop :=
  (∀ σ ∈ H, move σ A = A) ∧ ∀ ν, (Nat.card (stabilizer C ν) : ℤ) ∣ A ν

variable {n : ℕ} {P : Fin (n + 1) → curvePoints k E}

theorem Admissible.sub {A B : curvePoints k E →₀ ℤ} (hA : Admissible H C A) (hB : Admissible H C B) : Admissible H C (A - B) :=
  ⟨fun σ hσ => by rw [map_sub, hA.1 σ hσ, hB.1 σ hσ], fun ν => by
    rw [Finsupp.sub_apply]; exact dvd_sub (hA.2 ν) (hB.2 ν)⟩

theorem Admissible.zsmul {A : curvePoints k E →₀ ℤ} (hA : Admissible H C A) (n : ℤ) : Admissible H C (n • A) :=
  ⟨fun σ hσ => by rw [map_zsmul, hA.1 σ hσ], fun ν => by
    rw [Finsupp.smul_apply, smul_eq_mul]; exact (hA.2 ν).mul_left n⟩

omit [Fintype H] in
theorem Admissible.apply_smul {A : curvePoints k E →₀ ℤ} (hA : Admissible H C A) (h : H) (ν : curvePoints k E) :
    A (h • ν) = A ν := by
  have := move_apply h.1⁻¹ A ν
  rw [hA.1 _ (H.inv_mem h.2), inv_inv] at this
  exact this.symm

omit [Fintype H] in
theorem orb_apply (ν : curvePoints k E) : orb C ν ν = Nat.card (stabilizer C ν) := sum_single_of_mem (mem_orbit_self ν)

omit [Fintype H] in
theorem orb_apply_of_not_mem (hC : IsHalf H C) {μ ν : curvePoints k E} (h : μ ∉ orbit H ν) : orb C ν μ = 0 :=
  sum_single_of_not_mem fun ⟨c, hc⟩ => h ⟨⟨c.1, hC.le c.2⟩, hc⟩

omit [Fintype H] in
theorem dvd_orb (μ ν : curvePoints k E) : (Nat.card (stabilizer C μ) : ℤ) ∣ orb C ν μ := by
  by_cases h : μ ∈ orbit C ν
  · rw [orb, sum_single_of_mem h]
  · rw [orb, sum_single_of_not_mem h]; exact dvd_zero _

omit [Fintype H] in
theorem sum_orb (ν : curvePoints k E) : ((orb C ν).sum fun _ n => n) = Nat.card C := by
  rw [orb, ← Finsupp.sum_finset_sum_index (fun _ => rfl) fun _ _ _ => rfl]
  simp [Finsupp.sum_single_index]

/-- A function-free step: subtracting a multiple of an invariant divisor supported on the orbit of `ν`, to make the coefficient at `ν` zero. -/
theorem support_card_lt {A B : curvePoints k E →₀ ℤ} (hA : Admissible H C A) {ν : curvePoints k E}
    (h1 : A ν ≠ 0) (h2 : B ν = A ν) (h3 : ∀ μ ∉ orbit H ν, B μ = 0) : (A - B).support.card < A.support.card := by
  refine Finset.card_lt_card (Finset.ssubset_iff_of_subset (fun μ hμ => ?_) |>.2 ⟨ν, Finsupp.mem_support_iff.2 h1, fun h => ?_⟩)
  · rw [Finsupp.mem_support_iff] at hμ ⊢
    intro h0
    by_cases h4 : μ ∈ orbit H ν
    · obtain ⟨g, rfl⟩ := h4
      rw [hA.apply_smul] at h0
      exact h1 h0
    · exact hμ (by rw [Finsupp.sub_apply, h0, h3 μ h4, sub_zero])
  · rw [Finsupp.mem_support_iff, Finsupp.sub_apply, h2, sub_self] at h
    exact h rfl

theorem combination_add {M ι : Type*} [AddCommGroup M] [Fintype ι] [DecidableEq ι] (t : ι → M) (u v : M) (b : ι → ℤ) (m a : ℤ) (i₀ : ι)
    (h : t i₀ = v - u) : ∑ i, b i • t i + m • u + a • v = ∑ i, (b + Pi.single i₀ a : ι → ℤ) i • t i + (m + a) • u := by
  have h1 : ∑ i, (Pi.single i₀ a : ι → ℤ) i • t i = a • t i₀ := by
    rw [Finset.sum_eq_single_of_mem i₀ (Finset.mem_univ _) fun j _ hj => by rw [Pi.single_eq_of_ne hj, zero_smul], Pi.single_eq_same]
  simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]
  rw [h1, h, smul_sub]
  abel

theorem combination_two {M : Type*} [AddCommGroup M] (x u v w : M) (m a : ℤ) (h : w = (2 : ℤ) • u) (hx : x = v + m • u) :
    x + a • w = v + (m + 2 * a) • u := by
  rw [h, hx, smul_smul, add_smul, mul_comm a 2, add_assoc]

/-- **An admissible divisor is a combination of orbits.** Let `P i` be one point of every branch orbit. Then the class of an admissible
divisor `A` is a combination of the differences of the orbits of `C` at the `P i`, up to its degree; the coefficient at `P i` is `A (P i)` divided
by the order of the stabiliser. -/
theorem exists_combination (hC : IsHalf H C) (hq : IsQuotientGenus k H g 0) (hP : ∀ i, IsBranch H C (P i))
    (hall : ∀ ν, IsBranch H C ν → ∃ i, ν ∈ orbit H (P i)) (hinj : ∀ i j, P i ∈ orbit H (P j) → i = j)
    {A : curvePoints k E →₀ ℤ} (hA : Admissible H C A) :
    ∃ (b : Fin (n + 1) → ℤ) (m : ℤ), divCl A = ∑ i, b i • divCl (orb C (P i) - orb C (P 0)) + m • divCl (orb C (P 0)) ∧
      (A.sum fun _ n => n) = m * Nat.card C ∧ ∀ i, A (P i) = b i * Nat.card (stabilizer C (P i)) := by
  induction hN : A.support.card using Nat.strong_induction_on generalizing A with
  | _ N ih =>
  by_cases h0 : A = 0
  · refine ⟨0, 0, ?_, ?_, fun i => ?_⟩
    · simp [h0]
    · simp [h0]
    · simp [h0]
  obtain ⟨ν, hν⟩ := Finsupp.ne_iff.1 h0
  rw [Finsupp.zero_apply] at hν
  obtain ⟨a, ha⟩ := hA.2 ν
  have hdeg : ∀ D D' : curvePoints k E →₀ ℤ, ((D - D').sum fun _ n => n) = (D.sum fun _ n => n) - D'.sum fun _ n => n :=
    fun D D' => Finsupp.sum_sub_index fun _ _ _ => rfl
  have hdeg' : ∀ (c : ℤ) (D : curvePoints k E →₀ ℤ), ((c • D).sum fun _ n => n) = c * D.sum fun _ n => n := fun c D => by
    rw [Finsupp.sum_smul_index fun _ => rfl, ← Finsupp.mul_sum]
  by_cases hB : IsBranch H C ν
  · obtain ⟨i₀, g, hg⟩ := hall ν hB
    have hg : g • P i₀ = ν := hg
    have hadm : Admissible H C (a • orb C ν) := Admissible.zsmul ⟨fun σ hσ => hB.move_orb hC hσ, fun μ => dvd_orb μ ν⟩ a
    have h1 : (a • orb C ν) ν = A ν := by rw [Finsupp.smul_apply, orb_apply, smul_eq_mul, ha, mul_comm]
    have h2 : ∀ μ ∉ orbit H ν, (a • orb C ν) μ = 0 := fun μ hμ => by
      rw [Finsupp.smul_apply, orb_apply_of_not_mem hC hμ, smul_zero]
    obtain ⟨b, m, h3, h4, h5⟩ := ih _ (hN ▸ support_card_lt hA hν h1 h2) (hA.sub hadm) rfl
    have horb : orb C ν = orb C (P i₀) := by
      rw [← hg]; exact (move_orb_smul g.1 hC g.2 (P i₀)).trans ((hP i₀).move_orb hC g.2)
    refine ⟨b + Pi.single i₀ a, m + a, ?_, ?_, fun i => ?_⟩
    · have e : divCl A = divCl (A - a • orb C ν) + a • divCl (orb C (P i₀)) := by
        rw [← horb]
        exact congrArg divCl (sub_add_cancel A (a • orb C ν)).symm
      rw [e, h3]
      exact combination_add _ _ _ _ _ _ i₀ rfl
    · rw [hdeg, hdeg', sum_orb] at h4
      linarith
    · have h6 := h5 i
      rw [Finsupp.sub_apply, Finsupp.smul_apply, smul_eq_mul, horb] at h6
      rw [Pi.add_apply]
      by_cases hi : i = i₀
      · subst hi
        rw [orb_apply] at h6
        rw [Pi.single_eq_same]; linarith
      · rw [orb_apply_of_not_mem hC fun h => hi (hinj i i₀ h), mul_zero, sub_zero] at h6
        rw [Pi.single_eq_of_ne hi, add_zero, h6]
  · have hadm : Admissible H C (a • orb H ν) := Admissible.zsmul ⟨fun σ hσ => RiemannRoch.move_orb ⟨σ, hσ⟩ ν, fun μ =>
      (Int.natCast_dvd_natCast.2 (card_stabilizer_dvd hC μ)).trans (dvd_orb μ ν)⟩ a
    have h1 : (a • orb H ν) ν = A ν := by
      rw [Finsupp.smul_apply, orb_apply, card_stabilizer_eq hC hB, smul_eq_mul, ha, mul_comm]
    have h2 : ∀ μ ∉ orbit H ν, (a • orb H ν) μ = 0 := fun μ hμ => by
      rw [Finsupp.smul_apply, orb, sum_single_of_not_mem hμ, smul_zero]
    obtain ⟨b, m, h3, h4, h5⟩ := ih _ (hN ▸ support_card_lt hA hν h1 h2) (hA.sub hadm) rfl
    obtain ⟨s, hs, hsC, -⟩ := hP 0
    refine ⟨b, m + 2 * a, ?_, ?_, fun i => ?_⟩
    · have e : divCl A = divCl (A - a • orb H ν) + a • divCl (orb H ν) := congrArg divCl (sub_add_cancel A (a • orb H ν)).symm
      have e2 : divCl (orb H ν) = (2 : ℤ) • divCl (orb C (P 0)) := by
        have h6 := divCl_eq_iff.2 (invariantPrincipal_le (orbit_sub_orbit hq ν (P 0)))
        exact h6.trans (congrArg divCl ((hP 0).orb_eq hC))
      rw [e]
      exact combination_two _ _ _ _ _ _ e2 h3
    · rw [hdeg, hdeg', sum_orb, hC.card_eq hs hsC] at h4
      push_cast at h4
      linarith
    · have h6 := h5 i
      rwa [Finsupp.sub_apply, h2, sub_zero] at h6
      rintro ⟨g, hg⟩
      have hg : g • ν = P i := hg
      refine hB ?_
      have := (hP i).smul hC g⁻¹
      rwa [← hg, inv_smul_smul] at this

end field

end RiemannRoch
