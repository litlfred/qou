import BraidKnotOctonion.QuantumMatrixColumnAction
import BraidKnotOctonion.SkewSum

/-!
# Polynomials as quantum symmetric tensors

`P` is the space of polynomials in `x₀, …, x_n`, with the action of `U_q(𝔤𝔩_{n+1})` by the root vectors `rootVec`. The
`q`-derivatives are

  `∂_l x^a = [a_l] q^{−Σ_{i>l} a_i} x^{a − ε_l}`.

Let `U = V ⊕ R`, with `V` of rank `n+1` and a trivial letter. For `N` factors, `jw N : P → U^{⊗N}` sends `φ` to the
function of words

  `w ↦ (∂_{w_N} ⋯ ∂_{w_1} φ)(0)`,

where the trivial letter stands for the projection to degree `0`, and the real letter `n − l` for `∂_l`. So a polynomial
of degree `r ≤ N` becomes a `q`-symmetric tensor in the first `r` factors.

* `dOp_E`, `dOp_F`, …: the derivatives and the generators of `U_q(𝔤𝔩_{n+1})`;
* **`jw_E`**, **`jw_F`**: `jw` is a map of `U_q(𝔤𝔩_{n+1})`-modules, for the coproduct on `U^{⊗N}`;
* **`braid_jw`** (in `InitialWords.lean`): Jimbo's braiding of two factors acts on the tensors of degree `N` by `q`;
* `jw_injective`: `jw N` is injective on polynomials of degree at most `N` if the quantum integers are units.

No factorial is divided out. Base ring: any commutative ring.

-- Ref: [jimbo1986]; [toledano-laredo2000] §5.
-/

set_option autoImplicit false
set_option linter.unnecessarySeqFocus false

namespace QOU.SchurWeyl.SymWords

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
  QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SkewSum QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg

variable {R : Type*} [CommRing R] {q qi : R} {n : ℕ}

/-! ### The derivatives -/

/-- **The `q`-derivative** `∂_l`. -/
noncomputable def dOp (q qi : R) (n l : ℕ) : Module.End R (Fock R n) :=
  monOp (dn l) fun a => qintOf q qi (ev l a) * qi ^ above l a

/-- The projection to the constants. -/
noncomputable def cst (R : Type*) [CommRing R] (n : ℕ) : Module.End R (Fock R n) :=
  monOp id fun a => if ∑ l, a l = 0 then 1 else 0

theorem ext_mon {M : Type*} [AddCommGroup M] [Module R M] {f g : Fock R n →ₗ[R] M}
    (h : ∀ a, f (Finsupp.single a 1) = g (Finsupp.single a 1)) : f = g :=
  Finsupp.lhom_ext' fun a => LinearMap.ext_ring (h a)

theorem smul_mon_congr {c c' : R} {a a' : Fin (n + 1) → ℕ} {x y : ℕ}
    (hx : x = 0 → c = 0 ∧ c' = 0) (hy : y = 0 → c = 0 ∧ c' = 0) (h : x ≠ 0 → y ≠ 0 → c = c' ∧ a = a') :
    c • (Finsupp.single a 1 : Fock R n) = c' • Finsupp.single a' 1 := by
  by_cases h0 : x = 0
  · rw [(hx h0).1, (hx h0).2, zero_smul, zero_smul]
  by_cases h1 : y = 0
  · rw [(hy h1).1, (hy h1).2, zero_smul, zero_smul]
  obtain ⟨rfl, rfl⟩ := h h0 h1; rfl

/-- `E_p`. -/
noncomputable abbrev eOp (q qi : R) (n p : ℕ) : Module.End R (Fock R n) := rootVec q qi q n p (p + 1)

/-- `F_p`. -/
noncomputable abbrev fOp (q qi : R) (n p : ℕ) : Module.End R (Fock R n) := rootVec q qi qi n (p + 1) p

theorem dOp_mon (l : ℕ) (a : Fin (n + 1) → ℕ) : dOp q qi n l (Finsupp.single a 1) =
    (qintOf q qi (ev l a) * qi ^ above l a) • Finsupp.single (dn l a) 1 := monOp_single _ _ _

theorem cst_mon (a : Fin (n + 1) → ℕ) : cst R n (Finsupp.single a 1) =
    (if ∑ l, a l = 0 then (1 : R) else 0) • Finsupp.single a 1 := monOp_single _ _ _

theorem eOp_mon (p : ℕ) (a : Fin (n + 1) → ℕ) : eOp q qi n p (Finsupp.single a 1) =
    qintOf q qi (ev (p + 1) a) • Finsupp.single (up p (dn (p + 1) a)) 1 := by
  rw [eOp, rootVec, monOp_single, between_succ, pow_zero, mul_one]

theorem fOp_mon (p : ℕ) (a : Fin (n + 1) → ℕ) : fOp q qi n p (Finsupp.single a 1) =
    qintOf q qi (ev p a) • Finsupp.single (up (p + 1) (dn p a)) 1 := by
  rw [fOp, rootVec, monOp_single, between_comm, between_succ, pow_zero, mul_one]

