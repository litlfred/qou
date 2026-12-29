import BraidKnotOctonion.Model.GLnKernel
import BraidKnotOctonion.MarkovTraceJucysMurphy

/-!
# The last strand around the `q`-antisymmetriser

`R` is a commutative ring with `q · qi = 1`, and `Y_m = Σ_w (−qi)^{ℓ(w)} T_w` is the `q`-antisymmetriser of
the Hecke algebra on `m` generators. Let `L = σ_m ⋯ σ_1 σ_0 σ_0 σ_1 ⋯ σ_m` be the pure braid in which the
last of `m + 2` strands goes once around the others.

* `antisymm_mul_descSum`: `Y_{m+1} = Y_m · Σ_j (−qi)^j σ_m σ_{m−1} ⋯ σ_{m−j+1}`;
* `antisymm_mul_jmTop`: `Y_m L̃ = q Y_m − q Y_{m+1}`, for the additive Jucys–Murphy element
  `L̃ = Σ_j σ_m ⋯ σ_j ⋯ σ_m`, `L = 1 + (q − qi) L̃`;
* `antisymm_mul_qJM`: **`Y_m L = q² Y_m − (q² − 1) Y_{m+1}`**.

On tensors of a module of rank `m + 1` the element `Y_{m+1}` acts as `0`, so there `L` acts on
`Λ^{m+1} V ⊗ V`, the image of `Y_m`, as the scalar `q²` (`action_monodromy`). No sum `[k]_q` has to be
invertible.

**Proof.** `σ_m ⋯ σ_j ⋯ σ_m = σ_j ⋯ σ_m ⋯ σ_j` by the braid relations, and `Y_m σ_i = −qi Y_m` for `i < m`. So
`Y_m · σ_j ⋯ σ_m ⋯ σ_j = (−qi)^{m−j} Y_m σ_m ⋯ σ_j`, and the sum over `j` is the first formula without its
term `j = 0`.
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.GLn

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.MarkovTraceJucysMurphy

/-! ## Palindromes in a braid monoid -/

section Palindrome

variable {M : Type*} [Monoid M] (s : ℕ → M)

/-- `s_{j+l} ⋯ s_{j+1} s_j s_{j+1} ⋯ s_{j+l}`. -/
def valley (j : ℕ) : ℕ → M
  | 0 => s j
  | l + 1 => s (j + l + 1) * valley j l * s (j + l + 1)

/-- `s_j s_{j+1} ⋯ s_{j+l} ⋯ s_{j+1} s_j`. -/
def peak : ℕ → ℕ → M
  | j, 0 => s j
  | j, l + 1 => s j * peak (j + 1) l * s j

/-- The two palindromes for the transposition `(j, j+l+1)` are equal. -/
theorem valley_eq_peak {N : ℕ} (hb : ∀ k, k + 1 < N → s (k + 1) * s k * s (k + 1) = s k * s (k + 1) * s k)
    (hc : ∀ i j, i + 1 < j → j < N → s j * s i = s i * s j) :
    ∀ l j, j + l < N → valley s j l = peak s j l
  | 0, _, _ => rfl
  | 1, j, h => hb j h
  | l + 2, j, h => by
    have h1 := valley_eq_peak hb hc (l + 1) j (by omega)
    have h2 := valley_eq_peak hb hc l (j + 1) (by omega)
    have h3 := valley_eq_peak hb hc (l + 1) (j + 1) (by omega)
    have hcom := hc j (j + (l + 1) + 1) (by omega) (by omega)
    rw [valley, h1, peak, peak, ← h3, valley, h2, show j + 1 + l + 1 = j + (l + 1) + 1 by omega]
    calc s (j + (l + 1) + 1) * (s j * peak s (j + 1) l * s j) * s (j + (l + 1) + 1)
        = (s (j + (l + 1) + 1) * s j) * peak s (j + 1) l * (s j * s (j + (l + 1) + 1)) := by
          simp only [mul_assoc]
      _ = (s j * s (j + (l + 1) + 1)) * peak s (j + 1) l * (s (j + (l + 1) + 1) * s j) :=
          congrArg₂ (fun a b => a * peak s (j + 1) l * b) hcom hcom.symm
      _ = _ := by simp only [mul_assoc]

