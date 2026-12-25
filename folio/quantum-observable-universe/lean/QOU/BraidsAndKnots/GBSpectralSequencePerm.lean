import QOU.BraidsAndKnots.GBSpectralSequenceHeckeExists

/-!
# `QOU.BraidKnot.FirstPage.PermLength` — the symmetric group with the inversion length is Coxeter length data

LaTeX label: `prop:gb-spectral-sequence`, part (2)
(bean `qou-6ks0`). `GBSpectralSequenceHecke` proves the first-page statement for any
`CoxeterLengthData W I` carrying Hecke structure constants. This file supplies that data for
the symmetric group `S_{n+1} = Equiv.Perm (Fin (n+1))` with no Coxeter presentation: the
simple reflections are the adjacent transpositions `s_k = (k k+1)`, `k : Fin n`, and the
length is the **number of inversions** `inv σ = #{(a, b) : a < b, σ b < σ a}`
([bjornerbrenti2005] Prop. 1.5.2, where `inv` is shown to be the Coxeter length of type
`A_n`; only the properties below are used here, each proved directly).

**Results.**

* `PermLength.adj_lt_adj_iff` — `s_k` preserves the order of two values unless they are
  `{k, k+1}`.
* `PermLength.invCount_adj_mul_of_lt`, `PermLength.invCount_adj_mul_of_gt` — left
  multiplication by `s_k` adds one inversion when `k` stands before `k+1` in `σ`
  (`σ⁻¹ k < σ⁻¹ (k+1)`), and removes one otherwise: `inv (s_k σ) = inv σ ± 1`.
* `PermLength.eq_one_of_invCount_eq_zero` — a permutation with no inversion is the
  identity; `PermLength.exists_descent` — every `σ ≠ 1` has a left descent.
* `PermLength.invCount_mul_le` — `inv (x y) ≤ inv x + inv y`.
* `PermLength.permLengthData` — `S_{n+1}` is `CoxeterLengthData (Equiv.Perm (Fin (n+1))) (Fin n)`.
* `PermLength.perm_hecke_first_page` — the first page of the length spectral sequence for
  any Hecke structure constants on `S_{n+1}`: the length filtration is multiplicative,
  `gr_L H = NC_{n+1}` and `d₀ = d_{NC}` on every `gr^p`.
* `PermLength.invCount_inv`, `PermLength.invCount_mul_adj`, `PermLength.exists_rdescent` — the
  right-hand laws, from `inv σ⁻¹ = inv σ`; `PermLength.exchange` — the exchange property
  `ℓ(s_k w) = ℓ(w s_m) = ℓ w + 1`, `ℓ(s_k w s_m) = ℓ w ⟹ s_k w = w s_m`.
* `PermLength.permExistenceData`, `PermLength.permHeckeC` — the Hecke structure constants of
  `H_{n+1}(R, q)`, built by `GBSpectralSequenceHeckeExists` (the regular-representation
  construction of [humphreys1990] §7.3); `PermLength.permHeckeC_isHeckeTable` — they satisfy
  `IsHeckeTable` for every `n`, `R` and `h`, and `PermLength.permHeckeC_unique` — they are the
  only such constants.
* `PermLength.perm_hecke_first_page_all` — **the first page for `H_{n+1}(R, q)`, every `n`**,
  with no hypothesis left.

Ring-first: no ring appears until the last theorem, which is over any `CommRing R`; no
`classical`, no fractions. Case splits are on decidable order and equality in `Fin (n+1)`.
-/

namespace QOU.BraidKnot

namespace FirstPage

namespace PermLength

variable {n : ℕ}

/-- The adjacent transposition `s_k = (k k+1)` of `Fin (n+1)`, for `k : Fin n`. -/
def adj (k : Fin n) : Equiv.Perm (Fin (n + 1)) := Equiv.swap k.castSucc k.succ

/-- The inversions of `σ`: position pairs `a < b` with `σ b < σ a`. -/
def invSet (σ : Equiv.Perm (Fin (n + 1))) : Finset (Fin (n + 1) × Fin (n + 1)) :=
  Finset.univ.filter (fun p => p.1 < p.2 ∧ σ p.2 < σ p.1)

/-- The number of inversions of `σ`, the Coxeter length of `S_{n+1}`. -/
def invCount (σ : Equiv.Perm (Fin (n + 1))) : ℕ := (invSet σ).card

