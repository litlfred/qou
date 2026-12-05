import Mathlib.Algebra.FreeAlgebra
import QOU.MassTheory.MTower.CableTrap

/-!
# The ribbon bond lemma at every colour `k`

Front U-rb of the mass-tower ledger (thread M3, Dec 4 2026). `RibbonBond.lean` proves the bond
lemma at colour `1`. Here it is proved for every colour `k ≥ 1`.

**Setting.** `A` is a `K`-algebra (`K` any commutative ring) with letters `t : ℕ → A` satisfying the
far-commutation and braid relations (no quadratic relation is used), a tower of subalgebras `S n`
(`t i ∈ S n` for `1 ≤ i < n`), and conditional expectations `E n` that are left `S n`-linear and
satisfy the Markov rule `E n (a t_n b) = w (a b)` for `a, b ∈ S n` (`CableTower`). This is the
conditional-expectation form of the Ocneanu trace used in `CableTrap.lean`; `t = σ` with `w = z`
and `t = σ⁻¹` with `w = z̄` are both instances.

**The cable crossing.** `R o k m` is the crossing of a `k`-cable with an `m`-cable, on strands
`o+1, …, o+k+m`: `R = U₁ ⋯ U_m`, `U_j = t_{o+k+j−1} ⋯ t_{o+j}` (for `o = 0`, `k = m = 3` this is the
word `R₃₃` of `CableTrap.lean`).

