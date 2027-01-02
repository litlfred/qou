import CompactQuantumMetrics.OqSLWordTower

/-!
# The volume tensor and the crossings

The volume tensor of `n = N + 1` letters is `vol q σ = (-q)^(inversions σ)` on permutations and zero on
all other words.

* `Anti.eq_vol`: a `q`-antisymmetric function of `n` letters is a multiple of the volume tensor.
* `volProj_mem`: if the `q`-integers up to `n` are units, then `vol volᵗ ⊗ 1` is a combination of
  products of crossings. It is the antisymmetriser up to a unit.
* `cut_mem`: a combination of crossings, cut between two volume tensors on its first `n` letters, is a
  combination of crossings of the remaining letters.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset QExterior MulOpposite

variable {n m M : ℕ} {R : Type*} [CommRing R]

/-! ### Words cut after the first letters -/

/-- The word `σ J`. -/
def app : ∀ k, W n k → W n m → W n (m + k)
  | 0, _, J => J
  | k + 1, σ, J => con (σ 0) (app k (Fin.tail σ) J)

/-- The first `k` letters. -/
def hd : ∀ k, W n (m + k) → W n k
  | 0, _ => Fin.elim0
  | k + 1, c => con (c 0) (hd k (Fin.tail c))

/-- The letters after the first `k`. -/
def tl : ∀ k, W n (m + k) → W n m
  | 0, c => c
  | k + 1, c => tl k (Fin.tail c)

@[simp] theorem app_con (k : ℕ) (i : Fin n) (σ : W n k) (J : W n m) :
    app (k + 1) (con i σ) J = con i (app k σ J) := rfl

@[simp] theorem hd_app : ∀ (k : ℕ) (σ : W n k) (J : W n m), hd k (app k σ J) = σ
  | 0, _, _ => Subsingleton.elim _ _
  | k + 1, σ, J => by
    change con (σ 0) (hd k (app k (Fin.tail σ) J)) = σ
    rw [hd_app, con_self_tail]

@[simp] theorem tl_app : ∀ (k : ℕ) (σ : W n k) (J : W n m), tl k (app k σ J) = J
  | 0, _, _ => rfl
  | k + 1, σ, J => tl_app k (Fin.tail σ) J

theorem app_hd_tl : ∀ (k : ℕ) (c : W n (m + k)), app k (hd k c) (tl k c) = c
  | 0, _ => rfl
  | k + 1, c => by
    change con (c 0) (app k (hd k (Fin.tail c)) (tl k (Fin.tail c))) = c
    rw [app_hd_tl, con_self_tail]

theorem forall_app {k : ℕ} {P : W n (m + k) → Prop} : (∀ c, P c) ↔ ∀ σ J, P (app k σ J) :=
  ⟨fun h _ _ => h _, fun h c => app_hd_tl k c ▸ h _ _⟩

theorem sum_app {A : Type*} [AddCommMonoid A] : ∀ (k : ℕ) (f : W n (m + k) → A),
    ∑ c, f c = ∑ σ, ∑ J, f (app k σ J)
  | 0, f => by simp [app]
  | k + 1, f => by
    refine (sum_con (M := m + k) f).trans (.trans ?_ (sum_con _).symm)
    exact sum_congr rfl fun a _ => sum_app k _

/-! ### Antisymmetric functions -/

section Anti

