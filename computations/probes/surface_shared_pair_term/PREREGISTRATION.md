# Preregistration: is the T = 0 pn pair term shared over the surface? (bean qou-8d6i)

2026-12-27, written before any code. Follows `docs/audits/2026-12-27-wigner-contact-count-oddodd.md`
(PR 20541) and the bean's backup note of the same day. The pair term in the double difference
D(Z) = B(Z,Z) − B(Z−1,Z) − B(Z,Z−1) + B(Z−1,Z−1) falls with A more slowly than an even share
over all A nucleons (×4.64 against the measured ×3.10 from A = 10 to 58), and faster than one
undiluted pair (flat). The open reading: the odd pair's contact energy is shared over a set of
nucleons that grows more slowly than A.

**Disclosed before writing:** by hand from the 20541 table, D_AME·A^{2/3} looked roughly flat.
That exponent is not used below. The two counts tested come from the model, not from a fit.

## Two derived shares, shape only

1. **Surface share.** S(A) = the number of sites of production's cluster `cluster(A)`
   (`computations/probes/face_port_sharing/probe.py`) with fewer than 12 contacts. If the pair
   term is shared over the surface, then D_AME(A)·S(A) is constant.
2. **Open-shell share.** Ω(A) = the size of the open layer of the layered folding, which closes
   at 4, 16, 40 and 80, so Ω = 12 for A ≤ 16, 24 for A ≤ 40 and 40 for A ≤ 80. If the pair term
   is shared over the open shell, then D_AME(A)·Ω(A) is constant.

The even share over A (`D·A`) is computed alongside for comparison. The AME double differences
are read from `computations/probes/np_pair_double_difference` output, for comparison only. Thirteen
nuclei: Z = 5, 7, …, 29 (A = 10 to 58).

## Predictions

- **S1.** The coefficient of variation of D_AME·S over the 13 nuclei is at most 0.15, and below
  that of D_AME·A.
- **S2.** (D_AME·S at A = 10) / (D_AME·S at A = 58) lies in [0.8, 1.25].
- **S3.** The open-shell share fails: the CV of D_AME·Ω is above 0.15, because Ω jumps at 16 and 40.

No coefficient is fixed here. The constant κ_S = mean(D_AME·S) is reported but not scored and not
compared to any derived number, because a size match chosen after the fact would be a selection.
A failed prediction is reported as failed. Scope (a). Nothing is wired.
