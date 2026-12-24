import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.EnvelopePowers
import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.CobarHomotopy

/-!
# Inverting the total weight on three-cochains of `U(L)`

Bean `qou-0klr`. The total weight `w₁ + w₂ + w₃` on `U(L)^{⊗3}` multiplies `x^a ⊗ y^b ⊗ z^c` by `a + b + c`.
Over a commutative `ℚ`-algebra it is inverted on the part of positive weight by polynomials `Q_N` with `Q_N(0) = 0`
and `Q_N(m) = 1/m` for `1 ≤ m ≤ N`; on a given element `Q_N` of the weight does not depend on `N` for large `N`.

* `winv`: the resulting linear map; `wtot_winv`: `(w₁+w₂+w₃)(winv f) = f − (ε ⊗ ε ⊗ ε)(f)`;
* `winv_eventually`: `winv f` is a polynomial in the total weight applied to `f`, so `winv` commutes with everything
  that the total weight commutes with.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open Polynomial

/-! ## Polynomials in an endomorphism -/

section Poly

variable {k M M' : Type*} [CommRing k] [AddCommGroup M] [Module k M] [AddCommGroup M'] [Module k M']

/-- A map that intertwines two endomorphisms intertwines every polynomial in them. -/
theorem aeval_intertwine (g : M →ₗ[k] M') {W : Module.End k M} {W' : Module.End k M'}
    (h : ∀ x, g (W x) = W' (g x)) (Q : k[X]) (x : M) : g (aeval W Q x) = aeval W' Q (g x) := by
  induction Q using Polynomial.induction_on' with
  | add p q hp hq => simp only [map_add, LinearMap.add_apply, hp, hq]
  | monomial n a =>
    have hn : ∀ (n : ℕ) (x : M), g ((W ^ n) x) = (W' ^ n) (g x) := by
      intro n
      induction n with
      | zero => intro x; simp
      | succ n ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, h]
    simp only [aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply, map_smul, hn]

theorem aeval_eigen {W : Module.End k M} {x : M} {r : k} (h : W x = r • x) (Q : k[X]) :
    aeval W Q x = Q.eval r • x := by
  induction Q using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add, LinearMap.add_apply, hp, hq, eval_add, add_smul]
  | monomial n a =>
    have hn : ∀ n : ℕ, (W ^ n) x = r ^ n • x := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => rw [pow_succ, Module.End.mul_apply, h, map_smul, ih, smul_smul, pow_succ']
    rw [aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply, hn, eval_monomial, smul_smul]

/-- `Q_N(m) = 1/m` for `1 ≤ m ≤ N`, `Q_N(0) = 0`. -/
noncomputable def invPoly (N : ℕ) : ℚ[X] :=
  Lagrange.interpolate (Finset.range (N + 1)) (fun i : ℕ => (i : ℚ)) (fun i : ℕ => (i : ℚ)⁻¹)

theorem invPoly_eval {N m : ℕ} (h : m ≤ N) : (invPoly N).eval (m : ℚ) = (m : ℚ)⁻¹ :=
  Lagrange.eval_interpolate_at_node (v := fun i : ℕ => (i : ℚ)) (fun i : ℕ => (i : ℚ)⁻¹)
    (fun _ _ _ _ h => Nat.cast_injective h) (Finset.mem_range.2 (Nat.lt_succ_of_le h))

variable [Algebra ℚ k]

/-- `Q_N(W)`. -/
noncomputable def approxInv (W : Module.End k M) (N : ℕ) : Module.End k M :=
  aeval W ((invPoly N).map (algebraMap ℚ k))

theorem approxInv_intertwine (g : M →ₗ[k] M') {W : Module.End k M} {W' : Module.End k M'}
    (h : ∀ x, g (W x) = W' (g x)) (N : ℕ) (x : M) : g (approxInv W N x) = approxInv W' N (g x) :=
  aeval_intertwine g h _ x

theorem approxInv_eigen {W : Module.End k M} {x : M} {m : ℕ} (h : W x = (m : k) • x) {N : ℕ}
    (hm : m ≤ N) : approxInv W N x = algebraMap ℚ k (m : ℚ)⁻¹ • x := by
  rw [approxInv, aeval_eigen h, ← map_natCast (algebraMap ℚ k), eval_map_algebraMap,
    aeval_algebraMap_apply_eq_algebraMap_eval, invPoly_eval hm]

end Poly

/-! ## The inverse weight on `U(L)^{⊗3}` -/

section Envelope

variable {k L : Type*} [CommRing k] [LieRing L] [LieAlgebra k L] [Algebra ℚ k]

local notation "U" => UniversalEnvelopingAlgebra k L
local notation "ιU" => UniversalEnvelopingAlgebra.ι k

/-- A submodule of `U^{⊗3}` that contains the tensors of powers is everything. -/
theorem mem_of_powers (S : Submodule k (T3 k U))
    (h : ∀ (x y z : L) (a b c : ℕ), (((ιU x : U) ^ a) ⊗ₜ[k] ((ιU y : U) ^ b)) ⊗ₜ[k] ((ιU z : U) ^ c) ∈ S)
    (f : T3 k U) : f ∈ S := by
  have h1 : ∀ (x y : L) (a b : ℕ) (w : U), (((ιU x : U) ^ a) ⊗ₜ[k] ((ιU y : U) ^ b)) ⊗ₜ[k] w ∈ S := by
    intro x y a b w
    have hw := mem_powerSpan w
    induction hw using Submodule.span_induction with
    | mem w hw => obtain ⟨⟨z, c⟩, rfl⟩ := hw; exact h x y z a b c
    | zero => rw [TensorProduct.tmul_zero]; exact S.zero_mem
    | add u v _ _ hu hv => rw [TensorProduct.tmul_add]; exact S.add_mem hu hv
    | smul r u _ hu => rw [TensorProduct.tmul_smul]; exact S.smul_mem _ hu
  have h2 : ∀ (x : L) (a : ℕ) (v w : U), (((ιU x : U) ^ a) ⊗ₜ[k] v) ⊗ₜ[k] w ∈ S := by
    intro x a v w
    have hv := mem_powerSpan v
    induction hv using Submodule.span_induction with
    | mem v hv => obtain ⟨⟨y, b⟩, rfl⟩ := hv; exact h1 x y a b w
    | zero => rw [TensorProduct.tmul_zero, TensorProduct.zero_tmul]; exact S.zero_mem
    | add u v _ _ hu hv => rw [TensorProduct.tmul_add, TensorProduct.add_tmul]; exact S.add_mem hu hv
    | smul r u _ hu =>
      rw [TensorProduct.tmul_smul, ← TensorProduct.smul_tmul']; exact S.smul_mem _ hu
  have h3 : ∀ u v w : U, (u ⊗ₜ[k] v) ⊗ₜ[k] w ∈ S := by
    intro u v w
    have hu := mem_powerSpan u
    induction hu using Submodule.span_induction with
    | mem u hu => obtain ⟨⟨x, a⟩, rfl⟩ := hu; exact h2 x a v w
    | zero => rw [TensorProduct.zero_tmul, TensorProduct.zero_tmul]; exact S.zero_mem
    | add u v _ _ hu hv => rw [TensorProduct.add_tmul, TensorProduct.add_tmul]; exact S.add_mem hu hv
    | smul r u _ hu =>
      rw [← TensorProduct.smul_tmul', ← TensorProduct.smul_tmul']; exact S.smul_mem _ hu
  induction f using TensorProduct.induction_on with
  | zero => exact S.zero_mem
  | tmul p w =>
    induction p using TensorProduct.induction_on with
    | zero => rw [TensorProduct.zero_tmul]; exact S.zero_mem
    | tmul u v => exact h3 u v w
    | add p q hp hq => rw [TensorProduct.add_tmul]; exact S.add_mem hp hq
  | add p q hp hq => exact S.add_mem hp hq

variable (k L) in
/-- The total weight on `U^{⊗3}`. -/
noncomputable def wt3 : Module.End k (T3 k U) :=
  TensorProduct.map (TensorProduct.map (wt k L) LinearMap.id) LinearMap.id +
    TensorProduct.map (TensorProduct.map LinearMap.id (wt k L)) LinearMap.id +
    TensorProduct.map LinearMap.id (wt k L)

theorem wt3_tmul (x y z : U) : wt3 k L ((x ⊗ₜ[k] y) ⊗ₜ[k] z) =
    (wt k L x ⊗ₜ[k] y) ⊗ₜ[k] z + (x ⊗ₜ[k] wt k L y) ⊗ₜ[k] z + (x ⊗ₜ[k] y) ⊗ₜ[k] wt k L z := by
  simp [wt3]

theorem wt3_powers (x y z : L) (a b c : ℕ) :
    wt3 k L ((((ιU x : U) ^ a) ⊗ₜ[k] ((ιU y : U) ^ b)) ⊗ₜ[k] ((ιU z : U) ^ c)) =
      ((a + b + c : ℕ) : k) • (((ιU x : U) ^ a) ⊗ₜ[k] ((ιU y : U) ^ b)) ⊗ₜ[k] ((ιU z : U) ^ c) := by
  rw [wt3_tmul, wt_pow, wt_pow, wt_pow, Nat.cast_add, Nat.cast_add, add_smul, add_smul,
    TensorProduct.tmul_smul, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul',
    ← TensorProduct.smul_tmul', ← TensorProduct.smul_tmul']

/-- The approximations become constant. -/
theorem exists_winv (f : T3 k U) : ∃ g : T3 k U, ∃ N₀ : ℕ, ∀ N ≥ N₀, approxInv (wt3 k L) N f = g := by
  let S : Submodule k (T3 k U) :=
    { carrier := {f | ∃ g : T3 k U, ∃ N₀ : ℕ, ∀ N ≥ N₀, approxInv (wt3 k L) N f = g}
      zero_mem' := ⟨0, 0, fun N _ => map_zero _⟩
      add_mem' := by
        rintro f f' ⟨g, M, hg⟩ ⟨g', M', hg'⟩
        exact ⟨g + g', max M M', fun N hN => by
          rw [map_add, hg N (le_trans (le_max_left _ _) hN), hg' N (le_trans (le_max_right _ _) hN)]⟩
      smul_mem' := by
        rintro r f ⟨g, M, hg⟩
        exact ⟨r • g, M, fun N hN => by rw [map_smul, hg N hN]⟩ }
  exact mem_of_powers S (fun x y z a b c =>
    ⟨_, a + b + c, fun N hN => approxInv_eigen (wt3_powers x y z a b c) hN⟩) f

theorem winv_unique {f g g' : T3 k U} (h : ∃ N₀ : ℕ, ∀ N ≥ N₀, approxInv (wt3 k L) N f = g)
    (h' : ∃ N₀ : ℕ, ∀ N ≥ N₀, approxInv (wt3 k L) N f = g') : g = g' := by
  obtain ⟨M, h⟩ := h
  obtain ⟨M', h'⟩ := h'
  exact (h _ (le_max_left M M')).symm.trans (h' _ (le_max_right M M'))

variable (k L) in
/-- **The inverse of the total weight** on the part of positive weight. -/
noncomputable def winv : T3 k U →ₗ[k] T3 k U where
  toFun f := (exists_winv f).choose
  map_add' f f' := by
    refine winv_unique (exists_winv (f + f')).choose_spec ?_
    obtain ⟨M, hg⟩ := (exists_winv f).choose_spec
    obtain ⟨M', hg'⟩ := (exists_winv f').choose_spec
    exact ⟨max M M', fun N hN => by
      rw [map_add, hg N (le_trans (le_max_left _ _) hN), hg' N (le_trans (le_max_right _ _) hN)]⟩
  map_smul' r f := by
    refine winv_unique (exists_winv (r • f)).choose_spec ?_
    obtain ⟨M, hg⟩ := (exists_winv f).choose_spec
    exact ⟨M, fun N hN => by rw [map_smul, hg N hN, RingHom.id_apply]⟩

theorem winv_eventually (f : T3 k U) : ∃ N₀ : ℕ, ∀ N ≥ N₀, approxInv (wt3 k L) N f = winv k L f :=
  (exists_winv f).choose_spec

theorem winv_powers (x y z : L) (a b c : ℕ) :
    winv k L ((((ιU x : U) ^ a) ⊗ₜ[k] ((ιU y : U) ^ b)) ⊗ₜ[k] ((ιU z : U) ^ c)) =
      algebraMap ℚ k ((a + b + c : ℕ) : ℚ)⁻¹ •
        (((ιU x : U) ^ a) ⊗ₜ[k] ((ιU y : U) ^ b)) ⊗ₜ[k] ((ιU z : U) ^ c) :=
  winv_unique (winv_eventually _)
    ⟨a + b + c, fun _ hN => approxInv_eigen (wt3_powers x y z a b c) hN⟩

/-- `winv` commutes with every endomorphism that the total weight commutes with. -/
theorem winv_comm (g : T3 k U →ₗ[k] T3 k U) (h : ∀ f, g (wt3 k L f) = wt3 k L (g f)) (f : T3 k U) :
    g (winv k L f) = winv k L (g f) := by
  obtain ⟨M, hM⟩ := winv_eventually (L := L) f
  obtain ⟨M', hM'⟩ := winv_eventually (L := L) (g f)
  rw [← hM _ (le_max_left M M'), ← hM' _ (le_max_right M M'), approxInv_intertwine g h]

/-- `winv` preserves the kernel of a map that intertwines the total weight. -/
theorem winv_ker {M' : Type*} [AddCommGroup M'] [Module k M'] (g : T3 k U →ₗ[k] M')
    (W' : Module.End k M') (h : ∀ f, g (wt3 k L f) = W' (g f)) {f : T3 k U} (hf : g f = 0) :
    g (winv k L f) = 0 := by
  obtain ⟨M, hM⟩ := winv_eventually (L := L) f
  rw [← hM M le_rfl, approxInv_intertwine g h, hf, map_zero]

variable (k L) in
/-- `ε ⊗ ε ⊗ ε`. -/
noncomputable def counit3 : T3 k U →ₐ[k] k :=
  Algebra.TensorProduct.lift (Algebra.TensorProduct.lift (counit k L) (counit k L) fun _ _ => Commute.all _ _)
    (counit k L) fun _ _ => Commute.all _ _

theorem wt3_winv (f : T3 k U) : wt3 k L (winv k L f) = f - algebraMap k (T3 k U) (counit3 k L f) := by
  let S : Submodule k (T3 k U) := LinearMap.eqLocus (wt3 k L ∘ₗ winv k L)
    (LinearMap.id - Algebra.linearMap k (T3 k U) ∘ₗ (counit3 k L).toLinearMap)
  refine mem_of_powers S (fun x y z a b c => ?_) f
  simp only [S, LinearMap.mem_eqLocus, LinearMap.comp_apply, winv_powers, map_smul, wt3_powers,
    LinearMap.sub_apply, LinearMap.id_apply, AlgHom.toLinearMap_apply, Algebra.linearMap_apply,
    counit3, Algebra.TensorProduct.lift_tmul, map_pow, counit_ι, smul_smul]
  rcases Nat.eq_zero_or_pos (a + b + c) with h | h
  · obtain ⟨⟨rfl, rfl⟩, rfl⟩ : (a = 0 ∧ b = 0) ∧ c = 0 := by omega
    simp
  · have h0 : (0 : k) ^ a * 0 ^ b * 0 ^ c = 0 := by
      rw [← pow_add, ← pow_add, zero_pow (by omega)]
    rw [h0, map_zero, sub_zero, ← map_natCast (algebraMap ℚ k), ← map_mul,
      inv_mul_cancel₀ (Nat.cast_ne_zero.2 (by omega)), map_one, one_smul]

end Envelope

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
