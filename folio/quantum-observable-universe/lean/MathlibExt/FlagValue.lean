import MathlibExt.FlagCycle

/-!
# The sum of an invariant cocycle over the flags of a triangulation

Let `I` be an invariant cocycle on simplices, and `K` its value on the simplices with one more vertex, a cone point. If `I` and `K` are
coboundaries of invariant cochains on small simplices, except for the faces that contain a cone point, then the sum of `K` over the flags of a
triangulation only depends on those faces (`sum_flags`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FlagCycle

open Finsupp MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SubdivisionCone
  MathlibExt.AffineSimplicialEmbedding

universe u

variable {k : Type*} [CommRing k] {Γ : Type*}

section moved

variable {A : AffineSimplicial.{u}} [∀ n, SMul Γ (A.S n)]

/-- The action of an element of the group. -/
def actHom (hc : ∀ (γ : Γ) {m p : ℕ} (w : Fin (m + 1) → Δ p) (σ : A.S p), γ • A.act w σ = A.act w (γ • σ)) (γ : Γ) : Hom A A where
  f σ := γ • σ
  f_act w σ := hc γ w σ

theorem fwd_sub_mem (hc : ∀ (γ : Γ) {m p : ℕ} (w : Fin (m + 1) → Δ p) (σ : A.S p), γ • A.act w σ = A.act w (γ • σ)) (γ : Γ) {n : ℕ} (y : SC A k n) :
    fwd k (actHom hc γ) n y - y ∈ moved k Γ (X := A.S n) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, add_sub_add_comm]; exact Submodule.add_mem _ hx hy
  | single σ c =>
    rw [← mul_one c, ← smul_eq_mul, ← smul_single, map_smul, ← smul_sub, fwd, lmapDomain_apply, mapDomain_single]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨(γ, σ), rfl⟩)

/-- Subdivision preserves the chains `γσ - σ`. -/
theorem sS_mem_moved (hc : ∀ (γ : Γ) {m p : ℕ} (w : Fin (m + 1) → Δ p) (σ : A.S p), γ • A.act w σ = A.act w (γ • σ)) {n : ℕ} {y : SC A k n}
    (hy : y ∈ moved k Γ (X := A.S n)) : sS n y ∈ moved k Γ (X := A.S n) ∧ sT n y ∈ moved k Γ (X := A.S (n + 1)) := by
  induction hy using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨γ, σ⟩, rfl⟩ := hx
    have e : single (γ • σ) (1 : k) = fwd k (actHom hc γ) n (single σ 1) := by rw [fwd, lmapDomain_apply, mapDomain_single]; rfl
    show sS n (single (γ • σ) 1 - single σ 1) ∈ _ ∧ sT n (single (γ • σ) 1 - single σ 1) ∈ _
    rw [map_sub, map_sub, e, ← fwd_sS, ← fwd_sT]
    exact ⟨fwd_sub_mem hc γ _, fwd_sub_mem hc γ _⟩
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, map_add]; exact ⟨Submodule.add_mem _ hx.1 hy.1, Submodule.add_mem _ hx.2 hy.2⟩
  | smul c x _ hx => rw [map_smul, map_smul]; exact ⟨Submodule.smul_mem _ _ hx.1, Submodule.smul_mem _ _ hx.2⟩

/-- An invariant functional vanishes on the chains `γσ - σ`. -/
theorem apply_moved {X : Type*} [SMul Γ X] {G : Type*} [AddCommGroup G] [Module k G] {f : (X →₀ k) →ₗ[k] G}
    (hf : ∀ (γ : Γ) x, f (single (γ • x) 1) = f (single x 1)) {y : X →₀ k} (hy : y ∈ moved k Γ (X := X)) : f y = 0 := by
  have : moved k Γ (X := X) ≤ LinearMap.ker f := Submodule.span_le.2 fun _ ⟨x, hx⟩ => by
    rw [← hx]; exact LinearMap.mem_ker.2 (by rw [map_sub, hf, sub_self])
  exact LinearMap.mem_ker.1 (this hy)