theorem colK_mon (p : ℕ) (a : Fin (n + 1) → ℕ) : colK q qi n p (Finsupp.single a 1) =
    (q ^ ev p a * qi ^ ev (p + 1) a) • Finsupp.single a 1 := monOp_single _ _ _

section Generators

variable {p : ℕ} (hp : p + 1 < n + 1)

include hp

theorem dOp_E {l : ℕ} (hl : l < n + 1) (h : l ≠ p) : dOp q qi n l * eOp q qi n p = eOp q qi n p * dOp q qi n l := by
  refine ext_mon fun a => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, eOp_mon, map_smul, dOp_mon, dOp_mon, map_smul, eOp_mon, smul_smul,
    smul_smul, ev_left _ hp, if_neg h, ev_dn _ hl]
  by_cases h2 : l = p + 1
  · subst h2
    rw [if_pos rfl, if_pos rfl]
    refine smul_mon_congr (x := ev (p + 1) a) (y := ev (p + 1) a) (fun h => ?_) (fun h => ?_) fun h h' => ⟨?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [above_left _ hp (by omega) h]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · rw [if_neg h2, if_neg (Ne.symm h2), Nat.sub_zero]
    refine smul_mon_congr (x := ev (p + 1) a) (y := ev l a) (fun h => ?_) (fun h => ?_) fun h0 h' => ⟨?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [above_left _ hp h h0]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega

theorem dOp_E_self : dOp q qi n p * eOp q qi n p = eOp q qi n p * dOp q qi n p +
    colK q qi n p * dOp q qi n (p + 1) := by
  refine ext_mon fun a => ?_
  rw [Module.End.mul_apply, LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply, eOp_mon, map_smul, dOp_mon,
    dOp_mon, dOp_mon, map_smul, map_smul, eOp_mon, colK_mon, smul_smul, smul_smul, smul_smul, ev_left _ hp, if_pos rfl,
    ev_dn _ (by omega), if_neg (by omega), Nat.sub_zero, ev_dn _ hp, ev_dn _ hp, if_neg (by omega), if_pos rfl, Nat.sub_zero]
  by_cases h0 : ev (p + 1) a = 0
  · rw [h0, qintOf_zero]; simp
  have hab : above p (up p (dn (p + 1) a)) + 1 = above p a := by
    have := above_dn a hp p h0
    rw [above_up _ (by omega)]; rw [if_pos (by omega)] at this; rw [if_neg (lt_irrefl _)]; omega
  have e1 : dn p (up p (dn (p + 1) a)) = dn (p + 1) a := dn_up_self _ _
  have h2 : above p a = ev (p + 1) a + above (p + 1) a := above_eq a p
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h0
  have e2 : above p (up p (dn (p + 1) a)) = m + above (p + 1) a := by omega
  rw [e1, e2, h2, hm, Nat.succ_eq_add_one, Nat.add_sub_cancel]
  by_cases h3 : ev p a = 0
  · rw [h3, qintOf_zero, zero_mul, zero_mul, zero_smul, zero_add, zero_add]
    refine congrArg (fun r : R => r • (Finsupp.single _ (1 : R) : Fock R n)) ?_
    simp [qintOf]; ring
  · have e3 : up p (dn (p + 1) (dn p a)) = dn (p + 1) a := by
      rw [dn_dn_comm, up_dn_self _ (by omega)]
      rw [ev_dn _ hp, if_neg (by omega), Nat.sub_zero]; exact h3
    rw [e3, ← add_smul]
    refine congrArg (fun r : R => r • (Finsupp.single _ (1 : R) : Fock R n)) ?_
    rw [qintOf_succ q qi (ev p a)]
    ring

theorem dOp_K (x y : R) {l : ℕ} (hl : l < n + 1) : dOp q qi n l * colK x y n p =
    (if l = p then x else if l = p + 1 then y else 1) • (colK x y n p * dOp q qi n l) := by
  refine ext_mon fun a => ?_
  rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, colK_mon, map_smul, dOp_mon, map_smul, colK_mon,
    smul_smul, smul_smul, smul_smul, ev_dn _ hl, ev_dn _ hl]
  refine congrArg (· • _) ?_
  by_cases h0 : ev l a = 0
  · rw [h0, qintOf_zero]; ring
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h0
  by_cases e : l = p
  · subst e
    rw [if_pos rfl, if_pos rfl, if_neg (by omega), Nat.sub_zero, hm, Nat.succ_eq_add_one, Nat.add_sub_cancel]; ring
  by_cases e' : l = p + 1
  · subst e'
    rw [if_neg (by omega), if_pos rfl, if_neg (by omega), if_pos rfl, Nat.sub_zero, hm, Nat.succ_eq_add_one,
      Nat.add_sub_cancel]; ring
  · rw [if_neg e, if_neg e', if_neg (Ne.symm e), if_neg (Ne.symm e'), Nat.sub_zero, Nat.sub_zero]; ring

