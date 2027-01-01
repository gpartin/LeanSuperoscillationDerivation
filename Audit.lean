import LeanSuperoscillationDerivation
import Lean.Util.CollectAxioms

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanSuperoscillationDerivation mod then
      logInfo m!"AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "C19_SUPEROSCILLATION_AUDIT_PASS"

#check C19Talbot.nativeEnvelope_action_step
#check C19Talbot.nativeEnvelope_sum
#check Moshinsky.detectorSite_error
#check C19Wigner.gridLabel_injective_of_width
#check C19SpeedLimit.synthesis_parseval

open C19Talbot C19SpeedLimit Superoscillation in
private def actionReuseEvidence (L N : ℕ) [NeZero L] {h : ℝ}
    (hs : StableBand h) (n : ℕ) (x : ℝ) :=
  nativeEnvelope_action_step L hs (harmonic N) (coefficient N) n
    (Moshinsky.detectorSite L (1 / (N : ℝ)) x)

open C19Talbot C19SpeedLimit Superoscillation in
private def generalizedActionReuseEvidence (a : ℝ) (L N : ℕ) [NeZero L] {h : ℝ}
    (hs : StableBand h) (n : ℕ) (x : ℝ) :=
  nativeEnvelope_action_step L hs (harmonic N) (generalCoefficient a N) n
    (Moshinsky.detectorSite L (1 / (N : ℝ)) x)

#print axioms Superoscillation.short_ripple_bound
#print axioms Superoscillation.native_superoscillations
#print axioms Superoscillation.native_mean_intensity
#print axioms Superoscillation.native_lifetime_intensity
#print axioms Superoscillation.resolved_fringe_sign
#print axioms Superoscillation.general_native_superoscillations
#print axioms Superoscillation.general_native_mean_intensity
#print axioms Superoscillation.general_native_lifetime_intensity
