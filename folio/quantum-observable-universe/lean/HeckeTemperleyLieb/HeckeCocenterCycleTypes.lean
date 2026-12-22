import HeckeTemperleyLieb.HeckeTraceReversal
import HeckeTemperleyLieb.JonesWordsIndependent

/-!
# QOU.IwahoriHecke.HeckeCocenter — a trace on `H_n` is determined by one element per cycle type

`Pres N a b` is the presented type-`A` Hecke algebra on `N` generators, `sᵢ² = a·sᵢ + b`, over any
commutative ring `R`; it has `n = N + 1` strands, and `H_k` is the subalgebra of `s₀, …, s_{k-1}`.

* `trace_eq_zero_of_blockWord`: a cyclic linear map on `H_m`, with values in any `R`-module, that
  vanishes on the block words of all compositions of `m + 1` vanishes on `H_m`.
* `trace_blockWord_perm`: if `b` is a unit, a cyclic map takes the same value on the block words of
  a composition and of any rearrangement of it. So it depends only on the partition.

Together: the block words of the partitions of `n` span `H_n` modulo commutators. This is the
type-`A` case of Geck–Pfeiffer's theorem on minimal length elements, with an elementary proof.

* `trace_rev_blockWord`, `markov_blockWord`: ascending and descending runs have the same trace, and
  a Markov trace takes the value `z^{number of letters}` on a block word.

## The proof

**First statement.** The only input is the double-coset decomposition
`H_{k+1} = H_k + H_k · s_k · H_k` (`mem_span_succ`). Let `c = s_{m-1} ⋯ s_k` be a descending run.
It commutes with `H_{k-1}`. For `v ∈ H_k` show `φ (c v) = 0` by induction on `k`. If `v ∈ H_{k-1}`,
the map `φ (c ·)` is cyclic on `H_{k-1}`, and on a block word it gives `φ` of the block word with
one more block; use the statement for `H_{k-1}`. If `v = x s_{k-1} d` with `x, d ∈ H_{k-1}`, move
`x` past `c` and round the trace: `φ (c v) = φ (c s_{k-1} · d x)`, and `c s_{k-1}` is the longer run.

**Second statement.** It is enough to exchange two neighbouring blocks. The braid `B = blockMove`
that carries one block of strands across the other satisfies `B · XY = Y'X' · B` (`blockMove_swap`),
where `X`, `Y` are the two runs and `X'`, `Y'` the same runs in the other order; it commutes with
everything below, and it is invertible since `b` is a unit.

-- Ref: [geckpfeiffer2000] Geck–Pfeiffer, *Characters of finite Coxeter groups and
--      Iwahori–Hecke algebras*, §8.2.
-/

namespace QOU.IwahoriHecke.HeckeCocenter

open QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.HeckeTraceReversal

section Family

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The block word of a composition.** `blockWord s [p₁, …, p_r]` puts consecutive blocks of
`p_r, …, p₁` strands next to each other, the last part on the lowest strands, and multiplies the
descending runs `s_{j+p-2} ⋯ s_j` of the blocks. For the generators of the symmetric group it is a
permutation of cycle type `(p₁, …, p_r)`, of minimal length `Σ (pᵢ - 1)`. -/
def blockWord (s : ℕ → A) : List ℕ → A
  | [] => 1
  | p :: L => dprod s L.sum (p - 1) * blockWord s L

@[simp] theorem blockWord_nil (s : ℕ → A) : blockWord s [] = 1 := rfl

theorem blockWord_cons (s : ℕ → A) (p : ℕ) (L : List ℕ) :
    blockWord s (p :: L) = dprod s L.sum (p - 1) * blockWord s L := rfl

