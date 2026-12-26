import BraidKnotOctonion.SiteEmbedding
import MathlibExt.KZHolonomy.GhostResiduesShift

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Tensor powers of `ℂ^d ⊕ ℂ`

Let `U = R^d ⊕ R`, with the last basis vector `g` spanning the trivial module of `𝔤𝔩_d`. A word `Fin n → Fin (d+1)`
has the letter `g` at some sites; call these sites trivial and the others real. For an injection `ι` of `Fin r` into the
sites,

* `inn ι : (R^d)^{⊗r} → U^{⊗n}` puts the factors at the sites `ι` and `g` at all others; `out ι` is the projection back;
* `perm_inn`: a permutation `π` of the sites carries `inn ι` to `inn (π ∘ ι)`; `inn_perm`: `inn (ι ∘ τ) = inn ι ∘ τ`;
* `realE x` is the projection onto the words that are real at `x`; `sites_realE` says that these are commuting
  idempotents, permuted by the permutations of the sites;
* `gRes_inn`: the residue `P(x y) p_x p_y` acts on the image of `inn ι` as the flip of the two factors if both sites are
  real, and as `0` otherwise;
* `gBraid s q qi j`, the braiding of the sites `j, j+1`: `s Ř`, with Jimbo's `Ř`, if both are real, the flip otherwise
  (`gBraid_inn_real`, `gBraid_inn_ghost`);
* `inn_cover`: every word is in the image of `inn ι` for exactly one increasing `ι`.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.GhostStrands

open QOU.SchurWeyl.QuantumGLRing QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssemblyGL KZHolonomy.General

variable {R : Type*} [CommRing R] {d r n : ℕ}

/-- The word with the letters `w` at the sites `ι` and the trivial letter elsewhere. -/
noncomputable def wd (ι : Fin r ↪ Fin n) (w : Fin r → Fin d) : Fin n → Fin (d + 1) :=
  Function.extend ι (fun s => (w s).castSucc) fun _ => Fin.last d

section Words

variable (ι : Fin r ↪ Fin n)

@[simp] theorem wd_site (w : Fin r → Fin d) (s : Fin r) : wd ι w (ι s) = (w s).castSucc :=
  ι.injective.extend_apply _ _ s

theorem wd_off (w : Fin r → Fin d) {x : Fin n} (hx : ∀ s, ι s ≠ x) : wd ι w x = Fin.last d :=
  Function.extend_apply' _ _ x fun ⟨s, hs⟩ => hx s hs

theorem wd_injective : Function.Injective (wd (d := d) ι) := fun w w' h => funext fun s =>
  Fin.castSucc_injective d (by rw [← wd_site, h, wd_site])

theorem wd_real_iff (w : Fin r → Fin d) (x : Fin n) : wd ι w x ≠ Fin.last d ↔ ∃ s, ι s = x := by
  constructor
  · intro h
    by_contra hx
    exact h (wd_off ι w fun s hs => hx ⟨s, hs⟩)
  · rintro ⟨s, rfl⟩
    rw [wd_site]; exact (Fin.castSucc_lt_last _).ne

theorem wd_perm (π : Equiv.Perm (Fin n)) (w : Fin r → Fin d) : wd (ι.trans π.toEmbedding) w ∘ π = wd ι w := by
  funext x
  by_cases hx : ∃ s, ι s = x
  · obtain ⟨s, rfl⟩ := hx
    rw [wd_site]; exact wd_site (ι.trans π.toEmbedding) w s
  · rw [wd_off ι w fun s hs => hx ⟨s, hs⟩]
    exact wd_off _ w fun s hs => hx ⟨s, π.injective hs⟩

theorem wd_perm' (τ : Equiv.Perm (Fin r)) (w : Fin r → Fin d) :
    wd (τ.toEmbedding.trans ι) (w ∘ τ) = wd ι w := by
  funext x
  by_cases hx : ∃ s, ι s = x
  · obtain ⟨s, rfl⟩ := hx
    have h := wd_site (τ.toEmbedding.trans ι) (w ∘ τ) (τ.symm s)
    simp only [Function.Embedding.trans_apply, Equiv.coe_toEmbedding, Equiv.apply_symm_apply,
      Function.comp_apply] at h
    rw [h, wd_site]
  · rw [wd_off ι w fun s hs => hx ⟨s, hs⟩]
    exact wd_off _ _ fun s hs => hx ⟨τ s, hs⟩

