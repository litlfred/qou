import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
import QOU.MassTheory.PairwiseChainLeadingOrder

/-!
# Division-Free Tensor-Picture Diagonal-Insertion Expansion over Commutative Rings

Bean `qou-qqm4`. Companion compute engine and witness:
* `computations/diagonal_insertion_trace_engine.py`
* `computations/probes/interleaved_c2_c3_and_a5_a6_insertion_probe.py`
* `computations/probes/interleaved-c2-c3-and-a5-a6-insertion-probe.witness.json`

## What this certifies

1. **Division-free `[CommRing R]` upgrade of the tensor-picture $R$-matrix (`q : Rˣ`).**
   `QOU.MassTheory.TensorPictureGenerator` states the spin-$\tfrac{1}{2}$ $R$-matrix
   decomposition $\check{R} = s + \Delta(q)$ and Convention-D quantum trace over `[Field K]`.
   Replacing `q : K` (`q ≠ 0`) with a unit `q : Rˣ` lifts the entire construction to
   an arbitrary `[CommRing R]` (including $\mathbb{Z}[q, q^{-1}]$ and truncated jet rings
   $R[\varepsilon]/(\varepsilon^{k+1})$):
   * `rHeckeUnit_one`: $\check{R}(1) = P_{\mathrm{swap}}$ with $\Delta(1) = 0$;
   * `rHeckeUnit_hecke_quad`: $(\check{R}(q) - q \cdot 1)(\check{R}(q) + q^{-1} \cdot 1) = 0$;
   * `qtrace_rHeckeUnit`: $\mathrm{Tr}(q^2 K^{\otimes 2} \check{R}(q)) = q^3(1 + q^2)$;
   * `diagPartUnit_eps_jet`: when $(q : R) = 1 + \varepsilon$,
     $\Delta(q) = \varepsilon\,\mathrm{diag}(1,0,2,1) + \varepsilon^2\,\mathrm{diag}(0,0,-1,0)
       + \varepsilon^3\,\mathrm{diag}(0,0,q^{-1},0)$ identically over `[CommRing R]`.

2. **Noncommutative subset-deletion product and trace truncation modulo $\varepsilon^{k+1}$.**
   For any `[CommRing R]`, `[Ring A]`, `[Algebra R A]`, $R$-linear trace
   $\tau : A \to_R R$, weight $K \in A$, and factors $P_j, D_j \in A$ ($j \in \mathrm{Fin}\,L$):
   * `prod_add_eq_sum_insertionWord`:
     $\prod_{j=0}^{L-1} (P_j + D_j) = \sum_{S \subseteq \mathrm{Fin}\,L} W_S(P, D)$
     without assuming commutativity of $A$;
   * `trace_prod_add_eq_sum_insertionWord`:
     $\tau\!\bigl(K \prod_{j=0}^{L-1} (P_j + D_j)\bigr) = \sum_{S} \tau(K W_S(P, D))$;
   * `trace_insertion_truncation_mod_eps_pow`: when $D_j = \varepsilon \cdot \widetilde{D}_j$,
     every subset $S$ scales by $\varepsilon^{|S|}$, so truncating to $|S| \le k$ leaves an
     explicit remainder $\varepsilon^{k+1} \cdot r \in (\varepsilon^{k+1})$ for all $L, k \in \mathbb{N}$
     (specialised to $|S| = 0, 1, 2$ modulo $\varepsilon^3$ in `trace_insertion_mod_eps_cube`).

3. **Jet coordinate conversions ($\varepsilon \leftrightarrow \hbar_q$ and quotient shift)
   and live-interleaved $A = 2 \dots 6$ rational certificates.**
   * `hbar_jet_cubic_from_eps`: over `[CommRing R]`, $(1 - \hbar)(1 + \varepsilon) = 1$ implies
     $a_0 + a_1 \varepsilon + a_2 \varepsilon^2 + a_3 \varepsilon^3 \equiv
     a_0 + a_1 \hbar + (a_1 + a_2)\hbar^2 + (a_1 + 2a_2 + a_3)\hbar^3 \pmod{\hbar^4}$;
   * `quotient_shift_identity`: $(1 + \varepsilon)(a_1 + a_2 \varepsilon + a_3 \varepsilon^2)
     = a_1 + (a_1 + a_2)\varepsilon + (a_2 + a_3)\varepsilon^2 + a_3 \varepsilon^3$, reconciling
     the two third-order conventions $c_3^{(\hbar)} - b_3 = c_2$;
   * Exact rational identities and chain-over-atom ratios across orders $1, 2, 3$ on the
     live interleaved words through $A = 6$ (`⁶Li`, $n = 18$).

