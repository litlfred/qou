import BraidKnotOctonion.HeckeSpecialization
import BraidKnotOctonion.HeckeWedderburnGeneral
import MathlibExt.SymmetricCasimir

/-!
# The Hecke algebra is separable when the quantum integers are units

For a commutative ring `R` and a unit `q` such that `[1]_q, …, [n+1]_q` are units, the Hecke
algebra `H_{n+1}(R, q)` has a separability family (`exists_isSeparabilityFamily`). `q` may be a root
of unity whose order is large enough, and `q = 1` is allowed: there the condition says that
`(n+1)!` is a unit, and the theorem is Maschke's.

**Proof.** Work first over `ℤ[t^{±1}]`, inside its field of fractions `K`, where the algebra is a
product of matrix algebras by the seminormal form.

1. `{T_w}` and `{T_{w⁻¹}}` are dual bases for the trace `τ` (coefficient of `T_1`), so
   `y ↦ Σ_w T_w y T_{w⁻¹}` has central values, and an element `z` that it sends to `1` gives the
   separability family `(T_w z, T_{w⁻¹})`. In a product of matrix algebras such a `z` is
   `Σ_λ τ(E_λ) E_λ` with one diagonal matrix unit `E_λ` from each block
   (`MathlibExt.SymmetricCasimir`).
2. The diagonal matrix unit of a standard tableau `t` is a product of factors
   `(L̃_k - q^c [c]) / (q^d [d] - q^c [c])` in the Jucys–Murphy elements
   `L̃_k = (L_k - 1)/(q - q⁻¹)`: for each other tableau `s` take the first entry at which `s` and
   `t` differ, with contents `c` in `s` and `d` in `t` (`jmProd_eq_unit`).
3. At a first difference `1 ≤ |d - c| ≤ n + 1` (`exists_content_ne`): the two cells are the ends of
   a hook whose other cells carry earlier entries. And
   `q^d [d] - q^c [c] = q^{c+d} [d - c]`. So only `[1], …, [n+1]` are inverted.
4. Clear the denominators, specialise `t ↦ q`, and divide in `R`.

`hecke_centre_and_separability` puts this together with the rank of the centre.

## Base ring (§7c)

`[CommRing R]`, `q` a unit. A field occurs only as the fraction
field of `ℤ[t^{±1}]`, in step 4.

-- Ref: [dipper-james1986] Thm. 4.3 (semisimplicity over a field).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeSeparable

open Finset QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.HeckeSpecialization QOU.SchurWeyl.TableauCells QOU.SchurWeyl.HeckeDeltaQ
open QOU.Mathlib (StandardYoungTableau partitionShape)
open MathlibExt.SymmetricCasimir Equiv

/-! ## Two tableaux at their first difference -/

section Tableaux

variable {μ ν : YoungDiagram}

