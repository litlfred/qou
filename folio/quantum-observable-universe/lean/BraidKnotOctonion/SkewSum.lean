import BraidKnotOctonion.PowerCommute

/-!
# Quantum `𝔤𝔩_d` on a run of factors, and Jimbo's braiding

`U = R^d ⊕ R`, with the last letter trivial. For diagonal operators `g, h` and a one-letter move `x : u ↦ v`, put on the
`n` factors from `a` on

  `skew u v g h a n = Σ_i h ⊗ … ⊗ h ⊗ x_i ⊗ g ⊗ … ⊗ g`.

* `skew_add`: the sum over a run is the coproduct of the sums over two runs;
* `Sk`: what `x, g, h` must satisfy on two factors; `sk_tor`: the generators `E_p` and `F_p` of `U_q(𝔤𝔩_d)` satisfy it;
* **`commute_skew`**: Jimbo's braiding of two neighbours in the run commutes with `skew`, for every `d`.

Base ring: any commutative ring.

-- Ref: [jimbo1986]; [kassel1995] Ch. VIII.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace QOU.SchurWeyl.SkewSum

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
  QOU.SchurWeyl.SiteRMatrix

variable {R : Type*} [CommRing R] {d L : ℕ}

/-! ### The operators on a run of factors -/

/-- The diagonal operator `g` at the factor `i`. -/
def dgAt (g : Fin d → R) (i : ℕ) : Module.End R (Tensor R d L) := if h : i < L then dg ⟨i, h⟩ g else 1

/-- The move `u ↦ v` at the factor `i`. -/
def mvAt (u v : Fin d) (i : ℕ) : Module.End R (Tensor R d L) := if h : i < L then mv ⟨i, h⟩ u v else 0

/-- `g ⊗ … ⊗ g` on the `n` factors from `a` on. -/
def grp (g : Fin d → R) : ℕ → ℕ → Module.End R (Tensor R d L)
  | _, 0 => 1
  | a, n + 1 => dgAt g a * grp g (a + 1) n

/-- `Σ_i h ⊗ … ⊗ h ⊗ x_i ⊗ g ⊗ … ⊗ g` on the `n` factors from `a` on. -/
def skew (u v : Fin d) (g h : Fin d → R) : ℕ → ℕ → Module.End R (Tensor R d L)
  | _, 0 => 0
  | a, n + 1 => mvAt u v a * grp g (a + 1) n + dgAt h a * skew u v g h (a + 1) n

variable {u v : Fin d} {g h : Fin d → R}

theorem grp_add (a m n : ℕ) : (grp g a (m + n) : Module.End R (Tensor R d L)) = grp g a m * grp g (a + m) n := by
  induction m generalizing a with
  | zero => rw [Nat.zero_add]; exact (one_mul _).symm
  | succ m ih =>
    rw [show m + 1 + n = m + n + 1 by omega, grp, ih, grp, mul_assoc, show a + 1 + m = a + (m + 1) by omega]

/-- **The coproduct.** -/
theorem skew_add (a m n : ℕ) : (skew u v g h a (m + n) : Module.End R (Tensor R d L)) =
    skew u v g h a m * grp g (a + m) n + grp h a m * skew u v g h (a + m) n := by
  induction m generalizing a with
  | zero => rw [Nat.zero_add, skew, grp, zero_mul, zero_add, one_mul]; rfl
  | succ m ih =>
    rw [show m + 1 + n = m + n + 1 by omega, skew, ih, skew, grp, grp_add, show a + 1 + m = a + (m + 1) by omega]
    simp only [add_mul, mul_add, mul_assoc, add_assoc]

/-! ### Moving a run -/

section Sites

variable {N : ℕ} (ι : Fin N ↪ Fin L) {a : ℕ} (hι : ∀ x, ((ι x : Fin L) : ℕ) = a + x)

include hι