theorem mem_invSet {σ : Equiv.Perm (Fin (n + 1))} {p : Fin (n + 1) × Fin (n + 1)} :
    p ∈ invSet σ ↔ p.1 < p.2 ∧ σ p.2 < σ p.1 := by
  simp [invSet]

/-- `s_k` preserves the order of two values unless they are `k` and `k+1`. -/
theorem adj_lt_adj_iff (k : Fin n) {x y : Fin (n + 1)}
    (h1 : ¬(x = k.castSucc ∧ y = k.succ)) (h2 : ¬(x = k.succ ∧ y = k.castSucc)) :
    adj k x < adj k y ↔ x < y := by
  unfold adj
  rw [Equiv.swap_apply_def, Equiv.swap_apply_def]
  simp only [Fin.ext_iff, Fin.lt_iff_val_lt_val, Fin.coe_castSucc, Fin.val_succ] at h1 h2 ⊢
  split_ifs with ha hb hc hd hc hd <;>
    simp only [Fin.coe_castSucc, Fin.val_succ] at * <;>
    omega

theorem adj_mul_adj_mul (k : Fin n) (σ : Equiv.Perm (Fin (n + 1))) :
    adj k * (adj k * σ) = σ :=
  Equiv.swap_mul_self_mul _ _ σ

theorem symm_adj_mul_apply (k : Fin n) (σ : Equiv.Perm (Fin (n + 1))) (x : Fin (n + 1)) :
    (adj k * σ).symm x = σ.symm (adj k x) := by
  simp [adj, Equiv.Perm.mul_def, Equiv.symm_trans_apply, Equiv.symm_swap]

