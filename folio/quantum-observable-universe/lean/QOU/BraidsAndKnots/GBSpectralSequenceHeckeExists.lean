import QOU.BraidsAndKnots.GBSpectralSequenceHecke

/-!
# `QOU.BraidKnot.FirstPage` — Hecke structure constants exist (regular-representation construction)

LaTeX label: `rem:gb-spectral-sequence-first-page` (interpreting `prop:gb-spectral-sequence`;
bean `qou-6ks0`). `GBSpectralSequenceHecke` proves the first-page statement for any structure
constants `c` with `IsHeckeTable D h c`. This file constructs such constants, following the
proof of the existence of the Hecke algebra in [humphreys1990] §7.1–7.3 (and
[geckpfeiffer2000] §4.4): on functions `W → R` (coordinates in the basis `{T_w}`) let `λ_s`
and `ρ_t` be the left and right operators

* `λ_s T_x = T_{sx}` if `ℓ(sx) = ℓ x + 1`, `λ_s T_x = h T_x + T_{sx}` if `ℓ(sx) + 1 = ℓ x`;
* `ρ_t T_x = T_{xt}` if `ℓ(xt) = ℓ x + 1`, `ρ_t T_x = h T_x + T_{xt}` if `ℓ(xt) + 1 = ℓ x`.

Operators are kept as kernels `F : W → W → R` (`F x v` = coefficient of `T_v` in `F T_x`),
composed by `kcomp`; no module, basis or matrix API.

**Results.**

* `HeckeExistenceData` — what the construction uses beyond `CoxeterLengthData`: `ℓ 1 = 0`,
  `x 1 = x`, right multiplication by generators (`x t t = x`, `ℓ(xt) = ℓ x ± 1`, right
  descents), the exchange property `ℓ(sw) = ℓ(wt) = ℓ w + 1`, `ℓ(swt) = ℓ w ⟹ sw = wt`
  ([humphreys1990] §7.2), and a choice of left descent.
* `HeckeExistenceData.lam_rho_comm` — **`λ_s ρ_t = ρ_t λ_s`**, by the four length cases of
  [humphreys1990] §7.3; the two cases where `ℓ(swt) = ℓ w` use the exchange property.
* `HeckeExistenceData.heckeOp` — `Λ_u = λ_s Λ_{su}` along the chosen left descent, `Λ_1 = 1`.
  `heckeOp_comm_rho`: `Λ_u` commutes with every `ρ_t`; `heckeOp_one_row`: `Λ_u T_1 = T_u`;
  `eq_of_comm_rho`: an operator commuting with every `ρ_t` is determined by its value on
  `T_1`. Hence `heckeOp_of_descent`: **`Λ_u = λ_s Λ_{su}` for every left descent `s`** of `u`,
  whatever descent was chosen.
* `HeckeExistenceData.isHeckeTable` — **`c u w v = Λ_u(w, v)` satisfies `IsHeckeTable D h c`**,
  for every `h : R` over every commutative ring.
* `IsHeckeTable.unique` — two Hecke tables on the same length data coincide.
* `HeckeExistenceData.hecke_first_page` — the first page holds for the constructed constants.

Ring-first: generic `CommRing R`, no field, no fraction, no `classical`; case splits are on
decidable equality of `W` and on natural-number equalities of lengths.
-/

namespace QOU.BraidKnot

namespace FirstPage

variable {W : Type*} {I : Type*}