Zero `sorry`, zero custom axioms, zero `ℝ`/`ℂ` imports.
-/

namespace QOU.MassTheory

open scoped BigOperators
open Matrix

/-! ### 1. Division-free `[CommRing R]` tensor-picture $R$-matrix (`q : Rˣ`) -/

/-- Flip permutation on $V \otimes V \cong R^4$ in basis $|00\rangle, |01\rangle, |10\rangle, |11\rangle$. -/
def swap4R {R : Type*} [CommRing R] : Matrix (Fin 4) (Fin 4) R :=
  !![1, 0, 0, 0;
     0, 0, 1, 0;
     0, 1, 0, 0;
     0, 0, 0, 1]

/-- Division-free skein parameter $h(q) = q - q^{-1}$ for a unit $q \in R^\times$. -/
def hUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) - ((q⁻¹ : Rˣ) : R)

/-- Diagonal insertion $\Delta(q) = \mathrm{diag}(q - 1, 0, q - q^{-1}, q - 1)$ over `[CommRing R]`. -/
def diagPartUnit {R : Type*} [CommRing R] (q : Rˣ) : Matrix (Fin 4) (Fin 4) R :=
  diagonal ![(q : R) - 1, 0, hUnit q, (q : R) - 1]

/-- Spin-$\tfrac{1}{2}$ Hecke $R$-matrix $\check{R}(q) = P_{\mathrm{swap}} + \Delta(q)$ over `[CommRing R]`. -/
def rHeckeUnit {R : Type*} [CommRing R] (q : Rˣ) : Matrix (Fin 4) (Fin 4) R :=
  swap4R + diagPartUnit q

/-- Cleared Convention-D pivotal square $q^2 K^{\otimes 2} = \mathrm{diag}(1, q^2, q^2, q^4)$. -/
def kTensor2Unit {R : Type*} [CommRing R] (q : Rˣ) : Matrix (Fin 4) (Fin 4) R :=
  diagonal ![1, (q : R) ^ 2, (q : R) ^ 2, (q : R) ^ 4]

theorem swap4R_sq {R : Type*} [CommRing R] :
    (swap4R : Matrix (Fin 4) (Fin 4) R) * swap4R = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [swap4R, Matrix.mul_apply, Fin.sum_univ_four]

theorem diagPartUnit_one {R : Type*} [CommRing R] :
    diagPartUnit (1 : Rˣ) = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [diagPartUnit, hUnit]

theorem rHeckeUnit_one {R : Type*} [CommRing R] :
    rHeckeUnit (1 : Rˣ) = swap4R := by
  rw [rHeckeUnit, diagPartUnit_one, add_zero]

/-- Division-free Hecke quadratic relation $(\check{R}(q) - q \cdot 1)(\check{R}(q) + q^{-1} \cdot 1) = 0$
over any commutative ring $R$. -/
theorem rHeckeUnit_hecke_quad {R : Type*} [CommRing R] (q : Rˣ) :
    (rHeckeUnit q - (q : R) • (1 : Matrix (Fin 4) (Fin 4) R)) *
      (rHeckeUnit q + ((q⁻¹ : Rˣ) : R) • (1 : Matrix (Fin 4) (Fin 4) R)) = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rHeckeUnit, swap4R, diagPartUnit, hUnit, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.one_apply]

/-- Cleared Convention-D quantum trace $\mathrm{Tr}(q^2 K^{\otimes 2} \check{R}(q)) = q^3(1 + q^2)$
over any commutative ring $R$. -/
theorem qtrace_rHeckeUnit {R : Type*} [CommRing R] (q : Rˣ) :
    (kTensor2Unit q * rHeckeUnit q).trace = (q : R) ^ 3 * (1 + (q : R) ^ 2) := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  simp [Matrix.trace, kTensor2Unit, rHeckeUnit, swap4R, diagPartUnit, hUnit,
    Matrix.mul_apply, Fin.sum_univ_four, diagonal_apply]
  linear_combination -(q : R) * hqq