theorem siteEnd_dgAt {i : ℕ} (hi : i < N) : siteEnd ι (dgAt g i) = dgAt g (a + i) := by
  have e := hι ⟨i, hi⟩
  have hL : a + i < L := by have := (ι ⟨i, hi⟩).2; simp only at e; omega
  rw [dgAt, dif_pos hi, dgAt, dif_pos hL, show (dg ⟨i, hi⟩ g : Module.End R (Tensor R d N)) = _ from (siteEnd_dg (one ⟨i, hi⟩) g).symm,
    siteEnd_siteEnd, siteEnd_dg]
  exact congrArg (dg · g) (Fin.ext e)

theorem siteEnd_mvAt {i : ℕ} (hi : i < N) : siteEnd ι (mvAt u v i : Module.End R (Tensor R d N)) = mvAt u v (a + i) := by
  have e := hι ⟨i, hi⟩
  have hL : a + i < L := by have := (ι ⟨i, hi⟩).2; simp only at e; omega
  rw [mvAt, dif_pos hi, mvAt, dif_pos hL, show (mv ⟨i, hi⟩ u v : Module.End R (Tensor R d N)) = _ from (siteEnd_mv (one ⟨i, hi⟩) u v).symm,
    siteEnd_siteEnd, siteEnd_mv]
  exact congrArg (mv · u v) (Fin.ext e)

theorem siteEnd_grp (n : ℕ) : ∀ b, b + n ≤ N → siteEnd ι (grp g b n) = grp g (a + b) n := by
  induction n with
  | zero => exact fun _ _ => map_one _
  | succ n ih => intro b hb; rw [grp, map_mul, siteEnd_dgAt ι hι (by omega), ih _ (by omega)]; rfl

theorem siteEnd_skew (n : ℕ) : ∀ b, b + n ≤ N →
    siteEnd ι (skew u v g h b n : Module.End R (Tensor R d N)) = skew u v g h (a + b) n := by
  induction n with
  | zero => exact fun _ _ => map_zero _
  | succ n ih =>
    intro b hb
    rw [skew, map_add, map_mul, map_mul, siteEnd_dgAt ι hι (by omega), siteEnd_mvAt ι hι (by omega), ih _ (by omega),
      siteEnd_grp ι hι _ _ (by omega)]; rfl

end Sites

/-! ### Jimbo's braiding -/

section Braid

variable {m : ℕ} {t q qi : R}

/-- **Jimbo's braiding with trivial letters, on functions of words.** -/
theorem gBraid_eval (j : Fin m) (ψ : Tensor R (d + 1) (m + 1)) (c : Fin (m + 1) → Fin (d + 1)) :
    gBraid t q qi j ψ c = if c j.castSucc = Fin.last d ∨ c j.succ = Fin.last d then ψ (c ∘ Equiv.swap j.castSucc j.succ)
      else t * braidEnd q qi j ψ c := by
  have hreal : ∀ ψ c, (realE R d j.castSucc * realE R d j.succ) ψ c =
      if c j.castSucc = Fin.last d ∨ c j.succ = Fin.last d then 0 else ψ c := by
    intro ψ c
    rw [Module.End.mul_apply, realE_apply, realE_apply]
    by_cases h1 : c j.castSucc = Fin.last d <;> by_cases h2 : c j.succ = Fin.last d <;> simp [h1, h2]
  have h1 : (c ∘ Equiv.swap j.castSucc j.succ) j.castSucc = c j.succ := by
    rw [Function.comp_apply, Equiv.swap_apply_left]
  have h2 : (c ∘ Equiv.swap j.castSucc j.succ) j.succ = c j.castSucc := by
    rw [Function.comp_apply, Equiv.swap_apply_right]
  rw [gBraid, LinearMap.add_apply, Module.End.mul_apply (t • _), Module.End.mul_apply (permHom _ _ _ _), permHom_apply]
  change t * braidEnd q qi j _ c + (ψ (c ∘ _) - (realE R d j.castSucc * realE R d j.succ) ψ (c ∘ _)) = _
  rw [hreal, h1, h2, braidEnd_apply, braidEnd_apply, hreal, hreal, h1, h2]
  by_cases h3 : c j.castSucc = Fin.last d ∨ c j.succ = Fin.last d
  · rw [if_pos h3, if_pos h3, if_pos h3.symm]; simp
  · rw [if_neg h3, if_neg h3]
    simp only [if_neg fun h : c j.succ = Fin.last d ∨ c j.castSucc = Fin.last d => h3 h.symm]
    rw [sub_self, add_zero]