/-- What the construction of the Hecke structure constants uses beyond `CoxeterLengthData`:
the right-hand length laws, the exchange property, and a choice of left descent. -/
structure HeckeExistenceData (D : CoxeterLengthData W I) where
  len_one : D.len D.one = 0
  mul_one : ∀ w, D.mul w D.one = w
  mul_gen_gen : ∀ w t, D.mul (D.mul w (D.gen t)) (D.gen t) = w
  len_mul_gen : ∀ w t,
    D.len (D.mul w (D.gen t)) = D.len w + 1 ∨ D.len (D.mul w (D.gen t)) + 1 = D.len w
  exists_rdescent : ∀ x, D.len x ≠ 0 → ∃ t, D.len (D.mul x (D.gen t)) + 1 = D.len x
  /-- The exchange property in the form of [humphreys1990] §7.2. -/
  exchange : ∀ s t w, D.len (D.mul (D.gen s) w) = D.len w + 1 →
    D.len (D.mul w (D.gen t)) = D.len w + 1 →
    D.len (D.mul (D.gen s) (D.mul w (D.gen t))) = D.len w →
    D.mul (D.gen s) w = D.mul w (D.gen t)
  /-- A chosen left descent of each `u ≠ 1`. -/
  dsc : ∀ u, D.len u ≠ 0 → I
  dsc_spec : ∀ u hu, D.len (D.mul (D.gen (dsc u hu)) u) + 1 = D.len u

variable {R : Type*} [CommRing R] [Fintype W] [DecidableEq W]

/-- Kronecker delta `[v = y]` in `R`. -/
def dl (v y : W) : R := if v = y then 1 else 0

/-- Composition of kernels: first `F`, then `G`. -/
def kcomp (F G : W → W → R) : W → W → R := fun x v => ∑ w, F x w * G w v

/-- The identity kernel. -/
def kid : W → W → R := fun x v => dl v x

omit [DecidableEq W] in
theorem kcomp_assoc (F G K : W → W → R) : kcomp (kcomp F G) K = kcomp F (kcomp G K) := by
  funext x v
  simp only [kcomp, Finset.sum_mul, Finset.mul_sum, mul_assoc]
  exact Finset.sum_comm

theorem kcomp_kid_left (F : W → W → R) : kcomp kid F = F := by
  funext x v
  simp [kcomp, kid, dl]

theorem kcomp_kid_right (F : W → W → R) : kcomp F kid = F := by
  funext x v
  simp [kcomp, kid, dl]

/-- `Σ_w ([w = x] a + [w = y]) L w = a L x + L y`. -/
theorem sum_dl_two (a : R) (x y : W) (L : W → R) :
    ∑ w, (dl w x * a + dl w y) * L w = a * L x + L y := by
  simp [dl, add_mul, Finset.sum_add_distrib, ite_mul]

section Ops

variable (D : CoxeterLengthData W I) (h : R)

/-- `h` if `s` is a left descent of `x`, else `0`. -/
def dnL (s : I) (x : W) : R := if D.len (D.mul (D.gen s) x) + 1 = D.len x then h else 0

/-- `h` if `t` is a right descent of `x`, else `0`. -/
def dnR (t : I) (x : W) : R := if D.len (D.mul x (D.gen t)) + 1 = D.len x then h else 0

/-- The left operator `λ_s`. -/
def lamK (s : I) : W → W → R := fun x v => dl v x * dnL D h s x + dl v (D.mul (D.gen s) x)

/-- The right operator `ρ_t`. -/
def rhoK (t : I) : W → W → R := fun x v => dl v x * dnR D h t x + dl v (D.mul x (D.gen t))

variable {D} {h}

omit [Fintype W] [DecidableEq W] in
theorem dnL_up {s : I} {x : W} (hx : D.len (D.mul (D.gen s) x) = D.len x + 1) :
    dnL D h s x = 0 := by
  unfold dnL; rw [if_neg (by omega)]

omit [Fintype W] [DecidableEq W] in
theorem dnL_down {s : I} {x : W} (hx : D.len (D.mul (D.gen s) x) + 1 = D.len x) :
    dnL D h s x = h := by
  unfold dnL; rw [if_pos hx]

omit [Fintype W] [DecidableEq W] in
theorem dnR_up {t : I} {x : W} (hx : D.len (D.mul x (D.gen t)) = D.len x + 1) :
    dnR D h t x = 0 := by
  unfold dnR; rw [if_neg (by omega)]

