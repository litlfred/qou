import MathlibExt.QuantumCoordinate.SlTwo
import Mathlib.LinearAlgebra.TensorProduct.Tower

/-!
# `T` on a tensor product of modules of quantum `sl₂`

With the coproduct `Δ(E) = E ⊗ 1 + K ⊗ E`, `Δ(F) = F ⊗ K⁻¹ + 1 ⊗ F`:

* `tens`: the tensor product of two integrable modules is integrable;
* `Th`: the operator `Θ = ∑_j κ_j x^j ⊗ y^j`, `x = q K⁻¹ E`, `y = q K F`, `κ_j = (q − q⁻¹)^j q^{j(j−1)/2} / [j]!`; the sum is finite on every vector;
* `Th_x`, `Th_y`: how `Θ` moves past `Δ(x)` and `Δ(y)`;
* `T_tens`: **`T = Θ (T ⊗ T)`**.

*Idea.* Both sides satisfy the same relations with `E` and `F`, so the vectors on which they agree form a submodule. A direct computation shows that
they agree on `u ⊗ h` with `F u = 0` and `E h = 0`, and these vectors generate.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 5.3.4
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.QWt QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct

variable {K : Type*} [CommRing K] {q : Kˣ}

section Commutator

variable {A : Type*} [Ring A] [Algebra K A]