theorem map_blockWord {B : Type*} [Ring B] [Algebra R B] (f : A →ₐ[R] B) {N : ℕ} {s : ℕ → A} {t : ℕ → B}
    (h : ∀ i, i < N → f (s i) = t i) :
    ∀ L : List ℕ, L.sum ≤ N + 1 → f (blockWord s L) = blockWord t L := by
  have hd : ∀ j m, j + m ≤ N → f (dprod s j m) = dprod t j m := by
    intro j m
    induction m with
    | zero => intro _; simp
    | succ m ih => intro hm; rw [dprod_succ, dprod_succ, map_mul, ih (by omega), h _ (by omega)]
  intro L
  induction L with
  | nil => intro _; simp
  | cons p L ih =>
    intro hL
    rw [List.sum_cons] at hL
    rw [blockWord_cons, blockWord_cons, map_mul, ih (by omega)]
    rcases Nat.lt_or_ge 1 p with hp | hp
    · rw [hd _ _ (by omega)]
    · rw [show p - 1 = 0 by omega]; simp

/-- Moves a run of `a` letters down by `p` places. -/
def blockMove (s : ℕ → A) (a : ℕ) : ℕ → ℕ → A
  | _, 0 => 1
  | T, p + 1 => dprod s T (a + 1) * blockMove s a (T + 1) p

variable {N : ℕ} {a₀ b₀ : R} {s : ℕ → A}

theorem dprod_shift_down (hs : HeckeFamily N a₀ b₀ s) (T a : ℕ) (h : T + a + 1 ≤ N) :
    ∀ m, m ≤ a → dprod s T (a + 1) * dprod s (T + 1) m = dprod s T m * dprod s T (a + 1) := by
  intro m
  induction m with
  | zero => intro _; simp
  | succ m ih =>
    intro hm
    rw [dprod_succ s (T + 1) m, dprod_succ s T m, ← mul_assoc,
      show T + 1 + m = (T + m) + 1 by omega,
      dprod_push hs (Nat.le_add_right T m) (a + 1) (by omega) (by omega), mul_assoc, ih (by omega),
      mul_assoc]

theorem two_runs (hs : HeckeFamily N a₀ b₀ s) (T : ℕ) :
    ∀ a, T + a + 2 ≤ N → dprod s T (a + 1) * dprod s (T + 1) (a + 1) * s T =
      s (T + a + 1) * (dprod s T (a + 1) * dprod s (T + 1) (a + 1)) := by
  intro a
  induction a with
  | zero =>
    intro h
    simp only [dprod_succ, dprod_zero, mul_one, add_zero, zero_add]
    rw [hs.braid T (by omega), mul_assoc]
  | succ a ih =>
    intro h
    have hc : s (T + a + 2) * dprod s T (a + 1) = dprod s T (a + 1) * s (T + a + 2) :=
      comm_dprod_high hs (by omega) _ (by omega)
    have hb := hs.braid (T + a + 1) (by omega)
    have e : dprod s T (a + 1 + 1) * dprod s (T + 1) (a + 1 + 1) =
        s (T + a + 1) * s (T + a + 2) * (dprod s T (a + 1) * dprod s (T + 1) (a + 1)) := by
      rw [dprod_succ s T (a + 1), dprod_succ s (T + 1) (a + 1),
        show T + (a + 1) = T + a + 1 by omega, show T + 1 + (a + 1) = T + a + 2 by omega]
      simp only [mul_assoc]
      rw [← mul_assoc (dprod s T (a + 1)), ← hc, mul_assoc]
    rw [e, mul_assoc _ _ (s T), ih (by omega), show T + (a + 1) + 1 = T + a + 1 + 1 by omega,
      show T + a + 2 = T + a + 1 + 1 by omega]
    simp only [← mul_assoc]
    rw [hb]

theorem blockMove_run (hs : HeckeFamily N a₀ b₀ s) (a : ℕ) :
    ∀ p T, T + p + a ≤ N → blockMove s a T p * dprod s (T + p) a = dprod s T a * blockMove s a T p := by
  intro p
  induction p with
  | zero => intro T _; simp [blockMove]
  | succ p ih =>
    intro T h
    rw [blockMove, mul_assoc, show T + (p + 1) = T + 1 + p by omega, ih _ (by omega), ← mul_assoc,
      dprod_shift_down hs T a (by omega) a le_rfl, mul_assoc]

