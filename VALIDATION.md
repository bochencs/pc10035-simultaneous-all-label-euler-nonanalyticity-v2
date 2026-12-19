# Verification and replay

19 December 2026 UTC. These checks cover finite algebra, model contours and a few scalar inequalities. The infinite-dimensional estimates, limit arguments and the Euler theorem require mathematical review.

## Python checks

Run from this directory with Python 3 and NumPy, SymPy and python-flint available. The recorded run used Python 3.12.13, NumPy 2.5.5, SymPy 1.14.0 and python-flint 0.9.0.

```sh
unset PYTHONOPTIMIZE
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
python3 -B -W error check_contours.py
```

The [script](check_contours.py) checks the affine contour residues symbolically, the factors and signs in the first source derivative, direct-interaction antisymmetry, a logarithmic coefficient formula and two-order determinants. It also samples 9,000 complex contour integrals. The [recorded output](CONTOURS.log) gives a maximum relative error below $1.4\cdot10^{-15}$ for the biased contours. Using an undeformed unit contour through the same projection crossing gives a negative-control error larger than one. The scalar interval check illustrates feasibility of simultaneous inequalities in the error budget. Its numerical constants are not bounds on the actual limiting strain.

## Lean checks

The [Lean file](Transfer.lean) was checked with Lean 4.35.0 and mathlib at commit `56a005855ea17e0b0958f73ec801ae140b0a1679`. Given a prepared checkout of that mathlib revision with dependencies built, set `MATHLIB_ROOT` to its path and run from this directory.

```sh
here="$(pwd)"
(cd "$MATHLIB_ROOT" && lake env lean "$here/Transfer.lean")
```

The [recorded log](lean-second.log) lists the dependencies of all eleven lemmas. They use only standard Lean axioms. The lemmas cover algebraic identities for chords and affine contour integrands, moment scaling and cancellation, the logarithmic coefficient, a two-order separation calculation and scalar error bookkeeping. The Lean file does not formalize complex continuation, solution of the differential equations, or the fluid theorem.

## Review scope

[The review](AUDIT_LEAD.md) checked the contact split, boundary integral continuation, transfer through nested groups, coefficient extraction and extension to general vessels. After this reading, the companion annulus link in the disk proof was changed from a relative link to the pinned public proof. This changes its file digest without changing the mathematics. The review is a separate local AI reading. It is not an external referee report.

## Extra checks for the general modulus and the wall chart

Run the [weight diagnostics](check_weights.py) and the [finite algebra](Weights.lean) in the same environments.

```sh
unset PYTHONOPTIMIZE
python3 -B -W error check_weights.py
here="$(pwd)"
(cd "$MATHLIB_ROOT" && lake env lean "$here/Weights.lean")
```

The [Python results](WEIGHTS.log) include 7,920 finite rational endpoint blocks, of which 2,364 set records, and 6,553 gap and radius checks. A separate long-plateau example has an adjacent weight drop exceeding 32. The numerical tilted-pole model arranges cancellation at one of two adjacent orders in the leading expression. Across four phases the smaller of the observed pair maxima exceeded 0.73 in every test from order 64 to 1,024. The linear-pole coefficient error decreased to below $6.2\cdot10^{-5}$. These are finite models of the weight and coefficient arguments. They do not compute derivatives of an actual high-order Euler solution.

The [second Lean log](weights-second.log) gives the axiom dependencies of ten lemmas on the increasing prefix recursion, comparison at a record, the telescoping contradiction given unbounded sums, the gap budget, threshold drop, the variable radii and a moment estimate. The first two axioms checks in the log concern the step and the composition of arbitrarily many such steps. [The additional review](AUDIT_MODULUS_PARTICLES.md) discusses the use of the finite-loss estimates in the proof and the analytic old-chart replacement in the boundary addendum.
