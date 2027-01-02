import MathlibExt.QuantumCoordinate.TypeG2RootVectors

/-!
# The two PBW bases of type `G₂`

* `fam01`: the products `F₁^{(a)} F₁₂^{(b)} F₁₁₂₂₂^{(c)} F₁₂₂^{(d)} F₁₂₂₂^{(e)} F₂^{(f)}` are the PBW basis that Lusztig's operators give for `1 2 1 2 1 2`;
* `fam10`: the products `F₂^{(a)} F₂₂₂₁^{(b)} F₂₂₁^{(c)} F₂₂₂₁₁^{(d)} F₂₁^{(e)} F₁^{(f)}` are the one for `2 1 2 1 2 1`;
* `posDef`, `red01`, `red10`: the form is positive definite, and both words are reduced.

*Idea.* Both families are bases (`TypeG2PBW`). In `F₁^{(a)} T₁ F₂^{(b)} T₂ F₁^{(c)} ⋯` we move the operators to the right one after the other with the
rules of `TypeG2RootVectors`.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 40.2; [kuniba-okado-yamada2013] §4.4
-/

set_option autoImplicit false

universe v

namespace MathlibExt.QuantumCoordinate.G2

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod Finset
open QuantumWeight.PBWCrystal.Lusztig (Lab wtl)
open QuantumWeight.PBWCrystal.Weyl (PosDef Long Red)
open QuantumWeight.PBWCrystal.G2 (cartan Dat Uq x1 x2 x12 x122 x1222 x11222 x12' x122' x1222' x11222')

/-! ### The Weyl group -/

theorem posDef : PosDef cartan := by
  intro v hv
  have h : v 0 ≠ 0 ∨ v 1 ≠ 0 := by
    by_contra hc; push_neg at hc
    exact hv (funext fun i => by fin_cases i; exacts [hc.1, hc.2])
  have e : 2 * Weyl.form cartan v v = (3 * v 0 - 2 * v 1) ^ 2 + 3 * (v 0) ^ 2 := by
    simp [Weyl.form_apply, Weyl.op_apply, cartan, Fin.sum_univ_two]; ring
  by_contra hc
  have h1 : (v 0) ^ 2 = 0 := by nlinarith [sq_nonneg (3 * v 0 - 2 * v 1), sq_nonneg (v 0)]
  have h2 : (3 * v 0 - 2 * v 1) ^ 2 = 0 := by nlinarith [sq_nonneg (3 * v 0 - 2 * v 1), sq_nonneg (v 0)]
  have h3 : v 0 = 0 := pow_eq_zero_iff two_ne_zero |>.1 h1
  have h4 : 3 * v 0 - 2 * v 1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 h2
  omega

theorem s0 (x y : ℤ) : Weyl.s cartan 0 ![x, y] = ![y - x, y] := by
  funext i; fin_cases i <;> simp [Weyl.s_apply, Weyl.op_apply, cartan, Fin.sum_univ_two, Weyl.e]; ring
theorem s1 (x y : ℤ) : Weyl.s cartan 1 ![x, y] = ![x, 3 * x - y] := by
  funext i; fin_cases i <;> simp [Weyl.s_apply, Weyl.op_apply, cartan, Fin.sum_univ_two, Weyl.e]; ring
theorem e0 : (Weyl.e 0 : Fin 2 → ℤ) = ![1, 0] := by funext i; fin_cases i <;> simp [Weyl.e]
theorem e1 : (Weyl.e 1 : Fin 2 → ℤ) = ![0, 1] := by funext i; fin_cases i <;> simp [Weyl.e]

/-- The word `1 2 1 2 1 2` of the longest element of type `G₂`, with `1` the long root. -/
abbrev w01 : List (Fin 2) := [0, 1, 0, 1, 0, 1]
/-- The word `2 1 2 1 2 1`. -/
abbrev w10 : List (Fin 2) := [1, 0, 1, 0, 1, 0]

