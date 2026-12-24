import MathlibExt.ModularBranching.Tower
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.Tactic.Module

/-!
# Restriction of simple modules of the affine Hecke algebra: the socle is simple

Let `M` be a simple module of finite length over a commutative ring for the affine Hecke algebra on
`n` strands (in additive form, so that `q = 1` is allowed). The eigenvalues lie in a finite set
whose elements differ by units, and `c` is an eigenvalue for which `1 + (q - 1) c` is a unit
(`Adm`).

* `exists_top`: there are `m ≤ n` and a simple module `L ⊆ M` of the algebra on `m` strands such
  that `x l = c` on `L` for `l ≥ m`, and no word of `L` ends with `c`.
* `mult_top`: a word whose letters are `c` at all places `≥ m` has `(n - m)!` times its
  multiplicity in `L`, and `mult_eq_zero`: no word has `c` at all places `≥ m - 1`.
* `iso_of_top`: `L` determines `M`.
* `le_of_simple`: every simple submodule, for `n - 1` strands, of the generalised `c`-eigenspace of
  `x (n - 1)` contains `L`. This eigenspace has therefore only one simple submodule
  (`socle_unique`).

-- Ref: [grojnowski-vazirani2001] I. Grojnowski, M. Vazirani, Strong multiplicity one theorems for
-- affine Hecke algebras of type A, Transform. Groups 6; [kleshchev2005linear] §5.1
-/

set_option autoImplicit false

namespace ModularBranching

open Module Finset

section defs

variable {R M M' : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']

/-- `V` is stable under the operators on `n` strands. -/
def Stab (n : ℕ) (T x : ℕ → End R M) (V : Submodule R M) : Prop :=
  (∀ j, j + 1 < n → ∀ v ∈ V, T j v ∈ V) ∧ ∀ l < n, ∀ v ∈ V, x l v ∈ V

/-- `L` is a simple module of the algebra on `n` strands. -/
structure Simp (n : ℕ) (T x : ℕ → End R M) (L : Submodule R M) : Prop where
  stab : Stab n T x L
  ne_bot : L ≠ ⊥
  eq : ∀ V ≤ L, Stab n T x V → V ≠ ⊥ → V = L

/-- `f` commutes with the operators on `n` strands. -/
structure Eqv (n : ℕ) (T x : ℕ → End R M) (T' x' : ℕ → End R M') (f : M →ₗ[R] M') : Prop where
  T : ∀ j, j + 1 < n → ∀ v, f (T j v) = T' j (f v)
  x : ∀ l < n, ∀ v, f (x l v) = x' l (f v)