variable {V V' : Type*} [AddCommGroup V] [Module R V] [AddCommGroup V'] [Module R V'] (q : Rˣ)

/-- `v` is `q`-antisymmetric in neighbouring letters. -/
def Anti : ∀ k, (W n k → V) → Prop
  | 0, _ => True
  | 1, _ => True
  | k + 2, v => ((∀ i J, v (con i (con i J)) = 0) ∧
      ∀ i j J, i < j → v (con j (con i J)) = -(q : R) • v (con i (con j J))) ∧
        ∀ i, Anti (k + 1) fun J => v (con i J)

theorem Anti.tail {k : ℕ} {v : W n (k + 1) → V} (h : Anti q (k + 1) v) (i : Fin n) :
    Anti q k fun J => v (con i J) := by
  cases k with
  | zero => trivial
  | succ k => exact h.2 i

theorem Anti.zero : ∀ k, Anti (V := V) (n := n) q k 0
  | 0 => trivial
  | 1 => trivial
  | k + 2 => ⟨⟨fun _ _ => rfl, fun _ _ _ _ => (smul_zero _).symm⟩, fun _ => Anti.zero (k + 1)⟩

theorem Anti.add : ∀ {k : ℕ} {v w : W n k → V}, Anti q k v → Anti q k w → Anti q k (v + w)
  | 0, _, _, _, _ => trivial
  | 1, _, _, _, _ => trivial
  | k + 2, v, w, hv, hw => ⟨⟨fun i J => by simp [hv.1.1, hw.1.1], fun i j J h => by
      simp only [Pi.add_apply, hv.1.2 i j J h, hw.1.2 i j J h, smul_add]⟩, fun i => (hv.2 i).add (hw.2 i)⟩

theorem Anti.map (f : V →ₗ[R] V') : ∀ {k : ℕ} {v : W n k → V}, Anti q k v → Anti q k fun c => f (v c)
  | 0, _, _ => trivial
  | 1, _, _ => trivial
  | k + 2, v, hv => ⟨⟨fun i J => by simp [hv.1.1], fun i j J h => by
      simp only [hv.1.2 i j J h, map_smul]⟩, fun i => (hv.2 i).map f⟩

/-- Eigenvectors of the first crossings are antisymmetric in the first letters. -/
theorem anti_of_act : ∀ {N : ℕ} (_ : 1 ≤ N → IsUnit (1 + (q : R) ^ 2)) {v : W n (m + (N + 1)) → V}
    (_ : ∀ p < N, act (g q (m + N) p) v = (q : R) • v) (J : W n m),
    Anti q (N + 1) fun σ => v (app (N + 1) σ J)
  | 0, _, _, _, _ => trivial
  | N + 1, hu, v, hv, J => by
    have h0 : ∀ i k K, -(braidDiag q i k • v (con i (con k K)) + braidSwap R i k • v (con k (con i K))) =
        (q : R) • v (con i (con k K)) := fun i k K => by
      rw [← act_tw]; exact congrFun (hv 0 (Nat.succ_pos N)) _
    refine ⟨⟨fun i σ => ?_, fun i j σ hij => ?_⟩, fun i => ?_⟩
    · simp only [app_con]
      have h := h0 i i (app N σ J)
      simp only [braidDiag, braidSwap, ite_true, zero_smul, add_zero] at h
      have h1 : (1 + (q : R) ^ 2) • v (con i (con i (app N σ J))) = 0 := by
        have h2 := congrArg ((q : R) • ·) h
        simp only [smul_neg, smul_smul, q.mul_inv, one_smul] at h2
        rw [add_smul, one_smul, sq, ← h2, add_neg_cancel]
      exact (hu (Nat.succ_pos N)).smul_eq_zero.1 h1
    · simp only [app_con]
      have h := h0 i j (app N σ J)
      simp only [braidDiag, braidSwap, hij.ne, hij.not_gt, ite_false, zero_smul, zero_add, one_smul] at h
      rw [neg_smul, ← h, neg_neg]
    · refine anti_of_act (fun _ => hu (Nat.succ_pos N)) (v := fun c => v (con i c)) (fun p hp => ?_) J
      funext c
      have h := congrFun (hv (p + 1) (Nat.succ_lt_succ hp)) (con i c)
      exact (act_up (g q (m + N) p) v i c).symm.trans h

/-- Functions that are antisymmetric in the first letters are eigenvectors of the first crossings. -/
theorem act_of_anti : ∀ {N : ℕ} {v : W n (m + (N + 1)) → V}
    (_ : ∀ J : W n m, Anti q (N + 1) fun σ => v (app (N + 1) σ J)) {p : ℕ}, p < N →
      act (g q (m + N) p) v = (q : R) • v
  | 0, _, _, _, hp => absurd hp (Nat.not_lt_zero _)
  | N + 1, v, hv, 0, _ => by
    refine funext (forall_con.2 fun i => forall_con.2 fun k => forall_app.2 fun σ J => ?_)
    refine (act_tw q v i k _).trans ?_
    have h1 := (hv J).1.1
    have h2 := (hv J).1.2
    simp only [app_con] at h1 h2
    rcases lt_trichotomy i k with h | rfl | h
    · simp [braidDiag, braidSwap, h.ne, h.not_gt, h2 i k σ h]
    · simp [h1]
    · simp only [braidDiag, braidSwap, h.ne', h, ite_true, ite_false, h2 k i σ h, one_smul, Pi.smul_apply,
        smul_smul]
      rw [show (((q⁻¹ : Rˣ) : R) - q) * -(q : R) = q * q - 1 by linear_combination -q.inv_mul]
      module
  | N + 1, v, hv, p + 1, hp => by
    refine funext (forall_con.2 fun i c => ?_)
    refine (act_up _ v i c).trans ?_
    exact congrFun (act_of_anti (v := fun c => v (con i c)) (fun J => (hv J).2 i) (Nat.lt_of_succ_lt_succ hp)) c

/-! ### The volume tensor -/

/-- The `q`-antisymmetric tensor. -/
def vol (σ : W n n) : R :=
  if Function.Injective σ then (-(q : R)) ^ inversions σ else 0

theorem vol_id : vol q (id : W n n) = 1 := by
  have h : inversions (id : Fin n → Fin n) = 0 := by
    rw [inversions, card_eq_zero, filter_eq_empty_iff]
    exact fun x _ h => lt_asymm h.1 h.2
  simp [vol, h, Function.injective_id]

theorem prod_gen_vol (σ : W n n) : (List.ofFn fun i => gen R (-(q : R)) (σ i)).prod =
    vol q σ • basis (Fin n) R (-(q : R)) univ := by
  rw [prod_gen, vol]
  split_ifs with h
  · rw [image_univ_of_surjective (Finite.surjective_of_injective h)]
  · rw [zero_smul]

theorem anti_prod_gen : ∀ (k : ℕ) (a : Ext R q n),
    Anti q k fun σ : W n k => a * (List.ofFn fun i => gen R (-(q : R)) (σ i)).prod
  | 0, _ => trivial
  | 1, _ => trivial
  | k + 2, a => by
    have h1 : ∀ i (σ : W n (k + 1)), (List.ofFn fun j => gen R (-(q : R)) (con i σ j)).prod =
        gen R (-(q : R)) i * (List.ofFn fun j => gen R (-(q : R)) (σ j)).prod := fun i σ => by
      rw [List.ofFn_succ, List.prod_cons]; rfl
    have h2 : ∀ i (σ : W n k), (List.ofFn fun j => gen R (-(q : R)) (con i σ j)).prod =
        gen R (-(q : R)) i * (List.ofFn fun j => gen R (-(q : R)) (σ j)).prod := fun i σ => by
      rw [List.ofFn_succ, List.prod_cons]; rfl
    refine ⟨⟨fun i σ => ?_, fun i j σ h => ?_⟩, fun i => ?_⟩
    · simp only [h1, h2]
      rw [← mul_assoc (gen R _ i), gen_mul_self, zero_mul, mul_zero]
    · simp only [h1, h2]
      rw [← mul_assoc (gen R _ j), gen_mul_gen h, ← mul_assoc (gen R _ i), smul_mul_assoc, mul_smul_comm]
    · simp only [h1, ← mul_assoc]
      exact anti_prod_gen (k + 1) _

theorem anti_vol : Anti q n (vol (n := n) q) := by
  have h := (anti_prod_gen (n := n) q n 1).map q ((basis (Fin n) R (-(q : R))).coord univ)
  simpa [prod_gen_vol] using h

variable (V n) in
/-- The families of antisymmetric functions, one for each length. -/
def antiFam : Submodule R (∀ k, W n k → V) where
  carrier := {Q | ∀ k, Anti q k (Q k)}
  add_mem' h h' k := (h k).add q (h' k)
  zero_mem' k := .zero q k
  smul_mem' r _ h k := (h k).map q (LinearMap.lsmul R V r)

/-- Fix the first letter. -/
def fixLetter (i : Fin n) : Module.End R (antiFam n V q) where
  toFun Q := ⟨fun k J => Q.1 (k + 1) (con i J), fun k => (Q.2 (k + 1)).tail q i⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem isQExterior_fixLetter :
    IsQExterior (-(q : R)) fun i : Fin n => op (fixLetter (V := V) q i) where
  sq i := by
    rw [← op_mul, op_eq_zero_iff]
    refine LinearMap.ext fun Q => Subtype.ext (funext fun k => funext fun J => ?_)
    exact (Q.2 (k + 2)).1.1 i J
  swap {i j} h := by
    rw [← op_mul, ← op_mul, ← op_smul]
    congr 1
    refine LinearMap.ext fun Q => Subtype.ext (funext fun k => funext fun J => ?_)
    exact (Q.2 (k + 2)).1.2 i j J h

theorem prod_fixLetter : ∀ (k : ℕ) (σ : W n k) (Q : antiFam n V q),
    ((unop (List.ofFn fun i => op (fixLetter q (σ i))).prod) Q).1 0 Fin.elim0 = Q.1 k σ
  | 0, σ, Q => by
    rw [List.ofFn_zero, List.prod_nil, Subsingleton.elim σ Fin.elim0]; rfl
  | k + 1, σ, Q => by
    rw [List.ofFn_succ, List.prod_cons, unop_mul, Module.End.mul_apply]
    exact (prod_fixLetter k (Fin.tail σ) _).trans (congrArg _ (con_self_tail σ))

/-- **An antisymmetric function of `n` letters is a multiple of the volume tensor.** -/
theorem Anti.eq_vol {v : W n n → V} (h : Anti q n v) (σ : W n n) : v σ = vol q σ • v id := by
  let Q : antiFam n V q := ⟨Pi.single n v, fun k => by
    rcases eq_or_ne k n with rfl | hk
    · rwa [Pi.single_eq_same]
    · rw [Pi.single_eq_of_ne hk]; exact .zero q k⟩
  have hQ : Q.1 n = v := Pi.single_eq_same _ _
  let t : V := ((unop (QExterior.lift _ (isQExterior_fixLetter (V := V) q) (basis (Fin n) R (-(q : R)) univ))) Q).1 0 Fin.elim0
  have key : ∀ σ, v σ = vol q σ • t := fun σ => by
    rw [← hQ, ← prod_fixLetter q n σ Q]
    have h1 := congrArg (QExterior.lift _ (isQExterior_fixLetter (V := V) q)) (prod_gen_vol q σ)
    rw [map_list_prod, List.map_ofFn, map_smul] at h1
    simp only [Function.comp_def, QExterior.lift_gen] at h1
    rw [h1]; rfl
  rw [key σ, key id, vol_id, one_smul]

end Anti

/-! ### The antisymmetriser is a crossing -/

section Hecke

open QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion QOU.BraidKnot QOU.BraidKnot.TrivialCentralIdempotent

variable (q : Rˣ)

theorem tw_symm (c d : W n (M + 2)) : ker (tw q) c d = ker (tw q) d c := by
  obtain ⟨i, c, rfl⟩ : ∃ k J, c = con k J := ⟨_, _, (con_self_tail c).symm⟩
  obtain ⟨k, J, rfl⟩ : ∃ k J, c = con k J := ⟨_, _, (con_self_tail c).symm⟩
  obtain ⟨j, d, rfl⟩ : ∃ k J, d = con k J := ⟨_, _, (con_self_tail d).symm⟩
  obtain ⟨l, K, rfl⟩ : ∃ k J, d = con k J := ⟨_, _, (con_self_tail d).symm⟩
  simp only [tw_con, eq_comm (a := K)]
  congr 3
  · by_cases h : i = j ∧ k = l
    · rw [h.1, h.2]
    · rw [ite_eq_right h, ite_eq_right fun h' => h ⟨h'.1.symm, h'.2.symm⟩]
  · by_cases h : i = l ∧ k = j
    · rw [h.1, h.2, ite_eq_left ⟨rfl, rfl⟩, ite_eq_left ⟨rfl, rfl⟩, braidSwap_comm]
    · rw [ite_eq_right h, ite_eq_right fun h' => h ⟨h'.2.symm, h'.1.symm⟩]

theorem up_symm {X : Op R n M} (h : ∀ c d, ker X c d = ker X d c) (c d : W n (M + 1)) :
    ker (up X) c d = ker (up X) d c := by
  rw [← con_self_tail c, ← con_self_tail d, up_con, up_con, h]
  simp only [eq_comm]

theorem g_symm : ∀ (M p : ℕ) (c d : W n (M + 1)), ker (g q M p) c d = ker (g q M p) d c
  | 0, _, _, _ => rfl
  | _ + 1, 0, c, d => tw_symm q c d
  | M + 1, p + 1, c, d => up_symm (g_symm M p) c d

/-- The transposed endomorphism, for the pairing `∑ u(c) v(c)` of functions on words. -/
def tr (X : Op R n M) : Op R n M := ofKer fun c d => ker X d c

@[simp] theorem ker_tr (X : Op R n M) (c d : W n M) : ker (tr X) c d = ker X d c := ker_ofKer _ _ _

@[simp] theorem tr_tr (X : Op R n M) : tr (tr X) = X := ker_ext fun _ _ => by simp

theorem tr_add (X Y : Op R n M) : tr (X + Y) = tr X + tr Y := ker_ext fun _ _ => by simp

theorem tr_smul (r : R) (X : Op R n M) : tr (r • X) = r • tr X := ker_ext fun _ _ => by simp

theorem tr_one : tr (1 : Op R n M) = 1 := ker_ext fun c d => by simp only [ker_tr, ker_one, eq_comm]

theorem tr_mul (X Y : Op R n M) : tr (X * Y) = tr Y * tr X :=
  ker_ext fun c d => by simp only [ker_tr, ker_mul, mul_comm]

theorem transpose_mem_B {X : Op R n (M + 1)} (h : X ∈ B n q M) : tr X ∈ B n q M := by
  refine Algebra.adjoin_induction (p := fun X _ => tr X ∈ B n q M) ?_ (fun r => ?_)
    (fun X Y _ _ hX hY => ?_) (fun X Y _ _ hX hY => ?_) h
  · rintro _ ⟨p, hp, rfl⟩
    have : tr (g (n := n) q M p) = g q M p :=
      ker_ext fun c d => (ker_tr _ _ _).trans (g_symm q M p d c)
    rw [this]; exact g_mem q hp
  · rw [Algebra.algebraMap_eq_smul_one, tr_smul, tr_one]
    exact Subalgebra.smul_mem _ (one_mem _) _
  · rw [tr_add]; exact add_mem hX hY
  · rw [tr_mul]; exact mul_mem hY hX

variable (n) in
/-- The Hecke algebra of `N + 1` strands acts on the first `N + 1` of `M + 1` letters. -/
noncomputable def rho {N : ℕ} (h : N ≤ M) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) N →ₐ[R] Op R n (M + 1) :=
  Hecke.lift R _ _ N (fun i => g q M i) (fun i => by rw [g_sq q (i.2.trans_le h), q.mul_inv, one_smul])
    (fun _ hi => g_braid q (hi.trans_le h)) (fun _ _ hij => (g_comm q hij).symm)

theorem rho_σ {N : ℕ} (h : N ≤ M) (i : Fin N) : rho n q h (Hecke.σ R _ _ N i) = g q M i :=
  Hecke.lift_σ ..

theorem hecke_induction {N : ℕ} {P : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) N → Prop}
    (h1 : ∀ r, P (algebraMap R _ r)) (h2 : ∀ i, P (Hecke.σ R _ _ N i)) (h3 : ∀ a b, P a → P b → P (a + b))
    (h4 : ∀ a b, P a → P b → P (a * b)) (a) : P a := by
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective R _ a
  induction a using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact h1 r
  | grade1 i => exact h2 i
  | mul a b ha hb => exact (map_mul (RingQuot.mkAlgHom R _) a b) ▸ h4 _ _ ha hb
  | add a b ha hb => exact (map_add (RingQuot.mkAlgHom R _) a b) ▸ h3 _ _ ha hb

theorem rho_mem {N : ℕ} (h : N ≤ M) (a) : rho n q h a ∈ B n q M := by
  refine hecke_induction (P := fun a => rho n q h a ∈ B n q M) q (fun r => ?_) (fun i => ?_) (fun a b ha hb => ?_) (fun a b ha hb => ?_) a
  · rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ _
  · rw [rho_σ]; exact g_mem q (i.2.trans_le h)
  · rw [map_add]; exact add_mem ha hb
  · rw [map_mul]; exact mul_mem ha hb

theorem range_rho : (rho n q (le_refl M)).range = B n q M := by
  refine le_antisymm (by rintro _ ⟨a, rfl⟩; exact rho_mem q _ a) (Algebra.adjoin_le ?_)
  rintro _ ⟨p, hp, rfl⟩
  exact ⟨Hecke.σ R _ _ M ⟨p, hp⟩, rho_σ q _ _⟩

/-- The symmetriser of the Hecke algebra, on which every crossing is `q`. -/
noncomputable def sym (N : ℕ) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) N := (toIwahoriEquiv N q).symm (TrivialCentralIdempotent.x R _ N)

theorem toIwahoriEquiv_σ {N : ℕ} (i : Fin N) : toIwahoriEquiv N q (Hecke.σ R _ _ N i) =
    ((q⁻¹ : Rˣ) : R) • QOU.Hecke.IwahoriHecke.σ R _ N i := Hecke.lift_σ ..

theorem σ_mul_sym {N : ℕ} (i : Fin N) : Hecke.σ R _ _ N i * sym q N = (q : R) • sym q N := by
  apply (toIwahoriEquiv N q).injective
  rw [map_mul, map_smul, toIwahoriEquiv_σ, sym, AlgEquiv.apply_symm_apply, smul_mul_assoc, σ_mul_x, smul_smul]
  congr 1
  linear_combination (q : R) * q.inv_mul

theorem sym_mul_σ {N : ℕ} (i : Fin N) : sym q N * Hecke.σ R _ _ N i = (q : R) • sym q N := by
  apply (toIwahoriEquiv N q).injective
  rw [map_mul, map_smul, toIwahoriEquiv_σ, sym, AlgEquiv.apply_symm_apply, mul_smul_comm, x_mul_σ, smul_smul]
  congr 1
  linear_combination (q : R) * q.inv_mul

theorem trivialRep_σ {N : ℕ} (i : Fin N) : trivialRep N q (Hecke.σ R _ _ N i) = q := Hecke.lift_σ ..

theorem mul_sym {N : ℕ} (a) : a * sym q N = trivialRep N q a • sym q N := by
  refine hecke_induction (P := fun a => a * sym q N = trivialRep N q a • sym q N) q (fun r => ?_) (fun i => ?_) (fun a b ha hb => ?_) (fun a b ha hb => ?_) a
  · rw [AlgHom.commutes, ← Algebra.smul_def]; rfl
  · rw [σ_mul_sym]; rw [trivialRep_σ]
  · rw [add_mul, map_add, ha, hb, add_smul]
  · rw [mul_assoc, hb, mul_smul_comm, ha, smul_smul, map_mul, mul_comm]

theorem trivialRep_sym (N : ℕ) : trivialRep N q (sym q N) = poincare R ((q : R) ^ 2) N := by
  have h1 := congrArg (toIwahoriEquiv N q) (mul_sym q (sym q N))
  rw [map_mul, map_smul, sym, AlgEquiv.apply_symm_apply, x_mul_x] at h1
  have h2 := congrArg (fun z => QOU.Hecke.TwBasis.orbitMap R _ N z 1) h1
  simp only [map_smul, Finsupp.smul_apply, orbitMap_x_one, smul_eq_mul, mul_one] at h2
  exact h2.symm

theorem act_rho {V : Type*} [AddCommGroup V] [Module R V] {N : ℕ} (h : N ≤ M) {v : W n (M + 1) → V}
    (hv : ∀ p < N, act (g q M p) v = (q : R) • v) (a) : act (rho n q h a) v = trivialRep N q a • v := by
  refine hecke_induction (P := fun a => act (rho n q h a) v = trivialRep N q a • v) q (fun r => ?_) (fun i => ?_) (fun a b ha hb => ?_) (fun a b ha hb => ?_) a
  · rw [AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, act_smul, act_one]; rfl
  · rw [rho_σ, hv _ i.2]; rw [trivialRep_σ]
  · rw [map_add, map_add, act_add, ha, hb, add_smul]
  · rw [map_mul, map_mul, act_mul, hb, act_smul_right, ha, smul_smul, mul_comm]

/-! ### Inserting and cutting a volume tensor -/

variable {V : Type*} [AddCommGroup V] [Module R V]

/-- `vol ⊗ w`. -/
def ins (w : W n m → V) : W n (m + n) → V := fun c => vol q (hd n c) • w (tl n c)

@[simp] theorem ins_app (w : W n m → V) (σ : W n n) (J : W n m) : ins q w (app n σ J) = vol q σ • w J := by
  rw [ins, hd_app, tl_app]

/-- The projection `vol volᵗ ⊗ 1`, up to a factor. -/
def volProj : Op R n (m + n) := ofKer fun c d => if tl n c = tl n d then vol q (hd n c) * vol q (hd n d) else 0

@[simp] theorem volProj_app (σ τ : W n n) (J K : W n m) : ker (volProj q) (app n σ J) (app n τ K) =
    if J = K then vol q σ * vol q τ else 0 := by rw [volProj, ker_ofKer, hd_app, hd_app, tl_app, tl_app]

end Hecke

section Succ

open QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion QOU.BraidKnot QOU.BraidKnot.TrivialCentralIdempotent

variable (q : Rˣ) {N : ℕ}

variable (N) in
/-- The `q`-integers `1 + q² + ⋯ + q^(2(k-1))` up to `N + 1` are units. -/
def QUnits : Prop := ∀ k : ℕ, 2 ≤ k → k ≤ N + 1 → IsUnit (∑ i ∈ range k, ((q : R) ^ 2) ^ i)

variable {q}

theorem QUnits.two (h : QUnits q N) (hN : 1 ≤ N) : IsUnit (1 + (q : R) ^ 2) := by
  simpa [sum_range_succ] using h 2 le_rfl (by omega)

variable {V : Type*} [AddCommGroup V] [Module R V]

theorem eq_vol_of_act (h : QUnits q N) {v : W (N + 1) (m + (N + 1)) → V}
    (hv : ∀ p < N, act (g q (m + N) p) v = (q : R) • v) (σ : W (N + 1) (N + 1)) (J : W (N + 1) m) :
    v (app (N + 1) σ J) = vol q σ • v (app (N + 1) id J) :=
  (anti_of_act q h.two hv J).eq_vol q σ

theorem act_ins (w : W (N + 1) m → V) {p : ℕ} (hp : p < N) :
    act (g (n := N + 1) q (m + N) p) (ins q w) = (q : R) • ins q w :=
  act_of_anti q (fun J => by
    simpa using (anti_vol (n := N + 1) q).map q (LinearMap.toSpanSingleton R V (w J))) hp

theorem isUnit_and_volProj_mem (h : QUnits q N) (m : ℕ) : IsUnit (∑ τ : W (N + 1) (N + 1), vol (R := R) q τ * vol q τ) ∧
    volProj (n := N + 1) (m := m) q ∈ B (N + 1) q (m + N) := by
  set e : Op R (N + 1) (m + N + 1) := rho (N + 1) q (Nat.le_add_left N m) (sym q N) with he
  have hχ : IsUnit (poincare R ((q : R) ^ 2) N) := by
    rw [poincare_eq_qFactGeo]; exact (isUnit_qFactGeo_iff N _).2 h
  have hl : ∀ p < N, g q (m + N) p * e = (q : R) • e := fun p hp => by
    rw [he, ← rho_σ q (Nat.le_add_left N m) ⟨p, hp⟩, ← map_mul, σ_mul_sym, map_smul]
  have hr : ∀ p < N, e * g q (m + N) p = (q : R) • e := fun p hp => by
    rw [he, ← rho_σ q (Nat.le_add_left N m) ⟨p, hp⟩, ← map_mul, sym_mul_σ, map_smul]
  have h1 : ∀ d σ J, ker e (app (N + 1) σ J) d = vol q σ * ker e (app (N + 1) id J) d := fun d σ J =>
    eq_vol_of_act h (v := fun c => ker e c d) (fun p hp => funext fun c => by
      simpa [ker_mul, act] using congrArg (ker · c d) (hl p hp)) σ J
  have h2 : ∀ c τ K, ker e c (app (N + 1) τ K) = vol q τ * ker e c (app (N + 1) id K) := fun c τ K =>
    eq_vol_of_act h (v := fun d => ker e c d) (fun p hp => funext fun d => by
      have := congrArg (ker · c d) (hr p hp)
      simp only [ker_mul, ker_smul] at this
      simp only [act, Pi.smul_apply, smul_eq_mul, ← this]
      exact sum_congr rfl fun d' _ => by rw [g_symm q _ _ d d', mul_comm]) τ K
  set S : R := ∑ τ : W (N + 1) (N + 1), vol q τ * vol q τ with hS
  have h3 : ∀ J K, S * ker e (app (N + 1) id J) (app (N + 1) id K) = if J = K then poincare R ((q : R) ^ 2) N else 0 := fun J K => by
    have h4 := congrFun (act_rho q (Nat.le_add_left N m)
      (fun p hp => act_ins (q := q) (Pi.single K (1 : R)) hp) (sym q N)) (app (N + 1) id J)
    rw [trivialRep_sym, Pi.smul_apply, ins_app, vol_id, one_smul] at h4
    have h5 : act e (ins q (Pi.single K (1 : R))) (app (N + 1) id J) = S * ker e (app (N + 1) id J) (app (N + 1) id K) := by
      refine (sum_app (N + 1) _).trans ?_
      rw [hS, sum_mul]
      refine sum_congr rfl fun τ _ => ?_
      rw [sum_eq_single K (fun L _ hL => by simp [hL]) (by simp), ins_app, h2]
      simp only [Pi.single_eq_same, smul_eq_mul, mul_one]
      ring
    rw [← h5]
    refine h4.trans ?_
    rw [Pi.single_apply]
    split_ifs <;> simp
  have h6 : volProj q = (((hχ.unit⁻¹ : Rˣ) : R) * S) • e := by
    refine ker_ext (forall_app.2 fun σ J => forall_app.2 fun τ K => ?_)
    rw [volProj_app, ker_smul, h1, h2]
    have h7 := h3 J K
    have h8 : ((hχ.unit⁻¹ : Rˣ) : R) * poincare R ((q : R) ^ 2) N = 1 := hχ.val_inv_mul
    split_ifs at h7 ⊢ with hJ
    · linear_combination (-vol q σ * vol q τ * ((hχ.unit⁻¹ : Rˣ) : R)) * h7 - vol q σ * vol q τ * h8
    · linear_combination (-vol q σ * vol q τ * ((hχ.unit⁻¹ : Rˣ) : R)) * h7
  constructor
  · have h9 := h3 (fun _ => 0) (fun _ => 0)
    rw [ite_eq_left rfl] at h9
    exact isUnit_of_mul_isUnit_left (h9 ▸ hχ)
  · rw [h6]
    exact Subalgebra.smul_mem _ (rho_mem q _ _) _

/-- **The antisymmetriser is a crossing.** -/
theorem volProj_mem (h : QUnits q N) : volProj (n := N + 1) (m := m) q ∈ B (N + 1) q (m + N) :=
  (isUnit_and_volProj_mem h m).2

/-- The squared length of the volume tensor is a unit. -/
theorem isUnit_sum_vol_sq (h : QUnits q N) : IsUnit (∑ τ : W (N + 1) (N + 1), vol (R := R) q τ * vol q τ) :=
  (isUnit_and_volProj_mem h 0).1

/-! ### The contraction with two volume tensors -/

/-- The weighted trace over the first `k` letters. -/
def ptk {n : ℕ} (q : Rˣ) : ∀ k, Op R n (m + k) →ₗ[R] Op R n m
  | 0 => LinearMap.id
  | k + 1 => ptk q k ∘ₗ pt q

theorem ptk_mem {n : ℕ} : ∀ (k : ℕ) {X : Op R n (m + k)}, X ∈ BB n q (m + k) → ptk q k X ∈ BB n q m
  | 0, _, h => h
  | k + 1, _, h => ptk_mem k (pt_mem q h)

theorem ptk_apply {n : ℕ} : ∀ (k : ℕ) (X : Op R n (m + k)) (J K : W n m),
    ker (ptk q k X) J K = ∑ σ : W n k, (∏ i, wt q (σ i)) * ker X (app k σ J) (app k σ K)
  | 0, X, J, K => by simp [ptk, app]
  | k + 1, X, J, K => by
    refine (ptk_apply k (pt q X) J K).trans ?_
    rw [sum_con, sum_comm]
    refine sum_congr rfl fun σ _ => ?_
    rw [pt_apply, mul_sum]
    refine sum_congr rfl fun a _ => ?_
    rw [Fin.prod_univ_succ]
    simp only [con_zero, con_succ, app_con]
    ring

/-- `(volᵗ ⊗ 1) X (vol ⊗ 1)`. -/
def cut {n : ℕ} (q : Rˣ) (X : Op R n (m + n)) : Op R n m :=
  ofKer fun J K => ∑ σ : W n n, ∑ τ : W n n, vol q σ * vol q τ * ker X (app n σ J) (app n τ K)

/-- The volume tensor sees each letter once, so its weight is constant. -/
theorem prod_wt_mul_vol {n : ℕ} (q : Rˣ) (σ : W n n) : (∏ i, wt (R := R) q (σ i)) * vol q σ = (∏ i : Fin n, wt q i) * vol q σ := by
  rw [vol]
  split_ifs with hσ
  · rw [(Equiv.ofBijective σ (Finite.injective_iff_bijective.1 hσ)).prod_comp (fun i => wt (R := R) q i) |>.symm]
    rfl
  · simp

theorem isUnit_prod_wt {n : ℕ} (q : Rˣ) : IsUnit (∏ i : Fin n, wt (R := R) q i) := by
  rw [IsUnit.prod_iff]; exact fun i _ => (q⁻¹).isUnit.pow _

/-- **Cutting a crossing between two volume tensors gives a crossing.** -/
theorem cut_mem (h : QUnits q N) {X : Op R (N + 1) (m + (N + 1))} (hX : X ∈ B (N + 1) q (m + N)) :
    cut q X ∈ BB (N + 1) q m := by
  have h1 := ptk_mem (q := q) (m := m) (N + 1) (mul_mem (volProj_mem h) hX)
  have hu := isUnit_prod_wt (R := R) (n := N + 1) q
  have hw := prod_wt_mul_vol (R := R) q (n := N + 1)
  have h2 : ptk q (N + 1) (volProj q * X) = (∏ i : Fin (N + 1), wt (R := R) q i) • cut q X := by
    refine ker_ext fun J K => ?_
    rw [ptk_apply, ker_smul, cut, ker_ofKer, sum_comm, mul_sum]
    refine sum_congr rfl fun σ _ => ?_
    have h3 : ker (volProj q * X : Op R (N + 1) (m + (N + 1))) (app (N + 1) σ J) (app (N + 1) σ K) =
        ∑ τ, vol q σ * vol q τ * ker X (app (N + 1) τ J) (app (N + 1) σ K) := by
      rw [ker_mul]
      refine (sum_app (N + 1) _).trans (sum_congr rfl fun τ _ => ?_)
      simp
    rw [h3, mul_sum, mul_sum]
    refine sum_congr rfl fun τ _ => ?_
    linear_combination (vol q τ * ker X (app (N + 1) τ J) (app (N + 1) σ K)) * hw σ
  have h4 : cut q X = ((hu.unit⁻¹ : Rˣ) : R) • ptk q (N + 1) (volProj q * X) := by
    rw [h2, smul_smul, hu.val_inv_mul, one_smul]
  rw [h4]
  exact Subalgebra.smul_mem _ h1 _

end Succ

end QOU.AlgebraicSubstrate.OqMat.WordTower
