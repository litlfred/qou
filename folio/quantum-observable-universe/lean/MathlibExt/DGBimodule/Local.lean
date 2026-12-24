import MathlibExt.DGBimodule.DehomExact

/-!
# The complex at `s = 1`, `t = 1`, by its properties

`IsDehom hS hT X Y δ` says that the map `δ : X → Y` makes `Y` the internal degree zero part of `X` with `s` and `t`
inverted. The definition is symmetric in the two actions.

An element `x` of internal degree `k` gives an element `s^(-a) t^(-b) x` of `Y` whenever `a + b = k`. The map `kap δ e` is
`x ↦ s^(-a) t^(-b) x` with `a - b = k - e`, for even `e`. It is linear over `S`, and it moves the action of an element of `T`
of degree `q` to `kap δ (e - 2 q)`.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

/-- `Y` is `X` at `s = 1`, `t = 1`, by the map `δ`. -/
structure IsDehom (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (X : BiCpx 𝒮 𝒯) (Y : BiCpx 𝒜 ℬ) (δ : X.X →ₗ[R] Y.X) :
    Prop where
  left : ∀ (n : ℕ), ∀ u ∈ 𝒮 n, ∀ x, πS u • δ x = δ (u • t ^ n • x)
  right : ∀ (n : ℕ), ∀ v ∈ 𝒯 n, ∀ x, πT v • δ x = δ (v • s ^ n • x)
  d : ∀ x, Y.d (δ x) = δ (X.d x)
  mem : ∀ (p n : ℤ), ∀ x ∈ X.gr (p, n), δ x ∈ Y.gr (p, ())
  st : ∀ x, δ (s • t • x) = δ x
  zero : ∀ (p n : ℤ), ∀ x ∈ X.gr (p, 2 * n), δ x = 0 → ∃ k : ℕ, s ^ k • t ^ k • x = 0
  rep : ∀ (p : ℤ), ∀ y ∈ Y.gr (p, ()), ∃ N : ℤ, ∀ n ≥ N, ∃ x ∈ X.gr (p, 2 * n), δ x = y

theorem st_pow_eq {X : BiCpx 𝒮 𝒯} (k : ℕ) (x : X.X) : (Dehom.st X s t ^ k) x = s ^ k • t ^ k • x := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply, ih, Dehom.st_apply, ← smul_comm (s ^ k) t, smul_smul, smul_smul t, ← pow_succ',
      ← pow_succ']

/-- The construction `dehom` has the properties. -/
theorem isDehom_dehom (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (X : BiCpx 𝒮 𝒯) :
    IsDehom hS hT X (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT) (dcls 𝒜 ℬ hS hT) where
  left n u hu x := by rw [dcls_left, Dehom.lam_apply hS hu]
  right n u hu x := by rw [dcls_right, Dehom.lamR_apply hT hu]
  d x := dcls_d hS hT x
  mem p n x hx := dcls_mem hS hT hx
  st x := Dehom.cls_st x
  zero p n x hx h := by
    obtain ⟨k, hk⟩ := (dcls_eq_zero hS hT hx).1 h
    exact ⟨k, by rw [← st_pow_eq, hk]⟩
  rep p y hy := exists_dcls hS hT hy

namespace IsDehom

variable {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {X : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : X.X →ₗ[R] Y.X}

/-- The roles of the two actions can be exchanged. -/
theorem swap (h : IsDehom hS hT X Y δ) : IsDehom hT hS X.swap Y.swap δ where
  left := h.right
  right := h.left
  d := h.d
  mem := h.mem
  st := fun (x : X.X) => (congrArg δ (smul_comm s t x).symm).trans (h.st x)
  zero := fun p n (x : X.X) hx h0 => by
    obtain ⟨k, hk⟩ := h.zero p n x hx h0
    exact ⟨k, (smul_comm (s ^ k) (t ^ k) x).symm.trans hk⟩
  rep := h.rep

variable (h : IsDehom hS hT X Y δ)
include h

theorem st_pow (i j k : ℕ) (x : X.X) : δ (s ^ (i + k) • t ^ (j + k) • x) = δ (s ^ i • t ^ j • x) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [← ih, ← h.st (s ^ (i + k) • t ^ (j + k) • x), ← smul_comm (s ^ (i + k)) t, smul_smul, smul_smul t, ← pow_succ',
      ← pow_succ']; rfl

theorem move {i j i' j' : ℕ} (e : (j : ℤ) - i = j' - i') (x : X.X) : δ (s ^ i • t ^ j • x) = δ (s ^ i' • t ^ j' • x) := by
  obtain hi | hi := le_total i i'
  · have := h.st_pow i j (i' - i) x
    rwa [show i + (i' - i) = i' by omega, show j + (i' - i) = j' by omega, eq_comm] at this
  · have := h.st_pow i' j' (i - i') x
    rwa [show i' + (i - i') = i by omega, show j' + (i - i') = j by omega] at this

omit h in
variable (δ s t) in
/-- The map `x ↦ s^(-a) t^(-b) x`, for `x` of degree `k`, with `a + b = k` and `a - b = k - e`. -/
def kap (e : ℤ) : X.X →ₗ[R] Y.X := glue X.internal fun i =>
  δ ∘ₗ Algebra.lsmul R R X.X (s ^ (e - i.2).toNat) ∘ₗ Algebra.lsmul R R X.X (t ^ (i.2 - e).toNat) ∘ₗ (X.gr i).subtype

theorem kap_eq {e : ℤ} {i : ℤ × ℤ} {x : X.X} (hx : x ∈ X.gr i) {a b : ℕ} (hab : (b : ℤ) - a = i.2 - e) :
    kap s t δ e x = δ (s ^ a • t ^ b • x) := by
  refine (glue_apply X.internal _ hx).trans ?_
  exact h.move (by omega) x

theorem kap_mem {e : ℤ} {i : ℤ × ℤ} {x : X.X} (hx : x ∈ X.gr i) : kap s t δ e x ∈ Y.gr (i.1, ()) := by
  rw [h.kap_eq hx (a := (e - i.2).toNat) (b := (i.2 - e).toNat) (by omega)]
  exact h.mem _ _ _ (X.left_mem (hS.pow_mem _) (X.right_mem (hT.pow_mem _) hx))

theorem kap_d (e : ℤ) (x : X.X) : kap s t δ e (X.d x) = Y.d (kap s t δ e x) := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := kap s t δ e ∘ₗ X.d) (g := Y.d ∘ₗ kap s t δ e) fun i x hx => ?_) x
  have h1 : ((i.2 - e).toNat : ℤ) - (e - i.2).toNat = i.2 - e := by omega
  rw [LinearMap.comp_apply, LinearMap.comp_apply, h.kap_eq hx h1, h.kap_eq (i := (i.1 + 1, i.2)) (X.d_mem hx) h1, h.d,
    X.d_left, X.d_right]

theorem kap_left (e : ℤ) (u : S) (x : X.X) : kap s t δ e (u • x) = πS u • kap s t δ e x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := kap s t δ e ∘ₗ Algebra.lsmul R R X.X u)
    (g := Algebra.lsmul R R Y.X (πS u) ∘ₗ kap s t δ e) fun i x hx => ?_) x
  change kap s t δ e (u • x) = πS u • kap s t δ e x
  refine Dehom.hom_induction hS (p := fun u => kap s t δ e (u • x) = πS u • kap s t δ e x)
    (by simp only [zero_smul, map_zero]) (fun a b ha hb => by simp only [add_smul, map_add, ha, hb]) (fun n u hu => ?_) u
  set a := (e - i.2).toNat with ha
  set b := (i.2 - e).toNat with hb
  have h1 : (b : ℤ) - a = i.2 - e := by omega
  rw [h.kap_eq hx h1, h.left n u hu, h.kap_eq (i := (i.1, n + i.2)) (X.left_mem hu hx) (a := a) (b := n + b)
    (by push_cast; omega), ← smul_comm (s ^ a) (t ^ n), smul_smul (t ^ n), ← pow_add, smul_smul u,
    ← hS.pow_central, mul_smul, ← smul_comm u (t ^ (n + b)) x]

theorem kap_right (e : ℤ) {q : ℕ} {v : T} (hv : v ∈ 𝒯 q) (x : X.X) :
    kap s t δ e (v • x) = πT v • kap s t δ (e - 2 * q) x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := kap s t δ e ∘ₗ Algebra.lsmul R R X.X v)
    (g := Algebra.lsmul R R Y.X (πT v) ∘ₗ kap s t δ (e - 2 * q)) fun i x hx => ?_) x
  change kap s t δ e (v • x) = πT v • kap s t δ (e - 2 * q) x
  set a := (e - 2 * q - i.2).toNat with ha
  set b := (i.2 - (e - 2 * q)).toNat with hb
  rw [h.kap_eq (i := (i.1, q + i.2)) (X.right_mem hv hx) (a := q + a) (b := b) (by push_cast; omega),
    h.kap_eq hx (a := a) (b := b) (by omega), h.right q v hv, smul_smul (s ^ q), ← pow_add, ← smul_comm (s ^ (q + a)) v,
    smul_smul v, ← hT.pow_central, mul_smul]

