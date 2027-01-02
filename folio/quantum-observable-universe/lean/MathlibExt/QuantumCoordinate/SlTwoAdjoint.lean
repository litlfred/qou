import MathlibExt.QuantumCoordinate.SlTwoTensor

/-!
# `T` and the adjoint action

* `irr`: the irreducible module of quantum `sl₂` of dimension `a + 1`, on the free module with basis `0, …, a`;
* `T_adE`: if an operator `X` on an integrable module has weight `−a`, commutes with `F`, and its `(a + 1)`-st adjoint power under `E` is zero, then
  `T X = X' T`, where `X'` is the `a`-th divided adjoint power of `X`; `T_adF`: the same with `E` and `F` exchanged.

*Idea.* `X` gives a map of modules from `irr a ⊗ V` to `V`. `T` commutes with this map, and `T = Θ (T ⊗ T)` on the tensor product (`T_tens`). On the
lowest vector of `irr a` the operator `Θ` is the identity.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 37.1.2, 37.2
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.QWt QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct

variable {K : Type*} [CommRing K] {q : Kˣ}

/-! ### The irreducible module of dimension `a + 1` -/

section Irreducible

variable (K) in
/-- The basis vector `p_k`, zero for `k > a`. -/
noncomputable def pv (a k : ℕ) : Fin (a + 1) →₀ K := if h : k < a + 1 then Finsupp.single ⟨k, h⟩ 1 else 0

theorem pv_zero_of {a k : ℕ} (h : a < k) : pv K a k = 0 := dif_neg (by omega)

theorem pv_fin {a : ℕ} (i : Fin (a + 1)) : pv K a i = Finsupp.single i 1 := dif_pos i.2

/-- The linear map with given values on the basis. -/
noncomputable def pmap {X : Type*} [AddCommGroup X] [Module K X] (a : ℕ) (f : ℕ → X) : (Fin (a + 1) →₀ K) →ₗ[K] X :=
  Finsupp.linearCombination K fun i : Fin (a + 1) => f i

theorem pmap_pv {X : Type*} [AddCommGroup X] [Module K X] {a : ℕ} {f : ℕ → X} {k : ℕ} (h : k ≤ a) : pmap (K := K) a f (pv K a k) = f k := by
  rw [pv, dif_pos (by omega), pmap, Finsupp.linearCombination_single, one_smul]

/-- The same for all `k`, when `f` vanishes beyond `a`. -/
theorem pmap_pv' {X : Type*} [AddCommGroup X] [Module K X] {a : ℕ} {f : ℕ → X} (h0 : f (a + 1) = 0) {k : ℕ} (h : k ≤ a + 1) :
    pmap (K := K) a f (pv K a k) = f k := by
  rcases h.eq_or_lt with rfl | h
  · rw [pv_zero_of (by omega), map_zero, h0]
  · exact pmap_pv (by omega)

theorem pv_ext {X : Type*} [AddCommGroup X] [Module K X] {a : ℕ} {f g : (Fin (a + 1) →₀ K) →ₗ[K] X}
    (h : ∀ k ≤ a, f (pv K a k) = g (pv K a k)) : f = g :=
  Finsupp.lhom_ext' fun i => LinearMap.ext_ring (by simpa [pv_fin] using h i (by omega))

/-- `[k][a+1−k]`. -/
def cc (q : Kˣ) (a k : ℕ) : K := qIntZ q k * qIntZ q (a + 1 - k)

theorem cc_zero (q : Kˣ) (a : ℕ) : cc q a 0 = 0 := by simp [cc, qIntZ]

theorem cc_top (q : Kˣ) (a : ℕ) : cc q a (a + 1) = 0 := by simp [cc, qIntZ]

