import MathlibExt.Sl2HighestWeight
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Finite-dimensional simple `sl₂`-modules over a field of characteristic zero

Over a field `K` of characteristic zero, every nonzero finite-dimensional `sl₂`-module `M`
(`MathlibExt.Sl2Modules`) has `e` and `f` nilpotent and contains a highest-weight vector of
weight `N ∈ ℕ`; if `M` is simple it is isomorphic to `V(N)`, with `N + 1 = dim M`. This is the
`q = 1` classification of [kassel1995, Ch. V].

A field is needed: simplicity and the eigenvalue argument are statements about vector spaces.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11, §11.1
-/

namespace Sl2Mod

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

namespace Rep

variable (ρ : Rep R M)

/-- `[h, eᵏ] = 2k eᵏ`. -/
lemma h_mul_e_pow (k : ℕ) : ρ.h * ρ.e ^ k - ρ.e ^ k * ρ.h = (2 * k : R) • ρ.e ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have he : ρ.h * ρ.e = ρ.e * ρ.h + (2 : R) • ρ.e := by rw [← ρ.he]; abel
    have ih' : ρ.h * ρ.e ^ k = ρ.e ^ k * ρ.h + (2 * k : R) • ρ.e ^ k := by rw [← ih]; abel
    rw [pow_succ', ← mul_assoc, he, add_mul, mul_assoc, ih', mul_add, ← mul_assoc,
      ← pow_succ', smul_mul_assoc, mul_smul_comm, ← pow_succ']
    push_cast
    module

/-- The structure with the roles of `e` and `f` exchanged and `h` negated. -/
def symm : Rep R M where
  e := ρ.f
  f := ρ.e
  h := -ρ.h
  ef := by rw [← neg_sub, ρ.ef]
  he := by rw [neg_mul, mul_neg, sub_neg_eq_add, neg_add_eq_sub, ← neg_sub, ρ.hf, neg_neg]
  hf := by rw [neg_mul, mul_neg, sub_neg_eq_add, neg_add_eq_sub, ← neg_sub, ρ.he]

/-- `P_r(h) = h (h − 1) ⋯ (h − r + 1)`. -/
def hPoly : ℕ → Module.End R M
  | 0 => 1
  | r + 1 => hPoly r * (ρ.h - (r : R) • 1)

lemma e_h_of_e (x : M) (hx : ρ.e x = 0) : ρ.e (ρ.h x) = 0 := by
  have := ρ.he_apply x
  rw [hx, map_zero, smul_zero, zero_add] at this
  exact this.symm

lemma e_hsub_of_e (x : M) (hx : ρ.e x = 0) (c : R) : ρ.e ((ρ.h - c • 1) x) = 0 := by
  simp [ρ.e_h_of_e x hx, hx]

/-- For `e x = 0`: `e fˡ⁺¹ x = (l+1) fˡ (h − l) x`. -/
lemma e_f_pow_succ_op (x : M) (hx : ρ.e x = 0) (l : ℕ) :
    ρ.e ((ρ.f ^ (l + 1)) x) = ((l : R) + 1) • (ρ.f ^ l) ((ρ.h - (l : R) • 1) x) := by
  induction l with
  | zero => simp [ρ.ef_apply, hx]
  | succ l ih =>
    have hfh : ∀ (k : ℕ) (y : M), ρ.h ((ρ.f ^ k) y) = (ρ.f ^ k) ((ρ.h - (2 * k : R) • 1) y) := by
      intro k y
      induction k generalizing y with
      | zero => simp
      | succ k ihk =>
        rw [pow_succ', Module.End.mul_apply, ρ.hf_apply, ihk]
        simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
          Module.End.one_apply, Module.End.mul_apply]
        push_cast
        module
    rw [pow_succ', Module.End.mul_apply, ρ.ef_apply, ih, map_smul, hfh,
      ← Module.End.mul_apply ρ.f, ← pow_succ']
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply]
    push_cast
    module

