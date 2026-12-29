import BraidKnotOctonion.SymmetricFunctions.Adjoint

/-!
# The Murnaghan–Nakayama rule as a determinant

Theorem 4.1 and Corollary 4.2 of Jing and Liu, over every commutative ring.

For partitions `μ ⊂ λ`, read the rows from the bottom to the top, `γ_j` boxes in `μ` and `δ_j` boxes in `λ`. The skew
diagram `λ/μ` contains no `2 × 2` block if and only if `δ_j ≤ γ_{j+1} + 1` for all `j` (`IsBroken`). A row `j` with a box is
connected to the row `j + 1` if and only if `δ_j = γ_{j+1} + 1` (`joined`). So the number of the connected components
`ξ_1, …, ξ_C` is the number of the rows with a box minus the number of the joined rows, and the number of the
joined rows is `∑ (r(ξ_i) − 1)`, where `r(ξ_i)` is the number of the rows of `ξ_i`.

-- Ref: [jing-liu-2021] N. Jing, N. Liu, *On irreducible characters of the Iwahori–Hecke algebra in type A*,
-- arXiv:2104.06067v1.
-/

set_option autoImplicit false

namespace QOU.SymmetricFunctions

open Finset QOU.Mathlib QOU.Mathlib.JacobiTrudi QOU.Mathlib.AlternantDiagram QOU.Mathlib.AlternantWalk
open QOU.Mathlib.Bialternant QOU.Mathlib.RSSYTSchur QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.BrokenRimHook

variable {R : Type*} [CommRing R] (t : R)

/-! ## The determinant form -/

theorem vol_rev {N : ℕ} (F : Fin N → Fin N → R) : vol (fun i j => F (Fin.rev i) (Fin.rev j)) = vol F := by
  have h1 := vol_perm (fun a j => F a (Fin.rev j)) Fin.revPerm
  have h2 := vol_perm (fun a j => F j a) (Fin.revPerm (n := N))
  have h3 : vol (fun a j => F a (Fin.rev j)) = ((Equiv.Perm.sign (Fin.revPerm (n := N)) : ℤ) : R) * vol F := by
    rw [← vol_transpose, ← vol_transpose F]; exact h2
  have h4 : vol (fun i j => F (Fin.rev i) (Fin.rev j)) =
      ((Equiv.Perm.sign (Fin.revPerm (n := N)) : ℤ) : R) * vol fun a j => F a (Fin.rev j) := h1
  rw [h4, h3, ← mul_assoc, ← Int.cast_mul, Int.units_coe_mul_self, Int.cast_one, one_mul]

/-- The matrix `M(λ/μ; t)`, rows and columns read from the top: `1` where `λ_i − i > μ_j − j`, `u = 1/(1 − t)`
where `λ_i − i = μ_j − j`, and `0` elsewhere. -/
def ribbon (u : R) (l : ℕ) (lam mu : YoungDiagram) (i j : Fin l) : R :=
  if (mu.rowLen j : ℤ) - (j : ℕ) < lam.rowLen i - (i : ℕ) then 1
    else if (lam.rowLen i : ℤ) - (i : ℕ) = mu.rowLen j - (j : ℕ) then u else 0

