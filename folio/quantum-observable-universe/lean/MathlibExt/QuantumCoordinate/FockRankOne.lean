import MathlibExt.QuantumCoordinate.SlTwoAdjoint

/-!
# The Fock representation for quantum `sl₂`

Let `y^{(n)} Θ = ∑_l Z_{nl} ⊗ y^{(l)}` and `X_{nm} = Z_{nm} T`. The matrix coefficient `u ↦ φ(u v)` acts on the Fock space with basis `|m⟩`, `m ≥ 0`, by
`|m⟩ ↦ ∑_n φ(X_{nm} v) |n⟩`.

* `X_nil`: the sum is finite; `X_natural`: `X` commutes with maps of modules;
* `X_tens`: **`X_{nm}(v ⊗ w) = ∑_l X_{nl} v ⊗ X_{lm} w`**, so products of matrix coefficients act by composition;
* `X_low`, `X_high`, `X_trivial`: the table of the representation. On a doublet `p`, `F p` the four coefficients act by `k|m⟩ = q^m|m⟩`,
  `a⁺|m⟩ = |m + 1⟩`, `−q k` and `a⁻|m⟩ = (1 − q^{2m})|m − 1⟩`. These are the operators `π_i(t_{ij})` of Kuniba, Okado and Yamada.

*Idea.* For the column `m = 0` the product rule is the definition of `Z` together with `T = Θ (T ⊗ T)`. A matrix coefficient of the irreducible module of
dimension `m + 1` sends `|0⟩` to `|m⟩` (`exists_ket`), so the other columns follow from the associativity of the tensor product.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [kuniba-okado-yamada2013] §4.1; [lusztig1993] 5.3.4
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.QWt QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct

variable {K : Type*} [CommRing K] {q : Kˣ}

section Binom
variable {A : Type*} [Ring A] [Algebra K A]