theorem dOp_F {l : ℕ} (hl : l < n + 1) (h : l ≠ p + 1) : dOp q qi n l * fOp q qi n p =
    (if l = p then qi else 1) • (fOp q qi n p * dOp q qi n l) := by
  refine ext_mon fun a => ?_
  rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, fOp_mon, map_smul, dOp_mon, dOp_mon, map_smul,
    fOp_mon, smul_smul, smul_smul, smul_smul, ev_right _ hp, if_neg h, ev_dn _ hl]
  by_cases h2 : l = p
  · subst h2
    rw [if_pos rfl, if_pos rfl, if_pos rfl]
    refine smul_mon_congr (x := ev l a) (y := ev l a) (fun h => ?_) (fun h => ?_) fun h h' => ⟨?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · have := above_dn a hl l h
      rw [above_up _ hp, if_pos (by omega)]; rw [if_neg (lt_irrefl _)] at this
      rw [show above l (dn l a) = above l a by omega]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · rw [if_neg h2, if_neg h2, if_neg (Ne.symm h2), Nat.sub_zero]
    refine smul_mon_congr (x := ev p a) (y := ev l a) (fun h => ?_) (fun h => ?_) fun h0 h' => ⟨?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [above_right _ hp h2 h0]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega

theorem dOp_F_self : dOp q qi n (p + 1) * fOp q qi n p = q • (fOp q qi n p * dOp q qi n (p + 1)) +
    dOp q qi n p := by
  refine ext_mon fun a => ?_
  rw [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, fOp_mon, map_smul, dOp_mon,
    dOp_mon, dOp_mon, map_smul, fOp_mon, smul_smul, smul_smul, smul_smul, ev_right _ hp, if_pos rfl,
    ev_dn _ hp, if_neg (by omega), Nat.sub_zero]
  by_cases h0 : ev p a = 0
  · rw [h0, qintOf_zero]; simp
  have e1 : dn (p + 1) (up (p + 1) (dn p a)) = dn p a := dn_up_self _ _
  have h2 : above p a = ev (p + 1) a + above (p + 1) a := above_eq a p
  have hab : above (p + 1) (up (p + 1) (dn p a)) = above (p + 1) a := by
    rw [above_up_of_le _ le_rfl, above_dn_of_le _ (by omega)]
  rw [e1, hab, h2]
  by_cases h3 : ev (p + 1) a = 0
  · rw [h3, qintOf_zero]
    simp only [zero_mul, mul_zero, zero_smul, zero_add]
    refine congrArg (fun r : R => r • (Finsupp.single _ (1 : R) : Fock R n)) ?_
    simp [qintOf]
  · have e3 : up (p + 1) (dn p (dn (p + 1) a)) = dn p a := by
      rw [dn_dn_comm, up_dn_self _ hp]
      rw [ev_dn _ (by omega), if_neg (by omega), Nat.sub_zero]; exact h3
    rw [e3, ← add_smul]
    refine congrArg (fun r : R => r • (Finsupp.single _ (1 : R) : Fock R n)) ?_
    rw [qintOf_succ']; ring

omit hp in
theorem ev_eq_zero {a : Fin (n + 1) → ℕ} (h : ∑ l, a l = 0) (l : ℕ) : ev l a = 0 :=
  Finset.sum_eq_zero fun i hi => by rw [Finset.sum_eq_zero_iff.1 h i hi, ite_self]

omit hp in
theorem move_cst {i j : ℕ} (hi : i < n + 1) (u : R) :
    cst R n * rootVec q qi u n i j = 0 ∧ rootVec q qi u n i j * cst R n = 0 := by
  constructor <;> refine ext_mon fun a => ?_ <;> rw [Module.End.mul_apply, LinearMap.zero_apply]
  · rw [rootVec, monOp_single, map_smul, cst_mon, if_neg (by rw [sum_up i hi]; omega), zero_smul, smul_zero]
  · rw [cst_mon, map_smul, rootVec, monOp_single]
    split_ifs with h
    · rw [ev_eq_zero h, qintOf_zero, zero_mul, zero_smul, smul_zero]
    · rw [zero_smul]

omit hp in
theorem cst_K (x y : R) : cst R n * colK x y n p = colK x y n p * cst R n := by
  refine ext_mon fun a => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, colK_mon, map_smul, cst_mon, map_smul, colK_mon, smul_comm]

end Generators

/-! ### The word of a polynomial -/

/-- The operator of a letter: `∂_l` for the real letter `n − l`, the projection to the constants for the trivial one. -/
noncomputable def lop (q qi : R) (n : ℕ) (c : Fin (n + 2)) : Module.End R (Fock R n) :=
  if c = Fin.last (n + 1) then cst R n else dOp q qi n (n - c)

/-- **`φ ↦ (w ↦ (∂_{w_N} ⋯ ∂_{w_1} φ)(0))`.** -/
noncomputable def jw (q qi : R) (n : ℕ) : ∀ N : ℕ, Fock R n →ₗ[R] Tensor R (n + 2) N
  | 0 => LinearMap.pi fun _ => Finsupp.lapply 0
  | N + 1 => LinearMap.pi fun w => (LinearMap.proj (Fin.tail w)).comp (jw q qi n N ∘ₗ lop q qi n (w 0))

theorem jw_zero (φ : Fock R n) (w) : jw q qi n 0 φ w = φ 0 := rfl

theorem jw_succ (N : ℕ) (φ : Fock R n) (w : Fin (N + 1) → Fin (n + 2)) :
    jw q qi n (N + 1) φ w = jw q qi n N (lop q qi n (w 0) φ) (Fin.tail w) := rfl

