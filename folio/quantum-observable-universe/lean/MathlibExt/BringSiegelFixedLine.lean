import MathlibExt.BringPolarizationForm
import MathlibExt.BringSymmetricLocus

/-!
# The `S₅`-fixed points of Bring's Siegel space are the line `τ C`

Riera and Rodríguez give the `S₅` action on `H₁(Bring, ℤ)` by integer matrices `α`, `β` in a
non-symplectic basis with intersection form `C` (tables `tA`, `tB`, `tC` of
`BringSymmetricLocus`), and state that Bring's period matrix is `τ₀ · P` with
`P = 5 − eeᵀ`, `e = (1, −1, −1, 1)` (`BringPolarizationForm.polEnd`).

This file supplies the missing link and proves that the `S₅`-fixed points of the Siegel space are
exactly that line:

* `symp_symplectic`, `symp_mul_inv`: an explicit integral symplectic basis `S` of `H₁(Bring, ℤ)`
  (`Sᵀ C S = J`, `S` invertible over `ℤ`).
* `symp_conj_tA`, `symp_conj_tB`: in that basis `α` and `β` are block diagonal,
  `[[g, 0], [0, g⁻ᵀ]]`, with explicit `4 × 4` integer `g` (the representation `χ₆` twice, on the
  two Lagrangian halves).
* `fixed_iff`: over any commutative ring, an endomorphism `Z` of `R⁴` satisfies `g Z gᵀ = Z` for
  both generators exactly when `Z = t P` (`t` is the `(0, 1)` entry of `Z`).
* `siegel_fixed_iff`: hence a point `Z` of the Siegel set fixed by `α` and `β` (acting by
  `Z ↦ (AZ + B)(CZ + D)⁻¹`) is exactly `Z = τ P` with `ι(τ̄ − τ) h(v, Pv) > 0`; over `ℂ`, with
  `ι = i`, this is `Im τ > 0`. Since `α` and `β` generate `S₅`, these are all the `S₅`-symmetric
  period matrices: one copy of the upper half-plane.

All integer identities are checked by the kernel; no `Matrix` is used.

## References

* R. Riera, R. E. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154 (1992).
-/

set_option autoImplicit false

namespace BringSiegelFixedLine

open Finset SiegelUpperHalfSpace BringPolarizationForm BringSymmetricLocus

/-! ## An integral symplectic basis in which `S₅` is block diagonal -/

/-- The symplectic basis: column `j` is the `j`-th basis vector in the coordinates `α₁, …, α₈`. -/
def symp : Fin 8 → Fin 8 → ℤ :=
  ![![0, -1, -1, 0, 2, 2, 2, 1],
    ![0, 0, 0, 1, 1, -1, -1, -3],
    ![-1, 0, 0, 0, 3, 0, 1, -1],
    ![0, 0, -1, 1, 1, -2, 2, -2],
    ![0, 0, -1, 0, 1, -1, 3, 1],
    ![-1, 1, 0, 0, 2, -2, 1, -1],
    ![-1, 0, 0, -1, 2, 1, 1, 2],
    ![0, 1, 0, 0, -1, -3, 0, -1]]

/-- The inverse of `symp`. -/
def sympInv : Fin 8 → Fin 8 → ℤ :=
  ![![1, 1, 1, -3, 2, 0, -2, 1],
    ![2, -1, -1, -1, -1, 3, -2, 0],
    ![-2, 0, 2, -1, 2, -1, -1, -1],
    ![-2, 1, -2, 1, 1, 1, 1, -3],
    ![0, 1, 0, -1, 1, 0, 0, 0],
    ![1, -1, 0, 0, -1, 1, -1, 0],
    ![0, -1, 1, 0, 0, 0, -1, 0],
    ![-1, 1, -1, 0, 1, 0, 1, -1]]

/-- Transpose of an integer table. -/
def ttr {n : ℕ} (M : Fin n → Fin n → ℤ) : Fin n → Fin n → ℤ := fun i j => M j i

/-- The standard symplectic form `J = [[0, 1], [−1, 0]]` on `ℤ⁴ ⊕ ℤ⁴`. -/
def tJ : Fin 8 → Fin 8 → ℤ :=
  fun i j => if (j : ℕ) = i + 4 then 1 else if (i : ℕ) = j + 4 then -1 else 0

/-- The identity table. -/
def tI {n : ℕ} : Fin n → Fin n → ℤ := fun i j => if i = j then 1 else 0