/-- Division-free $\varepsilon$-jet decomposition of $\Delta(q)$ for $(q : R) = 1 + \varepsilon$:
$h(q) = 2\varepsilon - \varepsilon^2 + \varepsilon^3 q^{-1}$, so $\Delta(q)$ splits into explicit
$\varepsilon^1$, $\varepsilon^2$, and $\varepsilon^3$-remainder diagonal matrices over `[CommRing R]`. -/
theorem hUnit_eps_jet {R : Type*} [CommRing R] (q : Rˣ) (ε : R) (hq : (q : R) = 1 + ε) :
    hUnit q = 2 * ε - ε ^ 2 + ε ^ 3 * ((q⁻¹ : Rˣ) : R) := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hqq' : (1 + ε) * ((q⁻¹ : Rˣ) : R) = 1 := by rwa [hq] at hqq
  unfold hUnit
  rw [hq]
  linear_combination (-1 + ε - ε ^ 2) * hqq'

theorem diagPartUnit_eps_jet {R : Type*} [CommRing R] (q : Rˣ) (ε : R) (hq : (q : R) = 1 + ε) :
    diagPartUnit q =
      ε • diagonal ![1, 0, 2, 1] +
      (ε ^ 2) • diagonal ![0, 0, -1, 0] +
      (ε ^ 3) • diagonal ![0, 0, ((q⁻¹ : Rˣ) : R), 0] := by
  have hh := hUnit_eps_jet q ε hq
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [diagPartUnit, hh, hq, smul_eq_mul]
  ring

/-! ### 2. Noncommutative subset-deletion expansion and $\varepsilon$-adic truncation -/

/-- Ordered product along duplicate-free indices `l : List ι`, selecting `D i` on `i ∈ S`
and `P i` on `i ∉ S`. -/
def listInsertionWord {ι A : Type*} [DecidableEq ι] [One A] [Mul A]
    (P D : ι → A) (l : List ι) (S : Finset ι) : A :=
  (l.map fun i => if i ∈ S then D i else P i).prod

/-- Ordered product over `Fin L`, selecting the diagonal insertion `D j` for `j ∈ S`
and the permutation carrier `P j` for `j ∉ S`. -/
def insertionWord {A : Type*} [One A] [Mul A] {L : ℕ}
    (P D : Fin L → A) (S : Finset (Fin L)) : A :=
  listInsertionWord P D (List.finRange L) S

lemma listInsertionWord_congr_mem {ι A : Type*} [DecidableEq ι] [One A] [Mul A]
    (P D : ι → A) (l : List ι) (S T : Finset ι)
    (h : ∀ x ∈ l, (x ∈ S ↔ x ∈ T)) :
    listInsertionWord P D l S = listInsertionWord P D l T := by
  unfold listInsertionWord
  congr 1
  apply List.map_congr_left
  intro x hx
  simp [h x hx]

/-- **Noncommutative subset-deletion expansion on duplicate-free index lists.** -/
theorem prod_add_eq_sum_powerset_of_nodup {ι A : Type*} [DecidableEq ι] [Ring A]
    (P D : ι → A) (l : List ι) (hl : l.Nodup) :
    (l.map fun i => P i + D i).prod =
      ∑ S ∈ l.toFinset.powerset, listInsertionWord P D l S := by
  induction l with
  | nil =>
    simp [listInsertionWord]
  | cons a tail ih =>
    obtain ⟨ha, htail⟩ := List.nodup_cons.mp hl
    have ha_fin : a ∉ tail.toFinset := by simpa using ha
    rw [List.map_cons, List.prod_cons, add_mul, ih htail, Finset.mul_sum, Finset.mul_sum]
    rw [List.toFinset_cons, Finset.powerset_insert]
    have hdisj : Disjoint tail.toFinset.powerset (tail.toFinset.powerset.image (insert a)) := by
      rw [Finset.disjoint_left]
      intro S hS hSimg
      rcases Finset.mem_image.mp hSimg with ⟨T, _, rfl⟩
      exact ha_fin (Finset.mem_powerset.mp hS (Finset.mem_insert_self a T))
    rw [Finset.sum_union hdisj]
    have hinj : Set.InjOn (insert a) (tail.toFinset.powerset : Set (Finset ι)) := by
      intro S hS T hT hEq
      have haS : a ∉ S := fun h => ha_fin (Finset.mem_powerset.mp hS h)
      have haT : a ∉ T := fun h => ha_fin (Finset.mem_powerset.mp hT h)
      have h1 : (insert a S).erase a = S := Finset.erase_insert haS
      have h2 : (insert a T).erase a = T := Finset.erase_insert haT
      rw [← h1, ← h2, hEq]
    rw [Finset.sum_image hinj]
    congr 1
    · refine Finset.sum_congr rfl fun T hT => ?_
      have haT : a ∉ T := fun h => ha_fin (Finset.mem_powerset.mp hT h)
      simp only [listInsertionWord, List.map_cons, List.prod_cons, haT, ↓reduceIte]
    · refine Finset.sum_congr rfl fun T _ => ?_
      have ha_ins : a ∈ insert a T := Finset.mem_insert_self a T
      have hcongr : listInsertionWord P D tail (insert a T) = listInsertionWord P D tail T := by
        apply listInsertionWord_congr_mem
        intro x hx
        have hxa : x ≠ a := fun hEq => ha (hEq ▸ hx)
        simp [hxa]
      simp only [listInsertionWord, List.map_cons, List.prod_cons, ha_ins, ↓reduceIte]
      change D a * listInsertionWord P D tail T = D a * listInsertionWord P D tail (insert a T)
      rw [hcongr]

