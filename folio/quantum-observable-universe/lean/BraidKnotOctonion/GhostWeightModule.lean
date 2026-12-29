import BraidKnotOctonion.SiteRMatrix

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The weight module `V₁ ⊕ V₀` of `U_q(sl₂)` and Jimbo's braiding with a trivial letter

`U = R³` has the letters `0, 1` of weight `−1, 1` and the trivial letter `2` of weight `0`: it is the direct sum of the
two-dimensional module and the trivial one.

* `ghostWt`: `U` as a weight module of `U_q(sl₂)`, `q = s²`;
* **`gBraid_eq`**: `gBraid s⁻¹ q q⁻¹ j` (that is `s⁻¹ Ř` on two real letters and the flip otherwise) is `P_j R_{j,j+1}`
  for this module. So Jimbo's matrix, normalised by `q^{−1/2}`, is the R-matrix of `U_q(sl₂)`, and the trivial letter
  does the rest.

Base ring: any commutative ring with `s` a unit.

-- Ref: [jimbo1986], [kassel1995] Ch. VIII.3.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SiteRMatrix

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands
  QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL
open scoped TensorProduct

variable {R : Type*} [CommRing R] {d n m : ℕ}

/-! ### Jimbo's operator on a word -/

theorem comp_swap_eq_iff {i j : Fin n} (c b : Fin n → Fin d) :
    b = c ∘ Equiv.swap i j ↔ (∀ x, x ≠ i → x ≠ j → c x = b x) ∧ b i = c j ∧ b j = c i := by
  constructor
  · rintro rfl
    exact ⟨fun x h h' => by rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne h h'],
      by rw [Function.comp_apply, Equiv.swap_apply_left], by rw [Function.comp_apply, Equiv.swap_apply_right]⟩
  · rintro ⟨h, h1, h2⟩
    funext x
    by_cases hi : x = i
    · subst hi; rw [Function.comp_apply, Equiv.swap_apply_left, h1]
    by_cases hj : x = j
    · subst hj; rw [Function.comp_apply, Equiv.swap_apply_right, h2]
    · rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hi hj, h x hi hj]

/-- **Jimbo's braiding on functions of words.** -/
theorem braidEnd_apply (q qi : R) (j : Fin m) (ψ : Tensor R d (m + 1)) (c : Fin (m + 1) → Fin d) :
    braidEnd q qi j ψ c =
      (if c j.castSucc = c j.succ then q else if c j.castSucc < c j.succ then q - qi else 0) * ψ c +
        if c j.castSucc = c j.succ then 0 else ψ (c ∘ Equiv.swap j.castSucc j.succ) := by
  have e : ∀ b, strandBraid (d := d) q qi j c b =
      (if b = c then (if c j.castSucc = c j.succ then q else if c j.castSucc < c j.succ then q - qi else 0) else 0) +
        if b = c ∘ Equiv.swap j.castSucc j.succ then (if c j.castSucc = c j.succ then 0 else 1) else 0 := by
    intro b
    have h1 : b = c ↔ (∀ x, x ≠ j.castSucc → x ≠ j.succ → c x = b x) ∧ c j.castSucc = b j.castSucc ∧
        c j.succ = b j.succ := by
      refine ⟨by rintro rfl; exact ⟨fun _ _ _ => rfl, rfl, rfl⟩, fun ⟨h, h1, h2⟩ => funext fun x => ?_⟩
      by_cases hi : x = j.castSucc
      · rw [hi, h1]
      by_cases hj : x = j.succ
      · rw [hj, h2]
      · exact (h x hi hj).symm
    rw [strandBraid, braidAt, embedPair_apply, rCheckN_apply]
    simp only [h1, comp_swap_eq_iff, Prod.mk.injEq]
    by_cases h : ∀ x, x ≠ j.castSucc → x ≠ j.succ → c x = b x
    · simp only [eq_true h, true_and, if_true]
      generalize c j.castSucc = x; generalize c j.succ = y
      generalize b j.castSucc = z; generalize b j.succ = w
      by_cases h1 : x = z
      · by_cases h2 : y = w
        · subst h1; subst h2
          by_cases h3 : x = y
          · simp [h3]
          · simp [h3, Ne.symm h3]
        · subst h1
          by_cases h3 : x = y
          · subst h3; simp [h2, Ne.symm h2]
          · simp only [h2, h3, Ne.symm h3, and_false, false_and, if_false, zero_add]
      · by_cases h3 : x = y
        · subst h3; simp [h1, Ne.symm h1]
        · simp only [h1, h3, false_and, if_false, zero_add, eq_comm (a := x), eq_comm (a := y), and_comm]
    · simp only [eq_false h, false_and, if_false, add_zero]
  rw [braidEnd, endOf_apply]
  simp only [e, add_mul, ite_mul, zero_mul, Finset.sum_add_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, if_true, one_mul]