/-- **The basis is symplectic**: `Sᵀ C S = J`. -/
theorem symp_symplectic : tmul (tmul (ttr symp) tC) symp = tJ := by decide +kernel

/-- **The basis is integral**: `S S⁻¹ = S⁻¹ S = 1`. -/
theorem symp_mul_inv : tmul symp sympInv = tI ∧ tmul sympInv symp = tI := by decide +kernel

/-- The image of `α` on the first Lagrangian half. -/
def gA : Fin 4 → Fin 4 → ℤ :=
  ![![-1, 1, 1, -1],
    ![-1, 0, 0, 0],
    ![0, 0, 0, -1],
    ![0, -1, 0, 0]]

/-- `gA⁻ᵀ`. -/
def gAit : Fin 4 → Fin 4 → ℤ :=
  ![![0, 0, 1, 0],
    ![-1, 0, -1, 0],
    ![0, 0, -1, -1],
    ![0, -1, 1, 0]]

/-- The image of `β` on the first Lagrangian half. -/
def gB : Fin 4 → Fin 4 → ℤ :=
  ![![1, -1, -1, 1],
    ![0, -1, 0, 0],
    ![0, 0, -1, 0],
    ![0, 0, 0, -1]]

/-- `gB⁻ᵀ`. -/
def gBit : Fin 4 → Fin 4 → ℤ :=
  ![![1, 0, 0, 0],
    ![-1, -1, 0, 0],
    ![-1, 0, -1, 0],
    ![1, 0, 0, -1]]

