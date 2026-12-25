import MathlibExt.DGBimodule.Dehomogenize

/-!
# Setting `t = 1` is exact

* `cls_eq_zero_iff`: the class of a homogeneous element `x` of even degree is zero if and only if `(s t)^k x = 0` for some
  `k`.
* `exists_rep`: every class of cohomological degree `p` has a homogeneous representative of internal degree `2 n`, for
  every large `n`.
* `dehomMap`, `dehomMap_isQuasiIso`, `QIso.dehom`: the construction is a functor and preserves quasi-isomorphisms.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T}

namespace Dehom

variable {X Y : BiCpx 𝒮 𝒯} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

variable (X) (s t) in
/-- The operator `x ↦ s t x`. -/
def st : X.X →ₗ[R] X.X := Algebra.lsmul R R X.X s ∘ₗ Algebra.lsmul R R X.X t

theorem st_apply (x : X.X) : st X s t x = s • t • x := rfl

theorem st_mem (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, n)) : st X s t x ∈ X.gr (p, n + 2) := by
  have := X.left_mem hs (X.right_mem ht hx)
  rwa [show 1 + (1 + n) = n + 2 by ring] at this

theorem st_pow_mem (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, n)) (k : ℕ) :
    (st X s t ^ k) x ∈ X.gr (p, n + 2 * k) := by
  induction k with
  | zero => simpa using hx
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply]
    have := st_mem hs ht ih
    rwa [show n + 2 * k + 2 = n + 2 * ((k + 1 : ℕ) : ℤ) by push_cast; ring] at this

theorem cls_st (x : X.X) : cls X s t (st X s t x) = cls X s t x := by
  rw [← sub_eq_zero, ← map_sub, cls_eq_zero]; exact sub_mem_rel x

theorem cls_st_pow (k : ℕ) (x : X.X) : cls X s t ((st X s t ^ k) x) = cls X s t x := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ', Module.End.mul_apply, cls_st, ih]

theorem st_d (x : X.X) : st X s t (X.d x) = X.d (st X s t x) := by rw [st_apply, st_apply, X.d_left, X.d_right]

theorem st_pow_d (k : ℕ) (x : X.X) : (st X s t ^ k) (X.d x) = X.d ((st X s t ^ k) x) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ', Module.End.mul_apply, Module.End.mul_apply, ih, st_d]

/-- For each `n`, a linear map on `X` that takes `x` of degree `(p, 2 m)` to `(s t)^(n - m) x` if `m ≤ n` and to zero
otherwise detects the relations: on a relation it is zero after a further power of `s t`. -/
theorem exists_pow_of_mem_rel (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) {x : X.X} (hx : x ∈ rel X s t) :
    ∃ N : ℤ, ∀ n ≥ N, glue X.internal (fun i => if i.2 % 2 = 0 ∧ i.2 ≤ 2 * n then
      (st X s t ^ (n - i.2 / 2).toNat) ∘ₗ (X.gr i).subtype else 0) x = 0 := by
  let f : ℤ → X.X →ₗ[R] X.X := fun n => glue X.internal (fun i => if i.2 % 2 = 0 ∧ i.2 ≤ 2 * n then
      (st X s t ^ (n - i.2 / 2).toNat) ∘ₗ (X.gr i).subtype else 0)
  have hf : ∀ (n : ℤ) (i : ℤ × ℤ), ∀ y ∈ X.gr i, f n y =
      if i.2 % 2 = 0 ∧ i.2 ≤ 2 * n then (st X s t ^ (n - i.2 / 2).toNat) y else 0 := fun n i y hy => by
    refine (glue_apply X.internal _ hy).trans ?_
    split_ifs <;> rfl
  change ∃ N : ℤ, ∀ n ≥ N, f n x = 0
  let K : Submodule R X.X :=
    { carrier := {x | ∃ N : ℤ, ∀ n ≥ N, f n x = 0}
      add_mem' := by
        rintro x y ⟨N, hN⟩ ⟨N', hN'⟩
        exact ⟨max N N', fun n hn => by
          rw [map_add, hN n (le_trans (le_max_left _ _) hn), hN' n (le_trans (le_max_right _ _) hn), add_zero]⟩
      zero_mem' := ⟨0, fun n _ => map_zero _⟩
      smul_mem' := by
        rintro r x ⟨N, hN⟩
        exact ⟨N, fun n hn => by rw [map_smul, hN n hn, smul_zero]⟩ }
  refine (rel_le (N := K) (fun y => ?_) fun p n y hy => ⟨0, fun m _ => ?_⟩) hx
  · refine induction X.internal (p := fun y => s • t • y - y ∈ K) (by simp only [smul_zero, sub_zero]; exact zero_mem _)
      (fun y z hy hz => ?_) (fun i y hy => ?_) y
    · have : s • t • (y + z) - (y + z) = (s • t • y - y) + (s • t • z - z) := by simp only [smul_add]; abel
      simp only [this]; exact add_mem hy hz
    · refine ⟨i.2 / 2 + 1, fun n hn => ?_⟩
      have h1 := hf n (i.1, i.2 + 2) _ (st_mem hs ht (X := X) (p := i.1) (n := i.2) hy)
      rw [map_sub, show s • t • y = st X s t y from rfl, h1, hf n i y hy]
      by_cases h2 : i.2 % 2 = 0
      · rw [if_pos ⟨by change (i.2 + 2) % 2 = 0; omega, by change i.2 + 2 ≤ 2 * n; omega⟩, if_pos ⟨h2, by omega⟩]
        change (st X s t ^ (n - (i.2 + 2) / 2).toNat) (st X s t y) - _ = 0
        rw [← Module.End.mul_apply, ← pow_succ, show (n - (i.2 + 2) / 2).toNat + 1 = (n - i.2 / 2).toNat by omega, sub_self]
      · rw [if_neg fun h => h2 (by have : (i.2 + 2) % 2 = 0 := h.1; omega), if_neg fun h => h2 h.1, sub_zero]
  · rw [hf m _ y hy, if_neg]
    intro h
    have : (2 * n + 1) % 2 = 0 := h.1
    omega

/-- **The class of a homogeneous element of even degree is zero exactly when a power of `s t` kills it.** -/
theorem cls_eq_zero_iff (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, 2 * n)) :
    cls X s t x = 0 ↔ ∃ k : ℕ, (st X s t ^ k) x = 0 := by
  constructor
  · intro h
    obtain ⟨N, hN⟩ := exists_pow_of_mem_rel hs ht (cls_eq_zero.1 h)
    have := hN (max N n) (le_max_left _ _)
    rw [glue_apply X.internal _ hx, if_pos ⟨by change 2 * n % 2 = 0; omega, by
      change 2 * n ≤ _; have := le_max_right N n; omega⟩] at this
    exact ⟨_, this⟩
  · rintro ⟨k, hk⟩
    rw [← cls_st_pow k, hk, map_zero]

