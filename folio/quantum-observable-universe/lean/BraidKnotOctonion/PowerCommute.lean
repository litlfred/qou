import BraidKnotOctonion.SymPowerModel

/-!
# Operators that commute with `U_q(sl₂)` on a tensor power

Let `ρ` be a weight module of `U_q(sl₂)` on `V`, and `powWt ρ n` its tensor power.

* `Com ρ X`: `X` commutes with `E, F, K^{±1}` and the weight projections;
* `Com.first`, `Com.last`: an operator on the first `n + 1` factors, or on the last one, that commutes with the action
  there commutes with the action on all `n + 2` factors;
* `com_blockR`: `P R` on two neighbouring factors commutes with the action;
* for `V = V₁ ⊕ V₀`: `powWt_P`, the weight projections are those of the words; `com_realE`, `com_gBraid`; and
  **`com_cut`**: a combination of products of Jimbo's `Ř`, acting on the words with real letters at the sites `ι`,
  commutes with the action. So an idempotent in Jimbo's algebra cuts out a module of `U_q(sl₂)`.

Base ring: any commutative ring with `s` and `s² − s⁻²` units.

-- Ref: [jimbo1986]; [kassel1995] Ch. VIII.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SiteRMatrix

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
  QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open scoped TensorProduct

variable {R : Type*} [CommRing R] {d n : ℕ} {s si : R} {hsi : s * si = 1}

/-- `X` commutes with the action of `U_q(sl₂)` and with the weight projections. -/
structure Com {A : Type*} [Ring A] [Algebra R A] (ρ : WtRep hsi A) (X : A) : Prop where
  E : Commute X ρ.E
  F : Commute X ρ.F
  Kp : Commute X ρ.Kp
  Km : Commute X ρ.Km
  P : ∀ a, Commute X (ρ.P a)

namespace Com

variable {A : Type*} [Ring A] [Algebra R A] {ρ : WtRep hsi A}