theorem cc_succ (G : Gen q) (a k : ℕ) : cc q a (k + 1) = cc q a k + qIntZ q (a - 2 * k) := by
  refine (G.sub.mul G.sub).mul_left_cancel ?_
  have e : ∀ n : ℤ, ((q : K) - ((q⁻¹ : Kˣ) : K)) * qIntZ q n = pz q n - pz q (-n) := fun n => sub_mul_qIntZ q n
  have e1 := e (k + 1 : ℕ); have e2 := e (a + 1 - (k + 1 : ℕ)); have e3 := e k; have e4 := e (a + 1 - k); have e5 := e (a - 2 * k)
  have h1 : ∀ m n : ℤ, (pz q m - pz q (-m)) * (pz q n - pz q (-n)) = pz q (m + n) - pz q (m - n) - pz q (n - m) + pz q (-m - n) := by
    intro m n; simp only [sub_eq_add_neg, pz_add]; ring
  have e6 : (q : K) - ((q⁻¹ : Kˣ) : K) = pz q 1 - pz q (-1) := by rw [pz_one, pz_neg_one]
  calc _ = (((q : K) - ((q⁻¹ : Kˣ) : K)) * qIntZ q (k + 1 : ℕ)) * (((q : K) - ((q⁻¹ : Kˣ) : K)) * qIntZ q (a + 1 - (k + 1 : ℕ))) := by rw [cc]; ring
    _ = (((q : K) - ((q⁻¹ : Kˣ) : K)) * qIntZ q k) * (((q : K) - ((q⁻¹ : Kˣ) : K)) * qIntZ q (a + 1 - k)) +
        ((q : K) - ((q⁻¹ : Kˣ) : K)) * (((q : K) - ((q⁻¹ : Kˣ) : K)) * qIntZ q (a - 2 * k)) := by
          rw [e1, e2, e3, e4, e5, e6, h1, h1, h1]
          push_cast
          rw [show ((k : ℤ) + 1 + (a + 1 - (k + 1))) = a + 1 by ring, show ((k : ℤ) + 1 - (a + 1 - (k + 1))) = 2 * k + 1 - a by ring,
            show ((a : ℤ) + 1 - (k + 1) - (k + 1)) = a - 2 * k - 1 by ring, show (-((k : ℤ) + 1) - (a + 1 - (k + 1))) = -a - 1 by ring,
            show ((k : ℤ) + (a + 1 - k)) = a + 1 by ring, show ((k : ℤ) - (a + 1 - k)) = 2 * k - a - 1 by ring,
            show ((a : ℤ) + 1 - k - k) = a - 2 * k + 1 by ring, show (-(k : ℤ) - (a + 1 - k)) = -a - 1 by ring,
            show (1 + ((a : ℤ) - 2 * k)) = a - 2 * k + 1 by ring, show (1 - ((a : ℤ) - 2 * k)) = 2 * k + 1 - a by ring,
            show (-1 - ((a : ℤ) - 2 * k)) = 2 * k - a - 1 by ring]
          ring
    _ = _ := by rw [cc]; ring

