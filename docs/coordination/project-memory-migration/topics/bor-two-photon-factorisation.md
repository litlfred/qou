---
name: bor-two-photon-factorisation
description: 2026-11-18 exact H₃ identity β_Bor=(σ₀σ₁⁻¹)³=(1+qhV)(1−q⁻¹hV), two four-term photons weighted by Hecke eigenvalues
metadata:
  type: project
  modified: 2026-11-18T10:13:33.038Z
---
This is an exact identity, verified symbolically for every q:

β_Bor = (1 + qhV)(1 − q⁻¹hV), where V = σ₀σ₁⁻¹ = σ₀σ₁ − hσ₀.

Each factor is a four-term photon with φ₁ = 0: γ(−qh², 0, qh) and γ(q⁻¹h², 0, −q⁻¹h). The scalar in front is 1. The proof is that V satisfies (V−1)(V² + (1+h²)V + 1) = 0 in H₃. Lean: PR #8502 (issue #8501), sorry-free, generic R-algebra; awaiting merge tap.

The wider context: reading γγ as Hecke elements, products of two photons reach almost every element of H₃ (the product map has generic rank 6). So reaching β_Bor selects nothing on its own.

The two factors commute, so the order of the photons cannot separate p from n.

**Why:** the owner asked (2026-11-18) to explore the Hecke-element reading after the braid-word reading turned out to be positive-only.

**How to apply:** a card is posted asking which next step to take: Lean, a pre-registered eigenvalue rule, or both (both recommended). Scratch scripts are in this session's scratchpad (h3*.py) and are not committed. See [[gg-photon-product-selection-result]].

2026-11-18 14:04Z: a sibling thread checked the identity independently (2-dim irrep, symbolic q; V acts as 1 on the 1-dim irreps). Screening fact it found, not pre-registered: a photon 1+xσ₀+yσ₁+zσ₀σ₁ commutes with (1+qhV) iff y = q⁵z + q⁴x + q²x − qz (for q ≠ ±1). So a neutron γγ product different from the proton needs a photon off that line. Before using this as a filter, pre-register it in qou-99qc.

2026-11-18 16:01Z owner idea: conjugate Borromean words (σ₁⁻¹σ₀)³ vs (σ₀σ₁⁻¹)³ as p vs n, differing by a quark factor. Answered: conjugates have identical traces/level characters, so any trace mass gives Δ=0; a split needs a non-class-function quark insertion not commuting with σ₁. Offered test: is bring_color_weighted a class function on H₃? Waiting on owner's yes.

2026-11-18 17:30Z: H₄ e⁻-loop on β_Bor: D = tr(loop)−tr(adjacent) is exact and sign-independent; split = φ²·D/tr(β) (φ = photon weight, underived). φ = h² gives −0.143 %, or +0.144 % with p/n swapped (proton = loop-dressed), vs 0.138 % measured. Flagged as numerology (two post-hoc choices); the swap moves the m_p anchor. Recorded in qou-99qc.

2026-11-18 19:04Z: owner made photon last term σ₀σ₁⁻¹ a WORKING ASSUMPTION (in qou-99qc; def:photon not edited). Then β_Bor = γ′(0,0,qh)·γ′(0,0,−q⁻¹h). Framing for any letter-set/closure pre-registration: particle words are an ansatz on word classes, tested by mass formula ~1 ppQ and γγ/Breit–Wheeler production matching Gröbner normal forms. H₅ four-term photon near-match (+0.143%) retracted 19:05Z.
2026-11-18 19:30Z: PR #8517 (issue #8516), stacked on #8502: PhotonTraceLemmas.lean — switched photon, commuting separators, 2x2 vertex block (tr V=−(1+h²), det V=1), trace_flip_reverse flavour no-go (any cyclic trace). Needs merge tap after #8502. EM D_ij run re-launched (em.out in session scratch /tmp/claude-0/np).

2026-11-19 00:20Z: main merged into #8502 (563bc44a60) and #8517 (1063370692), clean. #8518 (owner-merged 18 Nov 22:13) §9 has the same switched-photon factorisation on 3x3 weight-space matrices and adopts σ₀σ₁⁻¹; it also does Q_iQ_j charge insertion with a weighting menu (selection risk), float-returning canonical_mass fns. Open card: pre-register a (charge insertion, one fixed rule) / b (K-weight).
