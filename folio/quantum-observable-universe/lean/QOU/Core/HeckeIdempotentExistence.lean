import QOU.Core.HeckeWedderburnSymbolic

/-!
# Primitive idempotents of `H_{n+1}(q)` exist for every tableau

Item 2 of bean `qou-ja3t`. `QOU.Core.HeckeWedderburnSymbolic.trW_mul_prim` proves that the Gram
matrix of the trace is `δ_{l l'} w_{λ(l)}`, given elements `E_l` that act as the primitive
idempotent of the tableau `l` on every seminormal representation (`IsPrimIdem`). Here such
elements are built in the presented algebra `H_{n+1}(q)` itself, following Hoefsmit and Ram
([hoefsmit1974], [ram1997] §3), with no endomorphism algebra.

* **Jucys–Murphy elements.** `jm 0 = 1`, `jm (k + 1) = σ_k · jm k · σ_k`. On the seminormal
  representation of every shape, `jm k` acts diagonally: `jm k · v_T = e(c_T(k)) v_T`, with
  `c_T(k)` the content of the cell holding `k` (`seminormal_jm`). The step is the proved
  Jucys–Murphy relation `σ W_i σ = W_{i+1}` of the seminormal operators.
* **Contents determine the tableau.** Two standard tableaux, of any two shapes, whose entries
  have the same contents are the same tableau of the same shape
  (`cells_eq_of_cont_eq`, `sigma_eq_of_cont_eq`). The proof is the usual one: a cell on the same
  diagonal strictly above-left of the cell of `k` would hold a smaller entry.
* **The idempotent.** `primIdem l` is the product, over every other tableau `l'` and every entry
  `k` at which the weights of `l` and `l'` differ, of the Lagrange factor
  `(jm k − e_{l'}(k)) / (e_l(k) − e_{l'}(k))`. It fixes `v_l` and kills every other `v_m`
  (`primIdem_isPrimIdem`), whenever distinct weights differ by a unit and the shapes are distinct.
  The ring is any commutative ring; the inverse is `Ring.inverse`.
* At the generic parameter `q ∈ ℚ(q)` the weight map `x ↦ q^{2x}` is injective, so the Gram
  matrix `tr(E_l E_{l'}) = δ_{l l'} w_{λ(l)}` holds there with no hypothesis on the `E`
  (`gram_ratData`).

Refs: [hoefsmit1974], [ram1997], [jucys1974], [murphy1981].
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.Core.HeckeIdempotentExistence

open QOU.Core.HeckeWedderburnData QOU.Core.HeckeWedderburnSymbolic QOU.Core.HeckeNormalForm
  QOU.Core.HeckeNormalFormBasis QOU.MassTheory.HeckeSectorRep
open QOU.BraidKnot.SeminormalGeneral (SYT IsStd SeminormalData gen wt vec cont gen_wt_gen
  cell_comparable_of_cont_eq)

/-! ## Contents determine the tableau -/

section Contents