theorem id : Com ρ 1 := ⟨.one_left _, .one_left _, .one_left _, .one_left _, fun _ => .one_left _⟩
theorem mul {X Y : A} (h : Com ρ X) (h' : Com ρ Y) : Com ρ (X * Y) :=
  ⟨h.E.mul_left h'.E, h.F.mul_left h'.F, h.Kp.mul_left h'.Kp, h.Km.mul_left h'.Km, fun a => (h.P a).mul_left (h'.P a)⟩
theorem add {X Y : A} (h : Com ρ X) (h' : Com ρ Y) : Com ρ (X + Y) :=
  ⟨h.E.add_left h'.E, h.F.add_left h'.F, h.Kp.add_left h'.Kp, h.Km.add_left h'.Km, fun a => (h.P a).add_left (h'.P a)⟩
theorem smul {X : A} (h : Com ρ X) (c : R) : Com ρ (c • X) :=
  ⟨h.E.smul_left c, h.F.smul_left c, h.Kp.smul_left c, h.Km.smul_left c, fun a => (h.P a).smul_left c⟩

/-- Commuting with `K` is commuting with `K⁻¹`. -/
theorem km_of_kp {X : A} (h : Commute X ρ.Kp) : Commute X ρ.Km := by
  have h1 : ρ.Km * (X * ρ.Kp) * ρ.Km = ρ.Km * (ρ.Kp * X) * ρ.Km := by rw [h.eq]
  rw [mul_assoc, mul_assoc, ρ.Kp_Km, mul_one, ← mul_assoc, ρ.Km_Kp, one_mul] at h1
  exact h1.symm

end Com

variable (ρ : WtRep hsi (Module.End R (Tensor R d 1)))

theorem powWt_E (n : ℕ) : (powWt ρ (n + 1)).E = siteEnd Fin.castSuccEmb (powWt ρ n).E * siteEnd (one (Fin.last _)) ρ.Kp +
    siteEnd (one (Fin.last _)) ρ.E := by
  change pairHom _ _ _ ((powWt ρ n).E ⊗ₜ[R] ρ.Kp + 1 ⊗ₜ[R] ρ.E) = _
  rw [map_add, pairHom_tmul, pairHom_tmul, map_one, one_mul]

theorem powWt_F (n : ℕ) : (powWt ρ (n + 1)).F = siteEnd Fin.castSuccEmb (powWt ρ n).F +
    siteEnd Fin.castSuccEmb (powWt ρ n).Km * siteEnd (one (Fin.last _)) ρ.F := by
  change pairHom _ _ _ ((powWt ρ n).F ⊗ₜ[R] 1 + (powWt ρ n).Km ⊗ₜ[R] ρ.F) = _
  rw [map_add, pairHom_tmul, pairHom_tmul, map_one, mul_one]

theorem powWt_Kp (n : ℕ) : (powWt ρ (n + 1)).Kp = siteEnd Fin.castSuccEmb (powWt ρ n).Kp *
    siteEnd (one (Fin.last _)) ρ.Kp := pairHom_tmul _ _ _ _ _

theorem powWt_Km (n : ℕ) : (powWt ρ (n + 1)).Km = siteEnd Fin.castSuccEmb (powWt ρ n).Km *
    siteEnd (one (Fin.last _)) ρ.Km := pairHom_tmul _ _ _ _ _

theorem powWt_P_succ (n : ℕ) (a : ℤ) : (powWt ρ (n + 1)).P a = ∑ b ∈ (powWt ρ n).S,
    siteEnd Fin.castSuccEmb ((powWt ρ n).P b) * siteEnd (one (Fin.last _)) (ρ.P (a - b)) := by
  change pairHom _ _ _ (∑ b ∈ (powWt ρ n).S, (powWt ρ n).P b ⊗ₜ[R] ρ.P (a - b)) = _
  rw [map_sum]
  exact Finset.sum_congr rfl fun b _ => pairHom_tmul _ _ _ _ _

variable {ρ}

theorem Com.first {X : Module.End R (Tensor R d (n + 1))} (h : Com (powWt ρ n) X) :
    Com (powWt ρ (n + 1)) (siteEnd Fin.castSuccEmb X) := by
  have hc : ∀ Y, Commute (siteEnd Fin.castSuccEmb X) (siteEnd (one (Fin.last (n + 1))) Y) :=
    fun Y => siteEnd_commute (disj_last _) X Y
  have hf : ∀ {Y}, Commute X Y → Commute (siteEnd Fin.castSuccEmb X) (siteEnd (Fin.castSuccEmb (n := n + 1)) Y) :=
    fun hY => hY.map _
  refine ⟨?_, ?_, ?_, ?_, fun a => ?_⟩
  · rw [powWt_E]; exact ((hf h.E).mul_right (hc _)).add_right (hc _)
  · rw [powWt_F]; exact (hf h.F).add_right ((hf h.Km).mul_right (hc _))
  · rw [powWt_Kp]; exact (hf h.Kp).mul_right (hc _)
  · rw [powWt_Km]; exact (hf h.Km).mul_right (hc _)
  · rw [powWt_P_succ]; exact Commute.sum_right _ _ _ fun b _ => (hf (h.P b)).mul_right (hc _)

theorem Com.last {X : Module.End R (Tensor R d 1)} (h : Com ρ X) :
    Com (powWt ρ (n + 1)) (siteEnd (one (Fin.last (n + 1))) X) := by
  have hc : ∀ Y, Commute (siteEnd (one (Fin.last (n + 1))) X) (siteEnd (Fin.castSuccEmb (n := n + 1)) Y) :=
    fun Y => (siteEnd_commute (disj_last _) Y X).symm
  have hf : ∀ {Y}, Commute X Y → Commute (siteEnd (one (Fin.last (n + 1))) X) (siteEnd (one (Fin.last (n + 1))) Y) :=
    fun hY => hY.map _
  refine ⟨?_, ?_, ?_, ?_, fun a => ?_⟩
  · rw [powWt_E]; exact ((hc _).mul_right (hf h.Kp)).add_right (hf h.E)
  · rw [powWt_F]; exact (hc _).add_right ((hc _).mul_right (hf h.F))
  · rw [powWt_Kp]; exact (hc _).mul_right (hf h.Kp)
  · rw [powWt_Km]; exact (hc _).mul_right (hf h.Km)
  · rw [powWt_P_succ]; exact Commute.sum_right _ _ _ fun b _ => (hc _).mul_right (hf (h.P _))

/-- `P R` on two factors commutes with the coproduct on these factors. -/
theorem swap_blockR {N : ℕ} (hu : IsUnit (s ^ 2 - si ^ 2)) (hN : ρ.Nil N)
    (hint : ∀ k < N, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) {x y : Fin n} (h' : Disj (one x) (one y)) :
    let X := permE R d (Equiv.swap x y) * blockR (k := 0) (l := 0) ρ N (one x) (one y) h'
    Commute X (siteEnd (one x) ρ.E * siteEnd (one y) ρ.Kp + siteEnd (one y) ρ.E) ∧
    Commute X (siteEnd (one x) ρ.F + siteEnd (one x) ρ.Km * siteEnd (one y) ρ.F) ∧
    Commute X (siteEnd (one x) ρ.Kp * siteEnd (one y) ρ.Kp) := by
  intro X
  have h1 : (one x).trans (Equiv.swap x y).toEmbedding = one y :=
    Function.Embedding.ext fun _ => Equiv.swap_apply_left _ _
  have h2 : (one y).trans (Equiv.swap x y).toEmbedding = one x :=
    Function.Embedding.ext fun _ => Equiv.swap_apply_right _ _
  have hP1 : ∀ Y : Module.End R (Tensor R d 1), permE R d (Equiv.swap x y) * siteEnd (one x) Y =
      siteEnd (one y) Y * permE R d (Equiv.swap x y) := fun Y => by rw [permE_mul_siteEnd, h1]
  have hP2 : ∀ Y : Module.End R (Tensor R d 1), permE R d (Equiv.swap x y) * siteEnd (one y) Y =
      siteEnd (one x) Y * permE R d (Equiv.swap x y) := fun Y => by rw [permE_mul_siteEnd, h2]
  have hc : ∀ Y Z : Module.End R (Tensor R d 1), siteEnd (one y) Y * siteEnd (one x) Z = siteEnd (one x) Z * siteEnd (one y) Y :=
    fun Y Z => (siteEnd_commute h' Z Y).eq.symm
  refine ⟨?_, ?_, ?_⟩
  · have e := congrArg (pairHom (one x) (one y) h') (rmat_E ρ ρ hu hN.1 hint)
    rw [map_mul, map_mul, map_add, map_add, pairHom_tmul, pairHom_tmul, pairHom_tmul, pairHom_tmul, map_one, map_one,
      one_mul, mul_one] at e
    change X * _ = _ * X
    rw [mul_assoc]
    refine (congrArg (permE R d (Equiv.swap x y) * ·) e).trans ?_
    rw [← mul_assoc, ← mul_assoc, mul_add, ← mul_assoc, hP1, mul_assoc (siteEnd (one y) ρ.Kp), hP2, hP1,
      ← mul_assoc, hc]
    exact congrArg (· * _) (add_mul _ _ _).symm
  · have e := congrArg (pairHom (one x) (one y) h') (rmat_F ρ ρ hu hN.2 hint)
    rw [map_mul, map_mul, map_add, map_add, pairHom_tmul, pairHom_tmul, pairHom_tmul, pairHom_tmul, map_one, map_one,
      one_mul, mul_one] at e
    change X * _ = _ * X
    rw [mul_assoc]
    refine (congrArg (permE R d (Equiv.swap x y) * ·) e).trans ?_
    rw [← mul_assoc, ← mul_assoc, mul_add, ← mul_assoc, hP2, hP1, mul_assoc (siteEnd (one y) ρ.F), hP2,
      ← mul_assoc, hc]
    exact congrArg (· * _) (add_mul _ _ _).symm
  · have e := congrArg (pairHom (one x) (one y) h') (rmat_Kp ρ ρ N)
    rw [map_mul, map_mul, pairHom_tmul] at e
    change X * _ = _ * X
    rw [mul_assoc]
    refine (congrArg (permE R d (Equiv.swap x y) * ·) e).trans ?_
    rw [← mul_assoc, ← mul_assoc, ← mul_assoc, hP1, mul_assoc (siteEnd (one y) ρ.Kp), hP2,
      ← mul_assoc, hc]
    rfl

/-- `P R` on the last two factors commutes with `E, F, K`. -/
theorem commute_last_two {X : Module.End R (Tensor R d (n + 2))} {x : Fin (n + 2)} (hx : x = (Fin.last n).castSucc)
    (hX : Commute X (siteEnd (one x) ρ.E * siteEnd (one (Fin.last _)) ρ.Kp + siteEnd (one (Fin.last _)) ρ.E) ∧
      Commute X (siteEnd (one x) ρ.F + siteEnd (one x) ρ.Km * siteEnd (one (Fin.last _)) ρ.F) ∧
      Commute X (siteEnd (one x) ρ.Kp * siteEnd (one (Fin.last _)) ρ.Kp))
    (h0 : ∀ (k : ℕ) (ι : Fin k ↪ Fin (n + 2)) (Y : Module.End R (Tensor R d k)), (∀ t, ι t ≠ x ∧ ι t ≠ Fin.last _) →
      Commute X (siteEnd ι Y)) :
    Commute X (powWt ρ (n + 1)).E ∧ Commute X (powWt ρ (n + 1)).F ∧ Commute X (powWt ρ (n + 1)).Kp := by
  subst hx
  cases n with
  | zero =>
    have e : ∀ Y : Module.End R (Tensor R d 1), siteEnd (Fin.castSuccEmb (n := 1)) Y =
        siteEnd (one (Fin.castSucc (Fin.last 0))) Y := fun Y => by
      rw [show (Fin.castSuccEmb (n := 1)) = one (Fin.castSucc (Fin.last 0)) from
        Function.Embedding.ext fun t => by rw [Subsingleton.elim t (Fin.last 0)]; rfl]
    rw [powWt_E, powWt_F, powWt_Kp]
    simp only [powWt, e]
    exact hX
  | succ n =>
    let ι₀ : Fin (n + 1) ↪ Fin (n + 3) := Fin.castSuccEmb.trans Fin.castSuccEmb
    have e1 : ∀ Y : Module.End R (Tensor R d (n + 1)), siteEnd (Fin.castSuccEmb (n := n + 2))
        (siteEnd (Fin.castSuccEmb (n := n + 1)) Y) = siteEnd ι₀ Y := fun Y => siteEnd_siteEnd _ _ _
    have e2 : ∀ Y : Module.End R (Tensor R d 1), siteEnd (Fin.castSuccEmb (n := n + 2))
        (siteEnd (one (Fin.last (n + 1))) Y) = siteEnd (one (Fin.last (n + 1)).castSucc) Y := fun Y => siteEnd_siteEnd _ _ _
    have h0' : ∀ Y, Commute X (siteEnd ι₀ Y) := fun Y => h0 _ ι₀ Y fun t =>
      ⟨fun h => by have := congrArg Fin.val h; simp [ι₀] at this; omega,
        fun h => by have := congrArg Fin.val h; simp [ι₀] at this; omega⟩
    obtain ⟨hE, hF, hK⟩ := hX
    refine ⟨?_, ?_, ?_⟩
    · rw [powWt_E, powWt_E, map_add, map_mul, e1, e2, e2, add_mul, mul_assoc]
      exact (congrArg (Commute X) (add_assoc _ _ _)).mpr (((h0' _).mul_right hK).add_right hE)
    · rw [powWt_F, powWt_F, powWt_Km, map_add, map_mul, map_mul, e1, e1, e2, e2, mul_assoc]
      exact (congrArg (Commute X) ((add_assoc _ _ _).trans (congrArg (_ + ·) (mul_add _ _ _).symm))).mpr
        ((h0' _).add_right ((h0' _).mul_right hF))
    · rw [powWt_Kp, powWt_Kp, map_mul, e1, e2, mul_assoc]
      exact (h0' _).mul_right hK

/-! ### The module `V₁ ⊕ V₀` -/

section Ghost

variable (hsi)

/-- **The weight projections of the tensor power are those of the words.** -/
theorem powWt_P (n : ℕ) (a : ℤ) : (powWt (ghostWt hsi) n).P a = pw lw a := by
  induction n generalizing a with
  | zero =>
    refine LinearMap.ext fun ψ => funext fun c => ?_
    change (if lw (c 0) = a then (1 : R) else 0) * ψ c = _
    rw [pw_apply, wtW, Fin.sum_univ_one, ite_mul, one_mul, zero_mul]
  | succ n ih =>
    refine LinearMap.ext fun ψ => funext fun c => ?_
    have hl : wtW lw c = wtW lw (c ∘ Fin.castSuccEmb) + lw (c (Fin.last (n + 1))) := Fin.sum_univ_castSucc _
    have h1 : ∀ b, siteEnd (Fin.castSuccEmb (n := n + 1)) ((powWt (ghostWt hsi) n).P b) ψ c =
        if wtW lw (c ∘ Fin.castSuccEmb) = b then ψ c else 0 := fun b => by
      rw [ih, siteEnd_apply, pw_apply]
      exact if_congr Iff.rfl (congrArg ψ (repl_self _ c)) rfl
    have h2 : ∀ (b : ℤ) (φ : Tensor R 3 (n + 2)), siteEnd (one (Fin.last (n + 1))) ((ghostWt (R := R) hsi).P b) φ c =
        if lw (c (Fin.last (n + 1))) = b then φ c else 0 := fun b φ => by
      refine (congrFun (LinearMap.congr_fun (siteEnd_dg (one (Fin.last (n + 1))) _) φ) c).trans ?_
      rw [dg_apply, ite_mul, one_mul, zero_mul]; rfl
    have hS : wtW lw (c ∘ Fin.castSuccEmb) ∉ (powWt (R := R) (ghostWt hsi) n).S → ψ c = 0 := fun h => by
      have h3 := h1 (wtW lw (c ∘ Fin.castSuccEmb))
      rw [(powWt (R := R) (ghostWt hsi) n).P_eq_zero h, map_zero, if_pos rfl] at h3
      exact h3.symm
    rw [powWt_P_succ, LinearMap.sum_apply, Finset.sum_apply, pw_apply, hl]
    have h4 : ∀ b, (siteEnd (Fin.castSuccEmb (n := n + 1)) ((powWt (ghostWt hsi) n).P b) *
        siteEnd (one (Fin.last (n + 1))) ((ghostWt (R := R) hsi).P (a - b))) ψ c =
        if wtW lw (c ∘ Fin.castSuccEmb) = b then (if lw (c (Fin.last (n + 1))) = a - b then ψ c else 0) else 0 := by
      intro b
      rw [(siteEnd_commute (disj_last _) _ _).eq, Module.End.mul_apply, h2, h1]
      split_ifs <;> rfl
    simp only [h4]
    rw [Finset.sum_ite_eq]
    split_ifs with h5 h6 h7 h7 h8
    · rfl
    · omega
    · omega
    · rfl
    · exact (hS h5).symm
    · rfl

variable {hsi}

/-- The projections onto the real letters commute with the action. -/
theorem com_realE : ∀ (n : ℕ) (x : Fin (n + 1)), Com (powWt (R := R) (ghostWt hsi) n) (realE R 2 x)
  | 0, x => by
    have h : realE R 2 x = dg (0 : Fin 1) fun u => if u = 2 then 0 else 1 := by
      rw [Fin.fin_one_eq_zero x]
      refine LinearMap.ext fun ψ => funext fun c => ?_
      rw [realE_apply, dg_apply, ite_mul, zero_mul, one_mul]; rfl
    have hd : ∀ c c' : Fin 3 → R, Commute (dg (0 : Fin 1) c) (dg 0 c') := fun c c' => by
      change _ * _ = _ * _
      rw [dg_mul, dg_mul]; exact congrArg _ (funext fun u => mul_comm _ _)
    rw [h]
    refine ⟨?_, ?_, hd _ _, hd _ _, fun a => hd _ _⟩
    · change dg _ _ * mv 0 0 1 = mv 0 0 1 * dg _ _
      rw [dg_mv, mv_dg]; rfl
    · change dg _ _ * mv 0 1 0 = mv 0 1 0 * dg _ _
      rw [dg_mv, mv_dg]; rfl
  | n + 1, x => by
    refine Fin.lastCases ?_ (fun x => ?_) x
    · have h := (com_realE 0 0).last (ρ := ghostWt (R := R) hsi) (n := n)
      rwa [siteEnd_realE] at h
    · have h := (com_realE n x).first
      rwa [siteEnd_realE] at h

theorem commute_gBraid_pw (q qi : R) {m : ℕ} (j : Fin m) (t : R) (μ : ℤ) :
    Commute (gBraid (d := 2) t q qi j) (pw lw μ) := LinearMap.ext fun ψ => funext fun c => by
  have h : wtW lw (c ∘ Equiv.swap j.castSucc j.succ) = wtW lw c := Equiv.sum_comp _ fun x => lw (c x)
  rw [Module.End.mul_apply, Module.End.mul_apply, pw_apply, gBraid_apply, gBraid_apply, braidEnd_apply, braidEnd_apply,
    pw_apply, pw_apply, h]
  split_ifs <;> simp

/-- `P R` of the sites `x, y` commutes with what acts at other sites. -/
theorem gBraid_commute_siteEnd (hs : s * si = 1) {m k : ℕ} (j : Fin m) {ι : Fin k ↪ Fin (m + 1)}
    (h : ∀ t, ι t ≠ j.castSucc ∧ ι t ≠ j.succ) (Y : Module.End R (Tensor R 3 k)) :
    Commute (gBraid (d := 2) si (s ^ 2) (si ^ 2) j) (siteEnd ι Y) := by
  have hd : Disj (one j.castSucc) (one j.succ) := fun _ _ => (Fin.castSucc_lt_succ (i := _)).ne
  rw [gBraid_eq hs le_rfl j (ι := one j.castSucc) (ι' := one j.succ) rfl rfl hd]
  refine Commute.mul_left ?_ ?_
  · change _ * _ = _ * _
    rw [permE_mul_siteEnd]
    refine congrArg (fun e => siteEnd e Y * _) (Function.Embedding.ext fun t => ?_)
    exact Equiv.swap_apply_of_ne_of_ne (h t).1 (h t).2
  · rw [blockR]
    induction rmat (powWt (ghostWt hs) 0) (powWt (ghostWt hs) 0) 1 using TensorProduct.induction_on with
    | zero => rw [map_zero]; exact Commute.zero_left _
    | tmul A B =>
      rw [pairHom_tmul]
      exact (siteEnd_commute (fun _ t => (h t).1.symm) A Y).mul_left (siteEnd_commute (fun _ t => (h t).2.symm) B Y)
    | add x y hx hy => rw [map_add]; exact hx.add_left hy

theorem ghostWt_nil : (ghostWt (R := R) hsi).Nil 1 :=
  ⟨by rw [pow_two]; exact mv_mv_ne 0 (by decide), by rw [pow_two]; exact mv_mv_ne 0 (by decide)⟩

/-- **The braiding of two neighbours commutes with the action of `U_q(sl₂)`.** -/
theorem com_gBraid (hu : IsUnit (s ^ 2 - si ^ 2)) : ∀ (n : ℕ) (j : Fin n),
    Com (powWt (R := R) (ghostWt hsi) n) (gBraid (d := 2) si (s ^ 2) (si ^ 2) j)
  | 0, j => j.elim0
  | n + 1, j => by
    refine Fin.lastCases ?_ (fun j => ?_) j
    · have hd : Disj (one (Fin.last n).castSucc) (one (Fin.last n).succ) := fun _ _ => (Fin.castSucc_lt_succ (i := _)).ne
      have hs := swap_blockR (ρ := ghostWt (R := R) hsi) hu ghostWt_nil (fun k hk => by
        obtain rfl : k = 0 := by omega
        simp [qfactOf, qintOf]) hd
      have e := gBraid_eq hsi le_rfl (Fin.last n) (ι := one (Fin.last n).castSucc) (ι' := one (Fin.last n).succ) rfl rfl hd
      have h := commute_last_two (ρ := ghostWt (R := R) hsi) (n := n)
        (X := gBraid (d := 2) si (s ^ 2) (si ^ 2) (Fin.last n)) rfl (by rw [e]; exact hs)
        fun k ι Y hι => gBraid_commute_siteEnd hsi _ hι Y
      exact ⟨h.1, h.2.1, h.2.2, Com.km_of_kp h.2.2, fun a => by rw [powWt_P]; exact commute_gBraid_pw _ _ _ _ _⟩
    · have h := (com_gBraid hu n j).first
      rwa [siteEnd_gBraid Fin.castSuccEmb si (s ^ 2) (si ^ 2) (i := j) (j := j.castSucc) rfl rfl] at h

/-- **Jimbo's algebra on the words with real letters at the first sites commutes with the action.** -/
theorem com_cut (hu : IsUnit (s ^ 2 - si ^ 2)) (ht : IsUnit si) {k n : ℕ} (ι : Fin (k + 1) ↪ Fin (n + 1))
    (hι : ∀ i : Fin k, ∃ j : Fin n, ι i.castSucc = j.castSucc ∧ ι i.succ = j.succ) {X : Module.End R (Tensor R 2 (k + 1))}
    (hX : X ∈ Algebra.adjoin R (Set.range (braidEnd (R := R) (d := 2) (m := k) (s ^ 2) (si ^ 2)))) :
    Com (powWt (R := R) (ghostWt hsi) n) (cut ι X) := by
  have h1 : Com (powWt (R := R) (ghostWt hsi) n) (cut ι 1) :=
    ⟨(commute_cut_one ι fun x => (com_realE n x).E.symm).symm, (commute_cut_one ι fun x => (com_realE n x).F.symm).symm,
      (commute_cut_one ι fun x => (com_realE n x).Kp.symm).symm, (commute_cut_one ι fun x => (com_realE n x).Km.symm).symm,
      fun a => (commute_cut_one ι fun x => ((com_realE n x).P a).symm).symm⟩
  induction hX using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    obtain ⟨j, h0, h0'⟩ := hι i
    have e := mul_cut ι (Z := gBraid (d := 2) si (s ^ 2) (si ^ 2) j) (fun φ => gBraid_inn_real ι _ _ _ h0 h0' φ) 1
    rw [mul_one, map_smul] at e
    obtain ⟨u, rfl⟩ := ht
    rw [show cut ι (braidEnd (s ^ 2) ((u : R) ^ 2) i) = ((u⁻¹ : Rˣ) : R) • (gBraid (d := 2) (u : R) (s ^ 2) ((u : R) ^ 2) j *
      cut ι 1) by rw [e, smul_smul, Units.inv_mul, one_smul]]
    exact ((com_gBraid hu n j).mul h1).smul _
  | algebraMap r => rw [Algebra.algebraMap_eq_smul_one, map_smul]; exact h1.smul r
  | add x y _ _ hx hy => rw [map_add]; exact hx.add hy
  | mul x y _ _ hx hy => rw [cut_mul]; exact hx.mul hy

end Ghost

end QOU.SchurWeyl.SiteRMatrix
