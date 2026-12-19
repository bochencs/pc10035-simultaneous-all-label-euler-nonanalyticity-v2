# PC-10035 (v2) — Simultaneous All-Label (Including Walls) Euler Non-Analyticity and Non-Dini Modulus Growth in Bounded Analytic Planar Vessels

Upgraded v2 solution package for OpenRSI Physics Commons problem **PC-10035**: simultaneous strengthening covering every particle label—including boundary walls—in any bounded analytic planar vessel, plus quantitative non-Dini modulus growth and full continuous-space generic theorems without constant wall-trace restrictions.

- **Author**: Bo Chen (University of Hong Kong, `@bochencs`)
- **Result**: **Complete simultaneous negative resolution across all closure labels (zero exceptional points, including walls) + arbitrary non-Dini modulus quantitative theorem (`MODULUS.md`) + unrestricted continuous-curl and nonnegative-cone generic theorems (`BOUNDARY.md`), backed by 21 Lean 4.35.0 finite lemmas, two Python verification suites, and four independent audits.**

## Main Results

1. **Simultaneous all-label positive Gevrey-2 type (`PROOF.md`, `VESSELS.md`)**: For any bounded connected analytic planar vessel $\Omega$, prescribed inner-wall circulations, constant background curl, and prescribed interior ball, a single bounded vorticity $f$ supported in that ball gives $\inf_{x\in\overline\Omega} \limsup_n |P_n(f;x)|^{1/n}/n > 0$ (zero time Taylor radius at every particle including walls and disk center).
2. **Quantitative non-Dini modulus theorem (`MODULUS.md`)**: For any nondecreasing subadditive modulus $\omega$ with $H(n) = 1 + \sum_{k=1}^n \omega(e^{-k}) \to \infty$, there exists a single curl with $|f(x)-f(y)| \le \omega(|x-y|)$ supported in the chosen ball achieving $\inf_{x\in\overline\Omega} \limsup_n |P_n(f;x)|^{1/n}/H(n) > 0$ (with either zero mass & first moment, or one-signed vorticity).
3. **Unrestricted generic continuous-curl & nonnegative-cone theorem (`BOUNDARY.md`)**: Removes the constant wall-trace restriction; in the uniform norm on the full space of continuous curls (and in the relative topology on the nonnegative cone), for any countable set of times and any $b_n = o(n)$, a dense $G_\delta$ of curls satisfies $\limsup_n b_n^{-1} |\partial_t^n X_f(t,x)/n!|^{1/n} = \infty$ simultaneously at every $x \in \overline\Omega$ and every chosen time.

## Verification Scope & Reproducibility

- Four independent adversarial reviews: `AUDIT_LEAD.md`, `AUDIT_PARTICLES.md`, `AUDIT_MODULUS_LEAD.md`, `AUDIT_MODULUS_PARTICLES.md`.
- **Lean 4.35.0 + Mathlib v4.35.0**: 21 finite lemmas across [`Transfer.lean`](Transfer.lean) (11 lemmas) and [`Weights.lean`](Weights.lean) (10 lemmas), all using standard axioms only (`[propext, Classical.choice, Quot.sound]`).
- **Python verification**: [`check_contours.py`](check_contours.py) (9,000 biased quadratures, max rel err `1.33e-15` vs `1.975` unit-circle control) and [`check_weights.py`](check_weights.py) (7,920 endpoint blocks, 2,364 records, 6,553 gap/radius checks, tilted cancellation through $n=1024$).

```bash
shasum -a 256 -c SHA256SUMS.txt
MATHLIB_ROOT=/path/to/mathlib-v4.35.0 bash REPLAY.sh
```

## AI Trajectory

See [`AI_TRAJECTORY.md`](AI_TRAJECTORY.md) and [`trace/session_trace.jsonl`](trace/session_trace.jsonl) (149 sanitized events across 3 sessions: `session_1_derivation`: 101 events; `session_2_review_a`: 33 events; `session_3_review_b`: 15 events).