/-- **Contents determine the cells.** If two standard fillings, of shapes `μ` and `μ'`, put every
entry `k` in cells of the same content, they put every entry in the same cell. -/
theorem cells_eq_of_cont_eq {μ μ' : YoungDiagram} {N : ℕ} {p : Fin N → μ.cells}
    {p' : Fin N → μ'.cells} (hp : IsStd μ N p) (hp' : IsStd μ' N p')
    (h : ∀ k, cont (p k).1 = cont (p' k).1) : ∀ k, (p k).1 = (p' k).1 := by
  -- strong induction on the entry
  suffices H : ∀ m : ℕ, ∀ k : Fin N, (k : ℕ) < m → (p k).1 = (p' k).1 from
    fun k => H (k + 1) k (Nat.lt_succ_self _)
  intro m
  induction m with
  | zero => intro k hk; omega
  | succ m ih =>
    intro k hk
    rcases Nat.lt_or_ge (k : ℕ) m with hkm | hkm
    · exact ih k hkm
    have hlt : ∀ j : Fin N, j < k → (p j).1 = (p' j).1 := fun j hj =>
      ih j (by have := Fin.lt_iff_val_lt_val.mp hj; omega)
    by_contra hne
    -- the smaller of the two cells lies in both diagrams and holds an earlier entry
    have key : ∀ {ν ν' : YoungDiagram} {r : Fin N → ν.cells} {r' : Fin N → ν'.cells},
        IsStd ν N r → IsStd ν' N r' → (∀ j : Fin N, j < k → (r j).1 = (r' j).1) →
        (r k).1 ≠ (r' k).1 → (r k).1.1 ≤ (r' k).1.1 → (r k).1.2 ≤ (r' k).1.2 → False := by
      intro ν ν' r r' hr hr' hlt' hne' h1 h2
      have hmem : (r k).1 ∈ ν'.cells := by
        have hl := (r' k).2
        rw [YoungDiagram.mem_cells] at hl ⊢
        exact ν'.up_left_mem h1 h2 hl
      obtain ⟨e, he⟩ := hr'.1 ⟨(r k).1, hmem⟩
      have he' : (r' e).1 = (r k).1 := by rw [he]
      have hle : e ≤ k := hr'.2 e k (by rw [he']; exact h1) (by rw [he']; exact h2)
      have hek : e ≠ k := by
        rintro rfl; exact hne' he'.symm
      have heq := hlt' e (lt_of_le_of_ne hle hek)
      have : r e = r k := Subtype.ext (heq.trans he')
      exact hek (hr.injective this)
    rcases cell_comparable_of_cont_eq (h k) with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact key hp hp' hlt hne h1 h2
    · exact key hp' hp (fun j hj => (hlt j hj).symm) (fun e => hne e.symm) h1 h2

/-- **Contents determine the shape and the tableau.** -/
theorem sigma_eq_of_cont_eq {ι : Type*} {sh : ι → YoungDiagram} (hsh : Function.Injective sh)
    {N : ℕ} (l m : Σ i, SYT (sh i) N)
    (h : ∀ k, cont (l.2.1 k).1 = cont (m.2.1 k).1) : l = m := by
  obtain ⟨i, T⟩ := l
  obtain ⟨j, T'⟩ := m
  have hc := cells_eq_of_cont_eq T.2 T'.2 h
  have hshape : sh i = sh j := by
    ext c
    constructor
    · intro hc'
      obtain ⟨k, hk⟩ := T.2.1 ⟨c, hc'⟩
      have := (T'.1 k).2
      rwa [← hc k, hk] at this
    · intro hc'
      obtain ⟨k, hk⟩ := T'.2.1 ⟨c, hc'⟩
      have := (T.1 k).2
      rwa [hc k, hk] at this
  have hij := hsh hshape
  subst hij
  congr
  exact Subtype.ext (funext fun k => Subtype.ext (hc k))

end Contents

/-! ## Jucys–Murphy elements and their diagonal action -/

section JM

variable {K : Type*} [CommRing K] (D : SeminormalData K) (n : ℕ)

/-- The Jucys–Murphy elements `jm 0 = 1`, `jm (k + 1) = σ_k jm k σ_k` of `H_{n+1}(q)`. -/
noncomputable def jm : ℕ → Hn (n + 1) D.q D.qi
  | 0 => 1
  | k + 1 => g D.q D.qi n k * jm k * g D.q D.qi n k

/-- **`jm k` acts on the seminormal representation as the weight of the entry `k`.** -/
theorem seminormal_jm (μ : YoungDiagram) (k : ℕ) (hk : k < n + 1) (f : W (K := K) μ n) :
    seminormal D μ n (jm D n k) f = wt μ D ⟨k, hk⟩ f := by
  induction k generalizing f with
  | zero =>
    rw [jm, seminormal_one]
    funext T
    simp only [wt]
    rw [T.2.cont_zero _ rfl, D.e_zero, one_mul]
  | succ k ih =>
    have hk' : k < n := by omega
    rw [jm, seminormal_mul, seminormal_mul, seminormal_g D μ n k hk',
      ih (by omega), seminormal_g D μ n k hk']
    have h1 : (⟨k, by omega⟩ : Fin (n + 1)) = (⟨k, hk'⟩ : Fin n).castSucc := rfl
    have h2 : (⟨k + 1, hk⟩ : Fin (n + 1)) = (⟨k, hk'⟩ : Fin n).succ := rfl
    rw [h1, h2]
    exact gen_wt_gen D (by simp) f

/-- `jm k` on a basis vector: `jm k · v_T = e(c_T(k)) v_T`. -/
theorem seminormal_jm_vec (μ : YoungDiagram) (k : Fin (n + 1)) (T : SYT μ (n + 1)) :
    seminormal D μ n (jm D n k) (vec K T) = D.e (cont (T.1 k).1) • vec K T := by
  rw [seminormal_jm D n μ k k.2]
  funext T'
  simp only [wt, vec, Pi.smul_apply, smul_eq_mul]
  split_ifs with h
  · subst h; rfl
  · simp

end JM

/-! ## Diagonal elements and the Lagrange product -/

section Lin

variable {K : Type*} [CommRing K] (D : SeminormalData K) (μ : YoungDiagram) (n : ℕ)

/-- The seminormal action is linear in the vector. -/
theorem seminormal_vsmul (x : Hn (n + 1) D.q D.qi) (c : K) (f : W (K := K) μ n) :
    seminormal D μ n x (c • f) = c • seminormal D μ n x f := by
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective K _ x
  simp only [seminormal]
  rw [HeckeWordAction.actQL_mk, HeckeWordAction.actQL_mk]
  exact HeckeWordAction.actFL_vsmul _ (opS_add D μ n) (opS_smul D μ n) c f a

end Lin

section Idem

variable {K : Type*} [CommRing K] (D : SeminormalData K) (n : ℕ)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (sh : ι → YoungDiagram)

/-- Tableaux of the shapes `sh i`, with `n + 1` entries. -/
abbrev Tab := Σ i, SYT (sh i) (n + 1)

/-- `x` acts diagonally with eigenvalue `φ m` on the basis vector of every tableau `m`. -/
def IsDiag (x : Hn (n + 1) D.q D.qi) (φ : Tab n sh → K) : Prop :=
  ∀ m : Tab n sh, seminormal D (sh m.1) n x (vec K m.2) = φ m • vec K m.2

theorem isDiag_one : IsDiag D n sh 1 1 := fun m => by
  rw [seminormal_one, Pi.one_apply, one_smul]

theorem IsDiag.mul {x y : Hn (n + 1) D.q D.qi} {φ ψ : Tab n sh → K}
    (hx : IsDiag D n sh x φ) (hy : IsDiag D n sh y ψ) : IsDiag D n sh (x * y) (φ * ψ) :=
  fun m => by
    rw [seminormal_mul, hy m, seminormal_vsmul, hx m, smul_smul, Pi.mul_apply, mul_comm]

/-- The weight of the entry `k` in the tableau `m`: `e(c_m(k))`. -/
def ew (m : Tab n sh) (k : Fin (n + 1)) : K := D.e (cont (m.2.1 k).1)

theorem isDiag_jm (k : Fin (n + 1)) : IsDiag D n sh (jm D n k) (fun m => ew D n sh m k) :=
  fun m => seminormal_jm_vec D n (sh m.1) k m.2

/-- The Lagrange factor separating `l` from `l'` at the entry `k`. -/
noncomputable def lagr (l l' : Tab n sh) (k : Fin (n + 1)) : Hn (n + 1) D.q D.qi :=
  if cont (l.2.1 k).1 = cont (l'.2.1 k).1 then 1
  else Ring.inverse (ew D n sh l k - ew D n sh l' k) • (jm D n k - ew D n sh l' k • 1)

/-- Its eigenvalue on `v_m`. -/
noncomputable def lagrVal (l l' : Tab n sh) (k : Fin (n + 1)) (m : Tab n sh) : K :=
  if cont (l.2.1 k).1 = cont (l'.2.1 k).1 then 1
  else Ring.inverse (ew D n sh l k - ew D n sh l' k) * (ew D n sh m k - ew D n sh l' k)

theorem isDiag_lagr (l l' : Tab n sh) (k : Fin (n + 1)) :
    IsDiag D n sh (lagr D n sh l l' k) (lagrVal D n sh l l' k) := fun m => by
  unfold lagr lagrVal
  split_ifs with h
  · rw [seminormal_one, one_smul]
  · have hx : jm D n k - ew D n sh l' k • (1 : Hn (n + 1) D.q D.qi) =
        jm D n k + (-ew D n sh l' k) • (1 : Hn (n + 1) D.q D.qi) := by
      rw [sub_eq_add_neg, Algebra.smul_def, Algebra.smul_def, map_neg, mul_one, mul_one]
    rw [seminormal_smul, hx, seminormal_add, seminormal_smul,
      seminormal_one, isDiag_jm D n sh k m, ← add_smul, smul_smul, ← sub_eq_add_neg]

/-- The pairs `(l', k)` over which the product is taken. -/
noncomputable def pairs (l : Tab n sh) : List (Tab n sh × Fin (n + 1)) :=
  (Finset.univ.erase l).toList ×ˢ List.finRange (n + 1)

/-- **The primitive idempotent of the tableau `l`**: the product of the Lagrange factors over
every other tableau `l'` and every entry `k`. -/
noncomputable def primIdem (l : Tab n sh) : Hn (n + 1) D.q D.qi :=
  ((pairs n sh l).map fun p => lagr D n sh l p.1 p.2).prod

theorem isDiag_list_prod (L : List (Tab n sh × Fin (n + 1))) (l : Tab n sh) :
    IsDiag D n sh ((L.map fun p => lagr D n sh l p.1 p.2).prod)
      (fun m => (L.map fun p => lagrVal D n sh l p.1 p.2 m).prod) := by
  induction L with
  | nil => simpa using isDiag_one D n sh
  | cons a L ih =>
    simp only [List.map_cons, List.prod_cons]
    exact (isDiag_lagr D n sh l a.1 a.2).mul D n sh ih

variable {D n sh}

/-- **`primIdem l` acts as the primitive idempotent of `l`**, when distinct weights differ by a
unit and the shapes are distinct. -/
theorem primIdem_isPrimIdem (he : ∀ x y : ℤ, x ≠ y → IsUnit (D.e x - D.e y)) (hsh : Function.Injective sh)
    (l : Tab n sh) : IsPrimIdem D n sh (primIdem D n sh l) l := by
  intro m
  rw [primIdem, isDiag_list_prod D n sh (pairs n sh l) l m]
  dsimp only
  by_cases hml : m = l
  · subst hml
    rw [if_pos rfl]
    have : ((pairs n sh m).map fun p => lagrVal D n sh m p.1 p.2 m).prod = 1 := by
      apply List.prod_eq_one
      intro x hx
      obtain ⟨p, -, rfl⟩ := List.mem_map.mp hx
      unfold lagrVal
      split_ifs with h
      · rfl
      · exact Ring.inverse_mul_cancel _ (he _ _ h)
    rw [this, one_smul]
  · rw [if_neg hml]
    -- some entry `k` separates `l` from `m`
    have hk : ∃ k, cont (l.2.1 k).1 ≠ cont (m.2.1 k).1 := by
      by_contra hall
      push_neg at hall
      exact hml (sigma_eq_of_cont_eq hsh m l fun k => (hall k).symm)
    obtain ⟨k, hk⟩ := hk
    have hmem : (m, k) ∈ pairs n sh l := by
      simp [pairs, hml]
    have : ((pairs n sh l).map fun p => lagrVal D n sh l p.1 p.2 m).prod = 0 := by
      apply List.prod_eq_zero
      refine List.mem_map.mpr ⟨(m, k), hmem, ?_⟩
      simp [lagrVal, hk, ew]
    rw [this, zero_smul]

/-- **Existence of the primitive idempotents** (item 2 of `qou-ja3t`). -/
theorem exists_primIdem (he : ∀ x y : ℤ, x ≠ y → IsUnit (D.e x - D.e y)) (hsh : Function.Injective sh)
    (l : Tab n sh) : ∃ E : Hn (n + 1) D.q D.qi, IsPrimIdem D n sh E l :=
  ⟨_, primIdem_isPrimIdem he hsh l⟩

/-- **The Gram matrix of the trace**, with the idempotents built here:
`tr(E_l E_{l'}) = δ_{l l'} w_{λ(l)}`. -/
theorem gram_primIdem (he : ∀ x y : ℤ, x ≠ y → IsUnit (D.e x - D.e y)) (hsh : Function.Injective sh)
    (w : ι → K) (l l' : Tab n sh) :
    trW D n sh w (primIdem D n sh l * primIdem D n sh l') = if l = l' then w l.1 else 0 :=
  trW_mul_prim D n sh w _ _ l l' (primIdem_isPrimIdem he hsh l) (primIdem_isPrimIdem he hsh l')

end Idem

/-! ## At the generic parameter -/

section Generic

open QOU.BraidKnot.SeminormalRationalField (ratData qX X_zpow_ne_one)
open QOU.BraidKnot.SeminormalGeneral (qpow2)

/-- At `q = X ∈ ℚ(q)` the Jucys–Murphy weights `x ↦ q^{2x}` are distinct. -/
theorem ratData_e_injective : Function.Injective ratData.e := by
  intro x y h
  by_contra hxy
  have h' : qpow2 qX x = qpow2 qX y := h
  have hx : qpow2 qX (x - y) = (1 : RatFunc ℚ) := by
    have h2 := QOU.BraidKnot.SeminormalGeneral.qpow2_neg_mul qX y
    rw [sub_eq_add_neg, QOU.BraidKnot.SeminormalGeneral.qpow2_add, h', mul_comm, h2]
  have : (RatFunc.X : RatFunc ℚ) ^ (2 * (x - y)) = 1 := by
    simpa [qpow2, qX, Units.val_zpow_eq_zpow_val] using hx
  exact X_zpow_ne_one (by omega) this

/-- **Gram matrix at the generic parameter, unconditionally**: for any family of distinct shapes
and any weights, `tr(E_l E_{l'}) = δ_{l l'} w_{λ(l)}` with `E_l = primIdem l` in `H_{n+1}(q)`
over `ℚ(q)`. -/
theorem gram_ratData {ι : Type*} [Fintype ι] [DecidableEq ι] (sh : ι → YoungDiagram)
    (hsh : Function.Injective sh) (n : ℕ) (w : ι → RatFunc ℚ) (l l' : Tab n sh) :
    trW ratData n sh w (primIdem ratData n sh l * primIdem ratData n sh l') =
      if l = l' then w l.1 else 0 :=
  gram_primIdem (fun _ _ hxy => isUnit_iff_ne_zero.mpr
    (sub_ne_zero.mpr fun h => hxy (ratData_e_injective h))) hsh w l l'

end Generic

end QOU.Core.HeckeIdempotentExistence
