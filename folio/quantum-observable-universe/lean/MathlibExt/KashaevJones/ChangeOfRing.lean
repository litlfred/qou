import MathlibExt.KashaevJones.OpenInvariant

/-!
# Change of the ground ring for enhanced Yang–Baxter operators

`S.map φ` is the enhanced operator `S ⊗_R S'` along `φ : R → S'`, and `openInv_map` says that its open invariant is the
image of the open invariant of `S`.

-- Ref: [murakami-murakami2001] §1
-/

namespace MathlibExt.KashaevJones

open Finsupp QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

variable {R R' : Type*} [CommRing R] [CommRing R'] (φ : R →+* R') {ι : Type*}

theorem mapE_ampL {J K : Type*} (f : Op R J) : mapE φ (ampL f : Op R (J × K)) = ampL (mapE φ f) := mapE_fib φ _ f

theorem mapE_ampR {J K : Type*} (f : Op R K) : mapE φ (ampR f : Op R (J × K)) = ampR (mapE φ f) := mapE_fib φ _ f

theorem mapE_last2 {J K L : Type*} (f : Op R (K × L)) :
    mapE φ (last2 f : Op R ((J × K) × L)) = last2 (mapE φ f) := mapE_fib φ _ f

theorem mapE_up {n : ℕ} (f : Op R (Strand ι n)) : mapE φ (up f) = up (mapE φ f) := mapE_fib φ _ f

theorem mapE_lst {n : ℕ} (f : Op R ι) : mapE φ (lst (n := n) f) = lst (mapE φ f) := mapE_fib φ _ f

theorem mapE_lst2 {n : ℕ} (f : Op R (ι × ι)) : mapE φ (lst2 (n := n) f) = lst2 (mapE φ f) := mapE_fib φ _ f

theorem mapE_gen (B : (Op R (ι × ι))ˣ) (n : ℕ) : ∀ i, i + 1 < n →
    mapE φ (gen B n i).1 = (gen (Units.map (mapE φ).toMonoidHom B) n i).1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    intro i hi
    obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    by_cases h : i = n
    · subst h; rw [gen_last, gen_last, mapE_lst2]; rfl
    · rw [gen_lt _ n i h, gen_lt _ n i h, mapE_up, ih i (by omega)]

variable [Fintype ι]

theorem mapE_sp {n : ℕ} (f : Op R (Strand ι (n + 1))) : mapE φ (sp f) = sp (mapE φ f) := mapE_pTr φ f

theorem mapE_openTr (m : Op R ι) (n : ℕ) : ∀ f : Op R (Strand ι (n + 1)),
    mapE φ (openTr m n f) = openTr (mapE φ m) n (mapE φ f) := by
  induction n with
  | zero => intro f; rfl
  | succ n ih => intro f; rw [openTr_succ, openTr_succ, ih, mapE_sp, map_mul, mapE_lst]

/-- Change of the ground ring. -/
noncomputable def Enhanced.map (S : Enhanced R ι) : Enhanced R' ι where
  br := Units.map (mapE φ).toMonoidHom S.br
  mu := mapE φ S.mu
  al := Units.map φ.toMonoidHom S.al
  be := Units.map φ.toMonoidHom S.be
  yb := by
    have h := congrArg (mapE φ) S.yb
    simp only [map_mul, mapE_ampL, mapE_last2] at h
    exact h
  comm := by
    have h := congrArg (mapE φ) S.comm
    simp only [map_mul, mapE_ampL, mapE_ampR] at h
    exact h
  pos := by
    have h := congrArg (mapE φ) S.pos
    rw [mapE_pTr, map_mul, mapE_ampR, mapE_smul, map_one] at h
    rw [← map_mul]; exact h
  neg := by
    have h := congrArg (mapE φ) S.neg
    rw [mapE_pTr, map_mul, mapE_ampR, mapE_smul, map_one] at h
    rw [← map_inv, ← map_inv, ← map_mul]; exact h

theorem Enhanced.rep_map (S : Enhanced R ι) (n : ℕ) (b : BraidGroup n) :
    ((S.map φ).rep n b).1 = mapE φ (S.rep n b).1 := by
  have h : (S.map φ).rep n = (Units.map (mapE φ).toMonoidHom).comp (S.rep n) :=
    PresentedGroup.ext fun i => by
      change braidRep _ _ n (σ i) = Units.map _ (braidRep _ _ n (σ i))
      rw [braidRep_σ, braidRep_σ]
      exact Units.ext (mapE_gen φ S.br (n + 1) i (by have := i.2; omega)).symm
  exact congrArg Units.val (DFunLike.congr_fun h b)

theorem Enhanced.openInv_map (S : Enhanced R ι) (n : ℕ) (b : BraidGroup n) :
    (S.map φ).openInv n b = mapE φ (S.openInv n b) := by
  rw [Enhanced.openInv, Enhanced.openInv, mapE_smul, mapE_openTr, rep_map]
  congr 1
  change ((Units.map φ.toMonoidHom S.al ^ _ * Units.map φ.toMonoidHom S.be ^ _ : R'ˣ) : R') = _
  rw [← map_zpow, ← map_zpow, ← map_mul]; rfl

/-- The open invariant depends only on the four data of the enhanced operator. -/
theorem Enhanced.openInv_congr {S S' : Enhanced R ι} (h₁ : S.br.1 = S'.br.1) (h₂ : S.mu = S'.mu) (h₃ : S.al = S'.al)
    (h₄ : S.be = S'.be) (n : ℕ) (b : BraidGroup n) : S.openInv n b = S'.openInv n b := by
  have h : S = S' := by
    obtain ⟨br, mu, al, be, _, _, _, _⟩ := S
    obtain ⟨br', mu', al', be', _, _, _, _⟩ := S'
    obtain rfl : br = br' := Units.ext h₁
    obtain rfl : mu = mu' := h₂
    obtain rfl : al = al' := h₃
    obtain rfl : be = be' := h₄
    rfl
  rw [h]

end MathlibExt.KashaevJones
