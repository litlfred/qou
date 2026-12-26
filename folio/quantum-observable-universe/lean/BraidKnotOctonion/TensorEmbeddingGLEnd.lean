/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.TensorEmbeddingGL

/-!
# Jimbo's `gl_d` braiding on `V^{⊗n}` as operators

The same braiding as `TensorEmbeddingGL`, built directly in `Module.End` over a commutative
ring, with no coordinate matrices. `V^{⊗n}` is the free module on words `Fin n → Fin d`, and
the braiding at sites `i`, `j` is defined on the word basis:

* equal letters: `Ř δ_a = q δ_a`;
* `a i < a j`: `Ř δ_a = δ_{a∘(i j)} + (q - qi) δ_a`;
* `a i > a j`: `Ř δ_a = δ_{a∘(i j)}`.

## Main results

* `yangBaxter`: the braid relation on `V^{⊗3}`, checked on basis words.
* `braidAtE_sq` / `isHeckeGenerator_braidAtE`: the Hecke quadratic `Ř² = (q - qi) Ř + 1`.
* `braidAtE_commute`: braidings at disjoint site pairs commute.
* `braidAtE_braid`: the braid relation at any three distinct sites, read from `yangBaxter`
  through the three-site embedding `embed3` at each basis word.
* `heckeActionGLE`: the algebra map `H_{m+1}(q) → End(V^{⊗(m+1)})`, `σ_a ↦ Ř_{a,a+1}`.
* `toMatrix'_braidAtE`, `toMatrix'_strandBraidE`: in the word basis these are the matrices
  `braidAt`, `strandBraid` of `TensorEmbeddingGL`, the bridge for coordinate consumers.
-/

namespace QOU.IwahoriHecke.TensorEmbedGLEnd

open QOU.MathlibExt.SkeinRelation

variable {R : Type*} [CommRing R] {d : ℕ} (q qi : R)

/-- The basis vector `δ_v`. -/
abbrev δ {ι : Type*} [DecidableEq ι] (v : ι) : ι → R := Pi.single v 1