theorem red01 : Red cartan w01 := by
  rw [w01, show [0, 1, 0, 1, 0, 1] = ((((([] ++ [0]) ++ [1]) ++ [0]) ++ [1]) ++ [0]) ++ [(1 : Fin 2)] from rfl, posDef.red_snoc, posDef.red_snoc,
    posDef.red_snoc, posDef.red_snoc, posDef.red_snoc, posDef.red_snoc]
  refine ⟨⟨⟨⟨⟨⟨Weyl.red_nil, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;>
    simp [Weyl.act, e0, e1, s0, s1, Pi.le_def, Fin.forall_fin_two]

theorem red10 : Red cartan w10 := by
  rw [w10, show [1, 0, 1, 0, 1, 0] = ((((([] ++ [1]) ++ [0]) ++ [1]) ++ [0]) ++ [1]) ++ [(0 : Fin 2)] from rfl, posDef.red_snoc, posDef.red_snoc,
    posDef.red_snoc, posDef.red_snoc, posDef.red_snoc, posDef.red_snoc]
  refine ⟨⟨⟨⟨⟨⟨Weyl.red_nil, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;>
    simp [Weyl.act, e0, e1, s0, s1, Pi.le_def, Fin.forall_fin_two]

/-! ### Labels -/

/-- Labels of the word `1 2 1 2 1 2`. -/
def l01 (a b c d e f : ℕ) : Lab w01 := ⟨[(0, a), (1, b), (0, c), (1, d), (0, e), (1, f)], rfl⟩
/-- Labels of the word `2 1 2 1 2 1`. -/
def l10 (a b c d e f : ℕ) : Lab w10 := ⟨[(1, a), (0, b), (1, c), (0, d), (1, e), (0, f)], rfl⟩

/-- The `k`-th entry of a label. -/
def en {w : List (Fin 2)} (k : ℕ) (a : Lab w) : ℕ := (a.1.map Prod.snd).getD k 0

theorem lab_ext {w : List (Fin 2)} {a b : Lab w} (h : ∀ k, k < w.length → en k a = en k b) : a = b := by
  obtain ⟨a, ha⟩ := a
  obtain ⟨b, hb⟩ := b
  refine Subtype.ext ?_
  change a = b
  induction w generalizing a b with
  | nil => rw [List.map_eq_nil_iff.1 ha, List.map_eq_nil_iff.1 hb]
  | cons i w ih =>
    obtain ⟨⟨i₁, n₁⟩, a, rfl⟩ : ∃ p a', a = p :: a' := by cases a with | nil => simp at ha | cons p a => exact ⟨p, a, rfl⟩
    obtain ⟨⟨i₂, n₂⟩, b, rfl⟩ : ∃ p b', b = p :: b' := by cases b with | nil => simp at hb | cons p b => exact ⟨p, b, rfl⟩
    simp only [List.map_cons, List.cons.injEq] at ha hb
    have h0 : n₁ = n₂ := h 0 (Nat.succ_pos _)
    have := ih a ha.2 b hb.2 fun k hk => h (k + 1) (Nat.succ_lt_succ hk)
    rw [this, h0, ha.1, hb.1]

/-- The labels of the word `1 2 1 2 1 2` as sextuples. -/
def eq01 : Dat ≃ Lab w01 where
  toFun c := l01 c.1 c.2.1 c.2.2.1 c.2.2.2.1 c.2.2.2.2.1 c.2.2.2.2.2
  invFun a := (en 0 a, en 1 a, en 2 a, en 3 a, en 4 a, en 5 a)
  left_inv _ := rfl
  right_inv a := lab_ext fun k hk => by
    change k < 6 at hk
    interval_cases k <;> rfl

/-- The labels of the word `2 1 2 1 2 1` as sextuples, in the reverse order. -/
def eq10 : Dat ≃ Lab w10 where
  toFun c := l10 c.2.2.2.2.2 c.2.2.2.2.1 c.2.2.2.1 c.2.2.1 c.2.1 c.1
  invFun a := (en 5 a, en 4 a, en 3 a, en 2 a, en 1 a, en 0 a)
  left_inv _ := rfl
  right_inv a := lab_ext fun k hk => by
    change k < 6 at hk
    interval_cases k <;> rfl

variable {K : Type v} [CommRing K] {q : Kˣ}

/-! ### Weights -/