end moved

variable {Y S F : Type u} [SMul Γ Y] [SMul Γ S] [Fintype F] {ε : F → ℤ} {v : F → S} {p q : F → Fin 3 → Y} {A : AffineSimplicial.{u}}
  [∀ n, SMul Γ (A.S n)] {str : ∀ {n : ℕ}, (Fin (n + 1) → Y) → A.S n} {G : Type*} [AddCommGroup G] [Module k G]
  {I : SC A k 3 →ₗ[k] G} {K : SC (coneOver S A) k 2 →ₗ[k] G}

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **Moving the points of the flags.** The sum of `K` over the flags does not change. -/
theorem sum_move (h : Flags Γ ε v p q) (hs : ∀ (γ : Γ) {n : ℕ} (w : Fin (n + 1) → Y), str (fun j => γ • w j) = γ • str w)
    (hf : ∀ {n : ℕ} (w : Fin (n + 2) → Y) i, A.act (fv n i) (str w) = str (w ∘ i.succAbove))
    (hK : ∀ y, K (sbd 2 y) = I (fwd k (forget S A) 3 y)) (hKi : ∀ (γ : Γ) (s : S) σ, K (single (γ • s, γ • σ) 1) = K (single (s, σ) 1)) :
    K (cones str k ε v p) = I (prisms str k ε p q) + K (cones str k ε v q) := by
  have b3 : ∀ s : S, ∀ a b c d : Y, sbd (A := coneOver S A) 2 (single (s, str ![a, b, c, d]) (1 : k)) =
      (single (s, str ![b, c, d]) 1 - single (s, str ![a, c, d]) 1 + single (s, str ![a, b, d]) 1 - single (s, str ![a, b, c]) 1 :
        SC (coneOver S A) k 2) := fun s a b c d => by
    have e : ∀ i, (coneOver S A).act (fv 2 i) (s, str ![a, b, c, d]) = (s, str (![a, b, c, d] ∘ i.succAbove)) := fun i => Prod.ext rfl (hf _ i)
    rw [sbd_single (A := coneOver S A), Fin.sum_univ_four, e, e, e, e, show ![a, b, c, d] ∘ Fin.succAbove 0 = ![b, c, d] from funext fun j => by fin_cases j <;> rfl,
      show ![a, b, c, d] ∘ Fin.succAbove 1 = ![a, c, d] from funext fun j => by fin_cases j <;> rfl,
      show ![a, b, c, d] ∘ Fin.succAbove 2 = ![a, b, d] from funext fun j => by fin_cases j <;> rfl,
      show ![a, b, c, d] ∘ Fin.succAbove 3 = ![a, b, c] from funext fun j => by fin_cases j <;> rfl]
    simp [sub_eq_add_neg, pow_succ]
  let κ : S → A.S 2 → G := fun s σ => K (single (s, σ) 1)
  have b : ∀ s : S, ∀ a b c d : Y, I (single (str ![a, b, c, d]) 1) =
      κ s (str ![b, c, d]) - κ s (str ![a, c, d]) + κ s (str ![a, b, d]) - κ s (str ![a, b, c]) := fun s a b c d => by
    have := hK (single (s, str ![a, b, c, d]) 1)
    rw [b3, map_sub, map_add, map_sub, fwd, lmapDomain_apply, mapDomain_single] at this
    exact this.symm
  let P : F → Fin 3 → Fin 3 → G := fun x i j => κ (v x) (str ![p x i, q x i, q x j]) - κ (v x) (str ![p x i, p x j, q x j])
  have key : ∀ x, I (prism str k (p x) (q x)) = κ (v x) (str (q x)) - κ (v x) (str (p x)) - (P x 1 2 - P x 0 2 + P x 0 1) := fun x => by
    have e1 : κ (v x) (str (q x)) = κ (v x) (str ![q x 0, q x 1, q x 2]) := by congr 2; funext j; fin_cases j <;> rfl
    have e2 : κ (v x) (str (p x)) = κ (v x) (str ![p x 0, p x 1, p x 2]) := by congr 2; funext j; fin_cases j <;> rfl
    rw [e1, e2]
    simp only [prism, map_add, map_sub, b (v x), P]
    abel
  have h1 : ∑ x, ε x • P x 1 2 = 0 := h.sum_eq_zero 1 fun x => by
    obtain ⟨e0, e⟩ := h.edge x
    simp only [P, e0, e 1 (by decide), e 2 (by decide)]
  have h2 : ∑ x, ε x • P x 0 2 = 0 := h.sum_eq_zero 2 fun x => by
    obtain ⟨e0, e⟩ := h.face x
    simp only [P, e0, e 0 (by decide), e 2 (by decide)]
  have s3 : ∀ (γ : Γ) (a b c : Y), str ![γ • a, γ • b, γ • c] = γ • str ![a, b, c] := fun γ a b c => by
    rw [← hs]; congr 1; funext j; fin_cases j <;> rfl
  have h3 : ∑ x, ε x • P x 0 1 = 0 := h.sum_eq_zero 3 fun x => by
    obtain ⟨γ, e0, e⟩ := h.cross x
    simp only [P, κ, e0, e 0 (by decide), e 1 (by decide), s3, hKi]
  have c : ∀ w : F → Fin 3 → Y, K (cones str k ε v w) = ∑ x, ε x • κ (v x) (str (w x)) := fun w => by
    rw [cones, map_sum]; exact Finset.sum_congr rfl fun x _ => map_zsmul K _ _
  rw [c, c, prisms, map_neg, map_sum]
  have : ∀ x, I (ε x • prism str k (p x) (q x)) = ε x • κ (v x) (str (q x)) - ε x • κ (v x) (str (p x)) -
      (ε x • P x 1 2 - ε x • P x 0 2 + ε x • P x 0 1) := fun x => by
    rw [map_zsmul, key, smul_sub, smul_sub, smul_add, smul_sub]
  simp only [this, Finset.sum_sub_distrib, Finset.sum_add_distrib, h1, h2, h3]
  abel