theorem blockMove_low (hs : HeckeFamily N a₀ b₀ s) (a : ℕ) {i : ℕ} :
    ∀ p T, i + 2 ≤ T → T + p + a ≤ N → s i * blockMove s a T p = blockMove s a T p * s i := by
  intro p
  induction p with
  | zero => intro T _ _; simp [blockMove]
  | succ p ih =>
    intro T hi h
    rw [blockMove, ← mul_assoc, comm_dprod_low hs hi _ (by omega), mul_assoc,
      ih _ (by omega) (by omega), mul_assoc]

theorem blockMove_letter (hs : HeckeFamily N a₀ b₀ s) (a : ℕ) {i : ℕ} :
    ∀ p T, T ≤ i → i + 2 ≤ T + p → T + p + a ≤ N →
      blockMove s a T p * s i = s (i + a + 1) * blockMove s a T p := by
  intro p
  induction p with
  | zero => intro T _ _ _; omega
  | succ p ih =>
    intro T hT hi h
    rcases Nat.eq_or_lt_of_le hT with rfl | hlt
    · obtain ⟨p, rfl⟩ : ∃ p', p = p' + 1 := ⟨p - 1, by omega⟩
      simp only [blockMove]
      rw [mul_assoc, mul_assoc, ← blockMove_low hs a p (T + 1 + 1) (by omega) (by omega)]
      simp only [← mul_assoc]
      rw [two_runs hs T a (by omega)]
      simp only [mul_assoc]
    · rw [blockMove, mul_assoc, ih _ (by omega) (by omega) (by omega), ← mul_assoc,
        ← comm_dprod_high hs (by omega) _ (by omega), mul_assoc]

theorem blockMove_run_low (hs : HeckeFamily N a₀ b₀ s) (a T p : ℕ) (h : T + p + a ≤ N) :
    ∀ m, m + 1 ≤ p → blockMove s a T p * dprod s T m = dprod s (T + a + 1) m * blockMove s a T p := by
  intro m
  induction m with
  | zero => intro _; simp
  | succ m ih =>
    intro hm
    rw [dprod_succ, dprod_succ, ← mul_assoc, blockMove_letter hs a p T (by omega) (by omega) h,
      mul_assoc, ih (by omega), mul_assoc, show T + m + a + 1 = T + a + 1 + m by omega]

theorem run_comm (hs : HeckeFamily N a₀ b₀ s) {i j : ℕ} (hij : ∀ l, l < i → l + 2 ≤ j) :
    ∀ m, j + m ≤ N → ∀ n k, k + n ≤ i → dprod s j m * dprod s k n = dprod s k n * dprod s j m := by
  intro m hm n
  induction n with
  | zero => intro k _; simp
  | succ n ih =>
    intro k hk
    rw [dprod_succ, ← mul_assoc, ← comm_dprod_low hs (hij _ (by omega)) m hm, mul_assoc,
      ih k (by omega), mul_assoc]

/-- **Block swap.** Conjugating by the block move exchanges two neighbouring runs. -/
theorem blockMove_swap (hs : HeckeFamily N a₀ b₀ s) (T a b : ℕ) (h : T + b + a + 1 ≤ N) :
    blockMove s a T (b + 1) * (dprod s (T + (b + 1)) a * dprod s T b) =
      dprod s (T + (a + 1)) b * dprod s T a * blockMove s a T (b + 1) := by
  rw [← mul_assoc, blockMove_run hs a (b + 1) T (by omega), mul_assoc,
    blockMove_run_low hs a T (b + 1) (by omega) b le_rfl, ← mul_assoc,
    show T + a + 1 = T + (a + 1) by omega,
    run_comm hs (i := T + a) (j := T + (a + 1)) (fun l hl => by omega) b (by omega) a T le_rfl]