theorem HasWt.comm {μ ν κ : Fin 2 → ℤ} {x y z : Uq q} (h : HasWt cartan q μ x) (h' : HasWt cartan q ν y) (hκ : μ + ν = κ) {u : K} (hu : IsUnit u)
    {c : K} (hz : u • z = x * y - c • (y * x)) : HasWt cartan q κ z := fun ξ => by
  subst hκ
  have h1 := h.mul h' ξ
  have h2 := h'.mul h ξ
  refine hu.smul_left_cancel.1 ?_
  rw [← map_smul, smul_comm, hz, map_sub, map_smul, h1, h2, add_comm ν μ]; module

theorem HasWt.comm' {μ ν κ : Fin 2 → ℤ} {x y z : Uq q} (h : HasWt cartan q μ x) (h' : HasWt cartan q ν y) (hκ : μ + ν = κ)
    {c : K} (hz : z = x * y - c • (y * x)) : HasWt cartan q κ z := HasWt.comm h h' hκ (u := 1) isUnit_one (by rw [one_smul, hz])

theorem HasWt.dp' {μ : Fin 2 → ℤ} {x : Uq q} (h : HasWt cartan q μ x) (p : Kˣ) (n : ℕ) : HasWt cartan q (n • μ) (dp p x n) := (h.pow n).smul _

theorem wt_x1 : HasWt cartan q ![1, 0] (x1 q) := e0 ▸ HasWt.F 0
theorem wt_x2 : HasWt cartan q ![0, 1] (x2 q) := e1 ▸ HasWt.F 1
theorem wt_x12 : HasWt cartan q ![1, 1] (x12 q) := HasWt.comm' wt_x2 wt_x1 (by decide) rfl
theorem wt_x12' : HasWt cartan q ![1, 1] (x12' q) := HasWt.comm' wt_x1 wt_x2 (by decide) rfl

variable (G : Gen q)

