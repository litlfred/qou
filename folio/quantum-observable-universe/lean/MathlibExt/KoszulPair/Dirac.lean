import MathlibExt.KoszulPair.Trace
import Mathlib.Algebra.DirectSum.Module

/-!
# The Dirac operator of the Koszul pair

All the spaces `K p j` of a row of crossings with the eigenvalues `a` and `-b` are put in one direct sum `Tot`. On it
`dT` is the map `d`, `delT` is the map `∂`, and `dirac = dT + delT`.

* `dT_dT`, `delT_delT`: both squares are zero;
* `dT_delT`: `d ∂ + ∂ d` is the number `⟨N⟩` on the part with `N` strands, the two ends included;
* `dirac_sq`: so `dirac ∘ dirac = ⟨N⟩` there;
* `exact_dT`, `exact_delT`: if `⟨N⟩` is a unit, both complexes are exact on that part, at every place;
* `koszul_dirac`: all of this, with the maps that commute and the alternating trace.

The ring is any commutative ring, and no number is inverted except where `⟨N⟩` is said to be a unit.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

open DirectSum

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {a b : R} {T : ℕ → Module.End R M} {n : ℕ}

variable (a b T) in
/-- All the spaces `K p j` together. -/
abbrev Tot := ⨁ x : ℕ × ℕ, K a b T x.1 x.2

variable (a b T) in
/-- The inclusion of `K p j`. -/
def inj (p j : ℕ) : K a b T p j →ₗ[R] Tot a b T := lof R (ℕ × ℕ) (fun x => K a b T x.1 x.2) (p, j)

/-- `d` on `K p j`, zero if no strand is left on the exterior side. -/
def up (h : Crossings a b T n) : (p j : ℕ) → K a b T p j →ₗ[R] Tot a b T
  | _, 0 => 0
  | p, j + 1 => if hn : p + j < n then inj a b T (p + 1) j ∘ₗ d h p j hn else 0

/-- `∂` on `K p j`, zero if no strand is left on the symmetric side. -/
def down (h : Crossings a b T n) : (p j : ℕ) → K a b T p j →ₗ[R] Tot a b T
  | 0, _ => 0
  | p + 1, j => if hn : p + j < n then inj a b T p (j + 1) ∘ₗ del h p j hn else 0

/-- The map `d` on the sum. -/
def dT (h : Crossings a b T n) : Module.End R (Tot a b T) := toModule R _ _ fun x => up h x.1 x.2

/-- The map `∂` on the sum. -/
def delT (h : Crossings a b T n) : Module.End R (Tot a b T) := toModule R _ _ fun x => down h x.1 x.2

/-- **The Dirac operator** `d + ∂`. -/
def dirac (h : Crossings a b T n) : Module.End R (Tot a b T) := dT h + delT h

theorem dT_inj (h : Crossings a b T n) (p j : ℕ) (v : K a b T p j) : dT h (inj a b T p j v) = up h p j v :=
  toModule_lof (M := fun x : ℕ × ℕ => K a b T x.1 x.2) (φ := fun x => up h x.1 x.2) R (p, j) v

theorem delT_inj (h : Crossings a b T n) (p j : ℕ) (v : K a b T p j) : delT h (inj a b T p j v) = down h p j v :=
  toModule_lof (M := fun x : ℕ × ℕ => K a b T x.1 x.2) (φ := fun x => down h x.1 x.2) R (p, j) v

theorem up_succ (h : Crossings a b T n) {p j : ℕ} (hn : p + j < n) (v : K a b T p (j + 1)) :
    up h p (j + 1) v = inj a b T (p + 1) j (d h p j hn v) := by simp [up, hn]

theorem down_succ (h : Crossings a b T n) {p j : ℕ} (hn : p + j < n) (v : K a b T (p + 1) j) :
    down h (p + 1) j v = inj a b T p (j + 1) (del h p j hn v) := by simp [down, hn]

/-- `d ∘ d = 0`. -/
theorem dT_dT (h : Crossings a b T n) : dT h * dT h = 0 := by
  refine linearMap_ext R fun ⟨p, j⟩ => LinearMap.ext fun v => ?_
  change dT h (dT h (inj a b T p j v)) = 0
  rw [dT_inj]
  rcases j with _ | j
  · simp [up]
  by_cases hn : p + j < n
  · rw [up_succ h hn, dT_inj]
    rcases j with _ | j
    · simp [up]
    · rw [up_succ h (show p + 1 + j < n by omega)]
      have := LinearMap.congr_fun (d_d h (show p + 1 + j < n by omega)) v
      exact (congrArg _ this).trans (map_zero _)
  · simp [up, hn]

