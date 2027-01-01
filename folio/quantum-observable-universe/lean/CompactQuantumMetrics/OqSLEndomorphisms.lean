import CompactQuantumMetrics.OqSLRaising

/-!
# The endomorphisms of at most `n` strands, over every commutative ring

`V` is the strand of `O_q(SL_n)` over a commutative ring `R`, with a unit `q`. Nothing is assumed about `q`-integers.

* `Comm.exists_perm`: on a word of different letters, an operator that commutes with the coaction gives only rearrangements.
* `exists_reach`: combinations of crossings take a word of different letters to each of its rearrangements.
* `Comm.eq_of_column`: an operator that commutes with the coaction is determined by its value at one word of different letters.
* `isHom_iff_mem_BB_of_le`: for `M ≤ n` the endomorphisms of `V^{⊗M}` are the combinations of crossings.

Any number of strands is treated in `OqSLStrandEndomorphisms`, which uses this case.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function AddMonoidAlgebra MathlibExt.HopfIntegral

variable {n M : ℕ} {R : Type*} [CommRing R] {q : Rˣ}

/-! ### Homomorphisms preserve the content of a word -/

theorem strands_diag {A : Type*} [Ring A] [Algebra R A] (y : Fin n → A) : ∀ {M : ℕ} (c d : W n M),
    strands (fun i j => if i = j then y i else 0) c d = if c = d then (List.ofFn fun k => y (d k)).prod else 0
  | 0, c, d => by rw [strands_zero, ite_eq_left (Subsingleton.elim _ _)]; rfl
  | M + 1, c, d => by
    revert c d
    refine forall_con.2 fun i c => forall_con.2 fun j d => ?_
    rw [strands_con, strands_diag y c d]
    by_cases hi : i = j <;> by_cases hc : c = d <;> simp [hi, hc, List.ofFn_succ, con]

theorem Comm.sum_eq {X : Op R n M} (hX : Comm q X) (ρ : Fin n → ℤ) (hρ : ∑ i, ρ i = 0) {c d : W n M} (h : ker X c d ≠ 0) :
    ∑ k, ρ (c k) = ∑ k, ρ (d k) := by
  have h1 := congrArg (torusRestrict R q ρ hρ) (hX c d)
  have h2 : ∀ e e' : W n M, torusRestrict R q ρ hρ (strands (slx R q n) e e') =
      if e = e' then single (∑ k, ρ (e' k)) 1 else 0 := fun e e' => by
    rw [map_strands]
    simp only [torusRestrict_slx]
    rw [strands_diag (R := R) fun i => (single (ρ i) 1 : AddMonoidAlgebra R ℤ), prod_ofFn_single]
    simp only [List.ofFn_const, List.prod_replicate, one_pow]
  simp only [map_sum, map_smul, h2, smul_ite, smul_zero, sum_ite_eq, sum_ite_eq', mem_univ, ite_true, smul_single,
    smul_eq_mul, mul_one] at h1
  by_contra hne
  have h3 := congrArg (fun f : AddMonoidAlgebra R ℤ => f.coeff (∑ k, ρ (d k))) h1
  simp only [coeff_single, Finsupp.single_apply, hne, ite_true, ite_false] at h3
  exact h h3