/-- **Homogeneous representatives.** -/
theorem exists_rep (hs : s ∈ 𝒮 1) (ht : t ∈ 𝒯 1) {i : ℤ × Unit} {z : Carrier X s t} (hz : z ∈ dehomGr X s t i) :
    ∃ N : ℤ, ∀ n ≥ N, ∃ x ∈ X.gr (i.1, 2 * n), cls X s t x = z := by
  refine mem_dehomGr_induction (p := fun z => ∃ N : ℤ, ∀ n ≥ N, ∃ x ∈ X.gr (i.1, 2 * n), cls X s t x = z)
    ⟨0, fun n _ => ⟨0, zero_mem _, map_zero _⟩⟩ ?_ ?_ hz
  · rintro x y ⟨N, hN⟩ ⟨N', hN'⟩
    refine ⟨max N N', fun n hn => ?_⟩
    obtain ⟨a, ha, rfl⟩ := hN n (le_trans (le_max_left _ _) hn)
    obtain ⟨b, hb, rfl⟩ := hN' n (le_trans (le_max_right _ _) hn)
    exact ⟨a + b, add_mem ha hb, map_add _ _ _⟩
  · intro n x hx
    obtain ⟨m, rfl | rfl⟩ : ∃ m, n = 2 * m ∨ n = 2 * m + 1 := ⟨n / 2, by omega⟩
    · refine ⟨m, fun k hk => ⟨(st X s t ^ (k - m).toNat) x, ?_, cls_st_pow _ _⟩⟩
      have := st_pow_mem hs ht hx (k - m).toNat
      rwa [show 2 * m + 2 * (((k - m).toNat : ℕ) : ℤ) = 2 * k by omega] at this
    · exact ⟨0, fun k _ => ⟨0, zero_mem _, by rw [map_zero, eq_comm, cls_eq_zero]; exact odd_mem_rel hx⟩⟩

end Dehom

section Functor

open Dehom

variable {X Y : BiCpx 𝒮 𝒯} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B}

variable (𝒜 ℬ) in
/-- The class of an element, in the complex at `s = 1`, `t = 1`. -/
def dcls (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) : X.X →ₗ[R] (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).X := cls X s t

variable (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT)

theorem dcls_surjective : Function.Surjective (dcls (X := X) 𝒜 ℬ hS hT) := cls_surjective

theorem dcls_left (u : S) (x : X.X) : πS u • dcls 𝒜 ℬ hS hT x = dcls 𝒜 ℬ hS hT (lam X hS t u x) :=
  (exists_left (X := X) hS hT).choose_spec u x

