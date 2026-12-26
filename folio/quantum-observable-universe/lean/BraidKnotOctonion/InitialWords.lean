import BraidKnotOctonion.PolynomialGl
import BraidKnotOctonion.WordContent

/-!
# Symmetric tensors of all degrees inside one tensor power

`U = R^d ⊕ R`. In `U^{⊗N}` lie the spaces `(R^d)^{⊗r}`, `r ≤ N`: the words whose first `r` letters are real and whose other
letters are trivial.

* `parts N x = ⊕_r x_r`: the operators `x_r` on `(R^d)^{⊗r}`, together; `parts_mul`; `parts_fix`;
* `braid_jw`: the parts of a quantum symmetric tensor `jw φ` are eigenvectors of Jimbo's braidings, with eigenvalue `q`;
* `parts_jw`: if every `x_r` fixes the part of degree `r` of `jw φ`, then `parts x` fixes `jw φ`;
* `jw_content`: the word of a monomial `x^a` has `a_l` letters `x_l`.

Base ring: any commutative ring.

-- Ref: [jimbo1986]; [toledano-laredo2000] §5.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.InitialWords

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
  QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SymWords QOU.SchurWeyl.PolyR QOU.SchurWeyl.PolyBraid QOU.SchurWeyl.PolyGl QOU.SchurWeyl.CasimirSites KZHolonomy.Cabling
  QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.IwahoriHecke.TensorEmbedGL

universe w

variable {R : Type w} [CommRing R] {d n N r : ℕ}

/-- The first `r` of `N` places. -/
abbrev ini (h : r ≤ N) : Fin r ↪ Fin N := Fin.castLEEmb h

theorem ini_range (h : r ≤ N) (x : Fin N) : (∃ s, ini h s = x) ↔ (x : ℕ) < r :=
  ⟨fun ⟨s, hs⟩ => by rw [← hs]; exact s.2, fun hx => ⟨⟨x, hx⟩, Fin.ext rfl⟩⟩