omit [Fintype W] [DecidableEq W] in
theorem dnR_down {t : I} {x : W} (hx : D.len (D.mul x (D.gen t)) + 1 = D.len x) :
    dnR D h t x = h := by
  unfold dnR; rw [if_pos hx]

theorem kcomp_lamK (s : I) (G : W → W → R) (x v : W) :
    kcomp (lamK D h s) G x v = dnL D h s x * G x v + G (D.mul (D.gen s) x) v := by
  unfold kcomp lamK
  exact sum_dl_two _ _ _ (fun w => G w v)

theorem kcomp_rhoK (t : I) (G : W → W → R) (x v : W) :
    kcomp (rhoK D h t) G x v = dnR D h t x * G x v + G (D.mul x (D.gen t)) v := by
  unfold kcomp rhoK
  exact sum_dl_two _ _ _ (fun w => G w v)

end Ops

namespace HeckeExistenceData

variable {D : CoxeterLengthData W I} (H : HeckeExistenceData D) (h : R)

include H

/-- **`λ_s ρ_t = ρ_t λ_s`** ([humphreys1990] §7.3). -/
theorem lam_rho_comm (s t : I) :
    kcomp (rhoK D h t) (lamK D h s) = kcomp (lamK D h s) (rhoK D h t) := by
  funext x v
  have hA := D.mul_assoc_gen s x (D.gen t)
  rw [kcomp_rhoK, kcomp_lamK]
  simp only [lamK, rhoK]
  rw [hA]
  have h4 := H.len_mul_gen (D.mul (D.gen s) x) t
  rw [D.mul_assoc_gen s x (D.gen t)] at h4
  rcases D.len_gen_mul s x with h1 | h1 <;> rcases H.len_mul_gen x t with h2 | h2 <;>
    rcases D.len_gen_mul s (D.mul x (D.gen t)) with h3 | h3
  · -- up, up, `ℓ(swt) = ℓ w + 2`
    rw [dnL_up h1, dnR_up h2, dnL_up h3, dnR_up (by rw [hA]; omega)]
    ring
  · -- up, up, `ℓ(swt) = ℓ w`: exchange
    have hex := H.exchange s t x h1 h2 (by omega)
    rw [dnL_up h1, dnR_up h2, dnL_down h3, dnR_down (by rw [hA]; omega), hex]
  · -- `s` up, `t` down, `ℓ(swt) = ℓ w`
    rw [dnL_up h1, dnR_down h2, dnL_up h3, dnR_down (by rw [hA]; omega)]
    ring
  · omega
  · omega
  · -- `s` down, `t` up, `ℓ(swt) = ℓ w`
    rw [dnL_down h1, dnR_up h2, dnL_down h3, dnR_up (by rw [hA]; omega)]
    ring
  · -- down, down, `ℓ(swt) = ℓ w`: exchange at `sw`
    have hss : D.mul (D.gen s) (D.mul (D.gen s) x) = x := D.gen_gen s x
    have hst : D.mul (D.mul (D.gen s) x) (D.gen t) = D.mul (D.gen s) (D.mul x (D.gen t)) :=
      D.mul_assoc_gen s x (D.gen t)
    have hex := H.exchange s t (D.mul (D.gen s) x) (by rw [hss]; omega) (by rw [hst]; omega)
      (by rw [hst, D.gen_gen]; omega)
    rw [hss, hst] at hex
    have hsx : D.mul (D.gen s) x = D.mul x (D.gen t) :=
      (congrArg (D.mul (D.gen s)) hex).trans (D.gen_gen s _)
    rw [dnL_down h1, dnR_down h2, dnL_up h3, dnR_up (by rw [hA]; omega), hsx]
  · -- down, down, `ℓ(swt) = ℓ w - 2`
    rw [dnL_down h1, dnR_down h2, dnL_down h3, dnR_down (by rw [hA]; omega)]
    ring

/-- Fuelled recursion for `Λ_u`. -/
def lamFuel : ℕ → W → W → W → R
  | 0, _ => kid
  | m + 1, u =>
    if hu : D.len u = 0 then kid
    else kcomp (lamFuel m (D.mul (D.gen (H.dsc u hu)) u)) (lamK D h (H.dsc u hu))

