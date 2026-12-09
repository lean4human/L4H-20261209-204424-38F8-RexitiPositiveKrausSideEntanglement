import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

abbrev RexitiMatrix (ι : Type) := Matrix ι ι ℂ

def rexitiDensity {ι : Type} [Fintype ι] [DecidableEq ι] (ρ : RexitiMatrix ι) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

def rexitiEffect {ι : Type} [Fintype ι] [DecidableEq ι] (M : RexitiMatrix ι) : Prop :=
  M.PosSemidef ∧ (1 - M).PosSemidef

noncomputable def rexitiKrausOutput {ι : Type} [Fintype ι] [DecidableEq ι] {n : ℕ}
    (K : Fin n → RexitiMatrix ι) (ρ : RexitiMatrix ι) : RexitiMatrix ι :=
  ∑ i, K i * ρ * (K i)ᴴ

noncomputable def rexitiLiftKraus {d : ℕ} (a : ℕ) (K : RexitiMatrix (Fin d)) :
    RexitiMatrix (Fin a × Fin d) :=
  Matrix.kroneckerMap (· * ·) (1 : RexitiMatrix (Fin a)) K

noncomputable def rexitiSuccess {ι : Type} [Fintype ι] [DecidableEq ι] {n₁ n₂ : ℕ}
    (K₁ : Fin n₁ → RexitiMatrix ι) (K₂ : Fin n₂ → RexitiMatrix ι)
    (ρ M : RexitiMatrix ι) : ℝ :=
  (1 / 2 : ℝ) * (M * rexitiKrausOutput K₁ ρ).trace.re +
    (1 / 2 : ℝ) * ((1 - M) * rexitiKrausOutput K₂ ρ).trace.re

/-- Every assisted strategy can be matched without an ancilla when both channels have
positive semidefinite Kraus representations. -/
def wishpool_target_prop : Prop :=
  ∀ (d a n₁ n₂ : ℕ), 0 < d → 0 < a →
    ∀ (K₁ : Fin n₁ → RexitiMatrix (Fin d)) (K₂ : Fin n₂ → RexitiMatrix (Fin d)),
    (∀ i, (K₁ i).PosSemidef) → (∀ i, (K₂ i).PosSemidef) →
    (∑ i, (K₁ i)ᴴ * K₁ i) = 1 → (∑ i, (K₂ i)ᴴ * K₂ i) = 1 →
    ∀ (ρ M : RexitiMatrix (Fin a × Fin d)), rexitiDensity ρ → rexitiEffect M →
      ∃ (σ N : RexitiMatrix (Fin d)), rexitiDensity σ ∧ rexitiEffect N ∧
        rexitiSuccess (fun i => rexitiLiftKraus a (K₁ i))
          (fun i => rexitiLiftKraus a (K₂ i)) ρ M ≤ rexitiSuccess K₁ K₂ σ N