/-- `x, g, h` with the braiding of two factors: `x ⊗ g + h ⊗ x`, `g ⊗ g` and `h ⊗ h` commute with it. -/
structure Sk (t q qi : R) (u v : Fin (d + 1)) (g h : Fin (d + 1) → R) : Prop where
  x : ∀ (m : ℕ) (j : Fin m), Commute (gBraid t q qi j)
    (mv j.castSucc u v * dg j.succ g + dg j.castSucc h * mv j.succ u v)

/-- `g ⊗ g` commutes with the braiding. -/
theorem commute_gBraid_dg (j : Fin m) (g : Fin (d + 1) → R) :
    Commute (gBraid t q qi j) (dg j.castSucc g * dg j.succ g) := LinearMap.ext fun ψ => funext fun c => by
  simp only [Module.End.mul_apply, gBraid_eval, dg_apply, braidEnd_apply, Function.comp_apply (f := c),
    Equiv.swap_apply_left, Equiv.swap_apply_right]
  split_ifs <;> ring

/-- The braiding of `j, j+1` commutes with what acts at other sites. -/
theorem commute_gBraid_siteEnd {k : ℕ} (j : Fin m) {ι : Fin k ↪ Fin (m + 1)}
    (h : ∀ s, ι s ≠ j.castSucc ∧ ι s ≠ j.succ) (Y : Module.End R (Tensor R (d + 1) k)) :
    Commute (gBraid t q qi j) (siteEnd ι Y) := by
  let ε : Fin 2 ↪ Fin (m + 1) := ⟨![j.castSucc, j.succ], fun a b e => by
    have := (Fin.castSucc_lt_succ (i := j)).ne
    fin_cases a <;> fin_cases b <;> simp_all⟩
  rw [← siteEnd_gBraid ε t q qi (i := (0 : Fin 1)) (j := j) rfl rfl]
  refine siteEnd_commute (fun a s => ?_) _ _
  fin_cases a
  · exact (h s).1.symm
  · exact (h s).2.symm

theorem commute_gBraid_dgAt (j : Fin m) {i : ℕ} (h1 : i ≠ j) (h2 : i ≠ j + 1) (g : Fin (d + 1) → R) :
    Commute (gBraid t q qi j) (dgAt g i) := by
  rw [dgAt]
  split_ifs with hi
  · rw [show (dg ⟨i, hi⟩ g : Module.End R (Tensor R (d + 1) (m + 1))) = _ from (siteEnd_dg (one ⟨i, hi⟩) g).symm]
    exact commute_gBraid_siteEnd j (fun _ => ⟨fun e => h1 (congrArg Fin.val e), fun e => h2 (congrArg Fin.val e)⟩) _
  · exact Commute.one_right _

theorem commute_gBraid_mvAt (j : Fin m) {i : ℕ} (h1 : i ≠ j) (h2 : i ≠ j + 1) (u v : Fin (d + 1)) :
    Commute (gBraid t q qi j) (mvAt u v i) := by
  rw [mvAt]
  split_ifs with hi
  · rw [show (mv ⟨i, hi⟩ u v : Module.End R (Tensor R (d + 1) (m + 1))) = _ from (siteEnd_mv (one ⟨i, hi⟩) u v).symm]
    exact commute_gBraid_siteEnd j (fun _ => ⟨fun e => h1 (congrArg Fin.val e), fun e => h2 (congrArg Fin.val e)⟩) _
  · exact Commute.zero_right _