theorem cf_eq_vol_ribbon (u : R) (hu : (1 - t) * u = 1) (l : ℕ) (lam mu : YoungDiagram) :
    cf t l lam mu = (1 - t) ^ l * vol (ribbon u l lam mu) := by
  rw [cf, ← vol_rev, vol, vol, mul_sum]
  refine sum_congr rfl fun σ _ => ?_
  rw [mul_left_comm]
  congr 1
  have h1 : (1 - t) ^ l = ∏ _i : Fin l, (1 - t) := by simp
  rw [h1, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  have hi := i.2
  have hj := (σ i).2
  unfold freeW ribbon
  rw [expo_apply, expo_apply, Fin.val_rev, Fin.val_rev,
    show l - 1 - (l - ((i : ℕ) + 1)) = i by omega,
    show l - 1 - (l - (((σ i : Fin l) : ℕ) + 1)) = (σ i : Fin l) by omega, one_pow]
  split_ifs <;> first | omega | simp [hu]

/-- The coefficient vanishes unless `μ ⊂ λ`. -/
theorem le_of_cf_ne_zero {N : ℕ} {lam mu : YoungDiagram} (hm : mu.rowLen N = 0)
    (h : cf t N lam mu ≠ 0) : mu ≤ lam := by
  obtain ⟨σ, -, hσ⟩ := exists_ne_zero_of_sum_ne_zero h
  have h1 : ∀ a, expo N mu (σ a) ≤ expo N lam a := fun a => by
    by_contra hc
    exact hσ (mul_eq_zero_of_right _ (prod_eq_zero (mem_univ a) (if_pos (not_le.1 hc))))
  have h2 : ∀ a, expo N mu a ≤ expo N lam a := fun a => by
    obtain ⟨b, hb, hab⟩ : ∃ b ≤ a, a ≤ σ b := by
      by_contra hc
      push_neg at hc
      have h3 : (Iic a).image σ ⊆ Iio a := fun c hc' => by
        obtain ⟨b, hb, rfl⟩ := mem_image.1 hc'
        exact mem_Iio.2 (hc b (mem_Iic.1 hb))
      have h4 := card_le_card h3
      rw [card_image_of_injective _ σ.injective, Fin.card_Iic, Fin.card_Iio] at h4
      omega
    exact ((expo_strictMono N mu).monotone hab).trans
      ((h1 b).trans ((expo_strictMono N lam).monotone hb))
  intro c hc
  obtain ⟨i, j⟩ := c
  (try rw [YoungDiagram.mem_cells] at hc); (try rw [YoungDiagram.mem_cells])
  rw [YoungDiagram.mem_iff_lt_rowLen] at hc ⊢
  have hi : i < N := by
    by_contra h5
    rw [rowLen_eq_zero_of_le hm (not_lt.1 h5)] at hc
    omega
  have h6 := h2 ⟨N - 1 - i, by omega⟩
  rw [expo_apply, expo_apply] at h6
  simp only [show N - 1 - (N - 1 - i) = i by omega] at h6
  omega

/-- The diagrams `μ ⊂ λ` such that `λ/μ` has `k` boxes. -/
noncomputable def sub (lam : YoungDiagram) (k : ℕ) : Finset YoungDiagram :=
  (LittlewoodRichardson.subdiagrams lam).filter fun mu => mu.cells.card + k = lam.cells.card

theorem mem_sub {lam mu : YoungDiagram} {k : ℕ} :
    mu ∈ sub lam k ↔ mu ≤ lam ∧ mu.cells.card + k = lam.cells.card := by
  rw [sub, mem_filter, LittlewoodRichardson.mem_subdiagrams]

theorem rowLen_colLen (lam : YoungDiagram) : lam.rowLen (lam.colLen 0) = 0 := by
  by_contra h
  exact lt_irrefl _ (YoungDiagram.mem_iff_lt_colLen.1
    (YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h) : (lam.colLen 0, 0) ∈ lam))

theorem rowLen_mono {mu lam : YoungDiagram} (h : mu ≤ lam) (i : ℕ) : mu.rowLen i ≤ lam.rowLen i := by
  by_contra hc
  have h1 : (i, lam.rowLen i) ∈ mu := YoungDiagram.mem_iff_lt_rowLen.2 (not_le.1 hc)
  exact lt_irrefl _ (YoungDiagram.mem_iff_lt_rowLen.1 (h h1))

