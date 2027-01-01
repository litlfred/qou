import CompactQuantumMetrics.OqSLEndomorphisms

/-!
# Divided powers of the raising operators, over every commutative ring

* `dp q a b`, for letters `a + 1 = b`: a family of operators on functions on `ℕ` with the relations of `O_q(SL_n)`. The part of
  degree `r` of a product of its entries changes `r` letters `b` to `a`, with a unit as coefficient. So `rais q a b r` is the
  divided power of degree `r` of the raising operator, up to units, and no division occurs.
* `Lattice N c`: after each letter of `c`, added to the content `N`, no letter occurs more often than the one before it.
* `eq_zero_of_lattice`: a vector that is killed by all divided powers of positive degree is zero if its coefficients at the
  lattice words are zero. More generally this holds for vectors killed above the strings of a content `N`.

The proof splits off the first letter: if `v = ∑ e_j ⊗ v_j` and `v_i = 0` for `i < j`, then `v_j` satisfies the hypothesis for the
content `N + j`. For two letters this is the argument with ballot words in `HeckeTemperleyLieb/TiltingTemperleyLieb`.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function

variable {n M : ℕ} {R : Type*} [CommRing R]

/-! ### Counting letters -/

/-- The number of letters `x` among the first `t` letters of `c`. -/
def cnt (c : W n M) (t : ℕ) (x : Fin n) : ℕ := #{s : Fin M | (s : ℕ) < t ∧ c s = x}

theorem cnt_zero (c : W n M) (x : Fin n) : cnt c 0 x = 0 := by simp [cnt]

theorem cnt_con (j : Fin n) (c : W n M) (t : ℕ) (x : Fin n) :
    cnt (con j c) (t + 1) x = (if j = x then 1 else 0) + cnt c t x := by
  rw [cnt, Fin.card_filter_univ_succ]
  simp only [Fin.val_zero, Nat.succ_pos, true_and, Fin.val_succ, Nat.succ_lt_succ_iff]
  by_cases h : j = x
  · rw [ite_eq_left (show con j c 0 = x from h), ite_eq_left h, add_comm]; rfl
  · rw [ite_eq_right (show ¬con j c 0 = x from h), ite_eq_right h, zero_add]; rfl

theorem cnt_succ (c : W n M) (t : Fin M) (x : Fin n) : cnt c (t + 1) x = cnt c t x + if c t = x then 1 else 0 := by
  have h : ({s : Fin M | (s : ℕ) < t + 1 ∧ c s = x} : Finset (Fin M)) =
      ({s : Fin M | (s : ℕ) < t ∧ c s = x} : Finset (Fin M)) ∪ if c t = x then {t} else ∅ := by
    ext s
    split_ifs with h <;> simp only [mem_filter, mem_univ, true_and, mem_union, mem_singleton, notMem_empty, or_false]
    · constructor
      · rintro ⟨h1, h2⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 h1 with h3 | h3
        · exact Or.inl ⟨h3, h2⟩
        · exact Or.inr (Fin.ext h3)
      · rintro (⟨h1, h2⟩ | rfl)
        · exact ⟨by omega, h2⟩
        · exact ⟨by omega, h⟩
    · constructor
      · rintro ⟨h1, h2⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 h1 with h3 | h3
        · exact ⟨h3, h2⟩
        · exact absurd (Fin.ext h3 ▸ h2) h
      · exact fun h1 => ⟨by omega, h1.2⟩
  rw [cnt, h, card_union_of_disjoint]
  · split_ifs <;> simp [cnt]
  · split_ifs
    · simp
    · simp

/-- A word is a lattice word over the content `N` if, after each letter, no letter has occurred more often than the letter before
it in the alphabet. -/
def Lattice (N : Fin n → ℕ) (c : W n M) : Prop :=
  ∀ (t : ℕ) (x y : Fin n), (x : ℕ) + 1 = y → N y + cnt c t y ≤ N x + cnt c t x