theorem kap_zero {m : ℤ} {i : ℤ × ℤ} {x : X.X} (hx : x ∈ X.gr i) (h0 : kap s t δ (2 * m) x = 0) :
    ∃ k : ℕ, s ^ k • t ^ k • x = 0 := by
  set a := (2 * m - i.2).toNat with ha
  set b := (i.2 - 2 * m).toNat with hb
  rw [h.kap_eq hx (a := a) (b := b) (by omega)] at h0
  have h1 := X.left_mem (hS.pow_mem a) (X.right_mem (hT.pow_mem b) hx)
  obtain ⟨n, hn⟩ : ∃ n : ℤ, (a : ℤ) + (b + i.2) = 2 * n := ⟨if 2 * m ≤ i.2 then i.2 - m else m, by split_ifs <;> omega⟩
  rw [hn] at h1
  obtain ⟨k, hk⟩ := h.zero _ _ _ h1 h0
  refine ⟨b + (k + a), ?_⟩
  have : s ^ (b + (k + a)) • t ^ (b + (k + a)) • x = s ^ b • t ^ a • s ^ k • t ^ k • s ^ a • t ^ b • x := by
    rw [← smul_comm (s ^ a) (t ^ k), smul_smul (s ^ k), smul_smul (t ^ k), ← smul_comm (s ^ k * s ^ a) (t ^ a),
      smul_smul (s ^ b), smul_smul (t ^ a), ← pow_add, ← pow_add, ← pow_add, ← pow_add,
      show a + (k + b) = b + (k + a) by omega]
  rw [this, hk, smul_zero, smul_zero]