**Results.**
* `R_conj`: `R t_{o+m+j} = t_{o+j} R` for `1 ≤ j < k` (the crossing carries the upper cable's letters
  to the lower cable's), and `R_lift_conj`: the same for any polynomial in those letters.
* **`chain_R`** (closing the upper cable): `E_{o+k} ∘ ⋯ ∘ E_{o+k+m−1} (R o k m) = w^m (t_{o+k−1} ⋯ t_{o+1})^m`.
  The proof uses only the braid relation and the Markov rule; each closing step peels the last
  strand off and moves the remainder through `R` by `R_conj`.
* **`cable_kink`**: with `P` a one-row projector on the lower cable (`P t_i = c P`) and `P'` the same
  polynomial on the upper cable, `P · E-chain(R P') = w^k c^{k(k−1)} P`. With `[2] w = c²` this is
  `[2]^{-k} θ_k P`, `θ_k = c^{k(k+1)}`: the ribbon twist (`kink_weight`).
* **`ribbon_bond_colour`**: four `k`-cables; `X` on cables 0–1 ending on the projector of cable 1,
  the bond `R` between cables 1 and 2, `Y` on cables 2–3 whose closure over cable 3 is a multiple
  of the projector on cable 2 (`Y`'s own cut). Then
  `τ(X R Y) · τ(P) · [2]^k = θ_k · τ(X) · τ(Y)`.
* **`ribbon_bond_colour_mixed`**: the bond `l = a σ + b σ⁻¹` (two towers, the same trace):
  `τ(X (a R_σ + b R_{σ⁻¹}) Y) · τ(P) · [2]^k = (a θ_k + b θ_k⁻¹) τ(X) τ(Y)` (`θ_k⁻¹ = (q⁻¹)^{k(k+1)}`).
  With `J^fr = [2]^{k n} τ` and `τ(P) [2]^k = [k+1]` this is the probe's
  `J^fr(X·l·Y) = J^fr(X) J^fr(Y) β_k / [k+1]`, `β_k = a θ_k + b θ_k⁻¹`.

No `sorry`, no axiom, no division: `[2]`, `τ(P)` appear multiplied out.
-/

set_option autoImplicit false

namespace QOU.MTower.RibbonBondColour

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- Braid letters with a Markov tower of conditional expectations. -/
structure CableTower (t : ℕ → A) (S : ℕ → Subalgebra K A) (E : ℕ → A →ₗ[K] A) (w : K) : Prop where
  far : ∀ i j, 1 ≤ i → i + 2 ≤ j → t i * t j = t j * t i
  braid : ∀ i, 1 ≤ i → t i * t (i + 1) * t i = t (i + 1) * t i * t (i + 1)
  mem : ∀ i n, 1 ≤ i → i < n → t i ∈ S n
  mono : ∀ n, S n ≤ S (n + 1)
  left : ∀ n a x, a ∈ S n → E n (a * x) = a * E n x
  markov : ∀ n a b, a ∈ S n → b ∈ S n → E n (a * t n * b) = w • (a * b)

variable {t : ℕ → A} {S : ℕ → Subalgebra K A} {E : ℕ → A →ₗ[K] A} {w : K}

/-- Descending word `t_{a+l−1} ⋯ t_{a+1} t_a`. -/
def desc (t : ℕ → A) (a : ℕ) : ℕ → A
  | 0 => 1
  | l + 1 => t (a + l) * desc t a l

/-- The crossing of a `k`-cable with an `m`-cable on strands `o+1, …, o+k+m`. -/
def R (t : ℕ → A) (o k : ℕ) : ℕ → A
  | 0 => 1
  | m + 1 => R t o k m * desc t (o + m + 1) k

/-- Close strands `a+1, …, a+m` (apply `E_{a+m−1}` first, `E_a` last). -/
def chainE (E : ℕ → A →ₗ[K] A) (a : ℕ) : ℕ → A → A
  | 0, x => x
  | m + 1, x => chainE E a m (E (a + m) x)

namespace CableTower

section Tower

variable (T : CableTower t S E w)
include T

theorem S_mono {n n' : ℕ} (h : n ≤ n') : S n ≤ S n' := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans (T.mono _)

theorem far' (i j : ℕ) (hi : 1 ≤ i) (hj : 1 ≤ j) (h : i + 2 ≤ j ∨ j + 2 ≤ i) :
    t i * t j = t j * t i := by
  rcases h with h | h
  · exact T.far i j hi h
  · exact (T.far j i hj h).symm

theorem desc_mem (a l n : ℕ) (ha : 1 ≤ a) (h : a + l ≤ n) : desc t a l ∈ S n := by
  induction l with
  | zero => exact (S n).one_mem
  | succ l ih => exact (S n).mul_mem (T.mem _ _ (by omega) (by omega)) (ih (by omega))

theorem desc_far (a l i : ℕ) (ha : 1 ≤ a) (hi : 1 ≤ i) (h : i + 2 ≤ a ∨ a + l + 1 ≤ i) :
    t i * desc t a l = desc t a l * t i := by
  induction l with
  | zero => simp [desc]
  | succ l ih =>
    simp only [desc]
    rw [← mul_assoc, T.far' i (a + l) hi (by omega) (by omega), mul_assoc, ih (by omega), mul_assoc]

/-- `t_{a+l−1} ⋯ t_a · t_{i+1} = t_i · t_{a+l−1} ⋯ t_a` for `a ≤ i`, `i + 1 < a + l`. -/
theorem desc_conj (a l i : ℕ) (ha : 1 ≤ a) (hai : a ≤ i) (hil : i + 1 < a + l) :
    desc t a l * t (i + 1) = t i * desc t a l := by
  induction l with
  | zero => omega
  | succ l ih =>
    simp only [desc]
    by_cases hlt : i + 1 < a + l
    · rw [mul_assoc, ih hlt, ← mul_assoc, ← mul_assoc,
        T.far' (a + l) i (by omega) (by omega) (by omega)]
    · obtain ⟨l', rfl⟩ : ∃ l', l = l' + 1 := ⟨l - 1, by omega⟩
      have hi : i = a + l' := by omega
      subst hi
      simp only [desc]
      have hc := T.desc_far a l' (a + l' + 1) ha (by omega) (Or.inr (by omega))
      rw [show a + (l' + 1) = a + l' + 1 by ring]
      calc t (a + l' + 1) * (t (a + l') * desc t a l') * t (a + l' + 1)
          = t (a + l' + 1) * t (a + l') * (desc t a l' * t (a + l' + 1)) := by noncomm_ring
        _ = (t (a + l' + 1) * t (a + l') * t (a + l' + 1)) * desc t a l' := by
          rw [← hc]; noncomm_ring
        _ = (t (a + l') * t (a + l' + 1) * t (a + l')) * desc t a l' := by
          rw [T.braid (a + l') (by omega)]
        _ = t (a + l') * (t (a + l' + 1) * (t (a + l') * desc t a l')) := by noncomm_ring

theorem R_mem (o k m : ℕ) : R t o k m ∈ S (o + k + m) := by
  induction m with
  | zero => exact (S _).one_mem
  | succ m ih =>
    exact (S _).mul_mem (T.S_mono (by omega) ih) (T.desc_mem _ _ _ (by omega) (by omega))

/-- **The crossing carries the upper cable's letters to the lower cable's.** -/
theorem R_conj (o k m j : ℕ) (hj : 1 ≤ j) (hjk : j < k) :
    R t o k m * t (o + m + j) = t (o + j) * R t o k m := by
  induction m with
  | zero => simp [R]
  | succ m ih =>
    simp only [R]
    have h := T.desc_conj (o + m + 1) k (o + m + j) (by omega) (by omega) (by omega)
    rw [show o + (m + 1) + j = o + m + j + 1 by ring, mul_assoc, h, ← mul_assoc, ih]
    noncomm_ring

theorem R_desc (o k m a l : ℕ) (ha : 1 ≤ a) (hal : a + l ≤ k) :
    R t o k m * desc t (o + m + a) l = desc t (o + a) l * R t o k m := by
  induction l with
  | zero => simp [desc]
  | succ l ih =>
    simp only [desc]
    rw [← mul_assoc, show o + m + a + l = o + m + (a + l) by ring,
      T.R_conj o k m (a + l) (by omega) (by omega), mul_assoc, ih (by omega), ← mul_assoc,
      show o + (a + l) = o + a + l by ring]

theorem chainE_left (a m : ℕ) (x' x : A) (hx' : x' ∈ S a) :
    chainE E a m (x' * x) = x' * chainE E a m x := by
  induction m generalizing x with
  | zero => rfl
  | succ m ih =>
    simp only [chainE]
    rw [T.left _ _ _ (T.S_mono (by omega) hx'), ih]

omit T in
theorem chainE_smul (a m : ℕ) (r : K) (x : A) : chainE E a m (r • x) = r • chainE E a m x := by
  induction m generalizing x with
  | zero => rfl
  | succ m ih => simp only [chainE]; rw [map_smul, ih]

omit T in
theorem chainE_add (a m : ℕ) (x y : A) : chainE E a m (x + y) = chainE E a m x + chainE E a m y := by
  induction m generalizing x y with
  | zero => rfl
  | succ m ih => simp only [chainE]; rw [map_add, ih]

omit T in
theorem chainE_comp (a m n : ℕ) (x : A) :
    chainE E a (m + n) x = chainE E a m (chainE E (a + m) n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [← add_assoc]; simp only [chainE]; rw [ih, show a + m + n = a + (m + n) by ring]

omit T in
theorem chainE_tau (τ : A →ₗ[K] K) (hτ : ∀ n y, τ (E n y) = τ y) (a m : ℕ) (x : A) :
    τ (chainE E a m x) = τ x := by
  induction m generalizing x with
  | zero => rfl
  | succ m ih => simp only [chainE]; rw [ih, hτ]

/-- **Closing the upper cable of the crossing**: `E-chain(R o (k+1) m) = w^m (t_{o+k} ⋯ t_{o+1})^m`. -/
theorem chain_R (o k m : ℕ) :
    chainE E (o + (k + 1)) m (R t o (k + 1) m) = w ^ m • (desc t (o + 1) k) ^ m := by
  induction m with
  | zero => simp [chainE, R]
  | succ m ih =>
    simp only [chainE, R, desc]
    have e1 : o + m + 1 + k = o + (k + 1) + m := by ring
    rw [e1, ← mul_assoc, T.markov _ _ _ (T.R_mem o (k + 1) m) (T.desc_mem _ _ _ (by omega) (by omega)),
      T.R_desc o (k + 1) m 1 k le_rfl (by omega), chainE_smul,
      T.chainE_left _ _ _ _ (T.desc_mem _ _ _ (by omega) (by omega)), ih, pow_succ', pow_succ',
      mul_smul_comm, smul_smul, mul_comm w]

end Tower

end CableTower

open CableTower

/-! ## Projectors as polynomials in the cable letters -/

/-- A polynomial `p` in `k − 1` letters, placed on the cable with offset `o`: the letter `i` goes to
`g (o + 1 + i)`. The Jones–Wenzl projector of every cable is the same `p`. -/
noncomputable def lift (g : ℕ → A) (o k : ℕ) : FreeAlgebra K (Fin (k - 1)) →ₐ[K] A :=
  FreeAlgebra.lift K (fun i => g (o + 1 + i.val))

namespace CableTower

section Lift

variable (T : CableTower t S E w)
include T

theorem lift_mem (g : ℕ → A) (α β : K) (hg : ∀ i, g i = α • t i + algebraMap K A β)
    (o k : ℕ) (p : FreeAlgebra K (Fin (k - 1))) : lift g o k p ∈ S (o + k) := by
  induction p using FreeAlgebra.induction with
  | grade0 r => simp only [AlgHom.commutes]; exact (S _).algebraMap_mem r
  | grade1 i =>
    simp only [lift, FreeAlgebra.lift_ι_apply, hg]
    exact (S _).add_mem ((S _).smul_mem (T.mem _ _ (by omega) (by omega)) _)
      ((S _).algebraMap_mem β)
  | mul a b ha hb => rw [map_mul]; exact (S _).mul_mem ha hb
  | add a b ha hb => rw [map_add]; exact (S _).add_mem ha hb

/-- The crossing carries the projector of the upper cable to the projector of the lower one. -/
theorem R_lift_conj (g : ℕ → A) (α β : K) (hg : ∀ i, g i = α • t i + algebraMap K A β)
    (o k m : ℕ) (p : FreeAlgebra K (Fin (k - 1))) :
    R t o k m * lift g (o + m) k p = lift g o k p * R t o k m := by
  induction p using FreeAlgebra.induction with
  | grade0 r => simp only [AlgHom.commutes]; exact (Algebra.commutes r _).symm
  | grade1 i =>
    simp only [lift, FreeAlgebra.lift_ι_apply, hg]
    have h := T.R_conj o k m (1 + i.val) (by omega) (by omega)
    rw [show o + m + 1 + i.val = o + m + (1 + i.val) by ring,
      show o + 1 + i.val = o + (1 + i.val) by ring, mul_add, add_mul, mul_smul_comm,
      smul_mul_assoc, h, Algebra.commutes]
  | mul a b ha hb => rw [map_mul, map_mul, ← mul_assoc, ha, mul_assoc, hb, mul_assoc]
  | add a b ha hb => rw [map_add, map_add, mul_add, add_mul, ha, hb]

end Lift

end CableTower

/-- A one-row element absorbs every descending word in its cable's letters as a power of `c`. -/
theorem onerow_desc (P : A) (c : K) (o k : ℕ) (hP : ∀ i, o < i → i < o + k → P * t i = c • P)
    (a l : ℕ) (ha : o < a) (hal : a + l ≤ o + k) : P * desc t a l = c ^ l • P := by
  induction l with
  | zero => simp [desc]
  | succ l ih =>
    simp only [desc]
    rw [← mul_assoc, hP _ (by omega) (by omega), smul_mul_assoc, ih (by omega), smul_smul, pow_succ']

theorem onerow_desc_pow (P : A) (c : K) (o k : ℕ) (hP : ∀ i, o < i → i < o + k → P * t i = c • P)
    (a l : ℕ) (ha : o < a) (hal : a + l ≤ o + k) (n : ℕ) :
    P * (desc t a l) ^ n = (c ^ l) ^ n • P := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, onerow_desc P c o k hP a l ha hal, smul_smul,
      pow_succ]

/-- **The ribbon kink at colour `k + 1`.** With `P` one-row on the lower cable (`P t_i = c P`,
`P² = P`), and `P'` the same polynomial on the upper cable, closing the upper cable of
`R · P'` and projecting gives `w^{k+1} c^{(k+1)k} P`. -/
theorem cable_kink (T : CableTower t S E w) (g : ℕ → A) (α β : K)
    (hg : ∀ i, g i = α • t i + algebraMap K A β) (o k : ℕ) (p : FreeAlgebra K (Fin (k + 1 - 1)))
    (c : K) (hP : ∀ i, o < i → i < o + (k + 1) → lift g o (k + 1) p * t i = c • lift g o (k + 1) p)
    (hidem : lift g o (k + 1) p * lift g o (k + 1) p = lift g o (k + 1) p) :
    lift g o (k + 1) p * chainE E (o + (k + 1)) (k + 1)
        (R t o (k + 1) (k + 1) * lift g (o + (k + 1)) (k + 1) p) =
      (w ^ (k + 1) * c ^ (k * (k + 1))) • lift g o (k + 1) p := by
  rw [T.R_lift_conj g α β hg o (k + 1) (k + 1) p,
    T.chainE_left _ _ _ _ (T.lift_mem g α β hg o (k + 1) p), ← mul_assoc, hidem, T.chain_R,
    mul_smul_comm, onerow_desc_pow _ c o (k + 1) hP (o + 1) k (by omega) (by omega), smul_smul,
    ← pow_mul]

/-- `[2]^k w^k c^{k(k−1)} = c^{k(k+1)}` whenever `[2] w = c²`: the twist eigenvalue `θ_k`. -/
theorem kink_weight (d w c : K) (h : d * w = c ^ 2) (k : ℕ) :
    d ^ (k + 1) * (w ^ (k + 1) * c ^ (k * (k + 1))) = c ^ ((k + 1) * (k + 2)) := by
  rw [← mul_assoc, ← mul_pow, h, ← pow_mul, ← pow_add]
  congr 1; ring

/-- **Ribbon bond lemma at colour `k + 1`.** Four cables of `k + 1` strands. `X ∈ S(2(k+1))` ends on
the projector `P₁` of cable 1; the bond is the cable crossing `R` of cables 1 and 2; `Y` lives above,
and its closure over cable 3 is `μ P₂` (`P₂` the same polynomial on cable 2). Then
`τ(X R Y) τ(P₂) [2]^{k+1} = θ_{k+1} τ(X) τ(Y)`, `θ_{k+1} = c^{(k+1)(k+2)}`. -/
theorem ribbon_bond_colour (T : CableTower t S E w) (τ : A →ₗ[K] K)
    (hτ : ∀ n y, τ (E n y) = τ y) (g : ℕ → A) (α β : K)
    (hg : ∀ i, g i = α • t i + algebraMap K A β) (k : ℕ) (p : FreeAlgebra K (Fin (k + 1 - 1)))
    (c d : K) (hdw : d * w = c ^ 2)
    (hP : ∀ i, (k + 1) < i → i < (k + 1) + (k + 1) →
      lift g (k + 1) (k + 1) p * t i = c • lift g (k + 1) (k + 1) p)
    (hidem : lift g (k + 1) (k + 1) p * lift g (k + 1) (k + 1) p = lift g (k + 1) (k + 1) p)
    (X Y : A) (μ : K) (hX : X ∈ S ((k + 1) + (k + 1)))
    (hXP : X * lift g (k + 1) (k + 1) p = X)
    (hY : chainE E ((k + 1) + (k + 1) + (k + 1)) (k + 1) Y =
      μ • lift g ((k + 1) + (k + 1)) (k + 1) p) :
    τ (X * R t (k + 1) (k + 1) (k + 1) * Y) * τ (lift g ((k + 1) + (k + 1)) (k + 1) p) * d ^ (k + 1) =
      c ^ ((k + 1) * (k + 2)) * τ X * τ Y := by
  have hfull : chainE E ((k + 1) + (k + 1)) ((k + 1) + (k + 1)) (X * R t (k + 1) (k + 1) (k + 1) * Y)
      = (μ * (w ^ (k + 1) * c ^ (k * (k + 1)))) • X := by
    rw [chainE_comp, T.chainE_left _ _ _ _ ((S _).mul_mem (T.S_mono (by omega) hX)
      (T.S_mono (by omega) (T.R_mem (k + 1) (k + 1) (k + 1)))), hY,
      mul_smul_comm, chainE_smul, mul_assoc, T.chainE_left _ _ _ _ hX, ← hXP, mul_assoc,
      cable_kink T g α β hg (k + 1) k p c hP hidem, hXP, mul_smul_comm, hXP, smul_smul]
  have hX' : τ (X * R t (k + 1) (k + 1) (k + 1) * Y) = μ * (w ^ (k + 1) * c ^ (k * (k + 1))) * τ X := by
    rw [← chainE_tau τ hτ ((k + 1) + (k + 1)) ((k + 1) + (k + 1)), hfull, map_smul, smul_eq_mul]
  have hY' : τ Y = μ * τ (lift g ((k + 1) + (k + 1)) (k + 1) p) := by
    rw [← chainE_tau τ hτ ((k + 1) + (k + 1) + (k + 1)) (k + 1), hY, map_smul, smul_eq_mul]
  rw [hX', hY', ← kink_weight d w c hdw k]
  ring

/-- **Ribbon bond lemma, mixed bond `l = a σ + b σ⁻¹`, colour `k + 1`.** Two towers on the same
subalgebras, expectations and trace: `t` (`σ`, Markov constant `w`, one-row value `c`) and `t'`
(`σ⁻¹`, `w'`, `c'`); the projector is one polynomial `p` in letters `g` that are affine in both.
With `[2] w = c²` and `[2] w' = c'²`:
`τ(X (a R_σ + b R_{σ⁻¹}) Y) τ(P₂) [2]^{k+1} = (a c^{(k+1)(k+2)} + b c'^{(k+1)(k+2)}) τ(X) τ(Y)`.
At `c = q`, `c' = q⁻¹` the bracket is `β_{k+1} = a θ_{k+1} + b θ_{k+1}⁻¹`. -/
theorem ribbon_bond_colour_mixed {t' : ℕ → A} {w' : K} (T : CableTower t S E w)
    (T' : CableTower t' S E w') (τ : A →ₗ[K] K) (hτ : ∀ n y, τ (E n y) = τ y) (g : ℕ → A)
    (α β α' β' : K) (hg : ∀ i, g i = α • t i + algebraMap K A β)
    (hg' : ∀ i, g i = α' • t' i + algebraMap K A β') (k : ℕ) (p : FreeAlgebra K (Fin (k + 1 - 1)))
    (c c' d : K) (hdw : d * w = c ^ 2) (hdw' : d * w' = c' ^ 2)
    (hP : ∀ i, (k + 1) < i → i < (k + 1) + (k + 1) →
      lift g (k + 1) (k + 1) p * t i = c • lift g (k + 1) (k + 1) p)
    (hP' : ∀ i, (k + 1) < i → i < (k + 1) + (k + 1) →
      lift g (k + 1) (k + 1) p * t' i = c' • lift g (k + 1) (k + 1) p)
    (hidem : lift g (k + 1) (k + 1) p * lift g (k + 1) (k + 1) p = lift g (k + 1) (k + 1) p)
    (X Y : A) (μ : K) (hX : X ∈ S ((k + 1) + (k + 1)))
    (hXP : X * lift g (k + 1) (k + 1) p = X)
    (hY : chainE E ((k + 1) + (k + 1) + (k + 1)) (k + 1) Y =
      μ • lift g ((k + 1) + (k + 1)) (k + 1) p) (a b : K) :
    τ (X * (a • R t (k + 1) (k + 1) (k + 1) + b • R t' (k + 1) (k + 1) (k + 1)) * Y) *
        τ (lift g ((k + 1) + (k + 1)) (k + 1) p) * d ^ (k + 1) =
      (a * c ^ ((k + 1) * (k + 2)) + b * c' ^ ((k + 1) * (k + 2))) * τ X * τ Y := by
  have h1 := ribbon_bond_colour T τ hτ g α β hg k p c d hdw hP hidem X Y μ hX hXP hY
  have h2 := ribbon_bond_colour T' τ hτ g α' β' hg' k p c' d hdw' hP' hidem X Y μ hX hXP hY
  have e : X * (a • R t (k + 1) (k + 1) (k + 1) + b • R t' (k + 1) (k + 1) (k + 1)) * Y =
      a • (X * R t (k + 1) (k + 1) (k + 1) * Y) + b • (X * R t' (k + 1) (k + 1) (k + 1) * Y) := by
    simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc]
  rw [e, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  linear_combination a * h1 + b * h2

/-! ## The Hecke instances: `σ` and `σ⁻¹ = σ − h` from `CableTrap`'s Markov tower -/

section Hecke

open QOU.MTower.CableTrap

variable {s : ℕ → A} {h z : K}

/-- `σ`: Hecke generators with a Markov tower (`CableTrap.MarkovTower`) form a `CableTower`. -/
theorem cableTower_of_markov (G : HeckeGens s h) (M : MarkovTower s z) :
    CableTower s (CableTrap.S (K := K) s) M.E z where
  far := G.far
  braid := G.braid
  mem _ _ h1 h2 := s_mem h1 h2
  mono n := S_mono (by omega)
  left n a x ha := by simpa using M.bimod n a 1 x ha (CableTrap.S s n).one_mem
  markov := M.markov

/-- `σ⁻¹ = σ − h` is a two-sided inverse of `σ` (Hecke relation). -/
theorem inv_letter (G : HeckeGens s h) (i : ℕ) (hi : 1 ≤ i) :
    s i * (s i - algebraMap K A h) = 1 ∧ (s i - algebraMap K A h) * s i = 1 := by
  have e := G.hecke i hi
  constructor
  · rw [mul_sub, e, ← Algebra.commutes, Algebra.smul_def]; abel
  · rw [sub_mul, e, Algebra.smul_def]; abel

/-- `σ⁻¹`: the inverse letters `σ − h` form a `CableTower` with Markov constant `z − h`, provided
the expectations fix `1` (`E k 1 = 1`, true for the Ocneanu trace). -/
theorem cableTower_of_markov_inv (G : HeckeGens s h) (M : MarkovTower s z)
    (hE1 : ∀ k, M.E k 1 = 1) :
    CableTower (fun i => s i - algebraMap K A h) (CableTrap.S (K := K) s) M.E (z - h) where
  far i j hi hij := by
    simp only [mul_sub, sub_mul, G.far i j hi hij]
    rw [← Algebra.commutes h (s i), ← Algebra.commutes h (s j)]; abel
  braid i hi := by
    obtain ⟨a1, a2⟩ := inv_letter G i hi
    obtain ⟨b1, b2⟩ := inv_letter G (i + 1) (by omega)
    set u := s i - algebraMap K A h
    set v := s (i + 1) - algebraMap K A h
    have hB := G.braid i hi
    -- `u v u · (s_i s_{i+1} s_i) = 1` and `(s_{i+1} s_i s_{i+1}) · v u v = 1`
    have hx : u * v * u * (s i * s (i + 1) * s i) = 1 := by
      calc u * v * u * (s i * s (i + 1) * s i) = u * v * (u * s i) * s (i + 1) * s i := by noncomm_ring
        _ = u * (v * s (i + 1)) * s i := by rw [a2]; noncomm_ring
        _ = 1 := by rw [b2, mul_one, a2]
    have hy : (s (i + 1) * s i * s (i + 1)) * (v * u * v) = 1 := by
      calc (s (i + 1) * s i * s (i + 1)) * (v * u * v) = s (i + 1) * s i * (s (i + 1) * v) * u * v := by
            noncomm_ring
        _ = s (i + 1) * (s i * u) * v := by rw [b1]; noncomm_ring
        _ = 1 := by rw [a1, mul_one, b1]
    calc u * v * u = u * v * u * ((s (i + 1) * s i * s (i + 1)) * (v * u * v)) := by rw [hy, mul_one]
      _ = (u * v * u * (s i * s (i + 1) * s i)) * (v * u * v) := by rw [hB]; noncomm_ring
      _ = v * u * v := by rw [hx, one_mul]
  mem i n h1 h2 := (CableTrap.S s n).sub_mem (s_mem h1 h2) ((CableTrap.S s n).algebraMap_mem h)
  mono n := S_mono (by omega)
  left n a x ha := by simpa using M.bimod n a 1 x ha (CableTrap.S s n).one_mem
  markov n a b ha hb := by
    have e : a * (s n - algebraMap K A h) * b = a * s n * b - h • (a * b) := by
      rw [mul_sub, sub_mul, Algebra.smul_def, ← Algebra.commutes h a]; noncomm_ring
    have h1 : M.E n (a * b) = a * b := by
      have := M.bimod n a b 1 ha hb; rw [mul_one, hE1, mul_one] at this; exact this
    rw [e, map_sub, M.markov n a b ha hb, map_smul, h1, sub_smul]

/-- **Ribbon bond lemma at colour `k + 1`, Hecke form.** `σ_i` Hecke generators with
`h = q − q⁻¹`, an Ocneanu–Markov tower with `[2] z = q²` (convention D) and `E k 1 = 1`; the
projector `P = p(σ)` is one-row (`P σ_i = q P`) on cable 1 and the same polynomial sits on cable 2.
For the bond `l = a σ + b σ⁻¹` cabled to `a R_σ + b R_{σ⁻¹}`:
`τ(X l Y) τ(P) [2]^{k+1} = (a θ_{k+1} + b θ_{k+1}⁻¹) τ(X) τ(Y)`, `θ_n = q^{n(n+1)}`. -/
theorem ribbon_bond_colour_hecke (q : Kˣ) (G : HeckeGens s ((q : K) - ↑q⁻¹)) (M : MarkovTower s z)
    (hE1 : ∀ k, M.E k 1 = 1) (hz : ((q : K) + ↑q⁻¹) * z = (q : K) ^ 2) (k : ℕ)
    (p : FreeAlgebra K (Fin (k + 1 - 1)))
    (hP : ∀ i, (k + 1) < i → i < (k + 1) + (k + 1) →
      lift s (k + 1) (k + 1) p * s i = (q : K) • lift s (k + 1) (k + 1) p)
    (hidem : lift s (k + 1) (k + 1) p * lift s (k + 1) (k + 1) p = lift s (k + 1) (k + 1) p)
    (X Y : A) (μ : K) (hX : X ∈ CableTrap.S (K := K) s ((k + 1) + (k + 1)))
    (hXP : X * lift s (k + 1) (k + 1) p = X)
    (hY : chainE M.E ((k + 1) + (k + 1) + (k + 1)) (k + 1) Y =
      μ • lift s ((k + 1) + (k + 1)) (k + 1) p) (a b : K) :
    M.τ (X * (a • R s (k + 1) (k + 1) (k + 1) +
        b • R (fun i => s i - algebraMap K A ((q : K) - ↑q⁻¹)) (k + 1) (k + 1) (k + 1)) * Y) *
        M.τ (lift s ((k + 1) + (k + 1)) (k + 1) p) * ((q : K) + ↑q⁻¹) ^ (k + 1) =
      (a * (q : K) ^ ((k + 1) * (k + 2)) + b * (↑q⁻¹ : K) ^ ((k + 1) * (k + 2))) *
        M.τ X * M.τ Y := by
  refine ribbon_bond_colour_mixed (cableTower_of_markov G M) (cableTower_of_markov_inv G M hE1)
    M.τ M.tauE s 1 0 1 ((q : K) - ↑q⁻¹) (fun i => by simp) (fun i => by simp) k p (q : K) (↑q⁻¹)
    ((q : K) + ↑q⁻¹) hz ?_ hP ?_ hidem X Y μ hX hXP hY a b
  · linear_combination hz
  · intro i h1 h2
    rw [mul_sub, hP i h1 h2, ← Algebra.commutes, Algebra.smul_def, Algebra.smul_def, ← sub_mul,
      ← map_sub]
    congr 2; ring
end Hecke

end QOU.MTower.RibbonBondColour
