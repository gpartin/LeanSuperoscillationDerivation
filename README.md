# Superoscillations in the centered C19 update

A finite free packet assembled entirely from spatial frequencies in [-1, 1]
can approximate a wave of spatial frequency 2 across a prescribed detector
window. Lean checks the packet on actual committed lattice ticks and bounds
its lifetime and normalized intensity. The cutoff and target are in the
same dimensionless spatial coordinate.

## Results

1. `harmonic_band` and `normalized_band` bound every harmonic of the prepared
   binomial packet. `short_ripple_bound` proves the uniform error
   `(6 X^2/N) exp(6 X^2/N)` for a window with radius X and `N >= 2 X`.
   The underlying binomial profile is the Aharonov–Berry construction.
2. `observation_drift` bounds the exact change at tick n by elapsed native
   slow time times the sum of coefficient magnitudes weighted by the
   absolute rest-subtracted mode rates. `native_superoscillations`
   gives a positive interval on which one packet works on a whole window.
   `lifetime_resolves_ticks` proves the interval contains any prescribed
   number of committed ticks on sufficiently fine grids.
3. `native_mean_intensity` derives the unchanged mean intensity from
   native Parseval for each transverse channel on grids larger than the
   harmonic span. For amplitude tolerance eta less than 1,
   `native_lifetime_intensity` certifies pointwise normalized intensity
   of at least `(1-eta)^2/P` and at most `(1+eta)^2/(3/2)^(2N)`,
   where P is the sum of the squared coefficient magnitudes.
   `resolved_fringe_sign` also certifies the alternating half-cycle signs.
4. The generalized extension replaces the apparent frequency 2 by any
   selected value a >= 1 (with superoscillatory targets a > 1) while
   retaining the same legal native band. It proves a
   uniform profile bound, a finite committed-tick detector window, exact
   native mean-intensity conservation, and explicit exponential lower and
   upper preparation costs. The end-to-end theorem is
   `general_native_lifetime_intensity`.

This is the free transverse first variation of the unchanged v40.5
two-field action at its homogeneous reference. The amplitude is a
carrier-removed native readout. The intensity is relative to the spatial
mean of one transverse component, so on a finite periodic grid the
normalized probability per site is this intensity divided by the site
count. The duration is a guaranteed lower bound. No simulations are used.

## LeanPool acceptance

The finite-window derivation was accepted by [LeanPool PR #1822](https://github.com/LeanPool/lean-pool/pull/1822)
on January 1, 2027. The exact accepted [project card](https://github.com/LeanPool/lean-pool/blob/c46e2914f17c29874ab66722d78abc7f9799d1b2/LeanPool/projects/c19-superoscillation.yaml)
and [proof module](https://github.com/LeanPool/lean-pool/blob/c46e2914f17c29874ab66722d78abc7f9799d1b2/LeanPool/C19Superoscillation/GeneralIntensity.lean)
are pinned to merge commit `c46e2914f17c29874ab66722d78abc7f9799d1b2`.
The project card records owner source `36323ac9fb434f7b49a30c01b11ef4904e3a318a`.

The accepted challenge/submission pair registers
`Superoscillation.general_intensity_of_error`: a uniform complex-amplitude
error gives two normalized intensity bounds without removing preparation cost.
The accepted production library and formalization metadata additionally
include `Superoscillation.general_native_lifetime_intensity`: for a stable
native step, a fixed nonnegative window radius, target a >= 1 and tolerance
strictly between zero and one, a prepared packet has a positive finite
duration with explicit cost and intensity bounds. This does not assert a new
native harmonic outside the legal band, unbounded lifetime, superluminal
signaling, nonlinear particle persistence or experimental confirmation.

## Verification

Use the registered Lean 4.37.0 C19Workspace checkout and its guarded
`research-preflight --build` with exact shared package overrides. Run
`verify.py` separately with those same validated overrides for the complete
owner audit. Do not download another Mathlib cache for local verification.

The expanded owner library has more than 1,000 nonblank, non-comment Lean
source lines. This line count is not evidence of nonlinear persistence.

The verifier builds all production modules, checks exact module coverage,
and audits every compiled production constant against the standard Lean
axioms. See [RED_TEAM.md](RED_TEAM.md) for the assumptions and reuse checks.

[Credit for the superoscillatory construction](https://doi.org/10.1088/2040-8986/ab0191)

## Published research preprint

[Finite-Window Superoscillations and Intensity Costs in a Reciprocal Cubic Lattice: Certified bandwidth, native committed ticks and preparation cost in Lean 4](https://doi.org/10.5281/zenodo.25882170) (version 1.0, January 1, 2027). The [stable concept DOI](https://doi.org/10.5281/zenodo.25882169) and [exact paper archive](paper/README.md) preserve the published files, proof source and current acceptance scope.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
