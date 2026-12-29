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

This is the free transverse first variation of the unchanged v40.5
two-field action at its homogeneous reference. The amplitude is a
carrier-removed native readout. The intensity is relative to the spatial
mean of one transverse component, so on a finite periodic grid the
normalized probability per site is this intensity divided by the site
count. The duration is a guaranteed lower bound. No simulations are used.

## Verification

Use Lean 4.36.0 with the dependencies pinned in `lake-manifest.json`.

```sh
lake exe cache get
python -X utf8 verify.py
```

The verifier builds all production modules, checks exact module coverage,
and audits every compiled production constant against the standard Lean
axioms. See [RED_TEAM.md](RED_TEAM.md) for the assumptions and reuse checks.

[Credit for the superoscillatory construction](https://doi.org/10.1088/2040-8986/ab0191)
