import QOU.BraidsAndKnots.SeminormalGeneral
import HeckeTemperleyLieb.FullTwistMurphy

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The full twist acts on every seminormal module by `q^{2κ_λ}`

On the free module `SYT μ n → R` with Hoefsmit's operators (`SeminormalGeneral`), let
`s_m = σ_{m, m+1}` (`sgen`). Then:

* `murphy_sgen` — the Jucys–Murphy elements `L₀ = 1`, `L_{k+1} = s_k L_k s_k` act diagonally:
  `L_k` is the weight `W_k`, `(W_k f)(T) = e(c_T(k)) f(T)`, by induction from
  `gen_wt_gen` (`σ W_k σ = W_{k+1}`) and `IsStd.cont_zero` (the entry `0` has content `0`);
* `murphyProd_sgen_apply` — `L₀ ⋯ L_{n−1}` acts on `v_T` by `e(Σ_k c_T(k))`;
* `sum_cont_eq` — `Σ_k c_T(k) = κ_μ`, the total content, the same for every `T`, because
  `T` is a bijection from entries onto cells;
* `fullTwist_eq_smul` — the full twist `Δ_n² = L₀ ⋯ L_{n−1}` (the monoid identity
  `QOU.SchurWeyl.BraidMonoidTwist.halfTwist_sq_eq_murphy`, which uses only the braid and
  far-commutation relations `gen_braid`, `gen_comm`) acts by the scalar `e(κ_μ)`;
* `fullTwist_hoefsmitData` — with Hoefsmit's scalars, `e(κ_μ) = q^{2κ_μ}`.

Refs: [mathas1999] Ch. 3, Cor. 3.29; [murphy1992].
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SeminormalGeneral

open QOU.SchurWeyl.BraidMonoidTwist

variable {μ : YoungDiagram} {n : ℕ} {R : Type*} [CommRing R] (D : SeminormalData R)

variable (μ n) in
/-- The generator `s_m = σ_{m, m+1}`, frozen to `1` past the last one. -/
def sgen (m : ℕ) : Function.End (SYT μ n → R) :=
  if h : m + 1 < n then gen μ D ⟨m, by omega⟩ ⟨m + 1, h⟩ else 1

theorem sgen_braid : ∀ i, i + 1 < n - 1 →
    sgen μ n D i * sgen μ n D (i + 1) * sgen μ n D i
      = sgen μ n D (i + 1) * sgen μ n D i * sgen μ n D (i + 1) := by
  intro i hi
  simp only [sgen, dif_pos (show i + 1 < n by omega), dif_pos (show i + 1 + 1 < n by omega)]
  funext f
  exact gen_braid D rfl rfl f

theorem sgen_far : ∀ i j, j + 2 ≤ i → i < n - 1 →
    sgen μ n D i * sgen μ n D j = sgen μ n D j * sgen μ n D i := by
  intro i j hij hi
  simp only [sgen, dif_pos (show i + 1 < n by omega), dif_pos (show j + 1 < n by omega)]
  funext f
  exact gen_comm D rfl rfl (Or.inr (by simp only; omega)) f

/-- **Jucys–Murphy elements are diagonal**: `L_k = W_k` on standard tableaux. -/
theorem murphy_sgen : ∀ k (hk : k < n),
    murphy (sgen μ n D) k = (wt μ D ⟨k, hk⟩ : Function.End (SYT μ n → R))
  | 0, hk => by
      funext f T
      show f T = D.e (cont (T.1 ⟨0, hk⟩).1) * f T
      rw [T.2.cont_zero _ rfl, D.e_zero, one_mul]
  | k + 1, hk => by
      rw [murphy, murphy_sgen k (by omega)]
      simp only [sgen, dif_pos hk]
      funext f
      exact gen_wt_gen D rfl f

/-- The content of the entry `k` of `T`, and `0` past the last entry. -/
def contAt (T : SYT μ n) (k : ℕ) : ℤ := if h : k < n then cont (T.1 ⟨k, h⟩).1 else 0

/-- **The Murphy product is diagonal**: `L₀ ⋯ L_{m−1}` acts on `v_T` by `e(Σ_{k<m} c_T(k))`. -/
theorem murphyProd_sgen_apply : ∀ m, m ≤ n → ∀ (f : SYT μ n → R) (T : SYT μ n),
    murphyProd (sgen μ n D) m f T = D.e (∑ k ∈ Finset.range m, contAt T k) * f T
  | 0, _, f, T => by
      simp only [murphyProd, Finset.range_zero, Finset.sum_empty, D.e_zero, one_mul]
      rfl
  | m + 1, hm, f, T => by
      rw [murphyProd, Function.End.mul_def, Function.comp_apply, murphyProd_sgen_apply m (by omega),
        murphy_sgen D m (by omega), Finset.sum_range_succ, D.e_add]
      show _ * (D.e (cont (T.1 ⟨m, _⟩).1) * f T) = _
      simp only [contAt, dif_pos (show m < n by omega)]
      ring

/-- The total content `κ_μ = Σ_{cells} (column − row)`. -/
def kappa (μ : YoungDiagram) : ℤ := ∑ c ∈ μ.cells, cont c

/-- **The contents of a standard tableau sum to `κ_μ`**, whatever the tableau. -/
theorem sum_cont_eq (T : SYT μ n) : ∑ k ∈ Finset.range n, contAt T k = kappa μ := by
  rw [← Fin.sum_univ_eq_sum_range]
  have h1 : ∀ k : Fin n, contAt T k = cont (T.1 k).1 := fun k => by
    simp only [contAt, dif_pos k.isLt]
  simp only [h1]
  rw [Fintype.sum_bijective T.1 T.2.bijective (fun k => cont (T.1 k).1) (fun c => cont c.1)
    (fun _ => rfl), kappa, ← Finset.sum_coe_sort μ.cells]

/-- **The full twist acts by the scalar `e(κ_μ)`** on the seminormal module of every shape. -/
theorem fullTwist_eq_smul :
    halfTwist (sgen μ n D) n * halfTwist (sgen μ n D) n
      = (fun f => D.e (kappa μ) • f : Function.End (SYT μ n → R)) := by
  rw [halfTwist_sq_eq_murphy (N := n - 1) (sgen_braid D) (sgen_far D) n (by omega)]
  funext f T
  rw [murphyProd_sgen_apply D n le_rfl, sum_cont_eq]
  rfl

/-- **With Hoefsmit's scalars**: the full twist acts on the seminormal module of `μ` by
`q^{2κ_μ}`. -/
theorem fullTwist_hoefsmitData (q : Rˣ) {d : ℤ → R}
    (hd : ∀ x : ℤ, x ≠ 0 → (qpow2 q x - 1) * d x = 1) :
    halfTwist (sgen μ n (hoefsmitData q hd)) n * halfTwist (sgen μ n (hoefsmitData q hd)) n
      = (fun f => ((q ^ (2 * kappa μ) : Rˣ) : R) • f : Function.End (SYT μ n → R)) :=
  fullTwist_eq_smul (hoefsmitData q hd)

end QOU.BraidKnot.SeminormalGeneral