/-- The irreducible module: `E p_k = p_{k+1}`, `F p_k = [k][a+1−k] p_{k−1}`, `K p_k = q^{2k−a} p_k`. -/
noncomputable def irr (G : Gen q) (a : ℕ) : IntSl2 q (Fin (a + 1) →₀ K) where
  E := pmap a fun k => pv K a (k + 1)
  F := pmap a fun k => cc q a k • pv K a (k - 1)
  k := pmap a fun k => pz q (2 * k - a) • pv K a k
  l := pmap a fun k => pz q (-(2 * k - a)) • pv K a k
  kl := pv_ext fun k hk => by
    rw [Module.End.mul_apply, pmap_pv hk, map_smul, pmap_pv hk, smul_smul, pz_neg_mul, one_smul]; rfl
  lk := pv_ext fun k hk => by
    rw [Module.End.mul_apply, pmap_pv hk, map_smul, pmap_pv hk, smul_smul, pz_mul_neg, one_smul]; rfl
  kE := pv_ext fun k hk => by
    rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, pmap_pv hk, pmap_pv hk, map_smul, pmap_pv hk,
      pmap_pv' (by rw [pv_zero_of (by omega), smul_zero]) (by omega), smul_smul, ← pz_add]
    congr 2; push_cast; ring
  kF := pv_ext fun k hk => by
    rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, pmap_pv hk, pmap_pv hk, map_smul, map_smul, pmap_pv hk,
      pmap_pv (by omega), smul_smul, smul_smul, smul_smul]
    rcases k with _ | k
    · simp [cc_zero]
    · rw [← pz_add, mul_comm, Nat.add_sub_cancel]; congr 3; push_cast; ring
  EF := pv_ext fun k hk => by
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply]
    rw [pmap_pv hk, pmap_pv hk, pmap_pv hk, pmap_pv hk, map_smul, pmap_pv (by omega),
      pmap_pv' (f := fun k => cc q a k • pv K a (k - 1)) (by simp only [cc_top, zero_smul]) (by omega : k + 1 ≤ a + 1), ← sub_smul]
    have h1 : cc q a k • pv K a (k - 1 + 1) = cc q a k • pv K a k := by
      rcases k with _ | k
      · simp [cc_zero]
      · rfl
    rw [h1, Nat.add_sub_cancel, ← sub_smul, smul_smul, cc_succ G, sub_add_cancel_left, mul_neg, sub_mul_qIntZ]
    congr 1
    rw [show 2 * (k : ℤ) - a = -(a - 2 * k) by ring, neg_neg, neg_sub]; rfl
  span x := by
    induction x using Finsupp.induction_linear with
    | zero => exact zero_mem _
    | add x y hx hy => exact add_mem hx hy
    | single i c =>
      refine Submodule.mem_iSup_of_mem (2 * (i : ℕ) - a) ?_
      rw [show Finsupp.single i c = c • pv K a i by rw [pv_fin, Finsupp.smul_single, smul_eq_mul, mul_one]]
      exact Submodule.smul_mem _ _ (Module.End.mem_eigenspace_iff.2 (pmap_pv (by omega)))
  nilE x := by
    have h : ∀ n k, k ≤ a → ((pmap a fun k => pv K a (k + 1) : Module.End K (Fin (a + 1) →₀ K)) ^ n) (pv K a k) = pv K a (k + n) := by
      intro n
      induction n with
      | zero => intro k _; rfl
      | succ n ih =>
        intro k hk
        rw [pow_succ', Module.End.mul_apply, ih k hk]
        rcases Nat.lt_or_ge a (k + n) with h | h
        · rw [pv_zero_of h, map_zero, pv_zero_of (by omega)]
        · rw [pmap_pv h]; rfl
    refine ⟨a + 1, ?_⟩
    rw [show ((pmap a fun k => pv K a (k + 1) : Module.End K (Fin (a + 1) →₀ K)) ^ (a + 1)) = 0 from pv_ext fun k hk => by
      rw [h _ _ hk, pv_zero_of (by omega)]; rfl]; rfl
  nilF x := by
    have h : ∀ n k, k ≤ a → k < n → ((pmap a fun k => cc q a k • pv K a (k - 1) : Module.End K (Fin (a + 1) →₀ K)) ^ n) (pv K a k) = 0 := by
      intro n
      induction n with
      | zero => intro k _ h; omega
      | succ n ih =>
        intro k hk hn
        rw [pow_succ, Module.End.mul_apply, pmap_pv hk, map_smul]
        rcases k with _ | k
        · rw [cc_zero, zero_smul]
        · rw [ih _ (by omega) (by omega), smul_zero]
    refine ⟨a + 1, ?_⟩
    rw [show ((pmap a fun k => cc q a k • pv K a (k - 1) : Module.End K (Fin (a + 1) →₀ K)) ^ (a + 1)) = 0 from pv_ext fun k hk => by
      rw [h _ _ hk (by omega)]; rfl]; rfl

variable (G : Gen q) {a k : ℕ}

theorem irr_E (h : k ≤ a) : (irr G a).E (pv K a k) = pv K a (k + 1) := by dsimp [irr]; exact pmap_pv h
theorem irr_F (h : k ≤ a) : (irr G a).F (pv K a k) = cc q a k • pv K a (k - 1) := by dsimp [irr]; exact pmap_pv h
theorem irr_k (h : k ≤ a) : (irr G a).k (pv K a k) = pz q (2 * k - a) • pv K a k := by dsimp [irr]; exact pmap_pv h
theorem irr_l (h : k ≤ a) : (irr G a).l (pv K a k) = pz q (-(2 * k - a)) • pv K a k := by dsimp [irr]; exact pmap_pv h

theorem irr_E_pow (n : ℕ) : ((irr G a).E ^ n) (pv K a 0) = pv K a n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih]
    rcases Nat.lt_or_ge a n with h | h
    · rw [pv_zero_of h, map_zero, pv_zero_of (by omega)]
    · exact irr_E G h

theorem irr_T_low : (irr G a).T G (pv K a 0) = Ring.inverse (qFac q a) • pv K a a := by
  have h1 : pv K a 0 ∈ (irr G a).W (-a) := by rw [IntSl2.mem_W, irr_k G (Nat.zero_le _)]; simp
  rw [IntSl2.T_low _ G h1 (by rw [irr_F G (Nat.zero_le _), cc_zero, zero_smul]), dp, LinearMap.smul_apply, irr_E_pow]

end Irreducible

/-! ### `T` and operators in an adjoint string -/

namespace IntSl2

variable {V : Type*} [AddCommGroup V] [Module K V] (S : IntSl2 q V)

/-- `X_0 = X`, `X_{k+1} = E X_k − q^{2k−a} X_k E`. -/
def adE (a : ℕ) (X : Module.End K V) : ℕ → Module.End K V
  | 0 => X
  | k + 1 => S.E * adE a X k - pz q (2 * k - a) • (adE a X k * S.E)

theorem adE_k {a : ℕ} {X : Module.End K V} (hk : S.k * X = pz q (-a) • (X * S.k)) (k : ℕ) :
    S.k * S.adE a X k = pz q (2 * k - a) • (S.adE a X k * S.k) := by
  induction k with
  | zero => simpa [adE] using hk
  | succ k ih =>
    simp only [adE, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc]
    rw [← mul_assoc, S.kE, ← mul_assoc S.k, ih, smul_mul_assoc, smul_mul_assoc, mul_assoc S.E, ih, mul_assoc _ S.k, S.kE]
    simp only [mul_smul_comm, smul_sub, smul_smul, ← pz_add, mul_assoc]
    congr 2 <;> · congr 1; push_cast; ring

/-- `X_k` commutes with `K⁻¹` up to a scalar. -/
theorem adE_l {c : ℤ} {X : Module.End K V} (hk : S.k * X = pz q c • (X * S.k)) : S.l * X = pz q (-c) • (X * S.l) := by
  have h1 : S.l * (S.k * X) * S.l = X * S.l := by rw [← mul_assoc, S.lk, one_mul]
  rw [hk, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, S.kl, mul_one] at h1
  rw [← h1, smul_smul, pz_neg_mul, one_smul]

theorem l_E' : S.l * S.E = pz q (-2) • (S.E * S.l) := S.adE_l S.kE

theorem adE_F (G : Gen q) {a : ℕ} {X : Module.End K V} (hk : S.k * X = pz q (-a) • (X * S.k)) (hF : S.F * X = X * S.F) (k : ℕ) :
    S.F * S.adE a X k = S.adE a X k * S.F + cc q a k • (S.adE a X (k - 1) * S.l) := by
  induction k with
  | zero => simpa [adE, cc_zero] using hF
  | succ k ih =>
    refine G.sub.smul_left_cancel.1 ?_
    have hK := S.adE_k hk k
    have hL := S.adE_l hK
    have e1 : S.adE a X (k + 1) = S.E * S.adE a X k - pz q (2 * k - a) • (S.adE a X k * S.E) := rfl
    have e2 : cc q a k • (S.E * (S.adE a X (k - 1) * S.l)) - pz q (2 * k - a) • cc q a k • (S.adE a X (k - 1) * S.l * S.E) =
        cc q a k • (S.adE a X k * S.l) := by
      rcases k with _ | k
      · simp [cc_zero]
      · rw [Nat.add_sub_cancel, mul_assoc _ S.l S.E, S.l_E', adE, sub_mul, mul_smul_comm, smul_comm _ (cc q a (k + 1)), smul_smul (pz q _) (pz q _),
          ← pz_add, smul_sub, smul_mul_assoc, mul_assoc, mul_assoc]
        congr 4; push_cast; ring
    have hEF := S.EF
    have h1 := congrArg (· * S.adE a X k) hEF
    have h2 := congrArg (S.adE a X k * ·) hEF
    have h3 := congrArg (S.E * ·) ih
    have h4 := congrArg (· * S.E) ih
    simp only [sub_mul, mul_sub, mul_add, add_mul, smul_mul_assoc, mul_smul_comm] at h1 h2 h3 h4
    rw [hK, hL] at h1
    have e3 := sub_mul_qIntZ q ((a : ℤ) - 2 * k)
    change _ = pz q _ - pz q _ at e3
    rw [show -((a : ℤ) - 2 * k) = 2 * k - a by ring] at e3
    rw [show -(2 * (k : ℤ) - a) = a - 2 * k by ring] at h1
    rw [cc_succ G, Nat.add_sub_cancel, add_smul, smul_add, smul_add, smul_smul _ (qIntZ q _), e3, e1]
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc] at *
    linear_combination (norm := module) ((q : K) - ((q⁻¹ : Kˣ) : K)) • h3 - h1 + pz q (2 * k - a) • h2 -
      (((q : K) - ((q⁻¹ : Kˣ) : K)) * pz q (2 * k - a)) • h4 + ((q : K) - ((q⁻¹ : Kˣ) : K)) • e2