/-- The `q`-binomial formula: `(a + b)^{(n)} = ∑_{i+s=n} q^{−is} a^{(i)} b^{(s)}` if `b a = q^{−2} a b`. -/
theorem dp_add (G : Gen q) {a b : A} (h : b * a = pz q (-2) • (a * b)) (n : ℕ) :
    dp q (a + b) n = ∑ p ∈ antidiagonal n, pz q (-(p.1 * p.2)) • (dp q a p.1 * dp q b p.2) := by
  have hb : ∀ i : ℕ, b * a ^ i = pz q (-2 * i) • (a ^ i * b) := fun i => by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul, ← pz_add, mul_assoc]
      congr 2; push_cast; ring
  induction n with
  | zero => simp
  | succ n ih =>
    refine (G.int n).smul_left_cancel.1 ?_
    rw [qInt_smul_dp G.int, ih, smul_sum]
    have e : ∀ p ∈ antidiagonal (n + 1), qInt q (n + 1) • (pz q (-(p.1 * p.2)) • (dp q a p.1 * dp q b p.2)) =
        (pz q (-(p.1 * p.2)) * (pz q p.2 * qInt q p.1)) • (dp q a p.1 * dp q b p.2) +
          (pz q (-(p.1 * p.2)) * (pz q (-p.1) * qInt q p.2)) • (dp q a p.1 * dp q b p.2) := fun p hp => by
      rw [← mem_antidiagonal.1 hp, qInt_add, pz_nat, pz_neg_nat]; module
    rw [sum_congr rfl e, sum_add_distrib, Nat.sum_antidiagonal_succ, Nat.sum_antidiagonal_succ' (n := n), add_mul, mul_sum, mul_sum]
    simp only [show qInt q 0 = (0 : K) by simp [qInt], mul_zero, zero_smul, zero_add]
    congr 1 <;> refine sum_congr rfl fun p _ => ?_
    · have h1 : a * (dp q a p.1 * dp q b p.2) = qInt q (p.1 + 1) • (dp q a (p.1 + 1) * dp q b p.2) := by
        rw [← mul_assoc, ← qInt_smul_dp G.int, smul_mul_assoc]
      have h2 : pz q (-(p.1 * p.2)) = pz q (-(((p.1 + 1 : ℕ) : ℤ) * p.2)) * pz q p.2 := by
        rw [← pz_add]; congr 1; push_cast; ring
      rw [mul_smul_comm, h1, smul_smul, h2, mul_assoc]
    · have h1 : b * dp q a p.1 = pz q (-2 * p.1) • (dp q a p.1 * b) := by
        rw [dp, mul_smul_comm, hb, smul_mul_assoc, smul_comm]
      have h2 : pz q (-(p.1 * p.2)) * pz q (-2 * p.1) = pz q (-(p.1 * ((p.2 + 1 : ℕ) : ℤ))) * pz q (-p.1) := by
        rw [← pz_add, ← pz_add]; congr 1; push_cast; ring
      rw [mul_smul_comm, ← mul_assoc, h1, smul_mul_assoc, mul_assoc, ← qInt_smul_dp G.int, mul_smul_comm, smul_smul, smul_smul, h2, mul_assoc]
end Binom

namespace IntSl2

variable {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] (S : IntSl2 q V) (S' : IntSl2 q W)

/-- `Z_{nl}`, with `y^{(n)} Θ = ∑_l Z_{nl} ⊗ y^{(l)}`. -/
noncomputable def Z (n l : ℕ) : Module.End K V := ∑ s ∈ range (n + 1), if s ≤ l then
  (pz q (-(((n - s : ℕ) : ℤ) * s)) * (kap q (l - s) * (qFac q l * Ring.inverse (qFac q s)))) • (dp q S.y0 (n - s) * (S.k ^ s * S.x0 ^ (l - s))) else 0

theorem Z_zero (n : ℕ) : S.Z n 0 = dp q S.y0 n := by
  rw [Z, sum_eq_single 0]
  · simp [kap_zero, qFac, pz]
  · intro s _ hs; rw [if_neg (by omega)]
  · simp

/-- `X_{nm} = Z_{nm} T`: the matrix coefficients of the Fock representation. -/
noncomputable def X (G : Gen q) (n m : ℕ) : Module.End K V := S.Z n m * S.T G

theorem X_zero (G : Gen q) (n : ℕ) (v : V) : S.X G n 0 v = dp q S.y0 n (S.T G v) := by rw [X, Z_zero]; rfl

theorem y0_dp_nil (v : V) : ∃ N, ∀ j, N ≤ j → dp q S.y0 j v = 0 := by
  obtain ⟨N, h⟩ := S.y0_nil v
  exact ⟨N, fun j hj => by rw [dp, LinearMap.smul_apply, h j hj, smul_zero]⟩

theorem Z_nil (l : ℕ) (v : V) : ∃ N, ∀ n, N ≤ n → S.Z n l v = 0 := by
  choose N hN using fun s => S.y0_dp_nil (((S.k ^ s * S.x0 ^ (l - s))) v)
  refine ⟨l + ∑ s ∈ range (l + 1), N s, fun n hn => ?_⟩
  rw [Z, LinearMap.sum_apply]
  refine sum_eq_zero fun s _ => ?_
  split_ifs with h
  · have h1 : N s ≤ ∑ s ∈ range (l + 1), N s := single_le_sum (f := N) (fun _ _ => Nat.zero_le _) (mem_range.2 (by omega))
    rw [LinearMap.smul_apply, Module.End.mul_apply, hN s _ (by omega), smul_zero]
  · rfl

/-- The columns of `X` are finite. -/
theorem X_nil (G : Gen q) (m : ℕ) (v : V) : ∃ N, ∀ n, N ≤ n → S.X G n m v = 0 := S.Z_nil m (S.T G v)

section Natural
variable {S S'} {φ : V →ₗ[K] W} (hE : ∀ x, φ (S.E x) = S'.E (φ x)) (hF : ∀ x, φ (S.F x) = S'.F (φ x)) (hk : ∀ x, φ (S.k x) = S'.k (φ x))
include hE hF hk

theorem X_natural (G : Gen q) (n m : ℕ) (v : V) : φ (S.X G n m v) = S'.X G n m (φ v) := by
  have hp : ∀ {f : Module.End K V} {f' : Module.End K W}, (∀ x, φ (f x) = f' (φ x)) → ∀ n x, φ ((f ^ n) x) = (f' ^ n) (φ x) := by
    intro f f' h n
    induction n with
    | zero => intro x; rfl
    | succ n ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, h]
  have hl : ∀ x, φ (S.l x) = S'.l (φ x) := fun x => by
    have h1 : S'.k (φ (S.l x)) = φ x := by rw [← hk, ← Module.End.mul_apply, S.kl]; rfl
    rw [← h1, ← Module.End.mul_apply, S'.lk]; rfl
  have hx : ∀ x, φ (S.x0 x) = S'.x0 (φ x) := fun x => by
    simp only [x0, LinearMap.smul_apply, Module.End.mul_apply, map_smul, hl, hE]
  have hy : ∀ x, φ (S.y0 x) = S'.y0 (φ x) := fun x => by
    simp only [y0, LinearMap.smul_apply, Module.End.mul_apply, map_smul, hk, hF]
  rw [X, X, Module.End.mul_apply, Module.End.mul_apply, ← S.T_natural G S' φ hE hF hk, Z, Z, LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  refine sum_congr rfl fun s _ => ?_
  split_ifs
  · simp only [LinearMap.smul_apply, Module.End.mul_apply, map_smul, dp, hp hx, hp hy, hp hk]
  · simp
end Natural

theorem y0_tens : (tens S S').y0 = TensorProduct.map S.y0 LinearMap.id + TensorProduct.map S.k S'.y0 := by
  refine tens_ext S S' fun m v _ n w _ => ?_
  have h1 : S'.k (S'.l w) = w := LinearMap.congr_fun S'.kl w
  change (q : K) • TensorProduct.map S.k S'.k (tF S S' (v ⊗ₜ w)) = _
  simp only [tF_tmul, map_add, map_tmul, h1, LinearMap.add_apply, LinearMap.id_apply, y0, LinearMap.smul_apply, Module.End.mul_apply,
    smul_add, smul_tmul', tmul_smul]

/-- `y^{(n)}` on a tensor product. -/
theorem dp_y0_tens (G : Gen q) (n : ℕ) (v : V) (w : W) : dp q (tens S S').y0 n (v ⊗ₜ w) =
    ∑ s ∈ range (n + 1), pz q (-(((n - s : ℕ) : ℤ) * s)) • (dp q S.y0 (n - s) ((S.k ^ s) v) ⊗ₜ[K] dp q S'.y0 s w) := by
  have hc : (TensorProduct.map S.k S'.y0 : Module.End K (V ⊗[K] W)) * TensorProduct.map S.y0 LinearMap.id =
      pz q (-2) • ((TensorProduct.map S.y0 LinearMap.id : Module.End K (V ⊗[K] W)) * TensorProduct.map S.k S'.y0) := by
    rw [← TensorProduct.map_mul, ← TensorProduct.map_mul, S.y0_k, TensorProduct.map_smul_left, smul_smul, pz_neg_mul, one_smul]; rfl
  rw [y0_tens, dp_add G hc, ← Nat.sum_antidiagonal_swap, Nat.sum_antidiagonal_eq_sum_range_succ_mk, LinearMap.sum_apply]
  refine sum_congr rfl fun s _ => ?_
  have h1 : ∀ m, dp q (TensorProduct.map S.y0 LinearMap.id : Module.End K (V ⊗[K] W)) m = TensorProduct.map (dp q S.y0 m) LinearMap.id := fun m => by
    rw [dp, dp, TensorProduct.map_smul_left, TensorProduct.map_pow]
    congr 2; exact one_pow m
  have h2 : ∀ m, dp q (TensorProduct.map S.k S'.y0 : Module.End K (V ⊗[K] W)) m = TensorProduct.map (S.k ^ m) (dp q S'.y0 m) := fun m => by
    rw [dp, dp, TensorProduct.map_smul_right, TensorProduct.map_pow]
  simp only [Prod.swap, h1, h2, LinearMap.smul_apply, Module.End.mul_apply, map_tmul, LinearMap.id_apply]

omit [CommRing K] in
theorem sum_shift {X : Type*} [AddCommMonoid X] (g : ℕ → X) (s : ℕ) {N : ℕ} (h : ∀ l, N ≤ l → g l = 0) :
    ∑ j ∈ range N, g (s + j) = ∑ l ∈ range N, if s ≤ l then g l else 0 := by
  have h1 : ∑ l ∈ range N, (if s ≤ l then g l else 0) = ∑ l ∈ range (s + N), if s ≤ l then g l else 0 :=
    sum_subset (range_mono (by omega)) fun l _ hl => by rw [h l (by simpa using hl), ite_self]
  rw [h1, sum_range_add, sum_eq_zero (s := range s) fun l hl => if_neg (by simpa using hl), zero_add]
  exact sum_congr rfl fun j _ => (if_pos (by omega)).symm

/-- **`X_{n0}` on a tensor product**: `X_{n0}(v ⊗ w) = ∑_l X_{nl} v ⊗ X_{l0} w`. -/
theorem X_tens_zero (G : Gen q) (n : ℕ) (v : V) (w : W) {N : ℕ} (hN : ∀ l, N ≤ l → S'.X G l 0 w = 0) :
    (tens S S').X G n 0 (v ⊗ₜ w) = ∑ l ∈ range N, S.X G n l v ⊗ₜ[K] S'.X G l 0 w := by
  have hu := fun l => isUnit_qFac G.int l
  simp only [X_zero] at *
  rw [T_tens, tT_tmul]
  simp only [X, Module.End.mul_apply]
  generalize S.T G v = u at *
  generalize S'.T G w = z at *
  rw [Th_tmul S S' (N := N) fun j hj => (hu j).ringInverse.smul_eq_zero.1 (hN j hj), map_sum]
  have e1 : ∀ s j, dp q S'.y0 s ((S'.y0 ^ j) z) = (qFac q (s + j) * Ring.inverse (qFac q s)) • dp q S'.y0 (s + j) z := fun s j => by
    rw [dp, dp, LinearMap.smul_apply, LinearMap.smul_apply, smul_smul, ← Module.End.mul_apply, ← pow_add, mul_right_comm,
      Ring.mul_inverse_cancel _ (hu _), one_mul]
  simp only [map_smul, dp_y0_tens S S' G, Z, LinearMap.sum_apply, sum_tmul, smul_sum]
  rw [sum_comm, sum_comm (s := range N)]
  refine sum_congr rfl fun s _ => ?_
  refine Eq.trans ?_ ((sum_shift (fun l => ((pz q (-(((n - s : ℕ) : ℤ) * s)) * (kap q (l - s) * (qFac q l * Ring.inverse (qFac q s)))) •
    (dp q S.y0 (n - s) * (S.k ^ s * S.x0 ^ (l - s)))) u ⊗ₜ[K] dp q S'.y0 l z) s fun l hl => by beta_reduce; rw [hN l hl, tmul_zero]).trans ?_)
  · refine sum_congr rfl fun j _ => ?_
    rw [e1, Nat.add_sub_cancel_left, LinearMap.smul_apply, tmul_smul, ← smul_tmul', smul_smul, smul_smul]
    simp only [Module.End.mul_apply]
    congr 1; ring
  · refine sum_congr rfl fun l _ => ?_
    split_ifs
    · rfl
    · simp

/-- `y^{(n)} = q^{−n²} F^{(n)} K^n`. -/
theorem dp_y0 (n : ℕ) : dp q S.y0 n = pz q (-(n * n)) • (dp q S.F n * S.k ^ n) := by
  have h1 : S.y0 = pz q (-1) • (S.F * S.k) := by
    rw [y0, S.kF, smul_smul, ← pz_one, ← pz_add]; rfl
  have h2 : ∀ n : ℕ, S.k ^ n * S.F = pz q (-2 * n) • (S.F * S.k ^ n) := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, mul_assoc, S.kF, mul_smul_comm, ← mul_assoc, ih, smul_mul_assoc, smul_smul, ← pz_add, mul_assoc]; congr 2; push_cast; ring
  have h3 : ∀ n : ℕ, S.y0 ^ n = pz q (-(n * n)) • (S.F ^ n * S.k ^ n) := fun n => by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, ih, h1, smul_mul_smul_comm, mul_assoc, ← mul_assoc (S.k ^ n), h2, smul_mul_assoc, mul_smul_comm, smul_smul, ← pz_add, ← pz_add,
        mul_assoc S.F, ← mul_assoc, ← pow_succ, ← pow_succ]
      congr 2; push_cast; ring
  rw [dp, dp, h3, smul_mul_assoc, smul_comm]

/-! ### All columns, by associativity -/

/-- The lowest vector of the irreducible module of dimension `m + 1` and the functional that give `|0⟩ ↦ |m⟩`. -/
theorem exists_ket (G : Gen q) (m : ℕ) : ∃ (v : Fin (m + 1) →₀ K) (φ : (Fin (m + 1) →₀ K) →ₗ[K] K), ∀ n, φ ((irr G m).X G n 0 v) = if n = m then 1 else 0 := by
  have hy : ∀ k ≤ m, (irr G m).y0 (pv K m k) = (pz q (2 * k - m - 1) * cc q m k) • pv K m (k - 1) := fun k hk => by
    rw [y0_apply _ (mem_W.2 (irr_k G hk)), irr_F G hk, smul_smul]
  have hu : ∀ n ≤ m, ∃ c : K, IsUnit c ∧ ((irr G m).y0 ^ n) (pv K m m) = c • pv K m (m - n) := fun n => by
    induction n with
    | zero => exact fun _ => ⟨1, isUnit_one, by simp⟩
    | succ n ih =>
      intro hn
      obtain ⟨c, hc, h⟩ := ih (by omega)
      refine ⟨c * (pz q (2 * ((m - n : ℕ) : ℤ) - m - 1) * cc q m (m - n)), hc.mul ((Units.isUnit _).mul ((G.intz (by omega)).mul (G.intz (by omega)))), ?_⟩
      rw [pow_succ', Module.End.mul_apply, h, map_smul, hy _ (by omega), smul_smul]; rfl
  obtain ⟨c, hc, h⟩ := hu m le_rfl
  have hd := (isUnit_qFac G.int m).ringInverse
  obtain ⟨t, ht⟩ := (hd.mul (hd.mul hc)).exists_left_inv
  refine ⟨pv K m 0, t • Finsupp.lapply 0, fun n => ?_⟩
  have h0 : (Finsupp.lapply 0 : (Fin (m + 1) →₀ K) →ₗ[K] K) (pv K m 0) = 1 := by rw [pv, dif_pos (by omega)]; simp
  rw [X_zero, irr_T_low, map_smul, dp, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, map_smul]
  rcases lt_trichotomy n m with hn | rfl | hn
  · obtain ⟨c', -, h'⟩ := hu n hn.le
    have h1 : (Finsupp.lapply 0 : (Fin (m + 1) →₀ K) →ₗ[K] K) (pv K m (m - n)) = 0 := by
      rw [pv, dif_pos (by omega)]
      exact Finsupp.single_eq_of_ne fun h => by have := congrArg Fin.val h; simp at this; omega
    rw [h', map_smul, h1, if_neg (by omega)]; simp
  · rw [h, map_smul, Nat.sub_self, h0, if_pos rfl]; simp only [smul_eq_mul, mul_one]; linear_combination ht
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hn
    rw [show m + k + 1 = k + 1 + m by ring, pow_add, Module.End.mul_apply, h, Nat.sub_self, map_smul, pow_succ, Module.End.mul_apply, hy 0 (Nat.zero_le _),
      cc_zero, if_neg (by omega)]
    simp

/-- Contraction of the last factor. -/
noncomputable def con (X : Type*) [AddCommGroup X] [Module K X] (φ : W →ₗ[K] K) : X ⊗[K] W →ₗ[K] X :=
  (TensorProduct.rid K X).toLinearMap ∘ₗ TensorProduct.map LinearMap.id φ

theorem con_tmul {X : Type*} [AddCommGroup X] [Module K X] (φ : W →ₗ[K] K) (x : X) (w : W) : con X φ (x ⊗ₜ w) = φ w • x := by simp [con]

theorem con_assoc {Y : Type*} [AddCommGroup Y] [Module K Y] (φ : Y →ₗ[K] K) (z : (V ⊗[K] W) ⊗[K] Y) :
    con (V ⊗[K] W) φ z = TensorProduct.map LinearMap.id (con W φ) (TensorProduct.assoc K V W Y z) := by
  refine LinearMap.congr_fun (TensorProduct.ext_threefold (g := con (V ⊗[K] W) φ)
    (h := TensorProduct.map LinearMap.id (con W φ) ∘ₗ (TensorProduct.assoc K V W Y).toLinearMap) fun v w y => ?_) z
  simp [con_tmul]

/-- The tensor product of modules is associative. -/
theorem X_assoc {Y : Type*} [AddCommGroup Y] [Module K Y] (Q : IntSl2 q Y) (G : Gen q) (n m : ℕ) (z : (V ⊗[K] W) ⊗[K] Y) :
    TensorProduct.assoc K V W Y ((tens (tens S S') Q).X G n m z) = (tens S (tens S' Q)).X G n m (TensorProduct.assoc K V W Y z) := by
  refine X_natural (φ := (TensorProduct.assoc K V W Y).toLinearMap) (fun x => ?_) (fun x => ?_) (fun x => ?_) G n m z
  · refine LinearMap.congr_fun (TensorProduct.ext_threefold (g := (TensorProduct.assoc K V W Y).toLinearMap ∘ₗ tE (tens S S') Q)
      (h := tE S (tens S' Q) ∘ₗ (TensorProduct.assoc K V W Y).toLinearMap) fun v w y => ?_) x
    simp [tens, add_tmul, tmul_add, add_assoc]
  · refine LinearMap.congr_fun (TensorProduct.ext_threefold (g := (TensorProduct.assoc K V W Y).toLinearMap ∘ₗ tF (tens S S') Q)
      (h := tF S (tens S' Q) ∘ₗ (TensorProduct.assoc K V W Y).toLinearMap) fun v w y => ?_) x
    simp [tens, add_tmul, tmul_add, add_assoc]
  · refine LinearMap.congr_fun (TensorProduct.ext_threefold (g := (TensorProduct.assoc K V W Y).toLinearMap ∘ₗ TensorProduct.map (TensorProduct.map S.k S'.k) Q.k)
      (h := TensorProduct.map S.k (TensorProduct.map S'.k Q.k) ∘ₗ (TensorProduct.assoc K V W Y).toLinearMap) fun v w y => ?_) x
    simp

theorem con_pick {X : Type*} [AddCommGroup X] [Module K X] {φ : W →ₗ[K] K} {g : ℕ → W} {m M : ℕ} (hm : m < M)
    (h : ∀ n, φ (g n) = if n = m then 1 else 0) (f : ℕ → X) : con X φ (∑ l ∈ range M, f l ⊗ₜ[K] g l) = f m := by
  rw [map_sum, sum_eq_single m]
  · rw [con_tmul, h, if_pos rfl, one_smul]
  · intro l _ hl; rw [con_tmul, h, if_neg hl, zero_smul]
  · intro hm'; exact absurd (mem_range.2 hm) hm'

/-- **`X_{nm}` on a tensor product**: `X_{nm}(v ⊗ w) = ∑_l X_{nl} v ⊗ X_{lm} w`. -/
theorem X_tens (G : Gen q) (n m : ℕ) (v : V) (w : W) {N : ℕ} (hN : ∀ l, N ≤ l → S'.X G l m w = 0) :
    (tens S S').X G n m (v ⊗ₜ w) = ∑ l ∈ range N, S.X G n l v ⊗ₜ[K] S'.X G l m w := by
  obtain ⟨u, φ, h⟩ := exists_ket (K := K) G m
  set Q := irr G m with hQ
  obtain ⟨M₀, hM⟩ := Q.X_nil G 0 u
  have hM : ∀ l, M₀ + m + 1 ≤ l → Q.X G l 0 u = 0 := fun l hl => hM l (by omega)
  set M := M₀ + m + 1
  obtain ⟨N₀, hN₀⟩ := (tens S' Q).X_nil G 0 (w ⊗ₜ u)
  have hN' : ∀ l, N + N₀ ≤ l → (tens S' Q).X G l 0 (w ⊗ₜ u) = 0 := fun l hl => hN₀ l (by omega)
  have h1 := con_assoc φ ((tens (tens S S') Q).X G n 0 ((v ⊗ₜ w) ⊗ₜ u))
  rw [X_assoc, X_tens_zero (tens S S') Q G n _ u hM, con_pick (g := fun l => Q.X G l 0 u) (by omega) h (fun l => (tens S S').X G n l (v ⊗ₜ w)), TensorProduct.assoc_tmul,
    X_tens_zero S (tens S' Q) G n v _ hN', map_sum] at h1
  rw [h1]
  have h2 : ∀ l, TensorProduct.map LinearMap.id (con W φ) (S.X G n l v ⊗ₜ[K] (tens S' Q).X G l 0 (w ⊗ₜ u)) = S.X G n l v ⊗ₜ[K] S'.X G l m w := fun l => by
    rw [map_tmul, X_tens_zero S' Q G l w u hM, con_pick (g := fun l => Q.X G l 0 u) (by omega) h (fun r => S'.X G l r w)]; rfl
  rw [sum_congr rfl fun l _ => h2 l]
  exact (sum_subset (range_mono (by omega)) fun l _ hl => by rw [hN l (by simpa using hl), tmul_zero]).symm

/-! ### The table for two-dimensional and trivial constituents -/

section Table
variable {S} (G : Gen q)

theorem kap_one : kap q 1 = (q : K) - ((q⁻¹ : Kˣ) : K) := by simp [kap, qFac, qInt]

theorem k_pow_apply {b : ℤ} {u : V} (hu : u ∈ S.W b) (s : ℕ) : (S.k ^ s) u = pz q (b * s) • u := by
  induction s with
  | zero => simp
  | succ s ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, S.k_apply hu, smul_smul, ← pz_add]; congr 2; push_cast; ring

include G

/-- `Z_{nl}` on a vector `u` of weight `b` that `x` kills. -/
theorem Z_high {b : ℤ} {u : V} (hu : u ∈ S.W b) (hx : S.x0 u = 0) (n l : ℕ) :
    S.Z n l u = if l ≤ n then pz q (b * l - ((n - l : ℕ) : ℤ) * l) • dp q S.y0 (n - l) u else 0 := by
  have hk := k_pow_apply hu
  have h0 : ∀ j ≠ 0, (S.x0 ^ j) u = 0 := fun j hj => by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hj
    rw [pow_succ, Module.End.mul_apply, hx, map_zero]
  rw [Z, LinearMap.sum_apply]
  split_ifs with h
  · rw [sum_eq_single_of_mem l (mem_range.2 (by omega)) fun s _ hs => ?_]
    · rw [if_pos le_rfl, Nat.sub_self, pow_zero, mul_one, kap_zero, Ring.mul_inverse_cancel _ (isUnit_qFac G.int l), one_mul, mul_one,
        LinearMap.smul_apply, Module.End.mul_apply, hk, map_smul, smul_smul, ← pz_add]
      congr 2; ring
    · split_ifs with h1
      · rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, h0 _ (by omega), map_zero, map_zero, smul_zero]
      · rfl
  · refine sum_eq_zero fun s hs => ?_
    have := mem_range.1 hs
    rw [if_pos (by omega), LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, h0 _ (by omega), map_zero, map_zero, smul_zero]

theorem dp_apply_zero_of {f : Module.End K V} {u : V} (h : f u = 0) (n : ℕ) : dp q f n u = if n = 0 then u else 0 := by
  split_ifs with hn
  · subst hn; simp
  · exact dp_apply_one G h hn

/-- On a vector of weight `0` killed by `E` and `F` the matrix `X` is the identity. -/
theorem X_trivial {v : V} (hk : v ∈ S.W 0) (hE : S.E v = 0) (hF : S.F v = 0) (n m : ℕ) : S.X G n m v = if n = m then v else 0 := by
  have hT : S.T G v = v := by
    have := S.T_low G (a := 0) (by simpa using hk) hF
    rwa [dp_zero] at this
  rw [X, Module.End.mul_apply, hT, Z_high G hk (by rw [S.x0_apply hk, hE, smul_zero])]
  have hy : S.y0 v = 0 := by rw [S.y0_apply hk, hF, smul_zero]
  simp only [dp_apply_zero_of G hy]
  split_ifs with h1 h2 h3 h3 h3 <;> first | omega | rfl | skip
  · subst h3; simp
  · rw [smul_zero]

variable {p : V} (hp : p ∈ S.W 1) (hE : S.E p = 0) (hF : S.F (S.F p) = 0)
include hp hE

theorem E_F_one : S.E (S.F p) = p := by
  rw [S.E_F G hp, hE, map_zero, zero_add]; simp [qIntZ]

omit hE G in
theorem y0_one : S.y0 p = S.F p := by rw [S.y0_apply hp]; simp [pz]

theorem T_one : S.T G p = -(q : K) • S.F p := by
  rw [S.T_high G (n := 1) (by simpa using hp) hE]; simp [dp, qFac, qInt]

include hF

omit hE G in
theorem y0_two : S.y0 (S.F p) = 0 := by rw [S.y0_apply (S.F_mem hp), hF, smul_zero]

theorem T_F_one : S.T G (S.F p) = p := by
  rw [S.T_low G (a := 1) (by simpa using S.F_mem hp) hF]
  simp [dp, qFac, qInt, E_F_one G hp hE]

omit hE in
theorem dp_y0_one (j : ℕ) : dp q S.y0 j p = if j = 0 then p else if j = 1 then S.F p else 0 := by
  rcases j with _ | _ | j
  · simp
  · simp [dp, qFac, qInt, y0_one hp]
  · rw [if_neg (by omega), if_neg (by omega)]
    refine dp_apply_eq_zero G (n := 2) ?_ (by omega)
    rw [dp, LinearMap.smul_apply, pow_two, Module.End.mul_apply, y0_one hp, y0_two hp hF, smul_zero]

/-- **The low vector of a doublet**: `X_{nm} (F p)` is `q^m p` for `n = m`, `F p` for `n = m + 1`, else `0`. So the coefficient of `p` acts
by `k|m⟩ = q^m|m⟩` and that of `F p` by `a⁺|m⟩ = |m + 1⟩`. -/
theorem X_low (n m : ℕ) : S.X G n m (S.F p) = if n = m then pz q m • p else if n = m + 1 then S.F p else 0 := by
  rw [X, Module.End.mul_apply, T_F_one G hp hE hF, Z_high G hp (by rw [S.x0_apply hp, hE, smul_zero]), dp_y0_one G hp hF]
  by_cases h1 : n = m
  · subst h1; simp
  by_cases h2 : n = m + 1
  · subst h2; simp [pz]
  rw [if_neg h1, if_neg h2]
  split_ifs <;> first | omega | rfl | simp

/-- **The high vector of a doublet**: `X_{nm} p` is `−q·q^m F p` for `n = m`, `(1 − q^{2m}) p` for `m = n + 1`, else `0`. So the coefficient of
`F p` acts by `−q k` and that of `p` by `a⁻|m⟩ = (1 − q^{2m})|m − 1⟩`. -/
theorem X_high (n m : ℕ) : S.X G n m p = if n = m then -(pz q (m + 1)) • S.F p else if m = n + 1 then (1 - pz q (2 * m)) • p else 0 := by
  have hp' : S.F p ∈ S.W (-1) := by simpa using S.F_mem hp
  have hx : S.x0 (S.F p) = p := by rw [S.x0_apply hp', E_F_one G hp hE]; simp
  have hx' : S.x0 p = 0 := by rw [S.x0_apply hp, hE, smul_zero]
  have hκ : kap q 1 * qInt q m = pz q m - pz q (-m) := by
    rw [kap_one, ← qIntZ_natCast, sub_mul_qIntZ]; rfl
  have hZ : S.Z n m (S.F p) = if n = m then pz q m • S.F p else if m = n + 1 then (pz q (2 * m - 1) - pz q (-1)) • p else 0 := by
    have ht : ∀ s ∈ range (n + 1), (if s ≤ m then
        (pz q (-(((n - s : ℕ) : ℤ) * s)) * (kap q (m - s) * (qFac q m * Ring.inverse (qFac q s)))) • (dp q S.y0 (n - s) * (S.k ^ s * S.x0 ^ (m - s))) else 0) (S.F p) =
        (if s = m then (if n = m then pz q (-m) • S.F p else 0) else 0) + if s + 1 = m then
          ((if n = m then (pz q m - pz q (-m)) • S.F p else 0) + if m = n + 1 then ((pz q m - pz q (-m)) * pz q n) • p else 0) else 0 := by
      intro s hs
      have hs := mem_range.1 hs
      by_cases h1 : s = m
      · subst h1
        rw [if_pos le_rfl, if_pos rfl, if_neg (show ¬s + 1 = s by omega), add_zero, Nat.sub_self, pow_zero, mul_one, kap_zero, Ring.mul_inverse_cancel _ (isUnit_qFac G.int _),
          LinearMap.smul_apply, Module.End.mul_apply, k_pow_apply hp', map_smul, dp_apply_zero_of G (y0_two hp hF)]
        by_cases h2 : n = s
        · subst h2; simp [pz]
        · rw [if_neg (by omega), if_neg h2, smul_zero, smul_zero]
      by_cases h2 : s + 1 = m
      · subst h2
        rw [if_pos (by omega), if_neg h1, if_pos rfl, zero_add, LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, Nat.add_sub_cancel_left, pow_one, hx,
          k_pow_apply hp, map_smul, dp_y0_one G hp hF, smul_smul]
        have h3 : kap q 1 * (qFac q (s + 1) * Ring.inverse (qFac q s)) = pz q ((s + 1 : ℕ) : ℤ) - pz q (-((s + 1 : ℕ) : ℤ)) := by
          rw [← hκ, qFac, mul_assoc, Ring.mul_inverse_cancel _ (isUnit_qFac G.int _), mul_one]
        rw [h3]
        by_cases h4 : n = s
        · subst h4
          rw [if_pos (by omega), if_neg (by omega), if_pos rfl, zero_add]; simp [pz]
        by_cases h5 : n = s + 1
        · subst h5
          rw [if_neg (by omega), if_pos (by omega), if_pos rfl, if_neg (by omega), add_zero]
          congr 1
          rw [mul_right_comm, ← pz_add]
          simp [pz]
        · rw [if_neg (by omega), if_neg (by omega), if_neg h5, if_neg (by omega), smul_zero, add_zero]
      · rw [if_neg h1, if_neg h2, add_zero]
        split_ifs with h3
        · obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le (show 2 ≤ m - s by omega)
          rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, hj, add_comm 2 j, pow_add, Module.End.mul_apply, pow_two, Module.End.mul_apply, hx, hx']
          simp
        · rfl
    rw [Z, LinearMap.sum_apply, sum_congr rfl ht, sum_add_distrib, sum_ite_eq']
    rcases m with _ | m
    · rw [sum_eq_zero fun s _ => if_neg (by omega), if_neg (show ¬(0 = n + 1) by omega)]
      by_cases h : n = 0
      · subst h; simp
      · simp [h]
    · simp only [Nat.add_right_cancel_iff, sum_ite_eq', mem_range]
      by_cases h1 : n = m + 1
      · subst h1; simp only [if_true, if_pos (show m + 1 < m + 1 + 1 by omega), if_pos (show m < m + 1 + 1 by omega), if_neg (show ¬m = m + 1 by omega)]
        module
      by_cases h2 : m = n
      · subst h2
        simp only [if_true, if_neg h1, lt_irrefl, if_false, if_pos (Nat.lt_succ_self m), zero_add]
        congr 1
        rw [sub_mul, ← pz_add, ← pz_add]; congr 2 <;> push_cast <;> ring
      · simp only [if_neg h1, if_neg h2, ite_self, add_zero]
  rw [X, Module.End.mul_apply, T_one G hp hE, map_smul, hZ]
  split_ifs
  · rw [smul_smul, ← pz_one, neg_mul, ← pz_add, add_comm]
  · rw [smul_smul, ← pz_one, neg_mul, mul_sub, ← pz_add, ← pz_add]
    congr 1
    rw [show (1 : ℤ) + (2 * m - 1) = 2 * m by ring]; simp
  · rw [smul_zero]
end Table

end IntSl2

end MathlibExt.QuantumCoordinate