end Family

section Traces

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {N : ℕ} {a b : R}

theorem dprod_mem {j m k : ℕ} (hk : j + m ≤ k) :
    dprod (pgen N a b) j m ∈ Hk N a b k := by
  induction m with
  | zero => exact Subalgebra.one_mem _
  | succ m ih => exact mul_mem (pgen_mem_Hk N a b (by omega)) (ih (by omega))

theorem blockWord_mem : ∀ (L : List ℕ) {k : ℕ}, L.sum ≤ k + 1 → k ≤ N →
    blockWord (pgen N a b) L ∈ Hk N a b k := by
  intro L
  induction L with
  | nil => intro k _ _; exact Subalgebra.one_mem _
  | cons p L ih =>
    intro k hL hk
    rw [List.sum_cons] at hL
    refine mul_mem ?_ (ih (by omega) hk)
    rcases Nat.lt_or_ge 1 p with hp | hp
    · exact dprod_mem (by omega)
    · rw [show p - 1 = 0 by omega]; exact Subalgebra.one_mem _

/-- A run commutes with every element of a level two places below its foot. -/
theorem dprod_comm_Hk {j m k : ℕ} (hjk : ∀ l, l < k → l + 2 ≤ j) {y : Pres N a b}
    (hy : y ∈ Hk N a b k) : dprod (pgen N a b) j m * y = y * dprod (pgen N a b) j m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [dprod_succ, mul_assoc, ih, ← mul_assoc,
      pgen_comm (i := j + m) (fun l hl => by have := hjk l hl; omega) hy, mul_assoc]