/-- A word whose real sites are the sites `ι`. -/
theorem exists_wd {a : Fin n → Fin (d + 1)} (h : ∀ x, a x ≠ Fin.last d ↔ ∃ s, ι s = x) : ∃ w, wd ι w = a := by
  refine ⟨fun s => (a (ι s)).castPred ((h _).2 ⟨s, rfl⟩), funext fun x => ?_⟩
  by_cases hx : ∃ s, ι s = x
  · obtain ⟨s, rfl⟩ := hx; rw [wd_site, Fin.castSucc_castPred]
  · rw [wd_off ι _ fun s hs => hx ⟨s, hs⟩]
    by_contra hne
    exact hx ((h x).1 (Ne.symm hne))

end Words

variable (R) in
/-- **`(R^d)^{⊗r}` at the sites `ι`, the trivial vector elsewhere.** -/
noncomputable def inn (ι : Fin r ↪ Fin n) : Tensor R d r →ₗ[R] Tensor R (d + 1) n where
  toFun φ := Function.extend (wd ι) φ 0
  map_add' φ ψ := by
    funext a
    by_cases h : ∃ w, wd ι w = a
    · obtain ⟨w, rfl⟩ := h
      simp only [Pi.add_apply, (wd_injective ι).extend_apply]
    · simp only [Pi.add_apply, Function.extend_apply' _ _ _ h, Pi.zero_apply, add_zero]
  map_smul' c φ := by
    funext a
    by_cases h : ∃ w, wd ι w = a
    · obtain ⟨w, rfl⟩ := h
      simp only [Pi.smul_apply, (wd_injective ι).extend_apply, RingHom.id_apply]
    · simp only [Pi.smul_apply, Function.extend_apply' _ _ _ h, Pi.zero_apply, smul_zero, RingHom.id_apply]

variable (R) in
/-- The projection to the words whose real sites are `ι`. -/
noncomputable def out (ι : Fin r ↪ Fin n) : Tensor R (d + 1) n →ₗ[R] Tensor R d r where
  toFun ψ w := ψ (wd ι w)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

section Maps

variable (ι : Fin r ↪ Fin n)

@[simp] theorem inn_wd (φ : Tensor R d r) (w : Fin r → Fin d) : inn R ι φ (wd ι w) = φ w :=
  (wd_injective ι).extend_apply _ _ w

theorem inn_off (φ : Tensor R d r) {a : Fin n → Fin (d + 1)} (h : ¬∃ w, wd ι w = a) : inn R ι φ a = 0 :=
  Function.extend_apply' _ _ _ h

theorem out_apply (ψ : Tensor R (d + 1) n) (w : Fin r → Fin d) : out R ι ψ w = ψ (wd ι w) := rfl

@[simp] theorem out_inn (φ : Tensor R d r) : out R ι (inn R ι φ) = φ := funext fun w => inn_wd ι φ w

/-- Two maps into `U^{⊗n}` agree with `inn` if they agree on the words with real sites `ι` and vanish elsewhere. -/
theorem eq_inn {ψ : Tensor R (d + 1) n} {φ : Tensor R d r} (h1 : ∀ w, ψ (wd ι w) = φ w)
    (h0 : ∀ a, (¬∃ w, wd ι w = a) → ψ a = 0) : ψ = inn R ι φ := funext fun a => by
  by_cases h : ∃ w, wd ι w = a
  · obtain ⟨w, rfl⟩ := h; rw [h1, inn_wd]
  · rw [h0 a h, inn_off ι φ h]

variable (R d) in
/-- The permutation `π` of the sites. -/
def permE (π : Equiv.Perm (Fin n)) : Module.End R (Tensor R d n) where
  toFun ψ a := ψ (a ∘ π)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem endOf_perm (π : Equiv.Perm (Fin n)) : endOf R d n (permRepN π) = permE R d π := by
  refine LinearMap.ext fun ψ => funext fun a => ?_
  rw [endOf_apply, Finset.sum_eq_single (a ∘ π)]
  · rw [permRepN_apply, if_pos rfl, one_mul]; rfl
  · intro b _ hb; rw [permRepN_apply, if_neg hb, zero_mul]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- **A permutation of the sites moves the real sites.** -/
theorem perm_inn (π : Equiv.Perm (Fin n)) (φ : Tensor R d r) :
    permE R (d + 1) π (inn R ι φ) = inn R (ι.trans π.toEmbedding) φ := by
  refine eq_inn _ (fun w => ?_) fun a h => ?_
  · change inn R ι φ (wd _ w ∘ π) = _
    rw [wd_perm, inn_wd]
  · refine inn_off ι φ fun ⟨w, hw⟩ => h ⟨w, ?_⟩
    have h2 := wd_perm ι π w
    rw [hw] at h2
    exact π.surjective.injective_comp_right h2

/-- A permutation of the factors. -/
theorem inn_perm (τ : Equiv.Perm (Fin r)) (φ : Tensor R d r) :
    inn R (τ.toEmbedding.trans ι) φ = inn R ι (permE R d τ φ) := by
  refine eq_inn _ (fun w => ?_) fun a h => inn_off _ φ fun ⟨w, hw⟩ => h ⟨w ∘ τ.symm, ?_⟩
  · rw [← wd_perm' ι τ w, inn_wd]; rfl
  · rw [← wd_perm' ι τ, Function.comp_assoc, Equiv.symm_comp_self]; exact hw

variable (R d) in
/-- The projection onto the words that are real at `x`. -/
def realE (x : Fin n) : Module.End R (Tensor R (d + 1) n) where
  toFun ψ a := if a x = Fin.last d then 0 else ψ a
  map_add' ψ ψ' := funext fun a => by simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c ψ := funext fun a => by simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

theorem realE_apply (x : Fin n) (ψ : Tensor R (d + 1) n) (a : Fin n → Fin (d + 1)) :
    realE R d x ψ a = if a x = Fin.last d then 0 else ψ a := rfl

theorem realE_inn_real (s : Fin r) (φ : Tensor R d r) : realE R d (ι s) (inn R ι φ) = inn R ι φ := by
  refine eq_inn _ (fun w => ?_) fun a h => ?_
  · rw [realE_apply, if_neg ((wd_real_iff ι w _).2 ⟨s, rfl⟩), inn_wd]
  · rw [realE_apply, inn_off ι φ h, ite_self]

theorem realE_inn_ghost {x : Fin n} (hx : ∀ s, ι s ≠ x) (φ : Tensor R d r) : realE R d x (inn R ι φ) = 0 := by
  funext a
  rw [realE_apply]
  split_ifs with h
  · rfl
  · exact inn_off ι φ fun ⟨w, hw⟩ => h (by rw [← hw, wd_off ι w hx])

variable (R d n) in
/-- The permutations of the sites, as operators. -/
noncomputable def permHom : Equiv.Perm (Fin n) →* Module.End R (Tensor R d n) :=
  (endOf R d n).toAlgHom.toMonoidHom.comp permRepN

theorem permHom_apply (π : Equiv.Perm (Fin n)) : permHom R d n π = permE R d π := endOf_perm π

/-- The projections `realE` are commuting idempotents, permuted by the permutations of the sites. -/
theorem sites_realE : Sites (permHom R (d + 1) n) (realE R d) where
  idem x := LinearMap.ext fun ψ => funext fun a => by
    rw [Module.End.mul_apply, realE_apply, realE_apply]; split_ifs <;> rfl
  comm x y := LinearMap.ext fun ψ => funext fun a => by
    rw [Module.End.mul_apply, Module.End.mul_apply]; simp only [realE_apply]; split_ifs <;> rfl
  perm π x := LinearMap.ext fun ψ => funext fun a => by
    rw [Module.End.mul_apply, Module.End.mul_apply, permHom_apply]; rfl

/-- Two real sites: the residue is the flip of the two factors. -/
theorem gRes_inn (s t : Fin r) (φ : Tensor R d r) :
    gRes (permHom R (d + 1) n) (realE R d) (ι s) (ι t) (inn R ι φ) =
      inn R ι (permHom R d r (Equiv.swap s t) φ) := by
  rw [gRes, Module.End.mul_apply, Module.End.mul_apply, realE_inn_real, realE_inn_real, permHom_apply, permHom_apply,
    perm_inn, ← inn_perm]
  refine congrArg (fun e => inn R e φ) (Function.Embedding.ext fun u => ?_)
  exact ι.injective.swap_apply s t u

/-- Two real sites, with the shift by `c`. -/
theorem sRes_inn (c : R) (s t : Fin r) (φ : Tensor R d r) :
    sRes (permHom R (d + 1) n) (realE R d) c (ι s) (ι t) (inn R ι φ) =
      inn R ι ((permHom R d r (Equiv.swap s t) - algebraMap R _ c) φ) := by
  rw [sRes, LinearMap.sub_apply, gRes_inn, LinearMap.smul_apply, Module.End.mul_apply, realE_inn_real, realE_inn_real,
    LinearMap.sub_apply, map_sub, Module.algebraMap_end_apply, map_smul]

/-- A trivial site: the residue is `0`. -/
theorem gRes_inn_left {x : Fin n} (hx : ∀ s, ι s ≠ x) (y : Fin n) (φ : Tensor R d r) :
    gRes (permHom R (d + 1) n) (realE R d) x y (inn R ι φ) = 0 := by
  rw [gRes, (sites_realE.comm x y).eq, Module.End.mul_apply, Module.End.mul_apply, realE_inn_ghost ι hx, map_zero,
    map_zero]

theorem gRes_inn_right {y : Fin n} (hy : ∀ s, ι s ≠ y) (x : Fin n) (φ : Tensor R d r) :
    gRes (permHom R (d + 1) n) (realE R d) x y (inn R ι φ) = 0 := by
  rw [sites_realE.gRes_symm]; exact gRes_inn_left ι hy x φ

theorem sRes_inn_left (c : R) {x : Fin n} (hx : ∀ s, ι s ≠ x) (y : Fin n) (φ : Tensor R d r) :
    sRes (permHom R (d + 1) n) (realE R d) c x y (inn R ι φ) = 0 := by
  rw [sRes, LinearMap.sub_apply, gRes_inn_left ι hx, LinearMap.smul_apply, (sites_realE.comm x y).eq,
    Module.End.mul_apply, realE_inn_ghost ι hx, map_zero, smul_zero, sub_zero]

theorem sRes_inn_right (c : R) {y : Fin n} (hy : ∀ s, ι s ≠ y) (x : Fin n) (φ : Tensor R d r) :
    sRes (permHom R (d + 1) n) (realE R d) c x y (inn R ι φ) = 0 := by
  rw [(sites_realE.sRes_pairFourT c).symm]; exact sRes_inn_left ι c hy x φ

end Maps

/-! ### The braiding -/

section Braiding

variable {k m : ℕ} (ι : Fin (k + 1) ↪ Fin (m + 1)) (s q qi : R)

/-- The braiding of the sites `j, j+1`: `s Ř` if both are real, the flip otherwise. -/
noncomputable def gBraid (j : Fin m) : Module.End R (Tensor R (d + 1) (m + 1)) :=
  (s • braidEnd q qi j) * (realE R d j.castSucc * realE R d j.succ) +
    permHom R (d + 1) (m + 1) (Equiv.swap j.castSucc j.succ) * (1 - realE R d j.castSucc * realE R d j.succ)

theorem rCheckN_castSucc (a b c e : Fin d) :
    rCheckN (d := d + 1) q qi (a.castSucc, b.castSucc) (c.castSucc, e.castSucc) = rCheckN q qi (a, b) (c, e) := by
  simp only [rCheckN_apply, Prod.mk.injEq, Fin.castSucc_inj, Fin.castSucc_lt_castSucc_iff]

theorem strandBraid_wd {i : Fin k} {j : Fin m} (h0 : ι i.castSucc = j.castSucc) (h1 : ι i.succ = j.succ)
    (u w : Fin (k + 1) → Fin d) :
    strandBraid (d := d + 1) q qi j (wd ι u) (wd ι w) = strandBraid q qi i u w := by
  rw [strandBraid, strandBraid, braidAt, braidAt, embedPair_apply, embedPair_apply, ← h0, ← h1, wd_site, wd_site,
    wd_site, wd_site, rCheckN_castSucc]
  refine if_congr ⟨fun h s hs hs' => ?_, fun h x hx hx' => ?_⟩ rfl rfl
  · have := h (ι s) (fun e => hs (ι.injective e)) fun e => hs' (ι.injective e)
    rw [wd_site, wd_site] at this
    exact Fin.castSucc_injective d this
  · by_cases hs : ∃ s, ι s = x
    · obtain ⟨s, rfl⟩ := hs
      rw [wd_site, wd_site, h s (fun e => hx (by rw [e])) fun e => hx' (by rw [e])]
    · rw [wd_off ι _ fun s e => hs ⟨s, e⟩, wd_off ι _ fun s e => hs ⟨s, e⟩]

theorem strandBraid_wd_off {i : Fin k} {j : Fin m} (h0 : ι i.castSucc = j.castSucc) (h1 : ι i.succ = j.succ)
    {a : Fin (m + 1) → Fin (d + 1)} (ha : ¬∃ w, wd ι w = a) (w : Fin (k + 1) → Fin d) :
    strandBraid (d := d + 1) q qi j a (wd ι w) = 0 := by
  rw [strandBraid, braidAt, embedPair_apply]
  split_ifs with h
  swap
  · rfl
  by_contra hne
  refine ha (exists_wd ι fun x => ?_)
  have hj : a j.castSucc ≠ Fin.last d ∧ a j.succ ≠ Fin.last d := by
    rw [← h0, ← h1, wd_site, wd_site, rCheckN_apply] at hne
    split_ifs at hne with e1 e2 e3 e4
    all_goals first
      | exact absurd rfl hne
      | (rw [Prod.mk.injEq] at e1; rw [← h0, ← h1, e1.1, e1.2]
         exact ⟨(Fin.castSucc_lt_last _).ne, (Fin.castSucc_lt_last _).ne⟩)
      | (rw [Prod.mk.injEq] at e4; rw [← h0, ← h1, e4.1, e4.2]
         exact ⟨(Fin.castSucc_lt_last _).ne, (Fin.castSucc_lt_last _).ne⟩)
  by_cases hx : x = j.castSucc
  · subst hx; exact ⟨fun _ => ⟨_, h0⟩, fun _ => hj.1⟩
  by_cases hx' : x = j.succ
  · subst hx'; exact ⟨fun _ => ⟨_, h1⟩, fun _ => hj.2⟩
  · rw [h x hx hx']; exact wd_real_iff ι w x

/-- **Two real neighbours are braided by `s Ř`.** -/
theorem gBraid_inn_real {i : Fin k} {j : Fin m} (h0 : ι i.castSucc = j.castSucc) (h1 : ι i.succ = j.succ)
    (φ : Tensor R d (k + 1)) : gBraid s q qi j (inn R ι φ) = inn R ι ((s • braidEnd q qi i) φ) := by
  have e : (realE R d j.castSucc * realE R d j.succ) (inn R ι φ) = inn R ι φ := by
    rw [Module.End.mul_apply, ← h1, realE_inn_real, ← h0, realE_inn_real]
  rw [gBraid, LinearMap.add_apply, Module.End.mul_apply (s • braidEnd _ _ _), Module.End.mul_apply (permHom _ _ _ _),
    LinearMap.sub_apply, e,
    Module.End.one_apply, sub_self, map_zero, add_zero, LinearMap.smul_apply, LinearMap.smul_apply, map_smul]
  refine congrArg (s • ·) ?_
  have hsum : ∀ a, braidEnd (d := d + 1) q qi j (inn R ι φ) a =
      ∑ w, strandBraid (d := d + 1) q qi j a (wd ι w) * φ w := fun a => by
    rw [braidEnd, endOf_apply]
    refine (Fintype.sum_of_injective (wd ι) (wd_injective ι) _ _ (fun b hb => ?_) fun w => by rw [inn_wd]).symm
    rw [inn_off ι φ fun ⟨w, hw⟩ => hb ⟨w, hw⟩, mul_zero]
  refine eq_inn ι (fun u => ?_) fun a ha => ?_
  · rw [hsum, braidEnd, endOf_apply]
    exact Finset.sum_congr rfl fun w _ => by rw [strandBraid_wd ι q qi h0 h1]
  · rw [hsum]
    exact Finset.sum_eq_zero fun w _ => by rw [strandBraid_wd_off ι q qi h0 h1 ha, zero_mul]

end Braiding

/-- **If one of the neighbours is trivial, the braiding is the flip.** -/
theorem gBraid_inn_ghost {m : ℕ} (ι : Fin r ↪ Fin (m + 1)) (s q qi : R) {j : Fin m}
    (h : (∀ s, ι s ≠ j.castSucc) ∨ ∀ s, ι s ≠ j.succ) (φ : Tensor R d r) :
    gBraid s q qi j (inn R ι φ) = inn R (ι.trans (Equiv.swap j.castSucc j.succ).toEmbedding) φ := by
  have e : (realE R d j.castSucc * realE R d j.succ) (inn R ι φ) = 0 := by
    rcases h with h | h
    · rw [(sites_realE.comm _ _).eq, Module.End.mul_apply, realE_inn_ghost ι h, map_zero]
    · rw [Module.End.mul_apply, realE_inn_ghost ι h, map_zero]
  rw [gBraid, LinearMap.add_apply, Module.End.mul_apply (s • braidEnd _ _ _), Module.End.mul_apply (permHom _ _ _ _),
    LinearMap.sub_apply, e, map_zero,
    zero_add, sub_zero, Module.End.one_apply, permHom_apply, perm_inn]

/-! ### All words -/

/-- The increasing enumeration of a set of sites. -/
def enum (S : Finset (Fin n)) : Fin S.card ↪ Fin n := (S.orderEmbOfFin rfl).toEmbedding

theorem enum_mem_iff (S : Finset (Fin n)) (x : Fin n) : (∃ s, enum S s = x) ↔ x ∈ S := by
  have h := Finset.range_orderEmbOfFin S rfl
  rw [← Finset.mem_coe, ← h]; rfl

/-- **Every vector is the sum of its parts with given real sites.** -/
theorem inn_cover (ψ : Tensor R (d + 1) n) : ∑ S : Finset (Fin n), inn R (enum S) (out R (enum S) ψ) = ψ := by
  funext a
  rw [Finset.sum_apply, Finset.sum_eq_single (Finset.univ.filter fun x => a x ≠ Fin.last d)]
  · obtain ⟨w, hw⟩ := exists_wd (enum (Finset.univ.filter fun x => a x ≠ Fin.last d)) (a := a) fun x => by
      rw [enum_mem_iff, Finset.mem_filter]; simp
    generalize enum (Finset.univ.filter fun x => a x ≠ Fin.last d) = ι at hw ⊢
    calc _ = inn R ι (out R ι ψ) (wd ι w) := by rw [hw]
      _ = ψ a := by rw [inn_wd, out_apply, hw]
  · intro S _ hS
    refine inn_off _ _ fun ⟨w, hw⟩ => hS (Finset.ext fun x => ?_)
    rw [Finset.mem_filter, ← hw, wd_real_iff, enum_mem_iff]; simp
  · intro h; exact absurd (Finset.mem_univ _) h

theorem end_ext {X Y : Module.End R (Tensor R (d + 1) n)}
    (h : ∀ (S : Finset (Fin n)) (φ : Tensor R d S.card), X (inn R (enum S) φ) = Y (inn R (enum S) φ)) : X = Y :=
  LinearMap.ext fun ψ => by rw [← inn_cover ψ, map_sum, map_sum]; exact Finset.sum_congr rfl fun S _ => h S _

theorem enum_strictMono (S : Finset (Fin n)) : StrictMono (enum S) := (S.orderEmbOfFin rfl).strictMono

/-- An increasing map is the enumeration of its image. -/
theorem strictMono_induction {C : ∀ r : ℕ, (Fin r ↪ Fin n) → Prop} (h : ∀ S, C S.card (enum S)) {r : ℕ}
    (ι : Fin r ↪ Fin n) (hι : StrictMono ι) : C r ι := by
  have hc : (Finset.univ.map ι).card = r := by rw [Finset.card_map, Finset.card_univ, Fintype.card_fin]
  have e : ι = ((Finset.univ.map ι).orderEmbOfFin hc).toEmbedding := Function.Embedding.ext fun s =>
    congrFun (Finset.orderEmbOfFin_unique hc (fun x => Finset.mem_map_of_mem _ (Finset.mem_univ x)) hι) s
  generalize Finset.univ.map ι = S at hc e
  subst hc
  rw [e]; exact h S

theorem out_enum_ne {S S' : Finset (Fin n)} (h : S ≠ S') (φ : Tensor R d S'.card) :
    out R (enum S) (inn R (enum S') φ) = 0 := by
  funext w
  refine inn_off _ _ fun ⟨w', hw⟩ => h (Finset.ext fun x => ?_)
  rw [← enum_mem_iff S, ← enum_mem_iff S', ← wd_real_iff _ w, ← wd_real_iff _ w', hw]

/-- The operator that acts on the part with real sites `ι` by `X r ι`. -/
noncomputable def diag (X : ∀ r : ℕ, (Fin r ↪ Fin n) → Module.End R (Tensor R d r)) :
    Module.End R (Tensor R (d + 1) n) :=
  ∑ S : Finset (Fin n), inn R (enum S) ∘ₗ X S.card (enum S) ∘ₗ out R (enum S)

theorem diag_inn (X : ∀ r : ℕ, (Fin r ↪ Fin n) → Module.End R (Tensor R d r)) {r : ℕ} (ι : Fin r ↪ Fin n)
    (hι : StrictMono ι) (φ : Tensor R d r) : diag X (inn R ι φ) = inn R ι (X r ι φ) := by
  revert φ
  refine strictMono_induction (C := fun r ι => ∀ φ, diag X (inn R ι φ) = inn R ι (X r ι φ)) (fun S φ => ?_) ι hι
  rw [diag, LinearMap.sum_apply, Finset.sum_eq_single S]
  · simp only [LinearMap.comp_apply, out_inn]
  · intro S' _ hS
    simp only [LinearMap.comp_apply, out_enum_ne hS, map_zero]
  · intro h; exact absurd (Finset.mem_univ _) h

theorem diag_mul (X Y : ∀ r : ℕ, (Fin r ↪ Fin n) → Module.End R (Tensor R d r)) :
    diag X * diag Y = diag fun r ι => X r ι * Y r ι :=
  end_ext fun S φ => by
    rw [Module.End.mul_apply, diag_inn Y _ (enum_strictMono S), diag_inn X _ (enum_strictMono S),
      diag_inn _ _ (enum_strictMono S)]; rfl

theorem diag_one : diag (fun r (_ : Fin r ↪ Fin n) => (1 : Module.End R (Tensor R d r))) = 1 :=
  end_ext fun S φ => diag_inn _ _ (enum_strictMono S) φ

theorem diag_commute_realE (X : ∀ r : ℕ, (Fin r ↪ Fin n) → Module.End R (Tensor R d r)) (x : Fin n) :
    Commute (diag X) (realE R d x) :=
  end_ext fun S φ => by
    rw [Module.End.mul_apply, Module.End.mul_apply, diag_inn X _ (enum_strictMono S)]
    by_cases h : ∃ s, enum S s = x
    · obtain ⟨s, rfl⟩ := h
      rw [realE_inn_real, realE_inn_real, diag_inn X _ (enum_strictMono S)]
    · rw [realE_inn_ghost _ (fun s hs => h ⟨s, hs⟩), realE_inn_ghost _ (fun s hs => h ⟨s, hs⟩), map_zero]

/-! ### Corners -/

/-- An operator on `(R^d)^{⊗r}`, acting on the words with real sites `ι` and by `0` on the others. -/
noncomputable def cut (ι : Fin r ↪ Fin n) : Module.End R (Tensor R d r) →ₗ[R] Module.End R (Tensor R (d + 1) n) where
  toFun X := inn R ι ∘ₗ X ∘ₗ out R ι
  map_add' X Y := by rw [LinearMap.add_comp, LinearMap.comp_add]
  map_smul' c X := by rw [LinearMap.smul_comp, LinearMap.comp_smul]; rfl

theorem cut_apply (ι : Fin r ↪ Fin n) (X : Module.End R (Tensor R d r)) (ψ : Tensor R (d + 1) n) :
    cut ι X ψ = inn R ι (X (out R ι ψ)) := rfl

@[simp] theorem cut_inn (ι : Fin r ↪ Fin n) (X : Module.End R (Tensor R d r)) (φ : Tensor R d r) :
    cut ι X (inn R ι φ) = inn R ι (X φ) := by rw [cut_apply, out_inn]

theorem cut_mul (ι : Fin r ↪ Fin n) (X Y : Module.End R (Tensor R d r)) : cut ι (X * Y) = cut ι X * cut ι Y :=
  LinearMap.ext fun ψ => by rw [Module.End.mul_apply, cut_apply ι Y, cut_inn]; rfl

/-- If `Z` acts on the part `ι` by `X`, then `Z` times the projection to that part is the corner operator of `X`. -/
theorem mul_cut (ι : Fin r ↪ Fin n) {Z : Module.End R (Tensor R (d + 1) n)} {X : Module.End R (Tensor R d r)}
    (h : ∀ φ, Z (inn R ι φ) = inn R ι (X φ)) (Y : Module.End R (Tensor R d r)) : Z * cut ι Y = cut ι (X * Y) :=
  LinearMap.ext fun _ => h _

/-- The projection onto the words whose real sites are `S`, as a product. -/
theorem prod_realE [DecidableEq (Fin n)] (S : Finset (Fin n)) (l : List (Fin n)) (ψ : Tensor R (d + 1) n)
    (a : Fin n → Fin (d + 1)) :
    ((∀ x ∈ l, (a x ≠ Fin.last d ↔ x ∈ S)) →
      (l.map fun x => if x ∈ S then realE R d x else 1 - realE R d x).prod ψ a = ψ a) ∧
    ((¬∀ x ∈ l, (a x ≠ Fin.last d ↔ x ∈ S)) →
      (l.map fun x => if x ∈ S then realE R d x else 1 - realE R d x).prod ψ a = 0) := by
  induction l with
  | nil => exact ⟨fun _ => rfl, fun h => absurd (fun x hx => absurd hx (by simp)) h⟩
  | cons y l ih =>
    simp only [List.map_cons, List.prod_cons, Module.End.mul_apply, List.forall_mem_cons]
    generalize (l.map fun x => if x ∈ S then realE R d x else 1 - realE R d x).prod ψ = χ at ih ⊢
    have hy : (if y ∈ S then realE R d y else 1 - realE R d y) χ a =
        if (a y ≠ Fin.last d ↔ y ∈ S) then χ a else 0 := by
      by_cases h1 : y ∈ S <;> by_cases h2 : a y = Fin.last d <;>
        simp [h1, h2, realE_apply]
    rw [hy]
    refine ⟨fun h => by rw [if_pos h.1]; exact ih.1 h.2, fun h => ?_⟩
    split_ifs with h1
    · exact ih.2 fun h2 => h ⟨h1, h2⟩
    · rfl

/-- **The projection onto a part lies in the algebra of the projections `realE`.** -/
theorem cut_one_mem (ι : Fin r ↪ Fin n) :
    cut ι (1 : Module.End R (Tensor R d r)) ∈ Algebra.adjoin R (Set.range (realE (n := n) R d)) := by
  have e : cut ι (1 : Module.End R (Tensor R d r)) = ((List.finRange n).map fun x =>
      if x ∈ Finset.univ.map ι then realE R d x else 1 - realE R d x).prod := by
    refine LinearMap.ext fun ψ => funext fun a => ?_
    have hS : ∀ x, x ∈ Finset.univ.map ι ↔ ∃ s, ι s = x := fun x => by simp
    by_cases h : ∀ x, a x ≠ Fin.last d ↔ ∃ s, ι s = x
    · rw [(prod_realE _ _ ψ a).1 fun x _ => by rw [hS]; exact h x]
      obtain ⟨w, rfl⟩ := exists_wd ι h
      exact inn_wd ι _ w
    · rw [(prod_realE _ _ ψ a).2 fun h' => h fun x => by rw [← hS]; exact h' x (List.mem_finRange x)]
      exact inn_off ι _ fun ⟨w, hw⟩ => h fun x => by rw [← hw]; exact wd_real_iff ι w x
  rw [e]
  refine list_prod_mem fun X hX => ?_
  obtain ⟨x, -, rfl⟩ := List.mem_map.1 hX
  split_ifs
  · exact Algebra.subset_adjoin ⟨x, rfl⟩
  · exact sub_mem (one_mem _) (Algebra.subset_adjoin ⟨x, rfl⟩)

/-- What commutes with the projections `realE` commutes with the projection onto a part. -/
theorem commute_cut_one (ι : Fin r ↪ Fin n) {Z : Module.End R (Tensor R (d + 1) n)}
    (h : ∀ x, Commute Z (realE R d x)) : Commute Z (cut ι 1) := by
  have := Algebra.adjoin_le (S := Subalgebra.centralizer R {Z}) (s := Set.range (realE (n := n) R d)) (by
    rintro _ ⟨x, rfl⟩
    exact Subalgebra.mem_centralizer_iff R |>.2 fun g hg => by rw [Set.mem_singleton_iff.1 hg]; exact h x)
  exact (Subalgebra.mem_centralizer_iff R).1 (this (cut_one_mem ι)) Z rfl

/-- `realE` on some of the factors. -/
theorem siteEnd_realE {k : ℕ} (ι : Fin k ↪ Fin n) (x : Fin k) :
    SiteEmbedding.siteEnd ι (realE R d x) = realE R d (ι x) := LinearMap.ext fun ψ => funext fun a => by
  rw [SiteEmbedding.siteEnd_apply, realE_apply, realE_apply]
  refine if_congr Iff.rfl rfl ?_
  exact congrArg ψ (SiteEmbedding.repl_self ι a)

/-- The braiding `gBraid` of two neighbouring factors goes to that of their images. -/
theorem siteEnd_gBraid {k m : ℕ} (ι : Fin (k + 1) ↪ Fin (m + 1)) (s q qi : R) {i : Fin k} {j : Fin m}
    (h0 : ι i.castSucc = j.castSucc) (h1 : ι i.succ = j.succ) :
    SiteEmbedding.siteEnd ι (gBraid (d := d) s q qi i) = gBraid s q qi j := by
  have hb : SiteEmbedding.siteEnd ι (braidEnd (d := d + 1) q qi i) = braidEnd q qi j := by
    rw [braidEnd, braidEnd, ← SiteEmbedding.endOf_siteHom, SiteEmbedding.siteHom_strandBraid ι q qi h0 h1]
  have hp : SiteEmbedding.siteEnd ι (permHom R (d + 1) (k + 1) (Equiv.swap i.castSucc i.succ)) =
      permHom R (d + 1) (m + 1) (Equiv.swap j.castSucc j.succ) := by
    change SiteEmbedding.siteEnd ι (endOf R (d + 1) (k + 1) (permRepN _)) = endOf R (d + 1) (m + 1) (permRepN _)
    rw [← SiteEmbedding.endOf_siteHom, SiteEmbedding.siteHom_perm ι (σ := Equiv.swap j.castSucc j.succ) (fun s => ?_)
      fun x hx => ?_]
    · rw [← h0, ← h1]; exact ι.injective.swap_apply _ _ s
    · rw [← h0, ← h1]; exact Equiv.swap_apply_of_ne_of_ne (hx _).symm (hx _).symm
  rw [gBraid, gBraid, map_add, map_mul, map_mul, map_mul, map_sub, map_mul, map_one, map_smul, hb, hp, siteEnd_realE, siteEnd_realE,
    h0, h1]

end QOU.SchurWeyl.GhostStrands