/-- `∂ ∘ ∂ = 0`. -/
theorem delT_delT (h : Crossings a b T n) : delT h * delT h = 0 := by
  refine linearMap_ext R fun ⟨p, j⟩ => LinearMap.ext fun v => ?_
  change delT h (delT h (inj a b T p j v)) = 0
  rw [delT_inj]
  rcases p with _ | p
  · simp [down]
  by_cases hn : p + j < n
  · rw [down_succ h hn, delT_inj]
    rcases p with _ | p
    · simp [down]
    · rw [down_succ h (show p + (j + 1) < n by omega)]
      have := LinearMap.congr_fun (del_del h (show p + 1 + j < n by omega)) v
      exact (congrArg _ this).trans (map_zero _)
  · simp [down, hn]

/-- **`d ∂ + ∂ d = ⟨p + j⟩`** on `K p j`, also when `p` or `j` is zero. -/
theorem dT_delT (h : Crossings a b T n) {p j : ℕ} (hn : p + j ≤ n) (v : K a b T p j) :
    dT h (delT h (inj a b T p j v)) + delT h (dT h (inj a b T p j v)) =
      bracket a b (p + j) • inj a b T p j v := by
  rw [delT_inj, dT_inj]
  rcases p with _ | p <;> rcases j with _ | j
  · simp [up, down, bracket]
  · rw [up_succ h (show 0 + j < n by omega), delT_inj, down_succ h (show 0 + j < n by omega)]
    have := LinearMap.congr_fun (del_d_first h (show 0 + j < n by omega)) v
    have e := congrArg (inj a b T 0 (j + 1)) this
    rw [show 0 + (j + 1) = j + 1 by omega]
    simpa [down] using e
  · rw [down_succ h (show p + 0 < n by omega), dT_inj, up_succ h (show p + 0 < n by omega)]
    have := LinearMap.congr_fun (d_del_last h (show p + 0 < n by omega)) v
    have e := congrArg (inj a b T (p + 1) 0) this
    simpa [up] using e
  · rw [down_succ h (show p + (j + 1) < n by omega), up_succ h (show p + 1 + j < n by omega), dT_inj, delT_inj,
      up_succ h (show p + (j + 1) < n by omega), down_succ h (show p + 1 + j < n by omega), ← map_add, ← map_smul]
    exact congrArg _ (LinearMap.congr_fun (d_del_add_del_d h (show p + 1 + j < n by omega)) v)

variable (a b T) in
/-- The part with `N` strands. -/
def part (N : ℕ) : Submodule R (Tot a b T) := ⨆ p : ℕ, ⨆ j : ℕ, ⨆ _ : p + j = N, LinearMap.range (inj a b T p j)

theorem inj_mem {p j N : ℕ} (e : p + j = N) (v : K a b T p j) : inj a b T p j v ∈ part a b T N :=
  Submodule.mem_iSup_of_mem p (Submodule.mem_iSup_of_mem j (Submodule.mem_iSup_of_mem e ⟨v, rfl⟩))

theorem part_le {N : ℕ} {W : Submodule R (Tot a b T)} (hW : ∀ p j, p + j = N → ∀ v, inj a b T p j v ∈ W) :
    part a b T N ≤ W :=
  iSup_le fun p => iSup_le fun j => iSup_le fun e => by rintro _ ⟨v, rfl⟩; exact hW p j e v

theorem dT_mem (h : Crossings a b T n) {N : ℕ} {z : Tot a b T} (hz : z ∈ part a b T N) : dT h z ∈ part a b T N := by
  refine part_le (W := (part a b T N).comap (dT h)) (fun p j e v => ?_) hz
  rw [Submodule.mem_comap, dT_inj]
  rcases j with _ | j
  · simp [up]
  by_cases hn : p + j < n
  · rw [up_succ h hn]; exact inj_mem (by omega) _
  · simp [up, hn]

theorem delT_mem (h : Crossings a b T n) {N : ℕ} {z : Tot a b T} (hz : z ∈ part a b T N) :
    delT h z ∈ part a b T N := by
  refine part_le (W := (part a b T N).comap (delT h)) (fun p j e v => ?_) hz
  rw [Submodule.mem_comap, delT_inj]
  rcases p with _ | p
  · simp [down]
  by_cases hn : p + j < n
  · rw [down_succ h hn]; exact inj_mem (by omega) _
  · simp [down, hn]

/-- `d ∂ + ∂ d = ⟨N⟩` on the part with `N` strands. -/
theorem laplace (h : Crossings a b T n) {N : ℕ} (hN : N ≤ n) {z : Tot a b T} (hz : z ∈ part a b T N) :
    dT h (delT h z) + delT h (dT h z) = bracket a b N • z := by
  refine part_le (W := LinearMap.ker (dT h * delT h + delT h * dT h - bracket a b N • 1))
    (fun p j e v => ?_) hz |> fun H => sub_eq_zero.1 (LinearMap.mem_ker.1 H)
  subst e
  exact LinearMap.mem_ker.2 (sub_eq_zero.2 (dT_delT h hN v))