theorem entry_lt_of_le (T : StandardYoungTableau μ) {c d : ℕ × ℕ} (hd : d ∈ μ.cells)
    (h1 : c.1 ≤ d.1) (h2 : c.2 ≤ d.2) (hne : c ≠ d) : T.entry c.1 c.2 < T.entry d.1 d.2 := by
  have hd' : (d.1, d.2) ∈ μ := (YoungDiagram.mem_cells _).1 hd
  have hc' : (c.1, d.2) ∈ μ := μ.up_left_mem h1 le_rfl hd'
  rcases h1.lt_or_eq with h | h
  · refine lt_of_le_of_lt ?_ (T.toSsyt.col_strict h hd')
    rcases h2.lt_or_eq with h' | h'
    · exact (T.row_strict h' hc').le
    · rw [h']; exact le_rfl
  · rcases h2.lt_or_eq with h' | h'
    · rw [h]; exact T.row_strict h' hd'
    · exact absurd (Prod.ext h h') hne

/-- The earlier cells of `S`, below `c = cellOf S k`, are cells of `T` with the same entries, when
the two tableaux agree before `k`. If the cell of `T` is to the lower left, the contents differ by
at most `k`. -/
theorem content_bound (S : StandardYoungTableau μ) (T : StandardYoungTableau ν) {k : ℕ}
    (hkS : k ∈ Set.Icc 1 μ.cells.card) (hkT : k ∈ Set.Icc 1 ν.cells.card)
    (hag : ∀ l ∈ Set.Icc 1 (k - 1), cellOf S l = cellOf T l)
    (h1 : (cellOf S k).1 < (cellOf T k).1) (h2 : (cellOf T k).2 < (cellOf S k).2) :
    cellContent (cellOf S k) - cellContent (cellOf T k) ≤ k := by
  obtain ⟨hc, hce⟩ := cellOf_spec S hkS
  obtain ⟨hd, hde⟩ := cellOf_spec T hkT
  set c := cellOf S k
  set d := cellOf T k
  have hc' : (c.1, c.2) ∈ μ := (YoungDiagram.mem_cells _).1 hc
  have hd' : (d.1, d.2) ∈ ν := (YoungDiagram.mem_cells _).1 hd
  let f : ℕ → ℕ × ℕ := fun t =>
    if t < c.2 - d.2 then (c.1, d.2 + t) else (c.1 + (t - (c.2 - d.2)) + 1, d.2)
  let D := (c.2 - d.2) + (d.1 - c.1 - 1)
  -- the entry of each hook cell
  have hf : ∀ t < D, ∃ l ∈ Set.Icc 1 (k - 1), cellOf S l = f t := by
    intro t ht
    by_cases h : t < c.2 - d.2
    · have hlt := entry_lt_of_le S (c := (c.1, d.2 + t)) hc le_rfl (by simp only; omega)
        (fun h' => by have := congrArg Prod.snd h'; simp only at this; omega)
      have hm : (c.1, d.2 + t) ∈ μ.cells := (YoungDiagram.mem_cells _).2
        (μ.up_left_mem le_rfl (by omega) hc')
      refine ⟨S.entry c.1 (d.2 + t), ⟨(S.mapsTo_cells hm).1, by simp only at hlt; omega⟩, ?_⟩
      simp only [f, if_pos h]
      exact cellOf_unique S hm rfl
    · have hlt := entry_lt_of_le T (c := (c.1 + (t - (c.2 - d.2)) + 1, d.2)) hd
        (by simp only [D] at ht ⊢; omega) le_rfl
        (fun h' => by have := congrArg Prod.fst h'; simp only [D] at this ht; omega)
      have hm : (c.1 + (t - (c.2 - d.2)) + 1, d.2) ∈ ν.cells := (YoungDiagram.mem_cells _).2
        (ν.up_left_mem (by simp only [D] at ht; omega) le_rfl hd')
      have hl : T.entry (c.1 + (t - (c.2 - d.2)) + 1) d.2 ∈ Set.Icc 1 (k - 1) :=
        ⟨(T.mapsTo_cells hm).1, by simp only at hlt; omega⟩
      refine ⟨_, hl, ?_⟩
      simp only [f, if_neg h]
      rw [hag _ hl]
      exact cellOf_unique T hm rfl
  choose! g hg hgf using hf
  have hinj : Set.InjOn g (range D : Set ℕ) := by
    intro s hs t ht hst
    have hs' := hgf s (mem_range.1 (mem_coe.1 hs))
    have ht' := hgf t (mem_range.1 (mem_coe.1 ht))
    rw [hst, ht'] at hs'
    simp only [f] at hs'
    split_ifs at hs' <;> simp only [Prod.mk.injEq] at hs' <;> omega
  have hcard : D ≤ k - 1 := by
    have := card_le_card_of_injOn (s := range D) (t := Icc 1 (k - 1)) g
      (fun t ht => by simpa using hg t (mem_range.1 (mem_coe.1 ht))) hinj
    simpa using this
  have := hkS.1
  simp only [D] at hcard
  simp only [cellContent]
  omega

/-- **Two different tableaux are separated at their first difference**: the contents there differ,
by at most the entry. -/
theorem exists_content_ne (S : StandardYoungTableau μ) (T : StandardYoungTableau ν) {n : ℕ}
    (hμ : μ.cells.card = n + 1) (hν : ν.cells.card = n + 1)
    (hne : ∃ k, (1 ≤ k ∧ k ≤ n + 1) ∧ cellOf S k ≠ cellOf T k) :
    ∃ k ≤ n, ∃ m : ℕ, 1 ≤ m ∧ m ≤ n + 1 ∧
      (cellContent (cellOf S (k + 1)) - cellContent (cellOf T (k + 1))).natAbs = m := by
  obtain ⟨hk, hkne⟩ := Nat.find_spec hne
  set k := Nat.find hne
  have hag : ∀ l ∈ Set.Icc 1 (k - 1), cellOf S l = cellOf T l := by
    intro l hl
    by_contra h
    exact Nat.find_min hne (m := l) (by have := hl.1; have := hl.2; have := hk.1; omega)
      ⟨⟨hl.1, by have := hl.2; have := hk.2; omega⟩, h⟩
  have hkS : k ∈ Set.Icc 1 μ.cells.card := hμ ▸ hk
  have hkT : k ∈ Set.Icc 1 ν.cells.card := hν ▸ hk
  have h1 : ¬ ((cellOf S k).1 ≤ (cellOf T k).1 ∧ (cellOf S k).2 ≤ (cellOf T k).2) := by
    rintro ⟨h1, h2⟩
    have hlt := entry_lt_of_le T (cellOf_mem T hkT) h1 h2 hkne
    have hm : cellOf S k ∈ ν.cells := (YoungDiagram.mem_cells _).2
      (ν.up_left_mem h1 h2 ((YoungDiagram.mem_cells _).1 (cellOf_mem T hkT)))
    rw [entry_cellOf T hkT] at hlt
    have hl : T.entry (cellOf S k).1 (cellOf S k).2 ∈ Set.Icc 1 (k - 1) :=
      ⟨(T.mapsTo_cells hm).1, by omega⟩
    have h3 := (hag _ hl).trans (cellOf_unique T hm rfl)
    have h4 := entry_cellOf S (k := T.entry (cellOf S k).1 (cellOf S k).2)
      ⟨hl.1, by have := hl.2; have := hkS.2; omega⟩
    rw [h3, entry_cellOf S hkS] at h4
    omega
  have h2 : ¬ ((cellOf T k).1 ≤ (cellOf S k).1 ∧ (cellOf T k).2 ≤ (cellOf S k).2) := by
    rintro ⟨h1, h2⟩
    have hlt := entry_lt_of_le S (cellOf_mem S hkS) h1 h2 (Ne.symm hkne)
    have hm : cellOf T k ∈ μ.cells := (YoungDiagram.mem_cells _).2
      (μ.up_left_mem h1 h2 ((YoungDiagram.mem_cells _).1 (cellOf_mem S hkS)))
    rw [entry_cellOf S hkS] at hlt
    have hl : S.entry (cellOf T k).1 (cellOf T k).2 ∈ Set.Icc 1 (k - 1) :=
      ⟨(S.mapsTo_cells hm).1, by omega⟩
    have h3 := (hag _ hl).symm.trans (cellOf_unique S hm rfl)
    have h4 := entry_cellOf T (k := S.entry (cellOf T k).1 (cellOf T k).2)
      ⟨hl.1, by have := hl.2; have := hkT.2; omega⟩
    rw [h3, entry_cellOf T hkT] at h4
    omega
  have hk1 := hk.1
  have hk2 := hk.2
  refine ⟨k - 1, by omega, _, ?_, ?_, rfl⟩ <;> rw [Nat.sub_add_cancel hk1]
  · simp only [cellContent]; omega
  · rcases lt_or_ge (cellOf S k).1 (cellOf T k).1 with h | h
    · have := content_bound S T hkS hkT hag h (by omega)
      simp only [cellContent] at this ⊢; omega
    · have := content_bound T S hkT hkS (fun l hl => (hag l hl).symm) (by omega) (by omega)
      simp only [cellContent] at this ⊢; omega

end Tableaux

/-! ## The integers `q^c [c]_q` -/

section Num

variable {R S : Type*} [CommRing R] [CommRing S]

/-- `q^c [c]_q`, for every integer `c`: `q + q³ + ⋯` for `c > 0` and `-(q⁻¹ + q⁻³ + ⋯)` for
`c < 0`. -/
def num (q qi : R) : ℤ → R
  | Int.ofNat m => ∑ i ∈ range m, q ^ (2 * i + 1)
  | Int.negSucc m => -∑ i ∈ range (m + 1), qi ^ (2 * i + 1)

theorem map_num (φ : R →+* S) (q qi : R) (c : ℤ) : φ (num q qi c) = num (φ q) (φ qi) c := by
  cases c <;> simp [num]

theorem num_zero (q qi : R) : num q qi 0 = 0 := by
  change ∑ i ∈ range 0, _ = _; simp

theorem num_add_one (u : Rˣ) (c : ℤ) :
    num (u : R) (↑u⁻¹ : R) (c + 1) = num (u : R) (↑u⁻¹ : R) c + ↑(u ^ (2 * c + 1)) := by
  rcases c with m | m
  · change num _ _ (Int.ofNat (m + 1)) = _
    simp only [num, sum_range_succ]
    rfl
  · rcases m with _ | m
    · simp [num, Int.negSucc_eq]
    · have h : Int.negSucc (m + 1) + 1 = Int.negSucc m := by omega
      have h2 : u ^ (2 * Int.negSucc (m + 1) + 1) = u⁻¹ ^ (2 * (m + 1) + 1) := by
        rw [inv_pow, ← zpow_natCast, ← zpow_neg]
        congr 1
      rw [h, h2]
      simp only [num]
      rw [sum_range_succ _ (m + 1), Units.val_pow_eq_pow_val]
      ring

theorem num_add (u : Rˣ) (d m : ℤ) :
    num (u : R) (↑u⁻¹ : R) (d + m)
      = num (u : R) (↑u⁻¹ : R) d + ↑(u ^ (2 * d)) * num (u : R) (↑u⁻¹ : R) m := by
  have hstep : ∀ m : ℤ, (u ^ (2 * (d + m) + 1) : Rˣ) = u ^ (2 * d) * u ^ (2 * m + 1) := fun m => by
    rw [← zpow_add]; congr 1; ring
  induction m using Int.induction_on with
  | zero => simp [num_zero]
  | succ i ih =>
    rw [← add_assoc, num_add_one, ih, num_add_one, hstep, Units.val_mul]; ring
  | pred i ih =>
    have h1 := num_add_one u (d + (-(i : ℤ) - 1))
    have h2 := num_add_one u (-(i : ℤ) - 1)
    rw [show d + (-(i : ℤ) - 1) + 1 = d + -(i : ℤ) by ring, ih, hstep, Units.val_mul] at h1
    rw [show -(i : ℤ) - 1 + 1 = -(i : ℤ) by ring] at h2
    rw [h2] at h1
    linear_combination -h1

theorem sub_mul_num (u : Rˣ) (c : ℤ) :
    ((u : R) - ↑u⁻¹) * num (u : R) (↑u⁻¹ : R) c = ↑(u ^ (2 * c)) - 1 := by
  have hstep : ∀ c : ℤ, ((u : R) - ↑u⁻¹) * ↑(u ^ (2 * c + 1)) = ↑(u ^ (2 * (c + 1))) - ↑(u ^ (2 * c)) := by
    intro c
    rw [sub_mul, ← Units.val_mul, ← Units.val_mul]
    congr 3
    · rw [mul_comm, ← zpow_add_one]; congr 1; ring
    · rw [zpow_add_one]; simp
  induction c using Int.induction_on with
  | zero => simp [num_zero]
  | succ i ih => rw [num_add_one, mul_add, ih, hstep]; ring
  | pred i ih =>
    have h1 := num_add_one u (-(i : ℤ) - 1)
    have h2 := hstep (-(i : ℤ) - 1)
    rw [show -(i : ℤ) - 1 + 1 = -(i : ℤ) by ring] at h1 h2
    rw [h1, mul_add, h2] at ih
    linear_combination ih

/-- The difference of two of these integers is a unit when the quantum integer of the distance
is. -/
theorem isUnit_num_sub (u : Rˣ) {N : ℕ}
    (hN : ∀ m, 1 ≤ m → m ≤ N → IsUnit (∑ i ∈ range m, (u : R) ^ (2 * i))) (c d : ℤ)
    (h1 : 1 ≤ (c - d).natAbs) (h2 : (c - d).natAbs ≤ N) :
    IsUnit (num (u : R) (↑u⁻¹ : R) c - num (u : R) (↑u⁻¹ : R) d) := by
  have pos : ∀ (d : ℤ) (m : ℕ), 1 ≤ m → m ≤ N →
      IsUnit (num (u : R) (↑u⁻¹ : R) (d + m) - num (u : R) (↑u⁻¹ : R) d) := by
    intro d m h1 h2
    rw [num_add, add_sub_cancel_left]
    refine (Units.isUnit _).mul ?_
    have : num (u : R) (↑u⁻¹ : R) (m : ℤ) = u * ∑ i ∈ range m, (u : R) ^ (2 * i) := by
      change ∑ i ∈ range m, _ = _
      rw [mul_sum]
      exact sum_congr rfl fun i _ => pow_succ' _ _
    rw [this]
    exact u.isUnit.mul (hN m h1 h2)
  rcases le_total d c with h | h
  · have := pos d (c - d).natAbs h1 h2
    rwa [show d + ((c - d).natAbs : ℤ) = c by omega] at this
  · have := pos c (c - d).natAbs h1 h2
    rw [show c + ((c - d).natAbs : ℤ) = d by omega] at this
    rw [← neg_sub]; exact this.neg

end Num

/-! ## The Jucys–Murphy elements without their constant term -/

section JM

variable {R S : Type*} [CommRing R] [CommRing S]

/-- `L̃_k = (L_k - 1)/(q - q⁻¹)`, written without the division: `L̃_0 = 0` and
`L̃_{k+1} = σ_k + σ_k L̃_k σ_k`. At `q = 1` this is the classical Jucys–Murphy element. -/
noncomputable def jm (q qi : R) (n : ℕ) : ℕ → Hecke R q qi n
  | 0 => 0
  | k + 1 =>
    if h : k < n then
      Hecke.σ R q qi n ⟨k, h⟩ + Hecke.σ R q qi n ⟨k, h⟩ * jm q qi n k * Hecke.σ R q qi n ⟨k, h⟩
    else jm q qi n k

theorem heckeMap_jm (φ : R →+* S) (q qi : R) (n : ℕ) :
    ∀ k, heckeMap φ q qi n (jm q qi n k) = jm (φ q) (φ qi) n k
  | 0 => map_zero _
  | k + 1 => by
    simp only [jm]
    split_ifs with h
    · rw [map_add, map_mul, map_mul, heckeMap_jm φ q qi n k, heckeMap_σ]
    · exact heckeMap_jm φ q qi n k

theorem qJM_eq (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    ∀ k, qJM R q qi n k = 1 + (q - qi) • jm q qi n k
  | 0 => by rw [qJM_zero, jm, smul_zero, add_zero]
  | k + 1 => by
    unfold qJM jm
    split_ifs with h
    · rw [qJM_eq q qi hqi n k, mul_add, add_mul, mul_one, Hecke.σ_quadratic, hqi, one_smul,
        mul_smul_comm, smul_mul_assoc, smul_add]
      abel
    · exact qJM_eq q qi hqi n k

/-- `∏ (L̃_k - q^c [c])` over a list of pairs `(k, c)`. -/
noncomputable def jmProd (q qi : R) (n : ℕ) (l : List (ℕ × ℤ)) : Hecke R q qi n :=
  (l.map fun x => jm q qi n x.1 - num q qi x.2 • 1).prod

theorem heckeMap_jmProd (φ : R →+* S) (q qi : R) (n : ℕ) (l : List (ℕ × ℤ)) :
    heckeMap φ q qi n (jmProd q qi n l) = jmProd (φ q) (φ qi) n l := by
  rw [jmProd, jmProd, map_list_prod, List.map_map]
  congr 2
  funext x
  simp only [Function.comp_apply, map_sub, heckeMap_jm, heckeMap_smul, map_num, map_one]

/-- The factors by which `jmProd` acts on a vector with contents `f`. -/
def numProd (q qi : R) (f : ℕ → ℤ) (l : List (ℕ × ℤ)) : R :=
  (l.map fun x => num q qi (f x.1) - num q qi x.2).prod

theorem map_numProd (φ : R →+* S) (q qi : R) (f : ℕ → ℤ) (l : List (ℕ × ℤ)) :
    φ (numProd q qi f l) = numProd (φ q) (φ qi) f l := by
  rw [numProd, numProd, map_list_prod, List.map_map]
  congr 2
  funext x
  simp only [Function.comp_apply, map_sub, map_num]

theorem jmProd_apply {V : Type*} [AddCommGroup V] [Module R V] {q qi : R} {n : ℕ}
    (ρ : Hecke R q qi n →ₐ[R] Module.End R V) (v : V) (f : ℕ → ℤ) :
    ∀ l : List (ℕ × ℤ), (∀ x ∈ l, ρ (jm q qi n x.1) v = num q qi (f x.1) • v) →
      ρ (jmProd q qi n l) v = numProd q qi f l • v
  | [], _ => by simp [jmProd, numProd]
  | x :: l, h => by
    have ih := jmProd_apply ρ v f l fun y hy => h y (List.mem_cons_of_mem _ hy)
    rw [jmProd, List.map_cons, List.prod_cons, map_mul, Module.End.mul_apply]
    rw [jmProd] at ih
    rw [ih, map_smul, map_sub, LinearMap.sub_apply, h x List.mem_cons_self, map_smul, map_one,
      LinearMap.smul_apply, Module.End.one_apply, ← sub_smul, smul_smul, numProd, numProd,
      List.map_cons, List.prod_cons, mul_comm]

end JM

/-! ## The dual bases of the Hecke algebra -/

section Dual

variable {R S : Type*} [CommRing R] [CommRing S]

theorem dualBases (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    DualBases (symTrace q qi n) (fun w : Perm (Fin (n + 1)) => stdElt n w)
      (fun w => stdElt n w⁻¹) where
  cyc := symTrace_mul_comm q qi n
  left x := by
    conv_rhs => rw [← (stdBasisAny q qi n).sum_repr x]
    refine sum_congr rfl fun w _ => ?_
    rw [symTrace_mul_stdElt_inv, hqi, one_pow, mul_one, stdBasisAny_apply]
  right x := by
    conv_rhs => rw [← (stdBasisAny q qi n).sum_repr x]
    refine Fintype.sum_equiv (Equiv.inv _) _ _ fun w => ?_
    have h := symTrace_mul_stdElt_inv q qi n x w⁻¹
    rw [inv_inv, hqi, one_pow, mul_one] at h
    rw [symTrace_mul_comm, h, stdBasisAny_apply]
    rfl

theorem symTrace_heckeMap (φ : R →+* S) (q qi : R) (n : ℕ) (x : Hecke R q qi n) :
    symTrace (φ q) (φ qi) n (heckeMap φ q qi n x) = φ (symTrace q qi n x) :=
  heckeMap_repr φ q qi n x 1

theorem heckeMap_avg (φ : R →+* S) (q qi : R) (n : ℕ) (x : Hecke R q qi n) :
    heckeMap φ q qi n (avg (fun w : Perm (Fin (n + 1)) => stdElt n w) (fun w => stdElt n w⁻¹) x)
      = avg (fun w : Perm (Fin (n + 1)) => stdElt n w) (fun w => stdElt n w⁻¹)
          (heckeMap φ q qi n x) := by
  simp only [avg, map_sum, map_mul, heckeMap_stdElt]

end Dual

/-! ## The generic case -/

section Generic

/-- The pairs `(partition, standard tableau)`. -/
abbrev Tab (n : ℕ) : Type := Σ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam)

/-- The content of the cell with entry `k + 1`. -/
def Tab.content {n : ℕ} (s : Tab n) (k : ℕ) : ℤ := cellContent (cellOf s.2 (k + 1))

theorem Tab.exists_content_ne {n : ℕ} {s t : Tab n} (h : s ≠ t) :
    ∃ k ≤ n, 1 ≤ (s.content k - t.content k).natAbs ∧
      (s.content k - t.content k).natAbs ≤ n + 1 := by
  obtain ⟨lam, S⟩ := s
  obtain ⟨mu, T⟩ := t
  have hS := partitionShape_card_succ lam
  have hT := partitionShape_card_succ mu
  obtain ⟨k, hk, m, h1, h2, h3⟩ := HeckeSeparable.exists_content_ne S T hS hT (by
    by_contra hcon
    push_neg at hcon
    apply h
    have hsub : ∀ {μ ν : YoungDiagram} (S : StandardYoungTableau μ) (T : StandardYoungTableau ν),
        μ.cells.card = n + 1 → ν.cells.card = n + 1 →
        (∀ k, (1 ≤ k ∧ k ≤ n + 1) → cellOf S k = cellOf T k) → ∀ c ∈ μ.cells, c ∈ ν.cells := by
      intro μ ν S T hμ hν hc c hcm
      have hk := S.mapsTo_cells (mem_coe.2 hcm)
      rw [hμ] at hk
      rw [← cellOf_unique S hcm rfl, hc _ hk]
      exact cellOf_mem T (by rw [hν]; exact hk)
    have hshape : partitionShape lam = partitionShape mu := by
      apply YoungDiagram.ext
      exact Finset.Subset.antisymm (hsub S T hS hT hcon)
        (hsub T S hT hS fun k hk => (hcon k hk).symm)
    obtain rfl := QOU.Mathlib.partitionShape_injective hshape
    congr 1
    refine syt_ext_on_cells fun i j hij => ?_
    have hm : (i, j) ∈ (partitionShape lam).cells := (YoungDiagram.mem_cells _).2 hij
    have hk := S.mapsTo_cells (mem_coe.2 hm)
    rw [hS] at hk
    have h1 := (hcon _ hk).symm.trans (cellOf_unique S hm rfl)
    have h2 := entry_cellOf T (k := S.entry i j) (by rw [hT]; exact hk)
    simp only at h1
    rw [h1] at h2
    exact h2.symm)
  exact ⟨k, hk, h3 ▸ h1, h3 ▸ h2⟩

/-- For each other tableau `s`, a position where `s` and `t` have different contents, with the
content of `s` there. -/
theorem Tab.exists_sepList {n : ℕ} (t : Tab n) :
    ∃ l : List (ℕ × ℤ),
      (∀ x ∈ l, x.1 ≤ n ∧ 1 ≤ (t.content x.1 - x.2).natAbs ∧
        (t.content x.1 - x.2).natAbs ≤ n + 1) ∧
      ∀ s : Tab n, s ≠ t → ∃ x ∈ l, s.content x.1 = x.2 := by
  have key : ∀ F : Finset (Tab n), ∃ l : List (ℕ × ℤ),
      (∀ x ∈ l, x.1 ≤ n ∧ 1 ≤ (t.content x.1 - x.2).natAbs ∧
        (t.content x.1 - x.2).natAbs ≤ n + 1) ∧
      ∀ s ∈ F, s ≠ t → ∃ x ∈ l, s.content x.1 = x.2 := by
    intro F
    induction F using Finset.cons_induction with
    | empty => exact ⟨[], fun x hx => absurd hx List.not_mem_nil, fun s hs => absurd hs (notMem_empty s)⟩
    | cons a F ha ih =>
      obtain ⟨l, h1, h2⟩ := ih
      rcases eq_or_ne a t with rfl | hat
      · exact ⟨l, h1, fun s hs hst => h2 s ((mem_cons.1 hs).resolve_left hst) hst⟩
      · obtain ⟨k, hk, h3, h4⟩ := Tab.exists_content_ne (Ne.symm hat)
        refine ⟨(k, a.content k) :: l, fun x hx => ?_, fun s hs hst => ?_⟩
        · rcases List.mem_cons.1 hx with rfl | hx
          · exact ⟨hk, h3, h4⟩
          · exact h1 x hx
        · rcases mem_cons.1 hs with rfl | hs
          · exact ⟨_, List.mem_cons_self, rfl⟩
          · obtain ⟨x, hx, hxs⟩ := h2 s hs hst
            exact ⟨x, List.mem_cons_of_mem _ hx, hxs⟩
  obtain ⟨l, h1, h2⟩ := key univ
  exact ⟨l, h1, fun s => h2 s (mem_univ s)⟩

variable {R : Type*} [CommRing R]

theorem numProd_eq_zero (q qi : R) {f : ℕ → ℤ} {l : List (ℕ × ℤ)}
    (h : ∃ x ∈ l, f x.1 = x.2) : numProd q qi f l = 0 := by
  obtain ⟨x, hx, h⟩ := h
  exact List.prod_eq_zero (List.mem_map.2 ⟨x, hx, by rw [h, sub_self]⟩)

theorem isUnit_numProd (u : Rˣ) {n : ℕ}
    (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, (u : R) ^ (2 * i)))
    {f : ℕ → ℤ} {l : List (ℕ × ℤ)}
    (h : ∀ x ∈ l, 1 ≤ (f x.1 - x.2).natAbs ∧ (f x.1 - x.2).natAbs ≤ n + 1) :
    IsUnit (numProd (u : R) (↑u⁻¹ : R) f l) := by
  refine List.prod_isUnit fun y hy => ?_
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
  exact isUnit_num_sub u hN _ _ (h x hx).1 (h x hx).2

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1) (hq2 : GenericUnits q)

include hqi hq2 in
/-- **The split at a generic parameter, read on the Jucys–Murphy elements and on the
generators.** -/
theorem exists_split (n : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    ∃ e : Hecke K q qi n ≃ₐ[K]
        ∀ lam : Nat.Partition (n + 1), Module.End K (StandardYoungTableau (partitionShape lam) → K),
      (∀ (s : Tab n), ∀ k ≤ n,
        e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1) ∧
      ∀ (lam : Nat.Partition (n + 1)) (i : Fin n) (s t : StandardYoungTableau (partitionShape lam)),
        e (Hecke.σ K q qi n i) lam (Pi.single t 1) s
          = SeminormalRep.seminormalGen q n (partitionShape_card_succ lam) i s t := by
  let u : Kˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  refine ⟨(heckeWedderburnOf q qi hqi hq2 n hsep).trans
    (AlgEquiv.piCongrRight fun lam => LinearMap.toMatrixAlgEquiv'.symm), fun s k hk => ?_,
    fun lam i s t => ?_⟩
  swap
  · change LinearMap.toMatrixAlgEquiv'.symm (SeminormalRep.seminormalRepOf q qi hqi hq2 n
      (partitionShape_card_succ lam) (Hecke.σ K q qi n i)) (Pi.single t 1) s = _
    rw [SeminormalRep.seminormalRepOf_σ]
    simp [LinearMap.toMatrixAlgEquiv'_symm]
  have hu : IsUnit (q - qi) := by
    have h2 := hq2.isUnit (m := (2 : ℕ)) (by norm_num)
    rw [rzpow_natCast, show 1 - q ^ 2 = -q * (q - qi) by linear_combination -hqi] at h2
    exact isUnit_of_mul_isUnit_right h2
  have h1 := SeminormalRep.seminormalRepOf_qJM q qi hqi hq2 n (partitionShape_card_succ s.1) k hk
  have h2 : LinearMap.toMatrixAlgEquiv'.symm (SeminormalRep.seminormalRepOf q qi hqi hq2 n
      (partitionShape_card_succ s.1) (qJM K q qi n k)) (Pi.single s.2 1)
        = rzpow q (2 * s.content k) • Pi.single s.2 1 := by
    rw [h1]
    funext i
    simp [SeminormalRep.jmDiagValR, Tab.content, LinearMap.toMatrixAlgEquiv'_symm, Pi.single_apply]
  rw [qJM_eq q qi hqi, map_add, map_one, map_smul, map_add, map_smul, map_one,
    LinearMap.add_apply, Module.End.one_apply, LinearMap.smul_apply, ← eq_sub_iff_add_eq',
    show ∀ (a : K) (v : StandardYoungTableau (partitionShape s.1) → K), a • v - v = (a - 1) • v from
      fun a v => by rw [sub_smul, one_smul]] at h2
  have h4 : rzpow q (2 * s.content k) - 1 = (q - qi) * num q qi (s.content k) := by
    have h3 := sub_mul_num u (s.content k)
    rw [rzpow_eq_units u.isUnit, IsUnit.unit_of_val_units]
    exact h3.symm
  rw [h4, mul_smul] at h2
  exact hu.smul_left_cancel.1 h2

variable {q qi} in
/-- Over the generic field the product of the `L̃_k - q^c [c]` over the list of `t` is a multiple of
the diagonal unit of `t`. -/
theorem jmProd_eq_unit {n : ℕ}
    {e : Hecke K q qi n ≃ₐ[K]
        ∀ lam : Nat.Partition (n + 1), Module.End K (StandardYoungTableau (partitionShape lam) → K)}
    (he : ∀ (s : Tab n), ∀ k ≤ n,
        e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1)
    (t : Tab n) {l : List (ℕ × ℤ)} (hl : ∀ x ∈ l, x.1 ≤ n)
    (hsep : ∀ s : Tab n, s ≠ t → ∃ x ∈ l, s.content x.1 = x.2) :
    jmProd q qi n l = numProd q qi t.content l • MathlibExt.SymmetricCasimir.unit e t.1 t.2 t.2 := by
  apply e.injective
  rw [map_smul, MathlibExt.SymmetricCasimir.unit, e.apply_symm_apply]
  funext mu
  refine (Pi.basisFun K (StandardYoungTableau (partitionShape mu))).ext fun s => ?_
  rw [Pi.basisFun_apply]
  have h := jmProd_apply (((Pi.evalAlgHom K _ mu)).comp e.toAlgHom) (Pi.single s 1)
    (Tab.content ⟨mu, s⟩) l fun x hx => he ⟨mu, s⟩ x.1 (hl x hx)
  refine h.trans ?_
  obtain ⟨lam, t⟩ := t
  by_cases hst : (⟨mu, s⟩ : Tab n) = ⟨lam, t⟩
  · obtain ⟨rfl, h2⟩ := Sigma.mk.inj_iff.1 hst
    obtain rfl := eq_of_heq h2
    simp only [Pi.smul_apply, Pi.single_eq_same, LinearMap.smul_apply, elem_apply, one_smul]
  · rw [numProd_eq_zero _ _ (hsep _ hst), zero_smul]
    rcases eq_or_ne mu lam with rfl | hm
    · have hs : t ≠ s := fun h => hst (by rw [h])
      simp only [Pi.smul_apply, Pi.single_eq_same, LinearMap.smul_apply, elem_apply,
        Pi.single_eq_of_ne hs, zero_smul, smul_zero]
    · simp only [Pi.smul_apply, Pi.single_eq_of_ne hm, smul_zero, LinearMap.zero_apply]

end Generic

/-! ## Separability -/

open MathlibExt.HochschildSeparableVanishing

instance : CharZero GenericField :=
  haveI : CharZero (LaurentPolynomial ℤ) :=
    ⟨fun a b h => by
      have h2 := congrArg (evalAt (1 : ℤˣ)) h
      simpa using h2⟩
  charZero_of_injective_algebraMap algebraMap_generic_injective

/-- Over `ℤ[t^{±1}]`: an element whose average is a product of differences of the `t^c [c]`. -/
theorem exists_avg_laurent (n : ℕ) :
    ∃ (l : Nat.Partition (n + 1) → List (ℕ × ℤ)) (t : Nat.Partition (n + 1) → Tab n)
      (z : Hecke (LaurentPolynomial ℤ) (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) n),
      (∀ lam, ∀ x ∈ l lam, 1 ≤ ((t lam).content x.1 - x.2).natAbs ∧
        ((t lam).content x.1 - x.2).natAbs ≤ n + 1) ∧
      avg (fun w : Perm (Fin (n + 1)) => stdElt n w) (fun w => stdElt n w⁻¹) z
        = (∏ lam, numProd (LaurentPolynomial.T 1 : LaurentPolynomial ℤ) (LaurentPolynomial.T (-1)) (t lam).content
            (l lam) ^ 2) • 1 := by
  set φ := algebraMap (LaurentPolynomial ℤ) GenericField
  have hu : φ (LaurentPolynomial.T 1) * φ (LaurentPolynomial.T (-1)) = 1 := by
    rw [← map_mul, T_mul_T_neg, map_one]
  obtain ⟨e, he, -⟩ := exists_split (φ (LaurentPolynomial.T 1)) (φ (LaurentPolynomial.T (-1))) hu
    genericUnits_genT n fun lam lam' h => by
      obtain ⟨m, hm⟩ := contentPowSum_separates genT (left_ne_zero_of_mul_eq_one hu)
        (notRootOfUnity_iff_genericUnits.2 genericUnits_genT) n lam lam' h
      refine ⟨m, isUnit_iff_ne_zero.2 (sub_ne_zero.2 ?_)⟩
      simp only [contentPowSumR, rzpow_eq_zpow] at hm ⊢
      convert hm using 4 <;> first | rfl | simp [genT, φ]
  have hne : ∀ lam : Nat.Partition (n + 1), Nonempty (StandardYoungTableau (partitionShape lam)) :=
    fun _ => inferInstance
  choose t' _ using fun lam => exists_true_iff_nonempty.2 (hne lam)
  let t : Nat.Partition (n + 1) → Tab n := fun lam => ⟨lam, t' lam⟩
  choose l hl hsep using fun lam => (t lam).exists_sepList
  let D := fun lam => numProd (LaurentPolynomial.T 1 : LaurentPolynomial ℤ)
    (LaurentPolynomial.T (-1)) (t lam).content (l lam)
  let E := fun lam => jmProd (LaurentPolynomial.T 1 : LaurentPolynomial ℤ)
    (LaurentPolynomial.T (-1)) n (l lam)
  have hE : ∀ lam, heckeMap φ _ _ n (E lam)
      = φ (D lam) • MathlibExt.SymmetricCasimir.unit e lam (t' lam) (t' lam) := fun lam => by
    rw [heckeMap_jmProd, map_numProd]
    exact jmProd_eq_unit he (t lam) (fun x hx => (hl lam x hx).1) (hsep lam)
  refine ⟨l, t, ∑ lam, (∏ m ∈ univ.erase lam, D m ^ 2) • symTrace _ _ n (E lam) • E lam,
    fun lam x hx => (hl lam x hx).2, heckeMap_injective φ _ _ n algebraMap_generic_injective ?_⟩
  have hz : heckeMap φ _ _ n
        (∑ lam, (∏ m ∈ univ.erase lam, D m ^ 2) • symTrace _ _ n (E lam) • E lam)
      = φ (∏ lam, D lam ^ 2) • ∑ lam, symTrace _ _ n
          (MathlibExt.SymmetricCasimir.unit e lam (t' lam) (t' lam)) •
            MathlibExt.SymmetricCasimir.unit e lam (t' lam) (t' lam) := by
    rw [map_sum, smul_sum]
    refine sum_congr rfl fun lam _ => ?_
    rw [heckeMap_smul, heckeMap_smul, ← symTrace_heckeMap, hE, map_smul, smul_eq_mul, smul_smul,
      smul_smul, smul_smul, ← mul_prod_erase univ _ (mem_univ lam), map_mul, map_pow]
    congr 1
    ring
  rw [heckeMap_avg, hz, heckeMap_smul, map_one]
  have h1 := (dualBases (φ (LaurentPolynomial.T 1)) (φ (LaurentPolynomial.T (-1))) hu n).avg_eq_one e t'
  rw [← h1]
  simp only [avg, mul_smul_comm, smul_mul_assoc, ← smul_sum]
  rfl

/-- **The Hecke algebra is separable when `[1]_q, …, [n+1]_q` are units.** Here `R` is any
commutative ring and `q` a unit; `q` may be a root of unity of large order, and `q = 1` is
allowed. -/
theorem exists_isSeparabilityFamily {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) (n : ℕ)
    (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, q ^ (2 * i))) :
    ∃ a b : Perm (Fin (n + 1)) → Hecke R q qi n, IsSeparabilityFamily (R := R) a b := by
  obtain ⟨l, t, z, hl, hz⟩ := exists_avg_laurent n
  let u : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  set ψ := evalAt u
  suffices H : ∀ p pi, p = ψ (LaurentPolynomial.T 1) → pi = ψ (LaurentPolynomial.T (-1)) →
      p = u → pi = ↑u⁻¹ →
      ∃ a b : Perm (Fin (n + 1)) → Hecke R p pi n, IsSeparabilityFamily (R := R) a b from
    H q qi (by simp [ψ, evalAt, u]) (by simp [ψ, evalAt, u]) rfl rfl
  rintro _ _ rfl rfl h1 h2
  have h3 := congrArg (heckeMap ψ _ _ n) hz
  rw [heckeMap_avg, heckeMap_smul, map_one, map_prod] at h3
  have hunit : IsUnit (∏ lam, ψ (numProd (LaurentPolynomial.T 1 : LaurentPolynomial ℤ) (LaurentPolynomial.T (-1))
      (t lam).content (l lam) ^ 2)) := by
    refine IsUnit.prod_iff.2 fun lam _ => ?_
    rw [map_pow, map_numProd, h1, h2]
    exact (isUnit_numProd u hN (hl lam)).pow 2
  obtain ⟨c, hc⟩ := hunit
  refine ⟨_, _, (dualBases _ _ (by rw [h1, h2, Units.mul_inv]) n).isSeparabilityFamily
    (z := (↑c⁻¹ : R) • heckeMap ψ _ _ n z) ?_⟩
  have h4 : avg (fun w : Perm (Fin (n + 1)) => stdElt n w) (fun w => stdElt n w⁻¹)
      ((↑c⁻¹ : R) • heckeMap ψ _ _ n z) = (↑c⁻¹ : R) • avg (fun w : Perm (Fin (n + 1)) => stdElt n w)
        (fun w => stdElt n w⁻¹) (heckeMap ψ _ _ n z) := by
    simp only [avg, mul_smul_comm, smul_mul_assoc, ← smul_sum]
  rw [h4, h3, ← hc, smul_smul, Units.inv_mul, one_smul]

/-- **`prop:hecke-separable-quantum-integers`.** Let `q` be a unit of the commutative ring `R`.
1. Trace functions on `H_{n+1}(R, q)` take arbitrary values on the block words of the partitions of
   `n + 1`, and are determined by them.
2. The centre is free of rank the number of partitions of `n + 1`.
3. If `[1]_q, …, [n+1]_q` are units then `H_{n+1}(R, q)` is separable. Here
   `q^{m-1} [m]_q = 1 + q² + ⋯ + q^{2(m-1)}`. -/
theorem hecke_centre_and_separability {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1)
    (n : ℕ) :
    (∀ b : Nat.Partition (n + 1) → R, ∃! t : Hecke R q qi n →ₗ[R] R,
      (∀ x y, t (x * y) = t (y * x)) ∧ ∀ μ, t (cocenterWord qi n μ) = b μ) ∧
    Nonempty (Subalgebra.toSubmodule (Subalgebra.center R (Hecke R q qi n)) ≃ₗ[R]
      (Nat.Partition (n + 1) → R)) ∧
    ((∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, q ^ (2 * i))) →
      ∃ a b : Perm (Fin (n + 1)) → Hecke R q qi n, IsSeparabilityFamily (R := R) a b) := by
  refine ⟨fun b => ?_, ⟨centreEquiv qi hqi n⟩, exists_isSeparabilityFamily q qi hqi n⟩
  obtain ⟨t, ht⟩ := (traceEquiv qi hqi n).surjective b
  refine ⟨t.1, ⟨t.2, fun μ => congrFun ht μ⟩, fun s hs => ?_⟩
  have h : traceEquiv qi hqi n ⟨s, hs.1⟩ = traceEquiv qi hqi n t :=
    (funext hs.2 : _ = b).trans ht.symm
  exact congrArg Subtype.val ((traceEquiv qi hqi n).injective h)

end QOU.SchurWeyl.HeckeSeparable