include G in
theorem wts : HasWt cartan q ![1, 2] (x122 q) ∧ HasWt cartan q ![1, 3] (x1222 q) ∧ HasWt cartan q ![2, 3] (x11222 q) ∧
    HasWt cartan q ![1, 2] (x122' q) ∧ HasWt cartan q ![1, 3] (x1222' q) ∧ HasWt cartan q ![2, 3] (x11222' q) := by
  obtain ⟨h2, h2', h3, h3', h4, h4'⟩ := defs_alg G
  have t2 := HasWt.comm wt_x2 wt_x12 (κ := ![1, 2]) (by decide) (hu G 1) h2
  have t2' := HasWt.comm wt_x12' wt_x2 (κ := ![1, 2]) (by decide) (hu G 1) h2'
  exact ⟨t2, HasWt.comm wt_x2 t2 (by decide) (hu G 2) h3, HasWt.comm t2 wt_x12 (by decide) (hu G 2) h4,
    t2', HasWt.comm t2' wt_x2 (by decide) (hu G 2) h3', HasWt.comm wt_x12' t2' (by decide) (hu G 2) h4'⟩

theorem step0 (n : ℕ) (x y : ℤ) : (n : ℤ) • (Weyl.e 0 : Fin 2 → ℤ) + Weyl.s cartan 0 ![x, y] = ![n + y - x, y] := by
  rw [e0, s0]; funext i; fin_cases i <;> simp; ring
theorem step1 (n : ℕ) (x y : ℤ) : (n : ℤ) • (Weyl.e 1 : Fin 2 → ℤ) + Weyl.s cartan 1 ![x, y] = ![x, n + 3 * x - y] := by
  rw [e1, s1]; funext i; fin_cases i <;> simp; ring
theorem nil0 : (0 : Fin 2 → ℤ) = ![0, 0] := by decide
theorem ad (a b c d : ℤ) : ![a, b] + ![c, d] = ![a + c, b + d] := by funext i; fin_cases i <;> rfl
theorem sm (n : ℕ) (a b : ℤ) : n • ![a, b] = ![n * a, n * b] := by funext i; fin_cases i <;> simp

theorem wtl_01 (a b c d e f : ℕ) : wtl cartan (l01 a b c d e f).1 = ![(a : ℤ) + b + 2 * c + d + e, (b : ℤ) + 3 * c + 2 * d + 3 * e + f] := by
  simp only [l01, wtl]; rw [nil0]; simp only [step0, step1]; congr 1 <;> [ring; (congr 1; ring)]
theorem wtl_10 (a b c d e f : ℕ) : wtl cartan (l10 a b c d e f).1 = ![(b : ℤ) + c + 2 * d + e + f, (a : ℤ) + 3 * b + 2 * c + 3 * d + e] := by
  simp only [l10, wtl]; rw [nil0]; simp only [step0, step1]; congr 1 <;> [ring; (congr 1; ring)]

/-! ### The families -/

section Act
variable {V : Type*} [AddCommGroup V] [Module K V] (M : IntMod cartan q V)

theorem FT_step {a : List (Fin 2 × ℕ)} {l : List (Fin 2)} {P P' : Module.End K V} (h : M.FT G a = P * M.TT G l) (i : Fin 2) (n : ℕ)
    (hP : TR (M.T G i) P P') : M.FT G ((i, n) :: a) = dp (q ^ cartan.d i) (M.g.f i) n * P' * M.TT G (i :: l) := by
  unfold TR at hP
  rw [IntMod.FT, IntMod.TT, h, ← mul_assoc (M.T G i), hP]; simp only [mul_assoc]

theorem FT_01 (c : Dat) : M.FT G (eq01 c).1 = ac M (PBWCrystal.G2.B q c) * M.TT G w01 := by
  obtain ⟨a1, a2, a3, a4, a5⟩ := T1 M G
  obtain ⟨b1, b2, b3, b4, b5⟩ := T0 M G
  obtain ⟨c1, c2, c3, c4, c5, c6⟩ := c
  have h0 : M.FT G [] = 1 * M.TT G [] := (one_mul _).symm
  have h1 := FT_step G M h0 1 c6 TR.one
  have h2 := FT_step G M h1 0 c5 (((ac_x2 M ▸ b1).divPow _ _).mul TR.one)
  have h3 := FT_step G M h2 1 c4 (((ac_x1 M ▸ a1).divPow _ _).mul ((a2.divPow _ _).mul TR.one))
  have h4 := FT_step G M h3 0 c3 (((ac_x2 M ▸ b1).divPow _ _).mul ((b4.divPow _ _).mul ((b3.divPow _ _).mul TR.one)))
  have h5 := FT_step G M h4 1 c2 (((ac_x1 M ▸ a1).divPow _ _).mul ((a2.divPow _ _).mul ((a5.divPow _ _).mul ((a3.divPow _ _).mul TR.one))))
  have h6 := FT_step G M h5 0 c1 (((ac_x2 M ▸ b1).divPow _ _).mul ((b4.divPow _ _).mul ((b3.divPow _ _).mul ((b5.divPow _ _).mul ((b2.divPow _ _).mul TR.one)))))
  refine h6.trans (congrArg (· * _) ?_)
  rw [PBWCrystal.G2.B]
  simp only [map_mul, dp_map, ac_x1, ac_x2, mul_one, d1]; rfl

theorem FT_10 (c : Dat) : M.FT G (eq10 c).1 = ac M (PBWCrystal.G2.B' q c) * M.TT G w10 := by
  obtain ⟨a1, a2, a3, a4, a5⟩ := T1 M G
  obtain ⟨b1, b2, b3, b4, b5⟩ := T0 M G
  obtain ⟨c1, c2, c3, c4, c5, c6⟩ := c
  have h0 : M.FT G [] = 1 * M.TT G [] := (one_mul _).symm
  have h1 := FT_step G M h0 0 c1 TR.one
  have h2 := FT_step G M h1 1 c2 (((ac_x1 M ▸ a1).divPow _ _).mul TR.one)
  have h3 := FT_step G M h2 0 c3 (((ac_x2 M ▸ b1).divPow _ _).mul ((b4.divPow _ _).mul TR.one))
  have h4 := FT_step G M h3 1 c4 (((ac_x1 M ▸ a1).divPow _ _).mul ((a2.divPow _ _).mul ((a5.divPow _ _).mul TR.one)))
  have h5 := FT_step G M h4 0 c5 (((ac_x2 M ▸ b1).divPow _ _).mul ((b4.divPow _ _).mul ((b3.divPow _ _).mul ((b5.divPow _ _).mul TR.one))))
  have h6 := FT_step G M h5 1 c6 (((ac_x1 M ▸ a1).divPow _ _).mul ((a2.divPow _ _).mul ((a5.divPow _ _).mul ((a3.divPow _ _).mul ((a4.divPow _ _).mul TR.one)))))
  refine h6.trans (congrArg (· * _) ?_)
  rw [PBWCrystal.G2.B']
  simp only [map_mul, dp_map, ac_x1, ac_x2, mul_one, d1]; rfl

end Act

include G in
theorem unit_br : IsUnit (PBWCrystal.G2.br q 1) := by
  have h := G.sub
  rwa [← PBWCrystal.G2.v_one, ← PBWCrystal.G2.v_neg_one] at h

/-- The PBW basis of the word `1 2 1 2 1 2`. -/
noncomputable def fam01 : PBWFam.{0, v} cartan q G w01 where
  b := (PBWCrystal.G2.coords (hu G) (unit_br G)).basis.reindex eq01
  zero := by
    rw [Module.Basis.reindex_apply, Coords.basis_apply, show eq01.symm (lzero w01) = (0, 0, 0, 0, 0, 0) from rfl]
    simp [PBWCrystal.G2.B]
  wt a := by
    obtain ⟨⟨c1, c2, c3, c4, c5, c6⟩, rfl⟩ := eq01.surjective a
    rw [Module.Basis.reindex_apply, Coords.basis_apply, Equiv.symm_apply_apply]
    obtain ⟨t2, t3, t4, -⟩ := wts G
    have h := (HasWt.dp' wt_x1 (q ^ 3) c1).mul ((HasWt.dp' wt_x12 q c2).mul ((HasWt.dp' t4 (q ^ 3) c3).mul ((HasWt.dp' t2 q c4).mul
      ((HasWt.dp' t3 (q ^ 3) c5).mul (HasWt.dp' wt_x2 q c6)))))
    convert h using 1
    · refine (wtl_01 _ _ _ _ _ _).trans ?_
      simp only [sm, ad]; congr 1 <;> [ring; (congr 1; ring)]
    · rfl
  act V _ _ M a x := by
    obtain ⟨c, rfl⟩ := eq01.surjective a
    rw [Module.Basis.reindex_apply, Coords.basis_apply, Equiv.symm_apply_apply, FT_01]; rfl

/-- The PBW basis of the word `2 1 2 1 2 1`. -/
noncomputable def fam10 : PBWFam.{0, v} cartan q G w10 where
  b := (PBWCrystal.G2.coords' (hu G) (unit_br G)).basis.reindex eq10
  zero := by
    rw [Module.Basis.reindex_apply, Coords.basis_apply, show eq10.symm (lzero w10) = (0, 0, 0, 0, 0, 0) from rfl]
    simp [PBWCrystal.G2.B']
  wt a := by
    obtain ⟨⟨c1, c2, c3, c4, c5, c6⟩, rfl⟩ := eq10.surjective a
    rw [Module.Basis.reindex_apply, Coords.basis_apply, Equiv.symm_apply_apply]
    obtain ⟨-, -, -, t2, t3, t4⟩ := wts G
    have h := (HasWt.dp' wt_x2 q c6).mul ((HasWt.dp' t3 (q ^ 3) c5).mul ((HasWt.dp' t2 q c4).mul ((HasWt.dp' t4 (q ^ 3) c3).mul
      ((HasWt.dp' wt_x12' q c2).mul (HasWt.dp' wt_x1 (q ^ 3) c1)))))
    convert h using 1
    · refine (wtl_10 _ _ _ _ _ _).trans ?_
      simp only [sm, ad]; congr 1 <;> [ring; (congr 1; ring)]
    · rfl
  act V _ _ M a x := by
    obtain ⟨c, rfl⟩ := eq10.surjective a
    rw [Module.Basis.reindex_apply, Coords.basis_apply, Equiv.symm_apply_apply, FT_10]; rfl

end MathlibExt.QuantumCoordinate.G2