/-- **The sum of an invariant cocycle over the flags of a triangulation** only depends on the faces that contain a cone point. -/
theorem sum_flags (h : Flags Γ ε v p q) (hs : ∀ (γ : Γ) {n : ℕ} (w : Fin (n + 1) → Y), str (fun j => γ • w j) = γ • str w)
    (hf : ∀ {n : ℕ} (w : Fin (n + 2) → Y) i, A.act (fv n i) (str w) = str (w ∘ i.succAbove))
    (hc : ∀ (γ : Γ) {m p : ℕ} (w : Fin (m + 1) → Δ p) (σ : A.S p), γ • A.act w σ = A.act w (γ • σ)) (hI : ∀ y, I (sbd 3 y) = 0)
    (hIi : ∀ (γ : Γ) σ, I (single (γ • σ) 1) = I (single σ 1)) (hK : ∀ y, K (sbd 2 y) = I (fwd k (forget S A) 3 y))
    (hKi : ∀ (γ : Γ) (s : S) σ, K (single (γ • s, γ • σ) 1) = K (single (s, σ) 1)) {Λ : SC A k 2 →ₗ[k] G} {Λ' : SC (coneOver S A) k 1 →ₗ[k] G}
    (hΛ : ∀ (γ : Γ) σ, Λ (single (γ • σ) 1) = Λ (single σ 1)) {V : Sieve A} {W : Sieve (coneOver S A)}
    (hV : ∀ σ : A.S 3, V.P σ → I (single σ 1) = Λ (sbd 2 (single σ 1)))
    (hW : ∀ τ : (coneOver S A).S 2, W.P τ → K (single τ 1) = Λ (fwd k (forget S A) 2 (single τ 1)) - Λ' (sbd 1 (single τ 1)))
    (hVs : ∀ w : Fin 4 → Y, ∃ r, Leb V (str w) r) (hWs : ∀ x, ∃ r, Leb (A := coneOver S A) W (v x, str (q x)) r) :
    ∃ R, ∀ r, R ≤ r → ∑ x, ε x • K (single (v x, str (p x)) 1) = -Λ' ((sS 1 ^ r) (sbd 1 (cones str k ε v q))) := by
  obtain ⟨he, ht⟩ := flag_cycle (k := k) str h hs hf
  have hc' : ∀ (γ : Γ) {m p : ℕ} (w : Fin (m + 1) → Δ p) (σ : (coneOver S A).S p),
      ((γ • σ.1, γ • ((coneOver S A).act w σ).2) : S × A.S m) = (coneOver S A).act w ((γ • σ.1, γ • σ.2) : S × A.S p) := fun γ m p w σ =>
    Prod.ext rfl (hc γ w σ.2)
  letI : ∀ n, SMul Γ ((coneOver S A).S n) := fun n => inferInstanceAs (SMul Γ (S × A.S n))
  have small : ∀ {X : AffineSimplicial.{u}} {n : ℕ} {U : Sieve X} {ι : Type u} [Fintype ι] (c : ι → ℤ) (σ : ι → X.S n), (∀ x, ∃ r, Leb U (σ x) r) →
      ∃ R, ∀ r, R ≤ r → (sS n ^ r) (∑ x, c x • single (σ x) (1 : k)) ∈ Csm U k n := fun {X n U ι _} c σ hσ => by
    choose R hR using hσ
    refine ⟨Finset.univ.sup R, fun r hr => ?_⟩
    rw [map_sum]
    refine Submodule.sum_mem _ fun x _ => ?_
    rw [map_zsmul]
    exact zsmul_mem (sS_pow_mem ((hR x).mono ((Finset.le_sup (Finset.mem_univ x)).trans hr))) _
  have hVe : ∃ R, ∀ r, R ≤ r → (sS 3 ^ r) (prisms str k ε p q) ∈ Csm V k 3 := by
    obtain ⟨R₁, h₁⟩ := small ε (fun x => str ![p x 0, q x 0, q x 1, q x 2]) fun x => hVs _
    obtain ⟨R₂, h₂⟩ := small ε (fun x => str ![p x 0, p x 1, q x 1, q x 2]) fun x => hVs _
    obtain ⟨R₃, h₃⟩ := small ε (fun x => str ![p x 0, p x 1, p x 2, q x 2]) fun x => hVs _
    refine ⟨max R₁ (max R₂ R₃), fun r hr => ?_⟩
    simp only [prisms, prism, smul_add, smul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib]
    rw [map_neg, map_add, map_sub]
    exact neg_mem (add_mem (sub_mem (h₁ r ((le_max_left _ _).trans hr)) (h₂ r ((le_max_left _ _).trans ((le_max_right _ _).trans hr))))
      (h₃ r ((le_max_right _ _).trans ((le_max_right _ _).trans hr))))
  obtain ⟨R, hR⟩ := local_to_global (forget S A) hI hK (D := moved k Γ (X := A.S 2)) (D' := moved k Γ (X := (coneOver S A).S 1))
    (fun y hy => ⟨(sS_mem_moved hc hy).1, apply_moved hIi (sS_mem_moved hc hy).2⟩)
    (fun y hy => ⟨(sS_mem_moved (A := coneOver S A) hc' hy).1, apply_moved (fun γ x => hKi γ x.1 x.2) (sS_mem_moved (A := coneOver S A) hc' hy).2⟩)
    (fun y hy => apply_moved hΛ hy) hV hW hVe (small (X := coneOver S A) ε (fun x => (v x, str (q x))) hWs) he ht
  refine ⟨R, fun r hr => ?_⟩
  refine Eq.trans ?_ (hR r hr)
  refine Eq.trans ?_ (sum_move h hs hf hK hKi)
  rw [cones, map_sum]
  exact Finset.sum_congr rfl fun x _ => (map_zsmul K _ _).symm

end MathlibExt.FlagCycle