theorem commute_gBraid_grp (j : Fin m) (g : Fin (d + 1) → R) (n : ℕ) :
    ∀ a, (a + n ≤ j ∨ (j : ℕ) + 1 < a) → Commute (gBraid t q qi j) (grp g a n) := by
  induction n with
  | zero => exact fun _ _ => Commute.one_right _
  | succ n ih =>
    exact fun a ha => (commute_gBraid_dgAt j (by omega) (by omega) g).mul_right (ih _ (by omega))

theorem commute_gBraid_skew (j : Fin m) (u v : Fin (d + 1)) (g h : Fin (d + 1) → R) (n : ℕ) :
    ∀ a, (a + n ≤ j ∨ (j : ℕ) + 1 < a) → Commute (gBraid t q qi j) (skew u v g h a n) := by
  induction n with
  | zero => exact fun _ _ => Commute.zero_right _
  | succ n ih =>
    exact fun a ha => ((commute_gBraid_mvAt j (by omega) (by omega) u v).mul_right
      (commute_gBraid_grp j g n _ (by omega))).add_right
      ((commute_gBraid_dgAt j (by omega) (by omega) h).mul_right (ih _ (by omega)))

/-- **Jimbo's braiding of two neighbours of the run commutes with `Σ_i h ⊗ … ⊗ x_i ⊗ … ⊗ g`.** -/
theorem commute_skew {u v : Fin (d + 1)} {g h : Fin (d + 1) → R} (H : Sk t q qi u v g h) (j : Fin m) {a n : ℕ}
    (h1 : a ≤ j) (h2 : (j : ℕ) + 1 < a + n) : Commute (gBraid t q qi j) (skew u v g h a n) := by
  obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le h1
  obtain ⟨r', rfl⟩ : ∃ r', n = r + (2 + r') := ⟨n - r - 2, by omega⟩
  have e1 : ∀ g : Fin (d + 1) → R, (dgAt g (a + r) : Module.End R (Tensor R (d + 1) (m + 1))) = dg j.castSucc g := fun g => by
    rw [dgAt, dif_pos (by omega)]; exact congrArg (dg · g) (Fin.ext hr.symm)
  have e2 : ∀ g : Fin (d + 1) → R, (dgAt g (a + r + 1) : Module.End R (Tensor R (d + 1) (m + 1))) = dg j.succ g := fun g => by
    rw [dgAt, dif_pos (by omega)]; exact congrArg (dg · g) (Fin.ext (by simp; omega))
  have e3 : (mvAt u v (a + r) : Module.End R (Tensor R (d + 1) (m + 1))) = mv j.castSucc u v := by
    rw [mvAt, dif_pos (by omega)]; exact congrArg (mv · u v) (Fin.ext hr.symm)
  have e4 : (mvAt u v (a + r + 1) : Module.End R (Tensor R (d + 1) (m + 1))) = mv j.succ u v := by
    rw [mvAt, dif_pos (by omega)]; exact congrArg (mv · u v) (Fin.ext (by simp; omega))
  have f1 : ∀ g : Fin (d + 1) → R, (grp g (a + r) 2 : Module.End R (Tensor R (d + 1) (m + 1))) = dg j.castSucc g * dg j.succ g :=
    fun g => by rw [grp, grp, grp, mul_one, e1, e2]
  have f2 : (skew u v g h (a + r) 2 : Module.End R (Tensor R (d + 1) (m + 1))) =
      mv j.castSucc u v * dg j.succ g + dg j.castSucc h * mv j.succ u v := by
    rw [skew, skew, skew, grp, grp, grp, mul_one, mul_zero, add_zero, mul_one, e1, e2, e3, e4]
  rw [skew_add, skew_add, grp_add, f1, f1, f2]
  have c1 := commute_gBraid_dg (t := t) (q := q) (qi := qi) j g
  have c2 := commute_gBraid_dg (t := t) (q := q) (qi := qi) j h
  exact ((commute_gBraid_skew j u v g h _ _ (by omega)).mul_right
      (c1.mul_right (commute_gBraid_grp j g _ _ (by omega)))).add_right
    ((commute_gBraid_grp j h _ _ (by omega)).mul_right
      (((H.x _ j).mul_right (commute_gBraid_grp j g _ _ (by omega))).add_right
        (c2.mul_right (commute_gBraid_skew j u v g h _ _ (by omega)))))

/-- `q` at the letter `v`, `qi` at the letter `u`, `1` elsewhere. -/
def tor (q qi : R) (u v c : Fin d) : R := if c = v then q else if c = u then qi else 1

variable (h1 : q * qi = 1)

include h1

/-- The generators of `U_q(𝔤𝔩_d)` on two factors: `E` with `g = K`, `h = 1`, and `F` with `g = 1`, `h = K⁻¹`. -/
theorem sk_tor {u v : Fin (d + 1)} (hu : u ≠ Fin.last d) (hv : v ≠ Fin.last d) {g h : Fin (d + 1) → R}
    (H : ((v : ℕ) = u + 1 ∧ g = tor q qi u v ∧ h = fun _ => 1) ∨ ((u : ℕ) = v + 1 ∧ g = (fun _ => 1) ∧ h = tor q qi u v)) :
    Sk t q qi u v g h := by
  refine ⟨fun m j => LinearMap.ext fun ψ => funext fun c => ?_⟩
  have hne : j.succ ≠ j.castSucc := (Fin.castSucc_lt_succ (i := j)).ne'
  have s1 : ∀ w, Function.update (c ∘ Equiv.swap j.castSucc j.succ) j.castSucc w =
      Function.update c j.succ w ∘ Equiv.swap j.castSucc j.succ := fun w => by
    rw [Function.update_comp_equiv, Equiv.symm_swap, Equiv.swap_apply_right]
  have s2 : ∀ w, Function.update (c ∘ Equiv.swap j.castSucc j.succ) j.succ w =
      Function.update c j.castSucc w ∘ Equiv.swap j.castSucc j.succ := fun w => by
    rw [Function.update_comp_equiv, Equiv.symm_swap, Equiv.swap_apply_left]
  have fix : ∀ b : Fin (m + 1) → Fin (d + 1), b j.castSucc = b j.succ → b ∘ Equiv.swap j.castSucc j.succ = b := fun b hb =>
    funext fun x => by
      rw [Function.comp_apply, Equiv.swap_apply_def]
      split_ifs with e e' <;> simp_all
  rw [Module.End.mul_apply, Module.End.mul_apply, gBraid_eval, braidEnd_apply]
  simp only [LinearMap.add_apply, Pi.add_apply, Module.End.mul_apply, mv_apply, dg_apply, gBraid_eval, braidEnd_apply,
    Function.update_self, Function.update_of_ne hne, Function.update_of_ne hne.symm, s1, s2, Function.comp_apply (f := c),
    Equiv.swap_apply_left, Equiv.swap_apply_right]
  have f1 := fix (Function.update c j.castSucc u)
  have f2 := fix (Function.update c j.succ u)
  have f3 : c j.castSucc = c j.succ → Function.update c j.castSucc u ∘ Equiv.swap j.castSucc j.succ =
      Function.update c j.succ u := fun e => by rw [← s2, fix c e]
  have f4 : c j.castSucc = c j.succ → Function.update c j.succ u ∘ Equiv.swap j.castSucc j.succ =
      Function.update c j.castSucc u := fun e => by rw [← s1, fix c e]
  rw [Function.update_self, Function.update_of_ne hne] at f1
  rw [Function.update_self, Function.update_of_ne hne.symm] at f2
  have g1 : Function.update c j.succ u j.succ = u := Function.update_self _ _ _
  have g2 : (Function.update c j.succ u ∘ Equiv.swap j.castSucc j.succ) j.succ = c j.castSucc := by
    rw [Function.comp_apply, Equiv.swap_apply_right, Function.update_of_ne hne.symm]
  generalize Function.update c j.castSucc u = A at f1 f3 f4 ⊢
  generalize Function.update c j.succ u = B at f2 f3 f4 g1 g2 ⊢
  generalize A ∘ Equiv.swap j.castSucc j.succ = A' at f1 f3 ⊢
  generalize B ∘ Equiv.swap j.castSucc j.succ = B' at f2 f4 g2 ⊢
  generalize c j.castSucc = a at f1 f2 f3 f4 g2 ⊢
  generalize c j.succ = b at f1 f2 f3 f4 ⊢
  have hu' : (u : ℕ) ≠ d := fun e => hu (Fin.ext e)
  have hv' : (v : ℕ) ≠ d := fun e => hv (Fin.ext e)
  rcases H with ⟨huv, rfl, rfl⟩ | ⟨huv, rfl, rfl⟩ <;>
  · have huv' : u ≠ v := fun e => by rw [e] at huv; omega
    by_cases ha : a = v <;> by_cases hb : b = v
    · subst ha; subst hb
      rw [f3 rfl, f4 rfl]
      simp [tor, g1, g2, hv, hu, huv', huv'.symm, Fin.lt_def, huv]
      try first | ring1 | linear_combination t * ψ A * h1 | linear_combination -t * ψ A * h1 | linear_combination t * ψ B * h1 | linear_combination -t * ψ B * h1
    · subst ha
      by_cases hb' : b = u
      · subst hb'
        rw [f1 rfl]
        simp [tor, g1, g2, hv, hu, huv', huv'.symm, Fin.lt_def, huv]
        try first | ring1 | linear_combination t * ψ A * h1 | linear_combination -t * ψ A * h1 | linear_combination t * ψ B * h1 | linear_combination -t * ψ B * h1
      · by_cases hd : b = Fin.last d
        · subst hd; simp [tor, g1, g2, hv, hu, huv', huv'.symm, hb, hb', Ne.symm hv, Ne.symm hu]
        · have e1 : (u < b ↔ a < b) := by
            rw [Fin.lt_def, Fin.lt_def]
            have := fun e => hb (Fin.ext e); have := fun e => hb' (Fin.ext e); omega
          simp [tor, g1, g2, hv, hu, huv', huv'.symm, hb, hb', hd, Ne.symm hb, Ne.symm hb', e1]
          try first | ring1 | linear_combination t * ψ A * h1 | linear_combination -t * ψ A * h1 | linear_combination t * ψ B * h1 | linear_combination -t * ψ B * h1
    · subst hb
      by_cases ha' : a = u
      · subst ha'
        rw [f2 rfl]
        simp [tor, g1, g2, hv, hu, huv', huv'.symm, Fin.lt_def, huv]
        try first | ring1 | linear_combination t * ψ A * h1 | linear_combination -t * ψ A * h1 | linear_combination t * ψ B * h1 | linear_combination -t * ψ B * h1
      · by_cases hd : a = Fin.last d
        · subst hd; simp [tor, g1, g2, hv, hu, huv', huv'.symm, ha, ha', Ne.symm hv, Ne.symm hu]
        · have e1 : (a < u ↔ a < b) := by
            rw [Fin.lt_def, Fin.lt_def]
            have := fun e => ha (Fin.ext e); have := fun e => ha' (Fin.ext e); omega
          simp [tor, g1, g2, hv, hu, huv', huv'.symm, ha, ha', hd, Ne.symm ha, Ne.symm ha', e1]
          try first | ring1 | linear_combination t * ψ A * h1 | linear_combination -t * ψ A * h1 | linear_combination t * ψ B * h1 | linear_combination -t * ψ B * h1
    · simp [ha, hb]

end Braid

end QOU.SchurWeyl.SkewSum