/-- For `e x = 0`: `eʳ fʳ x = r! · P_r(h) x`. -/
lemma e_pow_f_pow (r : ℕ) : ∀ x : M, ρ.e x = 0 →
    (ρ.e ^ r) ((ρ.f ^ r) x) = (r.factorial : R) • ρ.hPoly r x := by
  induction r with
  | zero => intro x _; simp [hPoly]
  | succ r ih =>
    intro x hx
    rw [pow_succ, Module.End.mul_apply, ρ.e_f_pow_succ_op x hx, map_smul,
      ih _ (ρ.e_hsub_of_e x hx _), smul_smul, hPoly, Module.End.mul_apply, Nat.factorial_succ]
    push_cast; ring_nf

lemma exists_eigen_of_hPoly (r : ℕ) : ∀ x : M, x ≠ 0 → ρ.e x = 0 → ρ.hPoly r x = 0 →
    ∃ j : ℕ, j < r ∧ ∃ y : M, y ≠ 0 ∧ ρ.e y = 0 ∧ ρ.h y = (j : R) • y := by
  induction r with
  | zero => intro x hx _ h; simp [hPoly] at h; exact absurd h hx
  | succ r ih =>
    intro x hx hex h
    rw [hPoly, Module.End.mul_apply] at h
    by_cases h0 : (ρ.h - (r : R) • 1) x = 0
    · refine ⟨r, by omega, x, hx, hex, ?_⟩
      simpa [sub_eq_zero] using h0
    · obtain ⟨j, hj, y, hy⟩ := ih _ h0 (ρ.e_hsub_of_e x hex _) h
      exact ⟨j, by omega, y, hy⟩

/-- A submodule stable under `e`, `f` and `h`. -/
def Stable (S : Submodule R M) : Prop :=
  ∀ x ∈ S, ρ.e x ∈ S ∧ ρ.f x ∈ S ∧ ρ.h x ∈ S

/-- A simple module: nonzero, with `⊥` and `⊤` its only stable submodules. -/
def IsSimple : Prop :=
  Nontrivial M ∧ ∀ S : Submodule R M, ρ.Stable S → S = ⊥ ∨ S = ⊤

end Rep

section Field

variable {K : Type*} [Field K] [CharZero K] {W : Type*} [AddCommGroup W] [Module K W]
  [FiniteDimensional K W]