theorem Lattice.con {N : Fin n → ℕ} (hN : ∀ x y : Fin n, (x : ℕ) + 1 = y → N y ≤ N x) {j : Fin n} {c : W n M}
    (h : Lattice (fun x => N x + if j = x then 1 else 0) c) : Lattice N (con j c) := by
  intro t x y hxy
  cases t with
  | zero => simpa only [cnt_zero, add_zero] using hN x y hxy
  | succ t => have h1 := h t x y hxy; simp only [cnt_con]; dsimp only at h1; omega

/-! ### The divided powers -/

section Power

variable (q : Rˣ)

/-- Functions on `ℕ`, multiplied by the powers of a unit. -/
def pw : Rˣ →* Module.End R (ℕ → R) where
  toFun u := { toFun := fun f m => (u : R) ^ m * f m, map_add' := fun _ _ => funext fun _ => mul_add _ _ _,
                map_smul' := fun _ _ => funext fun _ => mul_left_comm _ _ _ }
  map_one' := LinearMap.ext fun f => funext fun m => by simp
  map_mul' u v := LinearMap.ext fun f => funext fun m => by
    change ((u * v : Rˣ) : R) ^ m * f m = (u : R) ^ m * ((v : R) ^ m * f m)
    rw [Units.val_mul, mul_pow, mul_assoc]

theorem pw_apply (u : Rˣ) (f : ℕ → R) (m : ℕ) : pw u f m = (u : R) ^ m * f m := rfl

/-- The shift. -/
def sh : Module.End R (ℕ → R) where
  toFun f m := if m = 0 then 0 else f (m - 1)
  map_add' f g := funext fun m => by by_cases h : m = 0 <;> simp [h]
  map_smul' r f := funext fun m => by by_cases h : m = 0 <;> simp [h]

theorem sh_apply (f : ℕ → R) (m : ℕ) : sh f m = if m = 0 then 0 else f (m - 1) := rfl

/-- The family whose degree `r` part changes `r` letters `b` to `a`. -/
def dp (a b i j : Fin n) : Module.End R (ℕ → R) := if i = j then pw (tor q a b i) else if i = a ∧ j = b then sh else 0

theorem isFRT_dp {a b : Fin n} (h : (a : ℕ) + 1 = b) : IsFRT (R := R) (q := q) (dp q a b) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hab : a < b := by rw [Fin.lt_def]; omega
  have hadj : ∀ c : Fin n, ¬ (a < c ∧ c < b) := by intro c; simp only [Fin.lt_def]; omega
  have ha : tor q a b a = q := by simp [tor, hab]
  have hb : tor q a b b = q⁻¹ := by simp [tor, hab, hab.ne']
  have ho : ∀ c, c ≠ a → c ≠ b → tor q a b c = 1 := fun c h1 h2 => by simp [tor, h1, h2]
  have h1 : pw q * sh = (q : R) • (sh * pw q) := LinearMap.ext fun f => funext fun m => by
    change (q : R) ^ m * sh f m = (q : R) * sh (pw q f) m
    rw [sh_apply, sh_apply]
    cases m with
    | zero => simp
    | succ m => simp only [Nat.succ_ne_zero, ite_false, Nat.add_sub_cancel, pw_apply]; ring
  have h2 : sh * pw q⁻¹ = (q : R) • (pw q⁻¹ * sh) := LinearMap.ext fun f => funext fun m => by
    change sh (pw q⁻¹ f) m = (q : R) * (((q⁻¹ : Rˣ) : R) ^ m * sh f m)
    rw [sh_apply, sh_apply]
    cases m with
    | zero => simp
    | succ m =>
      simp only [Nat.succ_ne_zero, ite_false, Nat.add_sub_cancel, pw_apply]
      rw [pow_succ]
      linear_combination (-((q⁻¹ : Rˣ) : R) ^ m * f m) * hq
  have h3 : ∀ u v : Rˣ, pw u * pw v = pw v * pw u := fun u v => by rw [← map_mul, ← map_mul, mul_comm]
  constructor
  · intro i j l hjl
    simp only [dp]
    by_cases hij : i = j
    · subst hij
      have hil : i ≠ l := hjl.ne
      by_cases hh : i = a ∧ l = b
      · obtain ⟨rfl, rfl⟩ := hh
        simp only [hil, ite_true, ite_false, and_self, ha, h1]
      · simp [hil, hh]
    · by_cases hh : i = a ∧ j = b
      · obtain ⟨rfl, rfl⟩ := hh
        have h4 : i ≠ l := (hab.trans hjl).ne
        simp [hij, h4, hjl.ne']
      · simp [hij, hh]
  · intro i k j hik
    simp only [dp]
    by_cases hkj : k = j
    · subst hkj
      have hik' : i ≠ k := hik.ne
      by_cases hh : i = a ∧ k = b
      · obtain ⟨rfl, rfl⟩ := hh
        simp only [hik', ite_true, ite_false, and_self, hb, h2]
      · simp [hik', hh]
    · by_cases hh : k = a ∧ j = b
      · obtain ⟨rfl, rfl⟩ := hh
        have h4 : i ≠ j := (hik.trans hab).ne
        simp [hkj, h4, hik.ne]
      · simp [hkj, hh]
  · intro i k j l hik hlj
    simp only [dp]
    by_cases hij : i = j <;> by_cases hkl : k = l
    · simp only [hij, hkl, ite_true, h3]
    · have h4 : ¬(k = a ∧ l = b) := by rintro ⟨rfl, rfl⟩; exact lt_asymm (hik.trans hab) (hij ▸ hlj)
      simp [hkl, h4]
    · have h4 : ¬(i = a ∧ j = b) ∨ (i = a ∧ j = b) := by tauto
      rcases h4 with h4 | ⟨rfl, rfl⟩
      · simp [hij, h4]
      · exact absurd ⟨hik, hkl ▸ hlj⟩ (hadj k)
    · by_cases h4 : i = a ∧ j = b
      · have h5 : ¬(k = a ∧ l = b) := fun h => hik.ne (h4.1.trans h.1.symm)
        simp [hkl, h5]
      · simp [hij, h4]
  · intro i k j l hik hjl
    have h6 : dp q a b k j = 0 ∨ (k = j ∧ dp q a b i l = 0) ∨ dp q a b i l = 0 := by
      by_cases hkj : k = j
      · subst hkj
        right; right
        have h7 : ¬(i = a ∧ l = b) := by rintro ⟨rfl, rfl⟩; exact hadj k ⟨hik, hjl⟩
        simp [dp, (hik.trans hjl).ne, h7]
      · by_cases h7 : k = a ∧ j = b
        · obtain ⟨rfl, rfl⟩ := h7
          right; right
          have h8 : ¬(i = k ∧ l = j) := fun h => hik.ne h.1
          simp [dp, (hik.trans (hab.trans hjl)).ne, h8]
        · left; simp [dp, hkj, h7]
    have h7 : dp q a b i l * dp q a b k j = 0 := by
      rcases h6 with h | ⟨-, h⟩ | h <;> simp [h]
    rw [h7, smul_zero, add_zero]
    simp only [dp]
    by_cases hij : i = j <;> by_cases hkl : k = l
    · simp only [hij, hkl, ite_true, h3]
    · by_cases h4 : k = a ∧ l = b
      · obtain ⟨rfl, rfl⟩ := h4
        rw [ho i hik.ne (hik.trans hab).ne]
        simp [hij]
      · simp [hkl, h4]
    · by_cases h4 : i = a ∧ j = b
      · obtain ⟨rfl, rfl⟩ := h4
        rw [ho k hik.ne' (hkl ▸ hjl.ne')]
        simp [hkl]
      · simp [hij, h4]
    · by_cases h4 : i = a ∧ j = b
      · have h5 : ¬(k = a ∧ l = b) := fun h => hik.ne (h4.1.trans h.1.symm)
        simp [hkl, h5]
      · simp [hij, h4]

theorem det_dp {a b : Fin n} (h : (a : ℕ) + 1 = b) : minor q (dp q a b) univ univ = 1 := by
  have hab : a < b := by rw [Fin.lt_def]; omega
  rw [det_eq_sum_perm, Finset.sum_eq_single 1]
  · have h3 : inversions (1 : Equiv.Perm (Fin n)) = 0 := by
      rw [inversions, Finset.card_eq_zero]
      exact Finset.filter_eq_empty_iff.2 fun _ _ h => absurd h.1 (not_lt_of_gt h.2)
    have h4 : (fun i : Fin n => dp q a b i ((1 : Equiv.Perm (Fin n)) i)) = fun i => pw (tor q a b i) := funext fun i => by
      simp [dp]
    have h5 : ∏ i, tor q a b i = 1 := Units.ext (by rw [Units.coe_prod, prod_tor q hab.ne, Units.val_one])
    rw [h3, pow_zero, one_smul, h4]
    change (List.ofFn (pw ∘ fun i => tor q a b i)).prod = 1
    rw [← List.map_ofFn, ← map_list_prod, List.prod_ofFn, h5, map_one]
  · intro σ _ hσ
    have h6 : ∃ i, σ i < i := by
      by_contra hc
      push Not at hc
      refine hσ (Equiv.ext fun i => ?_)
      have key : ∀ m : ℕ, ∀ i : Fin n, n - i ≤ m → σ i = i := by
        intro m
        induction m with
        | zero => intro i hi; have := i.2; omega
        | succ m ih =>
          intro i hi
          by_contra hne
          have h7 : i < σ i := lt_of_le_of_ne (hc i) (Ne.symm hne)
          exact hne (σ.injective (ih (σ i) (by rw [Fin.lt_def] at h7; have := (σ i).2; omega)))
      exact key _ i le_rfl
    obtain ⟨i, hi⟩ := h6
    rw [List.prod_eq_zero, smul_zero]
    refine (List.mem_ofFn' _ _).2 ⟨i, ?_⟩
    have h8 : ¬(i = a ∧ σ i = b) := by rintro ⟨rfl, h9⟩; exact lt_asymm hab (h9 ▸ hi)
    simp [dp, hi.ne', h8]
  · exact fun h => absurd (mem_univ _) h

/-- The part of degree `r`: the coefficient at `r` of the image of `δ₀`. -/
def deg (r : ℕ) : Module.End R (ℕ → R) →ₗ[R] R where
  toFun f := f (Pi.single 0 1) r
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem deg_one (r : ℕ) : deg r (1 : Module.End R (ℕ → R)) = if r = 0 then 1 else 0 := by
  change (Pi.single 0 1 : ℕ → R) r = _
  rw [Pi.single_apply]

theorem deg_pw_mul (r : ℕ) (u : Rˣ) (f : Module.End R (ℕ → R)) : deg r (pw u * f) = (u : R) ^ r * deg r f := rfl

theorem deg_sh_mul (r : ℕ) (f : Module.End R (ℕ → R)) : deg r (sh * f) = if r = 0 then 0 else deg (r - 1) f := rfl

/-- The weight of a word. -/
def wgt (c : W n M) : ℕ := ∑ k, (c k : ℕ)

theorem wgt_con (i : Fin n) (c : W n M) : wgt (con i c) = i + wgt c := Fin.sum_univ_succ _

theorem wgt_of_deg_ne_zero {a b : Fin n} (h : (a : ℕ) + 1 = b) : ∀ {M : ℕ} (c d : W n M) (r : ℕ),
    deg r (strands (dp q a b) c d) ≠ 0 → wgt c + r = wgt d
  | 0, c, d, r, hr => by
    rw [strands_zero, deg_one] at hr
    have : r = 0 := by by_contra h; exact hr (ite_eq_right h)
    rw [Subsingleton.elim c d, this, add_zero]
  | M + 1, c, d, r, hr => by
    revert c d
    refine forall_con.2 fun i c => forall_con.2 fun j d => fun hr => ?_
    rw [strands_con, dp] at hr
    rw [wgt_con, wgt_con]
    split_ifs at hr with h1 h2
    · rw [deg_pw_mul] at hr
      have := wgt_of_deg_ne_zero h c d r (right_ne_zero_of_mul hr)
      rw [h1]; omega
    · rw [deg_sh_mul] at hr
      split_ifs at hr with h3
      · exact absurd rfl hr
      · have := wgt_of_deg_ne_zero h c d (r - 1) hr
        rw [h2.1, h2.2]; omega
    · rw [zero_mul, map_zero] at hr; exact absurd rfl hr

/-- The divided power of degree `r` of the operator that raises `b` to `a`. -/
def rais (a b : Fin n) (r : ℕ) (v : W n M → R) (c : W n M) : R := ∑ d, v d * deg r (strands (dp q a b) c d)

theorem rais_con {a b : Fin n} (hab : a ≠ b) (r : ℕ) (v : W n (M + 1) → R) (j : Fin n) (c : W n M) : rais q a b r v (con j c) =
    (tor q a b j : R) ^ r * rais q a b r (fun d => v (con j d)) c +
      if j = a ∧ r ≠ 0 then rais q a b (r - 1) (fun d => v (con b d)) c else 0 := by
  have h1 : ∀ i, ∑ d, v (con i d) * deg r (strands (dp q a b) (con j c) (con i d)) =
      (if j = i then (tor q a b j : R) ^ r * rais q a b r (fun d => v (con j d)) c else 0) +
        if i = b then (if j = a ∧ r ≠ 0 then rais q a b (r - 1) (fun d => v (con b d)) c else 0) else 0 := fun i => by
    simp only [strands_con, dp]
    by_cases h2 : j = i
    · subst h2
      have h3 : ¬(j = b ∧ j = a) := fun h => hab (h.2.symm.trans h.1)
      simp only [ite_true, deg_pw_mul, rais, mul_sum]
      have h4 : (if j = b then (if j = a ∧ r ≠ 0 then ∑ d, v (con b d) * deg (r - 1) (strands (dp q a b) c d) else 0) else 0) = 0 := by
        split_ifs with h5 h6
        · exact absurd ⟨h5, h6.1⟩ h3
        · rfl
        · rfl
      rw [h4, add_zero]
      exact sum_congr rfl fun _ _ => mul_left_comm _ _ _
    · simp only [h2, ite_false, zero_add]
      by_cases h3 : j = a ∧ i = b
      · obtain ⟨rfl, rfl⟩ := h3
        by_cases h4 : r = 0
        · simp [h4, deg_sh_mul]
        · simp [h4, deg_sh_mul, rais]
      · have h4 : ¬(i = b ∧ j = a) := fun h => h3 h.symm
        simp only [h3, ite_false, zero_mul, map_zero, mul_zero, sum_const_zero]
        split_ifs with h5 h6
        · exact absurd ⟨h5, h6.1⟩ h4
        · rfl
        · rfl
  rw [rais, sum_con, sum_congr rfl fun i _ => h1 i, sum_add_distrib, sum_ite_eq, sum_ite_eq', ite_eq_left (mem_univ _),
    ite_eq_left (mem_univ _)]

theorem rais_zero_con {a b : Fin n} (hab : a ≠ b) (v : W n (M + 1) → R) (j : Fin n) (c : W n M) :
    rais q a b 0 v (con j c) = rais q a b 0 (fun d => v (con j d)) c := by
  rw [rais_con q hab]; simp

theorem rais_zero {a b : Fin n} (hab : a ≠ b) : ∀ {M : ℕ} (v : W n M → R) (c : W n M), rais q a b 0 v c = v c
  | 0, v, c => by
    rw [rais, Fintype.sum_subsingleton _ c, strands_zero, deg_one, ite_eq_left rfl, mul_one]
  | M + 1, v, c => by
    revert c
    refine forall_con.2 fun j c => ?_
    rw [rais_zero_con q hab, rais_zero hab]

theorem rais_zero_right (a b : Fin n) (r : ℕ) (c : W n M) : rais q a b r (fun _ => 0) c = 0 := by simp [rais]

/-- **A vector on which all divided powers vanish above the strings of the content `N` is zero if its coefficients at the lattice
words over `N` are.** -/
theorem eq_zero_of_lattice : ∀ {M : ℕ} (N : Fin n → ℕ) (v : W n M → R),
    (∀ a b : Fin n, (a : ℕ) + 1 = b → ∀ r, N a < r + N b → ∀ c, rais q a b r v c = 0) → (∀ c, Lattice N c → v c = 0) → ∀ c, v c = 0
  | M, N, v, hv, h0 => by
    have hne : ∀ {a b : Fin n}, (a : ℕ) + 1 = b → a ≠ b := by rintro a b h rfl; omega
    by_cases hN : ∀ x y : Fin n, (x : ℕ) + 1 = y → N y ≤ N x
    swap
    · push Not at hN
      obtain ⟨x, y, hxy, hlt⟩ := hN
      intro c
      rw [← rais_zero q (hne hxy) v c]
      exact hv x y hxy 0 (by omega) c
    cases M with
    | zero =>
      refine fun c => h0 c fun t x y hxy => ?_
      have h1 : ∀ x, cnt c t x = 0 := fun x => by rw [cnt, card_eq_zero]; exact Subsingleton.elim _ _
      rw [h1, h1]; exact hN x y hxy
    | succ M =>
      have key : ∀ (m : ℕ) (j : Fin n), (j : ℕ) ≤ m → ∀ c, v (con j c) = 0 := by
        intro m
        induction m using Nat.strong_induction_on with
        | _ m ihm =>
          intro j hj
          refine eq_zero_of_lattice (fun x => N x + if j = x then 1 else 0) (fun d => v (con j d)) ?_
            fun c hc => h0 _ (Lattice.con hN hc)
          intro a b hab r hr c
          have hu : ∀ i, IsUnit ((tor q a b i : R) ^ r) := fun i => (Units.isUnit _).pow r
          by_cases hja : j = a
          · subst hja
            have hjb : j ≠ b := hne hab
            simp only [ite_true, hjb, ite_false, add_zero] at hr
            have h1 := hv j b hab r (by omega) (con j c)
            have h2 := hv j b hab (r - 1) (by omega) (con b c)
            rw [rais_con q hjb] at h1 h2
            simp only [hjb.symm, false_and, ite_false, add_zero] at h2
            rw [((Units.isUnit _).pow (r - 1)).mul_right_eq_zero] at h2
            rw [h2, ite_self, add_zero, (hu j).mul_right_eq_zero] at h1
            exact h1
          · by_cases hjb : j = b
            · subst hjb
              have haj : a ≠ j := hne hab
              simp only [ite_true, haj.symm, ite_false, add_zero] at hr
              have h1 := hv a j hab (r + 1) (by omega) (con a c)
              have h2 : (fun d : W n M => v (con a d)) = fun _ => 0 := funext fun d => ihm a (by omega) a le_rfl d
              rw [rais_con q haj, h2, rais_zero_right, mul_zero, zero_add] at h1
              simpa using h1
            · simp only [hja, hjb, ite_false, add_zero] at hr
              have h1 := hv a b hab r hr (con j c)
              rw [rais_con q (hne hab)] at h1
              simp only [hja, false_and, ite_false, add_zero] at h1
              exact (hu j).mul_right_eq_zero.1 h1
      exact forall_con.2 fun j c => key _ j le_rfl c

end Power

end QOU.AlgebraicSubstrate.OqMat.WordTower