/-- `Λ_u`, the operator of left multiplication by `T_u`: `Λ_1 = 1`,
`Λ_u = λ_s Λ_{su}` along the chosen left descent `s` of `u`. -/
def heckeOp (u : W) : W → W → R := lamFuel H h (D.len u) u

/-- The constructed structure constants: `c u w v` = coefficient of `T_v` in `T_u T_w`. -/
def heckeC (u w v : W) : R := heckeOp H h u w v

theorem heckeOp_of_len_zero {u : W} (hu : D.len u = 0) : heckeOp H h u = kid := by
  unfold heckeOp
  rw [hu]
  rfl

theorem heckeOp_dsc (u : W) (hu : D.len u ≠ 0) :
    heckeOp H h u = kcomp (heckeOp H h (D.mul (D.gen (H.dsc u hu)) u)) (lamK D h (H.dsc u hu)) := by
  have hs := H.dsc_spec u hu
  obtain ⟨m, hm⟩ : ∃ m, D.len u = m + 1 := ⟨D.len u - 1, by omega⟩
  have hm' : D.len (D.mul (D.gen (H.dsc u hu)) u) = m := by omega
  unfold heckeOp
  rw [hm, hm']
  simp only [lamFuel, dif_neg hu]

omit H [Fintype W] in
/-- `λ_s T_{su} = T_u` when `s` is a left descent of `u`. -/
theorem lamK_descent_row {u : W} {s : I} (hs : D.len (D.mul (D.gen s) u) + 1 = D.len u)
    (v : W) : lamK D h s (D.mul (D.gen s) u) v = dl v u := by
  have hup : D.len (D.mul (D.gen s) (D.mul (D.gen s) u)) = D.len (D.mul (D.gen s) u) + 1 := by
    rw [D.gen_gen]; omega
  simp only [lamK]
  rw [dnL_up hup, D.gen_gen]
  ring

omit H in
/-- If `F T_1 = T_{su}` then `(λ_s F) T_1 = T_u`, for a left descent `s` of `u`. -/
theorem kcomp_lamK_one_row {F : W → W → R} {u : W} {s : I}
    (hs : D.len (D.mul (D.gen s) u) + 1 = D.len u)
    (hF : ∀ v, F D.one v = dl v (D.mul (D.gen s) u)) (v : W) :
    kcomp F (lamK D h s) D.one v = dl v u := by
  unfold kcomp
  simp only [hF]
  simp only [dl, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  exact lamK_descent_row h hs v

/-- **`Λ_u T_1 = T_u`.** -/
theorem heckeOp_one_row : ∀ (m : ℕ) (u : W), D.len u = m → ∀ v, heckeOp H h u D.one v = dl v u := by
  intro m
  induction m with
  | zero =>
    intro u hu v
    rw [heckeOp_of_len_zero H h hu, D.eq_one_of_len_eq_zero u hu]
    rfl
  | succ m ih =>
    intro u hu v
    have hu0 : D.len u ≠ 0 := by omega
    rw [heckeOp_dsc H h u hu0]
    exact kcomp_lamK_one_row h (H.dsc_spec u hu0)
      (ih _ (by have := H.dsc_spec u hu0; omega)) v

/-- If `F` commutes with every `ρ_t`, so does `λ_s F`. -/
theorem comm_rho_kcomp_lamK {F : W → W → R} (hF : ∀ t, kcomp (rhoK D h t) F = kcomp F (rhoK D h t))
    (s t : I) :
    kcomp (rhoK D h t) (kcomp F (lamK D h s)) = kcomp (kcomp F (lamK D h s)) (rhoK D h t) := by
  rw [← kcomp_assoc, hF t, kcomp_assoc, lam_rho_comm H h s t, kcomp_assoc]

/-- **`Λ_u` commutes with every right operator `ρ_t`.** -/
theorem heckeOp_comm_rho : ∀ (m : ℕ) (u : W), D.len u = m → ∀ t,
    kcomp (rhoK D h t) (heckeOp H h u) = kcomp (heckeOp H h u) (rhoK D h t) := by
  intro m
  induction m with
  | zero =>
    intro u hu t
    rw [heckeOp_of_len_zero H h hu, kcomp_kid_left, kcomp_kid_right]
  | succ m ih =>
    intro u hu t
    have hu0 : D.len u ≠ 0 := by omega
    rw [heckeOp_dsc H h u hu0]
    exact comm_rho_kcomp_lamK H h (ih _ (by have := H.dsc_spec u hu0; omega)) _ t

/-- **An operator commuting with every `ρ_t` is determined by its value on `T_1`**: every
`T_x` is `ρ_{t_r} ⋯ ρ_{t_1} T_1` along right descents. -/
theorem eq_of_comm_rho {F G : W → W → R}
    (hF : ∀ t, kcomp (rhoK D h t) F = kcomp F (rhoK D h t))
    (hG : ∀ t, kcomp (rhoK D h t) G = kcomp G (rhoK D h t))
    (h1 : ∀ v, F D.one v = G D.one v) :
    ∀ (m : ℕ) (x : W), D.len x = m → ∀ v, F x v = G x v := by
  intro m
  induction m with
  | zero =>
    intro x hx v
    rw [D.eq_one_of_len_eq_zero x hx]
    exact h1 v
  | succ m ih =>
    intro x hx v
    obtain ⟨t, ht⟩ := H.exists_rdescent x (by omega)
    have hup : D.len (D.mul (D.mul x (D.gen t)) (D.gen t)) = D.len (D.mul x (D.gen t)) + 1 := by
      rw [H.mul_gen_gen]; omega
    have hrow : ∀ K : W → W → R,
        kcomp (rhoK D h t) K (D.mul x (D.gen t)) v = K x v := by
      intro K
      rw [kcomp_rhoK, dnR_up hup, H.mul_gen_gen]
      ring
    have hih := ih (D.mul x (D.gen t)) (by omega)
    rw [← hrow F, ← hrow G, hF t, hG t]
    unfold kcomp
    simp only [hih]

/-- **`Λ_u = λ_s Λ_{su}` for every left descent `s` of `u`**, not only the chosen one. -/
theorem heckeOp_of_descent {u : W} {s : I} (hs : D.len (D.mul (D.gen s) u) + 1 = D.len u) :
    heckeOp H h u = kcomp (heckeOp H h (D.mul (D.gen s) u)) (lamK D h s) := by
  funext x v
  refine eq_of_comm_rho H h (heckeOp_comm_rho H h _ u rfl)
    (comm_rho_kcomp_lamK H h (heckeOp_comm_rho H h _ _ rfl) s) (fun v => ?_) _ x rfl v
  rw [heckeOp_one_row H h _ u rfl,
    kcomp_lamK_one_row h hs (heckeOp_one_row H h _ _ rfl) v]

omit [Fintype W] [DecidableEq W] in
theorem len_gen (i : I) : D.len (D.gen i) = 1 := by
  have h1 := D.len_gen_mul i D.one
  rw [H.mul_one, H.len_one] at h1
  omega

/-- `Λ_{s} = λ_s`. -/
theorem heckeOp_gen (i : I) : heckeOp H h (D.gen i) = lamK D h i := by
  have hgg : D.mul (D.gen i) (D.gen i) = D.one := by
    have := D.gen_gen i D.one
    rwa [H.mul_one] at this
  have hd : D.len (D.mul (D.gen i) (D.gen i)) + 1 = D.len (D.gen i) := by
    rw [hgg, H.len_one, len_gen H]
  rw [heckeOp_of_descent H h hd, hgg, heckeOp_of_len_zero H h H.len_one, kcomp_kid_left]

/-- **Existence of Hecke structure constants.** For every commutative ring `R` and `h : R`,
the constants `c u w v = Λ_u(w, v)` satisfy `IsHeckeTable D h c`. -/
theorem isHeckeTable : IsHeckeTable D h (heckeC H h) where
  one_left w v := by
    unfold heckeC
    rw [heckeOp_of_len_zero H h H.len_one]
    rfl
  gen_up i w v hup := by
    unfold heckeC
    rw [heckeOp_gen H h i]
    simp only [lamK, dnL_up hup, mul_zero, zero_add]
    rfl
  gen_down i w v hdn := by
    unfold heckeC
    rw [heckeOp_gen H h i]
    simp only [lamK, dnL_down hdn, dl, ite_mul, one_mul, zero_mul]
  assoc_up i b d v hup := by
    unfold heckeC
    have hd : D.len (D.mul (D.gen i) (D.mul (D.gen i) b)) + 1 = D.len (D.mul (D.gen i) b) := by
      rw [D.gen_gen]; omega
    have hrow : ∀ z, heckeOp H h (D.gen i) b z = dl z (D.mul (D.gen i) b) := by
      intro z
      rw [heckeOp_gen H h i]
      simp only [lamK, dnL_up hup, mul_zero, zero_add]
    simp only [hrow, dl, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
      if_true]
    rw [heckeOp_of_descent H h hd, D.gen_gen, heckeOp_gen H h i]
    rfl

/-- **The first page for the constructed Hecke algebra**: its length filtration is
multiplicative, `gr_L H = NC`, and `d₀ = d_{NC}` on every `gr^p`. -/
theorem hecke_first_page :
    IsLengthFiltered D.zlen (heckeC H h) ∧
      topPart D.zlen (heckeC H h) = nilCoxeterTable D ∧
      ∀ (p : ℤ) (k : ℕ) (f : (Fin k → W) → W → R), InF D.zlen p f →
        proj D.zlen p (coordDiff (heckeC H h) f)
          = coordDiff (nilCoxeterTable D) (proj D.zlen p f) :=
  ⟨(isHeckeTable H h).isLengthFiltered, (isHeckeTable H h).topPart_eq_nilCoxeter,
    fun _ _ _ hf => (isHeckeTable H h).proj_coordDiff hf⟩

end HeckeExistenceData

/-- `T_s T_z` is determined by the Hecke rules. -/
theorem IsHeckeTable.gen_eq {D : CoxeterLengthData W I} {h : R} {c c' : W → W → W → R}
    (hc : IsHeckeTable D h c) (hc' : IsHeckeTable D h c') (i : I) (z v : W) :
    c (D.gen i) z v = c' (D.gen i) z v := by
  rcases D.len_gen_mul i z with hu | hd
  · rw [hc.gen_up i z v hu, hc'.gen_up i z v hu]
  · rw [hc.gen_down i z v hd, hc'.gen_down i z v hd]

/-- **Uniqueness.** Two Hecke tables on the same length data and the same `h` coincide:
`T_u = T_s T_{su}` determines `T_u T_w` by induction on `ℓ u`. -/
theorem IsHeckeTable.unique {D : CoxeterLengthData W I} {h : R} {c c' : W → W → W → R}
    (hc : IsHeckeTable D h c) (hc' : IsHeckeTable D h c') : c = c' := by
  have key : ∀ (m : ℕ) (u : W), D.len u = m → ∀ w v, c u w v = c' u w v := by
    intro m
    induction m with
    | zero =>
      intro u hu w v
      rw [D.eq_one_of_len_eq_zero u hu, hc.one_left, hc'.one_left]
    | succ m ih =>
      intro u hu w v
      obtain ⟨i, hi⟩ := D.exists_descent u (by omega)
      rw [hc.factor hi, hc'.factor hi]
      refine Finset.sum_congr rfl (fun z _ => ?_)
      rw [ih _ (by omega) w z, hc.gen_eq hc' i z v]
  funext u w v
  exact key _ u rfl w v

end FirstPage

end QOU.BraidKnot