variable {q : R} {n : ℕ} {T x : ℕ → End R M} {T' x' : ℕ → End R M'}

theorem Eqv.stab_comap {f : M →ₗ[R] M'} (h : Eqv n T x T' x' f) {V : Submodule R M'}
    (hV : Stab n T' x' V) : Stab n T x (V.comap f) :=
  ⟨fun j hj v hv => by rw [Submodule.mem_comap, h.T j hj]; exact hV.1 j hj _ hv,
    fun l hl v hv => by rw [Submodule.mem_comap, h.x l hl]; exact hV.2 l hl _ hv⟩

theorem Eqv.stab_map {f : M →ₗ[R] M'} (h : Eqv n T x T' x' f) {V : Submodule R M}
    (hV : Stab n T x V) : Stab n T' x' (V.map f) :=
  ⟨by rintro j hj _ ⟨v, hv, rfl⟩; rw [← h.T j hj]; exact ⟨_, hV.1 j hj _ hv, rfl⟩,
    by rintro l hl _ ⟨v, hv, rfl⟩; rw [← h.x l hl]; exact ⟨_, hV.2 l hl _ hv, rfl⟩⟩

theorem Eqv.mono {f : M →ₗ[R] M'} (h : Eqv n T x T' x' f) {m : ℕ} (hm : m ≤ n) :
    Eqv m T x T' x' f := ⟨fun j hj => h.T j (by omega), fun l hl => h.x l (by omega)⟩

theorem Stab.inf {V W : Submodule R M} (hV : Stab n T x V) (hW : Stab n T x W) :
    Stab n T x (V ⊓ W) :=
  ⟨fun j hj v hv => ⟨hV.1 j hj v hv.1, hW.1 j hj v hv.2⟩,
    fun l hl v hv => ⟨hV.2 l hl v hv.1, hW.2 l hl v hv.2⟩⟩

theorem Stab.mono {V : Submodule R M} (hV : Stab n T x V) {m : ℕ} (hm : m ≤ n) : Stab m T x V :=
  ⟨fun j hj => hV.1 j (by omega), fun l hl => hV.2 l (by omega)⟩

theorem stab_bot : Stab n T x ⊥ :=
  ⟨fun j _ v hv => by rw [(Submodule.mem_bot R).1 hv, map_zero]; exact Submodule.zero_mem _,
    fun l _ v hv => by rw [(Submodule.mem_bot R).1 hv, map_zero]; exact Submodule.zero_mem _⟩

theorem stab_top : Stab n T x ⊤ := ⟨fun _ _ _ _ => trivial, fun _ _ _ _ => trivial⟩

/-- A module that embeds into a module of the affine Hecke algebra. -/
theorem IsAffine.of_injective (H : IsAffine q n T' x') {f : M →ₗ[R] M'}
    (hf : Function.Injective f) (h : Eqv n T x T' x' f) : IsAffine q n T x where
  quad j hj v := hf (by simp only [map_add, map_smul, h.T j hj, H.quad j hj])
  braid j hj v := hf (by
    simp only [h.T j (by omega), h.T (j + 1) (by omega), H.braid j hj])
  far i j hi hj v := hf (by simp only [h.T j hj, h.T i (by omega), H.far i j hi hj])
  xx i hi j hj v := hf (by simp only [h.x i hi, h.x j hj, H.xx i hi j hj])
  Tx_far j l hj hl h1 h2 v := hf (by simp only [h.T j hj, h.x l hl, H.Tx_far j l hj hl h1 h2])
  Tx j hj v := hf (by
    simp only [map_add, map_sub, map_smul, h.T j hj, h.x j (by omega), h.x (j + 1) hj, H.Tx j hj])
  Tx' j hj v := hf (by
    simp only [map_add, map_smul, h.T j hj, h.x j (by omega), h.x (j + 1) hj, H.Tx' j hj])

/-- The operators restrict to a stable submodule. -/
theorem Stab.exists_eqv {V : Submodule R M} (hV : Stab n T x V) :
    ∃ T₁ x₁ : ℕ → End R V, Eqv n T₁ x₁ T x V.subtype :=
  ⟨fun j => if h : j + 1 < n then (T j).restrict (hV.1 j h) else 0,
    fun l => if h : l < n then (x l).restrict (hV.2 l h) else 0,
    fun j hj v => by rw [dif_pos hj]; rfl, fun l hl v => by rw [dif_pos hl]; rfl⟩

theorem Simp.of_injective {f : M →ₗ[R] M'} (hf : Function.Injective f)
    (h : Eqv n T x T' x' f) {V : Submodule R M} (hV : Simp n T' x' (V.map f)) : Simp n T x V where
  stab := by
    have := h.stab_comap hV.stab
    rwa [Submodule.comap_map_eq_of_injective hf] at this
  ne_bot h0 := hV.ne_bot (by rw [h0, Submodule.map_bot])
  eq W hW hs h0 := Submodule.map_injective_of_injective hf (hV.eq _ (Submodule.map_mono hW)
    (h.stab_map hs) fun h1 => h0 (Submodule.map_injective_of_injective hf (h1.trans
        (Submodule.map_bot f).symm)))

theorem Simp.map {f : M →ₗ[R] M'} (hf : Function.Injective f)
    (h : Eqv n T x T' x' f) {V : Submodule R M} (hV : Simp n T x V) : Simp n T' x' (V.map f) where
  stab := h.stab_map hV.stab
  ne_bot h0 := hV.ne_bot (Submodule.map_injective_of_injective hf (h0.trans
      (Submodule.map_bot f).symm))
  eq W hW hs h0 := by
    have h1 : (W.comap f).map f = W := by
      rw [Submodule.map_comap_eq, inf_eq_right]
      exact hW.trans (LinearMap.map_le_range)
    rw [← h1, hV.eq (W.comap f) ?_ (h.stab_comap hs) ?_]
    · rw [← Submodule.comap_map_eq_of_injective hf V]; exact Submodule.comap_mono hW
    · intro h2; rw [h2, Submodule.map_bot] at h1; exact h0 h1.symm

theorem Simp.map_top {f : M →ₗ[R] M'} (hf : Function.Injective f) (h : Eqv n T x T' x' f)
    (hV : Simp n T x ⊤) : Simp n T' x' (LinearMap.range f) := by
  rw [← Submodule.map_top]; exact hV.map hf h

theorem Simp.top_of_range {f : M →ₗ[R] M'} (hf : Function.Injective f) (h : Eqv n T x T' x' f)
    (hV : Simp n T' x' (LinearMap.range f)) : Simp n T x ⊤ :=
  Simp.of_injective hf h (by rwa [Submodule.map_top])

/-- Two modules with the same image in a third one are isomorphic. -/
theorem exists_eqv_of_range {M₁ : Type*} [AddCommGroup M₁] [Module R M₁] {T₁ x₁ : ℕ → End R M₁}
    {f : M →ₗ[R] M'} {g : M₁ →ₗ[R] M'} (hf : Function.Injective f) (hg : Function.Injective g)
    (h : Eqv n T x T' x' f) (h' : Eqv n T₁ x₁ T' x' g) (hr : LinearMap.range f =
        LinearMap.range g) :
    ∃ a : M ≃ₗ[R] M₁, Eqv n T x T₁ x₁ a.toLinearMap := by
  let a := (LinearEquiv.ofInjective f hf).trans ((LinearEquiv.ofEq _ _ hr).trans
    (LinearEquiv.ofInjective g hg).symm)
  have ha : ∀ v, g (a v) = f v := fun v => by
    have h1 := (LinearEquiv.ofInjective g hg).apply_symm_apply
      (LinearEquiv.ofEq _ _ hr (LinearEquiv.ofInjective f hf v))
    exact congrArg Subtype.val h1
  refine ⟨a, fun j hj v => hg ?_, fun l hl v => hg ?_⟩
  · show g (a (T j v)) = g (T₁ j (a v))
    rw [ha, h'.T j hj, ha, h.T j hj]
  · show g (a (x l v)) = g (x₁ l (a v))
    rw [ha, h'.x l hl, ha, h.x l hl]

end defs

variable {R : Type*} [CommRing R] [DecidableEq R] {S : Finset R} [Separated S] {N : ℕ}
  {q : R} {n : ℕ} {c : R}

/-- The data of the top part of `M` for the eigenvalue `c`. -/
structure Top (S : Finset R) [Separated S] (N : ℕ) {M : Type*} [AddCommGroup M] [Module R M] (n : ℕ)
    (T x : ℕ → End R M) (c : R) (m : ℕ) (L : Submodule R M) : Prop where
  le : m ≤ n
  base : Base n T x c m L
  simp : Simp m T x L
  free : ∀ w : ℕ → R, 0 < m → w (m - 1) = c → chS S N x n w L = 0

section one

variable {M : Type*} [AddCommGroup M] [Module R M] [IsNoetherian R M] [IsArtinian R M] {T x : ℕ →
  End R M}
  {m : ℕ} {L : Submodule R M}

omit [DecidableEq R] [IsNoetherian R M] in
/-- A nonzero stable submodule contains a simple one. -/
theorem exists_simp {V : Submodule R M} (hV : Stab n T x V) (h0 : V ≠ ⊥) :
    ∃ L ≤ V, Simp n T x L := by
  obtain ⟨L, ⟨hL, hs, hb⟩, hmin⟩ := WellFounded.has_min
    (wellFounded_lt : WellFounded ((· < ·) : Submodule R M → Submodule R M → Prop))
    {L | L ≤ V ∧ Stab n T x L ∧ L ≠ ⊥} ⟨V, le_rfl, hV, h0⟩
  exact ⟨L, hL, hs, hb, fun W hW hWs hW0 => by
    by_contra hne
    exact hmin W ⟨hW.trans hL, hWs, hW0⟩ (lt_of_le_of_ne hW hne)⟩

variable (H : IsAffine q n T x) (hG : Good S N x n)

include H hG in
theorem exists_top (c : R) {V : Submodule R M} (hV : Stab n T x V) (h0 : V ≠ ⊥) :
    ∃ m, ∃ L ≤ V, Top S N n T x c m L := by
  let P : ℕ → Prop := fun m => m ≤ n ∧ ∃ L ≤ V, L ≠ ⊥ ∧ Base n T x c m L
  have hP : ∃ m, P m := ⟨n, le_rfl, V, le_rfl, h0, hV.1, hV.2, fun l hl hl' => by omega⟩
  obtain ⟨m, ⟨hm, L₀, hL₀, hb, B₀⟩, hmin⟩ := WellFounded.has_min
    (wellFounded_lt : WellFounded ((· < ·) : ℕ → ℕ → Prop)) {m | P m} hP
  obtain ⟨L, hL, hs⟩ := exists_simp (V := L₀) (n := m) (T := T) (x := x)
    ⟨B₀.T_mem, fun l hl => B₀.x_mem l (by omega)⟩ hb
  have B : Base n T x c m L := ⟨hs.stab.1, fun l hl v hv => by
    rcases Nat.lt_or_ge l m with h1 | h1
    · exact hs.stab.2 l h1 v hv
    · rw [B₀.scalar l h1 hl v (hL hv)]; exact L.smul_mem _ hv,
    fun l hl hl' v hv => B₀.scalar l hl hl' v (hL hv)⟩
  refine ⟨m, L, hL.trans hL₀, hm, B, hs, fun w hm0 hw => ?_⟩
  by_contra hne
  have hl : m - 1 < n := by omega
  -- a vector on which `x (m - 1) - c` is nilpotent gives an eigenvector
  obtain ⟨u, hu, hu0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    fun h1 => hne (len_eq_zero.2 h1)
  obtain ⟨v, hv, rfl⟩ := hu
  have h1 := pow_pr hG w v (m - 1) hl
  rw [hw] at h1
  set f := x (m - 1) - algebraMap R (End R M) c with hf
  have hfL : ∀ v ∈ L, f v ∈ L := fun v hv =>
    L.sub_mem (B.x_mem _ hl v hv) (L.smul_mem c hv)
  have h2 : ∀ p, ∀ u ∈ L, u ≠ 0 → (f ^ p) u = 0 → ∃ u ∈ L, u ≠ 0 ∧ f u = 0 := by
    intro p
    induction p with
    | zero => intro u _ h0 h1; exact absurd h1 h0
    | succ p ih =>
      intro u hu h0 h1
      by_cases h3 : f u = 0
      · exact ⟨u, hu, h0, h3⟩
      · exact ih (f u) (hfL u hu) h3 (by rwa [pow_succ, Module.End.mul_apply] at h1)
  obtain ⟨u, hu, hu0, hfu⟩ := h2 N _ (pr_mem B.x_mem w hv) hu0 h1
  refine hmin (m - 1) ⟨by omega, L ⊓ LinearMap.ker f, inf_le_left.trans (hL.trans hL₀), ?_, ?_⟩
    (by show m - 1 < m; omega)
  · intro h3
    exact hu0 ((Submodule.mem_bot R).1 (h3 ▸ ⟨hu, hfu⟩))
  · have e1 : ∀ v, v ∈ LinearMap.ker f ↔ x (m - 1) v = c • v := fun v => by
      rw [LinearMap.mem_ker, hf, LinearMap.sub_apply, sub_eq_zero]; rfl
    refine ⟨fun j hj v hv => ⟨B.T_mem j (by omega) v hv.1, (e1 _).2 ?_⟩,
      fun l hl' v hv => ⟨B.x_mem l hl' v hv.1, (e1 _).2 ?_⟩, fun l h3 h4 v hv => ?_⟩
    · rw [← H.Tx_far j (m - 1) (by omega) hl (by omega) (by omega), (e1 v).1 hv.2, map_smul]
    · rw [H.xx (m - 1) hl l hl', (e1 v).1 hv.2, map_smul]
    · rcases Nat.eq_or_lt_of_le h3 with h5 | h5
      · rw [← h5]; exact (e1 v).1 hv.2
      · exact B.scalar l (by omega) h4 v hv.1

/-- If `x l - c` is nilpotent on `V`, the words of `V` have the letter `c` at place `l`. -/
theorem word_of_nil (hG : Good S N x n) (sc : Sep S c) {V : Submodule R M} (hV : ∀ l < n, ∀ v ∈ V,
    x l v ∈ V)
    {l : ℕ} (hl : l < n) (hc : ∀ v ∈ V, ((x l - algebraMap R (End R M) c) ^ N) v = 0) {w : ℕ → R}
    (hw : chS S N x n w V ≠ 0) : w l = c := by
  by_contra hne
  have hw' := letter_mem hw l hl
  refine hw (len_eq_zero.2 ((Submodule.eq_bot_iff _).2 ?_))
  rintro _ ⟨v, hv, rfl⟩
  set u := pr S N x n w v
  obtain ⟨r, s, hrs⟩ := (IsCoprime.pow (m := N) (n := N)
    (Polynomial.isCoprime_X_sub_C_of_isUnit_sub (sc _ hw' hne))).symm
  have e1 : ∀ a : R, Polynomial.aeval (x l) ((Polynomial.X - Polynomial.C a) ^ N) =
    (x l - algebraMap R (End R M) a) ^ N := by simp
  have h3 := congrArg (fun p => Polynomial.aeval (x l) p u) hrs
  simp only [map_add, map_mul, map_one, LinearMap.add_apply, Module.End.mul_apply,
    Module.End.one_apply, e1] at h3
  rw [pow_pr hG w v l hl, hc _ (pr_mem hV w hv), map_zero, map_zero, add_zero] at h3
  exact h3.symm

omit [IsNoetherian R M] [IsArtinian R M] in
include H in
theorem tow_eq_top (hM : Simp n T x ⊤) (t : Top S N n T x c m L) :
    tow T 0 m L (n - m) = ⊤ := by
  have h1 := t.le
  obtain ⟨p1, p2, -⟩ := tow_props H t.base (Or.inr rfl) (r := n - m) (by omega)
  refine hM.eq _ le_top ⟨fun j hj => p1 j (Nat.zero_le j) (by omega), p2⟩ fun h0 => ?_
  exact t.simp.ne_bot (eq_bot_iff.2 (h0 ▸ le_tow T 0 m L _))

variable (hu : Adm S q c)

include H hG hu in
/-- **Multiplicities.** -/
theorem mult_top (hM : Simp n T x ⊤) (t : Top S N n T x c m L) {w : ℕ → R}
    (hw : ∀ l, m ≤ l → l < n → w l = c) :
    chS S N x n w ⊤ = (n - m).factorial * chS S N x n w L := by
  have h1 := t.le
  rw [← tow_eq_top H hM t]
  exact chS_tow H t.base hG hu t.free (by omega) hw

include H hG in
theorem mult_eq_zero (hM : Simp n T x ⊤) (t : Top S N n T x c m L) (hm : 0 < m) {w : ℕ → R}
    (hw : ∀ l, m - 1 ≤ l → l < n → w l = c) : chS S N x n w ⊤ = 0 := by
  have h1 := t.le
  rw [← tow_eq_top H hM t]
  exact chS_tow_eq_zero H t.base hG t.free (by omega) hm fun l hl hl' => hw l hl (by omega)

include H hG hu in
/-- The vectors on which all `x l - c`, `l ≥ m`, are nilpotent form the small tower. -/
theorem mem_small (hM : Simp n T x ⊤) (t : Top S N n T x c m L) {v : M}
    (hv : ∀ l, m ≤ l → l < n → ((x l - algebraMap R (End R M) c) ^ N) v = 0) :
    v ∈ tow T m m L (n - m) := by
  have h1 := t.le
  let V : Submodule R M := ⨅ l : Set.Ico m n, LinearMap.ker
    ((x l - algebraMap R (End R M) c) ^ N)
  have hV : ∀ v, v ∈ V ↔ ∀ l, m ≤ l → l < n → ((x l - algebraMap R (End R M) c) ^ N) v = 0 :=
    fun v => by
      simp only [V, Submodule.mem_iInf, LinearMap.mem_ker, Subtype.forall, Set.mem_Ico]
      exact ⟨fun h l h2 h3 => h l ⟨h2, h3⟩, fun h l h2 => h l h2.1 h2.2⟩
  have hs : ∀ l < n, ∀ v ∈ V, x l v ∈ V := fun l hl v hv => (hV _).2 fun i hi hi' => by
    have h2 : Commute ((x i - algebraMap R (End R M) c) ^ N) (x l) :=
      ((hG.comm i hi' l hl).sub_left (Algebra.commutes c (x l))).pow_left N
    have h3 := LinearMap.congr_fun h2 v
    rw [Module.End.mul_apply, Module.End.mul_apply, (hV v).1 hv i hi hi', map_zero] at h3
    exact h3
  have := eq_small H t.base hG hu t.free (r := n - m) (by omega) (V := V)
    (fun v hv => (hV v).2 fun l hl hl' => nil_tow H t.base hG hu (by omega) hl hl' v hv)
    (by rw [tow_eq_top H hM t]; exact le_top)
    (fun w hw l hl hl' => word_of_nil hG hu.sep hs hl' (fun v hv => (hV v).1 hv l hl hl') hw)
  exact this ▸ (hV v).2 hv

omit [DecidableEq R] [IsNoetherian R M] [IsArtinian R M] in
include H in
/-- The sum of `x m, …, x (m + r - 1)` acts on the small tower as the scalar `r c`. -/
theorem sum_x_tow (B : Base n T x c m L) {r : ℕ} (hr : m + r ≤ n) :
    ∀ v ∈ tow T m m L r, ∑ i ∈ range r, x (m + i) v = (r : R) • c • v := by
  induction r with
  | zero => intro v _; simp
  | succ r ih =>
    obtain ⟨-, p2, p3⟩ := tow_props H B (Or.inl rfl) (r := r) (by omega)
    set f : End R M := ∑ i ∈ range (r + 1), x (m + i) with hf
    have hfv : ∀ v, f v = ∑ i ∈ range (r + 1), x (m + i) v := fun v => by
      rw [hf, LinearMap.sum_apply]
    have a1 : ∀ j, m ≤ j → j < m + r → ∀ v, T j (f v) = f (T j v) := by
      intro j hj hj' v
      obtain ⟨i, rfl⟩ : ∃ i, j = m + i := ⟨j - m, by omega⟩
      have e1 : range (r + 1) = insert i (insert (i + 1) ((range (r + 1)).erase i |>.erase (i + 1)))
          := by
        rw [insert_erase, insert_erase]
        · exact Finset.mem_range.2 (by omega)
        · exact Finset.mem_erase.2 ⟨by omega, Finset.mem_range.2 (by omega)⟩
      have e2 : ∀ u, f u = x (m + i) u + (x (m + i + 1) u +
          ∑ l ∈ ((range (r + 1)).erase i).erase (i + 1), x (m + l) u) := fun u => by
        rw [hfv, e1, sum_insert, sum_insert]
        · simp [Finset.erase_insert_eq_erase, add_assoc]
        · simp
        · simp
      rw [e2, e2, map_add, map_add, H.Tx (m + i) (by omega), H.Tx' (m + i) (by omega), map_sum,
        sum_congr rfl fun l hl => H.Tx_far (m + i) (m + l) (by omega)
          (by simp only [mem_erase, Finset.mem_range] at hl; omega)
          (by simp only [mem_erase, Finset.mem_range] at hl; omega)
          (by simp only [mem_erase, Finset.mem_range] at hl; omega) v]
      abel
    have a2 : tow T m m L (r + 1) ≤ LinearMap.ker (f - algebraMap R (End R M) ((r + 1 : ℕ) * c)) :=
      ext_le fun d hd v hv => by
        have h1 : ∀ d, m + d ≤ m + r → f (mv T (m + r) d v) = mv T (m + r) d (f v) := by
          intro d
          induction d with
          | zero => intro _; rfl
          | succ d ihd =>
            intro hd
            rw [mv, Module.End.mul_apply, Module.End.mul_apply, ← a1 _ (by omega) (by omega),
              ihd (by omega)]
        have h2 : f v = ((r + 1 : ℕ) * c : R) • v := by
          rw [hfv, sum_range_succ, ih (by omega) v hv, p3 (m + r) le_rfl (by omega) v hv]
          push_cast; module
        rw [LinearMap.mem_ker, LinearMap.sub_apply, h1 d (by omega), h2, map_smul,
          Module.algebraMap_end_apply, sub_self]
    intro v hv
    have h3 := a2 hv
    rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero, hfv, Module.algebraMap_end_apply] at h3
    rw [h3, mul_smul]

omit H hG in
include hu in
/-- **The socle.** A simple submodule, for `n - 1` strands, of the generalised `c`-eigenspace of
`x (n - 1)` contains the top part `L`. -/
theorem le_of_simple {n : ℕ} (H : IsAffine q (n + 1) T x) (hG : Good S N x (n + 1))
    (hM : Simp (n + 1) T x ⊤) (t : Top S N (n + 1) T x c m L) {V : Submodule R M}
    (hV : Simp n T x V) (hc : ∀ v ∈ V, ((x n - algebraMap R (End R M) c) ^ N) v = 0) :
    m ≤ n ∧ L ≤ V := by
  obtain ⟨T₁, x₁, e⟩ := hV.stab.exists_eqv
  have inj := V.injective_subtype
  have H₁ : IsAffine q n T₁ x₁ := (H.mono n.le_succ).of_injective inj e
  have G₁ : Good S N x₁ n := (hG.mono n.le_succ).of_injective inj e.x
  have M₁ : Simp n T₁ x₁ ⊤ := Simp.top_of_range inj e (by rwa [Submodule.range_subtype])
  obtain ⟨m₁, L₁, -, t₁⟩ := exists_top H₁ G₁ c stab_top M₁.ne_bot
  have hm₁ := t₁.le
  have hm := t.le
  -- a nonzero vector of `L₁` in `M`
  have hL₁ : ∀ v ∈ L₁, ∀ l, m₁ ≤ l → l < n + 1 →
      ((x l - algebraMap R (End R M) c) ^ N) (v : M) = 0 := by
    intro v hv l hl hl'
    rcases Nat.lt_succ_iff_lt_or_eq.1 hl' with h1 | rfl
    · have h2 : ((x₁ l - algebraMap R (End R V) c) ^ N) v = 0 :=
        nil_tow H₁ t₁.base G₁ hu (r := 0) (by omega) hl h1 v hv
      have h3 := map_aeval (f := V.subtype) (e.x l h1) ((Polynomial.X - Polynomial.C c) ^ N) v
      have e1 : ∀ (P : Type _) [AddCommGroup P] [Module R P] (g : End R P),
          Polynomial.aeval g ((Polynomial.X - Polynomial.C c) ^ N) =
            (g - algebraMap R (End R P) c) ^ N := by intros; simp
      rw [e1, e1, h2, map_zero] at h3
      exact h3.symm
    · exact hc _ v.2
  have hmm : m ≤ m₁ := by
    by_contra hlt
    push_neg at hlt
    let W : Submodule R M := ⨅ l : Set.Ico m₁ (n + 1), LinearMap.ker
      ((x l - algebraMap R (End R M) c) ^ N)
    have hW : ∀ v, v ∈ W ↔ ∀ l, m₁ ≤ l → l < n + 1 →
        ((x l - algebraMap R (End R M) c) ^ N) v = 0 := fun v => by
      simp only [W, Submodule.mem_iInf, LinearMap.mem_ker, Subtype.forall, Set.mem_Ico]
      exact ⟨fun h l h2 h3 => h l ⟨h2, h3⟩, fun h l h2 => h l h2.1 h2.2⟩
    have hs : ∀ l < n + 1, ∀ v ∈ W, x l v ∈ W := fun l hl v hv => (hW _).2 fun i hi hi' => by
      have h2 : Commute ((x i - algebraMap R (End R M) c) ^ N) (x l) :=
        ((hG.comm i hi' l hl).sub_left (Algebra.commutes c (x l))).pow_left N
      have h3 := LinearMap.congr_fun h2 v
      rw [Module.End.mul_apply, Module.End.mul_apply, (hW v).1 hv i hi hi', map_zero] at h3
      exact h3
    obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot t₁.simp.ne_bot
    obtain ⟨w, hw⟩ := exists_chS_ne_zero hG.ann (V := W) fun h0 => hv0 (Subtype.ext
      ((Submodule.mem_bot R).1 (h0 ▸ (hW _).2 (hL₁ v hv))))
    have h1 := mult_eq_zero H hG hM t (by omega) (w := w) fun l hl hl' =>
      word_of_nil hG hu.sep hs hl' (fun v hv => (hW v).1 hv l (by omega) hl') hw
    exact hw (Nat.le_zero.1 (h1 ▸ chS_mono le_top))
  have hm' : m₁ ≤ m := by
    by_contra hlt
    push_neg at hlt
    set y := x n - algebraMap R (End R M) c with hy
    have yT : ∀ j, j + 1 < n → ∀ v, T j (y v) = y (T j v) := fun j hj v => by
      rw [hy, LinearMap.sub_apply, LinearMap.sub_apply, map_sub,
        H.Tx_far j n (by omega) (by omega) (by omega) (by omega), Module.algebraMap_end_apply,
        Module.algebraMap_end_apply, map_smul]
    have yx : ∀ l < n, ∀ v, x l (y v) = y (x l v) := fun l hl v => by
      rw [hy, LinearMap.sub_apply, LinearMap.sub_apply, map_sub, H.xx l (by omega) n (by omega),
        Module.algebraMap_end_apply, Module.algebraMap_end_apply, map_smul]
    have yp : ∀ {f : End R M}, (∀ v, f (y v) = y (f v)) → ∀ (p : ℕ) v,
        f ((y ^ p) v) = (y ^ p) (f v) := by
      intro f hf p
      induction p with
      | zero => intro v; rfl
      | succ p ih => intro v; rw [pow_succ', Module.End.mul_apply, Module.End.mul_apply, hf, ih]
    let W : Submodule R M := ⨆ p : ℕ, V.map (y ^ p)
    have W1 : ∀ (f : End R M), (∀ v ∈ V, f v ∈ V) → (∀ v, f (y v) = y (f v)) →
        ∀ v ∈ W, f v ∈ W := by
      intro f h1 h2
      have : W ≤ W.comap f := iSup_le fun p => by
        rintro _ ⟨v, hv, rfl⟩
        rw [Submodule.mem_comap, yp h2]
        exact (le_iSup (fun p => V.map (y ^ p)) p) ⟨_, h1 v hv, rfl⟩
      exact this
    have Wy : ∀ v ∈ W, y v ∈ W := by
      have : W ≤ W.comap y := iSup_le fun p => by
        rintro _ ⟨v, hv, rfl⟩
        rw [Submodule.mem_comap, ← Module.End.mul_apply, ← pow_succ']
        exact (le_iSup (fun p => V.map (y ^ p)) (p + 1)) ⟨v, hv, rfl⟩
      exact this
    have WT : ∀ j, 0 ≤ j → j + 1 < n → ∀ v ∈ W, T j v ∈ W := fun j _ hj =>
      W1 _ (hV.stab.1 j hj) (yT j hj)
    have Wx : ∀ l < n + 1, ∀ v ∈ W, x l v ∈ W := by
      intro l hl v hv
      rcases Nat.lt_succ_iff_lt_or_eq.1 hl with h1 | rfl
      · exact W1 _ (hV.stab.2 l h1) (yx l h1) v hv
      · have := W.add_mem (Wy v hv) (W.smul_mem c hv)
        rwa [hy, LinearMap.sub_apply, Module.algebraMap_end_apply, sub_add_cancel] at this
    have VW : V ≤ W := fun v hv => (le_iSup (fun p => V.map (y ^ p)) 0) ⟨v, hv, rfl⟩
    have hext : ext T 0 n W = ⊤ := hM.eq _ le_top
      ⟨fun j hj => H.T_mem_ext (by omega) WT (Nat.zero_le _) (by omega),
        H.x_mem_ext (by omega) WT (Nat.zero_le _) Wx⟩ fun h0 => hV.ne_bot
          (eq_bot_iff.2 (h0 ▸ VW.trans (le_ext T 0 n W)))
    obtain ⟨w, hw⟩ := exists_chS_ne_zero hG.ann t.simp.ne_bot
    have hwc : ∀ l, m ≤ l → l < n + 1 → w l = c := fun l hl hl' =>
      word_of_scalar hG t.base.x_mem hl' hu.sep (t.base.scalar l hl hl') hw
    have h1 := H.chS_ext_le hG.ann (lo := 0) (h := n) (by omega) (by omega) WT Wx w
    rw [hext] at h1
    obtain ⟨d, -, h2⟩ := Finset.exists_ne_zero_of_sum_ne_zero (fun h0 => hw (by
      rw [h0] at h1; exact Nat.le_zero.1 ((chS_mono le_top).trans h1)))
    refine h2 (len_eq_zero.2 ((Submodule.eq_bot_iff _).2 ?_))
    set w' : ℕ → R := fun l => w (shi n d l) with hw'
    have h3 : chS S N x₁ n w' ⊤ = 0 := mult_eq_zero H₁ G₁ M₁ t₁ (by omega) fun l hl hl' =>
      hwc _ (by unfold shi; split_ifs <;> omega) (shi_lt (by omega) (by omega))
    have h4 : ∀ v ∈ V, pr S N x n w' v = 0 := fun v hv => by
      have := map_pr (f := V.subtype) e.x (S := S) (N := N) w' ⟨v, hv⟩
      rw [pr_eq_zero_of_chS h3 trivial, map_zero] at this
      exact this.symm
    have h5 : W ≤ LinearMap.ker (pr S N x n w') := iSup_le fun p => by
      rintro _ ⟨v, hv, rfl⟩
      have h6 : Commute (pr S N x n w') y := commute_pr
        (fun i hi => (LinearMap.ext (yx i hi) : x i * y = y * x i)) w'
      have h7 := LinearMap.congr_fun (h6.pow_right p) v
      rw [Module.End.mul_apply, Module.End.mul_apply, h4 v hv, map_zero] at h7
      exact h7
    rintro _ ⟨v, hv, rfl⟩
    exact h5 (aeval_mem (Wx n (by omega)) _ hv)
  obtain rfl : m₁ = m := le_antisymm hm' hmm
  refine ⟨hm₁, ?_⟩
  -- on `L₁` the last operator is the scalar as well
  have key : L₁.map V.subtype ≤ L := by
    rintro _ ⟨v, hv, rfl⟩
    have h1 := mem_small H hG hu hM t (hL₁ v hv)
    have h2 := sum_x_tow H t.base (r := n + 1 - m₁) (by omega) _ h1
    have h3 : ∀ l, m₁ ≤ l → l < n → x l (v : M) = c • (v : M) := fun l hl hl' => by
      have := t₁.base.scalar l hl hl' v hv
      have h4 := e.x l hl' v
      rw [this, map_smul] at h4
      exact h4.symm
    refine mem_of_scalar H t.base hG hu (by omega) h1 fun l hl hl' => ?_
    rcases Nat.lt_succ_iff_lt_or_eq.1 hl' with h4 | rfl
    · exact h3 l hl h4
    · have e2 : l + 1 - m₁ = (l - m₁) + 1 := by omega
      rw [e2, sum_range_succ, sum_congr rfl fun i hi => h3 (m₁ + i) (by omega)
        (by have := Finset.mem_range.1 hi; omega), sum_const, card_range, Nat.add_sub_cancel' hl,
        ← Nat.cast_smul_eq_nsmul R] at h2
      push_cast at h2
      rw [add_smul, one_smul] at h2
      exact add_left_cancel h2
  have hL : L₁.map V.subtype = L := t.simp.eq _ key
    ((e.mono hm₁).stab_map t₁.simp.stab) fun h0 => t₁.simp.ne_bot
      (Submodule.map_injective_of_injective inj (h0.trans (Submodule.map_bot _).symm))
  rw [← hL]
  exact Submodule.map_subtype_le V L₁

omit H hG in
include hu in
/-- The generalised `c`-eigenspace of `x (n - 1)` has at most one simple submodule. -/
theorem socle_unique {n : ℕ} (H : IsAffine q (n + 1) T x) (hG : Good S N x (n + 1))
    (hM : Simp (n + 1) T x ⊤) {V W : Submodule R M} (hV : Simp n T x V) (hW : Simp n T x W)
    (hcV : ∀ v ∈ V, ((x n - algebraMap R (End R M) c) ^ N) v = 0)
    (hcW : ∀ v ∈ W, ((x n - algebraMap R (End R M) c) ^ N) v = 0) : V = W := by
  obtain ⟨m, L, -, t⟩ := exists_top H hG c stab_top hM.ne_bot
  have h1 : L ≤ V ⊓ W := le_inf (le_of_simple hu H hG hM t hV hcV).2
    (le_of_simple hu H hG hM t hW hcW).2
  have h2 : V ⊓ W ≠ ⊥ := fun h0 => t.simp.ne_bot (eq_bot_iff.2 (h0 ▸ h1))
  have h3 := hV.stab.inf hW.stab
  rw [← hV.eq _ inf_le_left h3 h2]
  exact hW.eq _ inf_le_right h3 h2

end one

section two

variable {M₁ M₂ D : Type*} [AddCommGroup M₁] [Module R M₁] [IsNoetherian R M₁] [IsArtinian R M₁]
  [AddCommGroup M₂] [Module R M₂] [IsNoetherian R M₂] [IsArtinian R M₂] [AddCommGroup D]
      [Module R D]
  {T₁ x₁ : ℕ → End R M₁} {T₂ x₂ : ℕ → End R M₂} {T₀ x₀ : ℕ → End R D} {m : ℕ}

/-- **The top part determines the module.** Two simple modules whose top parts are isomorphic, for
the same `m`, are isomorphic. -/
theorem iso_of_top (H₁ : IsAffine q n T₁ x₁) (H₂ : IsAffine q n T₂ x₂) (G₁ : Good S N x₁ n)
    (G₂ : Good S N x₂ n) (hu : Adm S q c) (hM₁ : Simp n T₁ x₁ ⊤) (hM₂ : Simp n T₂ x₂ ⊤)
    {f₁ : D →ₗ[R] M₁} {f₂ : D →ₗ[R] M₂} (i₁ : Function.Injective f₁) (i₂ : Function.Injective f₂)
    (e₁ : Eqv m T₀ x₀ T₁ x₁ f₁) (e₂ : Eqv m T₀ x₀ T₂ x₂ f₂)
    (t₁ : Top S N n T₁ x₁ c m (LinearMap.range f₁))
    (t₂ : Top S N n T₂ x₂ c m (LinearMap.range f₂)) :
    ∃ e : M₁ ≃ₗ[R] M₂, Eqv n T₁ x₁ T₂ x₂ e.toLinearMap := by
  have hm := t₁.le
  let T : ℕ → End R (M₁ × M₂) := fun j => (T₁ j).prodMap (T₂ j)
  let x : ℕ → End R (M₁ × M₂) := fun j => (x₁ j).prodMap (x₂ j)
  have H : IsAffine q n T x :=
    { quad := fun j hj v => Prod.ext (H₁.quad j hj v.1) (H₂.quad j hj v.2)
      braid := fun j hj v => Prod.ext (H₁.braid j hj v.1) (H₂.braid j hj v.2)
      far := fun i j hi hj v => Prod.ext (H₁.far i j hi hj v.1) (H₂.far i j hi hj v.2)
      xx := fun i hi j hj v => Prod.ext (H₁.xx i hi j hj v.1) (H₂.xx i hi j hj v.2)
      Tx_far := fun j l hj hl h1 h2 v =>
        Prod.ext (H₁.Tx_far j l hj hl h1 h2 v.1) (H₂.Tx_far j l hj hl h1 h2 v.2)
      Tx := fun j hj v => Prod.ext (H₁.Tx j hj v.1) (H₂.Tx j hj v.2)
      Tx' := fun j hj v => Prod.ext (H₁.Tx' j hj v.1) (H₂.Tx' j hj v.2) }
  have p₁ : Eqv n T x T₁ x₁ (LinearMap.fst R M₁ M₂) := ⟨fun _ _ _ => rfl, fun _ _ _ => rfl⟩
  have p₂ : Eqv n T x T₂ x₂ (LinearMap.snd R M₁ M₂) := ⟨fun _ _ _ => rfl, fun _ _ _ => rfl⟩
  have G : Good S N x n :=
    { comm := fun i hi j hj => LinearMap.ext (H.xx i hi j hj)
      ann := fun l hl => LinearMap.ext fun v => Prod.ext
        (by
          have := map_aeval (f := LinearMap.fst R M₁ M₂) (p₁.x l hl) (ann S N) v
          rw [G₁.ann l hl] at this; exact this)
        (by
          have := map_aeval (f := LinearMap.snd R M₁ M₂) (p₂.x l hl) (ann S N) v
          rw [G₂.ann l hl] at this; exact this) }
  set f := f₁.prod f₂ with hf
  have ef : Eqv m T₀ x₀ T x f := ⟨fun j hj v => Prod.ext (e₁.T j hj v) (e₂.T j hj v),
    fun l hl v => Prod.ext (e₁.x l hl v) (e₂.x l hl v)⟩
  have hsc : ∀ l, m ≤ l → l < n → ∀ v ∈ LinearMap.range f, x l v = c • v := by
    rintro l hl hl' _ ⟨v, rfl⟩
    exact Prod.ext (t₁.base.scalar l hl hl' _ ⟨v, rfl⟩) (t₂.base.scalar l hl hl' _ ⟨v, rfl⟩)
  have sf : Stab m T x (LinearMap.range f) := by
    rw [← Submodule.map_top]; exact ef.stab_map stab_top
  have B : Base n T x c m (LinearMap.range f) := ⟨sf.1, fun l hl v hv => by
    rcases Nat.lt_or_ge l m with h1 | h1
    · exact sf.2 l h1 v hv
    · rw [hsc l h1 hl v hv]; exact Submodule.smul_mem _ _ hv, hsc⟩
  have hfst : (LinearMap.range f).map (LinearMap.fst R M₁ M₂) = LinearMap.range f₁ := by
    rw [← LinearMap.range_comp, hf, LinearMap.fst_prod]
  have hsnd : (LinearMap.range f).map (LinearMap.snd R M₁ M₂) = LinearMap.range f₂ := by
    rw [← LinearMap.range_comp, hf, LinearMap.snd_prod]
  have ker₁ : LinearMap.range f ⊓ LinearMap.ker (LinearMap.fst R M₁ M₂) = ⊥ := by
    rw [eq_bot_iff]
    rintro _ ⟨⟨v, rfl⟩, hv⟩
    have : v = 0 := i₁ (by rw [map_zero]; exact hv)
    rw [this, map_zero]; exact Submodule.zero_mem _
  have hch : ∀ w, chS S N x n w (LinearMap.range f) = chS S N x₁ n w (LinearMap.range f₁) :=
    fun w => by
      rw [chS_ker_add G p₁.x w B.x_mem, ker₁, hfst]
      simp [chS, len_bot]
  have ker₂ : LinearMap.range f ⊓ LinearMap.ker (LinearMap.snd R M₁ M₂) = ⊥ := by
    rw [eq_bot_iff]
    rintro _ ⟨⟨v, rfl⟩, hv⟩
    have : v = 0 := i₂ (by rw [map_zero]; exact hv)
    rw [this, map_zero]; exact Submodule.zero_mem _
  have hch₂ : ∀ w, chS S N x n w (LinearMap.range f) = chS S N x₂ n w (LinearMap.range f₂) :=
    fun w => by
      rw [chS_ker_add G p₂.x w B.x_mem, ker₂, hsnd]
      simp [chS, len_bot]
  set U := tow T 0 m (LinearMap.range f) (n - m) with hU
  obtain ⟨u1, u2, -⟩ := tow_props H B (Or.inr rfl) (r := n - m) (by omega)
  have sU : Stab n T x U := ⟨fun j hj => u1 j (Nat.zero_le _) (by omega), u2⟩
  have hLU : LinearMap.range f ≤ U := le_tow _ _ _ _ _
  have U₁ : U.map (LinearMap.fst R M₁ M₂) = ⊤ := hM₁.eq _ le_top (p₁.stab_map sU) fun h0 =>
    t₁.simp.ne_bot (eq_bot_iff.2 (by rw [← hfst, ← h0]; exact Submodule.map_mono hLU))
  have U₂ : U.map (LinearMap.snd R M₁ M₂) = ⊤ := hM₂.eq _ le_top (p₂.stab_map sU) fun h0 =>
    t₂.simp.ne_bot (eq_bot_iff.2 (by rw [← hsnd, ← h0]; exact Submodule.map_mono hLU))
  obtain ⟨w, hw⟩ := exists_chS_ne_zero G₁.ann t₁.simp.ne_bot
  have hwc : ∀ l, m ≤ l → l < n → w l = c := fun l hl hl' =>
    word_of_scalar G₁ t₁.base.x_mem hl' hu.sep (t₁.base.scalar l hl hl') hw
  have free : ∀ w : ℕ → R, 0 < m → w (m - 1) = c → chS S N x n w (LinearMap.range f) = 0 :=
    fun w hm hw => by rw [hch]; exact t₁.free w hm hw
  have cU := chS_tow H B G hu free (r := n - m) (by omega) hwc
  have c₁ := mult_top H₁ G₁ hu hM₁ t₁ hwc
  have c₂ := mult_top H₂ G₂ hu hM₂ t₂ hwc
  have hpos : 0 < (n - m).factorial * chS S N x₁ n w (LinearMap.range f₁) :=
    Nat.mul_pos (Nat.factorial_pos _) (Nat.pos_of_ne_zero hw)
  -- both projections of `U` are injective
  have k₁ : U ⊓ LinearMap.ker (LinearMap.fst R M₁ M₂) = ⊥ := by
    by_contra h0
    have s1 : Stab n T x (U ⊓ LinearMap.ker (LinearMap.fst R M₁ M₂)) :=
      sU.inf (by rw [LinearMap.ker]; exact p₁.stab_comap stab_bot)
    have h1 : (U ⊓ LinearMap.ker (LinearMap.fst R M₁ M₂)).map (LinearMap.snd R M₁ M₂) = ⊤ :=
      hM₂.eq _ le_top (p₂.stab_map s1) fun h2 => h0 (by
        rw [eq_bot_iff]
        intro v hv
        have h3 : LinearMap.snd R M₁ M₂ v ∈ (⊥ : Submodule R M₂) := h2 ▸ ⟨v, hv, rfl⟩
        exact (Submodule.mem_bot R).2 (Prod.ext hv.2 ((Submodule.mem_bot R).1 h3)))
    have h2 := chS_ker_add G p₁.x w sU.2
    have h3 := chS_ker_add G p₂.x w s1.2
    rw [h1] at h3
    rw [U₁, cU, hch, c₁] at h2
    rw [c₂, ← hch₂, hch] at h3
    omega
  have k₂ : U ⊓ LinearMap.ker (LinearMap.snd R M₁ M₂) = ⊥ := by
    by_contra h0
    have s1 : Stab n T x (U ⊓ LinearMap.ker (LinearMap.snd R M₁ M₂)) :=
      sU.inf (by rw [LinearMap.ker]; exact p₂.stab_comap stab_bot)
    have h1 : (U ⊓ LinearMap.ker (LinearMap.snd R M₁ M₂)).map (LinearMap.fst R M₁ M₂) = ⊤ :=
      hM₁.eq _ le_top (p₁.stab_map s1) fun h2 => h0 (by
        rw [eq_bot_iff]
        intro v hv
        have h3 : LinearMap.fst R M₁ M₂ v ∈ (⊥ : Submodule R M₁) := h2 ▸ ⟨v, hv, rfl⟩
        exact (Submodule.mem_bot R).2 (Prod.ext ((Submodule.mem_bot R).1 h3) hv.2))
    have h2 := chS_ker_add G p₂.x w sU.2
    have h3 := chS_ker_add G p₁.x w s1.2
    rw [h1] at h3
    rw [U₂, cU, hch, c₂, ← hch₂, hch] at h2
    rw [c₁] at h3
    omega
  let a₁ : U ≃ₗ[R] M₁ := LinearEquiv.ofBijective (LinearMap.fst R M₁ M₂ ∘ₗ U.subtype) ⟨by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro v hv
    exact Subtype.ext ((Submodule.mem_bot R).1 (k₁ ▸ ⟨v.2, hv⟩)), fun v => by
    obtain ⟨u, hu, rfl⟩ : v ∈ U.map (LinearMap.fst R M₁ M₂) := U₁ ▸ trivial
    exact ⟨⟨u, hu⟩, rfl⟩⟩
  let a₂ : U ≃ₗ[R] M₂ := LinearEquiv.ofBijective (LinearMap.snd R M₁ M₂ ∘ₗ U.subtype) ⟨by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro v hv
    exact Subtype.ext ((Submodule.mem_bot R).1 (k₂ ▸ ⟨v.2, hv⟩)), fun v => by
    obtain ⟨u, hu, rfl⟩ : v ∈ U.map (LinearMap.snd R M₁ M₂) := U₂ ▸ trivial
    exact ⟨⟨u, hu⟩, rfl⟩⟩
  have key : ∀ (g : End R (M₁ × M₂)) (g₁ : End R M₁) (g₂ : End R M₂), (∀ v ∈ U, g v ∈ U) →
      (∀ v, (g v).1 = g₁ v.1) → (∀ v, (g v).2 = g₂ v.2) →
      ∀ v, a₂ (a₁.symm (g₁ v)) = g₂ (a₂ (a₁.symm v)) := by
    intro g g₁ g₂ hg h1 h2 v
    obtain ⟨u, rfl⟩ := a₁.surjective v
    have e1 : g₁ (a₁ u) = a₁ ⟨g u, hg u u.2⟩ := (h1 u).symm
    rw [e1, a₁.symm_apply_apply, a₁.symm_apply_apply]
    exact h2 u
  exact ⟨a₁.symm.trans a₂, fun j hj => key (T j) _ _ (sU.1 j hj) (fun _ => rfl) fun _ => rfl,
    fun l hl => key (x l) _ _ (sU.2 l hl) (fun _ => rfl) fun _ => rfl⟩

end two

end ModularBranching