/-- `Θ (u ⊗ w) = u ⊗ w` if `E u = 0`. -/
theorem Th_of_E {W : Type*} [AddCommGroup W] [Module K W] (S' : IntSl2 q W) {u : V} (h : S.E u = 0) (w : W) : Th S S' (u ⊗ₜ w) = u ⊗ₜ w := by
  obtain ⟨N, hN⟩ := S'.y0_nil w
  rw [Th_tmul S S' (N := N + 1) (fun j hj => hN j (by omega)), sum_eq_single 0, kap_zero, one_smul]
  · rfl
  · intro j _ hj
    obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hj
    rw [Nat.succ_eq_add_one, pow_succ, Module.End.mul_apply, x0, LinearMap.smul_apply, Module.End.mul_apply, h, map_zero, smul_zero,
      map_zero, zero_tmul, smul_zero]
  · intro h; simp at h

/-- `Θ (u ⊗ w) = u ⊗ w` if `F w = 0`. -/
theorem Th_of_F {W : Type*} [AddCommGroup W] [Module K W] (S' : IntSl2 q W) (u : V) {w : W} (h : S'.F w = 0) : Th S S' (u ⊗ₜ w) = u ⊗ₜ w := by
  rw [Th_tmul S S' (N := 1), sum_range_one, kap_zero, one_smul]
  · rfl
  · intro j hj
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hj
    rw [pow_succ, Module.End.mul_apply, y0, LinearMap.smul_apply, Module.End.mul_apply, h, map_zero, smul_zero, map_zero]

theorem adE_zero_of {a : ℕ} {X : Module.End K V} {n : ℕ} (h : S.adE a X n = 0) : S.adE a X (n + 1) = 0 := by
  rw [adE, h, mul_zero, zero_mul, smul_zero, sub_zero]

/-- **`T` and a lowest weight vector of an adjoint string**: if `X` has weight `−a`, commutes with `F`, and `X_{a+1} = 0`,
then `T X = (1/[a]!) X_a T`. -/
theorem T_adE (G : Gen q) {a : ℕ} {X : Module.End K V} (hk : S.k * X = pz q (-a) • (X * S.k)) (hF : S.F * X = X * S.F)
    (h0 : S.adE a X (a + 1) = 0) (v : V) : S.T G (X v) = Ring.inverse (qFac q a) • S.adE a X a (S.T G v) := by
  set μ : (Fin (a + 1) →₀ K) ⊗[K] V →ₗ[K] V := TensorProduct.lift (pmap a (S.adE a X)) with hμ
  have m : ∀ k ≤ a, ∀ v, μ (pv K a k ⊗ₜ v) = S.adE a X k v := fun k hk' v => by rw [hμ, TensorProduct.lift.tmul, pmap_pv hk']
  have m' : ∀ k ≤ a + 1, ∀ v, μ (pv K a k ⊗ₜ v) = S.adE a X k v := fun k hk' v => by rw [hμ, TensorProduct.lift.tmul, pmap_pv' h0 hk']
  have ext : ∀ f g : (Fin (a + 1) →₀ K) ⊗[K] V →ₗ[K] V, (∀ k ≤ a, ∀ v, f (pv K a k ⊗ₜ v) = g (pv K a k ⊗ₜ v)) → ∀ x, f x = g x :=
    fun f g h x => LinearMap.congr_fun (TensorProduct.ext (pv_ext fun k hk' => LinearMap.ext fun v => h k hk' v)) x
  have hE := ext (μ ∘ₗ ((irr G a).tens S).E) (S.E ∘ₗ μ) fun k hk' v => by
    change μ ((irr G a).E (pv K a k) ⊗ₜ v + (irr G a).k (pv K a k) ⊗ₜ S.E v) = S.E (μ _)
    rw [irr_E G hk', irr_k G hk', map_add, ← smul_tmul', map_smul, m k hk', m k hk', m' _ (by omega), adE]
    simp
  have hF' := ext (μ ∘ₗ ((irr G a).tens S).F) (S.F ∘ₗ μ) fun k hk' v => by
    change μ ((irr G a).F (pv K a k) ⊗ₜ S.l v + pv K a k ⊗ₜ S.F v) = S.F (μ _)
    rw [irr_F G hk', map_add, ← smul_tmul', map_smul, m k hk', m k hk', m _ (by omega)]
    have := LinearMap.congr_fun (S.adE_F G hk hF k) v
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply] at this
    rw [this, add_comm]
  have hk' := ext (μ ∘ₗ ((irr G a).tens S).k) (S.k ∘ₗ μ) fun k hk' v => by
    change μ ((irr G a).k (pv K a k) ⊗ₜ S.k v) = S.k (μ _)
    rw [irr_k G hk', ← smul_tmul', map_smul, m k hk', m k hk']
    exact (LinearMap.congr_fun (S.adE_k hk k) v).symm
  have h1 := ((irr G a).tens S).T_natural G S μ hE hF' hk' (pv K a 0 ⊗ₜ v)
  rw [T_tens, tT_tmul, irr_T_low, ← smul_tmul', map_smul, map_smul, m 0 (by omega)] at h1
  rw [show X v = S.adE a X 0 v from rfl, ← h1]
  rw [Th_of_E _ _ (by rw [irr_E G le_rfl, pv_zero_of (by omega)]), m a le_rfl]

/-- `T` and the operator `T` for the exchanged structure differ by the scalar `(−q)^n` on weight `n`. -/
theorem T_swap (G : Gen q) {n : ℤ} {x : V} (hx : x ∈ S.W n) : S.T G x = (((-q) ^ n : Kˣ) : K) • S.swap.T G x := by
  have qBinom_top : ∀ n : ℕ, qBinom q n n = 1 := fun n => by rw [qBinom_symm q n n 0 (by omega), qBinom_zero]
  refine S.ind_string_wt (P := fun x => S.T G x = (((-q) ^ n : Kˣ) : K) • S.swap.T G x) G hx (by simp) (fun x y hx hy => by rw [map_add, map_add, hx, hy, smul_add]) fun k M p hn hp h => ?_
  have h1 := S.dp_E_dp_F G h M k 0 (by rwa [Nat.zero_add, add_comm k])
  rw [zero_add, qBinom_top, one_smul] at h1
  have h2 := S.dp_E_dp_F G h k M 0 (by rwa [Nat.zero_add])
  rw [zero_add, qBinom_top, one_smul] at h2
  set l := dp q S.F (M + k) p with hl
  have hlw : l ∈ S.W (-((k + M : ℕ) : ℤ)) := by
    have := S.dp_F_mem hp (M + k); rwa [show ((M + k : ℕ) : ℤ) - 2 * ((M + k : ℕ) : ℤ) = -((k + M : ℕ) : ℤ) by push_cast; ring] at this
  have h3 := S.swap.T_string G (p := l) (by
    change S.F l = 0
    rw [hl, S.F_dp G, S.dp_F_eq_zero G hp h (by push_cast; omega), smul_zero]) M k (by simpa using S.mem_swap hlw)
  change S.swap.T G (dp q S.E M l) = _ • dp q S.E k l at h3
  rw [show k + M = M + k by omega, ← hl] at h1
  rw [S.T_string G h k M hp, ← h1, h3, h2, smul_smul]
  congr 1
  rw [← hn]
  have e1 : (((-q) ^ ((M : ℤ) - k) : Kˣ) : K) = (-1) ^ M * (-1) ^ k * pz q (M - k) := by
    rw [show -q = (-1 : Kˣ) * q by simp, mul_zpow, Units.val_mul, zpow_sub, zpow_natCast, zpow_natCast, pz]
    congr 1
  have e2 : ((-1 : K) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; simp
  have e3 : pz q (M - k) * (q : K) ^ (k * (M + 1)) = (q : K) ^ (M * (k + 1)) := by
    rw [← pz_nat, ← pz_nat, ← pz_add]; congr 1; push_cast; ring
  rw [e1]
  linear_combination (-(-1 : K) ^ M * (q : K) ^ (M * (k + 1))) * e2 - (-1) ^ M * (-1) ^ k * (-1) ^ k * e3

/-- `X_0 = X`, `X_{k+1} = F X_k − q^{2k−a} X_k F`. -/
def adF (a : ℕ) (X : Module.End K V) : ℕ → Module.End K V := S.swap.adE a X

/-- **`T` and a highest weight vector of an adjoint string**: if `X` has weight `a`, commutes with `E`, and `X_{a+1} = 0`,
then `T X = ((−q)^a/[a]!) X_a T`. -/
theorem T_adF (G : Gen q) {a : ℕ} {X : Module.End K V} (hk : S.k * X = pz q a • (X * S.k)) (hE : S.E * X = X * S.E)
    (h0 : S.adF a X (a + 1) = 0) (v : V) :
    S.T G (X v) = ((-(q : K)) ^ a * Ring.inverse (qFac q a)) • S.adF a X a (S.T G v) := by
  refine ind (S := S) v (by simp) (fun x y hx hy => by simp only [map_add, hx, hy, smul_add]) fun n v hv => ?_
  have h1 : X v ∈ S.W (n + a) := by
    have := LinearMap.congr_fun hk v
    simp only [Module.End.mul_apply, LinearMap.smul_apply, S.k_apply hv, map_smul, smul_smul, ← pz_add] at this
    rw [mem_W, this, add_comm]
  have h2 := S.swap.T_adE G (S.adE_l hk) hE h0 v
  rw [S.T_swap G h1, h2, S.T_swap G hv, map_smul, smul_smul, smul_smul, zpow_add, Units.val_mul, zpow_natCast, Units.val_pow_eq_pow_val,
    Units.val_neg]
  congr 1; ring

/-- `T` and an operator `φ` with `φ E = c E φ`, `φ F = c⁻¹ F φ`, `φ K = K φ`: `φ T = c^{−n} T φ` on weight `n`. -/
theorem T_twist (G : Gen q) {φ : Module.End K V} {c : Kˣ} (hE : ∀ x, φ (S.E x) = (c : K) • S.E (φ x))
    (hF : ∀ x, φ (S.F x) = ((c⁻¹ : Kˣ) : K) • S.F (φ x)) (hk : ∀ x, φ (S.k x) = S.k (φ x)) {n : ℤ} {x : V} (hx : x ∈ S.W n) :
    φ (S.T G x) = pz c (-n) • S.T G (φ x) := by
  have hp : ∀ (f : Module.End K V) (c : K), (∀ x, φ (f x) = c • f (φ x)) → ∀ j x, φ (dp q f j x) = c ^ j • dp q f j (φ x) := by
    intro f c h j x
    have : ∀ j x, φ ((f ^ j) x) = c ^ j • (f ^ j) (φ x) := by
      intro j
      induction j with
      | zero => intro x; simp
      | succ j ih => intro x; rw [pow_succ, Module.End.mul_apply, ih, h, map_smul, smul_smul, pow_succ]; rfl
    rw [dp, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, this, smul_comm]
  have hz : ∀ (m : ℤ) x, φ (S.eZ m x) = pz c m • S.eZ m (φ x) := by
    intro m x
    rcases lt_or_ge m 0 with hm | hm
    · rw [S.eZ_neg hm]; simp
    · obtain ⟨i, rfl⟩ : ∃ i : ℕ, m = i := ⟨_, (Int.toNat_of_nonneg hm).symm⟩
      rw [eZ_nat, hp _ _ hE, pz_nat]
  have hx' : φ x ∈ S.W n := by rw [mem_W, ← hk, S.k_apply hx, map_smul]
  obtain ⟨N, hN⟩ := dp_nil (q := q) S.nilE x
  obtain ⟨N', hN'⟩ := dp_nil (q := q) S.nilE (φ x)
  have h0 : ∀ (y : V) (M : ℕ), (∀ i, M ≤ i → dp q S.E i y = 0) → ∀ j : ℕ, M + n.toNat ≤ j → S.eZ (j - n) y = 0 := by
    intro y M hM j hj
    obtain ⟨i, hi⟩ : ∃ i : ℕ, (j : ℤ) - n = i := ⟨((j : ℤ) - n).toNat, by omega⟩
    rw [hi, eZ_nat, hM i (by omega)]
  rw [S.T_apply G hx (N := N + N' + n.toNat) fun j hj => Or.inl (h0 _ N hN j (by omega)),
    S.T_apply G hx' (N := N + N' + n.toNat) fun j hj => Or.inl (h0 _ N' hN' j (by omega)), map_sum, smul_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [map_smul, hp _ _ hF, hz, map_smul, smul_smul, smul_smul, smul_smul]
  congr 1
  rw [← pz_neg_nat, sub_eq_add_neg, pz_add]
  linear_combination (-(q : K)) ^ j * pz c (-n) * pz_neg_mul c (j : ℤ)

end IntSl2

end MathlibExt.QuantumCoordinate
