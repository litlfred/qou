/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.FormFibre.Weights

/-!
# The linear maps of planar diagrams for a bilinear form

The weights of a diagram `n → m` are the coefficients of a linear map from the functions on words with `n` letters to the functions
on words with `m` letters (`rhoL`). The identity goes to the identity (`rho_id`). Composition is respected for a generator under a
diagram (`rho_U_left`), for a cap under a diagram (`rho_mul_Cap`) and for a cup over a diagram (`rho_Cup_mul`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.HeckeTemperleyLieb.FormFibre

open RTL RTL.Assoc TLRect
open TLRectFibre (ofCoeff coeff ofCoeff_apply coeff_ofCoeff ext_coeff coeff_comp coeff_smul coeff_id prod_split2 offI capD cupD
  partner_capD partner_cupD Cap_eq_capD prod_range_sh)

universe u

variable {K : Type u} [CommRing K] {ι : Type} [Fintype ι] [DecidableEq ι] [Inhabited ι] (E X : ι → ι → K)

/-- **ρ of a diagram as a linear map** `(K²)^{⊗n} → (K²)^{⊗m}`: the map whose coefficient at the
words `(x, y)` is the corpus weight `wt E X d x y` (a product of cap weights, cup weights and
Kronecker deltas, one per arc). -/
noncomputable def rhoL {n m : ℕ} (d : TLDiagram n m) :
    ((Fin n → ι) → K) →ₗ[K] ((Fin m → ι) → K) :=
  ofCoeff (wt E X d)

@[simp] theorem coeff_rhoL {n m : ℕ} (d : TLDiagram n m) (x : Fin m → ι)
    (y : Fin n → ι) : coeff (rhoL E X d) x y = wt E X d x y :=
  coeff_ofCoeff _ x y

/-! ## ρ of the identity and of `Uᵢ`; stacking `Uᵢ` under a diagram -/

theorem wordAt_of_lt {m : ℕ} (x : Fin m → ι) {p : ℕ} (hp : p < m) : wordAt x p = x ⟨p, hp⟩ := by
  simp [wordAt, hp]

theorem lab_of_lt {n m : ℕ} (x : Fin m → ι) (y : Fin n → ι) {p : ℕ} (hp : p < n) :
    lab x y p = wordAt y p := by simp [lab, hp]

theorem lab_of_ge {n m : ℕ} (x : Fin m → ι) (y : Fin n → ι) {p : ℕ} (hp : n ≤ p) :
    lab x y p = wordAt x (n + m - 1 - p) := by simp [lab, show ¬ p < n by omega]

/-- Two words agree iff they agree at every position. -/
theorem forall_wordAt_iff {n : ℕ} (x y : Fin n → ι) :
    (∀ p ∈ Finset.range n, wordAt y p = wordAt x p) ↔ x = y := by
  constructor
  · intro h; funext j
    have := h j.val (Finset.mem_range.mpr j.isLt)
    rwa [wordAt_of_lt y j.isLt, wordAt_of_lt x j.isLt, eq_comm] at this
  · rintro rfl p _; rfl

/-- The weights of the identity diagram: every arc is a through strand from bottom `p` to top `p`,
whose weight is the Kronecker delta. -/
theorem rho_id_apply (n : ℕ) (x y : Fin n → ι) :
    wt E X (TLDiagram.id n) x y = if x = y then 1 else 0 := by
  rw [rho_eq_Wt, Wt_congr E X (π' := fun p => n + n - 1 - p) (fun p hp => partner_id hp)]
  unfold Wt
  rw [Finset.prod_range_add]
  rw [Finset.prod_eq_one (s := Finset.range n) (f := fun k => if n + k < n + n - 1 - (n + k) then
    arcW E X n (lab x y) (n + k) (n + n - 1 - (n + k)) else 1) (fun k hk => if_neg (by
      have := Finset.mem_range.mp hk; omega)), mul_one]
  have hbot : ∀ p ∈ Finset.range n, (if p < n + n - 1 - p then
      arcW E X n (lab x y) p (n + n - 1 - p) else 1) = if wordAt y p = wordAt x p then 1 else 0 := by
    intro p hp
    have hp' := Finset.mem_range.mp hp
    rw [if_pos (by omega)]
    unfold arcW
    rw [if_neg (by omega), if_neg (by omega), lab_of_lt x y hp', lab_of_ge x y (by omega),
      show n + n - 1 - (n + n - 1 - p) = p by omega]
  rw [Finset.prod_congr rfl hbot, Finset.prod_boole]
  simp only [forall_wordAt_iff]

/-- **ρ of the identity diagram is the identity map.** -/
theorem rho_id (n : ℕ) : rhoL E X (TLDiagram.id n) = LinearMap.id :=
  ext_coeff fun x y => by rw [coeff_rhoL, rho_id_apply, coeff_id]




/-- **ρ of the generator `Uᵢ`**: the cap form on the bottom points `i, i+1`, the cup tensor on
the top points `i, i+1`, and the identity on every other strand. -/
theorem rho_Ugen {N i : ℕ} (h : i + 1 < N) (x y : Fin N → ι) :
    wt E X (TLRect.U N i h) x y = E (wordAt y i) (wordAt y (i + 1)) *
      X (wordAt x i) (wordAt x (i + 1)) *
      (if ∀ p ∈ offI N i, wordAt y p = wordAt x p then 1 else 0) := by
  rw [rho_eq_Wt, Wt_congr E X (π' := sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i
    (i + 1) i (i + 1)) (fun p hp => by unfold TLRect.U; exact partner_mkD hp)]
  unfold Wt
  rw [Finset.prod_range_add]
  have htop : ∏ k ∈ Finset.range N, (if N + k < sw4 (N + N) i (i + 1) (N + N - 2 - i + 1)
      (N + N - 2 - i) i (i + 1) i (i + 1) (N + k) then arcW E X N (lab x y) (N + k)
      (sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1) (N + k))
      else 1) = X (wordAt x i) (wordAt x (i + 1)) := by
    rw [Finset.prod_eq_single (N - 2 - i) (fun k hk hne => if_neg (by
        have := Finset.mem_range.mp hk; unfold sw4; split_ifs <;> omega))
        (fun hk => absurd (Finset.mem_range.mpr (by omega)) hk)]
    have hd : sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1)
        (N + (N - 2 - i)) = N + N - 2 - i + 1 := by unfold sw4; split_ifs <;> omega
    rw [hd, if_pos (by omega)]
    unfold arcW
    rw [if_neg (by omega), if_pos (by omega), lab_of_ge x y (by omega), lab_of_ge x y (by omega),
      show N + N - 1 - (N + N - 2 - i + 1) = i by omega,
      show N + N - 1 - (N + (N - 2 - i)) = i + 1 by omega]
  have hbot : ∏ p ∈ Finset.range N, (if p < sw4 (N + N) i (i + 1) (N + N - 2 - i + 1)
      (N + N - 2 - i) i (i + 1) i (i + 1) p then arcW E X N (lab x y) p
      (sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1) p)
      else 1) = E (wordAt y i) (wordAt y (i + 1)) *
        (if ∀ p ∈ offI N i, wordAt y p = wordAt x p then 1 else 0) := by
    rw [prod_split2 _ (show i < N by omega) h (by omega)]
    have ha : sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1) i =
        i + 1 := by unfold sw4; split_ifs <;> omega
    have hb : sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1)
        (i + 1) = i := by unfold sw4; split_ifs <;> omega
    rw [ha, hb, if_pos (by omega), if_neg (by omega), mul_one]
    have hcap : arcW E X N (lab x y) i (i + 1) = E (wordAt y i) (wordAt y (i + 1)) := by
      unfold arcW; rw [if_pos h, lab_of_lt x y (by omega), lab_of_lt x y h]
    rw [hcap]
    congr 1
    have hrest : ∀ p ∈ offI N i, (if p < sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i)
        i (i + 1) i (i + 1) p then arcW E X N (lab x y) p (sw4 (N + N) i (i + 1) (N + N - 2 - i + 1)
        (N + N - 2 - i) i (i + 1) i (i + 1) p) else 1) =
          if wordAt y p = wordAt x p then 1 else 0 := by
      intro p hp
      simp only [offI, Finset.mem_erase, Finset.mem_range] at hp
      have hs : sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1) p =
          N + N - 1 - p := by unfold sw4; split_ifs <;> omega
      rw [hs, if_pos (by omega)]
      unfold arcW
      rw [if_neg (by omega), if_neg (by omega), lab_of_lt x y hp.2.2, lab_of_ge x y (by omega),
        show N + N - 1 - (N + N - 1 - p) = p by omega]
    rw [Finset.prod_congr rfl hrest, Finset.prod_boole]
  rw [htop, hbot]
  ring