/-- The letter of the variable `x_l`. -/
def lt (n l : ℕ) : Fin (n + 2) := ⟨n - l, by omega⟩

theorem lop_lt {l : ℕ} (h : l ≤ n) : lop q qi n (lt n l) = dOp q qi n l := by
  rw [lop, if_neg (fun e => by have := congrArg Fin.val e; simp [lt] at this; omega)]
  exact congrArg _ (by simp only [lt]; omega)

theorem lop_last : lop q qi n (Fin.last (n + 1)) = cst R n := if_pos rfl

theorem letter_cases (c : Fin (n + 2)) : c = Fin.last (n + 1) ∨ ∃ l, l ≤ n ∧ c = lt n l := by
  by_cases h : c = Fin.last (n + 1)
  · exact Or.inl h
  · have h' : (c : ℕ) ≠ n + 1 := fun e => h (Fin.ext e)
    exact Or.inr ⟨n - c, by omega, Fin.ext (by have := c.2; simp only [lt]; omega)⟩

theorem lt_inj {l l' : ℕ} (h : l ≤ n) (h' : l' ≤ n) : lt n l = lt n l' ↔ l = l' :=
  ⟨fun e => by have := congrArg Fin.val e; simp only [lt] at this; omega, fun e => by rw [e]⟩

theorem lt_ne_last (l : ℕ) : lt n l ≠ Fin.last (n + 1) := fun e => by
  have := congrArg Fin.val e; simp [lt] at this; omega

/-! ### A map of modules -/

section Module

variable {X G : Module.End R (Fock R n)} {u v : Fin (n + 2)} {g h : Fin (n + 2) → R}

omit [CommRing R] in
theorem succEmb_val (N : ℕ) (x : Fin N) : ((Fin.succEmb N x : Fin (N + 1)) : ℕ) = 1 + x := by simp [add_comm]

/-- An operator on all factors but the first. -/
theorem siteEnd_succ {N d : ℕ} (Y : Module.End R (Tensor R d N)) (ψ : Tensor R d (N + 1)) (w : Fin (N + 1) → Fin d) :
    siteEnd (Fin.succEmb N) Y ψ w = Y (fun b => ψ (Fin.cons (w 0) b)) (Fin.tail w) := by
  rw [siteEnd_apply]
  refine congrArg (fun z => Y z _) (funext fun b => congrArg ψ ((repl_eq_iff _).2 ⟨fun x hx => ?_, rfl⟩))
  obtain rfl : x = 0 := by
    by_contra e
    exact hx (x.pred e) (Fin.succ_pred x e)
  rfl

/-- On the first factor and on the others. -/
theorem skew_succ (N : ℕ) (ψ : Tensor R (n + 2) (N + 1)) (w : Fin (N + 1) → Fin (n + 2)) :
    (skew u v g h 0 (N + 1) : Module.End R (Tensor R (n + 2) (N + 1))) ψ w =
      (if w 0 = v then (grp g 0 N : Module.End R (Tensor R (n + 2) N)) (fun b => ψ (Fin.cons u b)) (Fin.tail w) else 0) +
        h (w 0) * (skew u v g h 0 N : Module.End R (Tensor R (n + 2) N)) (fun b => ψ (Fin.cons (w 0) b)) (Fin.tail w) := by
  have hι := succEmb_val N
  rw [skew, LinearMap.add_apply, Pi.add_apply, Module.End.mul_apply, Module.End.mul_apply,
    show (grp g (0 + 1) N : Module.End R (Tensor R (n + 2) (N + 1))) = siteEnd (Fin.succEmb N) (grp g 0 N) from
      (siteEnd_grp _ hι N 0 (by omega)).symm,
    show (skew u v g h (0 + 1) N : Module.End R (Tensor R (n + 2) (N + 1))) = siteEnd (Fin.succEmb N) (skew u v g h 0 N) from
      (siteEnd_skew _ hι N 0 (by omega)).symm, mvAt, dgAt, dif_pos (Nat.succ_pos N), dif_pos (Nat.succ_pos N)]
  refine congrArg₂ (· + ·) ?_ (congrArg _ (siteEnd_succ _ _ _))
  change (if w 0 = v then _ else _) = _
  refine if_congr Iff.rfl ?_ rfl
  rw [siteEnd_succ]
  have e1 : Function.update w (⟨0, Nat.succ_pos N⟩ : Fin (N + 1)) u 0 = u := Function.update_self _ _ _
  have e2 : Fin.tail (Function.update w (⟨0, Nat.succ_pos N⟩ : Fin (N + 1)) u) = Fin.tail w :=
    funext fun x => Function.update_of_ne (Fin.succ_ne_zero x) _ _
  rw [e1, e2]

theorem grp_succ (N : ℕ) (ψ : Tensor R (n + 2) (N + 1)) (w : Fin (N + 1) → Fin (n + 2)) :
    (grp g 0 (N + 1) : Module.End R (Tensor R (n + 2) (N + 1))) ψ w =
      g (w 0) * (grp g 0 N : Module.End R (Tensor R (n + 2) N)) (fun b => ψ (Fin.cons (w 0) b)) (Fin.tail w) := by
  rw [grp, Module.End.mul_apply, show (grp g (0 + 1) N : Module.End R (Tensor R (n + 2) (N + 1))) =
    siteEnd (Fin.succEmb N) (grp g 0 N) from (siteEnd_grp _ (succEmb_val N) N 0 (by omega)).symm, dgAt,
    dif_pos (Nat.succ_pos N)]
  exact congrArg _ (siteEnd_succ _ _ _)

/-- **`jw` carries `G` to `g ⊗ … ⊗ g`.** -/
theorem jw_grp (hG : ∀ c, lop q qi n c * G = g c • (G * lop q qi n c)) (h0 : ∀ φ, G φ 0 = φ 0) :
    ∀ N φ, jw q qi n N (G φ) = (grp g 0 N : Module.End R (Tensor R (n + 2) N)) (jw q qi n N φ)
  | 0, φ => funext fun _ => h0 φ
  | N + 1, φ => funext fun w => by
    rw [grp_succ, jw_succ, ← Module.End.mul_apply, hG, LinearMap.smul_apply, map_smul, Module.End.mul_apply,
      jw_grp hG h0 N]
    rfl

/-- **`jw` carries `X` to `Σ_i h ⊗ … ⊗ x_i ⊗ … ⊗ g`.** -/
theorem jw_skew (hG : ∀ c, lop q qi n c * G = g c • (G * lop q qi n c)) (h0 : ∀ φ, G φ 0 = φ 0)
    (hX : ∀ c, lop q qi n c * X = h c • (X * lop q qi n c) + if c = v then G * lop q qi n u else 0)
    (h0' : ∀ φ, X φ 0 = 0) :
    ∀ N φ, jw q qi n N (X φ) = (skew u v g h 0 N : Module.End R (Tensor R (n + 2) N)) (jw q qi n N φ)
  | 0, φ => funext fun _ => h0' φ
  | N + 1, φ => funext fun w => by
    rw [skew_succ, jw_succ, ← Module.End.mul_apply, hX, LinearMap.add_apply, map_add, Pi.add_apply, LinearMap.smul_apply,
      map_smul, Module.End.mul_apply, jw_skew hG h0 hX h0' N, add_comm]
    refine congrArg₂ (· + ·) ?_ rfl
    split_ifs with e
    · rw [Module.End.mul_apply, jw_grp hG h0]; rfl
    · rw [LinearMap.zero_apply, map_zero]; rfl

end Module

section Generators

variable {p : ℕ} (hp : p + 1 < n + 1) (h1 : q * qi = 1)

theorem rootVec_zero (u : R) {i j : ℕ} (hi : i < n + 1) (φ : Fock R n) : rootVec q qi u n i j φ 0 = 0 := by
  have h : Finsupp.lapply (R := R) 0 ∘ₗ rootVec q qi u n i j = 0 := ext_mon fun a => by
    rw [LinearMap.comp_apply, rootVec, monOp_single, map_smul]
    refine (congrArg _ (Finsupp.single_eq_of_ne fun e => ?_)).trans (smul_zero _)
    have := congrFun e ⟨i, hi⟩
    rw [up, if_pos rfl] at this
    simp at this
  exact LinearMap.congr_fun h φ

theorem colK_zero (x y : R) (φ : Fock R n) : colK x y n p φ 0 = φ 0 := by
  have h : Finsupp.lapply (R := R) 0 ∘ₗ colK x y n p = Finsupp.lapply 0 := ext_mon fun a => by
    rw [LinearMap.comp_apply, colK_mon, map_smul]
    by_cases e : a = 0
    · subst e
      have : ∀ l, ev l (0 : Fin (n + 1) → ℕ) = 0 := fun l => ev_eq_zero (by simp) l
      rw [this, this, pow_zero, pow_zero, mul_one, one_smul]
    · rw [show Finsupp.lapply (R := R) 0 (Finsupp.single a (1 : R)) = 0 from Finsupp.single_eq_of_ne (Ne.symm e), smul_zero]
  exact LinearMap.congr_fun h φ

include hp

/-- `K` at each letter. -/
theorem lop_K (x y : R) (c : Fin (n + 2)) : lop q qi n c * colK x y n p =
    tor x y (lt n (p + 1)) (lt n p) c • (colK x y n p * lop q qi n c) := by
  rcases letter_cases c with rfl | ⟨l, hl, rfl⟩
  · rw [lop_last, cst_K, tor, if_neg (lt_ne_last _).symm, if_neg (lt_ne_last _).symm, one_smul]
  · rw [lop_lt hl, dOp_K hp x y (by omega), tor]
    simp only [lt_inj hl (show p ≤ n by omega), lt_inj hl (show p + 1 ≤ n by omega)]

/-- **`jw` is a map of modules: `E_p`.** -/
theorem jw_E (N : ℕ) (φ : Fock R n) : jw q qi n N (eOp q qi n p φ) =
    (skew (lt n (p + 1)) (lt n p) (tor q qi (lt n (p + 1)) (lt n p)) (fun _ => 1) 0 N :
      Module.End R (Tensor R (n + 2) N)) (jw q qi n N φ) := by
  refine jw_skew (G := colK q qi n p) (lop_K hp q qi) (colK_zero q qi) (fun c => ?_) (rootVec_zero _ (by omega)) N φ
  rw [one_smul]
  rcases letter_cases c with rfl | ⟨l, hl, rfl⟩
  · rw [lop_last, if_neg (lt_ne_last _).symm, add_zero, (move_cst (by omega) _).1, (move_cst (by omega) _).2]
  · rw [lop_lt hl, lop_lt (by omega), if_congr (lt_inj hl (by omega)) rfl rfl]
    split_ifs with e
    · subst e; exact dOp_E_self hp
    · rw [add_zero]; exact dOp_E hp (by omega) e

/-- **`jw` is a map of modules: `F_p`.** -/
theorem jw_F (N : ℕ) (φ : Fock R n) : jw q qi n N (fOp q qi n p φ) =
    (skew (lt n p) (lt n (p + 1)) (fun _ => 1) (tor q qi (lt n p) (lt n (p + 1))) 0 N :
      Module.End R (Tensor R (n + 2) N)) (jw q qi n N φ) := by
  refine jw_skew (G := 1) (fun c => ?_) (fun _ => rfl) (fun c => ?_) (rootVec_zero _ (by omega)) N φ
  · rw [mul_one, one_mul, one_smul]
  rcases letter_cases c with rfl | ⟨l, hl, rfl⟩
  · rw [lop_last, if_neg (lt_ne_last _).symm, add_zero, (move_cst (by omega) _).1, (move_cst (by omega) _).2, smul_zero]
  · rw [lop_lt hl, lop_lt (by omega), if_congr (lt_inj hl (by omega)) rfl rfl, tor, one_mul]
    simp only [lt_inj hl (show p ≤ n by omega), lt_inj hl (show p + 1 ≤ n by omega)]
    split_ifs with e
    · subst e; exact dOp_F_self hp
    · subst_vars; rw [add_zero, dOp_F hp (by omega) (by omega), if_pos rfl]
    · rw [add_zero, dOp_F hp (by omega) (by omega), if_neg (by omega)]

/-- `jw` carries `K_p` to its tensor power. -/
theorem jw_K (N : ℕ) (φ : Fock R n) : jw q qi n N (colK q qi n p φ) =
    (grp (tor q qi (lt n (p + 1)) (lt n p)) 0 N : Module.End R (Tensor R (n + 2) N)) (jw q qi n N φ) :=
  jw_grp (lop_K hp q qi) (colK_zero q qi) N φ

/-- `jw` carries `K_p⁻¹` to its tensor power. -/
theorem jw_Kinv (N : ℕ) (φ : Fock R n) : jw q qi n N (colK qi q n p φ) =
    (grp (tor q qi (lt n p) (lt n (p + 1))) 0 N : Module.End R (Tensor R (n + 2) N)) (jw q qi n N φ) := by
  refine jw_grp (fun c => (lop_K hp qi q c).trans (congrArg (· • _) ?_)) (colK_zero qi q) N φ
  have : lt n p ≠ lt n (p + 1) := fun e => by have := (lt_inj (by omega) (by omega)).1 e; omega
  rw [tor, tor]
  split_ifs with e e' <;> first | rfl | exact absurd (e.symm.trans e') this

end Generators

/-! ### Jimbo's braiding -/

/-- The derivatives commute up to `q`. -/
theorem dOp_dOp (h1 : q * qi = 1) {l l' : ℕ} (h : l < l') (hl : l' < n + 1) :
    dOp q qi n l * dOp q qi n l' = q • (dOp q qi n l' * dOp q qi n l) := by
  refine ext_mon fun a => ?_
  rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, dOp_mon, map_smul, dOp_mon, dOp_mon, map_smul,
    dOp_mon, smul_smul, smul_smul, smul_smul, ev_dn _ hl, ev_dn _ (by omega), if_neg (by omega), if_neg (by omega),
    Nat.sub_zero, Nat.sub_zero, dn_dn_comm]
  refine congrArg (fun r : R => r • (Finsupp.single _ (1 : R) : Fock R n)) ?_
  by_cases h0 : ev l' a = 0
  · rw [h0, qintOf_zero]; ring
  have e1 := above_dn a hl l h0
  rw [if_pos h] at e1
  rw [above_dn_of_le a h.le, ← e1, pow_succ]
  linear_combination -(qintOf q qi (ev l' a) * qi ^ above l' a * qintOf q qi (ev l a) * qi ^ above l (dn l' a)) * h1

/-- **Two neighbouring real letters in the word**: exchanging an ascent multiplies by `q⁻¹`. -/
theorem jw_swap (h1 : q * qi = 1) : ∀ (N : ℕ) (j : Fin N) (φ : Fock R n) (w : Fin (N + 1) → Fin (n + 2)),
    w j.castSucc < w j.succ → w j.succ ≠ Fin.last (n + 1) →
      jw q qi n (N + 1) φ w = q * jw q qi n (N + 1) φ (w ∘ Equiv.swap j.castSucc j.succ)
  | 0, j, _, _, _, _ => j.elim0
  | N + 1, j, φ, w, hw, hr => by
    refine Fin.cases (fun hw hr => ?_) (fun j hw hr => ?_) j hw hr
    · have e0 : (w ∘ Equiv.swap (Fin.castSucc (0 : Fin (N + 1))) (Fin.succ 0)) 0 = w 1 := congrArg w (Equiv.swap_apply_left _ _)
      have e1 : (w ∘ Equiv.swap (Fin.castSucc (0 : Fin (N + 1))) (Fin.succ 0)) 1 = w 0 := congrArg w (Equiv.swap_apply_right _ _)
      have e2 : Fin.tail (Fin.tail (w ∘ Equiv.swap (Fin.castSucc (0 : Fin (N + 1))) (Fin.succ 0))) = Fin.tail (Fin.tail w) :=
        funext fun x => congrArg w (Equiv.swap_apply_of_ne_of_ne (Fin.succ_ne_zero _)
          fun e => Fin.succ_ne_zero x (Fin.succ_injective _ e))
      rw [jw_succ, jw_succ, jw_succ, jw_succ, e0, e2]
      change jw q qi n N (lop q qi n (w 1) (lop q qi n (w 0) φ)) _ =
        q * jw q qi n N (lop q qi n ((w ∘ Equiv.swap (Fin.castSucc (0 : Fin (N + 1))) (Fin.succ 0)) 1) (lop q qi n (w 1) φ)) _
      rw [e1]
      change w 0 < w 1 at hw
      change w 1 ≠ _ at hr
      rcases letter_cases (w 1) with e | ⟨l, hl, e⟩
      · exact absurd e hr
      rcases letter_cases (w 0) with e' | ⟨l', hl', e'⟩
      · rw [e'] at hw; exact absurd hw (Fin.le_last _).not_gt
      rw [e, e', lop_lt hl, lop_lt hl', ← Module.End.mul_apply, dOp_dOp h1 ?_ (by omega), LinearMap.smul_apply, map_smul]
      · rfl
      · rw [e, e', Fin.lt_def] at hw; simp only [lt] at hw; omega
    · have e0 : (w ∘ Equiv.swap j.succ.castSucc j.succ.succ) 0 = w 0 :=
        congrArg w (Equiv.swap_apply_of_ne_of_ne (Fin.castSucc_ne_zero_iff.2 (Fin.succ_ne_zero j)).symm (Fin.succ_ne_zero _).symm)
      have e2 : Fin.tail (w ∘ Equiv.swap j.succ.castSucc j.succ.succ) = Fin.tail w ∘ Equiv.swap j.castSucc j.succ :=
        funext fun x => by
          change w (Equiv.swap (Fin.succ j.castSucc) j.succ.succ x.succ) = w (Fin.succ _)
          rw [(Fin.succ_injective _).swap_apply]
      rw [jw_succ (N + 1) φ w, jw_succ (N + 1) φ (_ ∘ _), e0, e2]
      exact jw_swap h1 N j _ _ hw hr

/-! ### Words of a polynomial of given degree -/

/-- The word of a monomial of degree `r` has real letters exactly in the first `r` places. -/
theorem jw_support : ∀ (N : ℕ) (a : Fin (n + 1) → ℕ) (w : Fin N → Fin (n + 2)),
    jw q qi n N (Finsupp.single a 1) w ≠ 0 → ∑ l, a l ≤ N ∧ ∀ x : Fin N, w x ≠ Fin.last (n + 1) ↔ (x : ℕ) < ∑ l, a l
  | 0, a, w, h => by
    have : a = 0 := by
      by_contra e
      exact h (Finsupp.single_eq_of_ne (Ne.symm e))
    subst this
    exact ⟨by simp, fun x => x.elim0⟩
  | N + 1, a, w, h => by
    rw [jw_succ] at h
    rcases letter_cases (w 0) with e | ⟨l, hl, e⟩
    · rw [e, lop_last, cst_mon, map_smul] at h
      split_ifs at h with h0
      · rw [one_smul] at h
        obtain ⟨-, h2⟩ := jw_support N a _ h
        refine ⟨by omega, fun x => ?_⟩
        refine Fin.cases ?_ (fun x => ?_) x
        · rw [e, h0]; simp
        · rw [show w x.succ = Fin.tail w x from rfl, h2 x, h0]; simp
      · rw [zero_smul] at h; exact absurd rfl h
    · rw [e, lop_lt hl, dOp_mon, map_smul] at h
      by_cases h0 : ev l a = 0
      · rw [h0, qintOf_zero, zero_mul, zero_smul] at h; exact absurd rfl h
      obtain ⟨h3, h2⟩ := jw_support N _ _ (fun e => h (by rw [Pi.smul_apply, e, smul_zero]))
      have := sum_dn l (by omega) a h0
      refine ⟨by omega, fun x => ?_⟩
      refine Fin.cases ?_ (fun x => ?_) x
      · rw [e]; simp only [Fin.val_zero]; exact iff_of_true (lt_ne_last _) (by omega)
      · rw [show w x.succ = Fin.tail w x from rfl, h2 x, Fin.val_succ]; omega

/-- The coefficients of a derivative. -/
theorem dOp_coeff {l : ℕ} (hl : l < n + 1) (φ : Fock R n) (b : Fin (n + 1) → ℕ) :
    dOp q qi n l φ b = (qintOf q qi (ev l b + 1) * qi ^ above l b) * φ (up l b) := by
  have h : Finsupp.lapply (R := R) b ∘ₗ dOp q qi n l =
      (qintOf q qi (ev l b + 1) * qi ^ above l b) • Finsupp.lapply (up l b) := ext_mon fun a => by
    rw [LinearMap.comp_apply, dOp_mon, map_smul, LinearMap.smul_apply]
    by_cases h0 : ev l a = 0
    · rw [h0, qintOf_zero, zero_mul, zero_smul]
      rw [show Finsupp.lapply (R := R) (up l b) (Finsupp.single a (1 : R)) = 0 from Finsupp.single_eq_of_ne fun e => ?_, smul_zero]
      rw [← e, ev_up _ hl, if_pos rfl] at h0; omega
    by_cases h2 : a = up l b
    · subst h2
      rw [dn_up_self, ev_up _ hl, if_pos rfl, above_up_of_le _ le_rfl]
      change _ • Finsupp.single b (1 : R) b = _ • Finsupp.single (up l b) (1 : R) (up l b)
      rw [Finsupp.single_eq_same, Finsupp.single_eq_same]
    · rw [show Finsupp.lapply (R := R) (up l b) (Finsupp.single a (1 : R)) = 0 from Finsupp.single_eq_of_ne (Ne.symm h2),
        show Finsupp.lapply (R := R) b (Finsupp.single (dn l a) (1 : R)) = 0 from
          Finsupp.single_eq_of_ne fun e => h2 (by rw [e, up_dn_self _ hl h0]), smul_zero, smul_zero]
  exact LinearMap.congr_fun h φ

/-- **`jw N` is injective on polynomials of degree at most `N`.** -/
theorem jw_injective (h1 : q * qi = 1) (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) : ∀ (N : ℕ) (φ : Fock R n),
    (∀ a, φ a ≠ 0 → ∑ l, a l ≤ N) → jw q qi n N φ = 0 → φ = 0
  | 0, φ, hd, h => Finsupp.ext fun a => by
    by_contra e
    have h0 := Finset.sum_eq_zero_iff.1 (Nat.le_zero.1 (hd a e))
    obtain rfl : a = 0 := funext fun l => h0 l (Finset.mem_univ l)
    exact e (congrFun h Fin.elim0)
  | N + 1, φ, hd, h => Finsupp.ext fun a => by
    by_contra e
    have hφ : ∀ c, jw q qi n N (lop q qi n c φ) = 0 := fun c => funext fun w => by
      have := congrFun h (Fin.cons c w)
      rwa [jw_succ, Fin.cons_zero, Fin.tail_cons] at this
    by_cases h0 : ∀ l, a l = 0
    · obtain rfl : a = 0 := funext h0
      have hc : ∀ b, cst R n φ b = if b = 0 then φ 0 else 0 := fun b => by
        have h' : Finsupp.lapply (R := R) b ∘ₗ cst R n = if b = 0 then Finsupp.lapply 0 else 0 := ext_mon fun a => by
          rw [LinearMap.comp_apply, cst_mon, map_smul]
          by_cases ha : ∑ l, a l = 0
          · obtain rfl : a = 0 := funext fun l => Finset.sum_eq_zero_iff.1 ha l (Finset.mem_univ l)
            rw [if_pos ha, one_smul]
            split_ifs with hb
            · rw [hb]
            · exact Finsupp.single_eq_of_ne hb
          · rw [if_neg ha, zero_smul]
            split_ifs with hb
            · exact (Finsupp.single_eq_of_ne fun e => ha (by rw [← e]; simp)).symm
            · rfl
        have := LinearMap.congr_fun h' φ
        rw [LinearMap.comp_apply] at this
        refine Eq.trans this ?_
        split_ifs <;> rfl
      have := jw_injective h1 hu N _ (fun b hb => by
        rw [hc] at hb
        by_cases hb' : b = 0
        · subst hb'; simp
        · rw [if_neg hb'] at hb; exact absurd rfl hb) (by rw [← lop_last]; exact hφ _)
      have := DFunLike.congr_fun this 0
      rw [hc, if_pos rfl] at this
      exact e this
    · push_neg at h0
      obtain ⟨l, hl⟩ := h0
      have hl' : ev l a ≠ 0 := by rwa [ev_eq a l.2]
      have hz := jw_injective h1 hu N (dOp q qi n l φ) (fun b hb => by
        rw [dOp_coeff l.2] at hb
        have := hd _ (right_ne_zero_of_mul hb)
        rw [sum_up _ l.2] at this; omega) (by rw [← lop_lt (Nat.lt_succ_iff.1 l.2)]; exact hφ _)
      have := DFunLike.congr_fun hz (dn l a)
      rw [dOp_coeff l.2, up_dn_self _ l.2 hl'] at this
      have hq : IsUnit (qi : R) := isUnit_iff_exists_inv'.2 ⟨q, h1⟩
      exact e (((hu _).mul (hq.pow _)).mul_right_eq_zero.1 this)

end QOU.SchurWeyl.SymWords