/-- The determinant form over every commutative ring; no element is inverted. -/
theorem qStar_schur_eq_sum (k : ℕ) (lam : YoungDiagram) :
    qStar t k (schur R lam) = ∑ mu ∈ sub lam k, cf t (lam.colLen 0) lam mu • schur R mu := by
  have hl := rowLen_colLen lam
  rcases lt_or_ge lam.cells.card k with h | h
  · rw [qStar_schur_of_lt t k lam h, sum_eq_zero fun mu hmu => ?_]
    have := (mem_sub.1 hmu).2
    omega
  · rw [qStar_schur t k (lam.cells.card - k) _ lam hl (Nat.sub_add_cancel h)]
    symm
    refine sum_bij_ne_zero (fun mu hmu _ => ⟨mu, by have := (mem_sub.1 hmu).2; omega⟩)
      (fun _ _ _ => mem_univ _) (fun _ _ _ _ _ _ e => congrArg Subtype.val e) ?_ ?_
    · rintro ⟨mu, hmu⟩ _ h0
      simp only at h0
      split_ifs at h0 with h1
      · refine ⟨mu, mem_sub.2 ⟨le_of_cf_ne_zero t h1 fun h2 => h0 (by rw [h2, zero_smul]), by omega⟩, h0, rfl⟩
      · exact absurd rfl h0
    · intro mu hmu _
      rw [if_pos (Nat.le_zero.1 ((rowLen_mono (mem_sub.1 hmu).1 _).trans hl.le))]

/-- **Jing and Liu 2021, Theorem 4.1.** Let `A` be the adjoint, for the form with orthonormal Schur functions, of
the multiplication by `q_k(t)`. For a partition `λ` with `l` rows

`A s_λ = ∑_μ (1 − t)^l det M(λ/μ; t) s_μ`,

where `μ` runs over the partitions `μ ⊂ λ` with `|λ/μ| = k`, and `M(λ/μ; t)` is the `l × l` matrix with the entry
`1` where `λ_i − i > μ_j − j`, `1/(1 − t)` where `λ_i − i = μ_j − j`, and `0` elsewhere. Here `t` is an element
of a commutative ring such that `1 − t` is a unit with the inverse `u`; `qStar_schur_eq_sum` is the form without
an inverse, for all `t`.

Cited result: arxiv-2104.06067v1#theorem:4.1 -/
theorem jing_liu_theorem_4_1 (u : R) (hu : (1 - t) * u = 1) (k : ℕ) (A : Sym R →ₗ[R] Sym R)
    (hA : ∀ f g, hall R (Q t k * f) g = hall R f (A g)) (lam : YoungDiagram) :
    A (schur R lam) = ∑ mu ∈ sub lam k,
      ((1 - t) ^ lam.colLen 0 * vol (ribbon u (lam.colLen 0) lam mu)) • schur R mu := by
  rw [eq_qStar t k A hA, qStar_schur_eq_sum]
  exact sum_congr rfl fun mu _ => by rw [cf_eq_vol_ribbon t u hu]

/-! ## Broken border strips -/

/-- The rows of a diagram, from the bottom to the top. -/
def bot (N : ℕ) (ν : YoungDiagram) (j : Fin N) : ℤ := (seq N ν j : ℤ)

theorem bot_monotone (N : ℕ) (ν : YoungDiagram) : Monotone (bot N ν) := fun _ _ h =>
  Int.ofNat_le.2 (seq_monotone N ν h)

theorem coord_bot (N : ℕ) (ν : YoungDiagram) : coord 0 (bot N ν) = expo N ν := by
  funext j
  rw [coord, bot, sub_zero, Int.toNat_natCast]
  rfl

theorem sum_bot (N : ℕ) (ν : YoungDiagram) (h : ν.rowLen N = 0) :
    ∑ j, bot N ν j = (ν.cells.card : ℤ) := by
  have h1 := sum_expo N ν h
  have h2 : ∑ j, expo N ν j = ∑ j, seq N ν j + ∑ j : Fin N, (j : ℕ) := by
    rw [← sum_add_distrib]; rfl
  have h3 : ∑ j, seq N ν j = ν.cells.card := by omega
  rw [← h3]; push_cast; rfl