theorem out_inn_ne {r' : ℕ} (h : r ≤ N) (h' : r' ≤ N) (hne : r ≠ r') (φ : Tensor R d r') :
    out R (ini h) (inn R (ini h') φ) = 0 := funext fun w => by
  rw [out_apply]
  refine inn_off _ φ fun ⟨w', e⟩ => ?_
  have key : ∀ x : Fin N, (x : ℕ) < r ↔ (x : ℕ) < r' := fun x => by
    rw [← ini_range h, ← ini_range h', ← wd_real_iff (ini h) w, ← wd_real_iff (ini h') w', e]
  rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
  · exact lt_irrefl _ ((key ⟨r, by omega⟩).2 hlt)
  · exact lt_irrefl _ ((key ⟨r', by omega⟩).1 hlt)

/-- **The operators `x_r` on the words of `r ≤ N` real letters, together.** -/
noncomputable def parts (N : ℕ) (x : ∀ r, Module.End R (Tensor R d r)) : Module.End R (Tensor R (d + 1) N) :=
  ∑ r : Fin (N + 1), cut (ini (Nat.lt_succ_iff.1 r.2)) (x r)

theorem parts_apply (x : ∀ r, Module.End R (Tensor R d r)) (ψ : Tensor R (d + 1) N) :
    parts N x ψ = ∑ r : Fin (N + 1), inn R (ini (Nat.lt_succ_iff.1 r.2)) (x r (out R (ini (Nat.lt_succ_iff.1 r.2)) ψ)) := by
  rw [parts, LinearMap.sum_apply]; rfl

theorem out_parts (x : ∀ r, Module.End R (Tensor R d r)) (ψ : Tensor R (d + 1) N) (h : r ≤ N) :
    out R (ini h) (parts N x ψ) = x r (out R (ini h) ψ) := by
  rw [parts_apply, map_sum, Finset.sum_eq_single ⟨r, Nat.lt_succ_iff.2 h⟩]
  · exact out_inn _ _
  · intro r' _ hr
    exact out_inn_ne _ _ (fun e => hr (Fin.ext e.symm)) _
  · exact fun h => absurd (Finset.mem_univ _) h

theorem parts_mul (x y : ∀ r, Module.End R (Tensor R d r)) : parts N x * parts N y = parts N fun r => x r * y r :=
  LinearMap.ext fun ψ => by
    rw [Module.End.mul_apply, parts_apply x, parts_apply (fun r => x r * y r)]
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [out_parts, Module.End.mul_apply]

/-- `ψ` vanishes on every word that is not `r` real letters followed by trivial ones. -/
def IsIni (ψ : Tensor R (d + 1) N) : Prop := ∀ w, ψ w ≠ 0 → ∃ r ≤ N, ∀ x, w x ≠ Fin.last d ↔ (x : ℕ) < r

theorem isIni_parts (x : ∀ r, Module.End R (Tensor R d r)) (ψ : Tensor R (d + 1) N) : IsIni (parts N x ψ) := fun w hw => by
  rw [parts_apply, Finset.sum_apply] at hw
  obtain ⟨r, -, hr⟩ := Finset.exists_ne_zero_of_sum_ne_zero hw
  have hrN := Nat.lt_succ_iff.1 r.2
  by_contra hn
  refine hr (inn_off _ _ fun ⟨w', e⟩ => hn ⟨r, hrN, fun x => ?_⟩)
  rw [← e, wd_real_iff, ini_range]

/-- An initial tensor is determined by its parts. -/
theorem IsIni.ext {ψ φ : Tensor R (d + 1) N} (hψ : IsIni ψ) (hφ : IsIni φ)
    (h : ∀ r (hr : r ≤ N), out R (ini hr) ψ = out R (ini hr) φ) : ψ = φ := funext fun w => by
  by_cases hw : ∃ r ≤ N, ∀ x, w x ≠ Fin.last d ↔ (x : ℕ) < r
  · obtain ⟨r, hr, hx⟩ := hw
    obtain ⟨c, rfl⟩ := exists_wd (ini hr) fun x => (hx x).trans (ini_range hr x).symm
    exact congrFun (h r hr) c
  · rw [not_imp_comm.1 (hψ w) hw, not_imp_comm.1 (hφ w) hw]

theorem parts_fix (x : ∀ r, Module.End R (Tensor R d r)) {ψ : Tensor R (d + 1) N} (hψ : IsIni ψ)
    (h : ∀ r (hr : r ≤ N), x r (out R (ini hr) ψ) = out R (ini hr) ψ) : parts N x ψ = ψ :=
  (isIni_parts x ψ).ext hψ fun r hr => by rw [out_parts, h]

/-! ### Quantum symmetric tensors -/

section Jw

variable {q qi : R}

theorem isIni_jw (φ : Fock R n) : IsIni (jw q qi n N φ) := by
  induction φ using Finsupp.induction_linear with
  | zero => intro w hw; exact absurd (by rw [map_zero]; rfl) hw
  | add f g hf hg =>
    intro w hw
    by_cases h : jw q qi n N f w = 0
    · refine hg w fun h' => hw ?_
      rw [map_add, Pi.add_apply, h, h', add_zero]
    · exact hf w h
  | single a c =>
    intro w hw
    rw [← mul_one c, ← smul_eq_mul, ← Finsupp.smul_single, map_smul] at hw
    obtain ⟨h1, h2⟩ := jw_support N a w (right_ne_zero_of_mul hw)
    exact ⟨_, h1, h2⟩

/-- **The parts of `jw φ` are eigenvectors of Jimbo's braidings.** -/
theorem braid_jw (h1 : q * qi = 1) (φ : Fock R n) (h : r + 1 ≤ N) (i : Fin r) :
    braidEnd q qi i (out R (ini h) (jw q qi n N φ)) = q • out R (ini h) (jw q qi n N φ) := funext fun c => by
  obtain ⟨N, rfl⟩ : ∃ N', N = N' + 1 := ⟨N - 1, by omega⟩
  let j : Fin N := ⟨i, by omega⟩
  have hj0 : ini h i.castSucc = j.castSucc := rfl
  have hj1 : ini h i.succ = j.succ := rfl
  have hw : ∀ c : Fin (r + 1) → Fin (n + 1), wd (ini h) (c ∘ Equiv.swap i.castSucc i.succ) =
      wd (ini h) c ∘ Equiv.swap j.castSucc j.succ := fun c => funext fun x => by
    by_cases hx : ∃ s, ini h s = x
    · obtain ⟨s, rfl⟩ := hx
      rw [wd_site, Function.comp_apply, Function.comp_apply, ← hj0, ← hj1, (ini h).injective.swap_apply, wd_site]
    · have hx' : ∀ s, ini h s ≠ x := fun s hs => hx ⟨s, hs⟩
      rw [wd_off _ _ hx', Function.comp_apply, Equiv.swap_apply_of_ne_of_ne (hj0 ▸ (hx' _).symm) (hj1 ▸ (hx' _).symm), wd_off _ _ hx']
  have e0 : ∀ c : Fin (r + 1) → Fin (n + 1), wd (ini h) c j.castSucc = (c i.castSucc).castSucc := fun c => hj0 ▸ wd_site (ini h) c i.castSucc
  have e1 : ∀ c : Fin (r + 1) → Fin (n + 1), wd (ini h) c j.succ = (c i.succ).castSucc := fun c => hj1 ▸ wd_site (ini h) c i.succ
  have key : ∀ c : Fin (r + 1) → Fin (n + 1), c i.castSucc < c i.succ → jw q qi n (N + 1) φ (wd (ini h) c) =
      q * jw q qi n (N + 1) φ (wd (ini h) (c ∘ Equiv.swap i.castSucc i.succ)) := fun c hc => by
    rw [hw]
    exact jw_swap h1 N j φ _ (by rw [e0, e1]; exact hc) (by rw [e1]; exact (Fin.castSucc_lt_last _).ne)
  rw [braidEnd_apply, Pi.smul_apply, smul_eq_mul, out_apply, out_apply]
  rcases lt_trichotomy (c i.castSucc) (c i.succ) with hc | hc | hc
  · rw [if_neg hc.ne, if_pos hc, if_neg hc.ne, key c hc]
    linear_combination -jw q qi n (N + 1) φ (wd (ini h) (c ∘ Equiv.swap i.castSucc i.succ)) * h1
  · rw [if_pos hc, if_pos hc, add_zero]
  · rw [if_neg hc.ne', if_neg hc.not_gt, if_neg hc.ne', zero_mul, zero_add, key (c ∘ Equiv.swap i.castSucc i.succ)
      (by rw [Function.comp_apply, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]; exact hc),
      Function.comp_assoc, ← Equiv.coe_trans, Equiv.swap_swap]
    rfl

/-- The number of letters `x_l` in the word of `x^a`. -/
theorem jw_content {a : Fin (n + 1) → ℕ} (h : r ≤ N) (l : Fin (n + 1)) (c : Fin r → Fin (n + 1)) :
    ((content c l.rev : ℕ) : R) * out R (ini h) (jw 1 1 n N (Finsupp.single a 1)) c =
      (a l : R) * out R (ini h) (jw 1 1 n N (Finsupp.single a 1)) c := by
  have e : lt n l = l.rev.castSucc := Fin.ext (by simp [lt, Fin.rev])
  have h1 := jw_diffOp (R := R) l.2 l.2 N (Finsupp.single a 1)
  have h2 : diffOp R n l l (Finsupp.single a 1) = (a l : R) • Finsupp.single a 1 := by
    rw [diffOp_mon, ev_eq a l.2]
    by_cases h0 : a l = 0
    · rw [h0, Nat.cast_zero, zero_smul, zero_smul]
    · rw [up_dn_self _ l.2 (by rwa [ev_eq a l.2])]
  rw [h2, map_smul, e] at h1
  have h3 := congrArg (fun ψ => out R (ini h) ψ c) h1
  have h4 := LinearMap.congr_fun (out_tot (R := R) (ini h) l.rev l.rev) (jw 1 1 n N (Finsupp.single a 1))
  rw [LinearMap.comp_apply] at h4
  simp only [h4, map_smul] at h3
  refine Eq.trans ?_ h3.symm
  rw [LinearMap.comp_apply, tot, LinearMap.sum_apply, Finset.sum_apply, content, Nat.cast_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [mv_self, dg_apply]; push_cast; rfl

end Jw

end QOU.SchurWeyl.InitialWords