theorem Comm.card_eq {X : Op R n M} (hX : Comm q X) {c d : W n M} (h : ker X c d ≠ 0) (a : Fin n) :
    #{k | c k = a} = #{k | d k = a} := by
  have h1 : ∀ b, (#{k | c k = a} : ℤ) - #{k | c k = b} = #{k | d k = a} - #{k | d k = b} := fun b => by
    have := hX.sum_eq (fun i => (if i = a then 1 else 0) - if i = b then 1 else 0) (by simp) h
    simpa [sum_sub_distrib] using this
  have h2 := sum_congr rfl fun b (_ : b ∈ univ) => h1 b
  have h3 : ∀ c : W n M, ∑ b, (#{k | c k = b} : ℤ) = M := fun c => by
    have := Finset.card_eq_sum_card_fiberwise (f := c) (s := univ) (t := univ) fun _ _ => mem_coe.2 (mem_univ _)
    rw [card_univ, Fintype.card_fin] at this
    exact_mod_cast this.symm
  rw [sum_sub_distrib, sum_sub_distrib, h3, h3, sum_const, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, nsmul_eq_mul] at h2
  have h4 : (n : ℤ) ≠ 0 := by have := a.pos; omega
  have h5 := mul_left_cancel₀ h4 (sub_left_inj.1 h2)
  exact_mod_cast h5

/-- On a word of different letters a homomorphism only gives its rearrangements. -/
theorem Comm.exists_perm {X : Op R n M} (hX : Comm q X) {c d : W n M} (hd : Injective d) (h : ker X c d ≠ 0) :
    ∃ π : Equiv.Perm (Fin M), c = d ∘ π := by
  have h1 := hX.card_eq h
  have h2 : ∀ a, #{k | d k = a} ≤ 1 := fun a => card_le_one.2 fun x hx y hy => hd (by
    rw [(mem_filter.1 hx).2, (mem_filter.1 hy).2])
  have hc : Injective c := fun x y hxy => card_le_one.1 ((h1 (c x)).trans_le (h2 _)) x (by simp) y (by simp [hxy])
  have h3 : ∀ k, ∃ j, d j = c k := fun k => by
    have : 0 < #{j | d j = c k} := h1 (c k) ▸ card_pos.2 ⟨k, by simp⟩
    obtain ⟨j, hj⟩ := card_pos.1 this
    exact ⟨j, (mem_filter.1 hj).2⟩
  choose π hπ using h3
  exact ⟨Equiv.ofBijective π (Finite.injective_iff_bijective.1 fun x y hxy => hc (by rw [← hπ, ← hπ, hxy])),
    funext fun k => (hπ k).symm⟩

/-! ### Crossings reach every rearrangement -/

theorem ker_g (q : Rˣ) : ∀ {M p : ℕ} (hp : p < M) (d : W n (M + 1)), d ⟨p, by omega⟩ ≠ d ⟨p + 1, by omega⟩ →
    ∃ r : R, ∀ c, ker (g q M p) c d = r * (if c = d then 1 else 0) -
      if c = d ∘ Equiv.swap (⟨p, by omega⟩ : Fin (M + 1)) ⟨p + 1, by omega⟩ then 1 else 0
  | M + 1, 0, _, d, hd => by
    revert d
    refine forall_con.2 fun j => forall_con.2 fun l K hd => ⟨-braidDiag q j l, forall_con.2 fun i => forall_con.2 fun k J => ?_⟩
    have hjl : j ≠ l := hd
    have h1 : con j (con l K) ∘ Equiv.swap (⟨0, by omega⟩ : Fin (M + 1 + 1)) ⟨0 + 1, by omega⟩ = con l (con j K) := by
      funext x
      refine Fin.cases ?_ (fun x => Fin.cases ?_ (fun x => ?_) x) x
      · rw [comp_apply]; exact (congrArg _ (Equiv.swap_apply_left _ _)).trans rfl
      · rw [comp_apply]; exact (congrArg _ (Equiv.swap_apply_right _ _)).trans rfl
      · rw [comp_apply, Equiv.swap_apply_of_ne_of_ne] <;> first | rfl | simp [Fin.ext_iff]
    rw [h1, g_zero, tw_con]
    simp only [con_inj, braidSwap]
    by_cases hJ : J = K <;> by_cases h2 : i = j <;> by_cases h3 : k = l <;> by_cases h4 : i = l <;> by_cases h5 : k = j <;>
      simp_all
  | M + 1, p + 1, hp, d, hd => by
    revert d
    refine forall_con.2 fun j d hd => ?_
    obtain ⟨r, hr⟩ := ker_g q (Nat.lt_of_succ_lt_succ hp) d hd
    refine ⟨r, forall_con.2 fun i c => ?_⟩
    have h1 : con j d ∘ Equiv.swap (⟨p + 1, by omega⟩ : Fin (M + 1 + 1)) ⟨p + 1 + 1, by omega⟩ =
        con j (d ∘ Equiv.swap (⟨p, by omega⟩ : Fin (M + 1)) ⟨p + 1, by omega⟩) := by
      funext x
      refine Fin.cases ?_ (fun x => ?_) x
      · rw [comp_apply, Equiv.swap_apply_of_ne_of_ne] <;> first | rfl | simp [Fin.ext_iff]
      · have h2 := (Fin.succ_injective (M + 1)).swap_apply ⟨p, by omega⟩ ⟨p + 1, by omega⟩ x
        exact congrArg (con j d) h2
    rw [h1, g_succ, up_con, hr]
    simp only [con_inj]
    by_cases h2 : i = j <;> simp [h2]

theorem exists_reach (q : Rˣ) {δ : W n (M + 1)} (hδ : Injective δ) (π : Equiv.Perm (Fin (M + 1))) :
    ∃ h ∈ B n q M, ∀ c, ker h c δ = if c = δ ∘ π then 1 else 0 := by
  have key : ∀ d : W n (M + 1), Injective d → (∃ h ∈ B n q M, ∀ c, ker h c δ = if c = d then 1 else 0) →
      ∃ h ∈ B n q M, ∀ c, ker h c δ = if c = d ∘ π then 1 else 0 := by
    have hπ : π ∈ Submonoid.closure (Set.range fun i : Fin M => Equiv.swap i.castSucc i.succ) := by
      rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
    induction hπ using Submonoid.closure_induction with
    | mem _ h =>
      obtain ⟨i, rfl⟩ := h
      rintro d hd ⟨h, hh, hh'⟩
      obtain ⟨r, hr⟩ := ker_g q i.2 d (hd.ne (by simp))
      refine ⟨r • h - g q M i * h, sub_mem (Subalgebra.smul_mem _ hh _) (mul_mem (g_mem q i.2) hh), fun c => ?_⟩
      have h1 : ker (r • h - g q M i * h) c δ = r * ker h c δ - ker (g q M i * h) c δ := rfl
      rw [h1, ker_mul]
      simp only [hh', mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, ite_true]
      rw [hr, mul_ite, mul_one, mul_zero, sub_sub_cancel]
      rfl
    | one => exact fun d _ h => h
    | mul x y _ _ hx hy => exact fun d hd h => hy _ (hd.comp x.injective) (hx d hd h)
  exact key δ hδ ⟨1, one_mem _, fun c => ker_one c δ⟩

/-! ### The theorem -/

theorem Comm.sub {X Y : Op R n M} (hX : Comm q X) (hY : Comm q Y) : Comm q (X - Y) := fun c d => by
  have h : ∀ c d, ker (X - Y) c d = ker X c d - ker Y c d := fun _ _ => rfl
  simp only [h, sub_smul, sum_sub_distrib, hX c d, hY c d]

theorem comm_of_mem_BB {X : Op R n M} (hX : X ∈ BB n q M) : Comm q X := (Corep.isHom_iff _ _ _).1 (isHom_of_mem_BB hX)

/-- A homomorphism is determined by its value on one word of different letters. -/
theorem Comm.eq_of_column {X Y : Op R n M} (hX : Comm q X) (hY : Comm q Y) {δ : W n M} (hδ : Injective δ)
    (h : ∀ c, ker X c δ = ker Y c δ) : X = Y := by
  cases n with
  | zero => exact ker_ext fun c d => by rw [Subsingleton.elim d δ, h]
  | succ n =>
    have h1 := (hX.sub hY).closed.all hδ (show ∀ c, ker X c δ - ker Y c δ = 0 from fun c => sub_eq_zero.2 (h c))
    exact ker_ext fun c d => sub_eq_zero.1 (h1 d c)

/-- **Over every commutative ring and for every unit `q`, the endomorphisms of `V^{⊗M}` with `M ≤ n` are the combinations of
crossings.** -/
theorem Comm.mem_BB {X : Op R n M} (hX : Comm q X) (hM : M ≤ n) : X ∈ BB n q M := by
  cases M with
  | zero => trivial
  | succ M =>
    let δ : W n (M + 1) := Fin.castLE hM
    have hδ : Injective δ := Fin.castLE_injective hM
    choose h hh hh' using exists_reach q hδ
    have h0 : ∃ h ∈ BB n q (M + 1), ∀ c, ker h c δ = ker X c δ := by
      refine ⟨∑ π : Equiv.Perm (Fin (M + 1)), ker X (δ ∘ π) δ • h π, Subalgebra.sum_mem _ fun π _ => Subalgebra.smul_mem _ (hh π) _, fun c => ?_⟩
      have h1 : ker (∑ π : Equiv.Perm (Fin (M + 1)), ker X (δ ∘ π) δ • h π) c δ = ∑ π : Equiv.Perm (Fin (M + 1)), ker X (δ ∘ π) δ * ker (h π) c δ := by
        simp only [ker, LinearMap.sum_apply, Finset.sum_apply]; rfl
      rw [h1]
      simp only [hh', mul_ite, mul_one, mul_zero]
      by_cases hc : ∃ π : Equiv.Perm (Fin (M + 1)), c = δ ∘ π
      · obtain ⟨π, rfl⟩ := hc
        rw [sum_eq_single π]
        · simp
        · exact fun σ _ hσ => ite_eq_right fun e => hσ (Equiv.ext fun x => hδ (congrFun e x).symm)
        · exact fun h => absurd (mem_univ _) h
      · rw [sum_eq_zero fun π _ => ite_eq_right fun e => hc ⟨π, e⟩]
        by_contra h2
        exact hc (hX.exists_perm hδ (Ne.symm h2))
    obtain ⟨Y, hY, h1⟩ := h0
    exact hX.eq_of_column (comm_of_mem_BB hY) hδ (fun c => (h1 c).symm) ▸ hY

end WordTower

open WordTower

theorem isHom_iff_mem_BB_of_le {n M : ℕ} {R : Type*} [CommRing R] {q : Rˣ} (hM : M ≤ n) {X : Op R n M} :
    MathlibExt.HopfIntegral.IsHom (strandPow q n M).coaction (strandPow q n M).coaction X ↔ X ∈ BB n q M :=
  ⟨fun hX => Comm.mem_BB ((MathlibExt.HopfIntegral.Corep.isHom_iff _ _ _).1 hX) hM, isHom_of_mem_BB⟩

end QOU.AlgebraicSubstrate.OqMat
