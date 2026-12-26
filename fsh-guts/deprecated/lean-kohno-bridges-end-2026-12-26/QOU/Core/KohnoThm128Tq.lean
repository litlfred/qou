import QOU.Core.KohnoAssemblyGL
import BraidKnotOctonion.TensorEmbeddingGL
import BraidKnotOctonion.KohnoUqCommute
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic

/-!
# Kohno, Theorem 1.2.8: the operator `T(q)`, basis-free

Kohno's `T(q)` of eq. (1.2.9) acts on `V ⊗ V` for `V` with a totally ordered basis `ι`
(`ι = Fin d` for `sl(d)`), here `R^{ι × ι}` over any commutative ring `R`:

  `(T v)(a, b) = v(a, b)` if `a = b`, `(T v)(a, b) = q v(b, a) + [b < a] (1 − q²) v(a, b)` else.

* `kohnoTEnd`, `K0End`–`K2End`, `kohnoTEnd_lin`: `T(q) = K₀ + q K₁ + (1 − q²) K₂`.
* `kohnoTEnd_sq`: the Hecke relation `T² = (1 − q²) T + q²`, for **every** `q` in every
  commutative ring (no `q ≠ 0`, no field): on the diagonal `T` is the identity, and on each
  off-diagonal pair `{(a, b), (b, a)}` it is the `2 × 2` block `[[1 − q², q], [q, 0]]` (for
  `b < a`), whose characteristic polynomial is `x² − (1 − q²) x − q²`.
* `kohnoTEnd_one`: `T(1)` is the flip `v(a, b) ↦ v(b, a)`.

The coordinate tables used by the KZ holonomy in `QOU.Transcendental.MassTheory.KohnoThm128`
are read off these operators in the standard basis of `ℂ^{d} ⊗ ℂ^{d}`, so their identities
follow from the basis-free ones:

* `kohnoT` (`toLin'_kohnoT`), `K0`–`K2`, `kohnoT_lin`, `kohnoT_apply` (the entries of (1.2.9));
* `kohnoT_eq_rCheckN`: `T(q) = q · Ř^{rev}(q⁻¹)`, against the corpus's Jimbo matrix;
* `kohnoT_sq` (from `kohnoTEnd_sq`, for every `q`) and `kohnoT_one`: `T(1)` is the flip;
* `siteProd`, `multiDiag`, `cartanK`, `Tsite`, `Tsite_lin`: the `U_q(sl_d)` diagonal action on
  `(ℂ^d)^{⊗n}` and `T(q)` at the sites `j, j+1`;
* `embedPair_kohnoT`, `siteProd_diagonal`, `multiDiag_diagonal`: these tables are the word-basis
  tables of the operators `kohnoAtE`, `cartanE` and `coprodE` of
  `BraidKnotOctonion.KohnoUqCommute`, so (`commute_toMatrix'`) the ring-first commutation proved
  there gives the `U_q` clause in coordinates.

The tables stay in this module under the matrix-use exception of the owner card 2026-12-22
("Move them, grant the exception"; issue #13939).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KohnoThm128

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι]

local notation "π" => LinearMap.proj (R := R) (φ := fun _ : ι × ι => R)

/-- Kohno's `T(q)` (eq. 1.2.9) on `R^{ι × ι}`:
`(T v)(a, b) = v(a, b)` if `a = b`, else `q v(b, a) + [b < a] (1 − q²) v(a, b)`. -/
def kohnoTEnd (q : R) : Module.End R (ι × ι → R) :=
  LinearMap.pi fun a => if a.1 = a.2 then π a else
    q • π (a.2, a.1) + if a.2 < a.1 then (1 - q ^ 2) • π a else 0

/-- The flip `(P v)(a, b) = v(b, a)`. -/
def flipEnd : Module.End R (ι × ι → R) := LinearMap.pi fun a => π (a.2, a.1)

def K0End : Module.End R (ι × ι → R) := LinearMap.pi fun a => if a.1 = a.2 then π a else 0
def K1End : Module.End R (ι × ι → R) :=
  LinearMap.pi fun a => if a.1 = a.2 then 0 else π (a.2, a.1)
def K2End : Module.End R (ι × ι → R) := LinearMap.pi fun a => if a.2 < a.1 then π a else 0