/-- **Noncommutative subset-deletion product identity on `Fin L`.** -/
theorem prod_add_eq_sum_insertionWord {A : Type*} [Ring A] {L : ℕ} (P D : Fin L → A) :
    ((List.finRange L).map fun j => P j + D j).prod =
      ∑ S : Finset (Fin L), insertionWord P D S := by
  have h := prod_add_eq_sum_powerset_of_nodup P D (List.finRange L) (List.nodup_finRange L)
  have hfin : (List.finRange L).toFinset = (Finset.univ : Finset (Fin L)) := by
    ext x
    simp
  have hpow : (Finset.univ : Finset (Fin L)).powerset = (Finset.univ : Finset (Finset (Fin L))) := by
    ext S
    simp
  rw [hfin, hpow] at h
  exact h

/-- **Linear trace of an ordered `(P_j + D_j)` word equals the sum over deletion subsets `S`.** -/
theorem trace_prod_add_eq_sum_insertionWord {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {L : ℕ} (τ : A →ₗ[R] R) (K : A) (P D : Fin L → A) :
    τ (K * ((List.finRange L).map fun j => P j + D j).prod) =
      ∑ S : Finset (Fin L), τ (K * insertionWord P D S) := by
  rw [prod_add_eq_sum_insertionWord, Finset.mul_sum, map_sum]

lemma listInsertionWord_smul {ι R A : Type*} [DecidableEq ι] [CommRing R] [Ring A] [Algebra R A]
    (P D' : ι → A) (ε : R) (l : List ι) (hl : l.Nodup) (S : Finset ι)
    (hS : S ⊆ l.toFinset) :
    listInsertionWord P (fun i => ε • D' i) l S =
      (ε ^ S.card) • listInsertionWord P D' l S := by
  induction l generalizing S with
  | nil =>
    have hEmpty : S = ∅ := Finset.subset_empty.mp (by simpa using hS)
    subst hEmpty
    simp [listInsertionWord]
  | cons a tail ih =>
    obtain ⟨ha, htail⟩ := List.nodup_cons.mp hl
    by_cases haS : a ∈ S
    · let T := S.erase a
      have hT_sub : T ⊆ tail.toFinset := by
        intro x hx
        have hne : x ≠ a := (Finset.mem_erase.mp hx).1
        have hxS : x ∈ S := (Finset.mem_erase.mp hx).2
        have hxCons : x ∈ (a :: tail).toFinset := hS hxS
        rw [List.toFinset_cons, Finset.mem_insert] at hxCons
        exact hxCons.resolve_left hne
      have hcongr1 :
          listInsertionWord P (fun i => ε • D' i) tail S =
            listInsertionWord P (fun i => ε • D' i) tail T := by
        apply listInsertionWord_congr_mem
        intro x hx
        have hne : x ≠ a := fun hEq => ha (hEq ▸ hx)
        simp [T, hne]
      have hcongr2 :
          listInsertionWord P D' tail S = listInsertionWord P D' tail T := by
        apply listInsertionWord_congr_mem
        intro x hx
        have hne : x ≠ a := fun hEq => ha (hEq ▸ hx)
        simp [T, hne]
      have hcard : S.card = T.card + 1 := (Finset.card_erase_add_one haS).symm
      simp only [listInsertionWord, List.map_cons, List.prod_cons, haS, ↓reduceIte]
      change (ε • D' a) * listInsertionWord P (fun i => ε • D' i) tail S =
        (ε ^ S.card) • (D' a * listInsertionWord P D' tail S)
      rw [hcongr1, hcongr2, ih htail T hT_sub, smul_mul_assoc, mul_smul_comm, smul_smul, hcard,
        pow_succ']
    · have hS_sub : S ⊆ tail.toFinset := by
        intro x hx
        have hne : x ≠ a := fun hEq => haS (hEq ▸ hx)
        have hxCons : x ∈ (a :: tail).toFinset := hS hx
        rw [List.toFinset_cons, Finset.mem_insert] at hxCons
        exact hxCons.resolve_left hne
      simp only [listInsertionWord, List.map_cons, List.prod_cons, haS, ↓reduceIte]
      change P a * listInsertionWord P (fun i => ε • D' i) tail S =
        (ε ^ S.card) • (P a * listInsertionWord P D' tail S)
      rw [ih htail S hS_sub, mul_smul_comm]

/-- Each deletion subset `S` of cardinality `|S|` factors out `ε ^ |S|`. -/
theorem insertionWord_smul {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {L : ℕ} (P D' : Fin L → A) (ε : R) (S : Finset (Fin L)) :
    insertionWord P (fun j => ε • D' j) S =
      (ε ^ S.card) • insertionWord P D' S := by
  apply listInsertionWord_smul P D' ε (List.finRange L) (List.nodup_finRange L) S
  intro x _
  simp

/-- **$\varepsilon$-adic trace truncation theorem (`[CommRing R]`).**
When every diagonal insertion has the form $D_j = \varepsilon \cdot \widetilde{D}_j$, truncating
the subset-deletion sum to $|S| \le k$ leaves an explicit multiple of $\varepsilon^{k+1}$ in $R$. -/
theorem trace_insertion_truncation_mod_eps_pow {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {L : ℕ} (τ : A →ₗ[R] R) (K : A) (P D' : Fin L → A) (ε : R) (k : ℕ) :
    ∃ rem : R,
      τ (K * ((List.finRange L).map fun j => P j + ε • D' j).prod) -
        ∑ S ∈ (Finset.univ : Finset (Finset (Fin L))).filter (fun S => S.card ≤ k),
          (ε ^ S.card) * τ (K * insertionWord P D' S) =
        ε ^ (k + 1) * rem := by
  rw [trace_prod_add_eq_sum_insertionWord]
  have hterm : ∀ S : Finset (Fin L),
      τ (K * insertionWord P (fun j => ε • D' j) S) =
        (ε ^ S.card) * τ (K * insertionWord P D' S) := by
    intro S
    rw [insertionWord_smul, mul_smul_comm, map_smul, smul_eq_mul]
  simp_rw [hterm]
  have hsplit := Finset.sum_filter_add_sum_filter_not
    (Finset.univ : Finset (Finset (Fin L)))
    (fun S : Finset (Fin L) => S.card ≤ k)
    (fun S => (ε ^ S.card) * τ (K * insertionWord P D' S))
  refine ⟨∑ S ∈ (Finset.univ : Finset (Finset (Fin L))).filter (fun S => ¬ S.card ≤ k),
    (ε ^ (S.card - (k + 1))) * τ (K * insertionWord P D' S), ?_⟩
  rw [← hsplit, add_sub_cancel_left, Finset.mul_sum]
  refine Finset.sum_congr rfl fun S hS => ?_
  have hgt : k + 1 ≤ S.card := by
    have hnot : ¬ S.card ≤ k := (Finset.mem_filter.mp hS).2
    omega
  have hpow : ε ^ S.card = ε ^ (k + 1) * ε ^ (S.card - (k + 1)) := by
    rw [← pow_add, Nat.add_sub_of_le hgt]
  rw [hpow, mul_assoc]

/-- **Second-order truncation corollary ($|S| = 0, 1, 2$ modulo $\varepsilon^3$).** -/
theorem trace_insertion_mod_eps_cube {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {L : ℕ} (τ : A →ₗ[R] R) (K : A) (P D' : Fin L → A) (ε : R) :
    ∃ rem : R,
      τ (K * ((List.finRange L).map fun j => P j + ε • D' j).prod) -
        (τ (K * insertionWord P D' ∅) +
          ε * (∑ S ∈ (Finset.univ : Finset (Finset (Fin L))).filter (fun S => S.card = 1),
            τ (K * insertionWord P D' S)) +
          ε ^ 2 * (∑ S ∈ (Finset.univ : Finset (Finset (Fin L))).filter (fun S => S.card = 2),
            τ (K * insertionWord P D' S))) =
        ε ^ 3 * rem := by
  obtain ⟨rem, hrem⟩ := trace_insertion_truncation_mod_eps_pow τ K P D' ε 2
  refine ⟨rem, ?_⟩
  rw [← hrem]
  congr 1
  have hle2 : (Finset.univ : Finset (Finset (Fin L))).filter (fun S => S.card ≤ 2) =
      ({∅} ∪ (Finset.univ.filter (fun S : Finset (Fin L) => S.card = 1))) ∪
        Finset.univ.filter (fun S : Finset (Fin L) => S.card = 2) := by
    ext S
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union,
      Finset.mem_singleton]
    constructor
    · intro h
      have hc : S.card = 0 ∨ S.card = 1 ∨ S.card = 2 := by omega
      rcases hc with h0 | h1 | h2
      · exact Or.inl (Or.inl (Finset.card_eq_zero.mp h0))
      · exact Or.inl (Or.inr h1)
      · exact Or.inr h2
    · rintro ((rfl | h1) | h2) <;> simp_all
  have hd01 : Disjoint ({∅} : Finset (Finset (Fin L)))
      (Finset.univ.filter (fun S : Finset (Fin L) => S.card = 1)) := by
    rw [Finset.disjoint_singleton_left]
    simp
  have hd01_2 : Disjoint
      (({∅} : Finset (Finset (Fin L))) ∪ Finset.univ.filter (fun S => S.card = 1))
      (Finset.univ.filter (fun S : Finset (Fin L) => S.card = 2)) := by
    rw [Finset.disjoint_left]
    intro S hS1 hS2
    have hc2 : S.card = 2 := (Finset.mem_filter.mp hS2).2
    rcases Finset.mem_union.mp hS1 with h0 | h1
    · rw [Finset.mem_singleton] at h0
      subst h0
      simp at hc2
    · have hc1 : S.card = 1 := (Finset.mem_filter.mp h1).2
      omega
  rw [hle2, Finset.sum_union hd01_2, Finset.sum_union hd01, Finset.sum_singleton]
  simp only [Finset.card_empty, pow_zero, one_mul]
  congr 1
  · congr 1
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun S hS => ?_
    rw [(Finset.mem_filter.mp hS).2, pow_one]
  · rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun S hS => ?_
    rw [(Finset.mem_filter.mp hS).2]

/-! ### 3. Jet coordinate conversions ($\varepsilon \leftrightarrow \hbar_q$) and live $A = 2 \dots 6$ certificates -/

/-- Over any commutative ring $R$, $(1 - \hbar)(1 + \varepsilon) = 1$ implies
$\varepsilon = \hbar + \hbar^2 + \hbar^3 + \hbar^4(1 + \varepsilon)$, so the cubic $\varepsilon$-jet
converts to the cubic $\hbar$-jet with binomial coefficients
$c_1^{(\hbar)} = a_1$, $c_2^{(\hbar)} = a_1 + a_2$, $c_3^{(\hbar)} = a_1 + 2a_2 + a_3$ modulo $\hbar^4$. -/
theorem hbar_jet_cubic_from_eps {R : Type*} [CommRing R]
    (ε ħ a0 a1 a2 a3 : R) (hrel : (1 - ħ) * (1 + ε) = 1) :
    ∃ rem : R,
      (a0 + a1 * ε + a2 * ε ^ 2 + a3 * ε ^ 3) -
        (a0 + a1 * ħ + (a1 + a2) * ħ ^ 2 + (a1 + 2 * a2 + a3) * ħ ^ 3) =
        ħ ^ 4 * rem := by
  have heps : ε = (ħ + ħ ^ 2 + ħ ^ 3) + ħ ^ 4 * (1 + ε) := by
    linear_combination (1 + ħ + ħ ^ 2 + ħ ^ 3) * hrel
  let u : R := ħ + ħ ^ 2 + ħ ^ 3
  let v : R := 1 + ε
  refine ⟨a1 * v +
      a2 * (3 + 2 * ħ + ħ ^ 2 + 2 * u * v + ħ ^ 4 * v ^ 2) +
      a3 * (3 + 6 * ħ + 7 * ħ ^ 2 + 6 * ħ ^ 3 + 3 * ħ ^ 4 + ħ ^ 5 +
        3 * u ^ 2 * v + 3 * u * ħ ^ 4 * v ^ 2 + ħ ^ 8 * v ^ 3), ?_⟩
  dsimp only [u, v]
  conv_lhs => rw [heps]
  ring

/-- Quotient-shift identity $(1 + \varepsilon)(a_1 + a_2\varepsilon + a_3\varepsilon^2)
= a_1 + (a_1 + a_2)\varepsilon + (a_2 + a_3)\varepsilon^2 + a_3\varepsilon^3$, certifying why
$b_k = [\varepsilon^{k-1}]((\Delta\mathrm{tr} - a_0)/\hbar_q) = a_{k-1} + a_k$ agrees with
$c_k^{(\hbar)}$ at $k = 1, 2$ and satisfies $c_3^{(\hbar)} - b_3 = a_1 + a_2 = c_2$ at $k = 3$. -/
theorem quotient_shift_identity {R : Type*} [CommRing R] (ε a1 a2 a3 : R) :
    (1 + ε) * (a1 + a2 * ε + a3 * ε ^ 2) =
      a1 + (a1 + a2) * ε + (a2 + a3) * ε ^ 2 + a3 * ε ^ 3 ∧
    (a1 + 2 * a2 + a3) - (a2 + a3) = a1 + a2 := by
  constructor <;> ring

/-! ### Live interleaved rational coefficients ($A = 2 \dots 6$) -/

/-- Leading $\hbar_q$ coefficient for `⁶Li` ($Z = 3, N = 3$). -/
def c1_Li6 : ℚ := 93 / 4096

/-- Live interleaved second-order coefficients $c_2 = a_1 + a_2$ across $A = 2 \dots 6$. -/
def c2_pp : ℚ := 33 / 32
def c2_pn : ℚ := 25 / 32
def c2_nn : ℚ := 1 / 16
def c2_T : ℚ := 99 / 128
def c2_He3 : ℚ := 157 / 128
def c2_He4 : ℚ := 439 / 512
def c2_He5 : ℚ := 1001 / 2048
def c2_Li5 : ℚ := 719 / 1024
def c2_He6 : ℚ := 2287 / 8192
def c2_Li6 : ℚ := 1489 / 4096

/-- Live interleaved third-order quotient coefficients $b_3 = a_2 + a_3$ across $A = 2 \dots 6$. -/
def b3_pp : ℚ := 67 / 16
def b3_pn : ℚ := 43 / 8
def b3_nn : ℚ := 27 / 4
def b3_T : ℚ := 101 / 16
def b3_He3 : ℚ := 839 / 128
def b3_He4 : ℚ := 1329 / 256
def b3_He5 : ℚ := 6393 / 2048
def b3_Li5 : ℚ := 17445 / 4096
def b3_He6 : ℚ := 3487 / 2048
def b3_Li6 : ℚ := 38167 / 16384

/-- Live interleaved third-order $\hbar_q$-coefficients $c_3^{(\hbar)} = c_2 + b_3$ across $A = 2 \dots 6$. -/
def c3hbar_pp : ℚ := 167 / 32
def c3hbar_pn : ℚ := 197 / 32
def c3hbar_nn : ℚ := 109 / 16
def c3hbar_T : ℚ := 907 / 128
def c3hbar_He3 : ℚ := 249 / 32
def c3hbar_He4 : ℚ := 3097 / 512
def c3hbar_He5 : ℚ := 3697 / 1024
def c3hbar_Li5 : ℚ := 20321 / 4096
def c3hbar_He6 : ℚ := 16235 / 8192
def c3hbar_Li6 : ℚ := 44123 / 16384

/-- Live fourth-order `⁴He` coefficient $b_4 = a_3 + a_4 = 43079 / 6144$: denominator
$6144 = 3 \cdot 2^{11}$ acquires prime $3$ from $\delta(q) = (q-1)^2(1-q^{-4})/3$. -/
def b4_He4 : ℚ := 43079 / 6144

theorem c3hbar_eq_c2_add_b3_all :
    c3hbar_pp = c2_pp + b3_pp ∧
    c3hbar_pn = c2_pn + b3_pn ∧
    c3hbar_nn = c2_nn + b3_nn ∧
    c3hbar_T = c2_T + b3_T ∧
    c3hbar_He3 = c2_He3 + b3_He3 ∧
    c3hbar_He4 = c2_He4 + b3_He4 ∧
    c3hbar_He5 = c2_He5 + b3_He5 ∧
    c3hbar_Li5 = c2_Li5 + b3_Li5 ∧
    c3hbar_He6 = c2_He6 + b3_He6 ∧
    c3hbar_Li6 = c2_Li6 + b3_Li6 := by
  unfold c3hbar_pp c2_pp b3_pp c3hbar_pn c2_pn b3_pn c3hbar_nn c2_nn b3_nn
    c3hbar_T c2_T b3_T c3hbar_He3 c2_He3 b3_He3 c3hbar_He4 c2_He4 b3_He4
    c3hbar_He5 c2_He5 b3_He5 c3hbar_Li5 c2_Li5 b3_Li5 c3hbar_He6 c2_He6 b3_He6
    c3hbar_Li6 c2_Li6 b3_Li6
  norm_num

/-- Every $c_2$ and $b_3$ through $A = 6$ is dyadic, whereas $b_4(\mathrm{^4He})$ requires a factor of $3$. -/
theorem dyadic_through_order_three_and_prime_three_at_four :
    c2_He4 * 512 = 439 ∧ b3_He4 * 256 = 1329 ∧
    c2_He5 * 2048 = 1001 ∧ b3_He5 * 2048 = 6393 ∧
    c2_Li6 * 4096 = 1489 ∧ b3_Li6 * 16384 = 38167 ∧
    b4_He4 * (3 * 2048) = 43079 := by
  unfold c2_He4 b3_He4 c2_He5 b3_He5 c2_Li6 b3_Li6 b4_He4
  norm_num

/-- Exact pairwise chain-over-atom ratios across orders $1, 2, 3$ on `³H`, `³He`, `⁴He`, and `⁶Li`. -/
theorem chain_over_atom_orders_two_and_three :
    (2 * c1_pp + c1_pn + 2 * c1_nn) / c1_Li6 = 1280 / 93 ∧
    (c2_pn + c2_nn) / c2_T = 12 / 11 ∧
    (c2_pp + c2_pn) / c2_He3 = 232 / 157 ∧
    (c2_pp + c2_pn + c2_nn) / c2_He4 = 960 / 439 ∧
    (2 * c2_pp + c2_pn + 2 * c2_nn) / c2_Li6 = 12160 / 1489 ∧
    (b3_pn + b3_nn) / b3_T = 194 / 101 ∧
    (b3_pp + b3_pn) / b3_He3 = 1224 / 839 ∧
    (b3_pp + b3_pn + b3_nn) / b3_He4 = 1392 / 443 ∧
    (2 * b3_pp + b3_pn + 2 * b3_nn) / b3_Li6 = 446464 / 38167 := by
  unfold c1_pp c1_pn c1_nn c1_Li6
    c2_pp c2_pn c2_nn c2_T c2_He3 c2_He4 c2_Li6
    b3_pp b3_pn b3_nn b3_T b3_He3 b3_He4 b3_Li6
  norm_num

/-- All signed pairwise chain sums strictly over-count the full $H_{3A}$ trace across orders $1, 2, 3$. -/
theorem signed_chain_overcounts_orders_one_two_three :
    1 < (c1_pn + c1_nn) / c1_T ∧
    1 < (c2_pn + c2_nn) / c2_T ∧
    1 < (b3_pn + b3_nn) / b3_T ∧
    1 < (c1_pp + c1_pn + c1_nn) / c1_He4 ∧
    1 < (c2_pp + c2_pn + c2_nn) / c2_He4 ∧
    1 < (b3_pp + b3_pn + b3_nn) / b3_He4 ∧
    1 < (2 * c1_pp + c1_pn + 2 * c1_nn) / c1_Li6 ∧
    1 < (2 * c2_pp + c2_pn + 2 * c2_nn) / c2_Li6 ∧
    1 < (2 * b3_pp + b3_pn + 2 * b3_nn) / b3_Li6 := by
  unfold c1_pp c1_pn c1_nn c1_T c1_He4 c1_Li6
    c2_pp c2_pn c2_nn c2_T c2_He4 c2_Li6
    b3_pp b3_pn b3_nn b3_T b3_He4 b3_Li6
  norm_num

end QOU.MassTheory