/-! ### The module -/

/-- Multiplication by a function of the letter at `x`. -/
def dg (x : Fin n) (c : Fin d → R) : Module.End R (Tensor R d n) where
  toFun ψ a := c (a x) * ψ a
  map_add' _ _ := funext fun _ => mul_add _ _ _
  map_smul' _ _ := funext fun _ => mul_left_comm _ _ _

/-- The letter `v` at `x` is read from the letter `u`. -/
def mv (x : Fin n) (u v : Fin d) : Module.End R (Tensor R d n) where
  toFun ψ a := if a x = v then ψ (Function.update a x u) else 0
  map_add' _ _ := funext fun _ => by simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' _ _ := funext fun _ => by simp only [Pi.smul_apply]; split_ifs <;> simp

theorem dg_apply (x : Fin n) (c : Fin d → R) (ψ : Tensor R d n) (a) : dg x c ψ a = c (a x) * ψ a := rfl

theorem mv_apply (x : Fin n) (u v : Fin d) (ψ : Tensor R d n) (a) :
    mv x u v ψ a = if a x = v then ψ (Function.update a x u) else 0 := rfl

theorem dg_mul (x : Fin n) (c c' : Fin d → R) : dg x c * dg x c' = dg x fun u => c u * c' u :=
  LinearMap.ext fun _ => funext fun _ => (mul_assoc _ _ _).symm

theorem dg_one (x : Fin n) : dg x (fun _ : Fin d => (1 : R)) = 1 :=
  LinearMap.ext fun _ => funext fun _ => one_mul _

theorem dg_smul (x : Fin n) (r : R) (c : Fin d → R) : r • dg x c = dg x fun u => r * c u :=
  LinearMap.ext fun _ => funext fun _ => (mul_assoc _ _ _).symm

theorem dg_sub (x : Fin n) (c c' : Fin d → R) : dg x c - dg x c' = dg x fun u => c u - c' u :=
  LinearMap.ext fun _ => funext fun _ => (sub_mul _ _ _).symm

theorem dg_sum {ι : Type*} (S : Finset ι) (x : Fin n) (c : ι → Fin d → R) :
    ∑ i ∈ S, dg x (c i) = dg x fun u => ∑ i ∈ S, c i u :=
  LinearMap.ext fun ψ => funext fun a => by
    rw [LinearMap.sum_apply, Finset.sum_apply, dg_apply, Finset.sum_mul]; rfl

theorem mv_dg (x : Fin n) (u v : Fin d) (c : Fin d → R) : mv x u v * dg x c = c u • mv x u v :=
  LinearMap.ext fun ψ => funext fun a => by
    rw [Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply, mv_apply, mv_apply, dg_apply, Function.update_self]
    split_ifs <;> simp

theorem dg_mv (x : Fin n) (u v : Fin d) (c : Fin d → R) : dg x c * mv x u v = c v • mv x u v :=
  LinearMap.ext fun ψ => funext fun a => by
    rw [Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply, dg_apply, mv_apply]
    split_ifs with h
    · rw [h]; rfl
    · rw [mul_zero, smul_zero]

theorem mv_mv (x : Fin n) (u v w : Fin d) : (mv x v w * mv x u v : Module.End R (Tensor R d n)) = mv x u w :=
  LinearMap.ext fun ψ => funext fun a => by
    rw [Module.End.mul_apply, mv_apply, mv_apply, mv_apply, Function.update_self, if_pos rfl, Function.update_idem]

theorem mv_mv_ne (x : Fin n) {u v v' w : Fin d} (h : v' ≠ v) :
    (mv x v' w * mv x u v : Module.End R (Tensor R d n)) = 0 :=
  LinearMap.ext fun ψ => funext fun a => by
    rw [Module.End.mul_apply, mv_apply, mv_apply, Function.update_self, if_neg h, ite_self]; rfl

theorem mv_self (x : Fin n) (u : Fin d) :
    (mv x u u : Module.End R (Tensor R d n)) = dg x fun v => if v = u then 1 else 0 :=
  LinearMap.ext fun ψ => funext fun a => by
    rw [mv_apply, dg_apply]
    split_ifs with h
    · rw [one_mul, ← h, Function.update_eq_self]
    · rw [zero_mul]

variable {s si : R}

/-- The weights `−1, 1, 0` of the letters. -/
def lw (u : Fin 3) : ℤ := if u = 0 then -1 else if u = 1 then 1 else 0

/-- **`V₁ ⊕ V₀`, a weight module of `U_q(sl₂)`.** -/
noncomputable def ghostWt (hsi : s * si = 1) : WtRep hsi (Module.End R (Tensor R 3 1)) where
  E := mv 0 0 1
  F := mv 0 1 0
  Kp := dg 0 fun u => zpowOf s si hsi (2 * lw u)
  Km := dg 0 fun u => zpowOf s si hsi (-(2 * lw u))
  Kp_Km := by
    rw [dg_mul]
    simp only [zpowOf_mul, add_neg_cancel, zpowOf_zero]; exact dg_one 0
  Km_Kp := by
    rw [dg_mul]
    simp only [zpowOf_mul, neg_add_cancel, zpowOf_zero]; exact dg_one 0
  KE := by
    rw [dg_mv, smul_mul_assoc, mv_dg, smul_smul, zpowOf_mul,
      show 2 * lw 1 + -(2 * lw 0) = ((4 : ℕ) : ℤ) by decide, zpowOf_natCast, ← pow_mul]
  KF := by
    rw [dg_mv, smul_mul_assoc, mv_dg, smul_smul, zpowOf_mul,
      show 2 * lw 0 + -(2 * lw 1) = -((4 : ℕ) : ℤ) by decide, zpowOf_neg_natCast, ← pow_mul]
  EF := by
    rw [mv_mv, mv_mv, mv_self, mv_self, dg_sub, dg_sub, dg_smul]
    refine congrArg (dg 0) (funext fun u => ?_)
    have e2 : zpowOf s si hsi 2 = s ^ 2 := zpowOf_natCast s si hsi 2
    have e2' : zpowOf s si hsi (-2) = si ^ 2 := zpowOf_neg_natCast s si hsi 2
    fin_cases u
    · simp [lw, e2, e2']
    · simp [lw, e2, e2']
    · simp [lw]
  S := {-1, 1, 0}
  P a := dg 0 fun u => if lw u = a then 1 else 0
  P_mul a b := by
    rw [dg_mul]
    split_ifs with h
    · subst h
      refine congrArg (dg 0) (funext fun u => ?_)
      split_ifs <;> simp
    · refine LinearMap.ext fun ψ => funext fun c => ?_
      rw [dg_apply]
      split_ifs with h1 h2
      · exact absurd (h1.symm.trans h2) h
      all_goals simp
  P_sum := by
    rw [dg_sum, ← dg_one (0 : Fin 1)]
    refine congrArg (dg 0) (funext fun u => ?_)
    rw [Finset.sum_ite_eq, if_pos (by revert u; decide)]
  Kp_P a := by
    rw [dg_mul, dg_smul]
    refine congrArg (dg 0) (funext fun u => ?_)
    split_ifs with h
    · rw [h]
    · rw [mul_zero, mul_zero]
  E_P a := by
    rw [mv_dg, dg_mv]
    refine congrArg (· • _) (if_congr ?_ rfl rfl)
    simp only [lw]; constructor <;> intro h <;> simp at h ⊢ <;> omega
  F_P a := by
    rw [mv_dg, dg_mv]
    refine congrArg (· • _) (if_congr ?_ rfl rfl)
    simp only [lw]; constructor <;> intro h <;> simp at h ⊢ <;> omega

/-! ### The braiding -/

theorem siteEnd_dg (ι : Fin 1 ↪ Fin n) (c : Fin d → R) : siteEnd ι (dg 0 c) = dg (ι 0) c :=
  LinearMap.ext fun ψ => funext fun a => congrArg (fun z => c (a (ι 0)) * ψ z) (repl_self ι a)

theorem siteEnd_mv (ι : Fin 1 ↪ Fin n) (u v : Fin d) :
    siteEnd ι (mv 0 u v : Module.End R (Tensor R d 1)) = mv (ι 0) u v :=
  LinearMap.ext fun ψ => funext fun a => by
    change (if a (ι 0) = v then ψ (repl ι a (Function.update (a ∘ ι) 0 u)) else 0) = _
    refine if_congr Iff.rfl (congrArg ψ ((repl_eq_iff ι).2 ⟨fun x hx => ?_, funext fun t => ?_⟩)) rfl
    · rw [Function.update_of_ne (hx 0).symm]
    · rw [Subsingleton.elim t 0, Function.update_self, Function.comp_apply, Function.update_self]

/-- `gBraid` on functions of words, for two real letters and one trivial letter. -/
theorem gBraid_apply (s q qi : R) (j : Fin m) (ψ : Tensor R 3 (m + 1)) (c : Fin (m + 1) → Fin 3) :
    gBraid (d := 2) s q qi j ψ c =
      if c j.castSucc = 2 ∨ c j.succ = 2 then ψ (c ∘ Equiv.swap j.castSucc j.succ) else s * braidEnd q qi j ψ c := by
  have hreal : ∀ ψ c, (realE R 2 j.castSucc * realE R 2 j.succ) ψ c =
      if c j.castSucc = 2 ∨ c j.succ = 2 then 0 else ψ c := by
    intro ψ c
    rw [Module.End.mul_apply, realE_apply, realE_apply]
    change (if c j.castSucc = 2 then 0 else if c j.succ = 2 then 0 else ψ c) = _
    by_cases h1 : c j.castSucc = 2 <;> by_cases h2 : c j.succ = 2 <;> simp [h1, h2]
  have hs : ((c ∘ Equiv.swap j.castSucc j.succ) j.castSucc = 2 ∨ (c ∘ Equiv.swap j.castSucc j.succ) j.succ = 2) ↔
      (c j.castSucc = 2 ∨ c j.succ = 2) := by
    rw [Function.comp_apply, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right, or_comm]
  rw [gBraid, LinearMap.add_apply, Pi.add_apply, Module.End.mul_apply (_ • _), Module.End.mul_apply (permHom _ _ _ _),
    LinearMap.smul_apply, Pi.smul_apply, braidEnd_apply, permHom_apply]
  change _ + ((1 - realE R 2 j.castSucc * realE R 2 j.succ : Module.End R (Tensor R 3 (m + 1))) ψ)
    (c ∘ Equiv.swap j.castSucc j.succ) = _
  rw [LinearMap.sub_apply, Pi.sub_apply, Module.End.one_apply, hreal, hreal, braidEnd_apply]
  simp only [hs]
  split_ifs <;> simp

/-- **`s⁻¹ Ř` on two real letters and the flip otherwise is the braiding `P R` of `V₁ ⊕ V₀`.** -/
theorem gBraid_eq (hsi : s * si = 1) {N : ℕ} (hN : 1 ≤ N) (j : Fin m) {ι ι' : Fin 1 ↪ Fin (m + 1)}
    (hι : ι 0 = j.castSucc) (hι' : ι' 0 = j.succ) (h : Disj ι ι') :
    gBraid (d := 2) si (s ^ 2) (si ^ 2) j = permE R 3 (Equiv.swap j.castSucc j.succ) *
      blockR (k := 0) (l := 0) (ghostWt hsi) N ι ι' h := by
  have hE : (ghostWt (R := R) hsi).E ^ (1 + 1) = 0 := by
    rw [pow_two]; exact mv_mv_ne 0 (by decide)
  have hc1 : rcoefOf s si 1 = s ^ 2 - si ^ 2 := by
    simp [rcoefOf, qfactOf, qintOf]
  have hc0 : rcoefOf s si 0 = 1 := by simp [rcoefOf, qfactOf]
  let Θ : Module.End R (Tensor R 3 (m + 1)) := ∑ a ∈ ({-1, 1, 0} : Finset ℤ), ∑ b ∈ ({-1, 1, 0} : Finset ℤ),
    zpowOf s si hsi (a * b) •
      (dg j.castSucc (fun u => if lw u = a then 1 else 0) * dg j.succ fun u => if lw u = b then 1 else 0)
  have hR : blockR (k := 0) (l := 0) (ghostWt (R := R) hsi) N ι ι' h =
      Θ *
      (1 + (s ^ 2 - si ^ 2) • (mv j.castSucc 0 1 * mv j.succ 1 0)) := by
    rw [blockR, powWt, rmat_eq_of_le _ _ hN (Or.inl hE), rmat, map_mul]
    refine congrArg₂ (· * ·) ?_ ?_
    · rw [theta, map_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [map_sum]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [map_smul, pairHom_tmul]
      refine congrArg (_ • ·) (congrArg₂ (· * ·) ?_ ?_)
      · exact (siteEnd_dg ι _).trans (by rw [hι])
      · exact (siteEnd_dg ι' _).trans (by rw [hι'])
    · rw [rSum, Finset.sum_range_succ, Finset.sum_range_one, map_add, map_smul, map_smul, hc0, hc1, one_smul,
        pow_zero, pow_zero, pow_one, pow_one, pairHom_tmul, pairHom_tmul, map_one, map_one, one_mul]
      refine congrArg (fun z => 1 + _ • z) (congrArg₂ (· * ·) ?_ ?_)
      · exact (siteEnd_mv ι _ _).trans (by rw [hι])
      · exact (siteEnd_mv ι' _ _).trans (by rw [hι'])
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := _)).ne
  have hθ : ∀ (ψ : Tensor R 3 (m + 1)) c, Θ ψ c = zpowOf s si hsi (lw (c j.castSucc) * lw (c j.succ)) * ψ c := by
    intro ψ c
    have hm : ∀ u, lw u ∈ ({-1, 1, 0} : Finset ℤ) := by decide
    simp only [Θ, LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply, Pi.smul_apply, Module.End.mul_apply,
      dg_apply, smul_eq_mul, ite_mul, one_mul, zero_mul, mul_ite, mul_zero, Finset.sum_ite_eq, hm, if_true]
  refine LinearMap.ext fun ψ => funext fun c => ?_
  rw [hR, Module.End.mul_apply]
  change _ = (Θ * _) ψ (c ∘ _)
  rw [Module.End.mul_apply, hθ]
  have hup : Function.update (Function.update (c ∘ Equiv.swap j.castSucc j.succ) j.castSucc 0) j.succ 1 = c ↔
      c j.castSucc = 0 ∧ c j.succ = 1 := by
    refine ⟨fun e => ⟨?_, ?_⟩, fun ⟨h0, h1⟩ => funext fun x => ?_⟩
    · rw [← e, Function.update_of_ne hne, Function.update_self]
    · rw [← e, Function.update_self]
    · by_cases hj : x = j.succ
      · rw [hj, Function.update_self, h1]
      by_cases hi : x = j.castSucc
      · rw [hi, Function.update_of_ne hne, Function.update_self, h0]
      · rw [Function.update_of_ne hj, Function.update_of_ne hi, Function.comp_apply,
          Equiv.swap_apply_of_ne_of_ne hi hj]
  have hbr : (1 + (s ^ 2 - si ^ 2) • (mv j.castSucc 0 1 * mv j.succ 1 0 : Module.End R (Tensor R 3 (m + 1)))) ψ
      (c ∘ Equiv.swap j.castSucc j.succ) = ψ (c ∘ Equiv.swap j.castSucc j.succ) +
        if c j.castSucc = 0 ∧ c j.succ = 1 then (s ^ 2 - si ^ 2) * ψ c else 0 := by
    rw [LinearMap.add_apply, Pi.add_apply, Module.End.one_apply, LinearMap.smul_apply, Pi.smul_apply,
      Module.End.mul_apply, mv_apply, mv_apply, Function.update_of_ne hne.symm, Function.comp_apply, Function.comp_apply,
      Equiv.swap_apply_left, Equiv.swap_apply_right]
    by_cases h1 : c j.succ = 1
    · by_cases h0 : c j.castSucc = 0
      · rw [if_pos h1, if_pos h0, if_pos ⟨h0, h1⟩, hup.2 ⟨h0, h1⟩, smul_eq_mul]
      · rw [if_pos h1, if_neg h0, if_neg fun h => h0 h.1, smul_zero]
    · rw [if_neg h1, if_neg fun h => h1 h.2, smul_zero]
  rw [hbr, Function.comp_apply, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]
  have hz1 : zpowOf s si hsi 1 = s := by simpa using zpowOf_natCast s si hsi 1
  have hzm : zpowOf s si hsi (-1) = si := by simpa using zpowOf_neg_natCast s si hsi 1
  have hs : si * s ^ 2 = s := by rw [pow_two, ← mul_assoc, mul_comm si, hsi, one_mul]
  rw [gBraid_apply, braidEnd_apply]
  by_cases he : c j.castSucc = c j.succ
  · have hw : c ∘ Equiv.swap j.castSucc j.succ = c := ((comp_swap_eq_iff c c).2 ⟨fun _ _ _ => rfl, he, he.symm⟩).symm
    rw [hw, he]
    generalize c j.succ = v
    fin_cases v
    · simp [lw, hz1, ← mul_assoc, hs]
    · simp [lw, hz1, ← mul_assoc, hs]
    · simp [lw, zpowOf_zero]
  · generalize ψ (c ∘ Equiv.swap j.castSucc j.succ) = p
    generalize ψ c = p'
    generalize c j.castSucc = u at he ⊢
    generalize c j.succ = v at he ⊢
    fin_cases u <;> fin_cases v <;> first
      | exact absurd rfl he
      | (simp [lw, hzm, zpowOf_zero]; try ring)

end QOU.SchurWeyl.SiteRMatrix