/-- `δ (x^{j+1} y − y x^{j+1}) = q^{−j}[j+1] (k x^j − x^j l)` if `δ (xy − yx) = k − l`. -/
theorem comm_pow (q : Kˣ) {δ : K} {x y k l : A} (h : δ • (x * y - y * x) = k - l) (hk : k * x = pz q 2 • (x * k))
    (hl : l * x = pz q (-2) • (x * l)) (j : ℕ) :
    δ • (x ^ (j + 1) * y - y * x ^ (j + 1)) = (pz q (-j) * qInt q (j + 1)) • (k * x ^ j - x ^ j * l) := by
  induction j with
  | zero => simp [h]
  | succ j ih =>
    have hl' : ∀ n : ℕ, l * x ^ n = pz q (-2 * n) • (x ^ n * l) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, hl, mul_smul_comm, smul_smul, ← pz_add, mul_assoc]
        congr 2; push_cast; ring
    have hk' : x * k = pz q (-2) • (k * x) := by rw [hk, smul_smul, pz_neg_mul, one_smul]
    have e1 := congrArg (x * ·) ih
    have e2 := congrArg (· * x ^ (j + 1)) h
    simp only [mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul] at e1 e2
    rw [← mul_assoc x k, hk', hl' (j + 1), ← mul_assoc x (x ^ (j + 1)), ← mul_assoc x (x ^ j), ← pow_succ', ← pow_succ', smul_mul_assoc,
      mul_assoc k x, ← pow_succ'] at *
    have e3 : x * (y * x ^ (j + 1)) = x * y * x ^ (j + 1) := (mul_assoc _ _ _).symm
    have e4 : y * x * x ^ (j + 1) = y * x ^ (j + 1 + 1) := by rw [mul_assoc, ← pow_succ']
    rw [e3] at e1
    rw [e4] at e2
    have c1 : pz q (-((j + 1 : ℕ) : ℤ)) * qInt q (j + 1 + 1) = pz q (-j) * qInt q (j + 1) * pz q (-2) + 1 := by
      have : pz q (-((j + 1 : ℕ) : ℤ)) * (q : K) ^ (j + 1) = 1 := by rw [← pz_nat, pz_neg_mul]
      have h2 : pz q (-((j + 1 : ℕ) : ℤ)) * ((q⁻¹ : Kˣ) : K) = pz q (-j) * pz q (-2) := by
        rw [← pz_neg_one, ← pz_add, ← pz_add]; congr 1; push_cast; ring
      rw [qInt_succ]; linear_combination this + qInt q (j + 1) * h2
    have c2 : pz q (-((j + 1 : ℕ) : ℤ)) * qInt q (j + 1 + 1) = pz q (-j) * qInt q (j + 1) + pz q (-2 * ((j + 1 : ℕ) : ℤ)) := by
      have : pz q (-((j + 1 : ℕ) : ℤ)) * ((q⁻¹ : Kˣ) : K) ^ (j + 1) = pz q (-2 * ((j + 1 : ℕ) : ℤ)) := by
        rw [← pz_neg_nat, ← pz_add]; congr 1; ring
      have h2 : pz q (-((j + 1 : ℕ) : ℤ)) * (q : K) = pz q (-j) := by
        rw [← pz_one, ← pz_add]; congr 1; push_cast; ring
      rw [qInt_succ']; linear_combination this + qInt q (j + 1) * h2
    calc _ = (pz q (-j) * qInt q (j + 1) * pz q (-2) + 1) • (k * x ^ (j + 1)) -
        (pz q (-j) * qInt q (j + 1) + pz q (-2 * ((j + 1 : ℕ) : ℤ))) • (x ^ (j + 1) * l) := by
          linear_combination (norm := module) e1 + e2
      _ = _ := by rw [← c1, ← c2, smul_sub]

/-- `δ (x y^{j+1} − y^{j+1} x) = q^{−j}[j+1] (y^j k − l y^j)`. -/
theorem comm_pow' (q : Kˣ) {δ : K} {x y k l : A} (h : δ • (x * y - y * x) = k - l) (hk : y * k = pz q 2 • (k * y))
    (hl : y * l = pz q (-2) • (l * y)) (j : ℕ) :
    δ • (x * y ^ (j + 1) - y ^ (j + 1) * x) = (pz q (-j) * qInt q (j + 1)) • (y ^ j * k - l * y ^ j) := by
  have := comm_pow (A := Aᵐᵒᵖ) q (δ := δ) (x := .op y) (y := .op x) (k := .op k) (l := .op l)
    (by simp only [← MulOpposite.op_mul, ← MulOpposite.op_sub, ← MulOpposite.op_smul, h])
    (by simp only [← MulOpposite.op_mul, ← MulOpposite.op_smul, hk]) (by simp only [← MulOpposite.op_mul, ← MulOpposite.op_smul, hl]) j
  simpa only [← MulOpposite.op_mul, ← MulOpposite.op_pow, ← MulOpposite.op_sub, ← MulOpposite.op_smul, MulOpposite.op_inj] using this

end Commutator

namespace IntSl2

variable {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] (S : IntSl2 q V) (S' : IntSl2 q W)

theorem tens_span (x : V ⊗[K] W) : x ∈ ⨆ n : ℤ, Module.End.eigenspace (TensorProduct.map S.k S'.k) (pz q n) := by
  induction x using TensorProduct.induction_on with
  | zero => exact zero_mem _
  | add x y hx hy => exact add_mem hx hy
  | tmul v w =>
    refine ind (S := S) v (by simp) (fun x y hx hy => by rw [add_tmul]; exact add_mem hx hy) fun m v hv => ?_
    refine ind (S := S') w (by simp) (fun x y hx hy => by rw [tmul_add]; exact add_mem hx hy) fun n w hw => ?_
    refine Submodule.mem_iSup_of_mem (m + n) (Module.End.mem_eigenspace_iff.2 ?_)
    rw [map_tmul, S.k_apply hv, S'.k_apply hw, smul_tmul_smul, pz_add]

variable {S S'} in
/-- Induction on tensors of weight vectors. -/
@[elab_as_elim]
theorem tens_ind {P : V ⊗[K] W → Prop} (x : V ⊗[K] W) (h0 : P 0) (ha : ∀ x y, P x → P y → P (x + y))
    (h : ∀ m, ∀ v ∈ S.W m, ∀ n, ∀ w ∈ S'.W n, P (v ⊗ₜ w)) : P x := by
  induction x using TensorProduct.induction_on with
  | zero => exact h0
  | add x y hx hy => exact ha _ _ hx hy
  | tmul v w =>
    refine ind (S := S) v (by rwa [zero_tmul]) (fun x y hx hy => by rw [add_tmul]; exact ha _ _ hx hy) fun m v hv => ?_
    exact ind (S := S') w (by rwa [tmul_zero]) (fun x y hx hy => by rw [tmul_add]; exact ha _ _ hx hy) fun n w hw => h m v hv n w hw

theorem tens_ext {X : Type*} [AddCommGroup X] [Module K X] {f g : V ⊗[K] W →ₗ[K] X}
    (h : ∀ m, ∀ v ∈ S.W m, ∀ n, ∀ w ∈ S'.W n, f (v ⊗ₜ w) = g (v ⊗ₜ w)) : f = g :=
  LinearMap.ext fun x => tens_ind (S := S) (S' := S') x (by simp) (fun x y hx hy => by simp [hx, hy]) h

/-- `Δ(E) = E ⊗ 1 + K ⊗ E`. -/
def tE : Module.End K (V ⊗[K] W) := TensorProduct.map S.E LinearMap.id + TensorProduct.map S.k S'.E
/-- `Δ(F) = F ⊗ K⁻¹ + 1 ⊗ F`. -/
def tF : Module.End K (V ⊗[K] W) := TensorProduct.map S.F S'.l + TensorProduct.map LinearMap.id S'.F

@[simp] theorem tE_tmul (v : V) (w : W) : tE S S' (v ⊗ₜ w) = S.E v ⊗ₜ w + S.k v ⊗ₜ S'.E w := rfl
@[simp] theorem tF_tmul (v : V) (w : W) : tF S S' (v ⊗ₜ w) = S.F v ⊗ₜ S'.l w + v ⊗ₜ S'.F w := rfl

/-- Local nilpotency of a sum that shifts one of the two factors at a time. -/
theorem tens_nil {f : Module.End K (V ⊗[K] W)} {e : Module.End K V} {e' : Module.End K W}
    (he : ∀ m, ∀ v ∈ S.W m, ∃ m', e v ∈ S.W m') (he' : ∀ m, ∀ w ∈ S'.W m, ∃ m', e' w ∈ S'.W m')
    (h : ∀ m, ∀ v ∈ S.W m, ∀ n, ∀ w ∈ S'.W n, ∃ a b : K, f (v ⊗ₜ w) = a • (e v ⊗ₜ w) + b • (v ⊗ₜ e' w))
    (hn : ∀ x, ∃ N, (e ^ N) x = 0) (hn' : ∀ x, ∃ N, (e' ^ N) x = 0) (x : V ⊗[K] W) : ∃ N, (f ^ N) x = 0 := by
  refine tens_ind (S := S) (S' := S') x ⟨0, map_zero _⟩ ?_ fun m v hv n w hw => ?_
  · rintro x y ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨a + b, ?_⟩
    rw [map_add, pow_add, Module.End.mul_apply (f ^ a) (f ^ b) y, hb, ← pow_add, add_comm a b, pow_add, Module.End.mul_apply, ha,
      map_zero, map_zero, add_zero]
  · have key : ∀ t N M : ℕ, N + M = t → ∀ m, ∀ v ∈ S.W m, ∀ n, ∀ w ∈ S'.W n, (e ^ N) v = 0 → (e' ^ M) w = 0 →
        (f ^ t) (v ⊗ₜ w) = 0 := by
      intro t
      induction t with
      | zero =>
        intro N M hNM m v _ n w _ h1 _
        obtain rfl : N = 0 := by omega
        rw [show v = 0 from h1, zero_tmul, map_zero]
      | succ t ih =>
        intro N M hNM m v hv n w hw h1 h2
        rcases N with _ | N
        · rw [show v = 0 from h1, zero_tmul, map_zero]
        rcases M with _ | M
        · rw [show w = 0 from h2, tmul_zero, map_zero]
        obtain ⟨a, b, hab⟩ := h m v hv n w hw
        obtain ⟨m', hm'⟩ := he m v hv
        obtain ⟨n', hn'⟩ := he' n w hw
        rw [pow_succ, Module.End.mul_apply, hab, map_add, map_smul, map_smul, ih N (M + 1) (by omega) _ _ hm' _ _ hw h1 h2,
          ih (N + 1) M (by omega) _ _ hv _ _ hn' h1 h2, smul_zero, smul_zero, add_zero]
    obtain ⟨N, hN⟩ := hn v
    obtain ⟨M, hM⟩ := hn' w
    exact ⟨N + M, key _ N M rfl m v hv n w hw hN hM⟩

/-- **The tensor product** of two integrable modules. -/
def tens : IntSl2 q (V ⊗[K] W) where
  E := tE S S'
  F := tF S S'
  k := TensorProduct.map S.k S'.k
  l := TensorProduct.map S.l S'.l
  kl := by rw [← TensorProduct.map_mul, S.kl, S'.kl, TensorProduct.map_one]
  lk := by rw [← TensorProduct.map_mul, S.lk, S'.lk, TensorProduct.map_one]
  kE := tens_ext S S' fun m v hv n w hw => by
    simp only [Module.End.mul_apply, LinearMap.smul_apply, tE_tmul, map_tmul, map_add, S.k_apply hv, S'.k_apply hw,
      S.k_apply (S.E_mem hv), S'.k_apply (S'.E_mem hw), map_smul, ← smul_tmul', tmul_smul, smul_add, smul_smul, pz_add]
    module
  kF := tens_ext S S' fun m v hv n w hw => by
    simp only [Module.End.mul_apply, LinearMap.smul_apply, tF_tmul, map_tmul, map_add, S.k_apply hv, S'.k_apply hw,
      S'.l_apply hw, S.k_apply (S.F_mem hv), S'.k_apply (S'.F_mem hw), map_smul, ← smul_tmul', tmul_smul, smul_add, smul_smul, pz_add, sub_eq_add_neg]
    module
  EF := tens_ext S S' fun m v hv n w hw => by
    have h1 := LinearMap.congr_fun S.EF v
    have h2 := LinearMap.congr_fun S'.EF w
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply, S.k_apply hv, S.l_apply hv, S'.k_apply hw, S'.l_apply hw] at h1 h2
    simp only [Module.End.mul_apply, LinearMap.smul_apply, LinearMap.sub_apply, tE_tmul, tF_tmul, map_tmul, map_add, S.k_apply hv, S'.k_apply hw,
      S.l_apply hv, S'.l_apply hw, S'.l_apply (S'.E_mem hw), S.k_apply (S.F_mem hv), map_smul, ← smul_tmul', tmul_smul, smul_add, smul_smul]
    have h3 := congrArg (· ⊗ₜ[K] w) h1
    have h4 := congrArg (v ⊗ₜ[K] ·) h2
    simp only [sub_tmul, tmul_sub, ← smul_tmul', tmul_smul] at h3 h4
    have e1 : pz q (m - 2) * pz q (-n) = pz q m * pz q (-(n + 2)) := by rw [← pz_add, ← pz_add]; congr 1; ring
    linear_combination (norm := module) pz q (-n) • h3 + pz q m • h4 +
      (((q : K) - ((q⁻¹ : Kˣ) : K)) * 1) • (e1 • (S.F v ⊗ₜ[K] S'.E w))
  span := tens_span S S'
  nilE := tens_nil S S' (e := S.E) (e' := S'.E) (fun m v hv => ⟨_, S.E_mem hv⟩) (fun m v hv => ⟨_, S'.E_mem hv⟩)
    (fun m v hv n w hw => ⟨1, pz q m, by rw [tE_tmul, S.k_apply hv, one_smul, smul_tmul']⟩) S.nilE S'.nilE
  nilF := tens_nil S S' (e := S.F) (e' := S'.F) (fun m v hv => ⟨_, S.F_mem hv⟩) (fun m v hv => ⟨_, S'.F_mem hv⟩)
    (fun m v hv n w hw => ⟨pz q (-n), 1, by rw [tF_tmul, S'.l_apply hw, one_smul, tmul_smul]⟩) S.nilF S'.nilF

/-! ### The operator `Θ` -/

/-- `x = q K⁻¹ E`. -/
def x0 : Module.End K V := (q : K) • (S.l * S.E)
/-- `y = q K F`. -/
def y0 : Module.End K V := (q : K) • (S.k * S.F)

theorem lE : S.l * S.E = pz q (-2) • (S.E * S.l) := hom_ext S fun n x hx => by
  simp only [Module.End.mul_apply, LinearMap.smul_apply, S.l_apply (S.E_mem hx), S.l_apply hx, map_smul, smul_smul, ← pz_add]
  congr 2; ring

theorem lF : S.l * S.F = pz q 2 • (S.F * S.l) := hom_ext S fun n x hx => by
  simp only [Module.End.mul_apply, LinearMap.smul_apply, S.l_apply (S.F_mem hx), S.l_apply hx, map_smul, smul_smul, ← pz_add]
  congr 2; ring

theorem x0_apply {n : ℤ} {v : V} (hv : v ∈ S.W n) : S.x0 v = pz q (-n - 1) • S.E v := by
  rw [x0, LinearMap.smul_apply, Module.End.mul_apply, S.l_apply (S.E_mem hv), smul_smul, ← pz_one, ← pz_add]; congr 2; ring

theorem y0_apply {n : ℤ} {v : V} (hv : v ∈ S.W n) : S.y0 v = pz q (n - 1) • S.F v := by
  rw [y0, LinearMap.smul_apply, Module.End.mul_apply, S.k_apply (S.F_mem hv), smul_smul, ← pz_one, ← pz_add]; congr 2; ring

theorem x0_mem {n : ℤ} {v : V} (hv : v ∈ S.W n) : S.x0 v ∈ S.W (n + 2) := by
  rw [S.x0_apply hv]; exact Submodule.smul_mem _ _ (S.E_mem hv)

theorem y0_mem {n : ℤ} {v : V} (hv : v ∈ S.W n) : S.y0 v ∈ S.W (n - 2) := by
  rw [S.y0_apply hv]; exact Submodule.smul_mem _ _ (S.F_mem hv)

theorem x0_y0 : ((q : K) - ((q⁻¹ : Kˣ) : K)) • (S.x0 * S.y0 - S.y0 * S.x0) = S.k - S.l := by
  rw [← S.EF]
  congr 1
  refine hom_ext S fun n v hv => ?_
  simp only [LinearMap.sub_apply, Module.End.mul_apply, S.x0_apply hv, S.y0_apply hv, map_smul, S.x0_apply (S.F_mem hv),
    S.y0_apply (S.E_mem hv), smul_smul, ← pz_add]
  rw [show n - 1 + (-(n - 2) - 1) = 0 by ring, show -n - 1 + (n + 2 - 1) = 0 by ring, pz_zero, one_smul, one_smul]

theorem k_x0 : S.k * S.x0 = pz q 2 • (S.x0 * S.k) := hom_ext S fun n x hx => by
  simp only [Module.End.mul_apply, LinearMap.smul_apply, S.k_apply (S.x0_mem hx), S.k_apply hx, map_smul, smul_smul, ← pz_add]
  congr 2; ring

theorem l_x0 : S.l * S.x0 = pz q (-2) • (S.x0 * S.l) := hom_ext S fun n x hx => by
  simp only [Module.End.mul_apply, LinearMap.smul_apply, S.l_apply (S.x0_mem hx), S.l_apply hx, map_smul, smul_smul, ← pz_add]
  congr 2; ring

theorem y0_k : S.y0 * S.k = pz q 2 • (S.k * S.y0) := hom_ext S fun n x hx => by
  simp only [Module.End.mul_apply, LinearMap.smul_apply, S.k_apply (S.y0_mem hx), S.k_apply hx, map_smul, smul_smul, ← pz_add]
  congr 2; ring

theorem y0_l : S.y0 * S.l = pz q (-2) • (S.l * S.y0) := hom_ext S fun n x hx => by
  simp only [Module.End.mul_apply, LinearMap.smul_apply, S.l_apply (S.y0_mem hx), S.l_apply hx, map_smul, smul_smul, ← pz_add]
  congr 2; ring

theorem nil_scaled {f g : Module.End K V} (hg : ∀ n, ∀ v ∈ S.W n, ∃ n', g v ∈ S.W n') (h : ∀ n, ∀ v ∈ S.W n, ∃ c : K, f v = c • g v)
    (hn : ∀ x, ∃ N, (g ^ N) x = 0) (x : V) : ∃ N, ∀ j, N ≤ j → (f ^ j) x = 0 := by
  have key : ∀ N : ℕ, ∀ n, ∀ v ∈ S.W n, ∃ c : K, (f ^ N) v = c • (g ^ N) v := by
    intro N
    induction N with
    | zero => intro n v _; exact ⟨1, (one_smul _ _).symm⟩
    | succ N ih =>
      intro n v hv
      obtain ⟨c, hc⟩ := h n v hv
      obtain ⟨n', hn'⟩ := hg n v hv
      obtain ⟨d, hd⟩ := ih n' _ hn'
      exact ⟨c * d, by rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, hc, map_smul, hd, smul_smul]⟩
  have : ∃ N, (f ^ N) x = 0 := by
    refine ind (S := S) x ⟨0, map_zero _⟩ ?_ fun n v hv => ?_
    · rintro x y ⟨a, ha⟩ ⟨b, hb⟩
      refine ⟨a + b, ?_⟩
      rw [map_add, pow_add, Module.End.mul_apply (f ^ a) (f ^ b) y, hb, ← pow_add, add_comm a b, pow_add, Module.End.mul_apply, ha,
        map_zero, map_zero, add_zero]
    · obtain ⟨N, hN⟩ := hn v
      obtain ⟨c, hc⟩ := key N n v hv
      exact ⟨N, by rw [hc, hN, smul_zero]⟩
  obtain ⟨N, hN⟩ := this
  refine ⟨N, fun j hj => ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hj
  rw [pow_add, Module.End.mul_apply, hN, map_zero]

theorem x0_nil (x : V) : ∃ N, ∀ j, N ≤ j → (S.x0 ^ j) x = 0 :=
  S.nil_scaled (fun _ _ hv => ⟨_, S.E_mem hv⟩) (fun _ _ hv => ⟨_, S.x0_apply hv⟩) S.nilE x

theorem y0_nil (x : V) : ∃ N, ∀ j, N ≤ j → (S.y0 ^ j) x = 0 :=
  S.nil_scaled (fun _ _ hv => ⟨_, S.F_mem hv⟩) (fun _ _ hv => ⟨_, S.y0_apply hv⟩) S.nilF x

/-- `κ_j = (q − q⁻¹)^j q^{j(j−1)/2} / [j]!`. -/
noncomputable def kap (q : Kˣ) (j : ℕ) : K := ((q : K) - ((q⁻¹ : Kˣ) : K)) ^ j * (q : K) ^ (j.choose 2) * Ring.inverse (qFac q j)

theorem kap_zero : kap q 0 = 1 := by simp [kap, qFac]

theorem kap_succ (G : Gen q) (j : ℕ) : kap q (j + 1) * (pz q (-j) * qInt q (j + 1)) = kap q j * ((q : K) - ((q⁻¹ : Kˣ) : K)) := by
  have h2 := Ring.inverse_mul_cancel _ (isUnit_qFac G.int j)
  have h3 := Ring.inverse_mul_cancel _ (isUnit_qFac G.int (j + 1))
  have h4 := pz_mul_neg q j
  rw [kap, kap, Nat.choose_succ_succ' j 1, Nat.choose_one_right, pow_add]
  rw [show qFac q (j + 1) = qInt q (j + 1) * qFac q j from rfl] at h3 ⊢
  rw [pz_nat] at h4
  set u := Ring.inverse (qFac q j)
  set w := Ring.inverse (qInt q (j + 1) * qFac q j)
  have h5 : w * qInt q (j + 1) = u := by linear_combination u * h3 - w * qInt q (j + 1) * h2
  linear_combination ((q : K) - ((q⁻¹ : Kˣ) : K)) ^ (j + 1) * (q : K) ^ j * (q : K) ^ (j.choose 2) * pz q (-j) * h5 +
    ((q : K) - ((q⁻¹ : Kˣ) : K)) ^ (j + 1) * (q : K) ^ (j.choose 2) * u * h4

theorem Th_nil (z : V ⊗[K] W) : ∃ N, ∀ j, N ≤ j → (kap q j • TensorProduct.map (S.x0 ^ j) (S'.y0 ^ j)) z = 0 := by
  induction z using TensorProduct.induction_on with
  | zero => exact ⟨0, fun j _ => map_zero _⟩
  | add x y hx hy =>
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := hy
    exact ⟨a + b, fun j hj => by rw [map_add, ha j (by omega), hb j (by omega), add_zero]⟩
  | tmul v w =>
    obtain ⟨N, hN⟩ := S'.y0_nil w
    exact ⟨N, fun j hj => by rw [LinearMap.smul_apply, map_tmul, hN j hj, tmul_zero, smul_zero]⟩

/-- `Θ = ∑_j κ_j x^j ⊗ y^j`. -/
noncomputable def Th : Module.End K (V ⊗[K] W) :=
  lsum (fun j => kap q j • TensorProduct.map (S.x0 ^ j) (S'.y0 ^ j)) (Th_nil S S')

theorem Th_tmul {v : V} {w : W} {N : ℕ} (h : ∀ j, N ≤ j → (S'.y0 ^ j) w = 0) :
    Th S S' (v ⊗ₜ w) = ∑ j ∈ range N, kap q j • ((S.x0 ^ j) v ⊗ₜ[K] (S'.y0 ^ j) w) := by
  rw [Th, lsum_apply _ _ (N := N)]
  · rfl
  · exact fun j hj => by rw [LinearMap.smul_apply, map_tmul, h j hj, tmul_zero, smul_zero]

section Gen
variable (G : Gen q)
include G

/-- `(y ⊗ 1 + k ⊗ y) Θ = Θ (y ⊗ 1 + k⁻¹ ⊗ y)`. -/
theorem Th_y (v : V) (w : W) : (TensorProduct.map S.y0 LinearMap.id + TensorProduct.map S.k S'.y0 : Module.End K (V ⊗[K] W)) (Th S S' (v ⊗ₜ w)) =
    Th S S' (S.y0 v ⊗ₜ w + S.l v ⊗ₜ S'.y0 w) := by
  obtain ⟨N, hN⟩ := S'.y0_nil w
  have hN' : ∀ j, N ≤ j → (S'.y0 ^ j) (S'.y0 w) = 0 := fun j hj => by
    rw [← Module.End.mul_apply, ← pow_succ]; exact hN _ (by omega)
  have key : ∀ j, kap q (j + 1) • ((S.x0 ^ (j + 1)) (S.y0 v) - S.y0 ((S.x0 ^ (j + 1)) v)) =
      kap q j • (S.k ((S.x0 ^ j) v) - (S.x0 ^ j) (S.l v)) := by
    intro j
    have h1 := LinearMap.congr_fun (comm_pow q S.x0_y0 S.k_x0 S.l_x0 j) v
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply] at h1
    refine G.sub.smul_left_cancel.1 ?_
    rw [smul_comm, h1, smul_smul, kap_succ G, smul_smul, mul_comm]
  set a : ℕ → V ⊗[K] W := fun j => (kap q j • ((S.x0 ^ j) (S.y0 v) - S.y0 ((S.x0 ^ j) v))) ⊗ₜ[K] (S'.y0 ^ j) w with ha
  have h0 : ∑ j ∈ range N, (a (j + 1) - a j) = 0 := by
    rw [sum_range_sub a, ha]; simp [hN N le_rfl]
  have hs : ∀ j, a (j + 1) = (kap q j • (S.k ((S.x0 ^ j) v) - (S.x0 ^ j) (S.l v))) ⊗ₜ[K] (S'.y0 ^ (j + 1)) w := fun j => by
    rw [← key]
  rw [map_add, Th_tmul S S' hN, Th_tmul S S' hN, Th_tmul S S' hN', map_sum, ← sum_add_distrib, ← sub_eq_zero, ← sum_sub_distrib, ← h0]
  refine sum_congr rfl fun j _ => ?_
  rw [hs]
  simp only [ha, map_smul, LinearMap.add_apply, map_tmul, LinearMap.id_apply, ← Module.End.mul_apply S'.y0, ← pow_succ' S'.y0,
    ← Module.End.mul_apply (S'.y0 ^ j) S'.y0, ← pow_succ S'.y0, ← smul_tmul', sub_tmul]
  module

/-- `(x ⊗ k⁻¹ + 1 ⊗ x) Θ = Θ (x ⊗ k + 1 ⊗ x)`. -/
theorem Th_x (v : V) (w : W) : (TensorProduct.map S.x0 S'.l + TensorProduct.map LinearMap.id S'.x0 : Module.End K (V ⊗[K] W)) (Th S S' (v ⊗ₜ w)) =
    Th S S' (S.x0 v ⊗ₜ S'.k w + v ⊗ₜ S'.x0 w) := by
  obtain ⟨N₁, hN₁⟩ := S'.y0_nil w
  obtain ⟨N₂, hN₂⟩ := S'.y0_nil (S'.x0 w)
  obtain ⟨N₃, hN₃⟩ := S'.y0_nil (S'.k w)
  set N := N₁ + N₂ + N₃ with hNd
  have key : ∀ j, kap q (j + 1) • (S'.x0 ((S'.y0 ^ (j + 1)) w) - (S'.y0 ^ (j + 1)) (S'.x0 w)) =
      kap q j • ((S'.y0 ^ j) (S'.k w) - S'.l ((S'.y0 ^ j) w)) := by
    intro j
    have h1 := LinearMap.congr_fun (comm_pow' q S'.x0_y0 S'.y0_k S'.y0_l j) w
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply] at h1
    refine G.sub.smul_left_cancel.1 ?_
    rw [smul_comm, h1, smul_smul, kap_succ G, smul_smul, mul_comm]
  set a : ℕ → V ⊗[K] W := fun j => (S.x0 ^ j) v ⊗ₜ[K] (kap q j • (S'.x0 ((S'.y0 ^ j) w) - (S'.y0 ^ j) (S'.x0 w))) with ha
  have h0 : ∑ j ∈ range N, (a j - a (j + 1)) = 0 := by
    rw [sum_range_sub' a, ha]; simp [hN₁ N (by omega), hN₂ N (by omega)]
  have hs : ∀ j, a (j + 1) = (S.x0 ^ (j + 1)) v ⊗ₜ[K] (kap q j • ((S'.y0 ^ j) (S'.k w) - S'.l ((S'.y0 ^ j) w))) := fun j => by
    rw [← key]
  rw [map_add, Th_tmul S S' (N := N) (fun j hj => hN₁ j (by omega)), Th_tmul S S' (N := N) (fun j hj => hN₂ j (by omega)),
    Th_tmul S S' (N := N) (fun j hj => hN₃ j (by omega)), map_sum, ← sum_add_distrib, ← sub_eq_zero, ← sum_sub_distrib, ← h0]
  refine sum_congr rfl fun j _ => ?_
  rw [hs]
  simp only [ha, map_smul, LinearMap.add_apply, map_tmul, LinearMap.id_apply, ← Module.End.mul_apply S.x0, ← pow_succ' S.x0,
    ← Module.End.mul_apply (S.x0 ^ j) S.x0, ← pow_succ S.x0, tmul_smul, tmul_sub]
  module

/-- `Θ (T ⊗ T)`. -/
noncomputable def tT : Module.End K (V ⊗[K] W) := Th S S' ∘ₗ TensorProduct.map (S.T G) (S'.T G)

theorem tT_tmul (v : V) (w : W) : tT S S' G (v ⊗ₜ w) = Th S S' (S.T G v ⊗ₜ S'.T G w) := rfl

omit G in
theorem l_E (v : V) : S.l (S.E v) = ((q⁻¹ : Kˣ) : K) • S.x0 v := by
  rw [x0, LinearMap.smul_apply, smul_smul, pq, one_smul]; rfl

omit G in
theorem F_k (v : V) : S.F (S.k v) = (q : K) • S.y0 v := by
  have h := LinearMap.congr_fun S.kF v
  simp only [LinearMap.smul_apply, Module.End.mul_apply] at h
  rw [y0, LinearMap.smul_apply, Module.End.mul_apply, h, smul_smul, smul_smul, ← pz_one, ← pz_add, ← pz_add]
  norm_num

theorem tT_F (z : V ⊗[K] W) : tT S S' G ((tens S S').F z) = -(tens S S').l ((tens S S').E (tT S S' G z)) := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, neg_add]
  | tmul v w =>
    have h1 := Th_x S S' G (S.T G v) (S'.T G w)
    have h2 : (tens S S').l ∘ₗ (tens S S').E = ((q⁻¹ : Kˣ) : K) •
        (TensorProduct.map S.x0 S'.l + TensorProduct.map LinearMap.id S'.x0 : Module.End K (V ⊗[K] W)) := by
      refine TensorProduct.ext' fun v w => ?_
      change TensorProduct.map S.l S'.l (S.E v ⊗ₜ w + S.k v ⊗ₜ S'.E w) = _
      have h3 : S.l (S.k v) = v := LinearMap.congr_fun S.lk v
      rw [map_add, map_tmul, map_tmul, h3, l_E, l_E]
      simp only [LinearMap.smul_apply, LinearMap.add_apply, map_tmul, LinearMap.id_apply, tmul_smul, ← smul_tmul', smul_add]
    rw [tT_tmul, ← LinearMap.comp_apply (tens S S').l, h2, LinearMap.smul_apply, h1]
    change tT S S' G (S.F v ⊗ₜ S'.l w + v ⊗ₜ S'.F w) = _
    rw [map_add, tT_tmul, tT_tmul, S.T_F G, S'.T_F G, S'.T_l G, l_E, l_E, ← map_add, ← map_smul (Th S S'), ← map_neg (Th S S')]
    refine congrArg (Th S S') ?_
    simp only [neg_tmul, tmul_neg, tmul_smul, ← smul_tmul', smul_add]; abel

theorem tT_E (z : V ⊗[K] W) : tT S S' G ((tens S S').E z) = -(tens S S').F ((tens S S').k (tT S S' G z)) := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, neg_add]
  | tmul v w =>
    have h1 := Th_y S S' G (S.T G v) (S'.T G w)
    have h2 : (tens S S').F ∘ₗ (tens S S').k = (q : K) •
        (TensorProduct.map S.y0 LinearMap.id + TensorProduct.map S.k S'.y0 : Module.End K (V ⊗[K] W)) := by
      refine TensorProduct.ext' fun v w => ?_
      change S.F (S.k v) ⊗ₜ S'.l (S'.k w) + S.k v ⊗ₜ S'.F (S'.k w) = _
      have h3 : S'.l (S'.k w) = w := LinearMap.congr_fun S'.lk w
      rw [h3, F_k, F_k]
      simp only [LinearMap.smul_apply, LinearMap.add_apply, map_tmul, LinearMap.id_apply, tmul_smul, ← smul_tmul', smul_add]
    rw [tT_tmul, ← LinearMap.comp_apply (tens S S').F, h2, LinearMap.smul_apply, h1]
    change tT S S' G (S.E v ⊗ₜ w + S.k v ⊗ₜ S'.E w) = _
    rw [map_add, tT_tmul, tT_tmul, S.T_E G, S'.T_E G, S.T_k G, F_k, F_k, ← map_add, ← map_smul (Th S S'), ← map_neg (Th S S')]
    refine congrArg (Th S S') ?_
    simp only [neg_tmul, tmul_neg, tmul_smul, ← smul_tmul', smul_add]; abel

/-- `Δ(F)^{(j)} (u ⊗ h)` for `h` of weight `b`. -/
theorem dp_tF {b : ℤ} {h : W} (hh : h ∈ S'.W b) (u : V) (j : ℕ) : dp q (tens S S').F j (u ⊗ₜ h) =
    ∑ p ∈ antidiagonal j, pz q ((p.1 : ℤ) * p.2 - b * p.1) • (dp q S.F p.1 u ⊗ₜ[K] dp q S'.F p.2 h) := by
  induction j with
  | zero => simp
  | succ j ih =>
    refine (G.int j).smul_left_cancel.1 ?_
    rw [← (tens S S').F_dp G, ih, map_sum]
    have e1 : ∀ p : ℕ × ℕ, (tens S S').F (pz q ((p.1 : ℤ) * p.2 - b * p.1) • (dp q S.F p.1 u ⊗ₜ[K] dp q S'.F p.2 h)) =
        (pz q ((p.1 : ℤ) * p.2 - b * p.1 - (b - 2 * p.2)) * qInt q (p.1 + 1)) • (dp q S.F (p.1 + 1) u ⊗ₜ[K] dp q S'.F p.2 h) +
        (pz q ((p.1 : ℤ) * p.2 - b * p.1) * qInt q (p.2 + 1)) • (dp q S.F p.1 u ⊗ₜ[K] dp q S'.F (p.2 + 1) h) := by
      intro p
      rw [map_smul]
      change _ • (S.F _ ⊗ₜ S'.l _ + _ ⊗ₜ S'.F _) = _
      rw [S.F_dp G, S'.F_dp G, S'.l_apply (S'.dp_F_mem hh p.2), sub_eq_add_neg _ (b - 2 * (p.2 : ℤ)), pz_add]
      simp only [tmul_smul, ← smul_tmul', smul_add, smul_smul]
      congr 2; ring
    rw [sum_congr rfl fun p _ => e1 p, sum_add_distrib, smul_sum]
    have e2 : ∀ p ∈ antidiagonal (j + 1), qInt q (j + 1) • pz q ((p.1 : ℤ) * p.2 - b * p.1) • (dp q S.F p.1 u ⊗ₜ[K] dp q S'.F p.2 h) =
        (pz q (((p.1 : ℤ) - 1) * p.2 - b * (p.1 - 1) - (b - 2 * p.2)) * qInt q p.1) • (dp q S.F p.1 u ⊗ₜ[K] dp q S'.F p.2 h) +
        (pz q ((p.1 : ℤ) * (p.2 - 1) - b * p.1) * qInt q p.2) • (dp q S.F p.1 u ⊗ₜ[K] dp q S'.F p.2 h) := by
      intro p hp
      rw [← mem_antidiagonal.1 hp, smul_smul, ← add_smul, qInt_add]
      congr 1
      rw [show ((p.1 : ℤ) - 1) * p.2 - b * (p.1 - 1) - (b - 2 * p.2) = ((p.1 : ℤ) * p.2 - b * p.1) + p.2 by ring,
        show (p.1 : ℤ) * (p.2 - 1) - b * p.1 = ((p.1 : ℤ) * p.2 - b * p.1) + -p.1 by ring, pz_add, pz_add, pz_nat, pz_neg_nat]
      ring
    rw [sum_congr rfl e2, sum_add_distrib]
    congr 1
    · rw [Nat.sum_antidiagonal_succ]; simp
    · rw [Nat.sum_antidiagonal_succ']; simp

/-- `T (l ⊗ h) = T l ⊗ T h` for `l` killed by `F` and `h` killed by `E`. -/
theorem T_low_high {a b : ℕ} {u : V} {h : W} (hu : u ∈ S.W (-a)) (hF : S.F u = 0) (hh : h ∈ S'.W b) (hE : S'.E h = 0) :
    (tens S S').T G (u ⊗ₜ h) = S.T G u ⊗ₜ S'.T G h := by
  have h0 : ∀ i : ℕ, a < i → dp q S.E i u = 0 := fun i hi => by
    obtain ⟨k, hk⟩ := S.nilE u
    have := (S.str G).swap.F_pow_eq_zero G.units.regular (m := a) hu hF hk (n := i) (by exact_mod_cast hi)
    change (S.E ^ i) u = 0 at this
    rw [dp, LinearMap.smul_apply, this, smul_zero]
  have hw : u ⊗ₜ[K] h ∈ (tens S S').W (-a + b) := by
    rw [mem_W]; change S.k u ⊗ₜ S'.k h = _; rw [S.k_apply hu, S'.k_apply hh, smul_tmul_smul, pz_add]
  -- `Δ(E)^{(i)} (u ⊗ h) = E^{(i)} u ⊗ h`
  have hp : ∀ (i : ℕ) (v : V), ((tens S S').E ^ i) (v ⊗ₜ h) = (S.E ^ i) v ⊗ₜ h := by
    intro i
    induction i with
    | zero => intro v; rfl
    | succ i ih =>
      intro v
      rw [pow_succ, Module.End.mul_apply]
      change ((tens S S').E ^ i) (S.E v ⊗ₜ h + S.k v ⊗ₜ S'.E h) = _
      rw [hE, tmul_zero, add_zero, ih, pow_succ, Module.End.mul_apply]
  have hd : ∀ i : ℤ, (tens S S').eZ i (u ⊗ₜ h) = S.eZ i u ⊗ₜ h := by
    intro i; unfold eZ; split_ifs
    · rw [dp, dp, LinearMap.smul_apply, LinearMap.smul_apply, hp, smul_tmul']
    · simp
  -- `F^{(s)} E^{(i)} u`
  have hFE : ∀ (s : ℕ) (j : ℕ), j ≤ b → s ≤ j → dp q S.F s (S.eZ (j - (-(a : ℤ) + b)) u) =
      qBinom q (b - j + s) s • S.eZ (((j - s : ℕ) : ℤ) - (-(a : ℤ) + b)) u := by
    intro s j hj hs
    rcases lt_or_ge ((j : ℤ) - (-(a : ℤ) + b)) 0 with hn | hn
    · rw [S.eZ_neg hn, S.eZ_neg (by push_cast [hs]; omega)]; simp
    obtain ⟨i, hi⟩ : ∃ i : ℕ, (j : ℤ) - (-(a : ℤ) + b) = i := ⟨_, (Int.toNat_of_nonneg hn).symm⟩
    have hu' : u ∈ S.swap.W a := by simpa using S.mem_swap hu
    rw [hi, eZ_nat]
    rcases Nat.lt_or_ge i s with h1 | h1
    · have := S.swap.dp_E_dp_F_zero G hF (i := s) (k := i) (M := b - j) (by rwa [show b - j + i = a by omega]) h1
      change dp q S.F s (dp q S.E i u) = 0 at this
      rw [this, S.eZ_neg (by omega), LinearMap.zero_apply, smul_zero]
    · obtain ⟨c, rfl⟩ : ∃ c, i = c + s := ⟨i - s, by omega⟩
      have := S.swap.dp_E_dp_F G hF s c (b - j) (by rwa [show b - j + c + s = a by omega])
      change dp q S.F s (dp q S.E (c + s) u) = _ • dp q S.E c u at this
      rw [this, show ((j - s : ℕ) : ℤ) - (-(a : ℤ) + b) = c by omega, eZ_nat]
  have hz : ∀ j : ℕ, b + 1 ≤ j → S.eZ (j - (-(a : ℤ) + b)) u = 0 := fun j hj => by
    obtain ⟨i, hi⟩ : ∃ i : ℕ, (j : ℤ) - (-(a : ℤ) + b) = i := ⟨((j : ℤ) - (-(a : ℤ) + b)).toNat, by omega⟩
    rw [hi, eZ_nat, h0 i (by omega)]
  rw [(tens S S').T_apply G hw (N := b + 1) fun j hj => Or.inl (by rw [hd, hz j hj, zero_tmul])]
  set f : ℕ → ℕ → V ⊗[K] W := fun r s => ((-(q : K)) ^ (r + s) * (pz q ((s : ℤ) * r - b * s) * qBinom q (b - r) s)) •
    (S.eZ ((r : ℤ) - (-(a : ℤ) + b)) u ⊗ₜ[K] dp q S'.F r h) with hf
  have e1 : ∀ j ∈ range (b + 1), (-(q : K)) ^ j • dp q (tens S S').F j ((tens S S').eZ (j - (-(a : ℤ) + b)) (u ⊗ₜ h)) =
      ∑ r ∈ range (j + 1), f r (j - r) := by
    intro j hj
    rw [mem_range] at hj
    rw [hd, dp_tF S S' G hh, Nat.sum_antidiagonal_eq_sum_range_succ_mk, ← sum_range_reflect, smul_sum]
    refine sum_congr rfl fun r hr => ?_
    rw [mem_range] at hr
    obtain ⟨s, rfl⟩ : ∃ s, j = r + s := ⟨j - r, by omega⟩
    simp only [hf]
    rw [show r + s + 1 - 1 - r = s by omega, show r + s - r = s by omega, show r + s - s = r by omega, hFE s (r + s) (by omega) (by omega),
      show b - (r + s) + s = b - r by omega, show r + s - s = r by omega, ← smul_tmul', smul_smul, smul_smul, mul_assoc]
  rw [sum_congr rfl e1, sum_range_diag_flip, sum_eq_single b]
  · rw [show b + 1 - b = 1 by omega, sum_range_one]
    simp only [hf]
    rw [S.T_low G hu hF, S'.T_high G hh hE, show (b : ℤ) - (-(a : ℤ) + b) = a by ring, eZ_nat, tmul_smul]
    simp [qBinom_zero]
  · intro r hr hrb
    rw [mem_range] at hr
    obtain ⟨m, hm⟩ : ∃ m, b = r + (m + 1) := ⟨b - r - 1, by omega⟩
    rw [show b + 1 - r = m + 2 by omega]
    simp only [hf]
    rw [← sum_smul]
    have h2 : ∑ s ∈ range (m + 2), (-(q : K)) ^ (r + s) * (pz q ((s : ℤ) * r - b * s) * qBinom q (b - r) s) = 0 := by
      have h3 := alt_sum_qBinom q m
      rw [← sum_range_reflect] at h3
      have h4 : ∀ s ∈ range (m + 2), (-(q : K)) ^ (r + s) * (pz q ((s : ℤ) * r - b * s) * qBinom q (b - r) s) =
          ((-(q : K)) ^ r * (-1) ^ (m + 1) * pz q (-(m * (m + 1)))) *
            ((-1) ^ (m + 2 - 1 - s) * qBinom q (m + 1) (m + 2 - 1 - s) * (q : K) ^ (m * (m + 2 - 1 - s))) := by
        intro s hs
        rw [mem_range] at hs
        obtain ⟨t, ht⟩ : ∃ t, m + 1 = s + t := ⟨m + 1 - s, by omega⟩
        have e2 : (q : K) ^ s * pz q ((s : ℤ) * r - b * s) = pz q (-(m * (m + 1))) * (q : K) ^ (m * t) := by
          rw [← pz_nat, ← pz_nat, ← pz_add, ← pz_add]; congr 1
          have : (m : ℤ) + 1 = s + t := by exact_mod_cast ht
          rw [hm]; push_cast; linear_combination (m : ℤ) * this
        have e3 : (-1 : K) ^ s = (-1) ^ (m + 1) * (-1) ^ t := by
          rw [ht, pow_add, mul_assoc, ← mul_pow]; simp
        rw [show m + 2 - 1 - s = t by omega, show b - r = m + 1 by omega, qBinom_symm q (m + 1) s t (by omega), pow_add,
          neg_pow (q : K) s, e3]
        linear_combination (-(q : K)) ^ r * (-1) ^ (m + 1) * (-1) ^ t * qBinom q (m + 1) t * e2
      rw [sum_congr rfl h4, ← mul_sum, h3, mul_zero]
    rw [h2, zero_smul]
  · intro h; simp at h

/-- **`T` on a tensor product**: `T = Θ (T ⊗ T)`. -/
theorem T_tens (z : V ⊗[K] W) : (tens S S').T G z = tT S S' G z := by
  -- the vectors on which both agree are a submodule stable under `E` and `F`
  obtain ⟨P, hP⟩ : ∃ P : V ⊗[K] W → Prop, P = fun z => (tens S S').T G z = tT S S' G z := ⟨_, rfl⟩
  suffices h : P z by rwa [hP] at h
  have hadd : ∀ x y, P x → P y → P (x + y) := fun x y hx hy => by simp only [hP] at *; rw [map_add, map_add, hx, hy]
  have hsmul : ∀ (c : K) x, P x → P (c • x) := fun c x hx => by simp only [hP] at *; rw [map_smul, map_smul, hx]
  have hE : ∀ z, P z → P ((tens S S').E z) := fun z hz => by simp only [hP] at *; rw [T_E, tT_E, hz]
  have hF : ∀ z, P z → P ((tens S S').F z) := fun z hz => by simp only [hP] at *; rw [T_F, tT_F, hz]
  have h1 : ∀ (a : ℕ) (u : V), u ∈ S.W (-a) → S.F u = 0 → ∀ w, P (u ⊗ₜ w) := by
    intro a u hu hFu w
    refine ind_string (S := S') G w (by simp [hP]) (fun x y hx hy => by rw [tmul_add]; exact hadd _ _ hx hy) fun k M h hh hEh => ?_
    have h2 : ∀ k, P (u ⊗ₜ (S'.F ^ k) h) := by
      intro k
      induction k with
      | zero =>
        simp only [hP, pow_zero, Module.End.one_apply, tT_tmul]
        rw [T_low_high S S' G hu hFu hh hEh, Th_tmul S S' (N := 1), sum_range_one]
        · simp [kap_zero]
        · intro j hj
          obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hj
          rw [pow_succ, Module.End.mul_apply, S'.y0_apply (S'.T_mem G hh), S'.T_high G hh hEh, map_smul, map_smul S'.F, S'.F_dp G,
            S'.dp_F_eq_zero G hh hEh (by push_cast; omega)]
          simp
      | succ k ih =>
        have := hF _ ih
        change P (S.F u ⊗ₜ _ + u ⊗ₜ S'.F _) at this
        rwa [hFu, zero_tmul, zero_add, ← Module.End.mul_apply, ← pow_succ'] at this
    rw [dp, LinearMap.smul_apply, tmul_smul]
    exact hsmul _ _ (h2 k)
  induction z using TensorProduct.induction_on with
  | zero => rw [hP]; exact ((map_zero _).trans (map_zero _).symm)
  | add x y hx hy => exact hadd _ _ hx hy
  | tmul v w =>
    refine ind_string (S := S.swap) G (P := fun v => ∀ w, P (v ⊗ₜ w)) v (fun w => by simp [hP])
      (fun x y hx hy w => by rw [add_tmul]; exact hadd _ _ (hx w) (hy w)) (fun k' M u hu hFu => ?_) w
    have hu' : u ∈ S.W (-((M + k' : ℕ) : ℤ)) :=
      IntSl2.mem_W.2 (by simpa [IntSl2.swap, add_comm] using IntSl2.mem_W.1 (S.swap.mem_swap hu))
    have h2 : ∀ k, ∀ w, P ((S.E ^ k) u ⊗ₜ w) := by
      intro k
      induction k with
      | zero => exact h1 _ u hu' hFu
      | succ k ih =>
        intro w
        have hw : (S.E ^ k) u ∈ S.W (-((M + k' : ℕ) : ℤ) + 2 * k) := (S.str G).E_pow_mem hu' k
        have h3 := hadd _ _ (hE _ (ih w)) (hsmul (-pz q (-((M + k' : ℕ) : ℤ) + 2 * k)) _ (ih (S'.E w)))
        have h4 : (tens S S').E ((S.E ^ k) u ⊗ₜ[K] w) + (-pz q (-((M + k' : ℕ) : ℤ) + 2 * k)) • ((S.E ^ k) u ⊗ₜ[K] S'.E w) =
            (S.E ^ (k + 1)) u ⊗ₜ[K] w := by
          rw [pow_succ', Module.End.mul_apply]
          generalize (S.E ^ k) u = x at hw
          change S.E x ⊗ₜ w + S.k x ⊗ₜ S'.E w + _ = _
          rw [S.k_apply hw, neg_smul, smul_tmul', add_neg_cancel_right]
        rw [← h4]; exact h3
    intro w
    change P (dp q S.E k' u ⊗ₜ w)
    rw [dp, LinearMap.smul_apply, ← smul_tmul']
    exact hsmul _ _ (h2 k' w)

end Gen

end IntSl2

end MathlibExt.QuantumCoordinate