/-- **Going up.** If `k` stands before `k+1` in `σ`, then `s_k σ` has exactly one inversion
more than `σ`: the pair of positions of `k` and `k+1`. -/
theorem invCount_adj_mul_of_lt (k : Fin n) (σ : Equiv.Perm (Fin (n + 1)))
    (hlt : σ.symm k.castSucc < σ.symm k.succ) :
    invCount (adj k * σ) = invCount σ + 1 := by
  have hi : σ (σ.symm k.castSucc) = k.castSucc := σ.apply_symm_apply _
  have hj : σ (σ.symm k.succ) = k.succ := σ.apply_symm_apply _
  have hnot : (σ.symm k.castSucc, σ.symm k.succ) ∉ invSet σ := by
    rw [mem_invSet]
    rintro ⟨-, h⟩
    rw [hi, hj] at h
    exact absurd h (not_lt.mpr (Fin.castSucc_lt_succ (i := k)).le)
  have hset : invSet (adj k * σ) = insert (σ.symm k.castSucc, σ.symm k.succ) (invSet σ) := by
    ext ⟨a, b⟩
    simp only [Finset.mem_insert, mem_invSet, Equiv.Perm.mul_apply, Prod.mk.injEq]
    by_cases hab : a = σ.symm k.castSucc ∧ b = σ.symm k.succ
    · obtain ⟨rfl, rfl⟩ := hab
      rw [hi, hj]
      simp only [adj, Equiv.swap_apply_left, Equiv.swap_apply_right]
      exact ⟨fun _ => Or.inl (by simp), fun _ => ⟨hlt, Fin.castSucc_lt_succ (i := k)⟩⟩
    · have key : a < b → (adj k (σ b) < adj k (σ a) ↔ σ b < σ a) := fun hab' =>
        adj_lt_adj_iff k
          (fun ⟨e1, e2⟩ => by
            have hb : b = σ.symm k.castSucc := by rw [← e1, σ.symm_apply_apply]
            have ha : a = σ.symm k.succ := by rw [← e2, σ.symm_apply_apply]
            rw [ha, hb] at hab'
            exact absurd hlt (lt_asymm hab'))
          (fun ⟨e1, e2⟩ => by
            have hb : b = σ.symm k.succ := by rw [← e1, σ.symm_apply_apply]
            have ha : a = σ.symm k.castSucc := by rw [← e2, σ.symm_apply_apply]
            exact hab ⟨ha, hb⟩)
      constructor
      · rintro ⟨h1, h2⟩
        exact Or.inr ⟨h1, (key h1).mp h2⟩
      · rintro (h | ⟨h1, h2⟩)
        · exact absurd h hab
        · exact ⟨h1, (key h1).mpr h2⟩
  unfold invCount
  rw [hset, Finset.card_insert_of_notMem hnot]

/-- **Going down.** If `k+1` stands before `k` in `σ`, then `s_k σ` has one inversion fewer. -/
theorem invCount_adj_mul_of_gt (k : Fin n) (σ : Equiv.Perm (Fin (n + 1)))
    (hgt : σ.symm k.succ < σ.symm k.castSucc) :
    invCount (adj k * σ) + 1 = invCount σ := by
  have h := invCount_adj_mul_of_lt k (adj k * σ) (by
    rw [symm_adj_mul_apply, symm_adj_mul_apply]
    simpa only [adj, Equiv.swap_apply_left, Equiv.swap_apply_right] using hgt)
  rw [adj_mul_adj_mul] at h
  omega

theorem castSucc_ne_succ (k : Fin n) : k.castSucc ≠ k.succ := (Fin.castSucc_lt_succ (i := k)).ne

/-- **`ℓ(s_k σ) = ℓ σ ± 1`.** -/
theorem invCount_adj_mul (k : Fin n) (σ : Equiv.Perm (Fin (n + 1))) :
    invCount (adj k * σ) = invCount σ + 1 ∨ invCount (adj k * σ) + 1 = invCount σ := by
  rcases lt_trichotomy (σ.symm k.castSucc) (σ.symm k.succ) with h | h | h
  · exact Or.inl (invCount_adj_mul_of_lt k σ h)
  · exact absurd (σ.symm.injective h) (castSucc_ne_succ k)
  · exact Or.inr (invCount_adj_mul_of_gt k σ h)

/-- A strictly monotone permutation of `Fin (n+1)` is the identity. -/
theorem eq_one_of_strictMono (σ : Equiv.Perm (Fin (n + 1))) (h : StrictMono σ) : σ = 1 := by
  have he := Subsingleton.elim (StrictMono.orderIsoOfSurjective σ h σ.surjective)
    (OrderIso.refl (Fin (n + 1)))
  refine Equiv.ext fun x => ?_
  have hx := congrArg (fun e : Fin (n + 1) ≃o Fin (n + 1) => e x) he
  simpa using hx

theorem invCount_one : invCount (1 : Equiv.Perm (Fin (n + 1))) = 0 := by
  unfold invCount
  rw [Finset.card_eq_zero]
  ext p
  simp only [mem_invSet, Equiv.Perm.coe_one, id_eq, Finset.notMem_empty, iff_false]
  rintro ⟨h1, h2⟩
  exact lt_asymm h1 h2

/-- **`ℓ σ = 0 → σ = 1`**: a permutation with no inversion is monotone, hence the identity. -/
theorem eq_one_of_invCount_eq_zero (σ : Equiv.Perm (Fin (n + 1))) (h : invCount σ = 0) :
    σ = 1 := by
  apply eq_one_of_strictMono
  intro a b hab
  have hn : (a, b) ∉ invSet σ := by
    unfold invCount at h
    rw [Finset.card_eq_zero] at h
    rw [h]
    exact Finset.notMem_empty _
  rw [mem_invSet] at hn
  rcases lt_or_gt_of_ne (σ.injective.ne hab.ne) with h1 | h1
  · exact h1
  · exact absurd ⟨hab, h1⟩ hn

/-- **Every `σ ≠ 1` has a left descent**: some `k+1` stands before `k`. -/
theorem exists_descent (σ : Equiv.Perm (Fin (n + 1))) (h : invCount σ ≠ 0) :
    ∃ k : Fin n, σ.symm k.succ < σ.symm k.castSucc := by
  by_cases hex : ∃ k : Fin n, σ.symm k.succ < σ.symm k.castSucc
  · exact hex
  · exfalso
    have hmono : StrictMono σ.symm := by
      rw [Fin.strictMono_iff_lt_succ]
      intro k
      have hk : ¬σ.symm k.succ < σ.symm k.castSucc := fun hk => hex ⟨k, hk⟩
      exact lt_of_le_of_ne (not_lt.mp hk)
        (fun e => castSucc_ne_succ k (σ.symm.injective e))
    have h1 : σ.symm = (1 : Equiv.Perm (Fin (n + 1))) := eq_one_of_strictMono σ.symm hmono
    have h2 : σ = 1 := by
      refine Equiv.ext fun x => ?_
      have hx := congrArg (fun τ : Equiv.Perm (Fin (n + 1)) => σ (τ x)) h1
      simpa using hx.symm
    exact h (by rw [h2]; exact invCount_one)

/-- **`ℓ(xy) ≤ ℓ x + ℓ y`**, by induction on `ℓ x` along a left descent. -/
theorem invCount_mul_le_aux :
    ∀ (m : ℕ) (x : Equiv.Perm (Fin (n + 1))), invCount x = m →
      ∀ y, invCount (x * y) ≤ invCount x + invCount y := by
  intro m
  induction m with
  | zero =>
    intro x hx y
    rw [eq_one_of_invCount_eq_zero x hx, one_mul]
    omega
  | succ m ih =>
    intro x hx y
    obtain ⟨k, hk⟩ := exists_descent x (by omega)
    have hdown := invCount_adj_mul_of_gt k x hk
    have hxy : x * y = adj k * ((adj k * x) * y) := by
      rw [← mul_assoc, adj_mul_adj_mul]
    have hih := ih (adj k * x) (by omega) y
    rw [hxy]
    rcases invCount_adj_mul k ((adj k * x) * y) with h | h <;> omega

theorem invCount_mul_le (x y : Equiv.Perm (Fin (n + 1))) :
    invCount (x * y) ≤ invCount x + invCount y :=
  invCount_mul_le_aux _ x rfl y

/-- **`S_{n+1}` as Coxeter length data**: adjacent transpositions and the inversion count. -/
def permLengthData (n : ℕ) : CoxeterLengthData (Equiv.Perm (Fin (n + 1))) (Fin n) where
  mul := (· * ·)
  one := 1
  gen := adj
  len := invCount
  one_mul := one_mul
  gen_gen := adj_mul_adj_mul
  mul_assoc_gen := fun _ _ _ => mul_assoc _ _ _
  len_gen_mul := invCount_adj_mul
  len_mul_le := invCount_mul_le
  eq_one_of_len_eq_zero := eq_one_of_invCount_eq_zero
  exists_descent := fun u hu =>
    (exists_descent u hu).imp (fun k hk => invCount_adj_mul_of_gt k u hk)

/-- **The first page for `S_{n+1}`.** For any Hecke structure constants `c` on `S_{n+1}`
(with the inversion length): the length filtration is multiplicative, its graded algebra is
the nil-Coxeter algebra `NC_{n+1}`, and `d₀ = d_{NC}` on every `gr^p` of the Hochschild
complex. -/
theorem perm_hecke_first_page {R : Type*} [CommRing R] (h : R)
    (c : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R)
    (hc : IsHeckeTable (permLengthData n) h c) :
    IsLengthFiltered (permLengthData n).zlen c ∧
      topPart (permLengthData n).zlen c = nilCoxeterTable (permLengthData n) ∧
      ∀ (p : ℤ) (k : ℕ) (f : (Fin k → Equiv.Perm (Fin (n + 1))) → Equiv.Perm (Fin (n + 1)) → R),
        InF (permLengthData n).zlen p f →
        proj (permLengthData n).zlen p (coordDiff c f)
          = coordDiff (nilCoxeterTable (permLengthData n)) (proj (permLengthData n).zlen p f) :=
  ⟨hc.isLengthFiltered, hc.topPart_eq_nilCoxeter, fun _ _ _ hf => hc.proj_coordDiff hf⟩

/-! ## Right multiplication, the exchange property, and existence of the Hecke table -/

/-- Inversions of `σ⁻¹` correspond to those of `σ` by `(a, b) ↦ (σ b, σ a)`. -/
theorem invCount_inv (σ : Equiv.Perm (Fin (n + 1))) : invCount σ⁻¹ = invCount σ := by
  symm
  unfold invCount
  apply Finset.card_nbij' (fun p => (σ p.2, σ p.1)) (fun p => (σ⁻¹ p.2, σ⁻¹ p.1))
  · intro p hp
    simp only [Finset.mem_coe, mem_invSet, Equiv.Perm.inv_def, Equiv.symm_apply_apply] at hp ⊢
    exact ⟨hp.2, hp.1⟩
  · intro p hp
    simp only [Finset.mem_coe, mem_invSet, Equiv.Perm.inv_def, Equiv.apply_symm_apply] at hp ⊢
    exact ⟨hp.2, hp.1⟩
  · intro p _
    simp
  · intro p _
    simp

theorem inv_mul_adj (σ : Equiv.Perm (Fin (n + 1))) (m : Fin n) :
    (σ * adj m)⁻¹ = adj m * σ⁻¹ := by
  rw [mul_inv_rev]
  simp [adj, Equiv.swap_inv]

/-- **`ℓ(σ s_m) = ℓ σ ± 1`**, from the left-hand law applied to `σ⁻¹`. -/
theorem invCount_mul_adj (σ : Equiv.Perm (Fin (n + 1))) (m : Fin n) :
    invCount (σ * adj m) = invCount σ + 1 ∨ invCount (σ * adj m) + 1 = invCount σ := by
  rw [← invCount_inv (σ * adj m), inv_mul_adj, ← invCount_inv σ]
  exact invCount_adj_mul m σ⁻¹

/-- **Every `σ ≠ 1` has a right descent.** -/
theorem exists_rdescent (σ : Equiv.Perm (Fin (n + 1))) (h : invCount σ ≠ 0) :
    ∃ m : Fin n, invCount (σ * adj m) + 1 = invCount σ := by
  obtain ⟨k, hk⟩ := exists_descent σ⁻¹ (by rwa [invCount_inv])
  refine ⟨k, ?_⟩
  rw [← invCount_inv (σ * adj k), inv_mul_adj, ← invCount_inv σ]
  exact invCount_adj_mul_of_gt k σ⁻¹ hk

theorem lt_of_invCount_adj_mul (k : Fin n) (σ : Equiv.Perm (Fin (n + 1)))
    (h : invCount (adj k * σ) = invCount σ + 1) : σ.symm k.castSucc < σ.symm k.succ := by
  rcases lt_trichotomy (σ.symm k.castSucc) (σ.symm k.succ) with h1 | h1 | h1
  · exact h1
  · exact absurd (σ.symm.injective h1) (castSucc_ne_succ k)
  · have := invCount_adj_mul_of_gt k σ h1
    omega

theorem gt_of_invCount_adj_mul (k : Fin n) (σ : Equiv.Perm (Fin (n + 1)))
    (h : invCount (adj k * σ) + 1 = invCount σ) : σ.symm k.succ < σ.symm k.castSucc := by
  rcases lt_trichotomy (σ.symm k.castSucc) (σ.symm k.succ) with h1 | h1 | h1
  · have := invCount_adj_mul_of_lt k σ h1
    omega
  · exact absurd (σ.symm.injective h1) (castSucc_ne_succ k)
  · exact h1

/-- **The exchange property for `S_{n+1}`** ([humphreys1990] §7.2): if `ℓ(s_k w) = ℓ(w s_m)
= ℓ w + 1` and `ℓ(s_k w s_m) = ℓ w`, then `s_k w = w s_m`. Here `k` stands before `k+1` in
`w` but after it in `w s_m`, so `s_m` swaps the positions of `k` and `k+1`: `w m = k`,
`w (m+1) = k+1`, and `w s_m w⁻¹ = s_k`. -/
theorem exchange (k m : Fin n) (w : Equiv.Perm (Fin (n + 1)))
    (h1 : invCount (adj k * w) = invCount w + 1) (h2 : invCount (w * adj m) = invCount w + 1)
    (h3 : invCount (adj k * (w * adj m)) = invCount w) : adj k * w = w * adj m := by
  have hl := lt_of_invCount_adj_mul k w h1
  have hg := gt_of_invCount_adj_mul k (w * adj m) (by omega)
  have hsym : ∀ y, (w * adj m).symm y = adj m (w.symm y) := by
    intro y
    simp [adj, Equiv.Perm.mul_def, Equiv.symm_trans_apply, Equiv.symm_swap]
  rw [hsym, hsym] at hg
  have hpos : w.symm k.castSucc = m.castSucc ∧ w.symm k.succ = m.succ := by
    by_cases ha : w.symm k.succ = m.castSucc ∧ w.symm k.castSucc = m.succ
    · exfalso
      rw [ha.1, ha.2] at hl
      exact lt_asymm (Fin.castSucc_lt_succ (i := m)) hl
    · by_cases hb : w.symm k.succ = m.succ ∧ w.symm k.castSucc = m.castSucc
      · exact ⟨hb.2, hb.1⟩
      · exact absurd ((adj_lt_adj_iff m ha hb).mp hg) (lt_asymm hl)
  have e1 : w m.castSucc = k.castSucc := by rw [← hpos.1, w.apply_symm_apply]
  have e2 : w m.succ = k.succ := by rw [← hpos.2, w.apply_symm_apply]
  unfold adj
  rw [Equiv.mul_swap_eq_swap_mul, e1, e2]

/-- The first left descent of `σ ≠ 1`: the least `k` with `k+1` before `k`. -/
def descentOf (σ : Equiv.Perm (Fin (n + 1))) (hσ : invCount σ ≠ 0) : Fin n :=
  (Fin.find (fun k : Fin n => σ.symm k.succ < σ.symm k.castSucc)).get
    (Fin.isSome_find_iff.mpr (exists_descent σ hσ))

theorem descentOf_spec (σ : Equiv.Perm (Fin (n + 1))) (hσ : invCount σ ≠ 0) :
    invCount (adj (descentOf σ hσ) * σ) + 1 = invCount σ :=
  invCount_adj_mul_of_gt _ σ
    (Fin.find_spec (fun k : Fin n => σ.symm k.succ < σ.symm k.castSucc) (Option.get_mem _))

/-- The data the construction of the Hecke table uses, for `S_{n+1}`. -/
def permExistenceData (n : ℕ) : HeckeExistenceData (permLengthData n) where
  len_one := invCount_one
  mul_one := mul_one
  mul_gen_gen := fun w _ => Equiv.mul_swap_mul_self _ _ w
  len_mul_gen := invCount_mul_adj
  exists_rdescent := exists_rdescent
  exchange := exchange
  dsc := descentOf
  dsc_spec := descentOf_spec

/-- **Structure constants of the Iwahori–Hecke algebra `H_{n+1}(R, q)`** in its standard basis
`{T_w : w ∈ S_{n+1}}`, with `T_s² = h T_s + 1`: `c u w v` is the coefficient of `T_v` in
`T_u T_w`. -/
def permHeckeC {R : Type*} [CommRing R] (n : ℕ) (h : R) :
    Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R :=
  (permExistenceData n).heckeC h

/-- **The Hecke table of `S_{n+1}` exists**: `permHeckeC n h` satisfies `IsHeckeTable`, for
every `n`, every commutative ring `R` and every `h : R`; and it is the only table that does. -/
theorem permHeckeC_isHeckeTable {R : Type*} [CommRing R] (n : ℕ) (h : R) :
    IsHeckeTable (permLengthData n) h (permHeckeC n h) :=
  (permExistenceData n).isHeckeTable h

theorem permHeckeC_unique {R : Type*} [CommRing R] (n : ℕ) (h : R)
    (c : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R)
    (hc : IsHeckeTable (permLengthData n) h c) : c = permHeckeC n h :=
  hc.unique (permHeckeC_isHeckeTable n h)

/-- **The first page of the length spectral sequence of `H_{n+1}(R, q)`, for every `n`.**
The length filtration of the Hecke algebra of `S_{n+1}` is multiplicative, its graded algebra
is the nil-Coxeter algebra `NC_{n+1}`, and `d₀ = d_{NC}` on every `gr^p` of the Hochschild
complex. -/
theorem perm_hecke_first_page_all {R : Type*} [CommRing R] (n : ℕ) (h : R) :
    IsLengthFiltered (permLengthData n).zlen (permHeckeC n h) ∧
      topPart (permLengthData n).zlen (permHeckeC n h) = nilCoxeterTable (permLengthData n) ∧
      ∀ (p : ℤ) (k : ℕ) (f : (Fin k → Equiv.Perm (Fin (n + 1))) → Equiv.Perm (Fin (n + 1)) → R),
        InF (permLengthData n).zlen p f →
        proj (permLengthData n).zlen p (coordDiff (permHeckeC n h) f)
          = coordDiff (nilCoxeterTable (permLengthData n)) (proj (permLengthData n).zlen p f) :=
  perm_hecke_first_page h _ (permHeckeC_isHeckeTable n h)

end PermLength

end FirstPage

end QOU.BraidKnot