theorem kap_surj {p : ℤ} {y : Y.X} (hy : y ∈ Y.gr (p, ())) :
    ∃ N₀ : ℤ, ∀ N n : ℤ, N₀ ≤ N → N₀ ≤ n + N → ∃ x ∈ X.gr (p, n + 2 * N), kap s t δ (2 * N) x = y := by
  obtain ⟨N₀, hN⟩ := h.rep p y hy
  obtain ⟨x, hx, rfl⟩ := hN N₀ le_rfl
  refine ⟨N₀, fun N n h1 h2 => ?_⟩
  obtain ⟨b, hb⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.2 h1)
  obtain ⟨a, ha⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.2 h2)
  have hm := X.left_mem (hS.pow_mem a) (X.right_mem (hT.pow_mem b) hx)
  rw [show (a : ℤ) + (b + 2 * N₀) = n + 2 * N by omega] at hm
  refine ⟨_, hm, ?_⟩
  rw [h.kap_left, h.kap_right _ (hT.pow_mem b), map_pow, map_pow]
  have h1 : πS s = 1 := by
    have := (hS.ker (s - 1)).2 ⟨1, by rw [mul_one]⟩
    rwa [map_sub, map_one, sub_eq_zero] at this
  have h2 : πT t = 1 := by
    have := (hT.ker (t - 1)).2 ⟨1, by rw [mul_one]⟩
    rwa [map_sub, map_one, sub_eq_zero] at this
  rw [h1, h2, one_pow, one_pow, one_smul, one_smul, h.kap_eq hx (a := 0) (b := 0) (by push_cast; omega)]
  simp

theorem kap_st (e : ℤ) (k : ℕ) (x : X.X) : kap s t δ (e + 2 * k) (s ^ k • t ^ k • x) = kap s t δ e x := by
  refine LinearMap.congr_fun (hom_ext X.internal
    (f := kap s t δ (e + 2 * k) ∘ₗ Algebra.lsmul R R X.X (s ^ k) ∘ₗ Algebra.lsmul R R X.X (t ^ k)) (g := kap s t δ e)
    fun i x hx => ?_) x
  set a := (e - i.2).toNat with ha
  set b := (i.2 - e).toNat with hb
  change kap s t δ (e + 2 * k) (s ^ k • t ^ k • x) = _
  rw [h.kap_eq hx (a := a) (b := b) (by omega), h.kap_eq (i := (i.1, k + (k + i.2))) (X.left_mem (hS.pow_mem k)
    (X.right_mem (hT.pow_mem k) hx)) (a := a) (b := b) (by change _ = k + (k + i.2) - _; omega),
    ← smul_comm (s ^ k) (t ^ b), smul_smul (s ^ a), smul_smul (t ^ b), ← pow_add, ← pow_add]
  exact h.st_pow a b k x

end IsDehom

end MathlibExt.DGBimodule