theorem dcls_right (u : T) (x : X.X) : πT u • dcls 𝒜 ℬ hS hT x = dcls 𝒜 ℬ hS hT (lamR hT s u x) :=
  (exists_right (X := X) hS hT).choose_spec u x

theorem dcls_d (x : X.X) : (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).d (dcls 𝒜 ℬ hS hT x) = dcls 𝒜 ℬ hS hT (X.d x) := rfl

theorem dcls_mem {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, n)) :
    dcls 𝒜 ℬ hS hT x ∈ (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).gr (p, ()) := cls_mem hx

theorem exists_dcls {i : ℤ × Unit} {z : (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).X}
    (hz : z ∈ (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).gr i) :
    ∃ N : ℤ, ∀ n ≥ N, ∃ x ∈ X.gr (i.1, 2 * n), dcls 𝒜 ℬ hS hT x = z := exists_rep hS.mem hT.mem hz

theorem dcls_eq_zero {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, 2 * n)) :
    dcls 𝒜 ℬ hS hT x = 0 ↔ ∃ k : ℕ, (st X s t ^ k) x = 0 := cls_eq_zero_iff hS.mem hT.mem hx

theorem dcls_st_pow (k : ℕ) (x : X.X) : dcls 𝒜 ℬ hS hT ((st X s t ^ k) x) = dcls 𝒜 ℬ hS hT x := cls_st_pow k x

/-- A homogeneous cocycle at `s = 1`, `t = 1` is the class of a homogeneous cocycle. -/
theorem exists_dcls_cocycle {i : ℤ × Unit} {z : (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).X}
    (hz : z ∈ (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).gr i) (hd : (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).d z = 0) :
    ∃ N : ℤ, ∀ n ≥ N, ∃ x ∈ X.gr (i.1, 2 * n), X.d x = 0 ∧ dcls 𝒜 ℬ hS hT x = z := by
  obtain ⟨N, hN⟩ := exists_dcls hS hT hz
  obtain ⟨x, hx, rfl⟩ := hN N le_rfl
  rw [dcls_d, dcls_eq_zero hS hT (X.d_mem hx)] at hd
  obtain ⟨k, hk⟩ := hd
  refine ⟨N + k, fun n hn => ⟨(st X s t ^ (n - N).toNat) x, ?_, ?_, dcls_st_pow hS hT _ _⟩⟩
  · have := st_pow_mem hS.mem hT.mem hx (n - N).toNat
    rwa [show 2 * N + 2 * (((n - N).toNat : ℕ) : ℤ) = 2 * n by omega] at this
  · rw [← st_pow_d, show (n - N).toNat = ((n - N).toNat - k) + k by omega, pow_add, Module.End.mul_apply, hk, map_zero]

/-- If the class of a homogeneous cocycle is a coboundary, then a power of `s t` makes the cocycle a coboundary. -/
theorem exists_of_dcls_coboundary {p n : ℤ} {x : X.X} (hx : x ∈ X.gr (p, 2 * n))
    (h : ∃ w ∈ (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).gr (p - 1, ()), dcls 𝒜 ℬ hS hT x =
      (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).d w) :
    ∃ k : ℕ, ∃ w ∈ X.gr (p - 1, 2 * (n + k)), (st X s t ^ k) x = X.d w := by
  obtain ⟨w, hw, hxw⟩ := h
  obtain ⟨N, hN⟩ := exists_dcls hS hT hw
  obtain ⟨w, hw, rfl⟩ := hN (max N n) (le_max_left _ _)
  set m := max N n with hm
  have hmn : n ≤ m := le_max_right _ _
  have h1 := st_pow_mem hS.mem hT.mem hx (m - n).toNat
  rw [show 2 * n + 2 * (((m - n).toNat : ℕ) : ℤ) = 2 * m by omega] at h1
  have h2 : X.d w ∈ X.gr (p, 2 * m) := by
    have := X.d_mem hw
    rwa [show p - 1 + 1 = p by ring] at this
  rw [dcls_d, ← dcls_st_pow hS hT (m - n).toNat, ← sub_eq_zero, ← map_sub, dcls_eq_zero hS hT (sub_mem h1 h2)] at hxw
  obtain ⟨k, hk⟩ := hxw
  refine ⟨k + (m - n).toNat, (st X s t ^ k) w, ?_, ?_⟩
  · have := st_pow_mem hS.mem hT.mem hw k
    rwa [show 2 * m + 2 * (k : ℤ) = 2 * (n + ((k + (m - n).toNat : ℕ) : ℤ)) by push_cast; omega] at this
  · rw [map_sub, sub_eq_zero, st_pow_d] at hk
    rw [pow_add, Module.End.mul_apply, hk]

end Functor

end MathlibExt.DGBimodule
