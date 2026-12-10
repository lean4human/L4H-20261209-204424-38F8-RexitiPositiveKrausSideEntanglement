-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.QuantumChannels.PositiveKrausSideEntanglementRefutation

open scoped ComplexOrder MatrixOrder
open D5.S3.QuantumChannels.PositiveKrausSideEntanglementRefutation (result successAs successUn)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro noAdvantage
  refine result ?_
  intro n K₁ K₂ hK₁ hK₂ hTP₁ hTP₂ ρ M hρ hM
  obtain ⟨σ, N, hσ, hN, hle⟩ :=
    noAdvantage 2 2 n n (by decide) (by decide) K₁ K₂
      (fun i => (hK₁ i).posSemidef) (fun i => (hK₂ i).posSemidef)
      hTP₁ hTP₂ ρ M ⟨hρ.1, hρ.2⟩ ⟨hM.1, hM.2⟩
  refine ⟨σ, N, ⟨hσ.1, hσ.2⟩, ⟨hN.1, hN.2⟩, ?_⟩
  simpa only [rexitiSuccess, rexitiKrausOutput, rexitiLiftKraus, successAs, successUn] using hle