/-- The value of Jimbo's `Ř` on `e_x ⊗ e_y`, as a combination of the basis vectors `δ_s` and
`δ_{s'}` that carry `(x, y)` and `(y, x)` in two chosen slots. -/
def rVal {ι : Type*} [DecidableEq ι] (x y : Fin d) (s s' : ι) : ι → R :=
  if x = y then q • δ s else if x < y then δ s' + (q - qi) • δ s else δ s'

/-! ### Three sites -/

/-- `Ř ⊗ id` on `V^{⊗3}`, `V = Fin d → R`. -/
noncomputable def r1 : Module.End R (Fin d × Fin d × Fin d → R) :=
  (Pi.basisFun R _).constr R fun t => rVal q qi t.1 t.2.1 t (t.2.1, t.1, t.2.2)

/-- `id ⊗ Ř` on `V^{⊗3}`. -/
noncomputable def r2 : Module.End R (Fin d × Fin d × Fin d → R) :=
  (Pi.basisFun R _).constr R fun t => rVal q qi t.2.1 t.2.2 t (t.1, t.2.2, t.2.1)

theorem r1_δ (t : Fin d × Fin d × Fin d) :
    r1 q qi (δ t) = rVal q qi t.1 t.2.1 t (t.2.1, t.1, t.2.2) := by
  rw [r1, show (δ t : _ → R) = Pi.basisFun R _ t from (Pi.basisFun_apply R _ t).symm,
    Module.Basis.constr_basis]

theorem r2_δ (t : Fin d × Fin d × Fin d) :
    r2 q qi (δ t) = rVal q qi t.2.1 t.2.2 t (t.1, t.2.2, t.2.1) := by
  rw [r2, show (δ t : _ → R) = Pi.basisFun R _ t from (Pi.basisFun_apply R _ t).symm,
    Module.Basis.constr_basis]

section cases
variable {q qi}
theorem c1_self (a c : Fin d) : r1 q qi (δ (a, a, c)) = q • δ (a, a, c) := by
  rw [r1_δ]; simp [rVal]
theorem c1_lt {a b : Fin d} (c : Fin d) (h : a < b) :
    r1 q qi (δ (a, b, c)) = δ (b, a, c) + (q - qi) • δ (a, b, c) := by
  rw [r1_δ]; simp [rVal, h, h.ne]
theorem c1_gt {a b : Fin d} (c : Fin d) (h : b < a) : r1 q qi (δ (a, b, c)) = δ (b, a, c) := by
  rw [r1_δ]; simp [rVal, h.ne', not_lt.mpr h.le]
theorem c2_self (a b : Fin d) : r2 q qi (δ (a, b, b)) = q • δ (a, b, b) := by
  rw [r2_δ]; simp [rVal]
theorem c2_lt {b c : Fin d} (a : Fin d) (h : b < c) :
    r2 q qi (δ (a, b, c)) = δ (a, c, b) + (q - qi) • δ (a, b, c) := by
  rw [r2_δ]; simp [rVal, h, h.ne]
theorem c2_gt {b c : Fin d} (a : Fin d) (h : c < b) : r2 q qi (δ (a, b, c)) = δ (a, c, b) := by
  rw [r2_δ]; simp [rVal, h.ne', not_lt.mpr h.le]
end cases

/-- Two operators on functions on a finite type agree if they agree on every `δ`. -/
theorem ext_δ {ι : Type*} [Fintype ι] [DecidableEq ι] {A B : Module.End R (ι → R)}
    (h : ∀ v : ι, A (δ v) = B (δ v)) : A = B :=
  (Pi.basisFun R ι).ext fun v => by simpa only [Pi.basisFun_apply] using h v

set_option maxHeartbeats 2000000 in
/-- **The Yang–Baxter equation** `Ř₁Ř₂Ř₁ = Ř₂Ř₁Ř₂` on `V^{⊗3}`, on operators. -/
theorem yangBaxter (hqi : q * qi = 1) :
    r1 (d := d) q qi * r2 q qi * r1 q qi = r2 q qi * r1 q qi * r2 q qi := by
  apply ext_δ
  rintro ⟨a, b, c⟩
  simp only [Module.End.mul_apply]
  rcases lt_trichotomy a b with h1 | h1 | h1 <;> rcases lt_trichotomy b c with h2 | h2 | h2 <;>
    rcases lt_trichotomy a c with h3 | h3 | h3 <;> (try subst_vars) <;>
    (try (exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega)) <;>
    simp (disch := (simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega)) only
      [c1_self, c1_lt, c1_gt, c2_self, c2_lt, c2_gt, map_add, map_smul, smul_add, smul_smul] <;>
    match_scalars <;>
    first | ring1 | linear_combination (q - qi) * hqi | linear_combination (qi - q) * hqi | linear_combination hqi | linear_combination -hqi

/-! ### `n` sites -/

section Sites

variable {n : ℕ}

/-- **Jimbo's `Ř` at sites `i` and `j`** of `V^{⊗n}`, as an operator on functions of words:
`e_a ↦ q e_a` if `a_i = a_j`, `e_{a∘(i j)} + (q − qi) e_a` if `a_i < a_j`, `e_{a∘(i j)}` if
`a_i > a_j`. -/
noncomputable def braidAtE (i j : Fin n) : Module.End R ((Fin n → Fin d) → R) :=
  (Pi.basisFun R _).constr R fun a => rVal q qi (a i) (a j) a (a ∘ Equiv.swap i j)

theorem braidAtE_δ (i j : Fin n) (a : Fin n → Fin d) :
    braidAtE q qi i j (δ a) = rVal q qi (a i) (a j) a (a ∘ Equiv.swap i j) := by
  rw [braidAtE, show (δ a : _ → R) = Pi.basisFun R _ a from (Pi.basisFun_apply R _ a).symm,
    Module.Basis.constr_basis]

theorem comp_swap_comp_swap (a : Fin n → Fin d) (i j : Fin n) :
    a ∘ Equiv.swap i j ∘ Equiv.swap i j = a := by
  funext x; simp

/-- **The Hecke quadratic** `Ř_{ij}² = (q − qi) Ř_{ij} + 1`. -/
theorem braidAtE_sq (hqi : q * qi = 1) (i j : Fin n) :
    braidAtE (d := d) q qi i j * braidAtE q qi i j = (q - qi) • braidAtE q qi i j + 1 := by
  apply ext_δ
  intro a
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
    Module.End.one_apply, braidAtE_δ]
  rcases lt_trichotomy (a i) (a j) with h | h | h
  · have h1 : ¬ a i = a j := h.ne
    have h2 : ¬ a j = a i := h.ne'
    have h3 : ¬ a j < a i := not_lt.mpr h.le
    simp only [rVal, if_neg h1, if_pos h, map_add, map_smul, braidAtE_δ, Function.comp_apply,
      Equiv.swap_apply_left, Equiv.swap_apply_right, if_neg h2, if_neg h3,
      Function.comp_assoc, comp_swap_comp_swap]
    match_scalars <;> ring
  · simp only [rVal, if_pos h, map_smul, braidAtE_δ]
    match_scalars; linear_combination hqi
  · have h1 : ¬ a i = a j := h.ne'
    have h3 : ¬ a i < a j := not_lt.mpr h.le
    simp only [rVal, if_neg h1, if_neg h3, braidAtE_δ, Function.comp_apply,
      Equiv.swap_apply_left, Equiv.swap_apply_right, if_neg h.ne, if_pos h,
      Function.comp_assoc, comp_swap_comp_swap]
    match_scalars <;> ring

theorem isHeckeGenerator_braidAtE (hqi : q * qi = 1) (i j : Fin n) :
    IsHeckeGenerator q qi (braidAtE (d := d) q qi i j) := by
  show braidAtE q qi i j * braidAtE q qi i j = algebraMap R _ (q - qi) * braidAtE q qi i j + 1
  rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  exact braidAtE_sq q qi hqi i j

theorem comp_swap_apply_of_ne (a : Fin n → Fin d) {i j x : Fin n} (hi : x ≠ i) (hj : x ≠ j) :
    (a ∘ Equiv.swap i j) x = a x := by
  simp [Equiv.swap_apply_of_ne_of_ne hi hj]

/-- **Far commutation**: braidings at disjoint pairs of sites commute. -/
theorem braidAtE_commute {i j k l : Fin n} (hki : k ≠ i) (hkj : k ≠ j) (hli : l ≠ i)
    (hlj : l ≠ j) :
    braidAtE (d := d) q qi i j * braidAtE q qi k l
      = braidAtE q qi k l * braidAtE q qi i j := by
  apply ext_δ
  intro a
  have hsw : a ∘ Equiv.swap k l ∘ Equiv.swap i j = a ∘ Equiv.swap i j ∘ Equiv.swap k l := by
    funext x
    simp only [Function.comp_apply, Equiv.swap_apply_def]
    split_ifs <;> subst_vars <;> simp_all
  have e1 : (a ∘ Equiv.swap k l) i = a i := comp_swap_apply_of_ne a hki.symm hli.symm
  have e2 : (a ∘ Equiv.swap k l) j = a j := comp_swap_apply_of_ne a hkj.symm hlj.symm
  have e3 : (a ∘ Equiv.swap i j) k = a k := comp_swap_apply_of_ne a hki hkj
  have e4 : (a ∘ Equiv.swap i j) l = a l := comp_swap_apply_of_ne a hli hlj
  simp only [Module.End.mul_apply, braidAtE_δ]
  rcases lt_trichotomy (a k) (a l) with h1 | h1 | h1 <;>
    rcases lt_trichotomy (a i) (a j) with h2 | h2 | h2 <;>
    simp (disch := (simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff, not_lt] at *; omega)) only
      [rVal, if_pos, if_neg, map_add, map_smul, braidAtE_δ, e1, e2, e3, e4, Function.comp_assoc,
      hsw] <;>
    match_scalars <;> ring

/-- `a` with the triple `t` written at the distinct sites `i`, `j`, `k`. -/
def put (a : Fin n → Fin d) (i j k : Fin n) (t : Fin d × Fin d × Fin d) : Fin n → Fin d :=
  Function.update (Function.update (Function.update a i t.1) j t.2.1) k t.2.2

/-- The three-site embedding at `a`: `δ_t ↦ δ_{put a t}`. -/
noncomputable def embed3 (a : Fin n → Fin d) (i j k : Fin n) :
    (Fin d × Fin d × Fin d → R) →ₗ[R] ((Fin n → Fin d) → R) :=
  (Pi.basisFun R _).constr R fun t => δ (put a i j k t)

theorem embed3_δ (a : Fin n → Fin d) (i j k : Fin n) (t : Fin d × Fin d × Fin d) :
    embed3 (R := R) a i j k (δ t) = δ (put a i j k t) := by
  rw [embed3, show (δ t : _ → R) = Pi.basisFun R _ t from (Pi.basisFun_apply R _ t).symm,
    Module.Basis.constr_basis]

variable {i j k : Fin n}

theorem put_apply_i (hij : i ≠ j) (hik : i ≠ k) (a : Fin n → Fin d) (t) :
    put a i j k t i = t.1 := by
  simp [put, hij, hik]

theorem put_apply_j (hjk : j ≠ k) (a : Fin n → Fin d) (t) : put a i j k t j = t.2.1 := by
  simp [put, hjk]

theorem put_apply_k (a : Fin n → Fin d) (t) : put a i j k t k = t.2.2 := by
  simp [put]

theorem put_swap_ij (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (a : Fin n → Fin d)
    (t : Fin d × Fin d × Fin d) :
    put a i j k t ∘ Equiv.swap i j = put a i j k (t.2.1, t.1, t.2.2) := by
  funext x
  simp only [Function.comp_apply, Equiv.swap_apply_def, put, Function.update_apply]
  split_ifs <;> subst_vars <;> simp_all

theorem put_swap_jk (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (a : Fin n → Fin d)
    (t : Fin d × Fin d × Fin d) :
    put a i j k t ∘ Equiv.swap j k = put a i j k (t.1, t.2.2, t.2.1) := by
  funext x
  simp only [Function.comp_apply, Equiv.swap_apply_def, put, Function.update_apply]
  split_ifs <;> subst_vars <;> simp_all

theorem put_self (a : Fin n → Fin d) : put a i j k (a i, a j, a k) = a := by
  simp [put]

theorem embed3_map_rVal (a : Fin n → Fin d) (x y : Fin d) (s s' : Fin d × Fin d × Fin d) :
    embed3 a i j k (rVal q qi x y s s') = rVal q qi x y (put a i j k s) (put a i j k s') := by
  unfold rVal
  split_ifs <;> simp only [map_add, map_smul, embed3_δ]

theorem braidAtE_comp_embed3_ij (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (a : Fin n → Fin d) :
    braidAtE (d := d) q qi i j ∘ₗ embed3 a i j k = embed3 a i j k ∘ₗ r1 q qi := by
  refine (Pi.basisFun R _).ext fun t => ?_
  simp only [Pi.basisFun_apply, LinearMap.comp_apply]
  rw [embed3_δ, braidAtE_δ, r1_δ, embed3_map_rVal, put_apply_i hij hik, put_apply_j hjk,
    put_swap_ij hij hik hjk]

theorem braidAtE_comp_embed3_jk (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (a : Fin n → Fin d) :
    braidAtE (d := d) q qi j k ∘ₗ embed3 a i j k = embed3 a i j k ∘ₗ r2 q qi := by
  refine (Pi.basisFun R _).ext fun t => ?_
  simp only [Pi.basisFun_apply, LinearMap.comp_apply]
  rw [embed3_δ, braidAtE_δ, r2_δ, embed3_map_rVal, put_apply_j hjk, put_apply_k,
    put_swap_jk hij hik hjk]

/-- **The braid relation** `Ř_{ij} Ř_{jk} Ř_{ij} = Ř_{jk} Ř_{ij} Ř_{jk}` at three distinct sites:
`yangBaxter` read through the three-site embedding at each basis word. -/
theorem braidAtE_braid (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (hqi : q * qi = 1) :
    braidAtE (d := d) q qi i j * braidAtE q qi j k * braidAtE q qi i j
      = braidAtE q qi j k * braidAtE q qi i j * braidAtE q qi j k := by
  apply ext_δ
  intro a
  have h1 := braidAtE_comp_embed3_ij q qi hij hik hjk a
  have h2 := braidAtE_comp_embed3_jk q qi hij hik hjk a
  have hY := LinearMap.congr_fun (yangBaxter (d := d) q qi hqi) (δ (a i, a j, a k))
  have ha : (δ a : (Fin n → Fin d) → R) = embed3 a i j k (δ (a i, a j, a k)) := by
    rw [embed3_δ, put_self]
  simp only [Module.End.mul_apply] at hY ⊢
  rw [ha]
  have hE1 : ∀ v, braidAtE q qi i j (embed3 a i j k v) = embed3 a i j k (r1 q qi v) :=
    fun v => LinearMap.congr_fun h1 v
  have hE2 : ∀ v, braidAtE q qi j k (embed3 a i j k v) = embed3 a i j k (r2 q qi v) :=
    fun v => LinearMap.congr_fun h2 v
  simp only [hE1, hE2]
  rw [hY]

theorem eq_iff_agree (i j : Fin n) (a b : Fin n → Fin d) :
    a = b ↔ (∀ k, k ≠ i → k ≠ j → a k = b k) ∧ (a i, a j) = (b i, b j) := by
  constructor
  · rintro rfl; exact ⟨fun _ _ _ => rfl, rfl⟩
  · rintro ⟨h, he⟩
    simp only [Prod.mk.injEq] at he
    funext k
    by_cases hi : k = i
    · subst hi; exact he.1
    by_cases hj : k = j
    · subst hj; exact he.2
    exact h k hi hj

theorem eq_comp_swap_iff_agree (i j : Fin n) (a b : Fin n → Fin d) :
    a = b ∘ Equiv.swap i j ↔ (∀ k, k ≠ i → k ≠ j → a k = b k) ∧ (a i, a j) = (b j, b i) := by
  rw [eq_iff_agree i j]
  simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]
  constructor
  · rintro ⟨h, he⟩
    exact ⟨fun k hi hj => by rw [h k hi hj, Equiv.swap_apply_of_ne_of_ne hi hj], he⟩
  · rintro ⟨h, he⟩
    exact ⟨fun k hi hj => by rw [h k hi hj, Equiv.swap_apply_of_ne_of_ne hi hj], he⟩

/-- **Coordinate bridge.** In the word basis, `braidAtE` is the site-embedded Jimbo matrix
`braidAt` of `TensorEmbeddingGL`, so every Matrix-side consumer reads off the operator. -/
theorem toMatrix'_braidAtE {i j : Fin n} (hij : i ≠ j) :
    LinearMap.toMatrix' (braidAtE (d := d) q qi i j) = TensorEmbedGL.braidAt q qi i j := by
  ext a b
  rw [LinearMap.toMatrix'_apply,
    show (fun x => if x = b then (1 : R) else 0) = δ b from by
      funext x; simp [δ, Pi.single_apply],
    braidAtE_δ, TensorEmbedGL.braidAt, TensorEmbedGL.embedPair_apply,
    TensorEmbedGL.rCheckN_apply]
  have hsw := eq_comp_swap_iff_agree i j a b
  have hid := eq_iff_agree i j a b
  unfold rVal
  by_cases hag : ∀ k, k ≠ i → k ≠ j → a k = b k
  · simp only [hag, true_and] at hsw hid
    simp only [hag, if_true]
    split_ifs <;> simp_all [δ, Pi.single_apply, Prod.ext_iff] <;> omega
  · simp only [hag, false_and, iff_false] at hsw hid
    simp only [hag, if_false]
    split_ifs <;> simp [δ, hsw, hid]

end Sites

section Action

variable {m : ℕ}

/-- The braiding of strand `a` as an operator: `Ř` at sites `a` and `a+1` of `V^{⊗(m+1)}`. -/
noncomputable def strandBraidE (q qi : R) (a : Fin m) :
    Module.End R ((Fin (m + 1) → Fin d) → R) :=
  braidAtE (d := d) q qi a.castSucc a.succ

private theorem cs_ne_succ (a : Fin m) : a.castSucc ≠ a.succ := by
  simp [Fin.ext_iff]

/-- **The Hecke action on operators.** `H_{m+1}(q) → End(V^{⊗(m+1)})`, `σ_a ↦ Ř_{a,a+1}`,
assembled by `liftBalanced` from the quadratic (`isHeckeGenerator_braidAtE`), the braid
relation (`braidAtE_braid`) and far commutation (`braidAtE_commute`). -/
noncomputable def heckeActionGLE (hqi : q * qi = 1) :
    QOU.IwahoriHecke.Balanced.BalancedHecke (TensorEmbed.coxA m) q →ₐ[R]
      Module.End R ((Fin (m + 1) → Fin d) → R) :=
  QOU.IwahoriHecke.Balanced.liftBalanced hqi (strandBraidE q qi)
    (fun a => isHeckeGenerator_braidAtE q qi hqi _ _)
    (fun a b => by
      by_cases hab : a = b
      · subst hab; rfl
      · have hba : b ≠ a := Ne.symm hab
        by_cases hadj : (a : ℕ) + 1 = (b : ℕ) ∨ (b : ℕ) + 1 = (a : ℕ)
        · rw [show TensorEmbed.coxA m a b = 3 from by simp [TensorEmbed.coxA, hab, hadj],
            show TensorEmbed.coxA m b a = 3 from by simp [TensorEmbed.coxA, hba, hadj.symm],
            QOU.MathlibExt.IwahoriHecke.altProd_three,
            QOU.MathlibExt.IwahoriHecke.altProd_three]
          rcases hadj with h | h
          · have hjk : a.succ = b.castSucc := by simp [Fin.ext_iff, h]
            have e := braidAtE_braid (R := R) (d := d) q qi (i := a.castSucc) (j := a.succ)
              (k := b.succ) (by simp [Fin.ext_iff])
              (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega) hqi
            simp only [strandBraidE, ← hjk]
            rw [← mul_assoc, ← mul_assoc]
            exact e
          · have hjk : b.succ = a.castSucc := by simp [Fin.ext_iff, h]
            have e := braidAtE_braid (R := R) (d := d) q qi (i := b.castSucc) (j := b.succ)
              (k := a.succ) (by simp [Fin.ext_iff])
              (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega) hqi
            simp only [strandBraidE, ← hjk]
            rw [← mul_assoc, ← mul_assoc]
            exact e.symm
        · have hadj' : ¬((b : ℕ) + 1 = (a : ℕ) ∨ (a : ℕ) + 1 = (b : ℕ)) :=
            fun hc => hadj hc.symm
          rw [show TensorEmbed.coxA m a b = 2 from by simp [TensorEmbed.coxA, hab, hadj],
            show TensorEmbed.coxA m b a = 2 from by simp [TensorEmbed.coxA, hba, hadj'],
            QOU.MathlibExt.IwahoriHecke.altProd_two,
            QOU.MathlibExt.IwahoriHecke.altProd_two]
          exact braidAtE_commute q qi
            (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
            (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega))
    TensorEmbed.coxA_symm

@[simp] theorem heckeActionGLE_sigma (hqi : q * qi = 1) (a : Fin m) :
    heckeActionGLE (d := d) q qi hqi
        (QOU.IwahoriHecke.Balanced.sigma (TensorEmbed.coxA m) q qi a)
      = strandBraidE (d := d) q qi a :=
  QOU.IwahoriHecke.Balanced.liftBalanced_sigma hqi _ _ _ TensorEmbed.coxA_symm a

theorem toMatrix'_strandBraidE (a : Fin m) :
    LinearMap.toMatrix' (strandBraidE (d := d) q qi a) = TensorEmbedGL.strandBraid q qi a :=
  toMatrix'_braidAtE q qi (cs_ne_succ a)

end Action

end QOU.IwahoriHecke.TensorEmbedGLEnd