/-- **The square of the Dirac operator counts the strands.** -/
theorem dirac_sq (h : Crossings a b T n) {N : ℕ} (hN : N ≤ n) {z : Tot a b T} (hz : z ∈ part a b T N) :
    dirac h (dirac h z) = bracket a b N • z := by
  have h1 : dT h (dT h z) = 0 := LinearMap.congr_fun (dT_dT h) z
  have h2 : delT h (delT h z) = 0 := LinearMap.congr_fun (delT_delT h) z
  rw [← laplace h hN hz]
  simp only [dirac, LinearMap.add_apply, map_add, h1, h2]
  abel

/-- If `⟨N⟩` is a unit, the `d`-complex is exact on the part with `N` strands. -/
theorem exact_dT (h : Crossings a b T n) {N : ℕ} (hN : N ≤ n) (hu : IsUnit (bracket a b N)) {z : Tot a b T}
    (hz : z ∈ part a b T N) (h0 : dT h z = 0) : ∃ w ∈ part a b T N, dT h w = z := by
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  have := laplace h hN hz
  rw [h0, map_zero, add_zero] at this
  exact ⟨c • delT h z, Submodule.smul_mem _ _ (delT_mem h hz), by rw [map_smul, this, smul_smul, hc, one_smul]⟩

/-- If `⟨N⟩` is a unit, the `∂`-complex is exact on the part with `N` strands. -/
theorem exact_delT (h : Crossings a b T n) {N : ℕ} (hN : N ≤ n) (hu : IsUnit (bracket a b N)) {z : Tot a b T}
    (hz : z ∈ part a b T N) (h0 : delT h z = 0) : ∃ w ∈ part a b T N, delT h w = z := by
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  have := laplace h hN hz
  rw [h0, map_zero, zero_add] at this
  exact ⟨c • dT h z, Submodule.smul_mem _ _ (dT_mem h hz), by rw [map_smul, this, smul_smul, hc, one_smul]⟩

/-- **The Koszul pair and its Dirac operator.** For a row of `n` crossings with the eigenvalues `a` and `-b`:

1. `d ∘ d = 0` and `∂ ∘ ∂ = 0`;
2. on the part with `N ≤ n` strands, `d ∂ + ∂ d = ⟨N⟩` and `(d + ∂)² = ⟨N⟩`;
3. if `⟨N⟩` is a unit, both complexes are exact on that part;
4. a linear map that commutes with the crossings commutes with `d` and with `∂`;
5. if the spaces `K p j` are free of finite rank, `⟨N⟩` times the alternating trace of such a map is zero. -/
theorem koszul_dirac (h : Crossings a b T n) :
    (dT h * dT h = 0 ∧ delT h * delT h = 0) ∧
    (∀ N ≤ n, ∀ z ∈ part a b T N,
      dT h (delT h z) + delT h (dT h z) = bracket a b N • z ∧ dirac h (dirac h z) = bracket a b N • z) ∧
    (∀ N ≤ n, IsUnit (bracket a b N) → ∀ z ∈ part a b T N,
      (dT h z = 0 → ∃ w ∈ part a b T N, dT h w = z) ∧ (delT h z = 0 → ∃ w ∈ part a b T N, delT h w = z)) ∧
    (∀ (g : Module.End R M) (hg : ∀ i, i + 1 < n → Commute g (T i)) (p j : ℕ) (hn : p + j < n),
      mapK g hg (p + 1) j (by omega) ∘ₗ d h p j hn = d h p j hn ∘ₗ mapK (a := a) (b := b) g hg p (j + 1) (by omega) ∧
      mapK g hg p (j + 1) (by omega) ∘ₗ del h p j hn =
        del h p j hn ∘ₗ mapK (a := a) (b := b) g hg (p + 1) j (by omega)) ∧
    ((∀ p j, Module.Free R (K a b T p j)) → (∀ p j, Module.Finite R (K a b T p j)) →
      ∀ (g : Module.End R M) (hg : ∀ i, i + 1 < n → Commute g (T i)) (m : ℕ), m < n →
        bracket a b (m + 1) * ∑ j ∈ Finset.range (m + 2), (-1) ^ j * trK a b T g hg (m + 1 - j) j = 0) :=
  ⟨⟨dT_dT h, delT_delT h⟩, fun _ hN _ hz => ⟨laplace h hN hz, dirac_sq h hN hz⟩,
    fun _ hN hu _ hz => ⟨exact_dT h hN hu hz, exact_delT h hN hu hz⟩,
    fun g hg _ _ hn => ⟨mapK_d h g hg hn, mapK_del h g hg hn⟩,
    fun _ _ g hg _ hm => bracket_mul_alternating_trace h g hg hm⟩

end MathlibExt.KoszulPair