/-- **A trace vanishing on the Coxeter words of all compositions vanishes.** -/
theorem trace_eq_zero_of_blockWord :
    ∀ m, m ≤ N → ∀ φ : Pres N a b →ₗ[R] M,
      (∀ x ∈ Hk N a b m, ∀ y ∈ Hk N a b m, φ (x * y) = φ (y * x)) →
      (∀ L : List ℕ, (∀ p ∈ L, 0 < p) → L.sum = m + 1 → φ (blockWord (pgen N a b) L) = 0) →
      ∀ x ∈ Hk N a b m, φ x = 0 := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m IHm =>
  intro hmN φ hφ hc
  have key : ∀ k r, k + r = m → ∀ v ∈ Hk N a b k, φ (dprod (pgen N a b) k r * v) = 0 := by
    intro k
    induction k with
    | zero =>
      intro r hr v hv
      rw [Hk_zero, Algebra.mem_bot] at hv
      obtain ⟨t, rfl⟩ := hv
      have h := hc [r + 1] (by simp) (by simp; omega)
      rw [blockWord_cons, blockWord_nil, mul_one, List.sum_nil, Nat.add_sub_cancel] at h
      rw [Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, map_smul, h, smul_zero]
    | succ k ih =>
      intro r hr v hv
      have hkm : Hk N a b k ≤ Hk N a b m := Hk_mono N a b (by omega)
      have hcm : dprod (pgen N a b) (k + 1) r ∈ Hk N a b m := dprod_mem (by omega)
      have hcomm : ∀ y ∈ Hk N a b k, dprod (pgen N a b) (k + 1) r * y =
          y * dprod (pgen N a b) (k + 1) r :=
        fun y hy => dprod_comm_Hk (fun l hl => by omega) hy
      refine Submodule.span_induction
        (p := fun v _ => φ (dprod (pgen N a b) (k + 1) r * v) = 0) ?_ ?_ ?_ ?_
        (mem_span_succ (by omega) hv)
      · rintro u (hu | ⟨x, hx, d, hd, rfl⟩)
        · refine IHm k (by omega) (by omega)
            (φ ∘ₗ LinearMap.mulLeft R (dprod (pgen N a b) (k + 1) r)) ?_ ?_ u hu
          · intro x hx y hy
            simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.mulLeft_apply]
            rw [← mul_assoc, hφ _ (mul_mem hcm (hkm hx)) _ (hkm hy), ← mul_assoc,
              ← hcomm y hy, mul_assoc]
          · intro L hL hs
            have h := hc ((r + 1) :: L) (by simpa using hL) (by rw [List.sum_cons]; omega)
            rwa [blockWord_cons, hs, Nat.add_sub_cancel] at h
        · have hs' : dprod (pgen N a b) (k + 1) r * pgen N a b k =
              dprod (pgen N a b) k (r + 1) := (dprod_succ' _ _ _).symm
          have h := ih (r + 1) (by omega) (d * x) (mul_mem hd hx)
          have hm1 : dprod (pgen N a b) k (r + 1) * d ∈ Hk N a b m :=
            mul_mem (dprod_mem (by omega)) (hkm hd)
          rw [← mul_assoc, hφ _ hm1 _ (hkm hx), ← hs'] at h
          rw [← h]
          congr 1
          simp only [← mul_assoc]
          rw [hcomm x hx]
      · simp
      · intro x y _ _ hx hy; rw [mul_add, map_add, hx, hy, add_zero]
      · intro t x _ hx; rw [mul_smul_comm, map_smul, hx, smul_zero]
  intro x hx
  simpa using key m 0 (by omega) x hx

/-- Two-sided invertibility inside a level. -/
def UnitIn (N : ℕ) (a b : R) (k : ℕ) (x : Pres N a b) : Prop :=
  x ∈ Hk N a b k ∧ ∃ y ∈ Hk N a b k, x * y = 1 ∧ y * x = 1

theorem UnitIn.one (k : ℕ) : UnitIn N a b k 1 :=
  ⟨Subalgebra.one_mem _, 1, Subalgebra.one_mem _, by simp, by simp⟩

theorem UnitIn.mul {k : ℕ} {x y : Pres N a b} (hx : UnitIn N a b k x) (hy : UnitIn N a b k y) :
    UnitIn N a b k (x * y) := by
  obtain ⟨hx, x', hx', h1, h2⟩ := hx
  obtain ⟨hy, y', hy', h3, h4⟩ := hy
  refine ⟨mul_mem hx hy, y' * x', mul_mem hy' hx', ?_, ?_⟩
  · rw [mul_assoc, ← mul_assoc y, h3, one_mul, h1]
  · rw [mul_assoc, ← mul_assoc x', h2, one_mul, h4]

theorem unitIn_pgen {b' : R} (hb : b * b' = 1) {i k : ℕ} (hi : i < k) (hk : k ≤ N) :
    UnitIn N a b k (pgen N a b i) := by
  have hm : pgen N a b i ∈ Hk N a b k := pgen_mem_Hk N a b hi
  have hq := (pres_heckeFamily N a b).quad i (by omega)
  refine ⟨hm, b' • (pgen N a b i - a • 1),
    Subalgebra.smul_mem _ (sub_mem hm (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)) _, ?_, ?_⟩
  · rw [mul_smul_comm, mul_sub, hq, mul_smul_comm, mul_one, add_sub_cancel_left, smul_smul,
      mul_comm b', hb, one_smul]
  · rw [smul_mul_assoc, sub_mul, hq, smul_mul_assoc, one_mul, add_sub_cancel_left, smul_smul,
      mul_comm b', hb, one_smul]

theorem unitIn_dprod {b' : R} (hb : b * b' = 1) {k : ℕ} (hk : k ≤ N) (j : ℕ) :
    ∀ m, j + m ≤ k → UnitIn N a b k (dprod (pgen N a b) j m) := by
  intro m
  induction m with
  | zero => intro _; exact UnitIn.one k
  | succ m ih => intro h; exact (unitIn_pgen hb (by omega) hk).mul (ih (by omega))

theorem unitIn_blockMove {b' : R} (hb : b * b' = 1) {k : ℕ} (hk : k ≤ N) (r : ℕ) :
    ∀ p T, T + p + r ≤ k → UnitIn N a b k (blockMove (pgen N a b) r T p) := by
  intro p
  induction p with
  | zero => intro _ _; exact UnitIn.one k
  | succ p ih =>
    intro T h
    exact (unitIn_dprod hb hk T (r + 1) (by omega)).mul (ih (T + 1) (by omega))

/-- **A trace sees only the multiset of parts.** -/
theorem trace_blockWord_perm {b' : R} (hb : b * b' = 1) {L L' : List ℕ} (h : L.Perm L') :
    ∀ m, m ≤ N → L.sum ≤ m + 1 → ∀ φ : Pres N a b →ₗ[R] M,
      (∀ x ∈ Hk N a b m, ∀ y ∈ Hk N a b m, φ (x * y) = φ (y * x)) →
      φ (blockWord (pgen N a b) L) = φ (blockWord (pgen N a b) L') := by
  have hF := pres_heckeFamily (R := R) N a b
  induction h with
  | nil => intros; rfl
  | @trans l₁ l₂ l₃ h₁ _ ih₁ ih₂ =>
    intro m hm hL φ hφ
    rw [ih₁ m hm hL φ hφ, ih₂ m hm (h₁.sum_eq ▸ hL) φ hφ]
  | @cons p l₁ l₂ h ih =>
    intro m hm hL φ hφ
    rw [List.sum_cons] at hL
    rw [blockWord_cons, blockWord_cons, ← h.sum_eq]
    rcases Nat.lt_or_ge 1 p with hp | hp
    · have hle : Hk N a b (l₁.sum - 1) ≤ Hk N a b m := Hk_mono N a b (by omega)
      have hcm : dprod (pgen N a b) l₁.sum (p - 1) ∈ Hk N a b m := dprod_mem (by omega)
      refine ih (l₁.sum - 1) (by omega) (by omega)
        (φ ∘ₗ LinearMap.mulLeft R (dprod (pgen N a b) l₁.sum (p - 1))) ?_
      intro x hx y hy
      simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.mulLeft_apply]
      rw [← mul_assoc, hφ _ (mul_mem hcm (hle hx)) _ (hle hy), ← mul_assoc,
        ← dprod_comm_Hk (fun l hl => by omega) hy, mul_assoc]
    · rw [show p - 1 = 0 by omega, dprod_zero, one_mul, one_mul]
      exact ih m hm (by omega) φ hφ
  | swap p r l =>
    intro m hm hL φ hφ
    simp only [List.sum_cons] at hL
    rw [blockWord_cons, blockWord_cons, blockWord_cons, blockWord_cons, List.sum_cons, List.sum_cons, add_comm p,
      add_comm r]
    rcases Nat.eq_zero_or_pos p with rfl | hp
    · simp
    rcases Nat.eq_zero_or_pos r with rfl | hr
    · simp
    obtain ⟨p, rfl⟩ : ∃ p', p = p' + 1 := ⟨p - 1, by omega⟩
    obtain ⟨r, rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    set T := l.sum
    obtain ⟨hB, B', hB', h1, h2⟩ := unitIn_blockMove (N := N) (a := a) hb hm r (p + 1) T (by omega)
    have hsw := blockMove_swap hF T r p (by omega)
    set B := blockMove (pgen N a b) r T (p + 1)
    have hw : B * blockWord (pgen N a b) l = blockWord (pgen N a b) l * B := by
      have hlow : ∀ i, i + 2 ≤ T → pgen N a b i * B = B * pgen N a b i :=
        fun i hi => blockMove_low hF r (p + 1) T hi (by omega)
      have hmem : blockWord (pgen N a b) l ∈ Hk N a b (T - 1) := blockWord_mem l (by omega) (by omega)
      generalize blockWord (pgen N a b) l = y at hmem ⊢
      induction hmem using Algebra.adjoin_induction with
      | mem x hx =>
        obtain ⟨i, hi, rfl⟩ := hx
        have hi' : i < T - 1 := hi
        exact (hlow i (by omega)).symm
      | algebraMap t => exact (Algebra.commutes t _).symm
      | add x y _ _ hx hy => rw [mul_add, add_mul, hx, hy]
      | mul x y _ _ hx hy => rw [← mul_assoc, hx, mul_assoc, hy, mul_assoc]
    set w := blockWord (pgen N a b) l
    set X := dprod (pgen N a b) (T + (p + 1)) r
    set Y := dprod (pgen N a b) T p
    set X' := dprod (pgen N a b) T r
    set Y' := dprod (pgen N a b) (T + (r + 1)) p
    have hZ : X * (Y * w) ∈ Hk N a b m :=
      mul_mem (dprod_mem (by omega)) (mul_mem (dprod_mem (by omega)) (blockWord_mem l (by omega) hm))
    have hconj : Y' * (X' * w) = B * (X * (Y * w)) * B' := by
      calc Y' * (X' * w) = Y' * X' * w * (B * B') := by rw [h1, mul_one, mul_assoc]
        _ = Y' * X' * (w * B) * B' := by simp only [mul_assoc]
        _ = Y' * X' * B * w * B' := by rw [← hw]; simp only [mul_assoc]
        _ = B * (X * Y) * w * B' := by rw [hsw]
        _ = B * (X * (Y * w)) * B' := by simp only [mul_assoc]
    have hfin : φ (Y' * (X' * w)) = φ (X * (Y * w)) := by
      rw [hconj, mul_assoc, hφ _ hB _ (mul_mem hZ hB'), mul_assoc, h2, mul_one]
    exact hfin.symm

/-- **Reversed block words have the same trace.** `rev` turns the descending runs into ascending
ones and puts the lowest block first, so `rev (blockWord [p_r, …, p₁])` is the word
`s₀ ⋯ s_{p₁-2} · s_{p₁} ⋯ s_{p₁+p₂-2} · ⋯`. -/
theorem trace_rev_blockWord (φ : Pres N a b →ₗ[R] R) (hφ : ∀ x y, φ (x * y) = φ (y * x))
    (L : List ℕ) : φ (rev N a b (blockWord (pgen N a b) L)) = φ (blockWord (pgen N a b) L) :=
  trace_rev le_rfl φ (fun x _ y _ => hφ x y) (mem_Hk_top N a b _)

/-- **Value of a Markov trace on a block word**: `z` to the number of letters. -/
theorem markov_blockWord (z : R) (t : Pres N a b →ₗ[R] M) (hcyc : ∀ x y, t (x * y) = t (y * x))
    (hmk : ∀ k, k < N → ∀ x ∈ Hk N a b k, t (x * pgen N a b k) = z • t x) :
    ∀ L : List ℕ, L.sum ≤ N + 1 →
      t (blockWord (pgen N a b) L) = z ^ (L.map (· - 1)).sum • t 1 := by
  intro L
  induction L with
  | nil => intro _; simp
  | cons p L ih =>
    intro hL
    rw [List.sum_cons] at hL
    have run : ∀ r, L.sum + r ≤ N →
        t (dprod (pgen N a b) L.sum r * blockWord (pgen N a b) L) =
          z ^ r • t (blockWord (pgen N a b) L) := by
      intro r
      induction r with
      | zero => intro _; simp
      | succ r ihr =>
        intro hr
        rw [dprod_succ, mul_assoc, hcyc, hmk _ (by omega) _
          (mul_mem (dprod_mem le_rfl) (blockWord_mem L (by omega) (by omega))), ihr (by omega),
          smul_smul, pow_succ']
    rw [blockWord_cons, List.map_cons, List.sum_cons, pow_add]
    rcases Nat.lt_or_ge 1 p with hp | hp
    · rw [run _ (by omega), ih (by omega), smul_smul]
    · rw [show p - 1 = 0 by omega]; simpa using ih (by omega)

end Traces

end QOU.IwahoriHecke.HeckeCocenter