instance decidableBroken {N : ℕ} (γ δ : Fin N → ℤ) : Decidable (IsBroken γ δ) := by
  unfold IsBroken; infer_instance

/-- The coefficient: `λ/μ` must contain no `2 × 2` block. -/
theorem cf_eq (N k : ℕ) (lam mu : YoungDiagram) (hl : lam.rowLen N = 0) (hm : mu.rowLen N = 0)
    (hk : lam.cells.card = mu.cells.card + (k + 1)) :
    cf t N lam mu = if IsBroken (bot N mu) (bot N lam) then
      (1 - t) ^ ((rows (bot N mu) (bot N lam)).card - (joined (bot N mu) (bot N lam)).card) *
        (-t) ^ (joined (bot N mu) (bot N lam)).card else 0 := by
  let P := MvPolynomial (Fin N) R
  let x : Fin N → P := MvPolynomial.X
  have he : ∀ ν : YoungDiagram, ∀ j, 0 ≤ bot N ν j := fun ν j => Int.natCast_nonneg _
  have h1 := ev_Q_mul_alt t x (k + 1) mu hm
  rw [ev_Q, ← sub_mul_ramPoly, ← coord_bot,
    sub_mul_ramPoly_mul_alt 1 (algebraMap R P t) x (he mu) (bot_monotone N mu) k] at h1
  have h2 := congrArg (fun p : MvPolynomial _ _ => p.coeff (Finsupp.equivFunOnFinite.symm (expo N lam))) h1
  have h3 : ∀ δ ∈ hooks (bot N mu) (k + 1), 
      (weight 1 (algebraMap R P t) (bot N mu) δ * alt x (coord 0 δ)).coeff (Finsupp.equivFunOnFinite.symm (expo N lam)) =
        if δ = bot N lam then weight 1 t (bot N mu) δ else 0 := fun δ hδ => by
    obtain ⟨h4, h5, h6⟩ := mem_hooks.1 hδ
    have h7 : ∀ j, 0 ≤ δ j := fun j => (he mu j).trans (h5.1 j)
    rw [← map_one (algebraMap R P), map_weight, MvPolynomial.algebraMap_eq, MvPolynomial.coeff_C_mul,
      coeff_alt _ _ (coord_strictMono h7 h4) (expo_strictMono N lam), mul_ite, mul_one, mul_zero]
    refine if_congr ⟨fun h8 => ?_, fun h8 => by rw [h8, coord_bot]⟩ rfl rfl
    funext j
    have h9 := coord_eq h7 j
    have h10 := coord_eq (he lam) j
    rw [h8] at h9
    rw [coord_bot] at h10
    omega
  rw [← map_one (algebraMap R P), ← map_sub, MvPolynomial.algebraMap_eq, MvPolynomial.coeff_C_mul,
    MvPolynomial.coeff_sum, MvPolynomial.coeff_sum] at h2
  have h4 : ∀ L : {L : YoungDiagram // L.cells.card = mu.cells.card + (k + 1)},
      (MvPolynomial.C (cf t N L.1 mu) * altOf x L.1).coeff (Finsupp.equivFunOnFinite.symm (expo N lam)) = if L.1 = lam then cf t N L.1 mu else 0 := fun L => by
    rw [MvPolynomial.coeff_C_mul, coeff_altOf N _ lam hl, mul_ite, mul_one, mul_zero]
  have h5 : ∑ L : {L : YoungDiagram // L.cells.card = mu.cells.card + (k + 1)},
      (if L.1 = lam then cf t N L.1 mu else 0) = cf t N lam mu := by
    rw [sum_eq_single ⟨lam, hk⟩ (fun L _ hL => if_neg fun e => hL (Subtype.ext e)) (by simp), if_pos rfl]
  have h6 : (1 - t) * ∑ δ ∈ hooks (bot N mu) (k + 1),
      (if δ = bot N lam then weight 1 t (bot N mu) δ else 0) = cf t N lam mu := by
    rw [← h5, ← sum_congr rfl fun L _ => h4 L]
    refine Eq.trans ?_ h2
    congr 1
    exact sum_congr rfl fun δ hδ => (h3 δ hδ).symm
  rw [← h6, sum_ite_eq']
  have hsum : ∑ j, (bot N lam j - bot N mu j) = ((k + 1 : ℕ) : ℤ) := by
    rw [sum_sub_distrib, sum_bot N lam hl, sum_bot N mu hm, hk]; push_cast; ring
  by_cases hb : IsBroken (bot N mu) (bot N lam)
  · rw [if_pos (mem_hooks.2 ⟨bot_monotone N lam, hb, hsum⟩), if_pos hb]
    have hne : (rows (bot N mu) (bot N lam)).Nonempty := by
      by_contra h0
      have h1 : ∑ j, (bot N lam j - bot N mu j) = 0 := sum_eq_zero fun j _ => by
        have h2 : ¬ bot N mu j < bot N lam j := fun h4 => h0 ⟨j, mem_filter.mpr ⟨mem_univ _, h4⟩⟩
        have := hb.1 j
        omega
      omega
    have hJ := card_joined_lt (bot_monotone N mu) (bot_monotone N lam) hne
    obtain ⟨m, hm⟩ : ∃ m, (rows (bot N mu) (bot N lam)).card - (joined (bot N mu) (bot N lam)).card = m + 1 :=
      ⟨_, (Nat.sub_add_cancel (by omega)).symm⟩
    rw [weight, hm, Nat.add_sub_cancel, one_pow, mul_one, pow_succ]
    ring
  · rw [if_neg fun h => hb (mem_hooks.1 h).2.1, if_neg hb, mul_zero]

/-- **Jing and Liu 2021, Corollary 4.2.** Let `A` be the adjoint of the multiplication by `q_k(t)`, `k ≥ 1`. Then

`A s_λ = ∑_μ (1 − t)^C ∏_{i=1}^{C} (−t)^{r(ξ_i) − 1} s_μ`,

where `μ` runs over the partitions `μ ⊂ λ` such that `λ/μ` has `k` boxes and no `2 × 2` block, and `ξ_1, …, ξ_C` are the
connected components of `λ/μ`. With the sets of the rows with a box and of the joined rows,
`C = #rows − #joined` and `∑ (r(ξ_i) − 1) = #joined`; see the head of the file. This holds for every `t` in every
commutative ring.

Cited result: arxiv-2104.06067v1#corollary:4.2 -/
theorem jing_liu_corollary_4_2 (k : ℕ) (hk : 0 < k) (A : Sym R →ₗ[R] Sym R)
    (hA : ∀ f g, hall R (Q t k * f) g = hall R f (A g)) (lam : YoungDiagram) :
    A (schur R lam) = ∑ mu ∈ (sub lam k).filter fun mu =>
        IsBroken (bot (lam.colLen 0) mu) (bot (lam.colLen 0) lam),
      ((1 - t) ^ ((rows (bot (lam.colLen 0) mu) (bot (lam.colLen 0) lam)).card -
          (joined (bot (lam.colLen 0) mu) (bot (lam.colLen 0) lam)).card) *
        (-t) ^ (joined (bot (lam.colLen 0) mu) (bot (lam.colLen 0) lam)).card) • schur R mu := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  rw [eq_qStar t _ A hA, qStar_schur_eq_sum, sum_filter]
  refine sum_congr rfl fun mu hmu => ?_
  obtain ⟨h1, h2⟩ := mem_sub.1 hmu
  have hl := rowLen_colLen lam
  rw [cf_eq t _ k lam mu hl (Nat.le_zero.1 ((rowLen_mono h1 _).trans hl.le)) h2.symm]
  split_ifs
  · rfl
  · rw [zero_smul]

end QOU.SymmetricFunctions
