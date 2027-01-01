# Proof stages and red-team review

## Reuse and authority

C19Core is pinned at `c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7`.
It supplies the complex three-component Psi and chi fields, the flat
sixth-power chi-density well, directed exterior-area bonds and direct
chi spring on C19, and the synchronous centered action update. The
canonical constants are chi0 = kappa = 19 and B = 1. The framework lock
SHA-256 is `aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76`.
The specification SHA-256 is
`57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33`.

With `G_i = sum_n w_n (W_i - W_{i+n})`, `W_i = chi_i cross Psi_i`,
`H_i = sum_n w_n (chi_i - chi_{i+n})`, and
`S_i = |Psi_i|^2 + |chi_i|^2`, the unchanged base equations are:

```text
Psi''_i = -S_i Psi_i - (2/361)(G_i cross conj(chi_i))
chi''_i = -[|Psi_i|^2 + 3(|chi_i|^2 - 361)^5/19^8] chi_i
          - (2/361)(conj(Psi_i) cross G_i) - 2 H_i
q_next = 2 q_now - q_previous + dt^2 q''_now,  q = (Psi, chi)
```

The consumer compiles against Moshinsky
`7377f0b6339c162465942cb3a3fd36e4ec5dd297` for detector rounding, Talbot
`1a747f09e381de0f6479f3cd3bbd06c3958e70e8` for the native carrier-removed
synthesis and action bridge, Wigner
`85913c3715a2ef8f3e4dcc72bae81f32d5b13ca2` for unit-phase bounds, tick
rounding and the no-alias theorem, and Quantum Speed Limit
`b1d48f215dc5f649bb2c41dc993bbb6c33948c09` for native Parseval.
The new implication is a superoscillatory witness with independently
certified bandwidth, tick duration and normalization. The older Fresnel,
revival and Wigner theorems do not supply this witness.

## Checks

- The order N is positive and fixed before detector positions and times are
  chosen. Each integer harmonic 2i-N becomes (2i-N)/N in the physical chart.
  An independently proved width condition 2N < L excludes modular aliasing.
- The proof uses both the negative and positive coefficients from the
  binomial expansion. The apparent frequency 2 is verified by comparison
  of the complex profile on a whole window and by alternating resolved
  signs at half cycles.
- The update uses the action-derived native centered roots. The continuum
  quadratic rate is used only to prove that the exact weighted rate stays
  bounded as the grid is refined. The finite-grid drift inequality uses
  the exact centered rate.
- The duration budget is a sufficient lower bound, not an optimal lifetime.
  For fixed order a budget delta is sufficient at integer tick n whenever
  the product of elapsed slow time and the exact weighted rate is at most
  delta. The positive interval contains arbitrarily many committed ticks
  under refinement.
- Normalization follows from native Parseval in each transverse component
  of the actual packet. Normalizing by the local amplitude would erase
  the exponential intensity cost and is not used.
- Claims apply to the free transverse tangent over its homogeneous
  reference and a bounded observation window. The proof establishes no
  nonlinear persistence, interacting electron, extra Fourier mode, or
  spatially uniform superoscillation.

## Generalized frequency extension

- `general_profile_eq_pow` proves that a selectable target frequency is
  prepared from the same legal harmonic band. The native propagation
  remains the exact centered transverse update; a higher native Fourier
  component is never inserted.
- `general_native_superoscillations` supplies one finite preparation and a
  positive committed-tick interval for every fixed detector window and
  requested accuracy. The order is selected before grid refinement.
- `general_power_sandwich` and `general_native_mean_intensity` quantify the
  growing spectral cost and show the same mean intensity is conserved at
  every tick. `general_native_lifetime_intensity` bounds the normalized
  detector response through the whole certified interval.
- The generalized target frequency is a **prepared readout**, not a new
  eigenfrequency, superluminal signal, nonlinear solution, or interaction
  sector. The native result is a free tangent about the documented background.