theorem kohnoTEnd_apply (q : R) (v : ι × ι → R) (a : ι × ι) :
    kohnoTEnd q v a = if a.1 = a.2 then v a else
      q * v (a.2, a.1) + if a.2 < a.1 then (1 - q ^ 2) * v a else 0 := by
  simp only [kohnoTEnd, LinearMap.pi_apply]
  split_ifs <;> simp

theorem kohnoTEnd_lin (q : R) :
    kohnoTEnd (ι := ι) q = K0End + q • K1End + (1 - q ^ 2) • K2End := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [kohnoTEnd_apply]
  simp only [K0End, K1End, K2End, LinearMap.add_apply, LinearMap.smul_apply, Pi.add_apply,
    Pi.smul_apply, LinearMap.pi_apply, smul_eq_mul]
  rcases lt_trichotomy a.1 a.2 with h | h | h
  · simp [h.ne, not_lt.mpr h.le]
  · simp [h]
  · simp [h.ne', h]

/-- **The Hecke relation** `T(q)² = (1 − q²) T(q) + q²`, for every `q` in every commutative
ring. -/
theorem kohnoTEnd_sq (q : R) :
    kohnoTEnd (ι := ι) q * kohnoTEnd q = (1 - q ^ 2) • kohnoTEnd q + q ^ 2 • 1 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  obtain ⟨x, y⟩ := a
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Pi.add_apply,
    Pi.smul_apply, Module.End.one_apply, smul_eq_mul, kohnoTEnd_apply]
  rcases lt_trichotomy x y with h | rfl | h
  · simp [h.ne, h.ne', not_lt.mpr h.le, h]; ring
  · simp; ring
  · simp [h.ne, h.ne', not_lt.mpr h.le, h]; ring

/-- `T(1)` is the flip. -/
theorem kohnoTEnd_one : kohnoTEnd (R := R) (ι := ι) 1 = flipEnd := by
  refine LinearMap.ext fun v => funext fun a => ?_
  obtain ⟨x, y⟩ := a
  rw [kohnoTEnd_apply]
  simp only [flipEnd, LinearMap.pi_apply, LinearMap.proj_apply]
  split_ifs with h1 h2
  · simp only at h1; subst h1; rfl
  · ring
  · simp

section Tq

open Matrix
open QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssemblyGL

variable {d : ℕ}

/-! ## Kohno's `T(q)` for `sl(d)`, eq. (1.2.9) -/

/-- `T(q) = Σ_α E_αα ⊗ E_αα + q Σ_{α≠β} E_αβ ⊗ E_βα + (1 − q²) Σ_{α>β} E_αα ⊗ E_ββ`: the
standard-basis table of the basis-free `kohnoTEnd` of `QOU.Core.KohnoThm128Tq`. -/
def kohnoT (q : ℂ) := LinearMap.toMatrix' (kohnoTEnd (R := ℂ) (ι := Fin d) q)

/-- The three constant tables of `T(q) = K₀ + q K₁ + (1 − q²) K₂`. -/
def K0 := LinearMap.toMatrix' (K0End (R := ℂ) (ι := Fin d))
def K1 := LinearMap.toMatrix' (K1End (R := ℂ) (ι := Fin d))
def K2 := LinearMap.toMatrix' (K2End (R := ℂ) (ι := Fin d))

theorem kohnoT_lin (q : ℂ) : kohnoT (d := d) q = K0 + q • K1 + (1 - q ^ 2) • K2 := by
  simp only [kohnoT, K0, K1, K2, kohnoTEnd_lin, map_add, map_smul]

/-- The entries of `T(q)`, eq. (1.2.9). -/
theorem kohnoT_apply (q : ℂ) (a b : Fin d × Fin d) :
    kohnoT q a b = (if a = b ∧ a.1 = a.2 then 1 else 0) +
      (if a.1 ≠ a.2 ∧ b = (a.2, a.1) then q else 0) +
        (if a = b ∧ a.2 < a.1 then 1 - q ^ 2 else 0) := by
  rw [kohnoT, LinearMap.toMatrix'_apply, kohnoTEnd_apply]
  obtain ⟨x, y⟩ := a
  rcases lt_trichotomy x y with h | rfl | h
  · simp [h.ne, not_lt.mpr h.le, Pi.single_apply, eq_comm]
  · simp [Pi.single_apply, eq_comm]
  · simp [h.ne', h, Pi.single_apply, eq_comm]

/-- Reversal of the order of `Fin d`, on both tensor factors. -/
def rev2 : Fin d × Fin d ≃ Fin d × Fin d := Equiv.prodCongr Fin.revPerm Fin.revPerm

/-- **(1.2.9) against the corpus's Jimbo matrix.** `T(q) = q · Ř^{rev}(q⁻¹)`. -/
theorem kohnoT_eq_rCheckN {q : ℂ} (hq : q ≠ 0) :
    kohnoT (d := d) q = q • (rCheckN (d := d) q⁻¹ q).submatrix rev2 rev2 := by
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [kohnoT_apply, smul_apply, submatrix_apply, rCheckN_apply, rev2,
    Equiv.prodCongr_apply, Prod.map, Fin.revPerm_apply, Prod.mk.injEq, Fin.rev_inj,
    Fin.rev_lt_rev, smul_eq_mul, ne_eq]
  by_cases hab : a1 = b1 ∧ a2 = b2
  · obtain ⟨rfl, rfl⟩ := hab
    rcases lt_trichotomy a1 a2 with h | rfl | h
    · simp [h.ne, not_lt.mpr h.le]
    · simp [hq]
    · simp [h.ne', h, mul_sub, hq]; ring
  · by_cases hc : a1 = b2 ∧ a2 = b1
    · obtain ⟨rfl, rfl⟩ := hc
      have hne : a1 ≠ a2 := fun h => hab ⟨h, h.symm⟩
      simp [hne, hne.symm]
    · have hc' : ¬ (b1 = a2 ∧ b2 = a1) := fun h => hc ⟨h.2.symm, h.1.symm⟩
      rw [if_neg (show ¬((a1 = b1 ∧ a2 = b2) ∧ a1 = a2) from fun h => hab h.1),
        if_neg (show ¬(¬a1 = a2 ∧ b1 = a2 ∧ b2 = a1) from fun h => hc' h.2),
        if_neg (show ¬((a1 = b1 ∧ a2 = b2) ∧ a2 < a1) from fun h => hab h.1), if_neg hab,
        if_neg hc]
      simp

/-- `T(q)` is the standard-basis table of the basis-free `kohnoTEnd`. -/
theorem toLin'_kohnoT (q : ℂ) : toLin' (kohnoT (d := d) q) = kohnoTEnd q :=
  toLin'_toMatrix' _

/-- **The Hecke relation** `T² = (1 − q²) T + q²`, for every `q`: the basis-free
`kohnoTEnd_sq` read in the standard basis. -/
theorem kohnoT_sq (q : ℂ) :
    kohnoT (d := d) q * kohnoT q = (1 - q ^ 2) • kohnoT q + q ^ 2 • 1 := by
  apply Matrix.toLin'.injective
  rw [toLin'_mul, map_add, map_smul, map_smul, toLin'_one, toLin'_kohnoT, ← Module.End.mul_eq_comp]
  exact kohnoTEnd_sq q

/-- `T(1)` is the flip, i.e. the corpus's `Ř(1)`. -/
theorem kohnoT_one : kohnoT (d := d) 1 = rCheckN 1 1 := by
  rw [kohnoT_eq_rCheckN one_ne_zero, inv_one, one_smul]
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [submatrix_apply, rCheckN_one_apply, rev2, Equiv.prodCongr_apply, Prod.map,
    Fin.revPerm_apply, Prod.mk.injEq, Fin.rev_inj]

/-! ## The `U_q(sl_d)` diagonal action -/

/-- The tensor product `A_0 ⊗ ⋯ ⊗ A_{n−1}` on `(ℂ^d)^{⊗n}`. -/
def siteProd {n : ℕ} (A : Fin n → Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
  Matrix.of fun a b => ∏ k, A k (a k) (b k)

/-- Kohno's multi-diagonal map, `Δ^{(n)}(X) = Σ_k K ⊗ ⋯ ⊗ K ⊗ X ⊗ K⁻¹ ⊗ ⋯ ⊗ K⁻¹`
(`X` at site `k`), from `Δ(X) = X ⊗ K⁻¹ + K ⊗ X`, `K = q^{h/2}`. -/
noncomputable def multiDiag {n : ℕ} (K Kinv X : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
  ∑ k : Fin n, siteProd fun l => if l < k then K else if l = k then X else Kinv

/-- `q^{h_i/2} = diag(s^{h_i})`, `s² = q`, `h_i = E_ii − E_{i+1,i+1}`. -/
noncomputable def cartanK (s : ℂ) (i : Fin d) (hi : (i : ℕ) + 1 < d) : Matrix (Fin d) (Fin d) ℂ :=
  Matrix.diagonal fun a => if a = i then s else if (a : ℕ) = i + 1 then s⁻¹ else 1

/-- `T(q)` on the sites `j, j+1` of `(ℂ^d)^{⊗(N+1)}`. -/
def Tsite (N : ℕ) (j : Fin N) (q : ℂ) :
    Matrix (Fin (N + 1) → Fin d) (Fin (N + 1) → Fin d) ℂ :=
  embedPair j.castSucc j.succ (kohnoT (d := d) q)

lemma Tsite_lin (q : ℂ) :
    Tsite (d := d) 1 0 q = embedPair (0 : Fin 1).castSucc (0 : Fin 1).succ K0 +
      q • embedPair (0 : Fin 1).castSucc (0 : Fin 1).succ K1 +
      (1 - q ^ 2) • embedPair (0 : Fin 1).castSucc (0 : Fin 1).succ K2 := by
  rw [Tsite, kohnoT_lin, embedPair_add, embedPair_add, embedPair_smul, embedPair_smul]

/-! ## The tables as operators -/

open QOU.SchurWeyl.KohnoUq (kohnoAtE kohnoAtE_δ coprodE coprodE_δ δ_eval)
open QOU.SchurWeyl.QuantumGLEnd (cartanE cartanE_apply)

theorem toMatrix'_apply_δ {n : ℕ} (f : Module.End ℂ ((Fin n → Fin d) → ℂ))
    (a b : Fin n → Fin d) : LinearMap.toMatrix' f a b = f (Pi.single b 1) a := by
  rw [LinearMap.toMatrix'_apply, show (fun x => if x = b then (1 : ℂ) else 0) = Pi.single b 1
    from by funext x; simp [Pi.single_apply]]

/-- Commuting operators have commuting word-basis tables. -/
theorem commute_toMatrix' {n : ℕ} {f g : Module.End ℂ ((Fin n → Fin d) → ℂ)}
    (h : Commute f g) : Commute (LinearMap.toMatrix' f) (LinearMap.toMatrix' g) := by
  show _ * _ = _ * _
  rw [← LinearMap.toMatrix'_mul, ← LinearMap.toMatrix'_mul, h.eq]

/-- **`T(q)` at the sites `i, j` is the table of `kohnoAtE q q⁻¹ i j`.** -/
theorem embedPair_kohnoT {n : ℕ} {i j : Fin n} (hij : i ≠ j) {q : ℂ} (hq : q ≠ 0) :
    embedPair i j (kohnoT (d := d) q) = LinearMap.toMatrix' (kohnoAtE q q⁻¹ i j) := by
  ext a b
  rw [toMatrix'_apply_δ, kohnoAtE_δ (mul_inv_cancel₀ hq), embedPair_apply, kohnoT_apply]
  by_cases h1 : a = b
  · subst h1
    have hoff : ∀ k, k ≠ i → k ≠ j → a k = a k := fun _ _ _ => rfl
    rw [if_pos hoff]
    by_cases hb : a i = a j
    · simp [hb]
    · have hne : a ≠ a ∘ Equiv.swap i j := fun e => hb (by
        have := congrFun e i; simpa using this)
      by_cases hlt : a j < a i
      · simp [hb, hlt, Ne.symm hne, Prod.ext_iff, Ne.symm hb]
      · simp [hb, hlt, Ne.symm hne, Prod.ext_iff, Ne.symm hb]
  · by_cases h2 : a = b ∘ Equiv.swap i j
    · subst h2
      have hb : b i ≠ b j := fun e => h1 (by
        funext k
        by_cases ki : k = i
        · subst ki; simp [e]
        · by_cases kj : k = j
          · subst kj; simp [e]
          · simp [Equiv.swap_apply_of_ne_of_ne ki kj])
      have hoff : ∀ k, k ≠ i → k ≠ j → (b ∘ Equiv.swap i j) k = b k := fun k hi hj => by
        simp [Equiv.swap_apply_of_ne_of_ne hi hj]
      rw [if_pos hoff]
      simp [hb, Ne.symm hb]
      split_ifs <;> simp [h1]
    · by_cases hoff : ∀ k, k ≠ i → k ≠ j → a k = b k
      · have hA : ¬ (a i = b i ∧ a j = b j) := fun ⟨e1, e2⟩ => h1 (by
          funext k
          by_cases ki : k = i
          · subst ki; exact e1
          · by_cases kj : k = j
            · subst kj; exact e2
            · exact hoff k ki kj)
        have hB : ¬ (b i = a j ∧ b j = a i) := fun ⟨e1, e2⟩ => h2 (by
          funext k
          by_cases ki : k = i
          · subst ki; simp [e2]
          · by_cases kj : k = j
            · subst kj; simp [e1]
            · simp [Equiv.swap_apply_of_ne_of_ne ki kj, hoff k ki kj])
        rw [if_pos hoff]
        simp only [Prod.mk.injEq, hA, hB, false_and, and_false, if_false, add_zero]
        split_ifs <;> simp [h1, h2]
      · rw [if_neg hoff]
        split_ifs <;> simp [h1, h2]

/-- **A constant diagonal site product is the table of `cartanE`.** -/
theorem siteProd_diagonal {n : ℕ} (f : Fin d → ℂ) :
    siteProd (n := n) (fun _ => diagonal f) = LinearMap.toMatrix' (cartanE f) := by
  ext a b
  rw [LinearMap.toMatrix'_apply, cartanE_apply]
  simp only [siteProd, of_apply, diagonal_apply]
  by_cases h : a = b
  · subst h; simp
  · obtain ⟨k, hk⟩ := Function.ne_iff.mp h
    rw [Finset.prod_eq_zero (Finset.mem_univ k) (if_neg hk), if_neg h, mul_zero]

/-- **Kohno's multi-diagonal map is the table of `coprodE`.** -/
theorem multiDiag_diagonal {n : ℕ} (k ki : Fin d → ℂ) (r c : Fin d) :
    multiDiag (n := n) (diagonal k) (diagonal ki) (single r c 1)
      = LinearMap.toMatrix' (coprodE k ki c r) := by
  ext a b
  rw [toMatrix'_apply_δ, coprodE_δ]
  simp only [multiDiag, siteProd, sum_apply, of_apply, Finset.sum_apply]
  refine Finset.sum_congr rfl fun s _ => ?_
  by_cases hb : b s = c
  · by_cases ha : a = Function.update b s r
    · subst ha
      rw [if_pos hb, Pi.smul_apply, δ_eval, if_pos rfl, smul_eq_mul, mul_one]
      refine Finset.prod_congr rfl fun l _ => ?_
      rcases lt_trichotomy l s with h | rfl | h
      · simp [h, h.ne]
      · simp [hb]
      · simp [not_lt.mpr h.le, h.ne']
    · rw [if_pos hb, Pi.smul_apply, δ_eval, if_neg ha, smul_zero]
      obtain ⟨l, hl⟩ := Function.ne_iff.mp ha
      refine Finset.prod_eq_zero (Finset.mem_univ l) ?_
      rcases lt_trichotomy l s with h | rfl | h
      · simp [h, Function.update_of_ne h.ne] at hl ⊢; exact diagonal_apply_ne _ hl
      · simp only [Function.update_self] at hl
        simp only [lt_irrefl, if_false, if_true]
        exact single_apply_of_row_ne (Ne.symm hl) _ _ _
      · simp [not_lt.mpr h.le, h.ne'] at hl ⊢; exact diagonal_apply_ne _ hl
  · rw [if_neg hb, Pi.zero_apply]
    refine Finset.prod_eq_zero (Finset.mem_univ s) ?_
    simp only [lt_irrefl, if_false, if_true]
    exact single_apply_of_col_ne _ _ (Ne.symm hb) _

end Tq

end QOU.Mass.KohnoThm128