/-- `s_{j+l} ⋯ s_{j+1} s_j`. -/
def slope : ℕ → ℕ → M
  | j, 0 => s j
  | j, l + 1 => slope (j + 1) l * s j

end Palindrome

/-- An element that absorbs `s_j, …, s_{j+l−1}` up to the scalar `c` turns a peak into a slope. -/
theorem mul_peak {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (s : ℕ → A) (Y : A) (c : R) :
    ∀ l j, (∀ i, j ≤ i → i < j + l → Y * s i = c • Y) → Y * peak s j l = c ^ l • (Y * slope s j l)
  | 0, _, _ => by rw [pow_zero, one_smul]; rfl
  | l + 1, j, h => by
    have ih := mul_peak s Y c l (j + 1) fun i h1 h2 => h i (by omega) (by omega)
    rw [peak, slope, ← mul_assoc, ← mul_assoc, h j le_rfl (by omega), smul_mul_assoc, smul_mul_assoc, ih,
      smul_mul_assoc, smul_smul, pow_succ', mul_assoc Y]

variable {R : Type*} [CommRing R] (q qi : R)

/-- The generators of the Hecke algebra indexed by all natural numbers, `1` out of range. -/
noncomputable def sg (m : ℕ) (k : ℕ) : Hecke R q qi m := if h : k < m then σ R q qi m ⟨k, h⟩ else 1

theorem sg_of_lt {m k : ℕ} (h : k < m) : sg q qi m k = σ R q qi m ⟨k, h⟩ := dif_pos h

theorem sg_braid (m k : ℕ) (h : k + 1 < m) :
    sg q qi m (k + 1) * sg q qi m k * sg q qi m (k + 1) = sg q qi m k * sg q qi m (k + 1) * sg q qi m k := by
  rw [sg_of_lt q qi h, sg_of_lt q qi (Nat.lt_of_succ_lt h)]
  exact (σ_braid R q qi m ⟨k, Nat.lt_of_succ_lt h⟩ h).symm

theorem sg_comm (m i j : ℕ) (hij : i + 1 < j) (hj : j < m) :
    sg q qi m j * sg q qi m i = sg q qi m i * sg q qi m j := by
  rw [sg_of_lt q qi hj, sg_of_lt q qi (by omega : i < m)]
  exact σ_commute R q qi m ⟨j, hj⟩ ⟨i, by omega⟩ hij

/-- `L̃_k = Σ_{j<k} σ_{k−1} ⋯ σ_j ⋯ σ_{k−1}`. -/
theorem jm_eq_sum (m : ℕ) : ∀ k ≤ m,
    jm q qi m k = ∑ j ∈ Finset.range k, valley (sg q qi m) j (k - 1 - j)
  | 0, _ => rfl
  | k + 1, h => by
    have hk : k < m := h
    rw [jm, dif_pos hk, jm_eq_sum m k hk.le, Finset.sum_range_succ, Finset.mul_sum, Finset.sum_mul, add_comm]
    congr 1
    · refine Finset.sum_congr rfl fun j hj => ?_
      have hj' := Finset.mem_range.1 hj
      rw [show k + 1 - 1 - j = (k - 1 - j) + 1 by omega, valley, show j + (k - 1 - j) + 1 = k by omega,
        sg_of_lt q qi hk]
    · rw [show k + 1 - 1 - k = 0 by omega, valley, sg_of_lt q qi hk]

/-- `σ_m σ_{m−1} ⋯ σ_{m−l}` as a slope. -/
theorem slope_eq_descProd (m : ℕ) : ∀ l ≤ m, slope (sg q qi (m + 1)) (m - l) l = descProd m (l + 1)
  | 0, _ => by
    rw [slope, sg_of_lt q qi (by omega : m - 0 < m + 1), descProd_succ, descProd_zero, one_mul]
  | l + 1, h => by
    rw [slope, show m - (l + 1) + 1 = m - l by omega, slope_eq_descProd m l (by omega),
      sg_of_lt q qi (by omega : m - (l + 1) < m + 1), descProd_succ m (l + 1)]

/-- **`Y_{m+1} = Y_m · Σ_j (−qi)^j σ_m ⋯ σ_{m−j+1}`.** -/
theorem antisymm_mul_descSum (m : ℕ) : antisymm q qi (m + 1)
    = heckeIncl R q qi m (antisymm q qi m)
        * ∑ j : Fin (m + 2), (-qi) ^ (j : ℕ) • descProd (K := R) (q := q) (qi := qi) m j := by
  have key : ∀ k, antisymm q qi k = ∑ p : cosetIndex k, (-qi) ^ cosetLen k p • cosetFam k p := fun k => by
    rw [antisymm]
    symm
    refine Fintype.sum_equiv (permOfEquiv k) _ _ fun p => ?_
    have h1 : permOfEquiv k p = permOf k p := rfl
    rw [stdElt, Equiv.symm_apply_apply, h1, ninv_permOf]
  rw [key (m + 1), key m, map_sum, Finset.sum_mul_sum]
  refine (Fintype.sum_prod_type (fun p : cosetIndex m × Fin (m + 2) =>
    (-qi) ^ cosetLen (m + 1) p • cosetFam (K := R) (q := q) (qi := qi) (m + 1) p)).trans ?_
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun j _ => ?_
  erw [cosetFam_succ]
  rw [map_smul, smul_mul_smul_comm, ← pow_add]
  rfl

variable {q qi}

theorem incl_antisymm_mul_sg (h : q * qi = 1) (m i : ℕ) (hi : i < m) :
    heckeIncl R q qi m (antisymm q qi m) * sg q qi (m + 1) i
      = (-qi) • heckeIncl R q qi m (antisymm q qi m) := by
  have h1 := congrArg (heckeIncl R q qi m) (antisymm_mul_σ q qi h ⟨i, hi⟩)
  rw [map_mul, map_smul, heckeIncl_σ] at h1
  rw [sg_of_lt q qi (by omega : i < m + 1)]
  exact h1

/-- **`Y_m L̃ = q Y_m − q Y_{m+1}`** for the last Jucys–Murphy element. -/
theorem antisymm_mul_jmTop (h : q * qi = 1) (m : ℕ) :
    heckeIncl R q qi m (antisymm q qi m) * jmTop q qi m
      = q • heckeIncl R q qi m (antisymm q qi m) - q • antisymm q qi (m + 1) := by
  set Y := heckeIncl R q qi m (antisymm q qi m) with hY
  have h1 : ∀ l ∈ Finset.range (m + 1), Y * valley (sg q qi (m + 1)) (m - l) l
      = (-qi) ^ l • (Y * descProd m (l + 1)) := fun l hl => by
    have hl' := Finset.mem_range.1 hl
    rw [valley_eq_peak _ (sg_braid q qi (m + 1)) (sg_comm q qi (m + 1)) l (m - l) (by omega),
      mul_peak (R := R) _ Y (-qi) l (m - l) (fun i _ h2 => incl_antisymm_mul_sg h m i (by omega)),
      slope_eq_descProd q qi m l (by omega)]
  have h2 : jmTop q qi m = ∑ l ∈ Finset.range (m + 1), valley (sg q qi (m + 1)) (m - l) l := by
    rw [jmTop, jm_eq_sum q qi (m + 1) (m + 1) le_rfl, ← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun l hl => ?_
    have hl' := Finset.mem_range.1 hl
    rw [show m + 1 - 1 - l = m - l by omega, show m + 1 - 1 - (m - l) = l by omega]
  rw [h2, Finset.mul_sum, Finset.sum_congr rfl h1, antisymm_mul_descSum q qi m, ← hY, Fin.sum_univ_succ,
    mul_add, Fin.val_zero, pow_zero, one_smul, descProd_zero, mul_one, smul_add, sub_add_cancel_left,
    Finset.mul_sum, Finset.smul_sum, ← Finset.sum_neg_distrib,
    ← Fin.sum_univ_eq_sum_range (fun l => (-qi) ^ l • (Y * descProd m (l + 1)))]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [Fin.val_succ, mul_smul_comm, smul_smul, ← neg_smul, pow_succ]
  congr 1
  linear_combination (-(-qi) ^ (l : ℕ)) * h

/-- **The last strand around the antisymmetriser.** `Y_m L = q² Y_m − (q² − 1) Y_{m+1}`. -/
theorem antisymm_mul_qJM (h : q * qi = 1) (m : ℕ) :
    heckeIncl R q qi m (antisymm q qi m) * qJM R q qi (m + 1) (m + 1)
      = q ^ 2 • heckeIncl R q qi m (antisymm q qi m) - (q ^ 2 - 1) • antisymm q qi (m + 1) := by
  rw [qJM_eq q qi h, mul_add, mul_one, mul_smul_comm,
    show jm q qi (m + 1) (m + 1) = jmTop q qi m from rfl, antisymm_mul_jmTop h, smul_sub, smul_smul,
    smul_smul, show (q - qi) * q = q ^ 2 - 1 by linear_combination -h]
  module

/-! ## The pure braid and its framing -/

/-- `s_{k−1} ⋯ s_0 s_0 ⋯ s_{k−1}`: the last of `k + 1` strands goes once around the others. -/
def around {M : Type*} [Monoid M] (s : ℕ → M) : ℕ → M
  | 0 => 1
  | k + 1 => s k * around s k * s k

theorem qJM_eq_around (q qi : R) (m : ℕ) : ∀ k ≤ m, qJM R q qi m k = around (sg q qi m) k
  | 0, _ => rfl
  | k + 1, h => by
    have hk : k < m := h
    rw [qJM, dif_pos hk, qJM_eq_around q qi m k hk.le, around, sg_of_lt q qi hk]

/-- The braid has `2k` crossings: rescaling every generator by `c` multiplies it by `c^{2k}`. -/
theorem around_smul {A : Type*} [Ring A] [Algebra R A] (c : R) (s : ℕ → A) :
    ∀ k, around (fun i => c • s i) k = c ^ (2 * k) • around s k
  | 0 => by rw [mul_zero, pow_zero, one_smul]; rfl
  | k + 1 => by
    rw [around, around, around_smul c s k, smul_mul_smul_comm, smul_mul_smul_comm]
    congr 1
    ring

end QOU.OrientedSkein.GLn

/-! ## On tensors -/

namespace QOU.OrientedSkein.GLn

open CategoryTheory QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion
  QOU.SchurWeyl.HeckeCoset

universe u

variable {R : Type u} [CommRing R] {q qi : R}

/-- **The monodromy of `V` around `Λ^N V` is `q²`.** Let `V = R^N`, `N = m + 1`, with the braiding of
`U_q(𝔤𝔩_N)`. The image of the `q`-antisymmetriser of the first `N` strands of `V^{⊗(N+1)}` is
`Λ^N V ⊗ V`. On it the pure braid that takes the last strand once around the others is multiplication by
`q²`; if every crossing is multiplied by `c`, it is multiplication by `c^{2N} q²`. -/
theorem action_monodromy (h : q * qi = 1) (m : ℕ) (c : R) (v : P R (m + 1) (m + 2)) :
    ((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (around (fun i => c • sg q qi (m + 1) i) (m + 1))).asHom.hom
      (((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (heckeIncl R q qi m (antisymm q qi m))).asHom.hom v)
      = (c ^ (2 * (m + 1)) * q ^ 2) • ((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (heckeIncl R q qi m (antisymm q qi m))).asHom.hom v := by
  have hcom : qJM R q qi (m + 1) (m + 1) * heckeIncl R q qi m (antisymm q qi m)
      = heckeIncl R q qi m (antisymm q qi m) * qJM R q qi (m + 1) (m + 1) := by
    rw [QOU.SchurWeyl.HeckeSeparable.qJM_eq q qi h, add_mul, mul_add, one_mul, mul_one, smul_mul_assoc,
      mul_smul_comm]
    congr 2
    exact (QOU.SchurWeyl.MarkovTraceJucysMurphy.jmTop_commute h m _).eq
  rw [← action_mul, around_smul, ← qJM_eq_around q qi (m + 1) (m + 1) le_rfl, smul_mul_assoc, action_smul,
    hcom, antisymm_mul_qJM h, map_sub, map_smul, map_smul,
    action_antisymm (n := m + 1) q qi h (m := m + 1) (by omega), smul_zero, sub_zero, mul_smul]
  rfl

/-! ### `Λ^N V ⊗ V` is faithful -/

section Append

variable {n : ℕ}

variable (R) in
/-- `v ↦ v ⊗ e_b`, on the right-nested tensor powers. -/
noncomputable def app (b : Fin n) : (k : ℕ) → (P R n k →ₗ[R] P R n (k + 1))
  | 0 => LinearMap.toSpanSingleton R (P R n 1) (tvec 1 fun _ => b)
  | k + 1 => LinearMap.lTensor (X R n) (app b k)

theorem app_tvec (b : Fin n) : ∀ (k : ℕ) (a : Fin k → Fin n),
    app R b k (tvec k a) = tvec (k + 1) (Fin.snoc (α := fun _ => Fin n) a b)
  | 0, a => by
    refine ((LinearMap.toSpanSingleton_apply R (P R n 1) _ 1).trans (one_smul R _)).trans (congrArg (tvec 1) ?_)
    funext i
    rw [Subsingleton.elim i (Fin.last 0), Fin.snoc_last]
  | k + 1, a => by
    rw [tvec_succ (k + 1), show Fin.snoc (α := fun _ => Fin n) a b 0 = a 0 from
      Fin.snoc_castSucc (α := fun _ => Fin n) b a 0,
      show Fin.tail (Fin.snoc (α := fun _ => Fin n) a b) = Fin.snoc (Fin.tail a) b from
        by
        conv_lhs => rw [← Fin.cons_self_tail a, ← Fin.cons_snoc_eq_snoc_cons, Fin.tail_cons], ← app_tvec b k]
    exact LinearMap.lTensor_tmul _ _ _ _

/-- The crossing on an ascent. -/
theorem gen_tvec_of_gt (h : q * qi = 1) (m : ℕ) (i : Fin m) (a : Fin (m + 1) → Fin n)
    (hd : a i.castSucc < a i.succ) :
    ((crossing (n := n) q qi h).gen m i).hom (tvec (m + 1) a)
      = (q - qi) • tvec (m + 1) a + tvec (m + 1) (a ∘ adjT i) := by
  have hadj : (a ∘ adjT i) ∘ adjT i = a := by
    funext x
    simp [adjT]
  have h1 := gen_tvec' q qi h m i (a ∘ adjT i) (by simpa [adjT] using hd)
  rw [hadj] at h1
  have h2 := congrArg (fun f => f.hom (tvec (m + 1) (a ∘ adjT i)))
    ((crossing (n := n) q qi h).gen_quad m i)
  have h3 : ((crossing (n := n) q qi h).gen m i).hom
      (((crossing (n := n) q qi h).gen m i).hom (tvec (m + 1) (a ∘ adjT i)))
      = (q - qi) • ((crossing (n := n) q qi h).gen m i).hom (tvec (m + 1) (a ∘ adjT i))
        + (q * qi) • tvec (m + 1) (a ∘ adjT i) := h2
  rwa [h1, h, one_smul] at h3

theorem snoc_comp_adjT {m : ℕ} (i : Fin m) (a : Fin (m + 1) → Fin n) (b : Fin n) :
    Fin.snoc (α := fun _ => Fin n) a b ∘ adjT i.castSucc
      = Fin.snoc (α := fun _ => Fin n) (a ∘ adjT i) b := by
  funext x
  refine Fin.lastCases ?_ (fun y => ?_) x
  · have hx : adjT i.castSucc (Fin.last (m + 1)) = Fin.last (m + 1) :=
      Equiv.swap_apply_of_ne_of_ne (Fin.castSucc_lt_last _).ne'
        (Fin.castSucc_lt_last i.succ).ne'
    rw [Function.comp_apply, hx, Fin.snoc_last, Fin.snoc_last]
  · have hx : adjT i.castSucc y.castSucc = (adjT i y).castSucc := by
      rw [adjT, adjT, show i.castSucc.succ = i.succ.castSucc from rfl]
      exact (Fin.castSucc_injective _).swap_apply _ _ _
    rw [Function.comp_apply, hx, Fin.snoc_castSucc, Fin.snoc_castSucc, Function.comp_apply]

/-- A crossing of the first strands commutes with `- ⊗ e_b`. -/
theorem gen_app (h : q * qi = 1) (m : ℕ) (i : Fin m) (b : Fin n) (v : P R n (m + 1)) :
    ((crossing (n := n) q qi h).gen (m + 1) i.castSucc).hom (app R b (m + 1) v)
      = app R b (m + 1) (((crossing (n := n) q qi h).gen m i).hom v) := by
  have key : ((crossing (n := n) q qi h).gen (m + 1) i.castSucc).hom ∘ₗ app R b (m + 1)
      - app R b (m + 1) ∘ₗ ((crossing (n := n) q qi h).gen m i).hom = 0 := by
    refine linearMap_eq_zero_of_tvec (m + 1) _ fun a => ?_
    rw [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.comp_apply, app_tvec, sub_eq_zero]
    have e1 : Fin.snoc (α := fun _ => Fin n) a b i.castSucc.castSucc = a i.castSucc :=
      Fin.snoc_castSucc (α := fun _ => Fin n) b a _
    have e2 : Fin.snoc (α := fun _ => Fin n) a b i.castSucc.succ = a i.succ :=
      Fin.snoc_castSucc (α := fun _ => Fin n) b a i.succ
    rcases lt_trichotomy (a i.succ) (a i.castSucc) with hlt | heq | hgt
    · rw [gen_tvec' q qi h m i a hlt, app_tvec, gen_tvec' q qi h (m + 1) i.castSucc _ (by rwa [e1, e2]),
        snoc_comp_adjT]
    · rw [gen_tvec_of_eq' q qi h m i a heq, map_smul, app_tvec,
        gen_tvec_of_eq' q qi h (m + 1) i.castSucc _ (by rwa [e1, e2])]
    · rw [gen_tvec_of_gt h m i a hgt, map_add, map_smul, app_tvec, app_tvec,
        gen_tvec_of_gt h (m + 1) i.castSucc _ (by rwa [e1, e2]), snoc_comp_adjT]
  exact sub_eq_zero.mp (LinearMap.congr_fun key v)

/-- The Hecke algebra of the first strands commutes with `- ⊗ e_b`. -/
theorem action_app (h : q * qi = 1) (m : ℕ) (b : Fin n) (x : Hecke R q qi m) :
    ∀ v : P R n (m + 1), ((crossing (n := n) q qi h).heckeAction (m + 1) (heckeIncl R q qi m x)).asHom.hom
        (app R b (m + 1) v)
      = app R b (m + 1) (((crossing (n := n) q qi h).heckeAction m x).asHom.hom v) := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi m)) := by
    rw [adjoin_range_σ_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    intro v
    rw [heckeIncl_σ, HeckeCrossing.heckeAction_σ, HeckeCrossing.heckeAction_σ]
    exact gen_app h m i b v
  | algebraMap r =>
    intro v
    rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one,
      Algebra.algebraMap_eq_smul_one]
    exact (map_smul (app R b (m + 1)) r v).symm
  | add x y _ _ hx hy =>
    intro v
    rw [map_add, map_add, map_add]
    exact (congrArg₂ (· + ·) (hx v) (hy v)).trans (map_add (app R b (m + 1)) _ _).symm
  | mul x y _ _ hx hy =>
    intro v
    rw [map_mul, action_mul, hy, hx, action_mul]

/-- The `q`-antisymmetriser of the first strands, applied to a strictly decreasing word followed by any
letter, has coefficient `1` on that word. -/
theorem coord_action_antisymm (h : q * qi = 1) {m : ℕ} (d : Fin (m + 1) → Fin n) (hd : StrictAnti d)
    (b : Fin n) :
    coord (m + 2) (Fin.snoc (α := fun _ => Fin n) d b)
      (((crossing (n := n) q qi h).heckeAction (m + 1) (heckeIncl R q qi m (antisymm q qi m))).asHom.hom
        (tvec (m + 2) (Fin.snoc (α := fun _ => Fin n) d b))) = 1 := by
  let evalV : End (P R n (m + 1)) →ₗ[R] P R n (m + 1) :=
    { toFun := fun f => f.asHom.hom (tvec (m + 1) d)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hev : ∀ w, evalV ((crossing (n := n) q qi h).heckeAction m
      (stdElt (K := R) (q := q) (qi := qi) m w)) = tvec (m + 1) (d ∘ ⇑w⁻¹) :=
    fun w => stdElt_tvec q qi h d hd w
  rw [← app_tvec b (m + 1) d, action_app]
  change coord (m + 2) _ (app R b (m + 1) (evalV ((crossing (n := n) q qi h).heckeAction m
    (∑ w, (-qi) ^ ninv w • stdElt (K := R) (q := q) (qi := qi) m w)))) = 1
  simp only [map_sum, map_smul, hev, app_tvec, coord_tvec, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single 1 (fun w _ hw => if_neg fun heq => hw ?_) (by simp)]
  · simp [ninv_one]
  · have h1 := congrArg Fin.init heq
    rw [Fin.init_snoc, Fin.init_snoc] at h1
    have h2 : ∀ x, w⁻¹ x = x := fun x => hd.injective (congrFun h1 x)
    exact inv_eq_one.mp (Equiv.ext h2)

end Append

/-- **The scalar is determined.** If the monodromy of `V` around `Λ^N V`, with every crossing multiplied by
`c`, is multiplication by `r`, then `r = c^{2N} q²`. In particular it is trivial exactly when
`c^{2N} q² = 1`. -/
theorem monodromy_eq_iff (h : q * qi = 1) (m : ℕ) (c r : R) :
    (∀ v : P R (m + 1) (m + 2), ((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (around (fun i => c • sg q qi (m + 1) i) (m + 1))).asHom.hom
      (((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (heckeIncl R q qi m (antisymm q qi m))).asHom.hom v)
      = r • ((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (heckeIncl R q qi m (antisymm q qi m))).asHom.hom v) ↔ r = c ^ (2 * (m + 1)) * q ^ 2 := by
  refine ⟨fun hr => ?_, fun hr v => hr ▸ action_monodromy h m c v⟩
  have hd := strictAnti_decWord (m := m) (n := m + 1) le_rfl
  have h1 := (hr (tvec (m + 2) (Fin.snoc (α := fun _ => Fin (m + 1)) (decWord le_rfl) 0))).symm.trans
    (action_monodromy h m c _)
  have h2 := congrArg (coord (m + 2) (Fin.snoc (α := fun _ => Fin (m + 1)) (decWord le_rfl) 0)) h1
  rwa [map_smul, map_smul, coord_action_antisymm h _ hd, smul_eq_mul, smul_eq_mul, mul_one, mul_one] at h2

/-! ## The framing that makes the monodromy trivial -/

section Ordered

variable {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q qi : R}

/-- **The framing is forced.** Over an ordered commutative ring let `q = x^N` with `x > 0`. For `c > 0` the
monodromy of `V` around `Λ^N V` under the braiding rescaled by `c` is the identity exactly when `c x = 1`,
that is `c = q^{-1/N}`. -/
theorem monodromy_trivial_iff (h : q * qi = 1) (m : ℕ) {c x : R} (hc : 0 < c) (hx : 0 < x)
    (hq : x ^ (m + 1) = q) :
    (∀ v : P R (m + 1) (m + 2), ((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (around (fun i => c • sg q qi (m + 1) i) (m + 1))).asHom.hom
      (((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (heckeIncl R q qi m (antisymm q qi m))).asHom.hom v)
      = ((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (heckeIncl R q qi m (antisymm q qi m))).asHom.hom v) ↔ c * x = 1 := by
  have h1 := monodromy_eq_iff h m c 1
  simp only [one_smul] at h1
  have h2 : c ^ (2 * (m + 1)) * q ^ 2 = (c * x) ^ (2 * (m + 1)) := by
    rw [← hq]; ring
  rw [h1, h2, eq_comm]
  exact pow_eq_one_iff_of_nonneg (mul_pos hc hx).le (by omega)

end Ordered

end QOU.OrientedSkein.GLn