/-- In a finite-dimensional `sl₂`-module over a field of characteristic zero, `e` is nilpotent:
the powers `eᵏ` are eigenvectors of `ad h` with the distinct eigenvalues `2k`. -/
theorem Rep.isNilpotent_e (ρ : Rep K W) : IsNilpotent ρ.e := by
  by_contra hne
  have hx : ∀ k : ℕ, ρ.e ^ k ≠ 0 := fun k hk => hne ⟨k, hk⟩
  set D := Module.finrank K (Module.End K W)
  let T : Module.End K (Module.End K W) := LinearMap.mulLeft K ρ.h - LinearMap.mulRight K ρ.h
  have hT : ∀ k : ℕ, T (ρ.e ^ k) = (2 * k : K) • ρ.e ^ k := fun k => by
    simpa [T] using ρ.h_mul_e_pow k
  have hli : LinearIndependent K fun i : Fin (D + 1) => ρ.e ^ (i.val + 1) := by
    rw [linearIndependent_iff']
    intro s g hg i hi
    have h0 := eq_zero_of_sum_eigen T (fun i : Fin (D + 1) => (2 * ((i.val + 1 : ℕ) : K))) s
      (fun a _ b _ hab => by
        refine Ne.isUnit ?_
        intro h
        apply hab
        have : ((a.val + 1 : ℕ) : K) = ((b.val + 1 : ℕ) : K) := by linear_combination h / 2
        exact Fin.ext (by have := Nat.cast_injective this; omega))
      (fun i => g i • ρ.e ^ (i.val + 1))
      (fun i _ => by rw [map_smul, hT, smul_comm]) hg i hi
    exact (smul_eq_zero.mp h0).resolve_right (hx _)
  have := hli.fintype_card_le_finrank
  simp [D] at this

theorem Rep.isNilpotent_f (ρ : Rep K W) : IsNilpotent ρ.f := ρ.symm.isNilpotent_e

namespace Rep

variable (ρ : Rep K W)

/-- A nonzero vector of an `e`-stable subspace has a nonzero multiple `eʲ x` killed by `e`. -/
lemma exists_ker_e_mem (S : Submodule K W) (hS : ∀ x ∈ S, ρ.e x ∈ S) {x : W} (hx : x ∈ S)
    (hx0 : x ≠ 0) : ∃ y ∈ S, y ≠ 0 ∧ ρ.e y = 0 := by
  classical
  obtain ⟨n, hn⟩ := ρ.isNilpotent_e
  have hex : ∃ k, (ρ.e ^ k) x = 0 := ⟨n, by simp [hn]⟩
  have hk0 : Nat.find hex ≠ 0 := by
    intro h; have := Nat.find_spec hex; rw [h] at this; exact hx0 (by simpa using this)
  have hmem : ∀ j, (ρ.e ^ j) x ∈ S := by
    intro j; induction j with
    | zero => simpa using hx
    | succ j ih => rw [pow_succ', Module.End.mul_apply]; exact hS _ ih
  refine ⟨(ρ.e ^ (Nat.find hex - 1)) x, hmem _, Nat.find_min hex (by omega), ?_⟩
  rw [← Module.End.mul_apply, ← pow_succ', Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr hk0)]
  exact Nat.find_spec hex

/-- Every nonzero finite-dimensional module has a highest-weight vector of weight `N ∈ ℕ`. -/
theorem exists_highest_weight [Nontrivial W] :
    ∃ w : W, ∃ N : ℕ, w ≠ 0 ∧ ρ.e w = 0 ∧ ρ.h w = (N : K) • w := by
  obtain ⟨x0, hx0⟩ := exists_ne (0 : W)
  obtain ⟨x, -, hx, hex⟩ := ρ.exists_ker_e_mem ⊤ (fun _ _ => trivial) trivial hx0
  obtain ⟨m, hm⟩ := ρ.isNilpotent_f
  have h1 := ρ.e_pow_f_pow m x hex
  rw [hm, LinearMap.zero_apply, map_zero, eq_comm, smul_eq_zero] at h1
  have hP : ρ.hPoly m x = 0 := h1.resolve_left (by exact_mod_cast m.factorial_ne_zero)
  obtain ⟨j, -, y, hy, hey, hhy⟩ := ρ.exists_eigen_of_hPoly m x hx hex hP
  exact ⟨y, j, hy, hey, hhy⟩

lemma f_pow_succ_eq_zero {w : W} {N : ℕ} (he : ρ.e w = 0) (hh : ρ.h w = (N : K) • w) :
    (ρ.f ^ (N + 1)) w = 0 := by
  obtain ⟨m, hm⟩ := ρ.isNilpotent_f
  refine ρ.eq_zero_of_highest_weight (μ := (N : K) - 2 * ((N + 1 : ℕ) : K)) ?_
    (ρ.h_f_pow hh (N + 1)) m (by simp [hm]) ?_
  · rw [ρ.e_f_pow_succ he hh N, sub_self, mul_zero, zero_smul]
  · intro r _
    refine Ne.isUnit (mul_ne_zero (by exact_mod_cast Nat.succ_ne_zero r) ?_)
    have : (N : K) - 2 * ((N + 1 : ℕ) : K) - r = -((N + r + 2 : ℕ) : K) := by push_cast; ring
    rw [this, neg_ne_zero]; exact_mod_cast Nat.succ_ne_zero (N + r + 1)

omit [FiniteDimensional K W] in
lemma f_pow_ne_zero {w : W} {N : ℕ} (hw : w ≠ 0) (he : ρ.e w = 0) (hh : ρ.h w = (N : K) • w) :
    ∀ l, l ≤ N → (ρ.f ^ l) w ≠ 0 := by
  intro l
  induction l with
  | zero => intro _; simpa using hw
  | succ l ih =>
    intro hl h0
    have := ρ.e_f_pow_succ he hh l
    rw [h0, map_zero, eq_comm, smul_eq_zero] at this
    refine ih (by omega) (this.resolve_left (mul_ne_zero (by exact_mod_cast Nat.succ_ne_zero l) ?_))
    have : (N : K) - l = ((N - l : ℕ) : K) := by rw [Nat.cast_sub (by omega)]
    rw [this]; exact_mod_cast (by omega : N - l ≠ 0)

omit [FiniteDimensional K W] in
/-- The map `W(N) → W` generated by a highest-weight vector of weight `N` is injective. -/
theorem hwMap_injective {w : W} {N : ℕ} (hw : w ≠ 0) (he : ρ.e w = 0)
    (hh : ρ.h w = (N : K) • w) : Function.Injective (ρ.hwMap w N) := by
  classical
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
  intro c hc
  rw [LinearMap.mem_ker, hwMap, Fintype.linearCombination_apply] at hc
  funext l
  have h0 := eq_zero_of_sum_eigen ρ.h (fun l : Fin (N + 1) => (N : K) - 2 * l.val) Finset.univ
    (fun a _ b _ hab => by
      refine Ne.isUnit ?_
      intro h
      apply hab
      have : ((a.val : ℕ) : K) = ((b.val : ℕ) : K) := by linear_combination -h / 2
      exact Fin.ext (Nat.cast_injective this))
    (fun l => c l • Ring.inverse (l.val.factorial : K) • (ρ.f ^ l.val) w)
    (fun l _ => by simp only [map_smul, ρ.h_f_pow hh, smul_smul]; congr 1; ring)
    hc l (Finset.mem_univ _)
  rw [smul_eq_zero, smul_eq_zero] at h0
  rcases h0 with h0 | h0 | h0
  · exact h0
  · exact absurd h0 (by
      rw [Ring.inverse_eq_inv']; exact inv_ne_zero (by exact_mod_cast l.val.factorial_ne_zero))
  · exact absurd h0 (ρ.f_pow_ne_zero hw he hh l (by omega))

omit [CharZero K] [FiniteDimensional K W] in
lemma hwMap_mem {S : Submodule K W} (hS : ρ.Stable S) {w : W} (hw : w ∈ S) (N : ℕ)
    (c : Fin (N + 1) → K) : ρ.hwMap w N c ∈ S := by
  rw [hwMap, Fintype.linearCombination_apply]
  refine Submodule.sum_mem _ fun l _ => S.smul_mem _ (S.smul_mem _ ?_)
  induction l.val with
  | zero => simpa using hw
  | succ j ih => rw [pow_succ', Module.End.mul_apply]; exact (hS _ ih).2.1

/-- **Classification at `q = 1`** [kassel1995, Ch. W]: over a field of characteristic zero, a
simple finite-dimensional `sl₂`-module is isomorphic to `W(N)`, where `N + 1` is its dimension. -/
theorem exists_iso_of_isSimple (hs : ρ.IsSimple) :
    ∃ N : ℕ, Module.finrank K W = N + 1 ∧
      ∃ φ : (Fin (N + 1) → K) ≃ₗ[K] W, Intertwines (V N) ρ φ.toLinearMap := by
  haveI := hs.1
  obtain ⟨w, N, hw, he, hh⟩ := ρ.exists_highest_weight
  have hint := ρ.hwMap_intertwines he hh (ρ.f_pow_succ_eq_zero he hh)
    (fun k hk _ => Ne.isUnit (by exact_mod_cast hk.ne'))
  have hinj := ρ.hwMap_injective hw he hh
  have hrange : LinearMap.range (ρ.hwMap w N) = ⊤ := by
    refine (hs.2 _ ?_).resolve_left ?_
    · rintro _ ⟨c, rfl⟩
      refine ⟨⟨eV N c, ?_⟩, ⟨fV N c, ?_⟩, ⟨hV N c, ?_⟩⟩
      · exact (LinearMap.congr_fun hint.e c)
      · exact (LinearMap.congr_fun hint.f c)
      · exact (LinearMap.congr_fun hint.h c)
    · intro h0
      have : ρ.hwMap w N (Pi.single 0 1) ∈ LinearMap.range (ρ.hwMap w N) := ⟨_, rfl⟩
      rw [h0, Submodule.mem_bot, hwMap_single] at this
      simp at this
      exact hw this
  let φ := LinearEquiv.ofBijective (ρ.hwMap w N) ⟨hinj, LinearMap.range_eq_top.mp hrange⟩
  refine ⟨N, ?_, φ, hint⟩
  rw [← φ.finrank_eq, Module.finrank_fin_fun]

end Rep

/-- `W(N)` is simple over a field of characteristic zero. -/
theorem isSimple_V (N : ℕ) : (V (R := K) N).IsSimple := by
  classical
  refine ⟨inferInstance, fun S hS => or_iff_not_imp_left.mpr fun hne => ?_⟩
  obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  obtain ⟨y, hy, hy0, hey⟩ := (V (R := K) N).exists_ker_e_mem S (fun z hz => (hS z hz).1) hx hx0
  -- `e y = 0` in `W(N)` forces `y = y₀ v₀`.
  have hyi : ∀ i : Fin (N + 1), 0 < i.val → y i = 0 := by
    intro i hi
    have := congrFun hey ⟨i.val - 1, by omega⟩
    rw [v_e, eV_apply, dif_pos (show i.val - 1 < N by omega)] at this
    simp only [Pi.zero_apply, mul_eq_zero] at this
    rcases this with h | h
    · have hNi : ((N - (i.val - 1) : ℕ) : K) ≠ 0 := by
        exact_mod_cast (by omega : N - (i.val - 1) ≠ 0)
      rw [Nat.cast_sub (by omega : i.val - 1 ≤ N)] at hNi
      exact absurd h hNi
    · simpa [Nat.sub_add_cancel hi] using h
  have hy_eq : y = y 0 • (Pi.single 0 1 : Fin (N + 1) → K) := by
    funext i
    by_cases hi : i = 0
    · subst hi; simp
    · simp [hi, hyi i (Nat.pos_of_ne_zero (fun h => hi (Fin.ext h)))]
  have hy00 : y 0 ≠ 0 := by intro h; apply hy0; rw [hy_eq, h, zero_smul]
  have hv0 : (Pi.single 0 1 : Fin (N + 1) → K) ∈ S := by
    have h1 : (y 0)⁻¹ • y = Pi.single 0 1 := by
      rw [congrArg ((y 0)⁻¹ • ·) hy_eq, smul_smul, inv_mul_cancel₀ hy00, one_smul]
    rw [← h1]; exact S.smul_mem _ hy
  have he0 : (V (R := K) N).e (Pi.single 0 1) = 0 := by
    rw [v_e, eV_single]; simp
  have hh0 : (V (R := K) N).h (Pi.single 0 1) =
      (N : K) • (Pi.single 0 1 : Fin (N + 1) → K) := by
    rw [v_h, hV_single]; simp
  have hinj := (V (R := K) N).hwMap_injective (by simp [funext_iff, Pi.single_apply]) he0 hh0
  have hsurj := LinearMap.injective_iff_surjective.mp hinj
  rw [eq_top_iff]
  intro z _
  obtain ⟨c, rfl⟩ := hsurj z
  exact (V (R := K) N).hwMap_mem hS hv0 N c

end Field

end Sl2Mod