/-- The word `y` with the letters at `i`, `i + 1` replaced by `a`, `b`. -/
def xupd {N : ℕ} (y : Fin N → ι) (i : ℕ) (a b : ι) : Fin N → ι := fun j =>
  if j.val = i then a else if j.val = i + 1 then b else y j

theorem wordAt_xupd {N : ℕ} (y : Fin N → ι) (i : ℕ) (a b : ι) (hi : i + 1 < N) :
    wordAt (xupd y i a b) = upd (wordAt y) i a b := by
  funext p
  unfold upd
  by_cases hp : p < N
  · rw [wordAt_of_lt _ hp]; unfold xupd; simp only
    split_ifs <;> first | rfl | rw [wordAt_of_lt _ hp]
  · rw [if_neg (by omega), if_neg (by omega)]; simp [wordAt, hp]

/-- The sum over words agreeing with `y` off `i, i+1` is a sum over the two free letters. -/
theorem sum_agree {N i : ℕ} (hi : i + 1 < N) (y : Fin N → ι) (g : (Fin N → ι) → K) :
    ∑ x, (if ∀ p ∈ offI N i, wordAt y p = wordAt x p then g x else 0) =
      ∑ a, ∑ b, g (xupd y i a b) := by
  rw [← Finset.sum_filter, ← Fintype.sum_prod_type' (f := fun a b => g (xupd y i a b))]
  symm
  refine Finset.sum_nbij' (fun ab => xupd y i ab.1 ab.2) (fun x => (wordAt x i, wordAt x (i + 1)))
    ?_ ?_ ?_ ?_ ?_
  · intro ab _
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro p hp
    rw [wordAt_xupd y i _ _ hi]
    simp only [offI, Finset.mem_erase] at hp
    unfold upd; rw [if_neg hp.2.1, if_neg hp.1]
  · intro _ _; exact Finset.mem_univ _
  · intro ab _
    simp [wordAt_xupd y i _ _ hi, upd]
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    funext j
    show (if j.val = i then wordAt x i else if j.val = i + 1 then wordAt x (i + 1) else y j) = x j
    split_ifs with h1 h2
    · rw [wordAt_of_lt x (by omega)]; congr 1; exact Fin.ext h1.symm
    · rw [wordAt_of_lt x (by omega)]; congr 1; exact Fin.ext h2.symm
    · have := hx j.val (by simp [offI, h1, h2])
      rwa [wordAt_of_lt y j.isLt, wordAt_of_lt x j.isLt] at this
  · intro _ _; rfl

theorem lab_xupd {N m : ℕ} (z : Fin m → ι) (y : Fin N → ι) (i : ℕ) (a b : ι)
    (hi : i + 1 < N) : lab z (xupd y i a b) = upd (lab z y) i a b := by
  funext p
  unfold lab
  rw [wordAt_xupd y i a b hi]
  unfold upd
  by_cases hp : p < N
  · simp only [hp, if_true]
  · simp only [hp, if_false, if_neg (show p ≠ i by omega), if_neg (show p ≠ i + 1 by omega)]

/-- **Stacking `Uᵢ` under a diagram.** `ρ(d) ∘ ρ(Uᵢ) = δ^L ρ(e)` when `Uᵢ` followed by
`d` is `e` with `L` loops. Summing out the middle word leaves the two letters
under the cup of `Uᵢ` free (`sum_agree`); the weight identities `Wt_loop` (the cup meets a cap of
`d`: one loop) and `Wt_swap` (it does not: two arcs of `d` are joined by a zigzag) finish. -/
theorem rho_U_left (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0)
    (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) {δ : K} (hδ : ∑ a, ∑ b, X a b * E a b = δ)
    {N m i : ℕ} (h : i + 1 < N) (d : TLDiagram N m)
    {e : TLDiagram N m} {L : ℕ} (he : (TLRect.U N i h).comp d = some (e, L)) :
    rhoL E X d ∘ₗ rhoL E X (TLRect.U N i h) = δ ^ L • rhoL E X e := by
  refine ext_coeff fun z y => ?_
  rw [coeff_comp, coeff_smul]
  simp only [coeff_rhoL]
  have hsum : ∑ x, wt E X d z x * wt E X (TLRect.U N i h) x y =
      E (lab z y i) (lab z y (i + 1)) *
        ∑ a, ∑ b, X a b * Wt E X (N + m) N (partner d.w) (upd (lab z y) i a b) := by
    simp_rw [rho_Ugen E X h, mul_ite, mul_one, mul_zero]
    rw [sum_agree h y]
    rw [lab_of_lt z y (by omega), lab_of_lt z y h, Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [rho_eq_Wt, lab_xupd z y i a b h, wordAt_xupd y i a b h]
    have h1 : upd (wordAt y) i a b i = a := by simp [upd]
    have h2 : upd (wordAt y) i a b (i + 1) = b := by simp [upd]
    rw [h1, h2]
    ring
  rw [hsum]
  by_cases hc : partner d.w i = i + 1
  · rw [comp_U_left_loop d h hc] at he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj he)
    rw [Wt_loop E X hδ _ (isInvol_partner d) h (by omega) hc, rho_eq_Wt, pow_one]
  · obtain ⟨e', he', hp⟩ := comp_U_left d h hc
    rw [he'] at he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj he)
    rw [Wt_swap E X h1 h2 _ (isInvol_partner d) (nonCross_partner d) (by omega) h hc, rho_eq_Wt,
      pow_zero, one_mul]
    exact Wt_congr E X (fun p hp' => (hp p hp').symm) _
/-- The first `N` letters of a word on `N + 2` letters. -/
def restr {N : ℕ} (y : Fin (N + 2) → ι) : Fin N → ι := fun j => y ⟨j.val, by omega⟩

theorem lab_sh {N k : ℕ} (z : Fin k → ι) (y : Fin (N + 2) → ι) (r : ℕ) :
    lab z y (sh N r) = lab z (restr y) r := by
  unfold lab sh
  by_cases hr : r < N
  · simp only [hr, if_true, show r < N + 2 by omega]
    rw [wordAt_of_lt _ (by omega), wordAt_of_lt _ hr]; rfl
  · simp only [hr, if_false, show ¬ r + 2 < N + 2 by omega]
    congr 1; omega

/-- **ρ of `d ⊔ ∩`**: the cap form on the two new points times ρ of `d` on the old ones. The
matching is `d`'s, conjugated by the shift past the new pair, so the weights match factor by
factor. -/
theorem rho_capD {N k : ℕ} (D : TLDiagram N k) (z : Fin k → ι)
    (y : Fin (N + 2) → ι) :
    wt E X (capD D) z y = wt E X D z (restr y) * E (wordAt y N) (wordAt y (N + 1)) := by
  rw [rho_eq_Wt, rho_eq_Wt, Wt_congr E X (π' := addPi N (partner D.w)) (fun p hp => partner_capD D hp)]
  unfold Wt
  rw [prod_range_sh, addPi_n, addPi_n1, if_pos (by omega), if_neg (by omega), mul_one]
  have hN : arcW E X (N + 2) (lab z y) N (N + 1) = E (wordAt y N) (wordAt y (N + 1)) := by
    unfold arcW; rw [if_pos (by omega), lab_of_lt z y (by omega), lab_of_lt z y (by omega)]
  rw [hN, mul_comm]
  congr 1
  refine Finset.prod_congr rfl fun r _ => ?_
  rw [addPi_sh]
  simp only [sh_lt_sh]
  split_ifs with hlt
  · unfold arcW
    rw [lab_sh, lab_sh]
    have e1 : sh N (partner D.w r) < N + 2 ↔ partner D.w r < N := by unfold sh; split_ifs <;> omega
    have e2 : N + 2 ≤ sh N r ↔ N ≤ r := by unfold sh; split_ifs <;> omega
    simp only [e1, e2]
  · rfl

/-- **ρ of the cap** `N + 2 → N`: the cap form on the last two bottom points, the identity on the
others. -/
theorem rho_Cap (N : ℕ) (x : Fin N → ι) (y : Fin (N + 2) → ι) :
    wt E X (TLRect.Cap N) x y =
      (if x = restr y then 1 else 0) * E (wordAt y N) (wordAt y (N + 1)) := by
  rw [Cap_eq_capD, rho_capD, rho_id_apply]

/-- **Stacking a diagram on the cap**: `ρ(D) ∘ ρ(∩) = ρ(D ⊔ ∩)`. -/
theorem rho_mul_Cap {N k : ℕ} (D : TLDiagram N k) :
    rhoL E X D ∘ₗ rhoL E X (TLRect.Cap N) = rhoL E X (capD D) := by
  refine ext_coeff fun z y => ?_
  rw [coeff_comp]
  simp only [coeff_rhoL]
  rw [rho_capD]
  simp_rw [rho_Cap, ← mul_assoc, mul_ite, mul_one, mul_zero, ite_mul, zero_mul]
  rw [Finset.sum_ite_eq' Finset.univ (restr y), if_pos (Finset.mem_univ _)]

/-- The first letters of a word with two more letters, at the top. -/
theorem lab_sh_top {n m : ℕ} (x : Fin (m + 2) → ι) (y : Fin n → ι) (r : ℕ) (hr : r < n + m) :
    lab x y (sh n r) = lab (restr x) y r := by
  unfold lab sh
  by_cases h : r < n
  · simp only [h, if_true]
  · simp only [h, if_false, show ¬ r + 2 < n by omega]
    rw [show n + (m + 2) - 1 - (r + 2) = n + m - 1 - r by omega, wordAt_of_lt _ (by omega), wordAt_of_lt _ (by omega)]
    rfl

/-- The weight of a diagram with a cup added on the right at the top. -/
theorem rho_cupD {n m : ℕ} (D : TLDiagram n m) (x : Fin (m + 2) → ι) (y : Fin n → ι) :
    wt E X (cupD D) x y = wt E X D (restr x) y * X (wordAt x m) (wordAt x (m + 1)) := by
  rw [rho_eq_Wt, rho_eq_Wt, Wt_congr E X (π' := addPi n (partner D.w)) (fun p hp => partner_cupD D hp)]
  unfold Wt
  rw [show n + (m + 2) = n + 2 + m by omega, prod_range_sh, addPi_n, addPi_n1, if_pos (by omega), if_neg (by omega), mul_one]
  have hN : arcW E X n (lab x y) n (n + 1) = X (wordAt x m) (wordAt x (m + 1)) := by
    unfold arcW
    rw [if_neg (by omega), if_pos le_rfl, lab_of_ge x y (by omega), lab_of_ge x y (by omega),
      show n + (m + 2) - 1 - (n + 1) = m by omega, show n + (m + 2) - 1 - n = m + 1 by omega]
  rw [hN, mul_comm]
  congr 1
  refine Finset.prod_congr rfl fun r hr => ?_
  have hr' := Finset.mem_range.mp hr
  obtain ⟨-, -, hlt⟩ := pinv D (p := r) hr'
  rw [addPi_sh]
  simp only [sh_lt_sh]
  split_ifs with hlt'
  · unfold arcW
    rw [lab_sh_top x y r hr', lab_sh_top x y _ hlt]
    have e1 : sh n (partner D.w r) < n ↔ partner D.w r < n := by unfold sh; split_ifs <;> omega
    have e2 : n ≤ sh n r ↔ n ≤ r := by unfold sh; split_ifs <;> omega
    simp only [e1, e2]
  · rfl

theorem Cup_eq_cupD (m : ℕ) : TLRect.Cup m = cupD (TLDiagram.id m) :=
  (Prod.mk.inj (Option.some.inj ((TLRect.id_comp_diag (TLRect.Cup m)).symm.trans (TLRectFibre.comp_Cup (TLDiagram.id m))))).1

/-- **Stacking the cup on a diagram**: `ρ(∪) ∘ ρ(D) = ρ(D ⊔ ∪)`. -/
theorem rho_Cup_mul {n m : ℕ} (D : TLDiagram n m) : rhoL E X (TLRect.Cup m) ∘ₗ rhoL E X D = rhoL E X (cupD D) := by
  refine ext_coeff fun z y => ?_
  rw [coeff_comp]
  simp only [coeff_rhoL]
  rw [rho_cupD]
  simp_rw [Cup_eq_cupD, rho_cupD, rho_id_apply, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_ite_eq Finset.univ (restr z), if_pos (Finset.mem_univ _), mul_comm]

end QOU.HeckeTemperleyLieb.FormFibre