/-- The block-diagonal table `[[g, 0], [0, g']]`. -/
def blk (g g' : Fin 4 → Fin 4 → ℤ) : Fin 8 → Fin 8 → ℤ := fun i j =>
  if hi : (i : ℕ) < 4 then
    if hj : (j : ℕ) < 4 then g ⟨i, hi⟩ ⟨j, hj⟩ else 0
  else if hj : (j : ℕ) < 4 then 0 else g' ⟨i - 4, by omega⟩ ⟨j - 4, by omega⟩

/-- **`α` in the symplectic basis**: `S⁻¹ α S = [[gA, 0], [0, gA⁻ᵀ]]`. -/
theorem symp_conj_tA : tmul (tmul sympInv tA) symp = blk gA gAit := by decide +kernel

/-- **`β` in the symplectic basis**: `S⁻¹ β S = [[gB, 0], [0, gB⁻ᵀ]]`. -/
theorem symp_conj_tB : tmul (tmul sympInv tB) symp = blk gB gBit := by decide +kernel

/-- `4 × 4` table product. -/
def tmul4 (M N : Fin 4 → Fin 4 → ℤ) : Fin 4 → Fin 4 → ℤ := fun i j => ∑ k, M i k * N k j

theorem gAit_spec : tmul4 gAit (ttr gA) = tI ∧ tmul4 (ttr gA) gAit = tI := by decide +kernel

theorem gBit_spec : tmul4 gBit (ttr gB) = tI ∧ tmul4 (ttr gB) gBit = tI := by decide +kernel

/-- The table of the Riera–Rodríguez form `P = 5 − eeᵀ`. -/
def polT : Fin 4 → Fin 4 → ℤ :=
  ![![4, 1, 1, -1], ![1, 4, -1, 1], ![1, -1, 4, 1], ![-1, 1, 1, 4]]

/-- `P` is invariant: `g P gᵀ = P` for both generators. -/
theorem polT_invariant :
    tmul4 (tmul4 gA polT) (ttr gA) = polT ∧ tmul4 (tmul4 gB polT) (ttr gB) = polT := by
  decide +kernel

/-! ## Endomorphisms of `R⁴` from integer tables -/

variable {R : Type*} [CommRing R]

/-- The endomorphism of `R⁴` with integer table `M`. -/
def op4 (M : Fin 4 → Fin 4 → ℤ) : Module.End R (Fin 4 → R) where
  toFun v i := ∑ j, (M i j : R) * v j
  map_add' v w := by ext i; simp [mul_add, sum_add_distrib]
  map_smul' c v := by ext i; simp [mul_sum]; exact sum_congr rfl fun _ _ => by ring

theorem op4_apply (M : Fin 4 → Fin 4 → ℤ) (v : Fin 4 → R) (i : Fin 4) :
    (op4 M : Module.End R _) v i = ∑ j, (M i j : R) * v j := rfl

theorem op4_mul (M N : Fin 4 → Fin 4 → ℤ) :
    (op4 (tmul4 M N) : Module.End R _) = op4 M * op4 N := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [Module.End.mul_apply, op4_apply, op4_apply]
  simp only [op4_apply, tmul4, Int.cast_sum, Int.cast_mul, sum_mul, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

theorem op4_one : (op4 tI : Module.End R (Fin 4 → R)) = 1 := by
  refine LinearMap.ext fun v => funext fun i => ?_
  simp [op4_apply, tI]

/-- `P` as an integer table. -/
theorem polEnd_eq_op4 : (polEnd : Module.End R (Fin 4 → R)) = op4 polT := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [op4_apply, Fin.sum_univ_four]
  fin_cases i <;> simp [polEnd, polC, polT] <;> ring

/-- The entry `Xᵢⱼ` of an endomorphism of `R⁴`. -/
def ent4 (X : Module.End R (Fin 4 → R)) (i j : Fin 4) : R := X (fun k => if j = k then 1 else 0) i

theorem apply_eq_sum4 (X : Module.End R (Fin 4 → R)) (v : Fin 4 → R) (i : Fin 4) :
    X v i = ∑ j, ent4 X i j * v j := by
  rw [LinearMap.pi_apply_eq_sum_univ X v]
  simp only [sum_apply, Pi.smul_apply, smul_eq_mul, ent4]
  exact sum_congr rfl fun _ _ => by ring

theorem op4_basis (M : Fin 4 → Fin 4 → ℤ) (j k : Fin 4) :
    (op4 M : Module.End R _) (fun l => if j = l then 1 else 0) k = M k j := by
  rw [op4_apply]; simp

/-- The entries of `g Z gᵀ`. -/
theorem ent4_conj (g : Fin 4 → Fin 4 → ℤ) (Z : Module.End R (Fin 4 → R)) (i j : Fin 4) :
    ent4 (op4 g * Z * op4 (ttr g)) i j =
      ∑ k, ∑ l, ((g i k * g j l : ℤ) : R) * ent4 Z k l := by
  rw [ent4, Module.End.mul_apply, Module.End.mul_apply, op4_apply]
  refine sum_congr rfl fun k _ => ?_
  rw [apply_eq_sum4 Z, mul_sum]
  refine sum_congr rfl fun l _ => ?_
  rw [op4_basis]
  simp only [ttr, Int.cast_mul]
  ring

/-! ## The invariant forms, by an integer certificate -/

/-- The linear form `z ↦ Σ tₖₗ zₖₗ` of an integer table. -/
def evalF4 (t : Fin 4 → Fin 4 → ℤ) (z : Fin 4 → Fin 4 → R) : R := ∑ k, ∑ l, (t k l : R) * z k l

/-- The invariance equation `(g Z gᵀ − Z)ᵢⱼ` as an integer table. -/
def eqT (g : Fin 4 → Fin 4 → ℤ) (i j : Fin 4) : Fin 4 → Fin 4 → ℤ :=
  fun k l => g i k * g j l - (if k = i then 1 else 0) * (if l = j then 1 else 0)

theorem evalF4_eqT (g : Fin 4 → Fin 4 → ℤ) (Z : Module.End R (Fin 4 → R)) (i j : Fin 4) :
    evalF4 (eqT g i j) (ent4 Z) = ent4 (op4 g * Z * op4 (ttr g)) i j - ent4 Z i j := by
  rw [ent4_conj]
  simp only [evalF4, eqT, Int.cast_sub, sub_mul, sum_sub_distrib]
  congr 1
  rw [sum_eq_single i (fun k _ hk => by simp [hk]) (by simp)]
  rw [sum_eq_single j (fun l _ hl => by simp [hl]) (by simp)]
  simp

/-- `n mod 4` in `Fin 4`. -/
def fin4 (n : ℕ) : Fin 4 := ⟨n % 4, Nat.mod_lt _ (by norm_num)⟩

/-- The equation coded by `n`: generator `α` if `n < 16`, else `β`; entry
`(n / 4 mod 4, n mod 4)`. -/
def eqCode (n : ℕ) : Fin 4 → Fin 4 → ℤ := eqT (if n < 16 then gA else gB) (fin4 (n / 4)) (fin4 n)

/-- A certificate: a list of `(coefficient, equation code)`. -/
def combo4 (l : List (ℤ × ℕ)) : Fin 4 → Fin 4 → ℤ :=
  fun p q => (l.map fun e => e.1 * eqCode e.2 p q).sum

theorem evalF4_combo_eq_zero {z : Fin 4 → Fin 4 → R} (hz : ∀ n, evalF4 (eqCode n) z = 0) :
    ∀ l : List (ℤ × ℕ), evalF4 (combo4 l) z = 0 := by
  intro l
  induction l with
  | nil => simp [evalF4, combo4]
  | cons e l ih =>
    have h1 : evalF4 (combo4 (e :: l)) z =
        (e.1 : R) * evalF4 (eqCode e.2) z + evalF4 (combo4 l) z := by
      simp only [evalF4, combo4, List.map_cons, List.sum_cons, Int.cast_add, Int.cast_mul,
        add_mul, sum_add_distrib, mul_sum, mul_assoc]
    rw [h1, hz, ih, mul_zero, add_zero]

/-- The target `zₚq − Pₚq z₀₁`. -/
def tgt4 (p q : Fin 4) : Fin 4 → Fin 4 → ℤ :=
  fun k l => (if k = p then 1 else 0) * (if l = q then 1 else 0) -
    polT p q * ((if k = 0 then 1 else 0) * (if l = 1 then 1 else 0))

theorem evalF4_tgt4 (p q : Fin 4) (z : Fin 4 → Fin 4 → R) :
    evalF4 (tgt4 p q) z = z p q - (polT p q : R) * z 0 1 := by
  simp only [evalF4, tgt4, Int.cast_sub, Int.cast_mul, sub_mul, sum_sub_distrib]
  congr 1
  · rw [sum_eq_single p (fun k _ hk => by simp [hk]) (by simp)]
    rw [sum_eq_single q (fun l _ hl => by simp [hl]) (by simp)]
    simp
  · rw [sum_eq_single 0 (fun k _ hk => by simp [hk]) (by simp)]
    rw [sum_eq_single 1 (fun l _ hl => by simp [hl]) (by simp)]
    simp

/-- The certificates, one per entry `(p, q)`. -/
def cert4 : Fin 4 → Fin 4 → List (ℤ × ℕ) :=
  ![![[(-1, 0), (1, 1), (-1, 2), (2, 3), (3, 17), (1, 18), (-2, 19)],
      [],
      [(-1, 2), (1, 3), (1, 17), (-1, 19)],
      [(-1, 3), (-1, 17)]],
    ![[(-1, 0), (1, 1), (-1, 4), (1, 17), (1, 18), (-1, 19)],
      [(-1, 0), (1, 1), (-1, 2), (2, 3), (-1, 5), (3, 17), (1, 18), (-2, 19)],
      [(-1, 3), (-1, 6), (-1, 17)],
      [(-1, 7)]],
    ![[(1, 0), (-1, 1), (-1, 2), (1, 3), (1, 5), (1, 6), (-1, 8), (1, 9), (1, 10), (1, 17)],
      [(1, 0), (-1, 3), (-1, 4), (1, 5), (1, 6), (-1, 8), (1, 10), (-1, 17), (1, 19)],
      [(1, 1), (-1, 2), (3, 3), (-1, 4), (1, 6), (-1, 7), (-1, 8), (-1, 11), (3, 17), (1, 18),
       (-2, 19)],
      [(1, 1), (-1, 2), (1, 3), (-1, 4), (1, 6), (-1, 8), (1, 10), (-1, 11), (1, 17), (1, 18),
       (-1, 19)]],
    ![[(1, 0), (-1, 3), (-1, 4), (1, 5), (1, 6), (-1, 8), (1, 9), (1, 10), (-1, 17), (1, 19)],
      [(1, 1), (-1, 2), (1, 3), (-1, 4), (1, 6), (-1, 8), (1, 10), (1, 17), (1, 18), (-1, 19)],
      [(1, 1), (1, 2), (-1, 4), (-1, 7), (-1, 8), (-1, 11)],
      [(1, 1), (-1, 2), (3, 3), (-1, 4), (1, 6), (-1, 7), (-1, 8), (1, 10), (-1, 11), (3, 17),
       (1, 18), (-2, 19)]]]

theorem cert4_ok : ∀ p q : Fin 4, combo4 (cert4 p q) = tgt4 p q := by decide +kernel

/-- **The `S₅`-invariant forms are the multiples of `P`**: over any commutative ring, `Z` satisfies
`g Z gᵀ = Z` for both generators exactly when `Z = t P`; then `t = Z₀₁`. -/
theorem fixed_iff (Z : Module.End R (Fin 4 → R)) :
    (op4 gA * Z * op4 (ttr gA) = Z ∧ op4 gB * Z * op4 (ttr gB) = Z) ↔
      ∃ t : R, Z = t • polEnd := by
  constructor
  · rintro ⟨hA, hB⟩
    have hz : ∀ n, evalF4 (eqCode n) (ent4 Z) = 0 := by
      intro n
      rw [eqCode]
      split_ifs
      · rw [evalF4_eqT, hA, sub_self]
      · rw [evalF4_eqT, hB, sub_self]
    have hent : ∀ p q, ent4 Z p q = (polT p q : R) * ent4 Z 0 1 := fun p q => by
      have := evalF4_combo_eq_zero hz (cert4 p q)
      rw [cert4_ok, evalF4_tgt4] at this
      exact sub_eq_zero.1 this
    refine ⟨ent4 Z 0 1, LinearMap.ext fun v => funext fun i => ?_⟩
    rw [apply_eq_sum4, polEnd_eq_op4, LinearMap.smul_apply, Pi.smul_apply, op4_apply,
      smul_eq_mul, mul_sum]
    exact sum_congr rfl fun j _ => by rw [hent]; ring
  · rintro ⟨t, rfl⟩
    have key : ∀ g : Fin 4 → Fin 4 → ℤ, tmul4 (tmul4 g polT) (ttr g) = polT →
        (op4 g : Module.End R _) * (t • polEnd) * op4 (ttr g) = t • polEnd := fun g hg => by
      rw [mul_smul_comm, smul_mul_assoc, polEnd_eq_op4, ← op4_mul, ← op4_mul, hg]
    exact ⟨key gA polT_invariant.1, key gB polT_invariant.2⟩

/-! ## The fixed points in the Siegel set -/

/-- The block operator `[[g, 0], [0, g⁻ᵀ]]` of a generator. -/
def gen (g g' : Fin 4 → Fin 4 → ℤ) : Blocks (Module.End R (Fin 4 → R)) :=
  ⟨op4 g, 0, 0, op4 g'⟩

/-- `α` and `β` act on the Siegel set by `Z ↦ g Z gᵀ`. -/
theorem act_gen (g g' : Fin 4 → Fin 4 → ℤ) (h : tmul4 g' (ttr g) = tI ∧ tmul4 (ttr g) g' = tI)
    (Z : Module.End R (Fin 4 → R)) : act (gen g g') Z = op4 g * Z * op4 (ttr g) := by
  let u : (Module.End R (Fin 4 → R))ˣ :=
    ⟨op4 g', op4 (ttr g), by rw [← op4_mul, h.1, op4_one], by rw [← op4_mul, h.2, op4_one]⟩
  have hu : Ring.inverse (op4 g' : Module.End R (Fin 4 → R)) = op4 (ttr g) :=
    Ring.inverse_unit u
  simp only [act, gen, add_zero, zero_mul, zero_add, hu]

/-- **The `S₅`-fixed points of Bring's Siegel space are the line `τ P`.** In the symplectic basis
`symp`, a point `Z` of the Siegel set fixed by `α` and `β` is exactly `Z = τ P` with
`ι(τ̄ − τ) h(v, Pv) > 0` for `v ≠ 0`; over `ℂ` with `ι = i` this says `Im τ > 0`. -/
theorem siegel_fixed_iff {K : Type*} [CommRing K] [StarRing K] [PartialOrder K] (ι : K)
    (Z : Module.End K (Fin 4 → K)) :
    (Z ∈ siegelSet stdS stdH ι ∧ act (gen gA gAit) Z = Z ∧ act (gen gB gBit) Z = Z) ↔
      ∃ τ : K, Z = τ • polEnd ∧ ∀ v, v ≠ 0 → 0 < ι * ((star τ - τ) * stdH v (polEnd v)) := by
  rw [act_gen gA gAit gAit_spec, act_gen gB gBit gBit_spec]
  constructor
  · rintro ⟨hZ, hA, hB⟩
    obtain ⟨τ, rfl⟩ := (fixed_iff Z).1 ⟨hA, hB⟩
    exact ⟨τ, rfl, (smul_polEnd_mem_siegelSet_iff ι τ).1 hZ⟩
  · rintro ⟨τ, rfl, hτ⟩
    exact ⟨(smul_polEnd_mem_siegelSet_iff ι τ).2 hτ, (fixed_iff _).2 ⟨τ, rfl⟩⟩

end BringSiegelFixedLine
